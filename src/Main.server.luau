local Selection = game:GetService("Selection")
local Workspace = game:GetService("Workspace")

local Root = script.Parent
local Inspection = require(Root.Inspection)
local MapServer = require(Root.MapServer)
local Panel = require(Root.Panel)
local Place = require(Root.Place)
local Unions = require(Root.Unions)

local Template = Root.MapTemplate

local WIDTH, HEIGHT = 320, 640
local MIN_WIDTH, MIN_HEIGHT = 240, 200

local SAMPLES = {
	Doors = Template.Doors.FrontDoor,
	Glass = Template.Glass.Window,
}

local STATUS = {
	waiting = "Version %d waits for our check before it can join the public vote.",
	approved = "Version %d is in the public vote.",
	rejected = "Version %d is not in the public vote: %s",
	blocked = "This map is blocked: %s",
}

local SPAWNS = 16
local HOW_TO_PLAY = "Play it on your private server: press F2 and enter the code on the Match tab."

local toolbar = plugin:CreateToolbar("Helmetcam")
local toggle = toolbar:CreateButton("HelmetcamMaps", "Build a map for Helmetcam and upload it", "", "Maps")
toggle.ClickableWhenViewportHidden = true

local widget = plugin:CreateDockWidgetPluginGui("HelmetcamMaps", DockWidgetPluginGuiInfo.new(Enum.InitialDockState.Right, false, false, WIDTH, HEIGHT, MIN_WIDTH, MIN_HEIGHT))
widget.Name = "HelmetcamMaps"
widget.Title = "Helmetcam maps"

MapServer.setup(plugin)
Unions.setup(plugin)

local panel = Panel.new(widget)
local current: Folder? = nil
local watched: { RBXScriptConnection } = {}
local busy = false

local function sentence(text: string): string
	return if string.match(text, "[%.!%?]$") ~= nil then text else `{text}.`
end

local function statusText(answer: MapServer.Answer): string
	if answer.status == "blocked" then return sentence(string.format(STATUS.blocked, answer.reason)) end

	local text = if answer.status == "rejected"
		then sentence(string.format(STATUS.rejected, answer.version, answer.reason))
		else string.format(STATUS[answer.status] or "Version %d is uploaded.", answer.version)

	if answer.approvedVersion ~= nil and answer.approvedVersion ~= answer.version then text ..= ` Version {answer.approvedVersion} stays in the vote.` end

	return `{text}\n{HOW_TO_PLAY}`
end

local function message(kind: string, text: string)
	panel.showResults({
		{
			kind = kind,
			text = text,
		},
	})
end

local function showMap()
	local map = current
	panel.showMap(if map ~= nil then map.Name else nil)
	if map == nil then return end

	local code = map:GetAttribute(Place.codeAttribute)
	panel.showCode(if type(code) == "string" then code else nil, if code ~= nil then HOW_TO_PLAY else "")
end

