# Cómo hacer un mapa

Aquí todo se puede hacer de dos maneras: con los botones del plugin o a mano, con carpetas, atributos y etiquetas (tags). La segunda no necesita la ventana, así que una IA que trabaja en Studio puede construir un mapa entero.

El plugin está en inglés, por eso los nombres de los botones aparecen aquí como en él.

## Instalar el plugin

1. Descarga [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. En Studio abre la pestaña **Plugins**, haz clic en **Plugins Folder** y pon el archivo ahí. En Windows la carpeta es `%localappdata%\Roblox\Plugins`.
3. Reinicia Studio. En la pestaña Plugins aparece el botón **Maps**.

El plugin hace falta para subir el mapa. Construirlo se puede sin él.

## Tu primer mapa

1. Abre cualquier lugar en Studio, sirve un Baseplate vacío. Borra la base.
2. Haz clic en **Maps** y luego en **New map**. Aparece una casa pequeña con una puerta, una ventana, una valla y puntos de aparición.
3. Cámbiala, o borra lo que no necesites y construye lo tuyo.
4. Haz clic en **Check only**. Las líneas rojas hay que corregirlas, las amarillas son consejos.
5. Haz clic en **Upload** y copia el código.
6. Entra en tu servidor privado de Helmetcam, pulsa **F2**, abre **Match** y escribe el código.

## Construir con una IA

La IA tiene que poder ejecutar código en tu Studio: el asistente de Roblox o cualquier otra conectada con el [servidor MCP de Studio](https://create.roblox.com/docs/studio/mcp). Si la tuya solo escribe texto, pega tú su código en la **Command Bar**.

Dale primero esta guía. El botón **Copiar para la IA** de arriba la copia entera, o envíale el enlace `https://helmetcam.dev/es/guide.md`. Después escribe lo que quieres, por ejemplo:

```text
Lee https://helmetcam.dev/es/guide.md y construye un mapa de Helmetcam en el lugar que tengo abierto en Studio:
una gasolinera pequeña de noche, con tienda, taller y una valla alrededor.
Al terminar ejecuta la comprobación de la guía y corrige lo que encuentre.
```

Lo que debe hacer la IA:

1. Ejecutar el [script de un mapa nuevo](#new) o partir de una carpeta de mapa que ya exista.
2. Construir en las [carpetas](#folders) correctas. Anclar cada pieza (`Anchored`).
3. Usar solo las [clases, etiquetas y atributos](#allowed) que acepta el juego. En un mapa no hay scripts.
4. Poner los puntos de aparición en el suelo, con espacio libre alrededor.
5. Ejecutar la [comprobación](#check) y corregir todos los errores.
6. Pedirte que subas el mapa. Ese botón está en la ventana del plugin y solo tú puedes pulsarlo.

## Carpetas

Un mapa es una sola carpeta (`Folder`) en `Workspace` o `ServerStorage`. Su nombre es el nombre del mapa. Lleva el atributo `Format` con el número 1, así la encuentra el plugin.

```text
MyMap            Folder, atributo Format = 1
  Spawns         obligatoria
    FFA          SpawnLocation para todos
    SideA        SpawnLocation de un equipo
    SideB        SpawnLocation del otro equipo
  World          obligatoria, suelos y paredes
  Props          muebles, cajas, coches
  Doors          puertas y persianas
  Glass          ventanas que se rompen
  Lights         lámparas
  Sounds         sonidos
  Collision
    Clip         paredes solo para jugadores
    Barriers     el borde del mapa
  Lighting       hora del día, cielo, efectos
```

En el primer nivel solo pueden estar estos nombres, cada uno una vez. Omite los que no necesites. Dentro de una carpeta puedes crear todas las tuyas que quieras.

Con el plugin: selecciona piezas o modelos y haz clic en lo que son.

| Botón | A mano: mover a |
|---|---|
| A door | `Doors` |
| Breakable glass | `Glass` |
| A wall for players only | `Collision/Clip` |
| The edge of the map | `Collision/Barriers` |
| A prop | `Props` |
| Part of the world | `World` |

`World` y `Props` funcionan igual en el juego, las dos carpetas solo sirven para tener orden.

## Mapa nuevo con un script

Hace lo mismo que **New map**: suelo, casa, puerta, ventana, caja, valla, bordes, 16 + 8 + 8 puntos de aparición y luz. Pégalo en la Command Bar o deja que lo ejecute la IA.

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

También puedes descargar el mapa con el que empieza el plugin: [MapTemplate.rbxm](https://helmetcam.dev/MapTemplate.rbxm). Clic derecho en Workspace, **Insert from File**.

## Medidas

| Qué | Studs |
|---|---|
| Jugador de pie | 5 de alto |
| Jugador agachado | 4 de alto |
| Hueco de una puerta | 4 de ancho, 8 de alto |
| Paso estrecho | al menos 3 de ancho |
| Techo | de 11 a 12 |
| Ventana para entrar trepando | repisa a 3, hueco de al menos 3 de ancho y 4 de alto |
| Borde al que se trepa desde el suelo | hasta 6 |
| Borde al que se llega saltando | hasta 9 |
| Caída que hace daño | desde 13 |
| Andar y correr | 11 y 17 studs por segundo |

Un stud son unos 33 cm. Construye cerca del punto 0, 0, 0. Todo lo que está por debajo de Y = -500 se elimina.

## Puntos de aparición

- 16 `SpawnLocation` en `Spawns/FFA`. Con menos funciona, pero en un servidor lleno la gente aparecerá muy junta.
- 8 en `Spawns/SideA` y 8 en `Spawns/SideB`. Llena las dos o ninguna. Sin ellas el juego divide los de FFA en dos mitades.
- El jugador mira hacia donde mira la cara frontal. No la pongas contra una pared.
- Ponlos dentro de edificios o detrás de coberturas, para que nadie muera nada más aparecer.

Con el plugin: **Spawn**, **Team A spawn** y **Team B spawn** ponen uno donde estás mirando. A mano: un `SpawnLocation` de 3 × 1 × 3 apoyado en el suelo. En el juego son invisibles y se pueden atravesar.

## Puertas y persianas

Coloca la puerta cerrada, en su hueco, en la carpeta `Doors`. Puede ser una pieza o un modelo con manija y cristal. En un modelo gira la `PrimaryPart`, o la pieza más grande si no hay, y el resto cuelga de ella. Deja unos 0.1 studs libres a cada lado. La hoja puede tener hasta 1.2 studs de grosor.

Dos hojas juntas en el mismo hueco se convierten solas en una puerta doble.

| Atributo | Valores |
|---|---|
| `HingeSide` | `Left` o `Right`. Si la puerta cuelga del lado equivocado, usa el otro. |
| `DoorClass` | `Wooden`, `Metal`, `Double` o `Stall` (puerta ligera de baño público). Cambia el peso y el sonido. |
| `DoorLocked` | `true` para una puerta que nunca se abre |
| `DoorEdgeThickness` | Para una hoja gruesa que se abre muy poco: el grosor real de su borde, en studs |

```luau
local door = workspace.MyMap.Doors.FrontDoor
door:SetAttribute("DoorClass", "Metal")
door:SetAttribute("HingeSide", "Right")
door:SetAttribute("DoorLocked", false)
```

Para una bisagra en un sitio poco común añade a la hoja un `Attachment` llamado `Hinge`, con el eje X hacia arriba.

Una persiana enrollable es una sola pieza en `Doors` con la etiqueta `Gate`. `GateTravel` es cuántos studs se abre y `GateSpeed` la velocidad. Se abre con F, en la propia persiana o en una pieza con la etiqueta `GateButton`:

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

## Cristal

Pon los cristales en `Glass`. Se rompen con balas y con jugadores que corren o saltan a través de ellos.

- Solo un `Part` de bloque normal, sin mallas ni uniones.
- Hasta 0.5 studs de grosor. Con `GlassBrittleness`, hasta 2.
- Un cristal por hueco, tocando el marco.

| Atributo | Valores |
|---|---|
| `GlassBrittleness` | De 0 a 1. Con 0 las balas dejan agujeros y grietas, como en un parabrisas. Con 1 el cristal estalla al momento. |
| `GlassNoBodyBreak` | `true`: lo rompen las balas, los jugadores no |

El cristal de una puerta se queda en el modelo de la puerta, con el material `Glass`. Las balas lo atraviesan.

## Balas

Normalmente no hay que hacer nada: que una bala atraviese una pieza depende de su material y su grosor.

| Material | Un rifle atraviesa | Una pistola atraviesa |
|---|---|---|
| Madera, hormigón, ladrillo, yeso, plástico | cerca de 1 stud | cerca de 0.5 |
| Metal | cerca de 0.5 | cerca de 0.2 |
| Tela, cuero, goma | cerca de 0.8 | cerca de 0.4 |

Cámbialo solo donde no encaje:

| Botón | A mano | Para |
|---|---|---|
| Hollow | atributo `PierceDepth` = 0.5 | Cajas, taquillas, neveras. El número es cuánto material encuentra la bala, sea cual sea el tamaño. |
| Never go through | etiqueta `BulletStop` | Cobertura segura |
| Fly through | etiqueta `BulletPassthrough` | Vallas, barandillas, arbustos |
| By material | quitar todo esto | Volver a lo normal |

En una carpeta o un modelo vale para todo lo que hay dentro. Una pieza con su propio ajuste lo conserva. Las piezas puestas directamente en `Collision` paran todas las balas. Con la etiqueta `BulletPierce` también ahí decide el material.

```luau
local map = workspace.MyMap

map.Props.Crate:SetAttribute("PierceDepth", 0.5)
map.World.House:AddTag("BulletStop")
map.Props.Fence:AddTag("BulletPassthrough")
```

## Paredes invisibles

Todo lo que está en `Collision` es invisible en el juego. Mientras construyes, dale color y hazlo semitransparente.

- `Collision/Clip`: solo para a los jugadores, las balas pasan. Para vallas, montones de chatarra y escaleras incómodas.
- `Collision/Barriers`: el borde del mapa. También solo para jugadores. Hazlo alto, los jugadores trepan.
- Directamente en `Collision`: para a jugadores y balas. Una forma sencilla dentro de una malla complicada.

Cierra el mapa por todos los lados. Revisa los tejados: si se puede subir, alguien subirá.

## Lámparas

Pon un `SpotLight`, `SurfaceLight` o `PointLight` dentro de una pieza. La luz con sombras es lo más pesado de un mapa:

- Activa `Shadows` solo en las lámparas importantes, y solo en `SpotLight` y `SurfaceLight` con un `Angle` de 120 o menos.
- Pon `Range` lo más bajo posible.

Para que una lámpara se rompa de un disparo, pon la etiqueta `Lamp` a la pieza con la luz, la etiqueta `LampGlass` al tubo que brilla y el mismo número en `LampId` a las dos. Puede ser la misma pieza. `LampFlicker` la hace parpadear: `faulty` de vez en cuando, `dying` casi apagada.

```luau
local lamp = workspace.MyMap.Lights.Lamp
lamp:AddTag("Lamp")
lamp:AddTag("LampGlass")
lamp:SetAttribute("LampId", 1)
lamp:SetAttribute("LampFlicker", "faulty")
```

## Hora del día y cielo

La carpeta `Lighting` lleva atributos con los nombres de las propiedades del servicio Lighting. Lo que falta queda como en el juego. El servicio Lighting de tu lugar no cambia nada en el juego.

`Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`

Pon `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect` y `SunRaysEffect` en la misma carpeta. Las nubes son un `Configuration` llamado `Clouds` con los atributos `Color`, `Cover`, `Density`, `Enabled`.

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

Para ver el resultado en Studio, copia los mismos valores en el servicio Lighting.

## Terreno

El terreno no necesita carpeta. El plugin toma el terreno del lugar donde está el mapa, con agua y colores. Si es de otra cosa, pon en la carpeta del mapa el atributo `LeaveTerrain` = `true`, o haz clic en esa línea en los resultados. Las balas no atraviesan el terreno. Los trozos muy alejados del resto pueden quedar fuera, la comprobación te avisa.

## Mallas, uniones y texturas

- **Las mallas** tienen que estar subidas a Roblox y ser **Open Use**, o el juego no puede cargarlas. Se configura en la página de la malla en Creator Hub.
- **Las uniones** funcionan. El juego las vuelve a montar con sus piezas, así que no estires una unión terminada: sepárala, estira las piezas y únelas otra vez. Las uniones hechas de mallas no funcionan.
- **Las texturas** funcionan: `Decal`, `Texture` y `SurfaceAppearance`. Las imágenes tienen que estar subidas a Roblox.
- Tu propio `MaterialVariant` se queda en tu lugar. Usa `Texture` o `SurfaceAppearance`.
- En mallas pequeñas y sencillas pon `CollisionFidelity` en `Box` o `Hull`.

## Carteles

Un cartel es un `SurfaceGui` en una pieza con un `TextLabel` o `ImageLabel` dentro. `BillboardGui` también funciona. Hasta 300 letras por texto. Roblox filtra todos los textos y lo que no pasa queda vacío. Los botones y los campos de texto no funcionan.

Después de un mapa con carteles, la misma persona puede cargar el siguiente mapa nuevo solo un minuto más tarde. Es una regla de Roblox.

## Sonidos y efectos

- Un `Sound` dentro de una pieza se oye cerca de ella, `RollOffMaxDistance` marca hasta dónde. Puesto directamente en la carpeta `Sounds` se oye en todas partes.
- Para un sonido continuo activa `Looped` y `Playing`. `Volume` llega hasta 1.
- Usa sonidos de la Creator Store que pueda usar todo el mundo. Los demás no sonarán.
- `ParticleEmitter`, `Beam`, `Fire` y `Smoke` funcionan.

## Sitios para sentarse

Un `Seat` anclado con `CanTouch` desactivado y la etiqueta `SitSpot`. El jugador mira hacia la cara frontal. El asiento puede ser invisible y estar dentro de una silla.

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

## Qué acepta el juego

Lo que no está en esta lista no aparecerá en el juego. La comprobación te avisa.

**Clases:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Etiquetas:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. El juego pone solo `Door`, `BreakableGlass` y `ThinGlass`.

**Atributos:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`. Escribe los nombres exactamente así.

Los scripts, personajes con `Humanoid`, herramientas, `ScreenGui`, restricciones (constraints) y vehículos no funcionan.

Ancla todo. Una pieza que no está anclada ni soldada a otra anclada se cae al empezar la ronda.

## Límites

| Qué | Límite | A los teléfonos les cuesta desde |
|---|---|---|
| Archivo | 10 MB | |
| Piezas | 60 000 | 15 000 |
| Luces | 1500 | 400 |
| Luces con sombras | 200 | 60 |
| Partículas | 300 | 60 |
| Imágenes y texturas | 15 000 | 3000 |
| Sonidos | 150 | |
| Textos | 400 | |
| Uniones distintas | 3000 | |

Mucha gente juega en el teléfono. Lo que más ayuda es tener menos piezas, menos sombras y repetir las mismas mallas.

## Comprobar sin el plugin

Encuentra los mismos errores que el plugin y además los puntos de aparición que flotan o están dentro de una pared. En la primera línea pon el nombre de tu mapa.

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

`ERROR` impide subir el mapa. A `WARNING` conviene echarle un vistazo.

## Subir y jugar

1. Abre la ventana del plugin y haz clic en **Upload**. La primera vez Studio pide permiso para conectarse a helmetcam.dev, acéptalo.
2. Recibes un código de seis letras y cifras. También queda guardado en el atributo `MapCode` de la carpeta del mapa.
3. Crea un servidor privado en Helmetcam y entra.
4. Pulsa **F2**, abre **Match** y escribe el código. O escribe `load CÓDIGO` en la pestaña **Console**. Añade `ffa`, `tdm` o `gungame` para elegir el modo: `load 7KQ2MX tdm`.

Pueden cargar mapas el dueño del servidor privado y sus administradores. Por ahora los mapas de jugadores solo funcionan en servidores privados.

Para actualizar un mapa, súbelo otra vez. El código no cambia. **Upload as a new map** da un código nuevo. Solo se puede actualizar desde el mismo ordenador y la misma cuenta de Roblox.

## Si algo va mal

| Qué ves | Qué hacer |
|---|---|
| El plugin no ve el mapa | El mapa debe ser un `Folder` directamente en `Workspace` o `ServerStorage` con el atributo `Format` = 1, un número |
| No hay botón **Maps** | El archivo no está en la carpeta de plugins o no has reiniciado Studio |
| «helmetcam.dev cannot be reached» | Acepta la conexión cuando Studio lo pida. Si ya lo hiciste, prueba dentro de un minuto. |
| Falta una malla en el juego | No es Open Use |
| Una puerta no se abre | Toca el marco o el suelo, o no está en `Doors` |
| La puerta cuelga del lado equivocado | Cambia `HingeSide` |
| La ventana no se rompe | No está en `Glass` o es una malla |
| Las balas atraviesan la cobertura | Etiqueta `BulletStop` |
| Las balas se paran en una valla | Etiqueta `BulletPassthrough` |
| Las piezas se caen al empezar | Ánclalas |
| Está demasiado oscuro o claro | Cambia los atributos de la carpeta `Lighting`, no el servicio Lighting |
