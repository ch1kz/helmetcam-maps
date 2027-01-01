local AssetService = game:GetService("AssetService")
local EncodingService = game:GetService("EncodingService")

local MapBytes = require(script.Parent.MapBytes)
local MapSchema = require(script.Parent.MapSchema)
local MapSolids = require(script.Parent.MapSolids)
local MapTerrain = require(script.Parent.MapTerrain)
local MapValues = require(script.Parent.MapValues)
local runWorkers = require(script.Parent.Workers)
local MapFormat = require(script.Parent.Parent.RoundSystem.MapFormat)

local Writer, Reader = MapBytes.Writer, MapBytes.Reader
local TYPES, TYPE_ID, WRITE, READ = MapValues.types, MapValues.typeId, MapValues.write, MapValues.read

-- A map as bytes and back. Works the same in the plugin and on a game server, where SerializationService does not run.
-- Values lie in columns, one property of one class after another, which is what makes them compress well.
local MapCodec = {}

MapCodec.magic = "HCMP"
MapCodec.version = 2

local ALGORITHM = Enum.CompressionAlgorithm.Zstd
local LEVEL = 15
local HEADER = 5
local STRING_LIMIT = 1200
local FETCH_THREADS = 64

-- An opaque mesh fills the holes of its texture with black, a hardly transparent one leaves them open.
local CUT_OUT = 0.02
local FLAT = 0.01

export type Report = {
	instances: number,
	classes: { [string]: number },
	skipped: { [string]: number },
	leftOut: { string },
	badAssets: { string },
	missingMeshes: { string },
	solids: { MapSolids.Solid },
	unions: { [Instance]: number },
	lostUnions: { Instance },
	brokenUnions: number,
	longTexts: { Instance },
	terrain: MapTerrain.Found?,
}

-- What a map is made of besides its folder. A place gives its terrain, a plugin takes unions apart: without either the
-- map is packed without them.
export type OnStep = (stage: string, done: number, total: number) -> ()

export type Sources = {
	terrain: Terrain?,
	separate: MapSolids.Separate?,
}

type Node = {
	instance: Instance,
	class: string,
	parent: number,
	parentName: string?,
	depth: number,
	solid: number?,
}

local function newReport(): Report
	return {
		instances = 0,
		classes = {},
		skipped = {},
		leftOut = {},
		badAssets = {},
		missingMeshes = {},
		solids = {},
		unions = {},
		lostUnions = {},
		brokenUnions = 0,
		longTexts = {},
	}
end

local function count(list: { [string]: number }, key: string)
	list[key] = (list[key] or 0) + 1
end

-- Yields once it has worked for `budget` seconds, so a big map does not hold a frame.
function MapCodec.pacer(budget: number): () -> ()
	local since = os.clock()

	return function()
		if os.clock() - since < budget then return end

		task.wait()
		since = os.clock()
	end
end

local function cut(text: string, letters: number): string
	local past = if utf8.len(text) ~= nil then utf8.offset(text, letters + 1) else letters + 1

	return if past ~= nil then string.sub(text, 1, past - 1) else text
end

local function writeIds(writer, ids: { number })
	local last = 0

	for _, id in ipairs(ids) do
		writer:varint(id - last)
		last = id
	end
end

local function readIds(reader, amount: number, total: number): { number }
	local ids = table.create(amount)
	local last = 0

	for index = 1, amount do
		last += reader:varint()
		if last > total or last == (ids[index - 1] or 0) then error("the file names an instance it does not have", 0) end

		ids[index] = last
	end

	return ids
end

local function contentOf(instance: Instance, name: string): string?
	local content = (instance :: any)[`{name}Content`]
	if content.SourceType == Enum.ContentSourceType.None then return "" end

	return if content.SourceType == Enum.ContentSourceType.Uri then content.Uri else nil
end

local function valueOf(node: Node, name: string, property, report: Report): any
	if property.type == "solid" then return node.solid end

	if property.type == "text" then
		local whole = (node.instance :: any).ContentText
		local text = cut(whole, MapSchema.limits.textLength)
		if text ~= whole then table.insert(report.longTexts, node.instance) end

		return text
	end

	if property.type ~= "asset" then return (node.instance :: any)[name] end

	local text = if node.class == "SurfaceAppearance" then contentOf(node.instance, name) else (node.instance :: any)[name]
	local asset = if text ~= nil then MapSchema.asset(text) else nil
	if asset == nil then table.insert(report.badAssets, `{node.instance:GetFullName()}.{name}`) end

	return asset or ""
