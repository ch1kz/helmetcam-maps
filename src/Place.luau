local ChangeHistoryService = game:GetService("ChangeHistoryService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Selection = game:GetService("Selection")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Systems = script.Parent.Systems
local MapFormat = require(Systems.RoundSystem.MapFormat)
local MapSchema = require(Systems.UserMapSystem.MapSchema)

-- Everything the plugin does to the open place.
local Place = {}

Place.codeAttribute = "MapCode"

local NO_TERRAIN = "LeaveTerrain"
local NEW_NAME = "MyMap"

local REACH = 400
local AHEAD = 20
local FLOOR_SLOPE = 0.5
local OFF_WALL = 2
local CRATE_WALL = 0.5

Place.bullets = {
	material = {},
	hollow = {
		depth = CRATE_WALL,
	},
	stop = {
		tag = "BulletStop",
	},
	pass = {
		tag = "BulletPassthrough",
	},
}

function Place.record<T>(title: string, change: () -> T): T?
	local recording = ChangeHistoryService:TryBeginRecording(title)
	if recording == nil then return nil end

	local ok, result = pcall(change)
	ChangeHistoryService:FinishRecording(recording, if ok then Enum.FinishRecordingOperation.Commit else Enum.FinishRecordingOperation.Cancel)
	if not ok then error(result, 0) end

	return result
end

local function isMap(instance: Instance): boolean
	return instance:IsA("Folder") and instance:GetAttribute(MapFormat.attribute) ~= nil
end

function Place.mapOf(instance: Instance?): Folder?
	local current = instance

	while current ~= nil and current ~= game do
		if isMap(current) then return current :: Folder end
		current = current.Parent
	end

	return nil
end

-- The map something is selected in, then the one worked on before, then whichever the place has.
function Place.find(previous: Folder?): Folder?
	for _, instance in Selection:Get() do
		local map = Place.mapOf(instance)
		if map ~= nil then return map end
	end

	if previous ~= nil and previous:IsDescendantOf(game) and isMap(previous) then return previous end

	for _, root in { Workspace, ServerStorage } do
		for _, child in root:GetChildren() do
			if isMap(child) then return child :: Folder end
		end
	end

	return nil
end

local function folderIn(parent: Instance, name: string): Folder
	local found = parent:FindFirstChild(name)
	if found ~= nil then return found :: Folder end

	local made = Instance.new("Folder")
	made.Name = name
	made.Parent = parent

	return made
end

local function folderAt(map: Folder, path: { string }): Folder
	local folder = map
	for _, name in path do folder = folderIn(folder, name) end

	return folder
end

local function freeName(): string
	local name, number = NEW_NAME, 1

	while Workspace:FindFirstChild(name) ~= nil do
		number += 1
		name = `{NEW_NAME}{number}`
	end

	return name
end

function Place.create(template: Folder): Folder?
	return Place.record("New Helmetcam map", function()
		local map = template:Clone()
		map.Name = freeName()
		map.Parent = Workspace
		Selection:Set({ map })

		return map
	end)
end

function Place.rename(map: Folder, name: string)
	if name == "" or name == map.Name then return end

	Place.record("Rename the map", function()
		map.Name = name
	end)
end

-- The floor where the middle of the view looks, turned the way the camera looks. In front of a wall it is the floor
-- below the wall; the walls nobody sees in the game do not count.
local function aim(map: Folder): CFrame
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { map:FindFirstChild(MapFormat.folder.collision), map:FindFirstChild(MapFormat.folder.spawns) }

	local camera = Workspace.CurrentCamera
	local look = camera.CFrame.LookVector
	local hit = Workspace:Raycast(camera.CFrame.Position, look * REACH, params)
	local at = if hit ~= nil then hit.Position else camera.CFrame.Position + look * AHEAD

	if hit == nil or hit.Normal.Y < FLOOR_SLOPE then
		local above = if hit ~= nil then at + hit.Normal * OFF_WALL else at
		local floor = Workspace:Raycast(above, -Vector3.yAxis * REACH, params)
		at = if floor ~= nil then floor.Position else above
	end

	local flat = Vector3.new(look.X, 0, look.Z)

	return CFrame.lookAlong(at, if flat.Magnitude > 1e-3 then flat.Unit else Vector3.zAxis)
end

local function nextName(group: Instance): string
	local number = #group:GetChildren() + 1
	while group:FindFirstChild(string.format("Spawn%02d", number)) ~= nil do number += 1 end

	return string.format("Spawn%02d", number)
end

function Place.addSpawn(map: Folder, groupName: string)
	Place.record("Add a spawn", function()
		local group = folderAt(map, { MapFormat.folder.spawns, groupName })
		local spot = Instance.new("SpawnLocation")

		spot.Name = nextName(group)
		spot.Anchored = true
		spot.Neutral = true
		spot.Size = Vector3.new(3, 1, 3)
		spot.CFrame = aim(map) * CFrame.new(0, spot.Size.Y / 2, 0)
		spot.Transparency = 0.5
		spot.TopSurface = Enum.SurfaceType.Smooth
		spot.Parent = group

		Selection:Set({ spot })
	end)
end

function Place.addSample(map: Folder, sample: PVInstance, folderName: string)
	Place.record(`Add to {folderName}`, function()
		local item = sample:Clone()
		local box, size = nil, nil

		if item:IsA("Model") then
			box, size = item:GetBoundingBox()
		else
			box, size = (item :: BasePart).CFrame, (item :: BasePart).Size
		end

		item:PivotTo(aim(map) * CFrame.new(0, size.Y / 2, 0) * box:ToObjectSpace(item:GetPivot()))
		item.Parent = folderAt(map, { folderName })

		Selection:Set({ item })
	end)
end

local function isThing(instance: Instance): boolean
	return instance:IsA("BasePart") and not instance:IsA("Terrain") or instance:IsA("Model") and instance ~= Workspace
end

local function holdsParts(instance: Instance): boolean
	return (isThing(instance) or instance:IsA("Folder")) and (instance:IsA("BasePart") or instance:FindFirstChildWhichIsA("BasePart", true) ~= nil)
end

-- A folder of the map has its place already, so only folders from outside of it count.
function Place.selected(map: Folder): { Instance }
	local items = {}

	for _, instance in Selection:Get() do
		local outside = instance:IsA("Folder") and holdsParts(instance) and Place.mapOf(instance) == nil and not map:IsDescendantOf(instance)
		if outside or isThing(instance) then table.insert(items, instance) end
	end

	return items
end

function Place.finished(): { Instance }
	local items = {}

	for _, child in Workspace:GetChildren() do
		if holdsParts(child) then table.insert(items, child) end
	end

	return items
end

function Place.finishedInSelection(): { Instance }
	local chosen, items = {}, {}

	for _, instance in Selection:Get() do
		local stored = instance:IsDescendantOf(Workspace) or instance:IsDescendantOf(ServerStorage) or instance:IsDescendantOf(ReplicatedStorage)
		if stored and holdsParts(instance) then chosen[instance] = true end
	end

	local function insideChosen(instance: Instance): boolean
		local above = instance.Parent
		while above ~= nil and not chosen[above] do above = above.Parent end

		return above ~= nil
	end

	for instance in chosen do
		if not insideChosen(instance) then table.insert(items, instance) end
	end

	return items
end

function Place.move(map: Folder, path: { string }, items: { Instance })
	Place.record(`Move to {table.concat(path, "/")}`, function()
		local folder = folderAt(map, path)
		for _, item in items do item.Parent = folder end
	end)
end

function Place.setBullets(items: { Instance }, rule: { tag: string?, depth: number? })
	Place.record("Set what bullets do", function()
		for _, item in items do
			for _, other in Place.bullets do
				if other.tag ~= nil then item:RemoveTag(other.tag) end
			end

			if rule.tag ~= nil then item:AddTag(rule.tag) end
			item:SetAttribute("PierceDepth", rule.depth)
		end
	end)
end

export type LightingCopy = {
	taken: { string },
	missed: { string },
}

-- Clouds live under Terrain and only there, so a map carries them as attributes of a Configuration.
local function cloudsOf(clouds: Clouds): Configuration
	local settings = Instance.new("Configuration")
	settings.Name = MapSchema.cloudsName
	for property in MapSchema.clouds do settings:SetAttribute(property, (clouds :: any)[property]) end

	return settings
end

local function takeLighting(map: Folder): LightingCopy
	local folder = folderAt(map, { MapSchema.lightingFolder })
	local copy: LightingCopy = {
		taken = {},
		missed = {},
	}

	folder:ClearAllChildren()
	for property in MapSchema.lighting do folder:SetAttribute(property, (Lighting :: any)[property]) end

	for _, effect in Lighting:GetChildren() do
		local taken = MapSchema.classes[effect.ClassName] ~= nil and (effect:IsA("PostEffect") or effect:IsA("Sky") or effect:IsA("Atmosphere"))
		table.insert(if taken then copy.taken else copy.missed, effect.ClassName)
		if taken then effect:Clone().Parent = folder end
	end

	local clouds = Workspace.Terrain:FindFirstChildOfClass("Clouds")

	if clouds ~= nil then
		cloudsOf(clouds).Parent = folder
		table.insert(copy.taken, clouds.ClassName)
	end

	return copy
end

-- What the place looks like right now becomes the look of the map, whatever the map had before.
function Place.copyLighting(map: Folder): LightingCopy?
	return Place.record("Copy from Lighting", function()
		return takeLighting(map)
	end)
end

export type Adoption = {
	spawns: number,
	anchored: number,
}

-- A map that was built without the plugin. The only spawn points it gets are the ones its author has put there.
function Place.adopt(items: { Instance }): Adoption?
	return Place.record("Use a finished map", function()
		local map = Instance.new("Folder")
		map.Name = freeName()
		map:SetAttribute(MapFormat.attribute, MapFormat.version)
		map.Parent = Workspace

		local world = folderAt(map, { MapFormat.folder.world })
		local spawns = folderAt(map, { MapFormat.folder.spawns, MapFormat.everyone })
		for _, item in items do item.Parent = world end

		local adoption: Adoption = {
			spawns = 0,
			anchored = 0,
		}

		for _, part in world:GetDescendants() do
			if not part:IsA("BasePart") then continue end

			if not part.Anchored then
				part.Anchored = true
				adoption.anchored += 1
			end

			if part:IsA("SpawnLocation") then
				part.Parent = spawns
				adoption.spawns += 1
			end
		end

		takeLighting(map)
		Selection:Set({ map })

		return adoption
	end)
end

-- The terrain belongs to the place, not to the map: it can be another map's or a leftover.
function Place.takesTerrain(map: Folder): boolean
	return map:GetAttribute(NO_TERRAIN) ~= true
end

function Place.takeTerrain(map: Folder, takes: boolean)
	Place.record("Terrain of the map", function()
		map:SetAttribute(NO_TERRAIN, if takes then nil else true)
	end)
end

function Place.setCode(map: Folder, code: string?)
	Place.record("Remember the map code", function()
		map:SetAttribute(Place.codeAttribute, code)
	end)
end

return Place
