local Workspace = game:GetService("Workspace")

local MapBytes = require(script.Parent.MapBytes)
local MapSchema = require(script.Parent.MapSchema)

local MapTerrain = {}

export type Found = {
	chunks: number,
	cells: number,
	missed: boolean,
}

MapTerrain.colourPrefix = "Colour"
MapTerrain.cornerAttribute = "Corner"

local CELL = 4
local EDGE = 32
local CELLS = EDGE ^ 3
local FARTHEST = 150
local CHANNELS = { "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }

-- Far outside of every map, in cells. A cube is written here, copied into a TerrainRegion and wiped within one step
-- without a yield, so nobody ever sees or receives it.
local STAGE = Vector3.new(20000, 0, 20000)

local AROUND = {
	Vector3.xAxis,
	-Vector3.xAxis,
	Vector3.yAxis,
	-Vector3.yAxis,
	Vector3.zAxis,
	-Vector3.zAxis,
}

local function boxAt(corner: Vector3): Region3
	return Region3.new(corner * CELL, (corner + Vector3.one * EDGE) * CELL)
end

local function writeCube(writer, voxels, paletteId: (Enum.Material) -> number): number
	local materials, solids, liquids = voxels.SolidMaterial, voxels.SolidOccupancy, voxels.LiquidOccupancy
	local lastMaterial, lastSolid, lastLiquid = nil, 0, 0
	local run, cells = 0, 0

	local function flush()
		if run == 0 then return end

		writer:varint(run)
		writer:u8(paletteId(lastMaterial))
		writer:u8(math.round(lastSolid * 255))
		writer:u8(math.round(lastLiquid * 255))
	end

	for x = 1, EDGE do
		local materialsX, solidsX, liquidsX = materials[x], solids[x], liquids[x]

		for z = 1, EDGE do
			for y = 1, EDGE do
				local material, solid, liquid = materialsX[y][z], solidsX[y][z], liquidsX[y][z]
				if solid > 0 or liquid > 0 then cells += 1 end

				if material == lastMaterial and solid == lastSolid and liquid == lastLiquid then
					run += 1
					continue
				end

				flush()
				lastMaterial, lastSolid, lastLiquid, run = material, solid, liquid, 1
			end
		end
	end

	flush()

	return cells
end

-- Nothing tells where the terrain of a place lies, so it is followed from cube to cube, starting at the parts of the map.
local function follow(terrain: Terrain, map: Instance, visit: (Vector3, any) -> number, pause: () -> ())
	local queue, seen = {}, {}

	local function add(cube: Vector3)
		if seen[cube] or cube:Abs():Max(Vector3.one * FARTHEST) ~= Vector3.one * FARTHEST then return end

		seen[cube] = true
		table.insert(queue, cube)
	end

	for _, part in ipairs(map:GetDescendants()) do
		if not part:IsA("BasePart") then continue end

		local cube = (part.Position / (CELL * EDGE)):Floor()
		add(cube)
		for _, step in ipairs(AROUND) do add(cube + step) end
	end

	local index = 0

	while index < #queue do
		index += 1

		local cube = queue[index]
		local cells = visit(cube, terrain:ReadVoxelChannels(boxAt(cube * EDGE), CELL, CHANNELS))
		pause()
		if cells == 0 then continue end

		for _, step in ipairs(AROUND) do add(cube + step) end
	end
end

function MapTerrain.write(writer, terrain: Terrain?, map: Instance, pause: () -> ()): Found
	local palette, paletteIds = {}, {}
	local cubes = MapBytes.Writer.new()

	local found: Found = {
		chunks = 0,
		cells = 0,
		missed = false,
	}

	local function paletteId(material: Enum.Material): number
		local known = if MapSchema.terrainMaterials[material] then material else Enum.Material.Ground

		if paletteIds[known] == nil then
			table.insert(palette, known)
			paletteIds[known] = #palette
		end

		return paletteIds[known]
	end

	if terrain ~= nil and terrain:CountCells() > 0 then
		follow(terrain, map, function(cube, voxels)
			local start = cubes.at
			cubes:zigzag(cube.X)
			cubes:zigzag(cube.Y)
			cubes:zigzag(cube.Z)

			local cells = writeCube(cubes, voxels, paletteId)

			if cells == 0 then
				cubes.at = start
			else
				found.chunks += 1
				found.cells += cells
				if found.chunks > MapSchema.limits.terrainChunks then error(`the terrain has more than {MapSchema.limits.terrainChunks} pieces of {EDGE * CELL} studs a side`, 0) end
			end

			return cells
		end, pause)

		-- The engine leaves cells that are barely filled out of its count, so it never comes out above ours.
		found.missed = terrain:CountCells() > found.cells
	end

	writer:varint(found.chunks)
	if found.chunks == 0 or terrain == nil then return found end

	writer:varint(#palette)

	for _, material in ipairs(palette) do
		writer:u16(material.Value)
		writer:color(if material == Enum.Material.Air then Color3.new() else terrain:GetMaterialColor(material))
	end

	writer:color(terrain.WaterColor)
	for _, name in ipairs(MapSchema.waterNumbers) do writer:f32((terrain :: any)[name]) end
	writer:append(cubes)

	return found
end

local function emptyCube(value: any): { { { any } } }
	local cube = table.create(EDGE)

	for x = 1, EDGE do
		cube[x] = table.create(EDGE)
		for y = 1, EDGE do cube[x][y] = table.create(EDGE, value) end
	end

	return cube
end

local function readCube(reader, voxels, palette: { Enum.Material })
	local materials, solids, liquids = voxels.SolidMaterial, voxels.SolidOccupancy, voxels.LiquidOccupancy
	local at = 0

	while at < CELLS do
		local run = reader:varint()
		local material, solid, liquid = palette[reader:u8()], reader:u8() / 255, reader:u8() / 255
		if material == nil or run == 0 or at + run > CELLS then error("the terrain in the file is broken", 0) end

		for cell = at, at + run - 1 do
			local x, z, y = cell // (EDGE * EDGE) + 1, cell // EDGE % EDGE + 1, cell % EDGE + 1
			materials[x][y][z] = material
			solids[x][y][z] = solid
			liquids[x][y][z] = liquid
		end

		at += run
	end
end

function MapTerrain.read(reader, pause: () -> ()): Folder?
	local chunks = reader:atMost(MapSchema.limits.terrainChunks, "pieces of terrain")
	if chunks == 0 then return nil end

	local folder = Instance.new("Folder")
	folder.Name = "Terrain"

	local palette = {}

	for index = 1, reader:atMost(100, "terrain materials") do
		local material, colour = Enum.Material:FromValue(reader:u16()), reader:color()
		if material == nil or not MapSchema.terrainMaterials[material] then error("the terrain is made of an unknown material", 0) end

		palette[index] = material
		if material ~= Enum.Material.Air then folder:SetAttribute(MapTerrain.colourPrefix .. material.Name, colour) end
	end

	folder:SetAttribute("WaterColor", reader:color())
	for _, name in ipairs(MapSchema.waterNumbers) do folder:SetAttribute(name, math.clamp(reader:f32(), 0, MapSchema.fastestWater)) end

	local voxels = {
		SolidMaterial = emptyCube(Enum.Material.Air),
		SolidOccupancy = emptyCube(0),
		LiquidOccupancy = emptyCube(0),
	}

	local terrain = Workspace.Terrain
	local stage = boxAt(STAGE)
	local corner = Vector3int16.new(STAGE.X, STAGE.Y, STAGE.Z)
	local cells = Region3int16.new(corner, corner + Vector3int16.new(EDGE - 1, EDGE - 1, EDGE - 1))

	for _ = 1, chunks do
		local cube = Vector3.new(reader:zigzag(), reader:zigzag(), reader:zigzag())
		if cube:Abs():Max(Vector3.one * FARTHEST) ~= Vector3.one * FARTHEST then error("the terrain lies too far away", 0) end

		readCube(reader, voxels, palette)
		pause()

		terrain:WriteVoxelChannels(stage, CELL, voxels)
		local region = terrain:CopyRegion(cells)
		terrain:FillRegion(stage, CELL, Enum.Material.Air)

		region:SetAttribute(MapTerrain.cornerAttribute, cube * EDGE)
		region.Parent = folder
	end

	return folder
end

return MapTerrain