end

-- One entry for every different union: copies of it share one.
local function newKeeper(report: Report): (MapSolids.Solid) -> number
	local known = {}

	return function(solid)
		local bytes = Writer.new()
		MapSolids.write(bytes, solid)

		local key = buffer.tostring(bytes:finish())

		if known[key] == nil then
			table.insert(report.solids, solid)
			known[key] = #report.solids
		end

		return known[key]
	end
end

local function collect(map: Instance, report: Report, sources: Sources, pause: () -> ()): { Node }
	local nodes: { Node } = {}
	local keep = newKeeper(report)

	local function walk(instance: Instance, parent: number, parentName: string?, depth: number)
		if depth == 1 and MapSchema.leftOut[instance.Name] then
			table.insert(report.leftOut, instance.Name)
			return
		end

		local class = instance.ClassName

		if MapSchema.classes[class] == nil or class == "MeshPart" and MapSchema.asset((instance :: MeshPart).MeshId) == nil then
			count(report.skipped, class)
			return
		end

		local solid = nil

		if instance:IsA("PartOperation") then
			local taken = if sources.separate ~= nil then MapSolids.take(instance, sources.separate, keep) else nil

			if taken == nil then
				table.insert(report.lostUnions, instance)
				return
			end

			solid = keep(taken)
			report.unions[instance] = solid
		end

		if depth > MapSchema.limits.depth then error(`{instance:GetFullName()} lies deeper than {MapSchema.limits.depth} folders`, 0) end

		table.insert(nodes, {
			instance = instance,
			class = class,
			parent = parent,
			parentName = parentName,
			depth = depth,
			solid = solid,
		})
		count(report.classes, class)
		pause()

		local id = #nodes
		for _, child in ipairs(instance:GetChildren()) do walk(child, id, instance.Name, depth + 1) end
	end

	walk(map, 0, nil, 0)
	report.instances = #nodes

	return nodes
end

local function sortedKeys(list: { [string]: any }): { string }
	local keys = {}
	for key in pairs(list) do table.insert(keys, key) end
	table.sort(keys)

	return keys
end

