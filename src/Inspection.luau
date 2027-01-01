local Workspace = game:GetService("Workspace")

local Place = require(script.Parent.Place)
local Unions = require(script.Parent.Unions)

local Systems = script.Parent.Systems
local MapCodec = require(Systems.UserMapSystem.MapCodec)
local MapFormat = require(Systems.RoundSystem.MapFormat)
local MapReview = require(Systems.UserMapSystem.MapReview)
local MapSchema = require(Systems.UserMapSystem.MapSchema)

-- Packs the map and tells what stops it, what will be missing from it and how big it came out.
local Inspection = {}

export type Finding = {
	kind: "problem" | "warning" | "fact",
	text: string,
	select: { Instance }?,
	switchesTerrain: boolean?,
}

export type Result = {
	file: buffer?,
	ready: boolean,
	findings: { Finding },
}

local BUDGET = 0.05
local SHOWN = 12
local SPAWNS = 16
local SIDE_SPAWNS = 8

local ADVICE = {
	NegateOperation = "finish the union it belongs to",
	MeshPart = "it has no asset of Roblox, upload the mesh first",
	ScreenGui = "signs are a SurfaceGui on a part",
	TextButton = "signs are only read, use a TextLabel",
	TextBox = "signs are only read, use a TextLabel",
	ImageButton = "signs are only read, use an ImageLabel",
	VideoFrame = "signs carry texts and pictures",
	ViewportFrame = "signs carry texts and pictures",
	Script = "maps have no scripts of their own",
	LocalScript = "maps have no scripts of their own",
	ModuleScript = "maps have no scripts of their own",
	Humanoid = "maps have no characters",
}

-- What a map can have more of than most phones carry.
local HEAVY = {
	parts = "parts",
	lights = "lights",
	shadowLights = "lights with shadows",
	emitters = "particle effects",
	decals = "pictures and textures",
}

local function bytes(size: number): string
	return if size < 1e6 then `{math.max(1, math.round(size / 1000))} KB` else string.format("%.1f MB", size / 1e6)
end

local function instancesOf(map: Folder, class: string): { Instance }
	local found = {}

	for _, instance in map:GetDescendants() do
		if instance.ClassName == class and (class ~= "MeshPart" or MapSchema.asset(instance.MeshId) == nil) then table.insert(found, instance) end
	end

	return found
end

local function leftOutOf(map: Folder, report, add: (string, string, { Instance }?) -> ())
	local classes = {}
	for class in report.skipped do table.insert(classes, class) end

	table.sort(classes, function(a, b)
		return report.skipped[a] > report.skipped[b]
	end)

	for _, class in classes do
		local advice = ADVICE[class]
		add("warning", `{report.skipped[class]} {class} will not be in the game{if advice ~= nil then `: {advice}` else ""}.`, instancesOf(map, class))
	end

	for _, name in report.leftOut do
		local reason = if name == MapFormat.folder.terrain then "the terrain comes from the place itself" else "maps of players go without it"
		add("warning", `The {name} folder will not be in the game: {reason}.`)
	end

	if #report.badAssets > 0 then add("warning", `{#report.badAssets} files are on this computer and not on Roblox. Upload them to Roblox. Example: {report.badAssets[1]}`) end
end

local function surfacesOf(map: Folder, add: (string, string, { Instance }?) -> ())
	local detailed, untinted = {}, {}

	for _, surface in map:GetDescendants() do
		if not surface:IsA("SurfaceAppearance") then continue end

		local mesh = surface.Parent
		if surface.Color ~= Color3.new(1, 1, 1) and mesh:IsA("MeshPart") and not MapCodec.keepsTint(mesh, surface) then table.insert(untinted, mesh) end
		if surface.NormalMap ~= "" or surface.RoughnessMap ~= "" or surface.MetalnessMap ~= "" then table.insert(detailed, surface) end
	end

	if #detailed > 0 then add("warning", `{MapReview.count(#detailed, "SurfaceAppearance")} will show only the ColorMap and the Color, without the other maps. Roblox does not let the game load them yet.`, detailed) end
	if #untinted > 0 then add("warning", `{MapReview.count(#untinted, "double-sided MeshPart")} will show the texture without the Color of the SurfaceAppearance. Turn off DoubleSided to keep the Color.`, untinted) end
end

