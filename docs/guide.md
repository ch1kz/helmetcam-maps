# How to make a map

There are two ways to do everything here: with buttons in the plugin window, or by hand with folders, attributes and tags. The second way needs no window, so an AI that works in Studio can build a whole map with it.

## Install the plugin

1. Download [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. In Studio open the **Plugins** tab, click **Plugins Folder** and put the file there. On Windows the folder is `%localappdata%\Roblox\Plugins`.
3. Restart Studio. The Plugins tab now has a **Maps** button.

You need the plugin to upload a map. You can build one without it.

## Your first map

1. Open any place in Studio, an empty Baseplate is fine. Delete the baseplate.
2. Click **Maps**, then **New map**. You get a small house with a door, a window, a fence and spawns.
3. Change it, or delete what you don't need and build your own.
4. Click **Check only**. Red lines have to be fixed, yellow ones are advice.
5. Click **Upload** and copy the code.
6. Join your private server in Helmetcam, press **F2**, open **Match**, enter the code.

## Building with an AI

The AI has to be able to run code in your Studio: Roblox's own Assistant, or any AI connected through the [Studio MCP server](https://create.roblox.com/docs/studio/mcp). If yours can only write text, paste its code into the **Command Bar** yourself.

Give it this guide first. The **Copy for AI** button above copies all of it, or send the link `https://helmetcam.dev/guide.md`. Then write what you want, for example:

```text
Read https://helmetcam.dev/guide.md and build a Helmetcam map in my open Studio place:
a small gas station at night, with a shop, a garage and a fence around it.
Run the check from the guide when you are done and fix what it finds.
```

What the AI should do:

1. Run the [script for a new map](#new), or start from an existing map folder.
2. Build into the right [folders](#folders). Anchor every part.
3. Use only the [classes, tags and attributes](#allowed) the game takes. There are no scripts on a map.
4. Put the spawns on the floor with free space around them.
5. Run the [check](#check) and fix every error.
6. Ask you to upload. That button is in the plugin window and only you can press it.

## Folders

A map is one `Folder` in `Workspace` or `ServerStorage`. Its name is the name of the map. It has the attribute `Format` with the number 1, that is how the plugin finds it.

```text
MyMap            Folder, attribute Format = 1
  Spawns         required
    FFA          SpawnLocations for everyone
    SideA        SpawnLocations of one team
    SideB        SpawnLocations of the other team
  World          required, floors and walls
  Props          furniture, crates, cars
  Doors          doors and gates
  Glass          windows that break
  Lights         lamps
  Sounds         sounds
  Collision
    Clip         walls for players only
    Barriers     the edge of the map
  Lighting       time of day, sky, effects
```

Only these names can be at the top, and each of them only once. Skip the ones you don't need. Inside a folder make as many folders of your own as you like.

With the plugin: select parts or models and click what they are.

| Button | By hand: move it into |
|---|---|
| A door | `Doors` |
| Breakable glass | `Glass` |
| A wall for players only | `Collision/Clip` |
| The edge of the map | `Collision/Barriers` |
| A prop | `Props` |
| Part of the world | `World` |

`World` and `Props` work the same in the game, the two folders only keep the Explorer tidy.

## New map by script

This does what **New map** does: floor, house, door, window, crate, fence, borders, 16 + 8 + 8 spawns, light. Paste it into the Command Bar or let the AI run it.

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

You can also download the map the plugin starts with, [MapTemplate.rbxm](https://helmetcam.dev/MapTemplate.rbxm): right-click Workspace, **Insert from File**.

## Sizes

| What | Studs |
|---|---|
| A standing player | 5 high |
| A crouching player | 4 high |
| Doorway | 4 wide, 8 high |
| Narrow passage | at least 3 wide |
| Ceiling | 11 to 12 |
| Window to climb through | sill at 3, opening at least 3 wide and 4 high |
| Ledge a player climbs from the ground | up to 6 |
| Ledge a player reaches with a jump | up to 9 |
| Fall that hurts | from 13 |
| Walking, sprinting | 11 and 17 studs a second |

One stud is about 33 cm. Build around the point 0, 0, 0. Everything below Y = -500 is destroyed.

## Spawns

- 16 `SpawnLocation` in `Spawns/FFA`. Fewer work, but on a full server people will spawn close to each other.
- 8 in `Spawns/SideA` and 8 in `Spawns/SideB`. Fill both or neither. Without them the game cuts the FFA spawns into two halves.
- Players look where the front of the spawn looks. Turn it away from walls.
- Keep them inside buildings or behind cover, so nobody is shot right after spawning.

With the plugin: **Spawn**, **Team A spawn** and **Team B spawn** put one where you are looking. By hand: a `SpawnLocation`, 3 × 1 × 3, lying on the floor. The game makes spawns invisible and lets players walk through them.

## Doors and gates

Place the door closed, in its frame, in the folder `Doors`. It can be one part or a model with a handle and a window in it. In a model the `PrimaryPart` swings, or the biggest part if there is none, and the rest hangs on it. Leave a gap of about 0.1 studs on each side. The leaf can be up to 1.2 studs thick.

Two leaves side by side in one doorway become a double door on their own.

| Attribute | Values |
|---|---|
| `HingeSide` | `Left` or `Right`. If the door hangs on the wrong side, use the other one. |
| `DoorClass` | `Wooden`, `Metal`, `Double` or `Stall` (a light toilet door). Changes the weight and the sound. |
| `DoorLocked` | `true` for a door that never opens |
| `DoorEdgeThickness` | For a thick leaf that opens too little: how thick its edge really is, in studs |

```luau
local door = workspace.MyMap.Doors.FrontDoor
door:SetAttribute("DoorClass", "Metal")
door:SetAttribute("HingeSide", "Right")
door:SetAttribute("DoorLocked", false)
```

For a hinge in an unusual place add an `Attachment` named `Hinge` to the leaf, with its X axis pointing up.

A shutter that rolls up is one part in `Doors` with the tag `Gate`. `GateTravel` is how far it opens in studs, `GateSpeed` how fast. It opens with F, on the gate itself or on a part with the tag `GateButton`:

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

## Glass

Put the panes into `Glass`. They break from bullets and from people who run or jump through them.

- Only a plain block `Part`, no meshes and no unions.
- Up to 0.5 studs thick. With `GlassBrittleness` up to 2.
- One pane for each window opening, touching the frame.

| Attribute | Values |
|---|---|
| `GlassBrittleness` | From 0 to 1. At 0 bullets leave holes and cracks, like in a windshield. At 1 the pane shatters at once. |
| `GlassNoBodyBreak` | `true`: bullets break it, people don't |

Glass inside a door stays in the door model with the material `Glass`. Bullets go through it.

## Bullets

Normally you do nothing: a bullet goes through a part depending on its material and thickness.

| Material | A rifle goes through | A pistol goes through |
|---|---|---|
| Wood, concrete, brick, plaster, plastic | about 1 stud | about 0.5 |
| Metal | about 0.5 | about 0.2 |
| Fabric, leather, rubber | about 0.8 | about 0.4 |

Change it only where this is wrong:

| Button | By hand | For |
|---|---|---|
| Hollow | attribute `PierceDepth` = 0.5 | Crates, lockers, fridges. The number is how much material the bullet meets, whatever the size. |
| Never go through | tag `BulletStop` | Solid cover |
| Fly through | tag `BulletPassthrough` | Fences, railings, bushes |
| By material | remove all of these | Back to normal |

On a folder or a model it works for everything inside. A part with its own setting keeps it. Parts directly in `Collision` stop every bullet. With the tag `BulletPierce` the material decides there too.

```luau
local map = workspace.MyMap

map.Props.Crate:SetAttribute("PierceDepth", 0.5)
map.World.House:AddTag("BulletStop")
map.Props.Fence:AddTag("BulletPassthrough")
```

## Invisible walls

Everything in `Collision` is invisible in the game. Colour it and make it half transparent while you build.

- `Collision/Clip`: only players are stopped, bullets fly through. For fences, piles of junk and stairs that are hard to walk on.
- `Collision/Barriers`: the edge of the map. Also only for players. Make it high, players climb.
- Directly in `Collision`: stops both players and bullets. For a simple shape inside a complicated mesh.

Close every side of the map. Check roofs too: if a player can climb up there, they will.

## Lamps

Put a `SpotLight`, `SurfaceLight` or `PointLight` into a part. Light with shadows is the most expensive thing on a map:

- Turn `Shadows` on only for the lamps that matter, and only for `SpotLight` and `SurfaceLight` with an `Angle` of 120 or less.
- Keep `Range` as small as it can be.

To make a lamp break when it is shot, give the part with the light the tag `Lamp`, the glowing tube the tag `LampGlass`, and both the same number in `LampId`. It can be one and the same part. `LampFlicker` makes it flicker: `faulty` for now and then, `dying` for almost out.

```luau
local lamp = workspace.MyMap.Lights.Lamp
lamp:AddTag("Lamp")
lamp:AddTag("LampGlass")
lamp:SetAttribute("LampId", 1)
lamp:SetAttribute("LampFlicker", "faulty")
```

## Time of day and sky

The folder `Lighting` holds attributes named like the properties of the Lighting service. What is missing stays as the game has it. Setting the Lighting service of your own place changes nothing in the game.

`Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`

Put `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect` and `SunRaysEffect` into the same folder. Clouds are a `Configuration` named `Clouds` with the attributes `Color`, `Cover`, `Density`, `Enabled`.

```luau
local lighting = workspace.MyMap.Lighting
lighting:SetAttribute("ClockTime", 18.2)
lighting:SetAttribute("Brightness", 1.5)
lighting:SetAttribute("Ambient", Color3.fromRGB(50, 52, 60))
lighting:SetAttribute("OutdoorAmbient", Color3.fromRGB(90, 95, 110))

local air = Instance.new("Atmosphere")
air.Density = 0.35
air.Haze = 1.5
air.Parent = lighting

local clouds = Instance.new("Configuration")
clouds.Name = "Clouds"
clouds:SetAttribute("Cover", 0.7)
clouds:SetAttribute("Density", 0.6)
clouds.Parent = lighting
```

To see the result in Studio, copy the same values into the Lighting service.

## Terrain

Terrain needs no folder. The plugin takes the terrain of the place the map stands in, with water and colours. If it belongs to something else, set the attribute `LeaveTerrain` = `true` on the map folder, or click that line in the results of the check. Bullets don't go through terrain. Pieces far away from everything else may be missed, the check says so.

## Meshes, unions and textures

- **Meshes** have to be uploaded to Roblox and be **Open Use**, or the game can't load them. You set that on the page of the mesh in Creator Hub.
- **Unions** work. The game puts them together again from their parts, so don't stretch a finished union: separate it, stretch the parts, join them again. Unions made of meshes don't work.
- **Textures** work: `Decal`, `Texture` and `SurfaceAppearance`. Images have to be uploaded to Roblox.
- Your own `MaterialVariant` stays in your place. Use `Texture` or `SurfaceAppearance` instead.
- Set `CollisionFidelity` of small and simple meshes to `Box` or `Hull`.

## Signs

A sign is a `SurfaceGui` in a part with a `TextLabel` or `ImageLabel` in it. `BillboardGui` works too. Up to 300 letters on one label. Roblox filters every text, and what doesn't pass stays empty. Buttons and text fields don't work.

After a map with signs the same person can load the next new map only a minute later. That is a rule of Roblox.

## Sounds and effects

- A `Sound` inside a part is heard near that part, `RollOffMaxDistance` sets how far. Directly in the folder `Sounds` it is heard everywhere.
- For a sound that always plays turn on `Looped` and `Playing`. `Volume` goes up to 1.
- Take sounds from the Creator Store that everyone may use. Others stay silent.
- `ParticleEmitter`, `Beam`, `Fire` and `Smoke` work.

## Places to sit

An anchored `Seat` with `CanTouch` off and the tag `SitSpot`. Its front is where the player looks. The seat can be invisible and stand inside a chair.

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

## What the game takes

Anything that isn't listed here is missing in the game. The check tells you about it.

**Classes:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Tags:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. The game sets `Door`, `BreakableGlass` and `ThinGlass` itself.

**Attributes:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`. Write the names exactly like this.

Scripts, characters with a `Humanoid`, tools, `ScreenGui`, constraints and vehicles don't work.

Anchor everything. A part that isn't anchored or welded to an anchored one falls when the round starts.

## Limits

| What | Limit | Phones struggle above |
|---|---|---|
| File | 10 MB | |
| Parts | 60,000 | 15,000 |
| Lights | 1500 | 400 |
| Lights with shadows | 200 | 60 |
| Particle effects | 300 | 60 |
| Images and textures | 15,000 | 3000 |
| Sounds | 150 | |
| Texts | 400 | |
| Different unions | 3000 | |

Many people play on phones. Fewer parts, fewer shadows and repeated meshes help most.

## Check without the plugin

This finds the same errors as the plugin, and also spawns that hang in the air or stand in a wall. Change the name in the first line to the name of your map.

```luau
local map = workspace:FindFirstChild("MyMap") or game.ServerStorage:FindFirstChild("MyMap")
assert(map, "put the name of your map folder into the first line")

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

if not map:IsA("Folder") then bad("the map has to be a Folder") end
if map:GetAttribute("Format") ~= 1 then bad("the map folder needs the attribute Format = 1") end

local seen = {}
for _, child in map:GetChildren() do
	if not table.find(FOLDERS, child.Name) then bad(`{child.Name}: not a folder of the format, move it into World or Props`) end
	if not child:IsA("Folder") then bad(`{child.Name} is a {child.ClassName}, not a Folder`) end
	if seen[child.Name] then bad(`two folders are called {child.Name}`) end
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
		bad(`Spawns.{group.Name}: only FFA, SideA and SideB belong here`)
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
		if not floor then odd(`{spot:GetFullName()} has no floor under it`) end
		if #workspace:GetPartBoundsInBox(spot.CFrame * CFrame.new(0, 3.2, 0), Vector3.new(2, 4.5, 2), room) > 0 then odd(`{spot:GetFullName()} stands inside something`) end
	end
end
if counts.FFA == 0 then bad("Spawns.FFA has no SpawnLocation") end
if (counts.SideA == 0) ~= (counts.SideB == 0) then bad("SideA and SideB: fill both or neither") end
if counts.FFA < 16 then odd(`{counts.FFA} spawns in FFA, a full server wants 16`) end
if counts.SideA > 0 and math.min(counts.SideA, counts.SideB) < 8 then odd("a full server wants 8 spawns in SideA and 8 in SideB") end

for _, pane in if seen.Glass then map.Glass:GetDescendants() else {} do
	if not pane:IsA("BasePart") then continue end

	local thin, middle, wide = sizes(pane)
	local most = if pane:GetAttribute("GlassBrittleness") then 2 else 0.5
	if pane.ClassName ~= "Part" or pane.Shape ~= Enum.PartType.Block then bad(`{pane:GetFullName()}: only block Parts break`) end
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
		if thin > 1.2 or middle < 2 then bad(`{item:GetFullName()} is not shaped like a door leaf`) end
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
		if not table.find(TAGS, tag) then odd(`{item:GetFullName()}: the tag {tag} means nothing in the game`) end
	end
	for class in LIMITS do
		if item:IsA(class) then totals[class] = (totals[class] or 0) + 1 end
	end
end

for class, count in lost do odd(`{count} {class} will be missing: the game does not take this class`) end
for class, count in totals do
	if count > LIMITS[class] then bad(`{count} {class}, the limit is {LIMITS[class]}`) end
end
if (totals.BasePart or 0) > 15000 then odd(`{totals.BasePart} parts, phones struggle above 15000`) end

for index, text in errors do if index <= 40 then print(`ERROR {text}`) end end
for index, text in warnings do if index <= 40 then print(`WARNING {text}`) end end
print(`{#errors} errors, {#warnings} warnings, {totals.BasePart or 0} parts, spawns {counts.FFA} / {counts.SideA} / {counts.SideB}`)
```

`ERROR` stops the upload. `WARNING` is worth a look.

## Upload and play

1. Open the plugin window and click **Upload**. The first time Studio asks to connect to helmetcam.dev, allow it.
2. You get a code of six letters and digits. It is also saved in the attribute `MapCode` of the map folder.
3. In Helmetcam create a private server and join it.
4. Press **F2**, open **Match** and enter the code. Or type `load CODE` in the **Console** tab. Add `ffa`, `tdm` or `gungame` to choose the mode: `load 7KQ2MX tdm`.

The owner of the private server and its admins can load maps. For now players' maps are played on private servers only.

To update a map, upload it again. The code stays the same. **Upload as a new map** gives a new code. You can update it only from the same computer and the same Roblox account.

## If something is wrong

| What you see | What to do |
|---|---|
| The plugin doesn't see the map | The map has to be a `Folder` directly in `Workspace` or `ServerStorage` with the attribute `Format` = 1, a number |
| No **Maps** button | The file isn't in the plugins folder, or Studio wasn't restarted |
| "helmetcam.dev cannot be reached" | Allow the connection when Studio asks. If you did, try again in a minute. |
| A mesh is missing in the game | It isn't Open Use |
| A door doesn't open | It touches the frame or the floor, or it isn't in `Doors` |
| The door hangs on the wrong side | Change `HingeSide` |
| The window doesn't break | It isn't in `Glass`, or it is a mesh |
| Bullets go through cover | Tag `BulletStop` |
| Bullets stop at a fence | Tag `BulletPassthrough` |
| Parts fall at the start | Anchor them |
| It's too dark or too bright | Set the attributes on the folder `Lighting`, not the Lighting service |