local function writeClasses(body, nodes: { Node }, context, report: Report, pause: () -> ())
	local rows: { [string]: { number } } = {}

	for id, node in ipairs(nodes) do
		rows[node.class] = rows[node.class] or {}
		table.insert(rows[node.class], id)
	end

	local classes = sortedKeys(rows)
	body:varint(#classes)

	for _, class in ipairs(classes) do
		body:varint(context.stringId(class))
		body:varint(#rows[class])
		writeIds(body, rows[class])
	end

	for id = 2, #nodes do body:varint(id - nodes[id].parent) end
	for _, node in ipairs(nodes) do body:varint(context.stringId(cut(node.instance.Name, MapSchema.limits.nameLength))) end

	for _, class in ipairs(classes) do
		local plain = if MapSchema.whole[class] then nil else Instance.new(class :: any)
		local columns = {}

		for _, name in ipairs(sortedKeys(MapSchema.classes[class])) do
			local property = MapSchema.classes[class][name]
			local default = if property.construct or plain == nil then nil else (plain :: any)[name]
			local values = table.create(#rows[class])
			local told = property.construct == true or plain == nil

			for index, id in ipairs(rows[class]) do
				local value = valueOf(nodes[id], name, property, report)
				values[index] = value
				told = told or value ~= default
				pause()
			end

			if told then
				table.insert(columns, {
					name = name,
					type = property.type,
					values = values,
				})
			end
		end

		if plain ~= nil then plain:Destroy() end
		body:varint(#columns)

		for _, column in ipairs(columns) do
			body:varint(context.stringId(column.name))
			body:u8(TYPE_ID[column.type])

			for index = 1, #rows[class] do
				WRITE[column.type](body, column.values[index], context)
				pause()
			end
		end
	end
end

local function writeTags(body, nodes: { Node }, context)
	local tagged: { [string]: { number } } = {}

	for id, node in ipairs(nodes) do
		for _, tag in ipairs(node.instance:GetTags()) do
			if not MapSchema.tags[tag] then continue end

			tagged[tag] = tagged[tag] or {}
			table.insert(tagged[tag], id)
		end
	end

	local tags = sortedKeys(tagged)
	body:varint(#tags)

	for _, tag in ipairs(tags) do
		body:varint(context.stringId(tag))
		body:varint(#tagged[tag])
		writeIds(body, tagged[tag])
	end
end

local function writeAttributes(body, nodes: { Node }, context)
	local columns = {}

	for id, node in ipairs(nodes) do
		local allowed = MapSchema.attributesFor(node.instance.Name, node.class, node.parentName, node.depth)

		for name, value in pairs(node.instance:GetAttributes()) do
			local property = allowed[name]
			if property == nil or typeof(value) ~= property.type then continue end

			columns[name] = columns[name] or {
				type = property.type,
				ids = {},
				values = {},
			}
			table.insert(columns[name].ids, id)
			table.insert(columns[name].values, value)
		end
	end

	local names = sortedKeys(columns)
	body:varint(#names)

	for _, name in ipairs(names) do
		local column = columns[name]
		body:varint(context.stringId(name))
		body:u8(TYPE_ID[column.type])
		body:varint(#column.ids)
		writeIds(body, column.ids)

		for _, value in ipairs(column.values) do WRITE[column.type](body, value, context) end
	end
end

function MapCodec.encode(map: Instance, pause: (() -> ())?, sources: Sources?): (buffer, Report)
	local rest = pause or function() end
	local from: Sources = sources or {}
	local report = newReport()
	local nodes = collect(map, report, from, rest)
	MapSolids.check(report.solids)

	local strings, idByString, idOf = {}, {}, {}
	for id, node in ipairs(nodes) do idOf[node.instance] = id end

	local context = {
		idOf = idOf,
		stringId = function(text: string): number
			if idByString[text] == nil then
				table.insert(strings, string.sub(text, 1, STRING_LIMIT))
				idByString[text] = #strings
			end

			return idByString[text]
		end,
	}

	local body = Writer.new()
	body:varint(#nodes)
	body:varint(#report.solids)
	for _, solid in ipairs(report.solids) do MapSolids.write(body, solid) end

	writeClasses(body, nodes, context, report, rest)
	writeTags(body, nodes, context)
	writeAttributes(body, nodes, context)
	report.terrain = MapTerrain.write(body, from.terrain, map, rest)

	local whole = Writer.new()
	whole:varint(#strings)
	for _, text in ipairs(strings) do whole:text(text) end
	whole:append(body)
	if whole.at > MapSchema.limits.rawBytes then error(`the map takes {whole.at} bytes unpacked, the limit is {MapSchema.limits.rawBytes}`, 0) end

	local packed = EncodingService:CompressBuffer(whole:finish(), ALGORITHM, LEVEL)
	local file = buffer.create(HEADER + buffer.len(packed))
	buffer.writestring(file, 0, MapCodec.magic)
	buffer.writeu8(file, #MapCodec.magic, MapCodec.version)
	buffer.copy(file, HEADER, packed)

	return file, report
end

local function unpack(file: buffer): buffer
	local limits = MapSchema.limits
	local size = buffer.len(file)

	if size > limits.packedBytes then error(`the file is {size} bytes, the limit is {limits.packedBytes}`, 0) end
	if size <= HEADER or buffer.readstring(file, 0, #MapCodec.magic) ~= MapCodec.magic then error("this is not a map file", 0) end
	if buffer.readu8(file, #MapCodec.magic) ~= MapCodec.version then error("the map was packed by another version of the plugin, pack it again", 0) end

	local packed = buffer.create(size - HEADER)
	buffer.copy(packed, 0, file, HEADER)

	local raw = EncodingService:GetDecompressedBufferSize(packed, ALGORITHM)
	if raw == nil or raw > limits.rawBytes then error(`the map takes {raw or "an unknown number of"} bytes unpacked, the limit is {limits.rawBytes}`, 0) end

	return EncodingService:DecompressBuffer(packed, ALGORITHM)
end

local function readStrings(reader): { string }
	local strings = {}
	for index = 1, reader:atMost(MapSchema.limits.instances * 4, "names") do strings[index] = reader:text(STRING_LIMIT) end

	return strings
end

local function readColumns(reader, classes, context, pause: () -> ())
	for _, entry in ipairs(classes) do
		local schema = MapSchema.classes[entry.name]

		for _ = 1, reader:atMost(200, "properties of one class") do
			local name = context.string(reader:varint())
			local typeName = TYPES[reader:u8()]
			local property = schema[name]
			if property == nil or property.type ~= typeName then error(`{entry.name}.{name} is not allowed on a map`, 0) end

			local values = table.create(#entry.ids)

			for index = 1, #entry.ids do
				values[index] = READ[typeName](reader, property, context)
				pause()
			end

			entry.columns[name] = {
				property = property,
				values = values,
			}
		end
	end
end

local function readSolids(reader): { MapSolids.Solid }
	local solids = {}
	for number = 1, reader:atMost(MapSchema.limits.solids, "different unions") do solids[number] = MapSolids.read(reader, number) end

	MapSolids.check(solids)

	return solids
end

local function meshKey(id: string, collision: any, detail: any): string
	return `{id}|{collision.Name}|{detail.Name}`
end

-- A fetch waits for the network, so a few run at once; every further copy of a mesh or a surface is a clone.
local function runAll(jobs: { () -> () }, pause: () -> (), stage: string, onStep: OnStep)
	local done = 0

	runWorkers(#jobs, FETCH_THREADS, function(index)
		pause()
		jobs[index]()

		done += 1
		onStep(stage, done, #jobs)
	end)
end

local function columnValue(entry, name: string, index: number): any
	local column = entry.columns[name]

	return if column ~= nil then column.values[index] else nil
end

local function contentFor(id: string?): Content?
	return if id ~= nil and id ~= "" then Content.fromUri(id) else nil
end

local function meshOptions(entry, index: number): (string, any, any)
	return columnValue(entry, "MeshId", index) or "", columnValue(entry, "CollisionFidelity", index) or Enum.CollisionFidelity.Default, columnValue(entry, "RenderFidelity", index) or Enum.RenderFidelity.Automatic
end

local function fetchMeshes(entry, report: Report, pause: () -> (), onStep: OnStep): { [string]: MeshPart }
	local meshes = {}
	local jobs = {}

	for index in ipairs(entry.ids) do
		local id, collision, detail = meshOptions(entry, index)
		local key = meshKey(id, collision, detail)
		if meshes[key] ~= nil or id == "" then continue end

		meshes[key] = false

		table.insert(jobs, function()
			-- No second try: the engine remembers a failed mesh until the server closes.
			local ok, part = pcall(AssetService.CreateMeshPartAsync, AssetService, Content.fromUri(id), {
				CollisionFidelity = collision,
				RenderFidelity = detail,
			})

			if ok then
				meshes[key] = part
			elseif table.find(report.missingMeshes, id) == nil then
				table.insert(report.missingMeshes, id)
			end
		end)
	end

	runAll(jobs, pause, "models", onStep)

	return meshes
end

local SURFACE_MAPS = { "ColorMap", "EmissiveMask", "MetalnessMap", "NormalMap", "RoughnessMap" }

local function surfaceKey(entry, index: number): string
	local ids = {}
	for at, name in ipairs(SURFACE_MAPS) do ids[at] = columnValue(entry, name, index) or "" end

	return table.concat(ids, "|")
end

-- Asset ids are still a Studio beta here (DevForum 4977713, November 2026) and a running game may not write the maps
-- itself. Until the engine takes them, every surface fails and is painted from its color map instead.
local function fetchSurfaces(entry, pause: () -> (), onStep: OnStep): { [string]: SurfaceAppearance }
	local surfaces = {}
	local jobs = {}

	for index in ipairs(entry.ids) do
		local key = surfaceKey(entry, index)
		if surfaces[key] ~= nil then continue end

		surfaces[key] = false

		local maps = {}
		for _, name in ipairs(SURFACE_MAPS) do maps[name] = contentFor(columnValue(entry, name, index)) end

		table.insert(jobs, function()
			local ok, surface = pcall(AssetService.CreateSurfaceAppearanceAsync, AssetService, maps)
			if ok then surfaces[key] = surface end
		end)
	end

	runAll(jobs, pause, "textures", onStep)

	return surfaces
end

local function solidOptions(entry, index: number): (number, any, any)
	return columnValue(entry, "Shape", index) or 0, columnValue(entry, "CollisionFidelity", index) or Enum.CollisionFidelity.Default, columnValue(entry, "RenderFidelity", index) or Enum.RenderFidelity.Automatic
end

local function buildSolids(entry, solids: { MapSolids.Solid }, pause: () -> (), onStep: OnStep): { [string]: PartOperation }
	local built = {}
	local jobs = {}

	for index in ipairs(entry.ids) do
		local number, collision, detail = solidOptions(entry, index)
		local key = meshKey(tostring(number), collision, detail)
		if built[key] ~= nil then continue end

		built[key] = false

		table.insert(jobs, function()
			local ok, solid = pcall(MapSolids.build, solids, number, {
				SplitApart = false,
				CollisionFidelity = collision,
				RenderFidelity = detail,
			})
			if ok then built[key] = solid end
		end)
	end

	runAll(jobs, pause, "models", onStep)

	return built
end

local function build(classes, total: number, solids: { MapSolids.Solid }, report: Report, pause: () -> (), onStep: OnStep): ({ Instance }, { [Instance]: boolean }, { [Instance]: string })
	local made, missing, painted = table.create(total), {}, {}

	for _, entry in ipairs(classes) do
		local meshes = if entry.name == "MeshPart" then fetchMeshes(entry, report, pause, onStep) else nil
		local unions = if MapSchema.whole[entry.name] then buildSolids(entry, solids, pause, onStep) else nil
		local surfaces = if entry.name == "SurfaceAppearance" then fetchSurfaces(entry, pause, onStep) else nil

		for index, id in ipairs(entry.ids) do
			if meshes ~= nil then
				local mesh = meshes[meshKey(meshOptions(entry, index))]
				made[id] = if mesh then mesh:Clone() else Instance.new("Part")
				if not mesh then missing[made[id]] = true end
			elseif unions ~= nil then
				local union = unions[meshKey(tostring(columnValue(entry, "Shape", index)), select(2, solidOptions(entry, index)))]
				made[id] = if union then union:Clone() else Instance.new("Part")

				if not union then
					missing[made[id]] = true
					report.brokenUnions += 1
				end
			elseif surfaces ~= nil then
				local surface = surfaces[surfaceKey(entry, index)]
				made[id] = if surface then surface:Clone() else Instance.new("SurfaceAppearance")
				if not surface then painted[made[id]] = columnValue(entry, "ColorMap", index) or "" end
			else
				made[id] = Instance.new(entry.name)
			end

			pause()
		end
	end

	return made, missing, painted
end

-- A Part stands in for what could not be made, it takes only what every part has.
local function dress(classes, made: { Instance }, missing: { [Instance]: boolean }, pause: () -> ())
	for _, entry in ipairs(classes) do
		for name, column in pairs(entry.columns) do
			if column.property.construct or column.property.type == "reference" then continue end

			for index, id in ipairs(entry.ids) do
				local instance = made[id]
				if missing[instance] and MapSchema.classes.WedgePart[name] == nil then continue end

				(instance :: any)[name] = column.values[index]
				pause()
			end
		end

		for name, value in pairs(MapSchema.fixed[entry.name] or {}) do
			for _, id in ipairs(entry.ids) do (made[id] :: any)[name] = value end
		end
	end
end

-- Only a stand-in with one-sided faces can show a tint, see MapTint. Two of them back to back make a flat sheet or a plant
-- two-sided again, any other open mesh would be a hole from behind and keeps its plain texture.
function MapCodec.keepsTint(mesh: MeshPart, surface: SurfaceAppearance): boolean
	if not mesh.DoubleSided or surface.AlphaMode == Enum.AlphaMode.Transparency then return true end

	return math.min(mesh.Size.X, mesh.Size.Y, mesh.Size.Z) < FLAT
end

local function paint(mesh: MeshPart, surface: SurfaceAppearance, color: string)
	if color == "" then return end

	mesh.TextureID = color
	if surface.AlphaMode == Enum.AlphaMode.Transparency then mesh.Transparency = math.max(mesh.Transparency, CUT_OUT) end
	if surface.Color ~= Color3.new(1, 1, 1) and MapCodec.keepsTint(mesh, surface) then mesh:SetAttribute(MapFormat.tint, surface.Color) end
end

-- A box in place of a mesh would wall off whatever the mesh went around, so it is neither seen nor met.
local function hide(parts: { [any]: boolean })
	for part in pairs(parts) do
		part.Transparency = 1
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
	end
end

local function connect(classes, made: { Instance }, pause: () -> ())
	for _, entry in ipairs(classes) do
		for name, column in pairs(entry.columns) do
			if column.property.type ~= "reference" then continue end

			for index, id in ipairs(entry.ids) do
				local target = made[column.values[index]]
				if target == nil then continue end

				-- A PrimaryPart outside of its model, a weld to a light: the engine says no and the link stays empty.
				pcall(function()
					(made[id] :: any)[name] = target
				end)
				pause()
			end
		end
	end
end

local function readTags(reader, context, made: { Instance })
	for _ = 1, reader:atMost(100, "tags") do
		local tag = context.string(reader:varint())
		if not MapSchema.tags[tag] then error(`the tag {tag} is not allowed on a map`, 0) end

		for _, id in ipairs(readIds(reader, reader:atMost(context.total, "tagged instances"), context.total)) do made[id]:AddTag(tag) end
	end
end

local function readAttributes(reader, context, made: { Instance }, depths: { number })
	for _ = 1, reader:atMost(200, "attributes") do
		local name = context.string(reader:varint())
		local typeName = TYPES[reader:u8()]
		local known = MapSchema.attributes[name] or MapSchema.lighting[name] or MapSchema.clouds[name]
		if known == nil then error(`the attribute {name} is not allowed on a map`, 0) end

		for _, id in ipairs(readIds(reader, reader:atMost(context.total, "instances with an attribute"), context.total)) do
			local instance = made[id]
			local parent = instance.Parent
			local property = MapSchema.attributesFor(instance.Name, instance.ClassName, parent and parent.Name, depths[id])[name]
			if property == nil or property.type ~= typeName then error(`{instance.Name} cannot carry the attribute {name}`, 0) end

			instance:SetAttribute(name, READ[typeName](reader, property, context))
		end
	end
end

local function readHeader(reader, context): ({ any }, { number }, { string })
	local total = context.total
	local classes, seen = {}, table.create(total, false)

	for _ = 1, reader:atMost(200, "classes") do
		local name = context.string(reader:varint())
		if MapSchema.classes[name] == nil then error(`{name} is not allowed on a map`, 0) end

		local ids = readIds(reader, reader:atMost(total, "instances of one class"), total)

		for _, id in ipairs(ids) do
			if seen[id] then error("the file describes an instance twice", 0) end
			seen[id] = true
		end

		table.insert(classes, {
			name = name,
			ids = ids,
			columns = {},
		})
	end

	for id = 1, total do
		if not seen[id] then error("the file leaves an instance without a class", 0) end
	end

	local parents, names = { 0 }, table.create(total)

	for id = 2, total do
		local parent = id - reader:varint()
		if parent < 1 or parent >= id then error("the file has a broken tree", 0) end

		parents[id] = parent
	end

	for id = 1, total do names[id] = context.string(reader:varint()) end

	return classes, parents, names
end

-- Raises an error that says what is wrong with the file, so call it through pcall.
function MapCodec.decode(file: buffer, pause: (() -> ())?, onStep: OnStep?): (Folder, Report)
	local rest = pause or function() end
	local step = onStep or function() end
	local report = newReport()
	local reader = Reader.new(unpack(file))
	local strings = readStrings(reader)
	local total = reader:atMost(MapSchema.limits.instances, "instances")
	local solids = readSolids(reader)

	local context = {
		total = total,
		solids = #solids,
		string = function(id: number): string
			return strings[id] or error("the file names a text it does not have", 0)
		end,
	}

	local classes, parents, names = readHeader(reader, context)
	for _, entry in ipairs(classes) do report.classes[entry.name] = #entry.ids end
	report.instances = total

	if report.classes[MapSchema.root] == nil or classes[1] == nil then error("the file has no map folder", 0) end

	readColumns(reader, classes, context, rest)

	local made, missing, painted = build(classes, total, solids, report, rest, step)
	dress(classes, made, missing, rest)
	hide(missing)

	local depths = { 0 }

	for id, instance in ipairs(made) do
		instance.Name = names[id]
		step("parts", id, total)
		rest()
		if id == 1 then continue end

		depths[id] = depths[parents[id]] + 1
		if depths[id] > MapSchema.limits.depth then error("the folders of the map lie too deep", 0) end

		-- The engine raises an error for a SurfaceAppearance on anything else, and a missing mesh is a Part by now.
		local parent = made[parents[id]]
		if instance:IsA("SurfaceAppearance") and not parent:IsA("MeshPart") then continue end

		if painted[instance] ~= nil then paint(parent, instance, painted[instance]) else instance.Parent = parent end
	end

	if not made[1]:IsA(MapSchema.root) then error("the map is not a folder", 0) end

	connect(classes, made, rest)
	readTags(reader, context, made)
	readAttributes(reader, context, made, depths)

	local ground = MapTerrain.read(reader, rest)
	if ground ~= nil then ground.Parent = made[1] end

	return made[1] :: Folder, report
end

return MapCodec
