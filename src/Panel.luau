local Color = Enum.StudioStyleGuideColor

-- The window of the plugin. It shows what Main gives it and reports clicks, it knows nothing about maps.
local Panel = {}

export type Entry = {
	kind: string,
	text: string,
	onClick: (() -> ())?,
	action: string?,
}

local PAD = 10
local GAP = 6
local ROW = 28
local TEXT = 14
local CAPTION = 13

local FONT = Font.new("rbxasset://fonts/families/BuilderSans.json")
local BOLD = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)

local KIND_COLOR = {
	problem = Color.ErrorText,
	warning = Color.WarningText,
	fact = Color.SubText,
	good = Color.MainText,
}

function Panel.new(widget: DockWidgetPluginGui)
	local panel = {}
	local painted = {}
	local studio = (settings() :: any).Studio

	local function paint(instance: Instance, property: string, color: Enum.StudioStyleGuideColor)
		painted[instance] = painted[instance] or {}
		painted[instance][property] = color;
		(instance :: any)[property] = studio.Theme:GetColor(color)
	end

	local function repaint()
		for instance, properties in painted do
			for property, color in properties do (instance :: any)[property] = studio.Theme:GetColor(color) end
		end
	end

	local function list(direction: Enum.FillDirection, gap: number, wraps: boolean?): UIListLayout
		local layout = Instance.new("UIListLayout")
		layout.FillDirection = direction
		layout.Padding = UDim.new(0, gap)
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Wraps = wraps == true

		return layout
	end

	local scroll = Instance.new("ScrollingFrame")
	scroll.Name = "Scroll"
	scroll.Size = UDim2.fromScale(1, 1)
	scroll.CanvasSize = UDim2.new()
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.ScrollingDirection = Enum.ScrollingDirection.Y
	scroll.ScrollBarThickness = 8
	scroll.BorderSizePixel = 0
	scroll.Parent = widget
	paint(scroll, "BackgroundColor3", Color.MainBackground)
	paint(scroll, "ScrollBarImageColor3", Color.ScrollBar)
	list(Enum.FillDirection.Vertical, PAD).Parent = scroll

	local edges = Instance.new("UIPadding")
	edges.PaddingLeft = UDim.new(0, PAD)
	edges.PaddingRight = UDim.new(0, PAD)
	edges.PaddingTop = UDim.new(0, PAD)
	edges.PaddingBottom = UDim.new(0, PAD)
	edges.Parent = scroll

	local order = 0

	local function column(name: string, parent: Instance): Frame
		order += 1

		local frame = Instance.new("Frame")
		frame.Name = name
		frame.LayoutOrder = order
		frame.Size = UDim2.fromScale(1, 0)
		frame.AutomaticSize = Enum.AutomaticSize.Y
		frame.BackgroundTransparency = 1
		frame.Parent = parent
		list(Enum.FillDirection.Vertical, GAP).Parent = frame

		return frame
	end

	local function label(name: string, text: string, parent: Instance, color: Enum.StudioStyleGuideColor, size: number?, face: Font?): TextLabel
		order += 1

		local made = Instance.new("TextLabel")
		made.Name = name
		made.LayoutOrder = order
		made.Size = UDim2.fromScale(1, 0)
		made.AutomaticSize = Enum.AutomaticSize.Y
		made.BackgroundTransparency = 1
		made.FontFace = face or FONT
		made.TextSize = size or TEXT
		made.TextWrapped = true
		made.TextXAlignment = Enum.TextXAlignment.Left
		made.Text = text
		made.Parent = parent
		paint(made, "TextColor3", color)

		return made
	end

	local function button(name: string, text: string, parent: Instance, onClick: () -> (), primary: boolean?): TextButton
		order += 1

		local made = Instance.new("TextButton")
		made.Name = name
		made.LayoutOrder = order
		made.Size = if primary then UDim2.new(1, 0, 0, ROW + 4) else UDim2.fromOffset(0, ROW)
		made.AutomaticSize = if primary then Enum.AutomaticSize.None else Enum.AutomaticSize.X
		made.BorderSizePixel = 0
		made.FontFace = if primary then BOLD else FONT
		made.TextSize = TEXT
		made.Text = text
		made.Parent = parent
		paint(made, "BackgroundColor3", if primary then Color.DialogMainButton else Color.Button)
		paint(made, "TextColor3", if primary then Color.DialogMainButtonText else Color.ButtonText)

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 4)
		corner.Parent = made

		local sides = Instance.new("UIPadding")
		sides.PaddingLeft = UDim.new(0, PAD)
		sides.PaddingRight = UDim.new(0, PAD)
		sides.Parent = made

		made.Activated:Connect(onClick)

		return made
	end

	local function field(name: string, parent: Instance, editable: boolean): TextBox
		order += 1

		local made = Instance.new("TextBox")
		made.Name = name
		made.LayoutOrder = order
		made.Size = UDim2.new(1, 0, 0, ROW)
		made.BorderSizePixel = 0
		made.ClearTextOnFocus = false
		made.TextEditable = editable
		made.FontFace = BOLD
		made.TextSize = if editable then TEXT else 20
		made.TextXAlignment = if editable then Enum.TextXAlignment.Left else Enum.TextXAlignment.Center
		made.Text = ""
		made.Parent = parent
		paint(made, "BackgroundColor3", Color.InputFieldBackground)
		paint(made, "TextColor3", Color.MainText)

		local sides = Instance.new("UIPadding")
		sides.PaddingLeft = UDim.new(0, GAP)
		sides.PaddingRight = UDim.new(0, GAP)
		sides.Parent = made

		return made
	end

	local function row(name: string, parent: Instance): Frame
		order += 1

		local frame = Instance.new("Frame")
		frame.Name = name
		frame.LayoutOrder = order
		frame.Size = UDim2.fromScale(1, 0)
		frame.AutomaticSize = Enum.AutomaticSize.Y
		frame.BackgroundTransparency = 1
		frame.Parent = parent
		list(Enum.FillDirection.Horizontal, GAP, true).Parent = frame

		return frame
	end

	local actions: { [string]: (...any) -> () } = {}

	function panel.on(name: string, action: (...any) -> ())
		actions[name] = action
	end

	local function fire(name: string, ...: any): () -> ()
		local arguments = { ... }

		return function()
			if actions[name] ~= nil then actions[name](table.unpack(arguments)) end
		end
	end

	local start = column("Start", scroll)
	label("ReadyCaption", "YOU HAVE A MAP", start, Color.SubText, CAPTION, BOLD)
	label("ReadyHint", "The plugin moves all parts and models in Workspace into a map folder and copies the lighting. To move only some objects, select them.", start, Color.SubText)
	button("UsePlace", "Use this place", start, fire("place"), true)
	local selectionButton = button("UseSelection", "", start, fire("selection"))

	label("NewCaption", "YOU START A NEW MAP", start, Color.SubText, CAPTION, BOLD)
	label("NewHint", "A new map contains examples: a house, a door, a window, a fence and spawn points. Delete the examples that you do not use.", start, Color.SubText)
	button("NewMap", "New map", start, fire("new"))

	local tools = column("Tools", scroll)

	label("NameCaption", "MAP NAME", tools, Color.SubText, CAPTION, BOLD)
	local nameField = field("MapName", tools, true)
	nameField.FocusLost:Connect(function()
		if actions.rename ~= nil then actions.rename(nameField.Text) end
	end)

	label("AddCaption", "ADD WHERE THE VIEW LOOKS", tools, Color.SubText, CAPTION, BOLD)
	local add = row("Add", tools)
	button("AddSpawn", "Spawn", add, fire("spawn", "FFA"))
	button("AddSideA", "Team A spawn", add, fire("spawn", "SideA"))
	button("AddSideB", "Team B spawn", add, fire("spawn", "SideB"))
	button("AddDoor", "Door", add, fire("sample", "Doors"))
	button("AddWindow", "Window", add, fire("sample", "Glass"))

	label("MoveCaption", "MAKE THE SELECTION", tools, Color.SubText, CAPTION, BOLD)
	local move = row("Move", tools)
	button("MakeDoor", "A door", move, fire("move", "Doors"))
	button("MakeGlass", "Breakable glass", move, fire("move", "Glass"))
	button("MakeClip", "A wall for players only", move, fire("move", "Collision", "Clip"))
	button("MakeBarrier", "The edge of the map", move, fire("move", "Collision", "Barriers"))
	button("MakeProp", "A prop", move, fire("move", "Props"))
	button("MakeWorld", "Part of the world", move, fire("move", "World"))

	label("BulletCaption", "BULLETS AND THE SELECTION", tools, Color.SubText, CAPTION, BOLD)
	local bullets = row("Bullets", tools)
	button("BulletsMaterial", "By material", bullets, fire("bullets", "material"))
	button("BulletsHollow", "Hollow", bullets, fire("bullets", "hollow"))
	button("BulletsStop", "Never go through", bullets, fire("bullets", "stop"))
	button("BulletsPass", "Fly through", bullets, fire("bullets", "pass"))

	label("LightingCaption", "LIGHTING", tools, Color.SubText, CAPTION, BOLD)
	local lighting = row("Lighting", tools)
	button("CopyLighting", "Copy from Lighting", lighting, fire("lighting"))

	local publish = column("Publish", scroll)
	label("UploadCaption", "UPLOAD", publish, Color.SubText, CAPTION, BOLD)
	local uploadButton = button("Upload", "Upload", publish, fire("upload"), true)

	local code = column("Code", publish)
	local codeField = field("MapCode", code, false)
	local statusLabel = label("Status", "", code, Color.MainText)

	local more = row("More", publish)
	button("Check", "Check only", more, fire("check"))
	local refreshButton = button("Refresh", "Update status", more, fire("refresh"))
	local freshButton = button("UploadNew", "Upload as a new map", more, fire("upload", true))

	local results = column("Results", scroll)

	function panel.showMap(name: string?)
		start.Visible = name == nil
		tools.Visible = name ~= nil
		publish.Visible = name ~= nil
		if name ~= nil and not nameField:IsFocused() then nameField.Text = name end
	end

	function panel.showSelection(count: number)
		selectionButton.Visible = count > 0
		selectionButton.Text = `Use the selection ({count})`
	end

	function panel.showCode(mapCode: string?, status: string)
		code.Visible = mapCode ~= nil
		refreshButton.Visible = mapCode ~= nil
		freshButton.Visible = mapCode ~= nil
		codeField.Text = mapCode or ""
		statusLabel.Text = status
		if uploadButton.Active then uploadButton.Text = if mapCode ~= nil then "Upload the update" else "Upload" end
	end

	function panel.showBusy(text: string?)
		uploadButton.Active = text == nil
		uploadButton.AutoButtonColor = text == nil
		uploadButton.Text = text or if codeField.Text ~= "" then "Upload the update" else "Upload"
	end

	function panel.showResults(entries: { Entry })
		for _, old in results:GetChildren() do
			if not old:IsA("GuiObject") then continue end

			painted[old] = nil
			old:Destroy()
		end

		for index, entry in entries do
			local shown = label(`Result{index}`, entry.text, results, KIND_COLOR[entry.kind] or Color.MainText)
			if entry.onClick == nil then continue end

			local click = Instance.new("TextButton")
			click.Name = "Select"
			click.Size = UDim2.fromScale(1, 1)
			click.BackgroundTransparency = 1
			click.Text = ""
			click.Parent = shown
			click.Activated:Connect(entry.onClick)
			shown.Text = `{entry.text} {entry.action}`
		end
	end

	panel.connection = studio.ThemeChanged:Connect(repaint)
	panel.showMap(nil)
	panel.showSelection(0)
	panel.showCode(nil, "")

	return panel
end

return Panel
