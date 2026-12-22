local MapFormat = require(script.Parent.Parent.RoundSystem.MapFormat)
local MapSchema = require(script.Parent.MapSchema)

-- The rules a player's map has to pass, the same before the upload and after the download.
local MapReview = {}

export type Summary = {
	instances: number,
	parts: number,
	lights: number,
	shadowLights: number,
	emitters: number,
	sounds: number,
	decals: number,
	texts: number,
	unions: number,
	terrain: boolean,
	spawns: { [string]: number },
}

local COUNTED = {
	{
		field = "instances",
		name = "instances",
	},
	{
		field = "parts",
		name = "parts",
	},
	{
		field = "lights",
		name = "lights",
	},
	{
		field = "shadowLights",
		name = "lights with shadows",
	},
	{
		field = "emitters",
		name = "particle emitters",
	},
	{
		field = "sounds",
		name = "sounds",
	},
	{
		field = "decals",
		name = "pictures and textures",
	},
	{
		field = "texts",
		name = "texts",
	},
}

local function spawnCounts(map: Instance): { [string]: number }
	local counts = {}
	local spawns = map:FindFirstChild(MapFormat.folder.spawns)

	for _, group in ipairs({ MapFormat.everyone, MapFormat.sides[1], MapFormat.sides[2] }) do
		local folder = if spawns ~= nil then spawns:FindFirstChild(group) else nil
		counts[group] = if folder ~= nil then #folder:GetChildren() else 0
	end

	return counts
end

function MapReview.summary(map: Instance): Summary
	local summary: Summary = {
		instances = 1,
		parts = 0,
		lights = 0,
		shadowLights = 0,
		emitters = 0,
		sounds = 0,
		decals = 0,
		texts = 0,
		unions = 0,
		terrain = map:FindFirstChild(MapFormat.folder.terrain) ~= nil,
		spawns = spawnCounts(map),
	}

	for _, instance in ipairs(map:GetDescendants()) do
		summary.instances += 1

		if instance:IsA("BasePart") then
			summary.parts += 1
			if instance:IsA("PartOperation") then summary.unions += 1 end
		elseif instance:IsA("Light") then
			summary.lights += 1
			if instance.Shadows then summary.shadowLights += 1 end
		elseif instance:IsA("ParticleEmitter") or instance:IsA("Fire") or instance:IsA("Smoke") then
			summary.emitters += 1
		elseif instance:IsA("Sound") then
			summary.sounds += 1
		elseif instance:IsA("Decal") or instance:IsA("ImageLabel") then
			summary.decals += 1
		elseif instance:IsA("TextLabel") then
			summary.texts += 1
		end
	end

	return summary
end

function MapReview.problems(map: Instance, hasGround: boolean?): ({ string }, Summary)
	local found = MapFormat.problems(map, hasGround)
	local summary = MapReview.summary(map)

	for _, entry in ipairs(COUNTED) do
		local count, limit = (summary :: any)[entry.field], (MapSchema.limits :: any)[entry.field]
		if count > limit then table.insert(found, `{count} {entry.name}, the limit is {limit}`) end
	end

	return found, summary
end

function MapReview.count(number: number, what: string): string
	return if number == 1 then `1 {what}` else `{number} {what}s`
end

function MapReview.describe(summary: Summary): string
	local spawns = summary.spawns
	local words = { MapReview.count(summary.parts, "part") }

	if summary.unions > 0 then table.insert(words, MapReview.count(summary.unions, "union")) end
	table.insert(words, MapReview.count(summary.lights, "light"))
	if summary.texts > 0 then table.insert(words, MapReview.count(summary.texts, "text")) end
	if summary.terrain then table.insert(words, "terrain") end
	table.insert(words, `spawns {spawns[MapFormat.everyone]} for everyone, {spawns[MapFormat.sides[1]]} and {spawns[MapFormat.sides[2]]} for the teams`)

	return table.concat(words, ", ")
end

return MapReview
