# Как сделать карту

Всё здесь можно сделать двумя способами: кнопками в окне плагина или руками, через папки, атрибуты и теги. Для второго способа окно не нужно, поэтому целую карту может собрать нейросеть, которая работает в Studio.

Плагин на английском, поэтому названия кнопок здесь оставлены как в нём.

## Установка плагина

1. Скачай [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. В Studio открой вкладку **Plugins**, нажми **Plugins Folder** и положи файл туда. В Windows это папка `%localappdata%\Roblox\Plugins`.
3. Перезапусти Studio. На вкладке Plugins появится кнопка **Maps**.

Плагин нужен, чтобы загрузить карту. Построить её можно и без него.

## Первая карта

1. Открой любое место в Studio, подойдёт пустой Baseplate. Саму плиту удали.
2. Нажми **Maps**, потом **New map**. Появится маленький дом с дверью, окном, забором и спавнами.
3. Переделай его или удали лишнее и построй своё.
4. Нажми **Check only**. Красные строки нужно исправить, жёлтые — это советы.
5. Нажми **Upload** и скопируй код.
6. Зайди на свой приватный сервер в Helmetcam, нажми **F2**, открой **Match** и введи код.

## Карта с нейросетью

Нейросеть должна уметь запускать код в твоей Studio. Это встроенный помощник Roblox или любая другая, подключённая через [MCP-сервер Studio](https://create.roblox.com/docs/studio/mcp). Если твоя умеет только писать текст, вставляй её код в **Command Bar** сам.

Сначала дай ей этот гайд. Кнопка **Скопировать для ИИ** вверху копирует его целиком, или отправь ссылку `https://helmetcam.dev/ru/guide.md`. Потом напиши, что хочешь, например:

```text
Прочитай https://helmetcam.dev/ru/guide.md и построй карту для Helmetcam в открытом месте Studio:
маленькая заправка ночью, с магазином, гаражом и забором вокруг.
В конце запусти проверку из гайда и исправь всё, что она найдёт.
```

Что должна делать нейросеть:

1. Запустить [скрипт новой карты](#new) или взять готовую папку карты.
2. Строить в нужных [папках](#folders). Закреплять каждую деталь (`Anchored`).
3. Брать только те [классы, теги и атрибуты](#allowed), которые принимает игра. Скриптов на карте не бывает.
4. Ставить спавны на пол, со свободным местом вокруг.
5. Запустить [проверку](#check) и исправить все ошибки.
6. Попросить тебя загрузить карту. Эта кнопка в окне плагина, нажать её можешь только ты.

## Папки

Карта — это одна папка (`Folder`) в `Workspace` или `ServerStorage`. Имя папки — название карты. На папке стоит атрибут `Format` с числом 1, по нему плагин её находит.

```text
MyMap            Folder, атрибут Format = 1
  Spawns         обязательно
    FFA          SpawnLocation для всех
    SideA        SpawnLocation одной команды
    SideB        SpawnLocation другой команды
  World          обязательно, полы и стены
  Props          мебель, ящики, машины
  Doors          двери и ворота
  Glass          окна, которые бьются
  Lights         лампы
  Sounds         звуки
  Collision
    Clip         стены только для игроков
    Barriers     граница карты
  Lighting       время суток, небо, эффекты
```

На верхнем уровне могут быть только эти имена, каждое один раз. Ненужные пропускай. Внутри папок можно делать сколько угодно своих.

С плагином: выдели детали или модели и нажми, что это такое.

| Кнопка | Руками: перенести в |
|---|---|
| A door | `Doors` |
| Breakable glass | `Glass` |
| A wall for players only | `Collision/Clip` |
| The edge of the map | `Collision/Barriers` |
| A prop | `Props` |
| Part of the world | `World` |

`World` и `Props` в игре работают одинаково, две папки нужны только для порядка.

## Новая карта скриптом

Делает то же, что **New map**: пол, дом, дверь, окно, ящик, забор, границы, спавны 16 + 8 + 8, свет. Вставь в Command Bar или дай запустить нейросети.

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

Ещё можно скачать карту, с которой начинает плагин: [MapTemplate.rbxm](https://helmetcam.dev/MapTemplate.rbxm). Правой кнопкой по Workspace, **Insert from File**.

## Размеры

| Что | Стады |
|---|---|
| Игрок стоя | высота 5 |
| Игрок в приседе | высота 4 |
| Дверной проём | ширина 4, высота 8 |
| Узкий проход | ширина от 3 |
| Потолок | от 11 до 12 |
| Окно, в которое можно залезть | подоконник на 3, проём от 3 в ширину и от 4 в высоту |
| Уступ, на который залезают с земли | до 6 |
| Уступ, до которого достают в прыжке | до 9 |
| Падение, от которого больно | от 13 |
| Шаг и бег | 11 и 17 стадов в секунду |

Один стад — примерно 33 см. Строй возле точки 0, 0, 0. Всё, что ниже Y = -500, удаляется.

## Спавны

- 16 штук `SpawnLocation` в `Spawns/FFA`. Меньше тоже работает, но на полном сервере люди будут появляться рядом друг с другом.
- 8 в `Spawns/SideA` и 8 в `Spawns/SideB`. Заполняй обе папки или ни одной. Без них игра поделит спавны FFA пополам.
- Игрок смотрит туда, куда смотрит передняя сторона спавна. Не ставь её лицом к стене.
- Ставь спавны в зданиях или за укрытиями, чтобы никого не убивали сразу после появления.

С плагином: **Spawn**, **Team A spawn** и **Team B spawn** ставят спавн туда, куда ты смотришь. Руками: `SpawnLocation` размером 3 × 1 × 3, лежит на полу. В игре спавны невидимы, через них можно ходить.

## Двери и ворота

Поставь дверь закрытой, в проём, в папку `Doors`. Это может быть одна деталь или модель с ручкой и стеклом. В модели поворачивается `PrimaryPart`, а если его нет, самая большая деталь. Остальное висит на ней. Оставь зазор около 0.1 стада с каждой стороны. Толщина створки до 1.2 стада.

Две створки рядом в одном проёме сами становятся двойной дверью.

| Атрибут | Значения |
|---|---|
| `HingeSide` | `Left` или `Right`. Если дверь висит не на той стороне, поставь другое. |
| `DoorClass` | `Wooden`, `Metal`, `Double` или `Stall` (лёгкая дверь туалетной кабинки). Меняет вес и звук. |
| `DoorLocked` | `true`, если дверь никогда не открывается |
| `DoorEdgeThickness` | Для толстой створки, которая открывается слишком мало: настоящая толщина её края в стадах |

```luau
local door = workspace.MyMap.Doors.FrontDoor
door:SetAttribute("DoorClass", "Metal")
door:SetAttribute("HingeSide", "Right")
door:SetAttribute("DoorLocked", false)
```

Если петли в необычном месте, добавь в створку `Attachment` с именем `Hinge`, осью X вверх.

Рольставни — это одна деталь в `Doors` с тегом `Gate`. `GateTravel` — на сколько стадов они открываются, `GateSpeed` — скорость. Открываются на F: на самих воротах или на детали с тегом `GateButton`.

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

## Стекло

Складывай стёкла в `Glass`. Они бьются от пуль и от людей, которые пробегают или прыгают сквозь них.

- Только обычный блок `Part`, без мешей и юнионов.
- Толщина до 0.5 стада. С атрибутом `GlassBrittleness` до 2.
- Одно стекло на один проём, вплотную к раме.

| Атрибут | Значения |
|---|---|
| `GlassBrittleness` | От 0 до 1. При 0 пули оставляют дырки и трещины, как на лобовом стекле. При 1 стекло сразу разлетается. |
| `GlassNoBodyBreak` | `true`: пули разбивают, люди нет |

Стекло в двери остаётся в модели двери, с материалом `Glass`. Пули проходят сквозь него.

## Пули

Обычно делать ничего не надо: пробьёт пуля или нет, зависит от материала и толщины детали.

| Материал | Винтовка пробивает | Пистолет пробивает |
|---|---|---|
| Дерево, бетон, кирпич, штукатурка, пластик | около 1 стада | около 0.5 |
| Металл | около 0.5 | около 0.2 |
| Ткань, кожа, резина | около 0.8 | около 0.4 |

Меняй только там, где это неправильно:

| Кнопка | Руками | Для чего |
|---|---|---|
| Hollow | атрибут `PierceDepth` = 0.5 | Ящики, шкафы, холодильники. Число — сколько материала встретит пуля, какого бы размера ни был предмет. |
| Never go through | тег `BulletStop` | Надёжное укрытие |
| Fly through | тег `BulletPassthrough` | Заборы, перила, кусты |
| By material | убрать всё это | Вернуть как было |

На папке или модели это действует на всё внутри. Деталь со своей настройкой остаётся при ней. Детали прямо в `Collision` останавливают любую пулю. С тегом `BulletPierce` и там решает материал.

```luau
local map = workspace.MyMap

map.Props.Crate:SetAttribute("PierceDepth", 0.5)
map.World.House:AddTag("BulletStop")
map.Props.Fence:AddTag("BulletPassthrough")
```

## Невидимые стены

Всё в `Collision` в игре невидимо. Пока строишь, покрась и сделай полупрозрачным.

- `Collision/Clip`: останавливает только игроков, пули пролетают. Для заборов, куч хлама и неудобных лестниц.
- `Collision/Barriers`: граница карты. Тоже только для игроков. Делай высокой, игроки лазают.
- Прямо в `Collision`: останавливает и игроков, и пули. Простая форма внутри сложного меша.

Закрой карту со всех сторон. Проверь крыши: если туда можно залезть, туда залезут.

## Лампы

Положи `SpotLight`, `SurfaceLight` или `PointLight` в деталь. Свет с тенями — самое тяжёлое, что есть на карте:

- Включай `Shadows` только у важных ламп и только у `SpotLight` и `SurfaceLight` с углом `Angle` до 120.
- Ставь `Range` как можно меньше.

Чтобы лампу можно было разбить выстрелом, поставь детали со светом тег `Lamp`, светящейся трубке тег `LampGlass`, и обеим одинаковое число в `LampId`. Это может быть одна и та же деталь. `LampFlicker` заставляет мигать: `faulty` иногда, `dying` почти погасла.

```luau
local lamp = workspace.MyMap.Lights.Lamp
lamp:AddTag("Lamp")
lamp:AddTag("LampGlass")
lamp:SetAttribute("LampId", 1)
lamp:SetAttribute("LampFlicker", "faulty")
```

## Время суток и небо

На папке `Lighting` стоят атрибуты с именами свойств сервиса Lighting. Чего нет, остаётся как в игре. Настройки сервиса Lighting в твоём месте на игру не влияют.

`Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`

`Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect` и `SunRaysEffect` клади в ту же папку. Облака — это `Configuration` с именем `Clouds` и атрибутами `Color`, `Cover`, `Density`, `Enabled`.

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

Чтобы увидеть результат в Studio, поставь те же значения в сервисе Lighting.

## Террейн

Для террейна папка не нужна. Плагин берёт террейн места, в котором стоит карта, вместе с водой и цветами. Если он чужой, поставь на папку карты атрибут `LeaveTerrain` = `true` или нажми на эту строку в результатах проверки. Пули сквозь террейн не проходят. Куски далеко от всего остального могут не попасть в карту, проверка об этом скажет.

## Меши, юнионы и текстуры

- **Меши** должны быть загружены в Roblox и открыты для всех (**Open Use**), иначе игра их не загрузит. Это настраивается на странице меша в Creator Hub.
- **Юнионы** работают. Игра собирает их заново из деталей, поэтому не растягивай готовый юнион: разъедини, растяни детали и соедини снова. Юнионы из мешей не работают.
- **Текстуры** работают: `Decal`, `Texture` и `SurfaceAppearance`. Картинки должны быть загружены в Roblox.
- Свой `MaterialVariant` остаётся в твоём месте. Вместо него бери `Texture` или `SurfaceAppearance`.
- Маленьким и простым мешам ставь `CollisionFidelity` `Box` или `Hull`.

## Таблички

Табличка — это `SurfaceGui` в детали, а в нём `TextLabel` или `ImageLabel`. `BillboardGui` тоже работает. До 300 букв на одну надпись. Каждый текст проходит фильтр Roblox, и что не прошло, остаётся пустым. Кнопки и поля ввода не работают.

После карты с надписями тот же человек сможет загрузить следующую новую карту только через минуту. Это правило Roblox.

## Звуки и эффекты

- `Sound` внутри детали слышно рядом с ней, дальность задаёт `RollOffMaxDistance`. Прямо в папке `Sounds` его слышно везде.
- Чтобы звук играл всё время, включи `Looped` и `Playing`. `Volume` до 1.
- Бери из Creator Store звуки, которыми можно пользоваться всем. Остальные будут молчать.
- `ParticleEmitter`, `Beam`, `Fire` и `Smoke` работают.

## Места, где можно сесть

Закреплённый `Seat` с выключенным `CanTouch` и тегом `SitSpot`. Игрок смотрит туда, куда смотрит передняя сторона. Сиденье может быть невидимым и стоять внутри стула.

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

## Что принимает игра

Чего нет в этом списке, того не будет в игре. Проверка об этом предупредит.

**Классы:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Теги:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. Теги `Door`, `BreakableGlass` и `ThinGlass` игра ставит сама.

**Атрибуты:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`. Пиши имена точно так же.

Скрипты, персонажи с `Humanoid`, инструменты, `ScreenGui`, констрейнты и транспорт не работают.

Закрепляй всё. Деталь, которая не закреплена и не приварена к закреплённой, упадёт в начале раунда.

## Пределы

| Что | Предел | Телефонам тяжело от |
|---|---|---|
| Файл | 10 МБ | |
| Детали | 60 000 | 15 000 |
| Источники света | 1500 | 400 |
| Свет с тенями | 200 | 60 |
| Частицы | 300 | 60 |
| Картинки и текстуры | 15 000 | 3000 |
| Звуки | 150 | |
| Надписи | 400 | |
| Разные юнионы | 3000 | |

Многие играют с телефона. Сильнее всего помогает, когда меньше деталей, меньше теней и повторяются одни и те же меши.

## Проверка без плагина

Находит те же ошибки, что и плагин, а ещё спавны, которые висят в воздухе или стоят в стене. В первой строке поставь имя своей карты.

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

`ERROR` не даст загрузить карту. На `WARNING` стоит взглянуть.

## Загрузить и играть

1. Открой окно плагина и нажми **Upload**. В первый раз Studio спросит разрешение подключиться к helmetcam.dev, разреши.
2. Появится код из шести букв и цифр. Он сохраняется и в атрибуте `MapCode` на папке карты.
3. В Helmetcam создай приватный сервер и зайди на него.
4. Нажми **F2**, открой **Match** и введи код. Или напиши `load КОД` во вкладке **Console**. Режим выбирают словами `ffa`, `tdm` или `gungame`: `load 7KQ2MX tdm`.

Загружать карты могут владелец приватного сервера и его админы. Пока карты игроков работают только на приватных серверах.

Чтобы обновить карту, загрузи её ещё раз. Код останется тем же. **Upload as a new map** даёт новый код. Обновить карту можно только с того же компьютера и того же аккаунта Roblox.

## Если что-то не так

| Что видишь | Что делать |
|---|---|
| Плагин не видит карту | Карта должна быть папкой `Folder` прямо в `Workspace` или `ServerStorage` с атрибутом `Format` = 1, именно числом |
| Нет кнопки **Maps** | Файл лежит не в папке плагинов или Studio не перезапущена |
| «helmetcam.dev cannot be reached» | Разреши подключение, когда Studio спросит. Если уже разрешил, попробуй через минуту. |
| В игре нет меша | Он не открыт для всех (Open Use) |
| Дверь не открывается | Она задевает раму или пол, или лежит не в `Doors` |
| Дверь висит не на той стороне | Поменяй `HingeSide` |
| Окно не бьётся | Оно не в `Glass`, или это меш |
| Пули проходят сквозь укрытие | Тег `BulletStop` |
| Пули застревают в заборе | Тег `BulletPassthrough` |
| Детали падают в начале | Закрепи их |
| Слишком темно или светло | Меняй атрибуты на папке `Lighting`, а не сервис Lighting |
