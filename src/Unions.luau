local Systems = script.Parent.Systems
local MapSolids = require(Systems.UserMapSystem.MapSolids)
local runWorkers = require(Systems.UserMapSystem.Workers)

-- A game cannot take a union apart, a plugin can: the file carries the parts, and the game puts them together again.
local Unions = {}

local THREADS = 8
local SLACK = 0.05
local SLACK_SHARE = 0.01

local TRIAL = {
	SplitApart = false,
	CollisionFidelity = Enum.CollisionFidelity.Box,
	RenderFidelity = Enum.RenderFidelity.Precise,
}

local tool: Plugin

function Unions.setup(plugin: Plugin)
	tool = plugin
end

-- Works on a copy outside of the place, so there is nothing to undo.
function Unions.separate(union: PartOperation): ({ BasePart }, { BasePart })
	local copy = union:Clone()
	copy:ClearAllChildren()

	local added, cut = {}, {}
	for _, part in tool:Separate({ copy }) do table.insert(if part:IsA("NegateOperation") then cut else added, part) end

	return added, if #cut > 0 then tool:Negate(cut) :: any else cut
end

local function differs(built: Vector3, wanted: Vector3): boolean
	local slack = Vector3.one * SLACK + wanted * SLACK_SHARE

	return (built - wanted):Abs():Max(slack) ~= slack
end

-- Puts every different union together the way the game will and answers with the ones that came out another size, or
-- not at all. That happens to unions stretched after they were made.
function Unions.changed(solids: { MapSolids.Solid }, unions: { [Instance]: number }): { Instance }
	local numbers, sample = {}, {}

	for union, number in unions do
		if sample[number] ~= nil then continue end

		sample[number] = union
		table.insert(numbers, number)
	end

	local wrong = {}

	runWorkers(#numbers, THREADS, function(index)
		local number = numbers[index]
		local ok, built = pcall(MapSolids.build, solids, number, TRIAL)
		wrong[number] = not ok or differs(built.Size, sample[number].Size)
	end)

	local changed = {}

	for union, number in unions do
		if wrong[number] then table.insert(changed, union) end
	end

	return changed
end

return Unions
