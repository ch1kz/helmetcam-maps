local GeometryService = game:GetService("GeometryService")

local MapSchema = require(script.Parent.MapSchema)

-- A union as the parts it was made of, which the game puts together again. Its finished geometry stays out of the file:
-- Roblox asks not to load meshes from other sites, they come around its moderation.
local MapSolids = {}

export type Operand = {
	shape: Enum.PartType?,
	solid: number?,
	negative: boolean,
	painted: boolean,
	frame: CFrame,
	size: Vector3,
	color: Color3,
	material: Enum.Material,
}

export type Solid = {
	intersects: boolean,
	operands: { Operand },
}

-- Takes a union apart: what it was made of and what was cut out. Only a plugin can.
export type Separate = (PartOperation) -> ({ BasePart }, { BasePart })

local DEEPEST = 12
local SAME = 1e-4
local POSITION_GRAIN = 1e4
local ROTATION_GRAIN = 1e5
local INNER = 0

local NEGATIVE = 1
local PAINTED = 2

local SHAPES = {
	WedgePart = Enum.PartType.Wedge,
	CornerWedgePart = Enum.PartType.CornerWedge,
}

-- Nobody sees or meets what is only a step to the finished union.
local DRAFT = {
	SplitApart = false,
	CollisionFidelity = Enum.CollisionFidelity.Box,
	RenderFidelity = Enum.RenderFidelity.Precise,
}

local function rounded(value: Vector3, grain: number): Vector3
	return Vector3.new(math.round(value.X * grain) / grain, math.round(value.Y * grain) / grain, math.round(value.Z * grain) / grain)
end

-- The same union in two places differs in the last digits, and would be stored and built twice.
local function steady(frame: CFrame): CFrame
	return CFrame.fromMatrix(rounded(frame.Position, POSITION_GRAIN), rounded(frame.XVector, ROTATION_GRAIN), rounded(frame.YVector, ROTATION_GRAIN))
end

