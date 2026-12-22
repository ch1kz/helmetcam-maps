local MapBytes = {}

local FULL_ROTATION = 255
local AXIS_SLACK = 1e-6

local AXES = {
	Vector3.xAxis,
	-Vector3.xAxis,
	Vector3.yAxis,
	-Vector3.yAxis,
	Vector3.zAxis,
	-Vector3.zAxis,
}

local function axisCode(axis: Vector3): number?
	for code, known in ipairs(AXES) do
		if (axis - known).Magnitude < AXIS_SLACK then return code - 1 end
	end

	return nil
end

local Writer = {}
Writer.__index = Writer

function Writer.new()
	return setmetatable({
		data = buffer.create(65536),
		at = 0,
	}, Writer)
end

function Writer:reserve(size: number): number
	local at = self.at
	local capacity = buffer.len(self.data)

	if at + size > capacity then
		while at + size > capacity do capacity *= 2 end

		local grown = buffer.create(capacity)
		buffer.copy(grown, 0, self.data, 0, at)
		self.data = grown
	end

	self.at = at + size

	return at
end

function Writer:u8(value: number)
	local at = self:reserve(1)
	buffer.writeu8(self.data, at, value)
end

function Writer:u16(value: number)
	local at = self:reserve(2)
	buffer.writeu16(self.data, at, value)
end

function Writer:f32(value: number)
	local at = self:reserve(4)
	buffer.writef32(self.data, at, value)
end

function Writer:varint(value: number)
	while value >= 128 do
		self:u8(bit32.bor(bit32.band(value, 127), 128))
		value //= 128
	end

	self:u8(value)
end

function Writer:text(value: string)
	self:varint(#value)
	local at = self:reserve(#value)
	buffer.writestring(self.data, at, value)
end

function Writer:zigzag(value: number)
	self:varint(if value < 0 then -value * 2 - 1 else value * 2)
end

function Writer:vector(value: Vector3)
	self:f32(value.X)
	self:f32(value.Y)
	self:f32(value.Z)
end

function Writer:frame(value: CFrame)
	self:vector(value.Position)

	local right, up = axisCode(value.XVector), axisCode(value.YVector)

	if right ~= nil and up ~= nil then
		self:u8(right * 6 + up)
		return
	end

	self:u8(FULL_ROTATION)
	self:vector(value.XVector)
	self:vector(value.YVector)
end

function Writer:color(value: Color3)
	for _, channel in ipairs({ value.R, value.G, value.B }) do self:u8(math.clamp(math.round(channel * 255), 0, 255)) end
end

function Writer:append(other)
	local at = self:reserve(other.at)
	buffer.copy(self.data, at, other.data, 0, other.at)
end

function Writer:finish(): buffer
	local exact = buffer.create(self.at)
	buffer.copy(exact, 0, self.data, 0, self.at)

	return exact
end

local Reader = {}
Reader.__index = Reader

function Reader.new(data: buffer)
	return setmetatable({
		data = data,
		at = 0,
	}, Reader)
end

function Reader:advance(size: number): number
	local at = self.at
	self.at = at + size

	return at
end

function Reader:u8(): number
	return buffer.readu8(self.data, self:advance(1))
end

function Reader:u16(): number
	return buffer.readu16(self.data, self:advance(2))
end

function Reader:f32(): number
	local value = buffer.readf32(self.data, self:advance(4))
	if value ~= value or math.abs(value) == math.huge then error("a number in the file is not a number", 0) end

	return value
end

function Reader:varint(): number
	local value, scale = 0, 1

	for _ = 1, 5 do
		local byte = self:u8()
		value += bit32.band(byte, 127) * scale
		if byte < 128 then return value end

		scale *= 128
	end

	return error("a count in the file is too long", 0)
end

function Reader:atMost(limit: number, what: string): number
	local value = self:varint()
	if value > limit then error(`{value} {what}, the limit is {limit}`, 0) end

	return value
end

function Reader:text(limit: number): string
	local size = self:atMost(limit, "letters in one name")

	return buffer.readstring(self.data, self:advance(size), size)
end

function Reader:zigzag(): number
	local value = self:varint()

	return if value % 2 == 1 then -(value + 1) / 2 else value / 2
end

function Reader:vector(limit: number?): Vector3
	local value = Vector3.new(self:f32(), self:f32(), self:f32())

	return if limit ~= nil then value:Max(Vector3.one * -limit):Min(Vector3.one * limit) else value
end

function Reader:frame(limit: number): CFrame
	local position = self:vector(limit)
	local code = self:u8()
	local right, up

	if code == FULL_ROTATION then
		right, up = self:vector(), self:vector()
	else
		right, up = AXES[code // 6 + 1], AXES[code % 6 + 1]
	end

	if right == nil or right:Cross(up).Magnitude < 0.5 then error("a rotation in the file is broken", 0) end

	return CFrame.fromMatrix(position, right, up):Orthonormalize()
end

function Reader:color(): Color3
	return Color3.fromRGB(self:u8(), self:u8(), self:u8())
end

MapBytes.Writer = Writer
MapBytes.Reader = Reader

return MapBytes
