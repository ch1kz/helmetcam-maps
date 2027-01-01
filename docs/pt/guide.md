# Como fazer um mapa

Tudo aqui pode ser feito de dois jeitos: com os botões do plugin ou à mão, com pastas, atributos e tags. O segundo jeito não precisa da janela, então uma IA que trabalha no Studio consegue montar um mapa inteiro.

O plugin está em inglês, por isso os nomes dos botões aparecem aqui como nele.

## Instalar o plugin

1. Baixe [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. No Studio abra a aba **Plugins**, clique em **Plugins Folder** e coloque o arquivo lá. No Windows a pasta é `%localappdata%\Roblox\Plugins`.
3. Reinicie o Studio. Na aba Plugins aparece o botão **Maps**.

O plugin é necessário para enviar o mapa. Construir dá para fazer sem ele.

## Seu primeiro mapa

1. Abra qualquer lugar no Studio, um Baseplate vazio serve. Apague a base.
2. Clique em **Maps** e depois em **New map**. Aparece uma casinha com porta, janela, cerca e spawns.
3. Mude o que quiser, ou apague o que não precisa e construa o seu.
4. Clique em **Check only**. As linhas vermelhas precisam ser corrigidas, as amarelas são conselhos.
5. Clique em **Upload** e copie o código.
6. Entre no seu servidor privado do Helmetcam, aperte **F2**, abra **Match** e digite o código.

## Construir com uma IA

A IA precisa conseguir rodar código no seu Studio: o assistente do próprio Roblox ou qualquer outra conectada pelo [servidor MCP do Studio](https://create.roblox.com/docs/studio/mcp). Se a sua só escreve texto, cole você mesmo o código dela na **Command Bar**.

Primeiro dê este guia a ela. O botão **Copiar para a IA** lá em cima copia tudo, ou mande o link `https://helmetcam.dev/pt/guide.md`. Depois escreva o que você quer, por exemplo:

```text
Leia https://helmetcam.dev/pt/guide.md e construa um mapa do Helmetcam no lugar que está aberto no meu Studio:
um posto de gasolina pequeno à noite, com loja, oficina e uma cerca em volta.
No final rode a verificação do guia e corrija o que ela encontrar.
```

O que a IA deve fazer:

1. Rodar o [script de mapa novo](#new) ou partir de uma pasta de mapa que já existe.
2. Construir nas [pastas](#folders) certas. Ancorar todas as peças (`Anchored`).
3. Usar só as [classes, tags e atributos](#allowed) que o jogo aceita. Não existem scripts em um mapa.
4. Colocar os spawns no chão, com espaço livre em volta.
5. Rodar a [verificação](#check) e corrigir todos os erros.
6. Pedir para você enviar o mapa. Esse botão fica na janela do plugin e só você pode apertar.

## Pastas

Um mapa é uma única pasta (`Folder`) em `Workspace` ou `ServerStorage`. O nome dela é o nome do mapa. Ela tem o atributo `Format` com o número 1, é assim que o plugin a encontra.

```text
MyMap            Folder, atributo Format = 1
  Spawns         obrigatória
    FFA          SpawnLocation para todos
    SideA        SpawnLocation de um time
    SideB        SpawnLocation do outro time
  World          obrigatória, chão e paredes
  Props          móveis, caixas, carros
  Doors          portas e portões
  Glass          janelas que quebram
  Lights         lâmpadas
  Sounds         sons
  Collision
    Clip         paredes só para jogadores
    Barriers     a borda do mapa
  Lighting       hora do dia, céu, efeitos
```

No primeiro nível só podem existir esses nomes, cada um uma vez. Pule os que não precisar. Dentro de uma pasta você pode criar quantas quiser.

Com o plugin: selecione peças ou modelos e clique no que eles são.

| Botão | À mão: mover para |
|---|---|
| A door | `Doors` |
| Breakable glass | `Glass` |
| A wall for players only | `Collision/Clip` |
| The edge of the map | `Collision/Barriers` |
| A prop | `Props` |
| Part of the world | `World` |

`World` e `Props` funcionam igual no jogo, as duas pastas servem só para organizar.

## Mapa novo por script

Faz o mesmo que **New map**: chão, casa, porta, janela, caixa, cerca, bordas, 16 + 8 + 8 spawns e luz. Cole na Command Bar ou deixe a IA rodar.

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

Você também pode baixar o mapa com que o plugin começa: [MapTemplate.rbxm](https://helmetcam.dev/MapTemplate.rbxm). Clique com o botão direito em Workspace, **Insert from File**.

## Medidas

| O quê | Studs |
|---|---|
| Jogador em pé | 5 de altura |
| Jogador agachado | 4 de altura |
| Vão de porta | 4 de largura, 8 de altura |
| Passagem estreita | pelo menos 3 de largura |
| Teto | de 11 a 12 |
| Janela para entrar escalando | parapeito a 3, vão de pelo menos 3 de largura e 4 de altura |
| Borda que se escala do chão | até 6 |
| Borda que se alcança pulando | até 9 |
| Queda que machuca | a partir de 13 |
| Andar e correr | 11 e 17 studs por segundo |

Um stud tem cerca de 33 cm. Construa perto do ponto 0, 0, 0. Tudo abaixo de Y = -500 é destruído.

## Spawns

- 16 `SpawnLocation` em `Spawns/FFA`. Com menos funciona, mas em um servidor cheio as pessoas vão nascer perto umas das outras.
- 8 em `Spawns/SideA` e 8 em `Spawns/SideB`. Preencha as duas ou nenhuma. Sem elas o jogo divide os spawns de FFA ao meio.
- O jogador olha para onde a frente do spawn aponta. Não vire para a parede.
- Deixe os spawns dentro de prédios ou atrás de cobertura, para ninguém morrer logo ao nascer.

Com o plugin: **Spawn**, **Team A spawn** e **Team B spawn** colocam um onde você está olhando. À mão: um `SpawnLocation` de 3 × 1 × 3 deitado no chão. No jogo os spawns são invisíveis e dá para passar por eles.

## Portas e portões

Coloque a porta fechada, no vão, na pasta `Doors`. Pode ser uma peça ou um modelo com maçaneta e vidro. No modelo quem gira é a `PrimaryPart`, ou a maior peça se não houver, e o resto fica preso nela. Deixe uma folga de cerca de 0.1 stud de cada lado. A folha pode ter até 1.2 stud de espessura.

Duas folhas lado a lado no mesmo vão viram sozinhas uma porta dupla.

| Atributo | Valores |
|---|---|
| `HingeSide` | `Left` ou `Right`. Se a porta ficou presa do lado errado, use o outro. |
| `DoorClass` | `Wooden`, `Metal`, `Double` ou `Stall` (porta leve de cabine de banheiro). Muda o peso e o som. |
| `DoorLocked` | `true` para uma porta que nunca abre |
| `DoorEdgeThickness` | Para uma folha grossa que abre pouco: a espessura real da borda, em studs |

```luau
local door = workspace.MyMap.Doors.FrontDoor
door:SetAttribute("DoorClass", "Metal")
door:SetAttribute("HingeSide", "Right")
door:SetAttribute("DoorLocked", false)
```

Para uma dobradiça em lugar incomum, adicione à folha um `Attachment` chamado `Hinge`, com o eixo X para cima.

Um portão de enrolar é uma única peça em `Doors` com a tag `Gate`. `GateTravel` é quantos studs ele abre e `GateSpeed` a velocidade. Abre com F, no próprio portão ou em uma peça com a tag `GateButton`:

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

## Vidro

Coloque os vidros em `Glass`. Eles quebram com balas e com pessoas que correm ou pulam através deles.

- Só um `Part` de bloco comum, sem meshes e sem unions.
- Até 0.5 stud de espessura. Com `GlassBrittleness`, até 2.
- Um vidro para cada vão, encostado na moldura.

| Atributo | Valores |
|---|---|
| `GlassBrittleness` | De 0 a 1. Com 0 as balas deixam furos e rachaduras, como em um para-brisa. Com 1 o vidro estilhaça na hora. |
| `GlassNoBodyBreak` | `true`: balas quebram, pessoas não |

O vidro de uma porta fica no modelo da porta, com o material `Glass`. As balas passam por ele.

## Balas

Normalmente não precisa fazer nada: a bala atravessa ou não a peça dependendo do material e da espessura.

| Material | Um fuzil atravessa | Uma pistola atravessa |
|---|---|---|
| Madeira, concreto, tijolo, gesso, plástico | cerca de 1 stud | cerca de 0.5 |
| Metal | cerca de 0.5 | cerca de 0.2 |
| Tecido, couro, borracha | cerca de 0.8 | cerca de 0.4 |

Mude só onde isso estiver errado:

| Botão | À mão | Para |
|---|---|---|
| Hollow | atributo `PierceDepth` = 0.5 | Caixas, armários, geladeiras. O número é quanto material a bala encontra, qualquer que seja o tamanho. |
| Never go through | tag `BulletStop` | Cobertura segura |
| Fly through | tag `BulletPassthrough` | Cercas, corrimãos, arbustos |
| By material | tirar tudo isso | Voltar ao normal |

Em uma pasta ou modelo vale para tudo que está dentro. Uma peça com ajuste próprio fica com o dela. Peças direto em `Collision` param qualquer bala. Com a tag `BulletPierce` o material decide ali também.

```luau
local map = workspace.MyMap

map.Props.Crate:SetAttribute("PierceDepth", 0.5)
map.World.House:AddTag("BulletStop")
map.Props.Fence:AddTag("BulletPassthrough")
```

## Paredes invisíveis

Tudo em `Collision` é invisível no jogo. Enquanto constrói, pinte e deixe meio transparente.

- `Collision/Clip`: só para os jogadores, as balas passam. Para cercas, pilhas de entulho e escadas ruins de andar.
- `Collision/Barriers`: a borda do mapa. Também só para jogadores. Faça alta, os jogadores escalam.
- Direto em `Collision`: para jogadores e balas. Uma forma simples dentro de um mesh complicado.

Feche todos os lados do mapa. Confira os telhados: se dá para subir, alguém vai subir.

## Lâmpadas

Coloque um `SpotLight`, `SurfaceLight` ou `PointLight` dentro de uma peça. Luz com sombra é o que mais pesa em um mapa:

- Ligue `Shadows` só nas lâmpadas importantes, e só em `SpotLight` e `SurfaceLight` com `Angle` de até 120.
- Deixe `Range` o menor possível.

Para a lâmpada quebrar com um tiro, dê a tag `Lamp` à peça com a luz, a tag `LampGlass` ao tubo que brilha e o mesmo número em `LampId` às duas. Pode ser a mesma peça. `LampFlicker` faz piscar: `faulty` de vez em quando, `dying` quase apagada.

```luau
local lamp = workspace.MyMap.Lights.Lamp
lamp:AddTag("Lamp")
lamp:AddTag("LampGlass")
lamp:SetAttribute("LampId", 1)
lamp:SetAttribute("LampFlicker", "faulty")
```

## Hora do dia e céu

A pasta `Lighting` guarda atributos com os nomes das propriedades do serviço Lighting. O que faltar fica como no jogo. O serviço Lighting do seu lugar não muda nada no jogo.

`Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`

Coloque `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect` e `SunRaysEffect` na mesma pasta. As nuvens são um `Configuration` chamado `Clouds` com os atributos `Color`, `Cover`, `Density`, `Enabled`.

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

Para ver o resultado no Studio, copie os mesmos valores para o serviço Lighting.

## Terreno

O terreno não precisa de pasta. O plugin pega o terreno do lugar onde o mapa está, com água e cores. Se ele for de outra coisa, coloque na pasta do mapa o atributo `LeaveTerrain` = `true`, ou clique nessa linha nos resultados. As balas não atravessam o terreno. Pedaços muito longe do resto podem ficar de fora, a verificação avisa.

## Meshes, unions e texturas

- **Meshes** precisam estar enviados ao Roblox e ser **Open Use**, senão o jogo não consegue carregar. Isso se configura na página do mesh no Creator Hub.
- **Unions** funcionam. O jogo monta de novo a partir das peças, então não estique um union pronto: separe, estique as peças e junte outra vez. Unions feitos de meshes não funcionam.
- **Texturas** funcionam: `Decal`, `Texture` e `SurfaceAppearance`. As imagens precisam estar enviadas ao Roblox.
- O seu próprio `MaterialVariant` fica no seu lugar. Use `Texture` ou `SurfaceAppearance`.
- Em meshes pequenos e simples coloque `CollisionFidelity` em `Box` ou `Hull`.

## Placas

Uma placa é um `SurfaceGui` em uma peça, com um `TextLabel` ou `ImageLabel` dentro. `BillboardGui` também funciona. Até 300 letras por texto. O Roblox filtra todos os textos, e o que não passa fica vazio. Botões e campos de texto não funcionam.

Depois de um mapa com placas, a mesma pessoa só pode carregar o próximo mapa novo um minuto depois. É uma regra do Roblox.

## Sons e efeitos

- Um `Sound` dentro de uma peça é ouvido perto dela, `RollOffMaxDistance` define até onde. Direto na pasta `Sounds` ele é ouvido em todo lugar.
- Para um som contínuo ligue `Looped` e `Playing`. `Volume` vai até 1.
- Use sons da Creator Store que todos podem usar. Os outros ficam mudos.
- `ParticleEmitter`, `Beam`, `Fire` e `Smoke` funcionam.

## Lugares para sentar

Um `Seat` ancorado, com `CanTouch` desligado e a tag `SitSpot`. O jogador olha para onde a frente aponta. O assento pode ser invisível e ficar dentro de uma cadeira.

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

## O que o jogo aceita

O que não está nesta lista não aparece no jogo. A verificação avisa.

**Classes:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Tags:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. O próprio jogo coloca `Door`, `BreakableGlass` e `ThinGlass`.

**Atributos:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`. Escreva os nomes exatamente assim.

Scripts, personagens com `Humanoid`, ferramentas, `ScreenGui`, constraints e veículos não funcionam.

Ancore tudo. Uma peça que não está ancorada nem soldada a outra ancorada cai quando a rodada começa.

## Limites

| O quê | Limite | Celulares sofrem a partir de |
|---|---|---|
| Arquivo | 10 MB | |
| Peças | 60.000 | 15.000 |
| Luzes | 1500 | 400 |
| Luzes com sombra | 200 | 60 |
| Partículas | 300 | 60 |
| Imagens e texturas | 15.000 | 3000 |
| Sons | 150 | |
| Textos | 400 | |
| Unions diferentes | 3000 | |

Muita gente joga no celular. O que mais ajuda é ter menos peças, menos sombras e repetir os mesmos meshes.

## Verificar sem o plugin

Encontra os mesmos erros que o plugin e também spawns que flutuam ou estão dentro de uma parede. Na primeira linha coloque o nome do seu mapa.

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

`ERROR` impede o envio. `WARNING` vale uma olhada.

## Enviar e jogar

1. Abra a janela do plugin e clique em **Upload**. Na primeira vez o Studio pede permissão para se conectar a helmetcam.dev, aceite.
2. Você recebe um código de seis letras e números. Ele também fica guardado no atributo `MapCode` da pasta do mapa.
3. Crie um servidor privado no Helmetcam e entre nele.
4. Aperte **F2**, abra **Match** e digite o código. Ou digite `load CÓDIGO` na aba **Console**. Acrescente `ffa`, `tdm` ou `gungame` para escolher o modo: `load 7KQ2MX tdm`.

O dono do servidor privado e os administradores dele podem carregar mapas. Por enquanto os mapas dos jogadores só funcionam em servidores privados.

Para atualizar um mapa, envie de novo. O código continua o mesmo. **Upload as a new map** dá um código novo. Só dá para atualizar do mesmo computador e da mesma conta do Roblox.

## Se algo der errado

| O que você vê | O que fazer |
|---|---|
| O plugin não vê o mapa | O mapa precisa ser um `Folder` direto em `Workspace` ou `ServerStorage` com o atributo `Format` = 1, um número |
| Não há botão **Maps** | O arquivo não está na pasta de plugins ou o Studio não foi reiniciado |
| "helmetcam.dev cannot be reached" | Aceite a conexão quando o Studio perguntar. Se já aceitou, tente de novo em um minuto. |
| Falta um mesh no jogo | Ele não é Open Use |
| Uma porta não abre | Ela encosta na moldura ou no chão, ou não está em `Doors` |
| A porta ficou presa do lado errado | Troque `HingeSide` |
| A janela não quebra | Ela não está em `Glass` ou é um mesh |
| As balas atravessam a cobertura | Tag `BulletStop` |
| As balas param em uma cerca | Tag `BulletPassthrough` |
| Peças caem no começo | Ancore as peças |
| Está escuro ou claro demais | Mude os atributos da pasta `Lighting`, não o serviço Lighting |
