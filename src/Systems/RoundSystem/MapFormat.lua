local DoorConfig = require(script.Parent.Parent.DoorSystem.DoorConfig)
local GlassConfig = require(script.Parent.Parent.GlassSystem.GlassConfig)

local MapFormat = {}

MapFormat.version = 1
MapFormat.attribute = "Format"
MapFormat.tint = "TextureTint"

MapFormat.folder = {
	spawns = "Spawns",
	world = "World",
	props = "Props",
	doors = "Doors",
	glass = "Glass",
	lights = "Lights",
	sounds = "Sounds",
	collision = "Collision",
	lighting = "Lighting",
	terrain = "Terrain",
	sea = "Sea",
	npcs = "Npcs",
}

-- Read by the server while the map loads; everything else goes into the world.
MapFormat.kept = {
	[MapFormat.folder.lighting] = true,
	[MapFormat.folder.terrain] = true,
	[MapFormat.folder.sea] = true,
	[MapFormat.folder.npcs] = true,
}

MapFormat.everyone = "FFA"
MapFormat.sides = { "SideA", "SideB" }

-- Inside Collision: Clip stops bodies and lets rounds through to the object it stands around, Barriers are the
-- edge of the map and stop nothing but players.
MapFormat.clip = "Clip"
MapFormat.barriers = "Barriers"

MapFormat.door = {
	sideAttribute = "HingeSide",
	thickest = 1.2,
	lowest = 2,
}

-- Terrain is one TerrainRegion or a folder of them.
local TERRAIN_CLASS = "TerrainRegion"

local function isKnown(name: string): boolean
	for _, known in pairs(MapFormat.folder) do
		if known == name then return true end
	end

	return false
end

local function fits(child: Instance): boolean
	return child.ClassName == "Folder" or child.Name == MapFormat.folder.terrain and child.ClassName == TERRAIN_CLASS
end

function MapFormat.terrainRegions(map: Instance): { TerrainRegion }
	local ground = map:FindFirstChild(MapFormat.folder.terrain)
	if ground == nil then return {} end

	return if ground.ClassName == TERRAIN_CLASS then { ground } else ground:GetChildren()
end

