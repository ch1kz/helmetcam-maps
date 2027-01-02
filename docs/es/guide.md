# Guía de mapas de Helmetcam

Esta guía contiene las reglas para los mapas de Helmetcam. Explica cómo comprobar, subir y jugar un mapa. No explica cómo construir en Roblox Studio.

La interfaz del plugin está en inglés. Los nombres de los botones no están traducidos.

## Instalar el plugin

1. Descargue [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. Abra Roblox Studio.
3. Abra la pestaña **Plugins**.
4. Haga clic en **Plugins Folder**.
5. Ponga el archivo en esta carpeta.
6. Cierre Studio y ábralo de nuevo.
7. Asegúrese de que la pestaña **Plugins** muestra el botón **Maps**.

## Añadir rápidamente un mapa terminado

Utilice este procedimiento si el mapa ya está construido.

1. Abra el lugar que contiene el mapa. Si el mapa es un modelo, inserte el modelo en `Workspace`.
2. Haga clic en **Maps**. Se abre la ventana del plugin.
3. Haga clic en **Use this place**. El plugin mueve todas las piezas y los modelos de `Workspace` a una carpeta de mapa, las ancla y copia la iluminación.
4. Introduzca el nombre del mapa en el campo **MAP NAME**.
5. Apunte el centro de la vista al suelo y haga clic en **Spawn**. Añada como mínimo un punto de aparición. La cantidad recomendada es 16.
6. Haga clic en **Upload**. Si Studio solicita acceso a helmetcam.dev, conceda el permiso.
7. Copie el código del mapa.
8. Introduzca el código en su [servidor privado](#play): **F2**, pestaña **Match**.

- Si el mapa ya tiene objetos `SpawnLocation`, el plugin los mueve a `Spawns/FFA`. Si hay 16 o más, omita el paso 5.
- Para añadir solo una parte del lugar, seleccione los objetos y haga clic en **Use the selection**.
- Para cancelar el paso 3, pulse **Ctrl+Z**.
- Los scripts del mapa no funcionan en el juego. Para que una puerta se abra, seleccione solo esa puerta y haga clic en **A door**.
- Las mallas deben ser [Open Use](#objects).

## Crear un mapa nuevo

1. Abra un lugar en Studio.
2. Haga clic en **Maps**. Se abre la ventana del plugin.
3. Haga clic en **New map**. El plugin añade una carpeta de mapa con ejemplos.
4. Construya el mapa en esta carpeta. Respete las reglas de esta guía.
5. Elimine los ejemplos que no utilice.
6. Haga clic en **Check only**.
7. Corrija la causa de cada línea roja. No se puede subir un mapa con líneas rojas.
8. Lea cada línea amarilla. Indica un posible problema.

## Subir un mapa

1. Haga clic en **Upload**.
2. Si Studio solicita acceso a helmetcam.dev, conceda el permiso.
3. Copie el código del mapa. El código tiene seis caracteres.

El plugin también escribe el código en el atributo `MapCode` de la carpeta del mapa.

Para actualizar el mapa, haga clic en **Upload the update**. El código no cambia. Utilice el mismo ordenador y la misma cuenta de Roblox.

Para obtener un código nuevo para el mismo mapa, haga clic en **Upload as a new map**.

## Jugar un mapa

Estos mapas funcionan solo en un servidor privado. Solo el propietario y los administradores del servidor pueden cargar un mapa.

1. Inicie su servidor privado en Helmetcam.
2. Pulse **F2**.
3. Abra la pestaña **Match**.
4. Introduzca el código del mapa.

También puede utilizar un comando. Abra la pestaña **Console** e introduzca uno de estos comandos:

| Comando | Resultado |
|---|---|
| `load 7KQ2MX` | Carga el mapa |
| `load 7KQ2MX ffa` | Carga el mapa en el modo todos contra todos |
| `load 7KQ2MX tdm` | Carga el mapa en el modo por equipos |
| `load 7KQ2MX gungame` | Carga el mapa en el modo Gun Game |

## Utilizar una IA

Una IA puede crear un mapa sin la ventana del plugin. La IA debe poder ejecutar código en Studio. Utilice Roblox Assistant o el [servidor MCP de Studio](https://create.roblox.com/docs/studio/mcp).

1. Haga clic en **Copiar para la IA** al principio de esta página. Este texto también contiene datos y scripts para la IA.
2. Entregue el texto a la IA.
3. Indique a la IA qué mapa debe crear.
4. Haga una [comprobación](#check) del mapa.
5. Haga clic en **Upload** en la ventana del plugin. La IA no puede realizar este paso.

También puede entregar este enlace a la IA: `https://helmetcam.dev/es/guide.md`

## Carpeta del mapa

Un mapa es una sola `Folder` en `Workspace` o en `ServerStorage`. El nombre de la carpeta es el nombre del mapa. La carpeta debe tener el atributo `Format` con el número 1.

Ponga cada objeto en la carpeta correcta:

| Carpeta | Contenido | Botón del plugin |
|---|---|---|
| `World` | Suelos, paredes y edificios. Esta carpeta es obligatoria si el mapa no tiene terreno. | **Part of the world** |
| `Props` | Muebles, vehículos y otros objetos | **A prop** |
| `Spawns/FFA` | Puntos de aparición para todos los jugadores. Esta carpeta es obligatoria. | **Spawn** |
| `Spawns/SideA` | Puntos de aparición del equipo A | **Team A spawn** |
| `Spawns/SideB` | Puntos de aparición del equipo B | **Team B spawn** |
| `Doors` | Puertas y portones | **A door** |
| `Glass` | Cristal que se puede romper | **Breakable glass** |
| `Lights` | Lámparas | |
| `Sounds` | Sonidos | |
| `Collision` | Paredes invisibles que detienen a los jugadores y las balas | |
| `Collision/Clip` | Paredes invisibles que detienen solo a los jugadores | **A wall for players only** |
| `Collision/Barriers` | Los límites del mapa. Detienen solo a los jugadores. | **The edge of the map** |
| `Lighting` | Hora del día, cielo y efectos | **Copy from Lighting** |

Para mover un objeto con el plugin, seleccione el objeto y haga clic en el botón. Los botones de aparición añaden un punto nuevo en el centro de la vista.

- En el nivel superior, utilice solo los nombres de carpeta de esta tabla.
- Utilice cada nombre una sola vez.
- Puede añadir más carpetas dentro de estas carpetas.
- `World` y `Props` tienen la misma función en el juego.
- Ancle todas las piezas (`Anchored`). Una pieza sin anclar cae cuando empieza la ronda.

## Dimensiones

| Elemento | Dimensión |
|---|---|
| Jugador de pie | 5 studs de alto |
| Jugador agachado | 4 studs de alto |
| Vano de puerta | 4 studs de ancho, 8 studs de alto |
| Pasillo | 3 studs de ancho o más |
| Ventana por la que puede pasar un jugador | Alféizar a 3 studs. Abertura de 3 × 4 studs o más. |
| Altura máxima para trepar desde el suelo | 6 studs |
| Altura máxima para trepar con un salto | 9 studs |
| Caída que causa una lesión | 13 studs o más |
| Velocidad de un jugador | 11 studs por segundo (caminar), 17 studs por segundo (correr) |

Un stud equivale a unos 33 cm. El juego elimina todas las piezas por debajo de Y = -500.

## Puntos de aparición

| Carpeta | Cantidad recomendada |
|---|---|
| `Spawns/FFA` | 16 |
| `Spawns/SideA` | 8 |
| `Spawns/SideB` | 8 |

- Utilice solo objetos `SpawnLocation`.
- Ponga cada punto de aparición sobre un suelo.
- La cara frontal del punto indica la dirección en la que mira el jugador.
- Rellene `SideA` y `SideB`, o deje vacías las dos carpetas. Si están vacías, el juego reparte los puntos de FFA entre los equipos.
- Los puntos de aparición son invisibles en el juego. Los jugadores pueden atravesarlos.

## Puertas y portones

Ponga cada puerta en la carpeta `Doors` en posición cerrada. Una puerta es una pieza o un modelo. En un modelo, la hoja es el `PrimaryPart`. Si no hay `PrimaryPart`, la hoja es la pieza más grande.

- El grosor máximo de la hoja es de 1.2 studs.
- Deje un espacio de 0.1 studs entre la hoja y el marco.
- Dos hojas en el mismo vano se convierten automáticamente en una puerta doble.

| Atributo | Valor |
|---|---|
| `HingeSide` | `Left` o `Right` |
| `DoorClass` | `Wooden`, `Metal`, `Double` o `Stall`. Define el peso y el sonido. |
| `DoorLocked` | `true`: la puerta no se abre |
| `DoorEdgeThickness` | El grosor del borde de la puerta en studs. Utilícelo si una puerta gruesa no se abre por completo. |

Para definir la posición de la bisagra, añada a la hoja un `Attachment` con el nombre `Hinge`. Su eje X debe apuntar hacia arriba.

Un portón es una pieza en `Doors` con la etiqueta `Gate`. Se mueve hacia arriba. Un jugador lo abre con la tecla **F**.

| Atributo o etiqueta | Función |
|---|---|
| `GateTravel` | La distancia que recorre el portón, en studs |
| `GateSpeed` | La velocidad del portón, en studs por segundo |
| `GateButton` | La etiqueta de una pieza que acciona el portón. Añada a esta pieza un `ObjectValue` con el nombre `Gate`. Asigne el portón como su valor. |

## Cristal

Ponga cada cristal en la carpeta `Glass`. Las balas y los jugadores rompen el cristal.

- Utilice solo un `Part` con la forma `Block`.
- El grosor máximo es de 0.5 studs. Si el cristal tiene el atributo `GlassBrittleness`, el grosor máximo es de 2 studs.
- Utilice un solo cristal para cada abertura. El cristal debe tocar el marco.
- Deje el cristal de una puerta en el modelo de la puerta. Las balas atraviesan este cristal.

| Atributo | Valor |
|---|---|
| `GlassBrittleness` | Un número de 0 a 1. Con 0, las balas dejan agujeros y grietas. Con 1, se rompe el cristal completo. |
| `GlassNoBodyBreak` | `true`: solo las balas rompen el cristal |

## Balas

El material y el grosor de una pieza determinan si una bala la atraviesa.

| Material | Fusil | Pistola |
|---|---|---|
| Madera, hormigón, ladrillo, yeso, plástico | 1 stud | 0.5 studs |
| Metal | 0.5 studs | 0.2 studs |
| Tela, cuero, goma | 0.8 studs | 0.4 studs |

Estos valores son aproximados. Para cambiar el resultado de un objeto, utilice uno de estos ajustes:

| Botón del plugin | Ajuste | Resultado |
|---|---|---|
| **Hollow** | Atributo `PierceDepth` = 0.5 | El juego utiliza este grosor en el cálculo. Utilícelo para cajas y armarios. |
| **Never go through** | Etiqueta `BulletStop` | El objeto detiene todas las balas |
| **Fly through** | Etiqueta `BulletPassthrough` | Todas las balas atraviesan el objeto. Utilícelo para vallas. |
| **By material** | Sin etiqueta ni atributo | El material determina el resultado |

- Puede aplicar el ajuste a una carpeta o a un modelo. En ese caso, se aplica a todas las piezas que contiene.
- El ajuste de una pieza tiene prioridad sobre el ajuste de su carpeta.
- Las piezas que están directamente en `Collision` detienen todas las balas. Para que el material determine el resultado, añada la etiqueta `BulletPierce`.

## Lámparas

Ponga un `SpotLight`, un `SurfaceLight` o un `PointLight` en una pieza. Las luces con sombras reducen el rendimiento del juego.

- Utilice `Shadows` solo en las luces importantes.
- Para una luz con sombras, utilice un `SpotLight` o un `SurfaceLight`. El valor máximo de `Angle` es 120.

Un jugador puede apagar una lámpara con un disparo si la lámpara tiene estos ajustes:

| Etiqueta o atributo | Función |
|---|---|
| `Lamp` | La etiqueta de la pieza que contiene la luz |
| `LampGlass` | La etiqueta de la pieza en la que debe impactar la bala. Puede ser la misma pieza. |
| `LampId` | El mismo número en las dos piezas |
| `LampFlicker` | `faulty`: la lámpara parpadea de vez en cuando. `dying`: la lámpara está casi apagada. |

## Iluminación

El juego no lee el servicio Lighting de su lugar. Lee la carpeta `Lighting` del mapa. Copie los ajustes en esta carpeta.

**Con el plugin**

1. Configure el servicio Lighting en Studio.
2. Haga clic en **Copy from Lighting**.

El plugin sustituye todo el contenido de la carpeta `Lighting`. Si cambia de nuevo el servicio Lighting, repita estos pasos.

**Sin el plugin**

1. Escriba el nombre de la carpeta del mapa en la primera línea del script.
2. Ejecute el script en la **Command Bar**.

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

El plugin y el script copian estos elementos:

- Ajustes: `Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`
- Objetos: `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`
- Nubes: una `Configuration` con el nombre `Clouds` y los atributos `Color`, `Cover`, `Density`, `Enabled`

El juego no utiliza `BlurEffect` ni `DepthOfFieldEffect`.

## Otros objetos

| Objeto | Regla |
|---|---|
| Terreno (Terrain) | El plugin añade al mapa el terreno del lugar. Para no incluir el terreno, asigne a la carpeta del mapa el atributo `LeaveTerrain` = `true`. Las balas no atraviesan el terreno. |
| Malla | La malla debe estar en Roblox y debe ser **Open Use**. Este ajuste está en la página de la malla en Creator Hub. |
| Unión | No cambie el tamaño de una unión terminada. Sepárela, cambie las piezas y cree la unión de nuevo. No se permiten uniones de mallas. |
| Imagen | La imagen debe estar en Roblox. Utilice `Decal`, `Texture` o `SurfaceAppearance`. De un `SurfaceAppearance`, el juego muestra solo el `ColorMap` y el `Color`. El juego no carga un `MaterialVariant` propio. |
| Cartel | Utilice un `SurfaceGui` o un `BillboardGui` con un `TextLabel` o un `ImageLabel`. La longitud máxima de un texto es de 300 caracteres. Roblox filtra cada texto. |
| Sonido | Un sonido dentro de una pieza procede de esa pieza. Un sonido directamente en `Sounds` se oye en todo el mapa. Todos los usuarios deben tener permiso para usar el sonido. |
| Asiento | Utilice un `Seat` anclado con la etiqueta `SitSpot`. Asigne `false` a `CanTouch`. La cara frontal indica la dirección en la que mira el jugador. |

Después de un mapa con carteles, la misma persona debe esperar un minuto antes de cargar otro mapa nuevo.

## Objetos permitidos

El juego ignora todos los objetos que no están en esta lista. Escriba cada nombre exactamente como se muestra.

**Clases:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Etiquetas:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. El juego añade automáticamente las etiquetas `Door`, `BreakableGlass` y `ThinGlass`.

**Atributos:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`.

No se permiten scripts, personajes, herramientas, restricciones (Constraints) ni vehículos.

## Límites

| Elemento | Máximo | Máximo recomendado para teléfonos |
|---|---|---|
| Tamaño del archivo | 10 MB | |
| Piezas | 60 000 | 15 000 |
| Luces | 1500 | 400 |
| Luces con sombras | 200 | 60 |
| Efectos de partículas | 300 | 60 |
| Imágenes y texturas | 15 000 | 3000 |
| Sonidos | 150 | |
| Textos | 400 | |
| Uniones diferentes | 3000 | |

## Comprobación sin el plugin

Este script encuentra los errores que impiden subir el mapa. También encuentra los puntos de aparición que no tienen suelo o que están dentro de una pared.

1. Escriba el nombre de la carpeta del mapa en la primera línea del script.
2. Ejecute el script en la **Command Bar**.
3. Abra la ventana **Output**.
4. Corrija cada `ERROR`.
5. Lea cada `WARNING`. Indica un posible problema.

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

## Solución de problemas

| Problema | Solución |
|---|---|
| El botón **Maps** no aparece | Asegúrese de que el archivo está en la carpeta de plugins. Abra Studio de nuevo. |
| El plugin no encuentra el mapa | Ponga la carpeta del mapa directamente en `Workspace` o `ServerStorage`. Asigne al atributo `Format` el número 1. |
| Aparece el mensaje "helmetcam.dev cannot be reached" | Dé al plugin acceso a helmetcam.dev. Inténtelo de nuevo después de un minuto. |
| Una malla no aparece en el juego | Configure la malla como **Open Use** |
| Una puerta no se abre | Asegúrese de que la puerta está en `Doors`. Asegúrese de que no toca el marco ni el suelo. |
| Una puerta gira por el lado incorrecto | Cambie `HingeSide` |
| El cristal no se rompe | Asegúrese de que el cristal está en `Glass` y de que es un `Part` |
| Las balas atraviesan una pared | Añada la etiqueta `BulletStop` |
| Las balas no atraviesan una valla | Añada la etiqueta `BulletPassthrough` |
| Las piezas caen cuando empieza la ronda | Ancle las piezas |
| La iluminación del juego es diferente de la de Studio | Haga clic en **Copy from Lighting** y suba el mapa de nuevo |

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
