local MapSchema = require(script.Parent.MapSchema)

local MapValues = {}

local FAR_OFFSET = 1e5

local function clamp(value: number, property): number
	return if property.min ~= nil then math.clamp(value, property.min, property.max) else value
end

local function readVector(reader, property): Vector3
	return Vector3.new(clamp(reader:f32(), property), clamp(reader:f32(), property), clamp(reader:f32(), property))
end

local TYPES = {
	"boolean", "number", "string", "asset", "Color3", "Vector3", "Vector2", "CFrame", "EnumItem", "NumberRange",
	"NumberSequence", "ColorSequence", "PhysicalProperties", "reference", "text", "solid", "UDim", "UDim2", "Rect", "Font",
}

local TYPE_ID = {}
for id, name in ipairs(TYPES) do TYPE_ID[name] = id end

-- Each writer takes (writer, value, context), each reader (reader, property, context). References stay ids until
-- every instance exists.
local WRITE = {}
local READ = {}

MapValues.types = TYPES
MapValues.typeId = TYPE_ID
MapValues.write = WRITE
MapValues.read = READ

function WRITE.boolean(writer, value)
	writer:u8(if value then 1 else 0)
end

function READ.boolean(reader)
	return reader:u8() == 1
end

function WRITE.number(writer, value)
	writer:f32(value)
end

function READ.number(reader, property)
	return clamp(reader:f32(), property)
end

function WRITE.string(writer, value, context)
	writer:varint(context.stringId(value))
end

function READ.string(reader, _, context)
	return context.string(reader:varint())
end

WRITE.asset = WRITE.string

function READ.asset(reader, _, context)
	local text = context.string(reader:varint())

	return MapSchema.asset(text) or error(`{text} is not an asset of Roblox`, 0)
end

function WRITE.Color3(writer, value)
	writer:color(value)
end

function READ.Color3(reader)
	return reader:color()
end

function WRITE.Vector3(writer, value)
	writer:vector(value)
end

READ.Vector3 = readVector

function WRITE.Vector2(writer, value)
	writer:f32(value.X)
	writer:f32(value.Y)
end

function READ.Vector2(reader)
	return Vector2.new(reader:f32(), reader:f32())
end

function WRITE.CFrame(writer, value)
	writer:frame(value)
end

function READ.CFrame(reader, property)
	return reader:frame(property.max)
end

function WRITE.EnumItem(writer, value)
	writer:u16(value.Value)
end

function READ.EnumItem(reader, property)
	local value = reader:u16()

	return property.enum:FromValue(value) or error(`{tostring(property.enum)} has no item {value}`, 0)
end

function WRITE.NumberRange(writer, value)
	writer:f32(value.Min)
	writer:f32(value.Max)
end

function READ.NumberRange(reader)
	local low, high = reader:f32(), reader:f32()

	return NumberRange.new(math.min(low, high), math.max(low, high))
end

function WRITE.NumberSequence(writer, value)
	writer:u8(#value.Keypoints)

	for _, point in ipairs(value.Keypoints) do
		writer:f32(point.Time)
		writer:f32(point.Value)
		writer:f32(point.Envelope)
	end
end

function READ.NumberSequence(reader)
	local points = {}
	for _ = 1, reader:u8() do table.insert(points, NumberSequenceKeypoint.new(reader:f32(), reader:f32(), reader:f32())) end

	return NumberSequence.new(points)
end

function WRITE.ColorSequence(writer, value)
	writer:u8(#value.Keypoints)

	for _, point in ipairs(value.Keypoints) do
		writer:f32(point.Time)
		WRITE.Color3(writer, point.Value)
	end
end

function READ.ColorSequence(reader)
	local points = {}
	for _ = 1, reader:u8() do table.insert(points, ColorSequenceKeypoint.new(reader:f32(), READ.Color3(reader))) end

	return ColorSequence.new(points)
end

function WRITE.PhysicalProperties(writer, value)
	writer:u8(if value == nil then 0 else 1)
	if value == nil then return end

	for _, number in ipairs({ value.Density, value.Friction, value.Elasticity, value.FrictionWeight, value.ElasticityWeight }) do
		writer:f32(number)
	end
end

function READ.PhysicalProperties(reader)
	if reader:u8() == 0 then return nil end

	return PhysicalProperties.new(reader:f32(), reader:f32(), reader:f32(), reader:f32(), reader:f32())
end

function WRITE.reference(writer, value, context)
	writer:varint(if value ~= nil then context.idOf[value] or 0 else 0)
end

function READ.reference(reader, _, context)
	return reader:atMost(context.total, "as the number of an instance")
end

WRITE.text = WRITE.string
READ.text = READ.string

function WRITE.solid(writer, value)
	writer:varint(value)
end

function READ.solid(reader, _, context)
	local number = reader:varint()
	if number < 1 or number > context.solids then error("the file names a union it does not have", 0) end

	return number
end

local function readOffset(reader): number
	return math.clamp(reader:f32(), -FAR_OFFSET, FAR_OFFSET)
end

function WRITE.UDim(writer, value)
	writer:f32(value.Scale)
	writer:f32(value.Offset)
end

function READ.UDim(reader)
	return UDim.new(readOffset(reader), readOffset(reader))
end

function WRITE.UDim2(writer, value)
	WRITE.UDim(writer, value.X)
	WRITE.UDim(writer, value.Y)
end

function READ.UDim2(reader)
	return UDim2.new(READ.UDim(reader), READ.UDim(reader))
end

function WRITE.Rect(writer, value)
	WRITE.Vector2(writer, value.Min)
	WRITE.Vector2(writer, value.Max)
end

function READ.Rect(reader)
	return Rect.new(readOffset(reader), readOffset(reader), readOffset(reader), readOffset(reader))
end

function WRITE.Font(writer, value, context)
	writer:varint(context.stringId(value.Family))
	writer:u16(value.Weight.Value)
	writer:u8(value.Style.Value)
end

function READ.Font(reader, _, context)
	local family = MapSchema.asset(context.string(reader:varint()))
	if family == nil or family == "" then error("a font in the file is not an asset of Roblox", 0) end

	return Font.new(family, Enum.FontWeight:FromValue(reader:u16()) or Enum.FontWeight.Regular, Enum.FontStyle:FromValue(reader:u8()) or Enum.FontStyle.Normal)
end

return MapValues