function MapFormat.itemsIn(folder: Instance): { Instance }
	local items = {}

	for _, child in ipairs(folder:GetChildren()) do
		if child:IsA("Folder") then
			local inner = MapFormat.itemsIn(child)
			table.move(inner, 1, #inner, #items + 1, items)
		elseif child:IsA("BasePart") or child:IsA("Model") then
			table.insert(items, child)
		end
	end

	return items
end

local function sorted(size: Vector3): (number, number, number)
	local sizes = { size.X, size.Y, size.Z }
	table.sort(sizes)

	return sizes[1], sizes[2], sizes[3]
end

function MapFormat.leafOf(item: Instance): BasePart?
	if item:IsA("BasePart") then return item end
	if not item:IsA("Model") then return nil end
	if item.PrimaryPart ~= nil then return item.PrimaryPart end

	local best, bestArea = nil, 0

	for _, part in ipairs(item:GetDescendants()) do
		if not part:IsA("BasePart") then continue end

		local _, middle, widest = sorted(part.Size)
		if middle * widest > bestArea then best, bestArea = part, middle * widest end
	end

	return best
end

local function spawnProblems(spawns: Instance, report: (string) -> ())
	local counts = {
		[MapFormat.everyone] = 0,
		[MapFormat.sides[1]] = 0,
		[MapFormat.sides[2]] = 0,
	}

	for _, group in ipairs(spawns:GetChildren()) do
		if counts[group.Name] == nil or not group:IsA("Folder") then
			report(`Spawns.{group.Name}: only the folders FFA, SideA and SideB belong here`)
			continue
		end

		for _, point in ipairs(group:GetChildren()) do
			if point:IsA("SpawnLocation") then
				counts[group.Name] += 1
			else
				report(`Spawns.{group.Name}.{point.Name} is a {point.ClassName}, not a SpawnLocation`)
			end
		end
	end

	if counts[MapFormat.everyone] == 0 then report("Spawns.FFA has no SpawnLocation") end

	local first, second = counts[MapFormat.sides[1]], counts[MapFormat.sides[2]]
	if (first == 0) ~= (second == 0) then report("only one of SideA and SideB has spawns: a team mode needs both or neither") end
end

local function paneProblem(part: BasePart): string?
	local rules = GlassConfig.pane
	local thin, middle, widest = sorted(part.Size)

	if part.ClassName ~= "Part" or (part :: Part).Shape ~= Enum.PartType.Block then return "only a block Part can break" end
	if thin > rules.maxTunedThickness then return `is thicker than {rules.maxTunedThickness} studs` end
	if thin > rules.maxThickness and part:GetAttribute(GlassConfig.brittlenessAttribute) == nil then return `is thicker than {rules.maxThickness} studs and has no {GlassConfig.brittlenessAttribute} attribute` end
	if middle < rules.minSide or middle * widest < rules.minArea then return "is too small to break" end

	return nil
end

local function doorProblem(item: Instance): string?
	local leaf = MapFormat.leafOf(item)
	if leaf == nil then return "has no part to swing" end
	if leaf:HasTag(DoorConfig.gate.tag) or leaf:HasTag(DoorConfig.gate.buttonTag) then return nil end

	local thin, middle = sorted(leaf.Size)
	if thin > MapFormat.door.thickest or middle < MapFormat.door.lowest then return "is not shaped like a door leaf, a part that does not swing belongs in World" end

	return nil
end

-- Not a problem by itself, a barrel may be there to be pushed over; most often it is a part somebody forgot to anchor.
function MapFormat.looseParts(map: Instance): { BasePart }
	local held, loose = {}, {}
	local all = map:GetDescendants()
	local npcs = map:FindFirstChild(MapFormat.folder.npcs)

	for _, joint in ipairs(all) do
		if not joint:IsA("JointInstance") and not joint:IsA("WeldConstraint") then continue end

		if joint.Part0 ~= nil then held[joint.Part0] = true end
		if joint.Part1 ~= nil then held[joint.Part1] = true end
	end

	for _, part in ipairs(all) do
		if not part:IsA("BasePart") or part.Anchored or held[part] then continue end
		if npcs == nil or not part:IsDescendantOf(npcs) then table.insert(loose, part) end
	end

	return loose
end

-- `hasGround`: the map stands on terrain that is not in its folder yet.
function MapFormat.problems(map: Instance, hasGround: boolean?): { string }
	local found = {}
	local seen = {}
	local names = MapFormat.folder

	local function report(text: string)
		table.insert(found, text)
	end

	if map:GetAttribute(MapFormat.attribute) ~= MapFormat.version then report(`the {MapFormat.attribute} attribute is not {MapFormat.version}`) end

	for _, child in ipairs(map:GetChildren()) do
		if not isKnown(child.Name) then
			report(`{child.Name} is not a folder of the format, put it into World or Props`)
		elseif not fits(child) then
			report(`{child.Name} is a {child.ClassName}, not a Folder`)
		elseif seen[child.Name] then
			report(`there are two {child.Name}`)
		end

		seen[child.Name] = true
	end

	if not seen[names.world] and not seen[names.terrain] and not hasGround then report("there is neither World nor Terrain") end

	local spawns = map:FindFirstChild(names.spawns)
	if spawns ~= nil then spawnProblems(spawns, report) else report("there is no Spawns folder") end

	local glass = map:FindFirstChild(names.glass)
	for _, pane in ipairs(if glass ~= nil then glass:GetDescendants() else {}) do
		local problem = if pane:IsA("BasePart") then paneProblem(pane) else nil
		if problem ~= nil then report(`Glass: {pane.Name} {problem}`) end
	end

	local doors = map:FindFirstChild(names.doors)
	for _, item in ipairs(if doors ~= nil then MapFormat.itemsIn(doors) else {}) do
		local problem = doorProblem(item)
		if problem ~= nil then report(`Doors: {item.Name} {problem}`) end
	end

	return found
end

return MapFormat