local function unionsOf(report, add: (string, string, { Instance }?) -> ())
	local lost, long = report.lostUnions, report.longTexts
	if #lost > 0 then add("warning", `{MapReview.count(#lost, "union")} will not be in the game: Studio cannot separate them into parts. Export them and import them as meshes.`, lost) end
	if #long > 0 then add("warning", `{MapReview.count(#long, "text")} will be cut after {MapSchema.limits.textLength} characters.`, long) end

	-- A running game may not write this one property of a union.
	local smooth = {}

	for union in report.unions do
		if union.SmoothingAngle > 0 then table.insert(smooth, union) end
	end

	if #smooth > 0 then add("warning", `{MapReview.count(#smooth, "union")} will lose SmoothingAngle. The edges will be sharp.`, smooth) end

	local changed = Unions.changed(report.solids, report.unions)
	if #changed > 0 then add("warning", `{MapReview.count(#changed, "union")} will look different: the size was changed after the union was made. Separate the union, change the parts and make the union again.`, changed) end
end

local function heavinessOf(summary: MapReview.Summary, add: (string, string) -> ())
	local heavy = {}

	for field, what in HEAVY do
		local most = (MapSchema.heavy :: any)[field]
		local count = (summary :: any)[field]
		if count > most then table.insert(heavy, `{count} {what} (maximum {most})`) end
	end

	if #heavy == 0 then return end

	table.sort(heavy)
	add("warning", `More than the recommended maximum for phones: {table.concat(heavy, ", ")}.`)
end

local function spawnsOf(summary: MapReview.Summary, add: (string, string) -> ())
	local everyone = summary.spawns[MapFormat.everyone]
	local first, second = summary.spawns[MapFormat.sides[1]], summary.spawns[MapFormat.sides[2]]

	if everyone > 0 and everyone < SPAWNS then add("warning", `{everyone} spawn points in FFA. The recommended number is {SPAWNS}.`) end
	if first > 0 and second > 0 and math.min(first, second) < SIDE_SPAWNS then add("warning", `{first} and {second} spawn points for the teams. The recommended number is {SIDE_SPAWNS} for each team.`) end
end

function Inspection.run(map: Folder): Result
	local findings: { Finding } = {}

	local function add(kind: any, text: string, select: { Instance }?)
		table.insert(findings, {
			kind = kind,
			text = text,
			select = select,
		})
	end

	local terrain = Workspace.Terrain
	local hasTerrain = terrain:CountCells() > 0
	local takesTerrain = hasTerrain and Place.takesTerrain(map)

	local problems, summary = MapReview.problems(map, takesTerrain)
	for index = 1, math.min(#problems, SHOWN) do add("problem", problems[index]) end
	if #problems > SHOWN then add("problem", `and {#problems - SHOWN} more`) end

	local packed, file, report = pcall(MapCodec.encode, map, MapCodec.pacer(BUDGET), {
		terrain = if takesTerrain then terrain else nil,
		separate = Unions.separate,
	})

	if not packed then
		add("problem", tostring(file))
	elseif buffer.len(file) > MapSchema.limits.packedBytes then
		add("problem", `{bytes(buffer.len(file))}, the limit is {bytes(MapSchema.limits.packedBytes)}`)
	end

	local ready = true
	for _, finding in findings do ready = ready and finding.kind ~= "problem" end

	local loose = MapFormat.looseParts(map)
	if #loose > 0 then add("warning", `{MapReview.count(#loose, "part")} not anchored. Parts that are not anchored fall.`, loose) end

	spawnsOf(summary, add)
	heavinessOf(summary, add)

	if packed then
		leftOutOf(map, report, add)
		surfacesOf(map, add)
		unionsOf(report, add)

		if report.terrain.missed then add("warning", "Some terrain will not be in the game: it is too far from the parts of the map.") end
	end

	add("fact", `{MapReview.describe(summary)}.`)
	if packed then add("fact", `{bytes(buffer.len(file))} of {bytes(MapSchema.limits.packedBytes)}.`) end

	if hasTerrain then
		table.insert(findings, {
			kind = "fact",
			text = if takesTerrain then "The terrain of this place is included in the map." else "The terrain of this place is not included in the map.",
			switchesTerrain = true,
		})
	end

	return {
		file = if packed then file else nil,
		ready = ready,
		findings = findings,
	}
end

return Inspection