local function follow()
	local map = Place.find(current)
	if map == nil then panel.showSelection(#Place.finishedInSelection()) end
	if map == current then return end

	for _, connection in watched do connection:Disconnect() end
	table.clear(watched)
	current = map

	if map ~= nil then
		table.insert(watched, map:GetPropertyChangedSignal("Name"):Connect(showMap))

		table.insert(watched, map.AncestryChanged:Connect(function()
			if not map:IsDescendantOf(game) then follow() end
		end))
	end

	panel.showResults({})
	showMap()
end

local function withItems(action: (Folder, { Instance }) -> ())
	local map = current
	if map == nil then return end

	local items = Place.selected(map)
	if #items == 0 then return message("warning", "Select parts, models or folders first.") end

	panel.showResults({})
	action(map, items)
end

local check: () -> ()

local function clickFor(map: Folder, finding: Inspection.Finding): (() -> (), string)
	if finding.switchesTerrain then
		return function()
			Place.takeTerrain(map, not Place.takesTerrain(map))
			check()
		end, if Place.takesTerrain(map) then "Click to remove it." else "Click to include it."
	end

	return function()
		Selection:Set(finding.select or {})
	end, "Click to select."
end

local function inspect(map: Folder): Inspection.Result
	local result = Inspection.run(map)
	local entries = {}

	if result.ready then
		table.insert(entries, {
			kind = "good",
			text = "The map is ready to upload.",
		})
	end

	for _, finding in result.findings do
		local entry: Panel.Entry = {
			kind = finding.kind,
			text = finding.text,
		}

		if finding.switchesTerrain or finding.select ~= nil and #finding.select > 0 then entry.onClick, entry.action = clickFor(map, finding) end
		table.insert(entries, entry)
	end

	panel.showResults(entries)

	return result
end

-- One long action at a time; whatever goes wrong in it, the button comes back.
local function during(text: string, action: () -> ())
	if busy then return end

	busy = true
	panel.showBusy(text)

	local ok, err = pcall(action)
	if not ok then message("problem", tostring(err)) end

	busy = false
	panel.showBusy(nil)
end

local function upload(asNew: boolean?)
	local map = current
	if map == nil then return end

	during("Packing the map...", function()
		local result = inspect(map)
		if not result.ready or result.file == nil then return end

		panel.showBusy("Uploading...")

		local code = if asNew then nil else map:GetAttribute(Place.codeAttribute)
		local answer, err = MapServer.upload(map.Name, code, result.file, function(share)
			panel.showBusy(`Uploading {math.floor(share * 100)}%...`)
		end)
		if answer == nil then return message("problem", err :: string) end

		if answer.code ~= code then Place.setCode(map, answer.code) end
		if map == current then panel.showCode(answer.code, statusText(answer)) end
	end)
end

function check()
	local map = current
	if map == nil then return end

	during("Checking the map...", function()
		inspect(map)
	end)
end

local function refresh()
	local map = current
	local code = if map ~= nil then map:GetAttribute(Place.codeAttribute) else nil
	if code == nil then return end

	during("Asking for the status...", function()
		local answer, err = MapServer.status(code)
		if answer == nil then return message("problem", err :: string) end
		if map == current then panel.showCode(code, statusText(answer)) end
	end)
end

panel.on("new", function()
	Place.create(Template)
	follow()
end)

local function adopt(items: { Instance })
	if #items == 0 and Workspace.Terrain:CountCells() == 0 then return message("warning", "There are no parts in Workspace. Insert your map into this place first.") end

	local adoption = Place.adopt(items)
	if adoption == nil then return message("warning", "Studio is busy. Click the button again.") end

	follow()

	local entries: { Panel.Entry } = {
		{
			kind = "good",
			text = "Your map is in the map folder. The lighting is copied. To cancel, press Ctrl+Z.",
		},
	}

	if adoption.anchored > 0 then
		table.insert(entries, {
			kind = "fact",
			text = `Parts that were not anchored and are anchored now: {adoption.anchored}.`,
		})
	end

	if adoption.spawns < SPAWNS then
		table.insert(entries, {
			kind = "warning",
			text = `Spawn points: {adoption.spawns}. The recommended number is {SPAWNS}. To add one, look at the floor and click Spawn.`,
		})
	end

	panel.showResults(entries)
end

panel.on("place", function()
	adopt(Place.finished())
end)

panel.on("selection", function()
	adopt(Place.finishedInSelection())
end)

panel.on("rename", function(name: string)
	if current ~= nil then Place.rename(current, name) end
	showMap()
end)

panel.on("spawn", function(group: string)
	if current ~= nil then Place.addSpawn(current, group) end
end)

panel.on("sample", function(folder: string)
	if current ~= nil then Place.addSample(current, SAMPLES[folder], folder) end
end)

panel.on("move", function(...: string)
	local path = { ... }

	withItems(function(map, items)
		Place.move(map, path, items)
	end)
end)

panel.on("bullets", function(rule: string)
	withItems(function(_, items)
		Place.setBullets(items, Place.bullets[rule])
	end)
end)

panel.on("lighting", function()
	local map = current
	if map == nil then return end

	local copy = Place.copyLighting(map)
	if copy == nil then return end

	local entries: { Panel.Entry } = {
		{
			kind = "good",
			text = `Copied to the map: {table.concat({ "Lighting settings", table.unpack(copy.taken) }, ", ")}.`,
		},
	}

	if #copy.missed > 0 then
		table.insert(entries, {
			kind = "warning",
			text = `Not copied, because the game does not use them: {table.concat(copy.missed, ", ")}.`,
		})
	end

	panel.showResults(entries)
end)

panel.on("check", check)
panel.on("upload", upload)
panel.on("refresh", refresh)

toggle.Click:Connect(function()
	widget.Enabled = not widget.Enabled
end)

widget:GetPropertyChangedSignal("Enabled"):Connect(function()
	toggle:SetActive(widget.Enabled)
	if widget.Enabled then follow() end
end)

local selecting = Selection.SelectionChanged:Connect(function()
	if widget.Enabled then follow() end
end)

plugin.Unloading:Connect(function()
	selecting:Disconnect()
	panel.connection:Disconnect()
	for _, connection in watched do connection:Disconnect() end
end)

toggle:SetActive(widget.Enabled)
follow()