-- `keep` stores a union that is a part of this one and answers with its number. Answers nil for a union made of
-- something that is not a plain part.
function MapSolids.take(union: PartOperation, separate: Separate, keep: (Solid) -> number, depth: number?): Solid?
	local level = depth or 1
	if level > DEEPEST then return nil end

	local ok, added, cut = pcall(separate, union)
	if not ok or #added == 0 or #added + #cut > MapSchema.limits.operandsOfOne then return nil end

	local operands: { Operand } = {}

	for index, part in ipairs(table.move(cut, 1, #cut, #added + 1, table.clone(added))) do
		local shape = if part:IsA("Part") then part.Shape else SHAPES[part.ClassName]
		local inner = if part:IsA("PartOperation") then MapSolids.take(part, separate, keep, level + 1) else nil
		if shape == nil and inner == nil then return nil end

		table.insert(operands, {
			shape = shape,
			solid = if inner ~= nil then keep(inner) else nil,
			negative = index > #added,
			painted = part:IsA("PartOperation") and part.UsePartColor,
			frame = steady(union.CFrame:ToObjectSpace(part.CFrame)),
			size = rounded(part.Size, POSITION_GRAIN),
			color = part.Color,
			material = part.Material,
		})
	end

	return {
		intersects = union:IsA("IntersectOperation"),
		operands = operands,
	}
end

function MapSolids.write(writer, solid: Solid)
	writer:u8(if solid.intersects then 1 else 0)
	writer:varint(#solid.operands)

	for _, operand in ipairs(solid.operands) do
		writer:u8(if operand.shape ~= nil then operand.shape.Value + 1 else INNER)
		if operand.solid ~= nil then writer:varint(operand.solid) end

		writer:u8((if operand.negative then NEGATIVE else 0) + (if operand.painted then PAINTED else 0))
		writer:frame(operand.frame)
		writer:vector(operand.size)
		writer:color(operand.color)
		writer:u16(operand.material.Value)
	end
end

-- `number` is the place of this union in the file: the ones it is made of come before it, so none contains itself.
function MapSolids.read(reader, number: number): Solid
	local intersects = reader:u8() == 1
	local operands: { Operand } = {}

	for index = 1, reader:atMost(MapSchema.limits.operandsOfOne, "parts in one union") do
		local kind = reader:u8()
		local shape = if kind ~= INNER then Enum.PartType:FromValue(kind - 1) else nil
		local solid = if kind == INNER then reader:varint() else nil
		if shape == nil and (solid == nil or solid < 1 or solid >= number) then error("a union in the file is made of nothing", 0) end

		local flags = reader:u8()

		operands[index] = {
			shape = shape,
			solid = solid,
			negative = bit32.btest(flags, NEGATIVE),
			painted = bit32.btest(flags, PAINTED),
			frame = reader:frame(MapSchema.largest),
			size = reader:vector(MapSchema.largest):Max(Vector3.one * MapSchema.smallest),
			color = reader:color(),
			material = Enum.Material:FromValue(reader:u16()) or Enum.Material.Plastic,
		}
	end

	return {
		intersects = intersects,
		operands = operands,
	}
end

-- A union inside of another one is built again for each of them, so what counts is the work, not the bytes: a small file
-- could otherwise ask for unions of unions without end.
function MapSolids.check(solids: { Solid })
	local limits = MapSchema.limits
	if #solids > limits.solids then error(`{#solids} different unions, the limit is {limits.solids}`, 0) end

	local work, total = {}, 0

	for number, solid in ipairs(solids) do
		work[number] = 1
		for _, operand in ipairs(solid.operands) do work[number] += if operand.solid ~= nil then work[operand.solid] else 1 end

		total += work[number]
		if total > limits.operands then error(`the unions are made of more than {limits.operands} parts`, 0) end
	end
end

local function materialise(operand: Operand, solids: { Solid }): BasePart
	local part: any

	if operand.solid ~= nil then
		part = MapSolids.build(solids, operand.solid, DRAFT)
		part.UsePartColor = operand.painted
	else
		part = Instance.new("Part")
		part.Shape = operand.shape
	end

	part.Size = operand.size
	part.CFrame = operand.frame
	part.Color = operand.color
	part.Material = operand.material

	return part
end

local function isOrigin(frame: CFrame): boolean
	return frame.Position.Magnitude < SAME and (frame.XVector - Vector3.xAxis).Magnitude < SAME and (frame.YVector - Vector3.yAxis).Magnitude < SAME
end

local function around(operands: { Operand }): Part
	local reach = Vector3.zero

	for _, operand in ipairs(operands) do
		if operand.negative then continue end

		local frame, half = operand.frame, operand.size / 2
		reach = reach:Max(frame.Position:Abs() + frame.XVector:Abs() * half.X + frame.YVector:Abs() * half.Y + frame.ZVector:Abs() * half.Z)
	end

	local block = Instance.new("Part")
	block.Size = reach * 2 + Vector3.one

	return block
end

-- Yields. The result stands at the origin, where the first part of every step passes its frame on: with no part in the
-- frame of the union, cutting a block around it down to the union gives it back.
function MapSolids.build(solids: { Solid }, number: number, options: { [string]: any }): PartOperation
	local solid = solids[number]
	local added, cut = {}, {}
	local main: BasePart? = nil

	for _, operand in ipairs(solid.operands) do
		local part = materialise(operand, solids)

		if operand.negative then
			table.insert(cut, part)
		elseif main == nil and not solid.intersects and isOrigin(operand.frame) then
			main = part
		else
			table.insert(added, part)
		end
	end

	local steps = {}
	local framed = main ~= nil

	if solid.intersects then
		main, framed = around(solid.operands), true
		table.insert(steps, {
			method = "IntersectAsync",
			tools = added,
		})
	else
		if main == nil then main = table.remove(added, 1) end

		if #added > 0 then
			table.insert(steps, {
				method = "UnionAsync",
				tools = added,
			})
		end
	end

	if #cut > 0 then
		table.insert(steps, {
			method = "SubtractAsync",
			tools = cut,
		})
	end

	if not framed or #steps == 0 then
		table.insert(steps, {
			method = "IntersectAsync",
			main = around(solid.operands),
		})
	end

	local current: any = main

	for index, step in ipairs(steps) do
		local how = if index == #steps then options else DRAFT
		current = (GeometryService :: any)[step.method](GeometryService, step.main or current, step.tools or { current }, how)[1]
		if current == nil then error("nothing is left of a union", 0) end
	end

	return current
end

return MapSolids
