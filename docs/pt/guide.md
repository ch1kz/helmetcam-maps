# Guia de mapas do Helmetcam

Este guia contém as regras para os mapas do Helmetcam. Ele explica como verificar, enviar e jogar um mapa. Ele não explica como construir no Roblox Studio.

A interface do plugin está em inglês. Os nomes dos botões não estão traduzidos.

## Instalar o plugin

1. Baixe o arquivo [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. Abra o Roblox Studio.
3. Abra a guia **Plugins**.
4. Clique em **Plugins Folder**.
5. Coloque o arquivo nesta pasta.
6. Feche o Studio e abra-o novamente.
7. Certifique-se de que a guia **Plugins** mostra o botão **Maps**.

## Adicionar rapidamente um mapa pronto

Use este procedimento se o mapa já estiver construído.

1. Abra o lugar que contém o mapa. Se o mapa for um modelo, insira o modelo no `Workspace`.
2. Clique em **Maps**. A janela do plugin é aberta.
3. Clique em **Use this place**. O plugin move todas as peças e os modelos do `Workspace` para uma pasta de mapa, ancora as peças e copia a iluminação.
4. Digite o nome do mapa no campo **MAP NAME**.
5. Aponte o centro da visão para o chão e clique em **Spawn**. Adicione no mínimo um ponto de surgimento. A quantidade recomendada é 16.
6. Clique em **Upload**. Se o Studio solicitar acesso a helmetcam.dev, conceda a permissão.
7. Copie o código do mapa.
8. Digite o código no seu [servidor privado](#play): **F2**, guia **Match**.

- Se o mapa já tiver objetos `SpawnLocation`, o plugin os move para `Spawns/FFA`. Se houver 16 ou mais, pule a etapa 5.
- Para adicionar somente uma parte do lugar, selecione os objetos e clique em **Use the selection**.
- Para cancelar a etapa 3, pressione **Ctrl+Z**.
- Os scripts do mapa não funcionam no jogo. Para que uma porta abra, selecione somente essa porta e clique em **A door**.
- As malhas devem ser [Open Use](#objects).

## Criar um mapa novo

1. Abra um lugar no Studio.
2. Clique em **Maps**. A janela do plugin é aberta.
3. Clique em **New map**. O plugin adiciona uma pasta de mapa com exemplos.
4. Construa o mapa nesta pasta. Obedeça às regras deste guia.
5. Remova os exemplos que você não usa.
6. Clique em **Check only**.
7. Corrija a causa de cada linha vermelha. Não é possível enviar um mapa com linhas vermelhas.
8. Leia cada linha amarela. Ela indica um possível problema.

## Enviar um mapa

1. Clique em **Upload**.
2. Se o Studio solicitar acesso a helmetcam.dev, conceda a permissão.
3. Copie o código do mapa. O código tem seis caracteres.

O plugin também grava o código no atributo `MapCode` da pasta do mapa.

Para atualizar o mapa, clique em **Upload the update**. O código não muda. Use o mesmo computador e a mesma conta do Roblox.

Para obter um novo código para o mesmo mapa, clique em **Upload as a new map**.

## Jogar um mapa

Estes mapas funcionam somente em um servidor privado. Somente o proprietário e os administradores do servidor podem carregar um mapa.

1. Inicie o seu servidor privado no Helmetcam.
2. Pressione **F2**.
3. Abra a guia **Match**.
4. Digite o código do mapa.

Você também pode usar um comando. Abra a guia **Console** e digite um destes comandos:

| Comando | Resultado |
|---|---|
| `load 7KQ2MX` | Carrega o mapa |
| `load 7KQ2MX ffa` | Carrega o mapa no modo todos contra todos |
| `load 7KQ2MX tdm` | Carrega o mapa no modo de equipes |
| `load 7KQ2MX gungame` | Carrega o mapa no modo Gun Game |

## Usar uma IA

Uma IA pode criar um mapa sem a janela do plugin. A IA deve poder executar código no Studio. Use o Roblox Assistant ou o [servidor MCP do Studio](https://create.roblox.com/docs/studio/mcp).

1. Clique em **Copiar para a IA** no início desta página. Este texto também contém dados e scripts para a IA.
2. Forneça o texto à IA.
3. Informe à IA qual mapa ela deve criar.
4. Faça uma [verificação](#check) do mapa.
5. Clique em **Upload** na janela do plugin. A IA não pode executar esta etapa.

Você também pode fornecer este link à IA: `https://helmetcam.dev/pt/guide.md`

## Pasta do mapa

Um mapa é uma única `Folder` em `Workspace` ou em `ServerStorage`. O nome da pasta é o nome do mapa. A pasta deve ter o atributo `Format` com o número 1.

Coloque cada objeto na pasta correta:

| Pasta | Conteúdo | Botão do plugin |
|---|---|---|
| `World` | Pisos, paredes e edifícios. Esta pasta é obrigatória se o mapa não tem terreno. | **Part of the world** |
| `Props` | Móveis, veículos e outros objetos | **A prop** |
| `Spawns/FFA` | Pontos de surgimento para todos os jogadores. Esta pasta é obrigatória. | **Spawn** |
| `Spawns/SideA` | Pontos de surgimento da equipe A | **Team A spawn** |
| `Spawns/SideB` | Pontos de surgimento da equipe B | **Team B spawn** |
| `Doors` | Portas e portões | **A door** |
| `Glass` | Vidro que pode quebrar | **Breakable glass** |
| `Lights` | Lâmpadas | |
| `Sounds` | Sons | |
| `Collision` | Paredes invisíveis que param os jogadores e as balas | |
| `Collision/Clip` | Paredes invisíveis que param somente os jogadores | **A wall for players only** |
| `Collision/Barriers` | Os limites do mapa. Eles param somente os jogadores. | **The edge of the map** |
| `Lighting` | Hora do dia, céu e efeitos | **Copy from Lighting** |

Para mover um objeto com o plugin, selecione o objeto e clique no botão. Os botões de surgimento adicionam um novo ponto no centro da visão.

- No nível superior, use somente os nomes de pasta desta tabela.
- Use cada nome somente uma vez.
- Você pode adicionar outras pastas dentro destas pastas.
- `World` e `Props` têm a mesma função no jogo.
- Ancore todas as peças (`Anchored`). Uma peça não ancorada cai quando a rodada começa.

## Dimensões

| Item | Dimensão |
|---|---|
| Jogador em pé | 5 studs de altura |
| Jogador agachado | 4 studs de altura |
| Vão da porta | 4 studs de largura, 8 studs de altura |
| Passagem | 3 studs de largura ou mais |
| Janela pela qual um jogador pode passar | Peitoril a 3 studs. Abertura de 3 × 4 studs ou mais. |
| Altura máxima para escalar a partir do chão | 6 studs |
| Altura máxima para escalar com um salto | 9 studs |
| Queda que causa um ferimento | 13 studs ou mais |
| Velocidade de um jogador | 11 studs por segundo (caminhada), 17 studs por segundo (corrida) |

Um stud equivale a cerca de 33 cm. O jogo remove todas as peças abaixo de Y = -500.

## Pontos de surgimento

| Pasta | Quantidade recomendada |
|---|---|
| `Spawns/FFA` | 16 |
| `Spawns/SideA` | 8 |
| `Spawns/SideB` | 8 |

- Use somente objetos `SpawnLocation`.
- Coloque cada ponto de surgimento sobre um piso.
- A face frontal do ponto define a direção para a qual o jogador olha.
- Preencha `SideA` e `SideB`, ou deixe as duas pastas vazias. Se elas estão vazias, o jogo divide os pontos de FFA entre as equipes.
- Os pontos de surgimento são invisíveis no jogo. Os jogadores podem atravessá-los.

## Portas e portões

Coloque cada porta na pasta `Doors` na posição fechada. Uma porta é uma peça ou um modelo. Em um modelo, a folha é o `PrimaryPart`. Se não há `PrimaryPart`, a folha é a maior peça.

- A espessura máxima da folha é de 1.2 studs.
- Deixe um espaço de 0.1 studs entre a folha e o batente.
- Duas folhas no mesmo vão tornam-se automaticamente uma porta dupla.

| Atributo | Valor |
|---|---|
| `HingeSide` | `Left` ou `Right` |
| `DoorClass` | `Wooden`, `Metal`, `Double` ou `Stall`. Define o peso e o som. |
| `DoorLocked` | `true`: a porta não abre |
| `DoorEdgeThickness` | A espessura da borda da porta em studs. Use-o se uma porta espessa não abre completamente. |

Para definir a posição da dobradiça, adicione à folha um `Attachment` com o nome `Hinge`. O eixo X dele deve apontar para cima.

Um portão é uma peça em `Doors` com a tag `Gate`. Ele se move para cima. Um jogador o abre com a tecla **F**.

| Atributo ou tag | Função |
|---|---|
| `GateTravel` | A distância que o portão percorre, em studs |
| `GateSpeed` | A velocidade do portão, em studs por segundo |
| `GateButton` | A tag de uma peça que aciona o portão. Adicione a esta peça um `ObjectValue` com o nome `Gate`. Defina o portão como o valor dele. |

## Vidro

Coloque cada vidro na pasta `Glass`. As balas e os jogadores quebram o vidro.

- Use somente um `Part` com a forma `Block`.
- A espessura máxima é de 0.5 studs. Se o vidro tem o atributo `GlassBrittleness`, a espessura máxima é de 2 studs.
- Use um único vidro para cada abertura. O vidro deve tocar a moldura.
- Mantenha o vidro de uma porta no modelo da porta. As balas atravessam este vidro.

| Atributo | Valor |
|---|---|
| `GlassBrittleness` | Um número de 0 a 1. Com 0, as balas deixam furos e rachaduras. Com 1, o vidro inteiro quebra. |
| `GlassNoBodyBreak` | `true`: somente as balas quebram o vidro |

## Balas

O material e a espessura de uma peça determinam se uma bala a atravessa.

| Material | Fuzil | Pistola |
|---|---|---|
| Madeira, concreto, tijolo, gesso, plástico | 1 stud | 0.5 studs |
| Metal | 0.5 studs | 0.2 studs |
| Tecido, couro, borracha | 0.8 studs | 0.4 studs |

Estes valores são aproximados. Para alterar o resultado de um objeto, use uma destas configurações:

| Botão do plugin | Configuração | Resultado |
|---|---|---|
| **Hollow** | Atributo `PierceDepth` = 0.5 | O jogo usa esta espessura no cálculo. Use-a para caixas e armários. |
| **Never go through** | Tag `BulletStop` | O objeto para todas as balas |
| **Fly through** | Tag `BulletPassthrough` | Todas as balas atravessam o objeto. Use-a para cercas. |
| **By material** | Sem tag e sem atributo | O material determina o resultado |

- Você pode aplicar a configuração a uma pasta ou a um modelo. Nesse caso, ela se aplica a todas as peças contidas.
- A configuração de uma peça tem prioridade sobre a configuração da pasta.
- As peças diretamente em `Collision` param todas as balas. Para que o material determine o resultado, adicione a tag `BulletPierce`.

## Lâmpadas

Coloque um `SpotLight`, um `SurfaceLight` ou um `PointLight` em uma peça. Luzes com sombras reduzem o desempenho do jogo.

- Use `Shadows` somente em luzes importantes.
- Para uma luz com sombras, use um `SpotLight` ou um `SurfaceLight`. O valor máximo de `Angle` é 120.

Um jogador pode apagar uma lâmpada com um tiro se ela tem estas configurações:

| Tag ou atributo | Função |
|---|---|
| `Lamp` | A tag da peça que contém a luz |
| `LampGlass` | A tag da peça que a bala deve atingir. Pode ser a mesma peça. |
| `LampId` | O mesmo número nas duas peças |
| `LampFlicker` | `faulty`: a lâmpada pisca ocasionalmente. `dying`: a lâmpada está quase apagada. |

## Iluminação

O jogo não lê o serviço Lighting do seu lugar. Ele lê a pasta `Lighting` do mapa. Copie as configurações para esta pasta.

**Com o plugin**

1. Configure o serviço Lighting no Studio.
2. Clique em **Copy from Lighting**.

O plugin substitui todo o conteúdo da pasta `Lighting`. Se você alterar o serviço Lighting novamente, repita estas etapas.

**Sem o plugin**

1. Escreva o nome da pasta do mapa na primeira linha do script.
2. Execute o script na **Command Bar**.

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

O plugin e o script copiam estes itens:

- Configurações: `Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`
- Objetos: `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`
- Nuvens: uma `Configuration` com o nome `Clouds` e os atributos `Color`, `Cover`, `Density`, `Enabled`

O jogo não usa `BlurEffect` nem `DepthOfFieldEffect`.

## Outros objetos

| Objeto | Regra |
|---|---|
| Terreno (Terrain) | O plugin adiciona ao mapa o terreno do lugar. Para não incluir o terreno, defina o atributo `LeaveTerrain` = `true` na pasta do mapa. As balas não atravessam o terreno. |
| Malha | A malha deve estar no Roblox e deve ser **Open Use**. Esta opção está na página da malha no Creator Hub. |
| União | Não altere o tamanho de uma união pronta. Separe-a, altere as peças e crie a união novamente. Uniões de malhas não são permitidas. |
| Imagem | A imagem deve estar no Roblox. Use `Decal`, `Texture` ou `SurfaceAppearance`. De um `SurfaceAppearance`, o jogo mostra somente o `ColorMap` e o `Color`. O jogo não carrega um `MaterialVariant` próprio. |
| Placa | Use um `SurfaceGui` ou um `BillboardGui` com um `TextLabel` ou um `ImageLabel`. O comprimento máximo de um texto é de 300 caracteres. O Roblox filtra cada texto. |
| Som | Um som em uma peça vem dessa peça. Um som diretamente em `Sounds` é ouvido no mapa inteiro. Todos os usuários devem ter permissão para usar o som. |
| Assento | Use um `Seat` ancorado com a tag `SitSpot`. Defina `CanTouch` como `false`. A face frontal define a direção para a qual o jogador olha. |

Depois de um mapa com placas, a mesma pessoa deve aguardar um minuto antes de carregar outro mapa novo.

## Objetos permitidos

O jogo ignora todos os objetos que não estão nesta lista. Escreva cada nome exatamente como mostrado.

**Classes:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Tags:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. O jogo adiciona automaticamente as tags `Door`, `BreakableGlass` e `ThinGlass`.

**Atributos:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`.

Scripts, personagens, ferramentas, restrições (Constraints) e veículos não são permitidos.

## Limites

| Item | Máximo | Máximo recomendado para celulares |
|---|---|---|
| Tamanho do arquivo | 10 MB | |
| Peças | 60.000 | 15.000 |
| Luzes | 1500 | 400 |
| Luzes com sombras | 200 | 60 |
| Efeitos de partículas | 300 | 60 |
| Imagens e texturas | 15.000 | 3000 |
| Sons | 150 | |
| Textos | 400 | |
| Uniões diferentes | 3000 | |

## Verificação sem o plugin

Este script encontra os erros que impedem o envio. Ele também encontra pontos de surgimento sem piso ou dentro de uma parede.

1. Escreva o nome da pasta do mapa na primeira linha do script.
2. Execute o script na **Command Bar**.
3. Abra a janela **Output**.
4. Corrija cada `ERROR`.
5. Leia cada `WARNING`. Ele indica um possível problema.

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

## Solução de problemas

| Problema | Solução |
|---|---|
| O botão **Maps** não aparece | Certifique-se de que o arquivo está na pasta de plugins. Abra o Studio novamente. |
| O plugin não encontra o mapa | Coloque a pasta do mapa diretamente em `Workspace` ou `ServerStorage`. Defina o atributo `Format` com o número 1. |
| A mensagem "helmetcam.dev cannot be reached" aparece | Dê ao plugin acesso a helmetcam.dev. Tente novamente depois de um minuto. |
| Uma malha não aparece no jogo | Defina a malha como **Open Use** |
| Uma porta não abre | Certifique-se de que a porta está em `Doors`. Certifique-se de que ela não toca o batente nem o piso. |
| Uma porta gira pelo lado incorreto | Altere `HingeSide` |
| O vidro não quebra | Certifique-se de que o vidro está em `Glass` e de que é um `Part` |
| As balas atravessam uma parede | Adicione a tag `BulletStop` |
| As balas não atravessam uma cerca | Adicione a tag `BulletPassthrough` |
| As peças caem quando a rodada começa | Ancore as peças |
| A iluminação do jogo é diferente da iluminação do Studio | Clique em **Copy from Lighting** e envie o mapa novamente |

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
