# Руководство по картам Helmetcam

В этом руководстве приведены правила для карт Helmetcam. Оно описывает проверку, загрузку и запуск карты. Оно не описывает строительство в Roblox Studio.

Интерфейс плагина на английском языке. Названия кнопок приведены без перевода.

## Установка плагина

1. Скачайте файл [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. Откройте Roblox Studio.
3. Откройте вкладку **Plugins**.
4. Нажмите **Plugins Folder**.
5. Поместите файл в эту папку.
6. Закройте Studio и откройте её снова.
7. Убедитесь, что на вкладке **Plugins** есть кнопка **Maps**.

## Быстрое добавление готовой карты

Используйте этот способ, если карта уже построена.

1. Откройте плейс с картой. Если карта сохранена как модель, вставьте модель в `Workspace`.
2. Нажмите **Maps**. Откроется окно плагина.
3. Нажмите **Use this place**. Плагин переместит все детали и модели из `Workspace` в папку карты, закрепит детали и скопирует освещение.
4. Введите название карты в поле **MAP NAME**.
5. Наведите центр обзора на пол и нажмите **Spawn**. Добавьте минимум одну точку появления. Рекомендуемое количество — 16.
6. Нажмите **Upload**. Если Studio запросит доступ к helmetcam.dev, дайте разрешение.
7. Скопируйте код карты.
8. Введите код на своём [приватном сервере](#play): **F2**, вкладка **Match**.

- Если на карте уже есть объекты `SpawnLocation`, плагин переместит их в `Spawns/FFA`. Если их 16 или более, пропустите шаг 5.
- Чтобы добавить только часть плейса, выделите нужные объекты и нажмите **Use the selection**.
- Чтобы отменить шаг 3, нажмите **Ctrl+Z**.
- Скрипты карты не работают в игре. Чтобы дверь открывалась, выделите только эту дверь и нажмите **A door**.
- Меши должны иметь доступ [Open Use](#objects).

## Создание новой карты

1. Откройте плейс в Studio.
2. Нажмите **Maps**. Откроется окно плагина.
3. Нажмите **New map**. Плагин добавит папку карты с примерами.
4. Постройте карту в этой папке. Соблюдайте правила этого руководства.
5. Удалите примеры, которые вы не используете.
6. Нажмите **Check only**.
7. Устраните причину каждой красной строки. Карту с красными строками загрузить нельзя.
8. Прочитайте каждую жёлтую строку. Она сообщает о возможной проблеме.

## Загрузка карты

1. Нажмите **Upload**.
2. Если Studio запросит доступ к helmetcam.dev, дайте разрешение.
3. Скопируйте код карты. Код состоит из шести символов.

Плагин также записывает код в атрибут `MapCode` папки карты.

Чтобы обновить карту, нажмите **Upload the update**. Код не изменится. Используйте тот же компьютер и тот же аккаунт Roblox.

Чтобы получить новый код для той же карты, нажмите **Upload as a new map**.

## Запуск карты

Эти карты работают только на приватном сервере. Загрузить карту могут только владелец и администраторы сервера.

1. Запустите свой приватный сервер в Helmetcam.
2. Нажмите **F2**.
3. Откройте вкладку **Match**.
4. Введите код карты.

Также можно использовать команду. Откройте вкладку **Console** и введите одну из команд:

| Команда | Результат |
|---|---|
| `load 7KQ2MX` | Загружает карту |
| `load 7KQ2MX ffa` | Загружает карту в режиме «каждый за себя» |
| `load 7KQ2MX tdm` | Загружает карту в командном режиме |
| `load 7KQ2MX gungame` | Загружает карту в режиме Gun Game |

## Использование ИИ

ИИ может создать карту без окна плагина. ИИ должен иметь возможность запускать код в Studio. Используйте Roblox Assistant или [MCP-сервер Studio](https://create.roblox.com/docs/studio/mcp).

1. Нажмите **Скопировать для ИИ** в начале страницы. Этот текст также содержит данные и скрипты для ИИ.
2. Передайте текст ИИ.
3. Укажите, какую карту нужно создать.
4. Выполните [проверку](#check) карты.
5. Нажмите **Upload** в окне плагина. ИИ не может выполнить этот шаг.

Также можно передать ИИ ссылку: `https://helmetcam.dev/ru/guide.md`

## Папка карты

Карта — это одна папка `Folder` в `Workspace` или в `ServerStorage`. Имя папки — это название карты. Папка должна иметь атрибут `Format` с числом 1.

Поместите каждый объект в нужную папку:

| Папка | Содержимое | Кнопка плагина |
|---|---|---|
| `World` | Полы, стены и здания. Эта папка обязательна, если на карте нет ландшафта. | **Part of the world** |
| `Props` | Мебель, транспорт и другие предметы | **A prop** |
| `Spawns/FFA` | Точки появления для всех игроков. Эта папка обязательна. | **Spawn** |
| `Spawns/SideA` | Точки появления команды A | **Team A spawn** |
| `Spawns/SideB` | Точки появления команды B | **Team B spawn** |
| `Doors` | Двери и ворота | **A door** |
| `Glass` | Стекло, которое может разбиться | **Breakable glass** |
| `Lights` | Лампы | |
| `Sounds` | Звуки | |
| `Collision` | Невидимые стены, которые останавливают игроков и пули | |
| `Collision/Clip` | Невидимые стены, которые останавливают только игроков | **A wall for players only** |
| `Collision/Barriers` | Границы карты. Они останавливают только игроков. | **The edge of the map** |
| `Lighting` | Время суток, небо и эффекты | **Copy from Lighting** |

Чтобы переместить объект с помощью плагина, выделите объект и нажмите кнопку. Кнопки точек появления добавляют новую точку в центре обзора.

- На верхнем уровне используйте только имена папок из этой таблицы.
- Используйте каждое имя только один раз.
- Внутри этих папок можно создавать другие папки.
- `World` и `Props` выполняют в игре одну и ту же функцию.
- Закрепите все детали (`Anchored`). Незакреплённая деталь упадёт в начале раунда.

## Размеры

| Элемент | Размер |
|---|---|
| Игрок стоит | Высота 5 стадов |
| Игрок сидит на корточках | Высота 4 стада |
| Дверной проём | Ширина 4 стада, высота 8 стадов |
| Проход | Ширина 3 стада или более |
| Окно, через которое может пролезть игрок | Подоконник на высоте 3 стадов. Проём 3 × 4 стада или более. |
| Максимальная высота подъёма с пола | 6 стадов |
| Максимальная высота подъёма в прыжке | 9 стадов |
| Падение, которое вызывает травму | 13 стадов или более |
| Скорость игрока | 11 стадов в секунду (шаг), 17 стадов в секунду (бег) |

Один стад равен приблизительно 33 см. Игра удаляет все детали ниже Y = -500.

## Точки появления

| Папка | Рекомендуемое количество |
|---|---|
| `Spawns/FFA` | 16 |
| `Spawns/SideA` | 8 |
| `Spawns/SideB` | 8 |

- Используйте только объекты `SpawnLocation`.
- Поместите каждую точку появления на пол.
- Передняя сторона точки задаёт направление взгляда игрока.
- Заполните `SideA` и `SideB` или оставьте обе папки пустыми. Если они пусты, игра разделит точки FFA между командами.
- В игре точки появления невидимы. Игроки проходят сквозь них.

## Двери и ворота

Поместите каждую дверь в папку `Doors` в закрытом положении. Дверь — это одна деталь или одна модель. В модели створкой является `PrimaryPart`. Если `PrimaryPart` не задан, створкой является самая большая деталь.

- Максимальная толщина створки — 1.2 стада.
- Оставьте зазор 0.1 стада между створкой и рамой.
- Две створки в одном проёме автоматически становятся двойной дверью.

| Атрибут | Значение |
|---|---|
| `HingeSide` | `Left` или `Right` |
| `DoorClass` | `Wooden`, `Metal`, `Double` или `Stall`. Задаёт вес и звук. |
| `DoorLocked` | `true`: дверь не открывается |
| `DoorEdgeThickness` | Толщина края двери в стадах. Используйте этот атрибут, если толстая дверь открывается не полностью. |

Чтобы задать положение петли, добавьте в створку `Attachment` с именем `Hinge`. Его ось X должна быть направлена вверх.

Ворота — это одна деталь в `Doors` с тегом `Gate`. Ворота движутся вверх. Игрок открывает их клавишей **F**.

| Атрибут или тег | Функция |
|---|---|
| `GateTravel` | Расстояние, на которое движутся ворота, в стадах |
| `GateSpeed` | Скорость ворот в стадах в секунду |
| `GateButton` | Тег детали, которая управляет воротами. Добавьте в эту деталь `ObjectValue` с именем `Gate`. Укажите в нём ворота. |

## Стекло

Поместите каждое стекло в папку `Glass`. Стекло разбивают пули и игроки.

- Используйте только `Part` с формой `Block`.
- Максимальная толщина — 0.5 стада. Если у стекла есть атрибут `GlassBrittleness`, максимальная толщина — 2 стада.
- Используйте одно стекло для каждого проёма. Стекло должно касаться рамы.
- Стекло двери оставьте в модели двери. Пули проходят сквозь это стекло.

| Атрибут | Значение |
|---|---|
| `GlassBrittleness` | Число от 0 до 1. При значении 0 пули оставляют отверстия и трещины. При значении 1 разбивается всё стекло. |
| `GlassNoBodyBreak` | `true`: стекло разбивают только пули |

## Пули

Материал и толщина детали определяют, пройдёт ли пуля сквозь неё.

| Материал | Винтовка | Пистолет |
|---|---|---|
| Дерево, бетон, кирпич, штукатурка, пластик | 1 стад | 0.5 стада |
| Металл | 0.5 стада | 0.2 стада |
| Ткань, кожа, резина | 0.8 стада | 0.4 стада |

Эти значения приблизительны. Чтобы изменить результат для объекта, используйте одну из настроек:

| Кнопка плагина | Настройка | Результат |
|---|---|---|
| **Hollow** | Атрибут `PierceDepth` = 0.5 | Игра использует эту толщину в расчёте. Используйте для ящиков и шкафов. |
| **Never go through** | Тег `BulletStop` | Объект останавливает все пули |
| **Fly through** | Тег `BulletPassthrough` | Все пули проходят сквозь объект. Используйте для заборов. |
| **By material** | Без тега и атрибута | Результат определяет материал |

- Настройку можно задать папке или модели. Тогда она действует на все детали внутри.
- Настройка детали имеет приоритет над настройкой папки.
- Детали непосредственно в `Collision` останавливают все пули. Чтобы результат определял материал, добавьте тег `BulletPierce`.

## Лампы

Поместите `SpotLight`, `SurfaceLight` или `PointLight` в деталь. Источники света с тенями снижают производительность игры.

- Включайте `Shadows` только для важных источников света.
- Для света с тенями используйте `SpotLight` или `SurfaceLight`. Максимальный угол `Angle` — 120.

Игрок может погасить лампу выстрелом, если заданы эти настройки:

| Тег или атрибут | Функция |
|---|---|
| `Lamp` | Тег детали, которая содержит источник света |
| `LampGlass` | Тег детали, в которую должна попасть пуля. Это может быть та же деталь. |
| `LampId` | Одинаковое число на обеих деталях |
| `LampFlicker` | `faulty`: лампа иногда мигает. `dying`: лампа почти погасла. |

## Освещение

Игра не читает сервис Lighting вашего плейса. Она читает папку `Lighting` карты. Скопируйте настройки в эту папку.

**С плагином**

1. Настройте сервис Lighting в Studio.
2. Нажмите **Copy from Lighting**.

Плагин заменяет всё содержимое папки `Lighting`. Если вы снова изменили сервис Lighting, повторите эти шаги.

**Без плагина**

1. Укажите имя папки карты в первой строке скрипта.
2. Запустите скрипт в **Command Bar**.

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

Плагин и скрипт копируют следующее:

- Настройки: `Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`
- Объекты: `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`
- Облака: `Configuration` с именем `Clouds` и атрибутами `Color`, `Cover`, `Density`, `Enabled`

Игра не использует `BlurEffect` и `DepthOfFieldEffect`.

## Другие объекты

| Объект | Правило |
|---|---|
| Ландшафт (Terrain) | Плагин добавляет в карту ландшафт плейса. Чтобы не добавлять ландшафт, задайте папке карты атрибут `LeaveTerrain` = `true`. Пули не проходят сквозь ландшафт. |
| Меш | Меш должен быть загружен в Roblox и иметь доступ **Open Use**. Доступ задаётся на странице меша в Creator Hub. |
| Юнион | Не изменяйте размер готового юниона. Разъедините его, измените детали и создайте юнион снова. Юнионы из мешей не допускаются. |
| Изображение | Изображение должно быть загружено в Roblox. Используйте `Decal`, `Texture` или `SurfaceAppearance`. У `SurfaceAppearance` игра показывает только `ColorMap` и `Color`. Игра не загружает собственный `MaterialVariant`. |
| Табличка | Используйте `SurfaceGui` или `BillboardGui` с `TextLabel` или `ImageLabel`. Максимальная длина текста — 300 символов. Roblox фильтрует каждый текст. |
| Звук | Звук в детали исходит от этой детали. Звук непосредственно в `Sounds` слышен на всей карте. Звук должен быть доступен всем пользователям. |
| Сиденье | Используйте закреплённый `Seat` с тегом `SitSpot`. Установите `CanTouch` = `false`. Передняя сторона задаёт направление взгляда игрока. |

После карты с табличками тот же пользователь может загрузить другую новую карту только через одну минуту.

## Допустимые объекты

Игра игнорирует все объекты, которых нет в этом списке. Пишите каждое имя точно так, как показано.

**Классы:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Теги:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. Теги `Door`, `BreakableGlass` и `ThinGlass` игра добавляет автоматически.

**Атрибуты:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`.

Скрипты, персонажи, инструменты, ограничения (Constraints) и транспортные средства не допускаются.

## Ограничения

| Элемент | Максимум | Рекомендуемый максимум для телефонов |
|---|---|---|
| Размер файла | 10 МБ | |
| Детали | 60 000 | 15 000 |
| Источники света | 1500 | 400 |
| Источники света с тенями | 200 | 60 |
| Эффекты частиц | 300 | 60 |
| Изображения и текстуры | 15 000 | 3000 |
| Звуки | 150 | |
| Тексты | 400 | |
| Разные юнионы | 3000 | |

## Проверка без плагина

Скрипт находит ошибки, которые не позволяют загрузить карту. Он также находит точки появления без пола и точки появления внутри стен.

1. Укажите имя папки карты в первой строке скрипта.
2. Запустите скрипт в **Command Bar**.
3. Откройте окно **Output**.
4. Исправьте каждую строку `ERROR`.
5. Прочитайте каждую строку `WARNING`. Она сообщает о возможной проблеме.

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

## Устранение неполадок

| Проблема | Решение |
|---|---|
| Кнопка **Maps** не отображается | Убедитесь, что файл находится в папке плагинов. Откройте Studio снова. |
| Плагин не находит карту | Поместите папку карты непосредственно в `Workspace` или `ServerStorage`. Задайте атрибут `Format` с числом 1. |
| Появляется сообщение «helmetcam.dev cannot be reached» | Разрешите плагину доступ к helmetcam.dev. Повторите попытку через одну минуту. |
| Меш не отображается в игре | Задайте мешу доступ **Open Use** |
| Дверь не открывается | Убедитесь, что дверь находится в `Doors`. Убедитесь, что она не касается рамы или пола. |
| Дверь поворачивается не с той стороны | Измените `HingeSide` |
| Стекло не разбивается | Убедитесь, что стекло находится в `Glass` и является `Part` |
| Пули проходят сквозь стену | Добавьте тег `BulletStop` |
| Пули не проходят сквозь забор | Добавьте тег `BulletPassthrough` |
| Детали падают в начале раунда | Закрепите детали |
| Освещение в игре отличается от освещения в Studio | Нажмите **Copy from Lighting** и загрузите карту снова |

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
