# Helmetcam map guide

This guide gives the rules for Helmetcam maps. It tells you how to check, upload and play a map. It does not tell you how to build in Roblox Studio.

## Install the plugin

1. Download [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. Open Roblox Studio.
3. Open the **Plugins** tab.
4. Click **Plugins Folder**.
5. Put the file in this folder.
6. Close Studio and open it again.
7. Make sure that the **Plugins** tab shows the **Maps** button.

## Add a finished map quickly

Use this procedure if your map is already built.

1. Open the place that contains the map. If the map is a model, insert the model into `Workspace`.
2. Click **Maps**. The plugin window opens.
3. Click **Use this place**. The plugin moves all parts and models in `Workspace` into a map folder, anchors the parts and copies the lighting.
4. Enter the name of the map in the **MAP NAME** field.
5. Point the center of the view at the floor and click **Spawn**. Add a minimum of one spawn point. The recommended number is 16.
6. Click **Upload**. If Studio asks for access to helmetcam.dev, give the permission.
7. Copy the map code.
8. Enter the code on your [private server](#play): **F2**, **Match** tab.

- If the map already has `SpawnLocation` objects, the plugin moves them into `Spawns/FFA`. If there are 16 or more, skip step 5.
- To add only a part of the place, select the objects and click **Use the selection**.
- To cancel step 3, press **Ctrl+Z**.
- The scripts of the map do not operate in the game. To make a door open, select only that door and click **A door**.
- Meshes must be [Open Use](#objects).

## Make a new map

1. Open a place in Studio.
2. Click **Maps**. The plugin window opens.
3. Click **New map**. The plugin adds a map folder with examples.
4. Build your map in this folder. Obey the rules in this guide.
5. Remove the examples that you do not use.
6. Click **Check only**.
7. Correct the cause of each red line. You cannot upload a map that has red lines.
8. Read each yellow line. It tells you about a possible problem.

## Upload a map

1. Click **Upload**.
2. If Studio asks for access to helmetcam.dev, give the permission.
3. Copy the map code. The code has six characters.

The plugin also writes the code in the `MapCode` attribute of the map folder.

To update the map, click **Upload the update**. The code does not change. Use the same computer and the same Roblox account.

To get a new code for the same map, click **Upload as a new map**.

## Play a map

You can play these maps only on a private server. Only the owner and the administrators of the server can load a map.

1. Start your private server in Helmetcam.
2. Push **F2**.
3. Open the **Match** tab.
4. Enter the map code.

You can also use a command. Open the **Console** tab and enter one of these commands:

| Command | Result |
|---|---|
| `load 7KQ2MX` | Loads the map |
| `load 7KQ2MX ffa` | Loads the map in the free-for-all mode |
| `load 7KQ2MX tdm` | Loads the map in the team mode |
| `load 7KQ2MX gungame` | Loads the map in the Gun Game mode |

## Use an AI

An AI can make a map without the plugin window. The AI must be able to run code in Studio. Use the Roblox Assistant or the [Studio MCP server](https://create.roblox.com/docs/studio/mcp).

1. Click **Copy for AI** at the top of this page. This text also contains data and scripts for the AI.
2. Give the text to the AI.
3. Tell the AI which map to make.
4. Do a [check](#check) of the map.
5. Click **Upload** in the plugin window. The AI cannot do this step.

You can also give this link to the AI: `https://helmetcam.dev/guide.md`

## Map folder

A map is one `Folder` in `Workspace` or in `ServerStorage`. The name of the folder is the name of the map. The folder must have the attribute `Format` with the number 1.

Put each object in the correct folder:

| Folder | Contents | Plugin button |
|---|---|---|
| `World` | Floors, walls and buildings. This folder is mandatory if the map has no terrain. | **Part of the world** |
| `Props` | Furniture, vehicles and other objects | **A prop** |
| `Spawns/FFA` | Spawn points for all players. This folder is mandatory. | **Spawn** |
| `Spawns/SideA` | Spawn points for team A | **Team A spawn** |
| `Spawns/SideB` | Spawn points for team B | **Team B spawn** |
| `Doors` | Doors and gates | **A door** |
| `Glass` | Glass that can break | **Breakable glass** |
| `Lights` | Lamps | |
| `Sounds` | Sounds | |
| `Collision` | Invisible walls that stop players and bullets | |
| `Collision/Clip` | Invisible walls that stop only players | **A wall for players only** |
| `Collision/Barriers` | The limits of the map. They stop only players. | **The edge of the map** |
| `Lighting` | Time of day, sky and effects | **Copy from Lighting** |

To move an object with the plugin, select the object and click the button. The spawn buttons add a new spawn point at the center of the view.

- At the top level, use only the folder names from this table.
- Use each name only one time.
- You can add more folders in these folders.
- `World` and `Props` have the same function in the game.
- Anchor all parts. A part that is not anchored falls when the round starts.

## Dimensions

| Item | Dimension |
|---|---|
| Player who stands | 5 studs high |
| Player who crouches | 4 studs high |
| Doorway | 4 studs wide, 8 studs high |
| Passage | 3 studs wide or more |
| Window that a player can climb through | Sill at 3 studs. Opening of 3 × 4 studs or more. |
| Maximum height to climb from the floor | 6 studs |
| Maximum height to climb with a jump | 9 studs |
| Fall that causes an injury | 13 studs or more |
| Speed of a player | 11 studs per second (walk), 17 studs per second (sprint) |

One stud is approximately 33 cm. The game removes all parts below Y = -500.

## Spawn points

| Folder | Recommended number |
|---|---|
| `Spawns/FFA` | 16 |
| `Spawns/SideA` | 8 |
| `Spawns/SideB` | 8 |

- Use only `SpawnLocation` objects.
- Put each spawn point on a floor.
- The front side of the spawn point gives the direction in which the player looks.
- Fill `SideA` and `SideB`, or keep the two folders empty. If they are empty, the game divides the FFA spawn points between the teams.
- Spawn points are invisible in the game. Players can go through them.

## Doors and gates

Put each door in the `Doors` folder in the closed position. A door is one part or one model. In a model, the `PrimaryPart` is the door leaf. If there is no `PrimaryPart`, the largest part is the door leaf.

- The maximum thickness of the door leaf is 1.2 studs.
- Keep a gap of 0.1 studs between the door leaf and the frame.
- Two door leaves in one doorway become a double door automatically.

| Attribute | Value |
|---|---|
| `HingeSide` | `Left` or `Right` |
| `DoorClass` | `Wooden`, `Metal`, `Double` or `Stall`. It sets the weight and the sound. |
| `DoorLocked` | `true`: the door does not open |
| `DoorEdgeThickness` | The thickness of the door edge in studs. Use it if a thick door does not open fully. |

To set the position of the hinge, add an `Attachment` with the name `Hinge` to the door leaf. Its X axis must point up.

A gate is one part in `Doors` with the tag `Gate`. It moves up. A player opens it with the **F** key.

| Attribute or tag | Function |
|---|---|
| `GateTravel` | The distance that the gate moves, in studs |
| `GateSpeed` | The speed of the gate, in studs per second |
| `GateButton` | The tag for a part that operates the gate. Add an `ObjectValue` with the name `Gate` to this part. Set its value to the gate. |

## Glass

Put each pane in the `Glass` folder. Bullets and players break the glass.

- Use only a `Part` with the `Block` shape.
- The maximum thickness is 0.5 studs. If the pane has the attribute `GlassBrittleness`, the maximum thickness is 2 studs.
- Use one pane for each opening. The pane must touch the frame.
- Keep the glass of a door in the door model. Bullets go through this glass.

| Attribute | Value |
|---|---|
| `GlassBrittleness` | A number from 0 to 1. At 0, bullets make holes and cracks. At 1, the full pane breaks. |
| `GlassNoBodyBreak` | `true`: only bullets break the glass |

## Bullets

The material and the thickness of a part control if a bullet goes through it.

| Material | Rifle | Pistol |
|---|---|---|
| Wood, concrete, brick, plaster, plastic | 1 stud | 0.5 studs |
| Metal | 0.5 studs | 0.2 studs |
| Fabric, leather, rubber | 0.8 studs | 0.4 studs |

These values are approximate. To change the result for an object, use one of these settings:

| Plugin button | Setting | Result |
|---|---|---|
| **Hollow** | Attribute `PierceDepth` = 0.5 | The game uses this thickness for the calculation. Use it for boxes and cabinets. |
| **Never go through** | Tag `BulletStop` | The object stops all bullets |
| **Fly through** | Tag `BulletPassthrough` | All bullets go through the object. Use it for fences. |
| **By material** | No tag and no attribute | The material controls the result |

- You can set a folder or a model. The setting is then applicable to all parts in it.
- The setting of a part has priority over the setting of its folder.
- Parts directly in `Collision` stop all bullets. To let the material control the result, add the tag `BulletPierce`.

## Lamps

Put a `SpotLight`, a `SurfaceLight` or a `PointLight` in a part. Lights with shadows decrease the performance of the game.

- Use `Shadows` only for important lights.
- For a light with shadows, use a `SpotLight` or a `SurfaceLight`. The maximum `Angle` is 120.

A player can shoot a lamp off if it has these settings:

| Tag or attribute | Function |
|---|---|
| `Lamp` | The tag for the part that contains the light |
| `LampGlass` | The tag for the part that a bullet must hit. It can be the same part. |
| `LampId` | The same number on the two parts |
| `LampFlicker` | `faulty`: the lamp flickers occasionally. `dying`: the lamp is almost off. |

## Lighting

The game does not read the Lighting service of your place. It reads the `Lighting` folder of the map. Copy the settings into this folder.

**With the plugin**

1. Set the Lighting service in Studio.
2. Click **Copy from Lighting**.

The plugin replaces all the contents of the `Lighting` folder. If you change the Lighting service again, do these steps again.

**Without the plugin**

1. Write the name of your map folder in the first line of the script.
2. Run the script in the **Command Bar**.

```luau
local map = workspace:FindFirstChild("MyMap") or game.ServerStorage:FindFirstChild("MyMap")
assert(map, "Write the name of your map folder in the first line")

local SETTINGS = string.split("Ambient Brightness ClockTime ColorShift_Bottom ColorShift_Top EnvironmentDiffuseScale EnvironmentSpecularScale ExposureCompensation FogColor FogEnd FogStart GeographicLatitude GlobalShadows OutdoorAmbient ShadowSoftness", " ")
local CLOUDS = string.split("Color Cover Density Enabled", " ")
local EFFECTS = { "Sky", "Atmosphere", "BloomEffect", "ColorCorrectionEffect", "ColorGradingEffect", "SunRaysEffect" }

local lighting = game:GetService("Lighting")
local folder = map:FindFirstChild("Lighting") or Instance.new("Folder")
folder.Name = "Lighting"
folder.Parent = map
folder:ClearAllChildren()

for _, name in SETTINGS do
	folder:SetAttribute(name, lighting[name])
end

for _, effect in lighting:GetChildren() do
	if table.find(EFFECTS, effect.ClassName) then
		effect:Clone().Parent = folder
	else
		print(`NOT COPIED {effect.ClassName}`)
	end
end

local clouds = workspace.Terrain:FindFirstChildOfClass("Clouds")
if clouds then
	local settings = Instance.new("Configuration")
	settings.Name = "Clouds"
	for _, name in CLOUDS do
		settings:SetAttribute(name, clouds[name])
	end
	settings.Parent = folder
end

print(`{#SETTINGS} settings and {#folder:GetChildren()} objects copied to {folder:GetFullName()}`)
```

The plugin and the script copy these items:

- Settings: `Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`
- Objects: `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`
- Clouds: a `Configuration` with the name `Clouds` and the attributes `Color`, `Cover`, `Density`, `Enabled`

The game does not use `BlurEffect` and `DepthOfFieldEffect`.

## Other objects

| Object | Rule |
|---|---|
| Terrain | The plugin adds the terrain of the place to the map. To keep the terrain out of the map, set the attribute `LeaveTerrain` = `true` on the map folder. Bullets do not go through terrain. |
| Mesh | The mesh must be on Roblox and must be **Open Use**. Set this on the page of the mesh in Creator Hub. |
| Union | Do not change the size of a completed union. Separate it, change the parts and make the union again. Unions of meshes are not permitted. |
| Image | The image must be on Roblox. Use `Decal`, `Texture` or `SurfaceAppearance`. The game shows only the `ColorMap` and the `Color` of a `SurfaceAppearance`. The game does not load a custom `MaterialVariant`. |
| Sign | Use a `SurfaceGui` or a `BillboardGui` with a `TextLabel` or an `ImageLabel`. The maximum length of a text is 300 characters. Roblox filters each text. |
| Sound | A sound in a part comes from this part. A sound directly in `Sounds` is audible on the full map. All users must have permission to use the sound. |
| Seat | Use an anchored `Seat` with the tag `SitSpot`. Set `CanTouch` to `false`. The front side gives the direction in which the player looks. |

After a map with signs, the same person must wait one minute before they load a different new map.

## Permitted objects

The game ignores all objects that are not in this list. Write each name exactly as shown.

**Classes:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Tags:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. The game adds the tags `Door`, `BreakableGlass` and `ThinGlass` automatically.

**Attributes:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`.

Scripts, characters, tools, constraints and vehicles are not permitted.

## Limits

| Item | Maximum | Recommended maximum for phones |
|---|---|---|
| File size | 10 MB | |
| Parts | 60,000 | 15,000 |
| Lights | 1500 | 400 |
| Lights with shadows | 200 | 60 |
| Particle effects | 300 | 60 |
| Images and textures | 15,000 | 3000 |
| Sounds | 150 | |
| Texts | 400 | |
| Different unions | 3000 | |

## Check without the plugin

This script finds the errors that prevent an upload. It also finds spawn points that have no floor or that are in a wall.

1. Write the name of your map folder in the first line of the script.
2. Run the script in the **Command Bar**.
3. Open the **Output** window.
4. Correct each `ERROR`.
5. Read each `WARNING`. It tells you about a possible problem.

```luau
local map = workspace:FindFirstChild("MyMap") or game.ServerStorage:FindFirstChild("MyMap")
assert(map, "Write the name of your map folder in the first line")

local FOLDERS = { "Spawns", "World", "Props", "Doors", "Glass", "Lights", "Sounds", "Collision", "Lighting" }
local CLASSES = string.split("Folder Configuration Model Part WedgePart CornerWedgePart TrussPart MeshPart UnionOperation IntersectOperation SpawnLocation Seat SpecialMesh BlockMesh CylinderMesh SurfaceGui BillboardGui Frame TextLabel ImageLabel UIAspectRatioConstraint UICorner UIGradient UIGridLayout UIListLayout UIPadding UIScale UIStroke UITextSizeConstraint Decal Texture SurfaceAppearance PointLight SpotLight SurfaceLight Attachment WeldConstraint Weld ObjectValue ParticleEmitter Beam Fire Smoke Sound Sky Atmosphere BloomEffect ColorCorrectionEffect ColorGradingEffect SunRaysEffect", " ")
local TAGS = string.split("BulletStop BulletPierce BulletPassthrough BreakableGlass ThinGlass Door Gate GateButton Lamp LampGlass SitSpot", " ")
local LIMITS = {
	BasePart = 60000,
	Light = 1500,
	ParticleEmitter = 300,
	Sound = 150,
	Decal = 15000,
	TextLabel = 400,
}

local errors, warnings = {}, {}
local function bad(text) table.insert(errors, text) end
local function odd(text) table.insert(warnings, text) end

local function sizes(part)
	local list = { part.Size.X, part.Size.Y, part.Size.Z }
	table.sort(list)
	return list[1], list[2], list[3]
end

if not map:IsA("Folder") then bad("the map must be a Folder") end
if map:GetAttribute("Format") ~= 1 then bad("the map folder must have the attribute Format = 1") end

local seen = {}
for _, child in map:GetChildren() do
	if not table.find(FOLDERS, child.Name) then bad(`{child.Name}: this name is not permitted here, move the object into World or Props`) end
	if not child:IsA("Folder") then bad(`{child.Name} is a {child.ClassName}, not a Folder`) end
	if seen[child.Name] then bad(`two folders have the name {child.Name}`) end
	seen[child.Name] = true
end
if not seen.World and workspace.Terrain:CountCells() == 0 then bad("there is no World folder") end

local counts = {
	FFA = 0,
	SideA = 0,
	SideB = 0,
}
local ignored = RaycastParams.new()
ignored.FilterType = Enum.RaycastFilterType.Exclude
ignored.FilterDescendantsInstances = { map:FindFirstChild("Spawns"), map:FindFirstChild("Collision") }

local room = OverlapParams.new()
room.FilterType = Enum.RaycastFilterType.Exclude
room.FilterDescendantsInstances = ignored.FilterDescendantsInstances

for _, group in if seen.Spawns then map.Spawns:GetChildren() else {} do
	if counts[group.Name] == nil then
		bad(`Spawns.{group.Name}: only FFA, SideA and SideB are permitted here`)
		continue
	end

	for _, spot in group:GetChildren() do
		if not spot:IsA("SpawnLocation") then
			bad(`{spot:GetFullName()} is not a SpawnLocation`)
			continue
		end

		counts[group.Name] += 1
		if not map:IsDescendantOf(workspace) then continue end

		local floor = workspace:Raycast(spot.Position + Vector3.yAxis, Vector3.yAxis * -8, ignored)
		if not floor then odd(`{spot:GetFullName()} has no floor below it`) end
		if #workspace:GetPartBoundsInBox(spot.CFrame * CFrame.new(0, 3.2, 0), Vector3.new(2, 4.5, 2), room) > 0 then odd(`{spot:GetFullName()} is in another object`) end
	end
end
if counts.FFA == 0 then bad("Spawns.FFA has no SpawnLocation") end
if (counts.SideA == 0) ~= (counts.SideB == 0) then bad("fill SideA and SideB, or keep the two folders empty") end
if counts.FFA < 16 then odd(`{counts.FFA} spawn points in FFA, the recommended number is 16`) end
if counts.SideA > 0 and math.min(counts.SideA, counts.SideB) < 8 then odd("the recommended number of spawn points is 8 in SideA and 8 in SideB") end

for _, pane in if seen.Glass then map.Glass:GetDescendants() else {} do
	if not pane:IsA("BasePart") then continue end

	local thin, middle, wide = sizes(pane)
	local most = if pane:GetAttribute("GlassBrittleness") then 2 else 0.5
	if pane.ClassName ~= "Part" or pane.Shape ~= Enum.PartType.Block then bad(`{pane:GetFullName()}: only a Part with the Block shape can break`) end
	if thin > most then bad(`{pane:GetFullName()} is thicker than {most} studs`) end
	if middle < 0.2 or middle * wide < 0.5 then bad(`{pane:GetFullName()} is too small to break`) end
end

local function leafOf(item)
	if item:IsA("BasePart") then return item end
	if item.PrimaryPart then return item.PrimaryPart end

	local best, area = nil, 0
	for _, part in item:GetDescendants() do
		if not part:IsA("BasePart") then continue end

		local _, middle, wide = sizes(part)
		if middle * wide > area then best, area = part, middle * wide end
	end
	return best
end

local function checkDoors(parent)
	for _, item in parent:GetChildren() do
		if item:IsA("Folder") then checkDoors(item) end
		if not item:IsA("Model") and not item:IsA("BasePart") then continue end

		local leaf = leafOf(item)
		if leaf and (leaf:HasTag("Gate") or leaf:HasTag("GateButton")) then continue end

		local thin, middle = 9, 0
		if leaf then thin, middle = sizes(leaf) end
		if thin > 1.2 or middle < 2 then bad(`{item:GetFullName()} does not have the shape of a door leaf`) end
	end
end
if seen.Doors then checkDoors(map.Doors) end

local held, totals, lost = {}, {}, {}
for _, joint in map:GetDescendants() do
	if not joint:IsA("JointInstance") and not joint:IsA("WeldConstraint") then continue end
	if joint.Part0 then held[joint.Part0] = true end
	if joint.Part1 then held[joint.Part1] = true end
end

for _, item in map:GetDescendants() do
	if not table.find(CLASSES, item.ClassName) then lost[item.ClassName] = (lost[item.ClassName] or 0) + 1 end
	if item:IsA("BasePart") and not item.Anchored and not held[item] then odd(`{item:GetFullName()} is not anchored and will fall`) end
	for _, tag in item:GetTags() do
		if not table.find(TAGS, tag) then odd(`{item:GetFullName()}: the game does not use the tag {tag}`) end
	end
	for class in LIMITS do
		if item:IsA(class) then totals[class] = (totals[class] or 0) + 1 end
	end
end

for class, count in lost do odd(`{count} {class}: this class is not permitted, the game ignores it`) end
for class, count in totals do
	if count > LIMITS[class] then bad(`{count} {class}, the maximum is {LIMITS[class]}`) end
end
if (totals.BasePart or 0) > 15000 then odd(`{totals.BasePart} parts, the recommended maximum for phones is 15000`) end

for index, text in errors do if index <= 40 then print(`ERROR {text}`) end end
for index, text in warnings do if index <= 40 then print(`WARNING {text}`) end end
print(`{#errors} errors, {#warnings} warnings, {totals.BasePart or 0} parts, spawns {counts.FFA} / {counts.SideA} / {counts.SideB}`)
```

## Troubleshooting

| Problem | Solution |
|---|---|
| The **Maps** button does not show | Make sure that the file is in the plugins folder. Open Studio again. |
| The plugin does not find the map | Put the map folder directly in `Workspace` or `ServerStorage`. Set the attribute `Format` to the number 1. |
| The message "helmetcam.dev cannot be reached" shows | Give the plugin access to helmetcam.dev. Try again after one minute. |
| A mesh does not show in the game | Set the mesh to **Open Use** |
| A door does not open | Make sure that the door is in `Doors`. Make sure that it does not touch the frame or the floor. |
| A door turns on the incorrect side | Change `HingeSide` |
| Glass does not break | Make sure that the glass is in `Glass` and that it is a `Part` |
| Bullets go through a wall | Add the tag `BulletStop` |
| Bullets do not go through a fence | Add the tag `BulletPassthrough` |
| Parts fall when the round starts | Anchor the parts |
| The light in the game is different from the light in Studio | Click **Copy from Lighting** and upload the map again |

# Data for the AI

This part is for an AI that makes a map in Studio. Obey all the rules in the guide above.

## Procedure

If the user has a finished map, do not build a new one. Tell the user to do the procedure "Add a finished map quickly" in the plugin window.

1. Ask the user for the name and the theme of the map.
2. If there is no map folder, run the script "New map". It makes a floor, a house and all the folders.
3. Build the map in the folders from the table "Map folder". Anchor all parts.
4. Use only the permitted classes, tags and attributes. Do not use scripts.
5. Put the spawn points on the floor. Keep the space above them empty.
6. Close all sides of the map with parts in `Collision/Barriers`. The recommended height is 60 studs.
7. Run the script from "Check without the plugin". Correct each `ERROR`. Examine each `WARNING`.
8. Tell the user to click **Upload** in the plugin window. Only the user can do this step.

## More data

- Build near the point 0, 0, 0.
- The recommended size of a `SpawnLocation` is 3 × 1 × 3. Put it behind cover. Do not turn it to a wall.
- The recommended height of a ceiling is 11 to 12 studs.
- Parts in `Collision` are invisible in the game. In Studio, make them half transparent.
- The material of the glass in a door model must be `Glass`.
- Keep the `Range` of each light as small as possible.
- For a sound that always plays, set `Looped` and `Playing` to `true`. The maximum `Volume` is 1. `RollOffMaxDistance` sets the audible distance.
- For small meshes, set `CollisionFidelity` to `Box` or `Hull`.
- To decrease the load on phones, use fewer parts, fewer shadows and the same mesh many times.

## New map

```luau
local NAME = "MyMap"
local YARD = 160

local map = Instance.new("Folder")
map.Name = NAME
map:SetAttribute("Format", 1)

local function folder(parent, name)
	local made = Instance.new("Folder")
	made.Name = name
	made.Parent = parent
	return made
end

local function part(parent, name, size, position, material, color)
	local made = Instance.new("Part")
	made.Name = name
	made.Anchored = true
	made.Size = size
	made.Position = position
	made.Material = material
	made.Color = color
	made.TopSurface = Enum.SurfaceType.Smooth
	made.BottomSurface = Enum.SurfaceType.Smooth
	made.Parent = parent
	return made
end

local GREY = Color3.fromRGB(148, 146, 140)
local BROWN = Color3.fromRGB(122, 88, 56)
local WHITE = Color3.fromRGB(196, 190, 176)

-- The top of the floor is at Y = 0.
local world = folder(map, "World")
part(world, "Ground", Vector3.new(YARD, 1, YARD), Vector3.new(0, -0.5, 0), Enum.Material.Concrete, GREY)

local house = folder(world, "House")
local function wall(x, y, z, width, height, depth)
	part(house, "Wall", Vector3.new(width, height, depth), Vector3.new(x, y, z), Enum.Material.Plaster, WHITE)
end

-- Front wall with a doorway 4 wide and 8 high, back wall with a window.
wall(-9, 6, -10, 14, 12, 1)
wall(9, 6, -10, 14, 12, 1)
wall(0, 10, -10, 4, 4, 1)
wall(-9.5, 6, 10, 13, 12, 1)
wall(9.5, 6, 10, 13, 12, 1)
wall(0, 1.5, 10, 6, 3, 1)
wall(0, 10, 10, 6, 4, 1)
wall(-15.5, 6, 0, 1, 12, 19)
wall(15.5, 6, 0, 1, 12, 19)
part(house, "Roof", Vector3.new(32, 1, 21), Vector3.new(0, 12.5, 0), Enum.Material.Concrete, GREY)

local doors = folder(map, "Doors")
local door = part(doors, "FrontDoor", Vector3.new(3.8, 7.8, 0.3), Vector3.new(0, 4, -10), Enum.Material.Wood, BROWN)
door:SetAttribute("DoorClass", "Wooden")
door:SetAttribute("HingeSide", "Left")

local glass = folder(map, "Glass")
local window = part(glass, "Window", Vector3.new(6, 5, 0.2), Vector3.new(0, 5.5, 10), Enum.Material.Glass, WHITE)
window.Transparency = 0.6

local props = folder(map, "Props")
local crate = part(props, "Crate", Vector3.new(4, 4, 4), Vector3.new(-24, 2, 6), Enum.Material.WoodPlanks, BROWN)
crate:SetAttribute("PierceDepth", 0.5)

local fence = folder(props, "Fence")
fence:AddTag("BulletPassthrough")
for index = 0, 12 do
	part(fence, "Rail", Vector3.new(0.15, 6, 0.15), Vector3.new(-33 + index * 1.5, 3, 28), Enum.Material.Metal, GREY)
end

local lights = folder(map, "Lights")
local lamp = part(lights, "Lamp", Vector3.new(4, 0.2, 1), Vector3.new(0, 11.9, 0), Enum.Material.Neon, WHITE)
local light = Instance.new("SpotLight")
light.Face = Enum.NormalId.Bottom
light.Angle = 120
light.Range = 24
light.Brightness = 2
light.Parent = lamp

local collision = folder(map, "Collision")
local clip = folder(collision, "Clip")
part(clip, "FenceClip", Vector3.new(18.5, 7, 0.4), Vector3.new(-24, 3.5, 28), Enum.Material.SmoothPlastic, GREY).Transparency = 0.7

local barriers = folder(collision, "Barriers")
for _, side in { -1, 1 } do
	part(barriers, "Edge", Vector3.new(YARD, 60, 1), Vector3.new(0, 30, side * YARD / 2), Enum.Material.SmoothPlastic, GREY).Transparency = 0.8
	part(barriers, "Edge", Vector3.new(1, 60, YARD), Vector3.new(side * YARD / 2, 30, 0), Enum.Material.SmoothPlastic, GREY).Transparency = 0.8
end

local spawns = folder(map, "Spawns")
local groups = {
	FFA = folder(spawns, "FFA"),
	SideA = folder(spawns, "SideA"),
	SideB = folder(spawns, "SideB"),
}

local function spawnAt(group, x, z, lookX, lookZ)
	local spot = Instance.new("SpawnLocation")
	spot.Name = string.format("Spawn%02d", #groups[group]:GetChildren() + 1)
	spot.Anchored = true
	spot.Neutral = true
	spot.Size = Vector3.new(3, 1, 3)
	spot.CFrame = CFrame.lookAt(Vector3.new(x, 0.5, z), Vector3.new(lookX, 0.5, lookZ))
	spot.Transparency = 0.5
	spot.Parent = groups[group]
end

for index = 0, 15 do
	local angle = index / 16 * math.pi * 2
	spawnAt("FFA", math.cos(angle) * 50, math.sin(angle) * 50, 0, 0)
end
for index = 0, 7 do
	local x = -28 + index * 8
	spawnAt("SideA", x, -70, x, 0)
	spawnAt("SideB", x, 70, x, 0)
end

local lighting = folder(map, "Lighting")
lighting:SetAttribute("ClockTime", 14.5)
lighting:SetAttribute("Brightness", 2)
lighting:SetAttribute("Ambient", Color3.fromRGB(70, 70, 72))
lighting:SetAttribute("OutdoorAmbient", Color3.fromRGB(120, 122, 128))

map.Parent = workspace
print(`{map:GetFullName()}: {#map:GetDescendants()} instances`)
```

## Door settings

```luau
local door = workspace.MyMap.Doors.FrontDoor
door:SetAttribute("DoorClass", "Metal")
door:SetAttribute("HingeSide", "Right")
door:SetAttribute("DoorLocked", false)
```

## Gate with a button

```luau
local doors = workspace.MyMap.Doors

local gate = Instance.new("Part")
gate.Name = "Shutter"
gate.Anchored = true
gate.Size = Vector3.new(12, 10, 0.4)
gate.Position = Vector3.new(40, 5, 0)
gate.Material = Enum.Material.Metal
gate:AddTag("Gate")
gate:SetAttribute("GateTravel", 9)
gate:SetAttribute("GateSpeed", 4)
gate.Parent = doors

local button = Instance.new("Part")
button.Name = "ShutterButton"
button.Anchored = true
button.Size = Vector3.new(0.6, 0.8, 0.3)
button.Position = Vector3.new(47, 4, 0)
button:AddTag("GateButton")
button.Parent = doors

local link = Instance.new("ObjectValue")
link.Name = "Gate"
link.Value = gate
link.Parent = button
```

## Bullet settings

```luau
local map = workspace.MyMap

map.Props.Crate:SetAttribute("PierceDepth", 0.5)
map.World.House:AddTag("BulletStop")
map.Props.Fence:AddTag("BulletPassthrough")
```

## Lamp that a player can shoot off

```luau
local lamp = workspace.MyMap.Lights.Lamp
lamp:AddTag("Lamp")
lamp:AddTag("LampGlass")
lamp:SetAttribute("LampId", 1)
lamp:SetAttribute("LampFlicker", "faulty")
```

## Seat

```luau
local seat = Instance.new("Seat")
seat.Name = "Chair"
seat.Anchored = true
seat.CanTouch = false
seat.Size = Vector3.new(2, 0.4, 2)
seat.Position = Vector3.new(-6, 1.6, 4)
seat.Transparency = 1
seat:AddTag("SitSpot")
seat.Parent = workspace.MyMap.Props
```
