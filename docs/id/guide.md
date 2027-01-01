# Cara membuat map

Semua di sini bisa dikerjakan dengan dua cara: lewat tombol di jendela plugin, atau manual dengan folder, atribut, dan tag. Cara kedua tidak butuh jendela plugin, jadi AI yang bekerja di Studio bisa membangun satu map penuh.

Plugin ini berbahasa Inggris, jadi nama tombol di sini ditulis sama seperti di plugin.

## Memasang plugin

1. Unduh [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. Di Studio buka tab **Plugins**, klik **Plugins Folder**, lalu taruh file itu di sana. Di Windows foldernya `%localappdata%\Roblox\Plugins`.
3. Mulai ulang Studio. Di tab Plugins muncul tombol **Maps**.

Plugin dibutuhkan untuk mengunggah map. Membangunnya bisa tanpa plugin.

## Map pertamamu

1. Buka place apa saja di Studio, Baseplate kosong juga bisa. Hapus lantainya.
2. Klik **Maps**, lalu **New map**. Muncul rumah kecil dengan pintu, jendela, pagar, dan titik spawn.
3. Ubah sesukamu, atau hapus yang tidak perlu dan bangun punyamu sendiri.
4. Klik **Check only**. Baris merah harus diperbaiki, baris kuning hanya saran.
5. Klik **Upload** dan salin kodenya.
6. Masuk ke server privatmu di Helmetcam, tekan **F2**, buka **Match**, dan masukkan kodenya.

## Membangun dengan AI

AI itu harus bisa menjalankan kode di Studio milikmu: asisten bawaan Roblox, atau AI lain yang tersambung lewat [server MCP Studio](https://create.roblox.com/docs/studio/mcp). Kalau AI-mu hanya bisa menulis teks, tempel sendiri kodenya ke **Command Bar**.

Berikan dulu panduan ini. Tombol **Salin untuk AI** di atas menyalin semuanya, atau kirim tautan `https://helmetcam.dev/id/guide.md`. Lalu tulis apa yang kamu mau, misalnya:

```text
Baca https://helmetcam.dev/id/guide.md dan buat map Helmetcam di place yang terbuka di Studio:
pom bensin kecil di malam hari, dengan toko, garasi, dan pagar di sekelilingnya.
Setelah selesai jalankan pemeriksaan dari panduan dan perbaiki semua yang ditemukan.
```

Yang harus dilakukan AI:

1. Menjalankan [skrip map baru](#new), atau mulai dari folder map yang sudah ada.
2. Membangun di [folder](#folders) yang benar. Semua part di-anchor (`Anchored`).
3. Hanya memakai [class, tag, dan atribut](#allowed) yang diterima game. Tidak ada skrip di dalam map.
4. Menaruh titik spawn di lantai, dengan ruang kosong di sekitarnya.
5. Menjalankan [pemeriksaan](#check) dan memperbaiki semua error.
6. Memintamu mengunggah map. Tombol itu ada di jendela plugin dan hanya kamu yang bisa menekannya.

## Folder

Satu map adalah satu `Folder` di `Workspace` atau `ServerStorage`. Nama folder adalah nama map. Folder itu punya atribut `Format` dengan angka 1, begitulah plugin menemukannya.

```text
MyMap            Folder, atribut Format = 1
  Spawns         wajib
    FFA          SpawnLocation untuk semua
    SideA        SpawnLocation satu tim
    SideB        SpawnLocation tim lawan
  World          wajib, lantai dan dinding
  Props          perabot, peti, mobil
  Doors          pintu dan rolling door
  Glass          jendela yang bisa pecah
  Lights         lampu
  Sounds         suara
  Collision
    Clip         dinding khusus pemain
    Barriers     batas map
  Lighting       waktu, langit, efek
```

Di tingkat teratas hanya boleh ada nama-nama ini, masing-masing satu. Lewati yang tidak kamu perlukan. Di dalam folder kamu boleh membuat folder sendiri sebanyak apa pun.

Dengan plugin: pilih part atau model, lalu klik jenisnya.

| Tombol | Manual: pindahkan ke |
|---|---|
| A door | `Doors` |
| Breakable glass | `Glass` |
| A wall for players only | `Collision/Clip` |
| The edge of the map | `Collision/Barriers` |
| A prop | `Props` |
| Part of the world | `World` |

`World` dan `Props` bekerja sama saja di game, dua folder itu hanya supaya rapi.

## Map baru lewat skrip

Hasilnya sama seperti **New map**: lantai, rumah, pintu, jendela, peti, pagar, batas map, spawn 16 + 8 + 8, dan cahaya. Tempel ke Command Bar atau biarkan AI menjalankannya.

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

Kamu juga bisa mengunduh map awal dari plugin: [MapTemplate.rbxm](https://helmetcam.dev/MapTemplate.rbxm). Klik kanan Workspace, **Insert from File**.

## Ukuran

| Apa | Stud |
|---|---|
| Pemain berdiri | tinggi 5 |
| Pemain jongkok | tinggi 4 |
| Lubang pintu | lebar 4, tinggi 8 |
| Lorong sempit | lebar minimal 3 |
| Langit-langit | 11 sampai 12 |
| Jendela yang bisa dipanjat | ambang di 3, lubang minimal lebar 3 dan tinggi 4 |
| Tepi yang bisa dipanjat dari tanah | sampai 6 |
| Tepi yang bisa diraih dengan lompat | sampai 9 |
| Jatuh yang melukai | mulai 13 |
| Jalan dan lari | 11 dan 17 stud per detik |

Satu stud kira-kira 33 cm. Bangun di sekitar titik 0, 0, 0. Semua yang ada di bawah Y = -500 akan dihapus.

## Titik spawn

- 16 `SpawnLocation` di `Spawns/FFA`. Lebih sedikit tetap jalan, tetapi di server penuh orang akan muncul berdekatan.
- 8 di `Spawns/SideA` dan 8 di `Spawns/SideB`. Isi keduanya atau kosongkan keduanya. Tanpa itu game membagi spawn FFA menjadi dua.
- Pemain menghadap ke arah sisi depan spawn. Jangan hadapkan ke dinding.
- Taruh di dalam bangunan atau di balik perlindungan, supaya tidak ada yang mati begitu muncul.

Dengan plugin: **Spawn**, **Team A spawn**, dan **Team B spawn** menaruh spawn di tempat yang kamu lihat. Manual: `SpawnLocation` berukuran 3 × 1 × 3 yang menempel di lantai. Di game spawn tidak terlihat dan bisa dilewati.

## Pintu dan rolling door

Taruh pintu dalam keadaan tertutup, di lubangnya, di folder `Doors`. Bisa satu part atau model dengan gagang dan kaca. Di dalam model yang berayun adalah `PrimaryPart`, atau part terbesar kalau tidak ada, dan sisanya menempel padanya. Sisakan celah sekitar 0.1 stud di tiap sisi. Tebal daun pintu maksimal 1.2 stud.

Dua daun berdampingan di satu lubang otomatis menjadi pintu ganda.

| Atribut | Nilai |
|---|---|
| `HingeSide` | `Left` atau `Right`. Kalau engselnya di sisi yang salah, pakai yang lain. |
| `DoorClass` | `Wooden`, `Metal`, `Double`, atau `Stall` (pintu ringan bilik toilet). Mengubah berat dan suaranya. |
| `DoorLocked` | `true` untuk pintu yang tidak pernah terbuka |
| `DoorEdgeThickness` | Untuk daun tebal yang terbuka terlalu sedikit: tebal tepinya yang sebenarnya, dalam stud |

```luau
local door = workspace.MyMap.Doors.FrontDoor
door:SetAttribute("DoorClass", "Metal")
door:SetAttribute("HingeSide", "Right")
door:SetAttribute("DoorLocked", false)
```

Untuk engsel di tempat yang tidak biasa, tambahkan `Attachment` bernama `Hinge` ke daun pintu, dengan sumbu X mengarah ke atas.

Rolling door adalah satu part di `Doors` dengan tag `Gate`. `GateTravel` adalah seberapa jauh terbuka dalam stud, `GateSpeed` kecepatannya. Dibuka dengan F, di rolling door itu sendiri atau di part dengan tag `GateButton`:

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

## Kaca

Taruh kaca di `Glass`. Kaca pecah karena peluru dan karena orang yang berlari atau melompat menembusnya.

- Hanya `Part` balok biasa, bukan mesh dan bukan union.
- Tebal maksimal 0.5 stud. Dengan `GlassBrittleness` maksimal 2.
- Satu kaca untuk satu lubang, menempel ke bingkai.

| Atribut | Nilai |
|---|---|
| `GlassBrittleness` | Dari 0 sampai 1. Pada 0 peluru meninggalkan lubang dan retakan seperti di kaca depan mobil. Pada 1 kaca langsung hancur. |
| `GlassNoBodyBreak` | `true`: peluru memecahkannya, orang tidak |

Kaca di pintu tetap berada di model pintu, dengan material `Glass`. Peluru menembusnya.

## Peluru

Biasanya kamu tidak perlu melakukan apa-apa: peluru menembus part atau tidak tergantung material dan tebalnya.

| Material | Senapan menembus | Pistol menembus |
|---|---|---|
| Kayu, beton, bata, plester, plastik | sekitar 1 stud | sekitar 0.5 |
| Logam | sekitar 0.5 | sekitar 0.2 |
| Kain, kulit, karet | sekitar 0.8 | sekitar 0.4 |

Ubah hanya di tempat yang hasilnya salah:

| Tombol | Manual | Untuk |
|---|---|---|
| Hollow | atribut `PierceDepth` = 0.5 | Peti, loker, kulkas. Angkanya adalah berapa banyak material yang ditemui peluru, berapa pun ukurannya. |
| Never go through | tag `BulletStop` | Perlindungan kokoh |
| Fly through | tag `BulletPassthrough` | Pagar, pegangan tangga, semak |
| By material | hapus semua ini | Kembali seperti biasa |

Di folder atau model, ini berlaku untuk semua isinya. Part yang punya pengaturan sendiri tetap memakai miliknya. Part yang langsung berada di `Collision` menahan semua peluru. Dengan tag `BulletPierce`, di sana pun material yang menentukan.

```luau
local map = workspace.MyMap

map.Props.Crate:SetAttribute("PierceDepth", 0.5)
map.World.House:AddTag("BulletStop")
map.Props.Fence:AddTag("BulletPassthrough")
```

## Dinding tak terlihat

Semua di `Collision` tidak terlihat di game. Selama membangun, beri warna dan buat setengah transparan.

- `Collision/Clip`: hanya menahan pemain, peluru lewat. Untuk pagar, tumpukan barang, dan tangga yang susah dilewati.
- `Collision/Barriers`: batas map. Juga hanya untuk pemain. Buat yang tinggi, pemain bisa memanjat.
- Langsung di `Collision`: menahan pemain dan peluru. Bentuk sederhana di dalam mesh yang rumit.

Tutup semua sisi map. Periksa atap juga: kalau bisa dipanjat, pasti ada yang naik.

## Lampu

Taruh `SpotLight`, `SurfaceLight`, atau `PointLight` di dalam part. Cahaya dengan bayangan adalah hal paling berat di map:

- Nyalakan `Shadows` hanya untuk lampu yang penting, dan hanya pada `SpotLight` dan `SurfaceLight` dengan `Angle` 120 atau kurang.
- Buat `Range` sekecil mungkin.

Supaya lampu pecah saat ditembak, beri tag `Lamp` ke part yang berisi cahaya, tag `LampGlass` ke tabung yang menyala, dan angka yang sama di `LampId` untuk keduanya. Boleh juga part yang sama. `LampFlicker` membuatnya berkedip: `faulty` sesekali, `dying` hampir mati.

```luau
local lamp = workspace.MyMap.Lights.Lamp
lamp:AddTag("Lamp")
lamp:AddTag("LampGlass")
lamp:SetAttribute("LampId", 1)
lamp:SetAttribute("LampFlicker", "faulty")
```

## Waktu dan langit

Folder `Lighting` berisi atribut dengan nama yang sama seperti properti layanan Lighting. Yang tidak ada tetap seperti di game. Layanan Lighting di place milikmu tidak mengubah apa pun di game.

`Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`

Taruh `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, dan `SunRaysEffect` di folder yang sama. Awan adalah `Configuration` bernama `Clouds` dengan atribut `Color`, `Cover`, `Density`, `Enabled`.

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

Untuk melihat hasilnya di Studio, salin nilai yang sama ke layanan Lighting.

## Terrain

Terrain tidak butuh folder. Plugin mengambil terrain dari place tempat map berada, lengkap dengan air dan warnanya. Kalau terrain itu milik hal lain, beri atribut `LeaveTerrain` = `true` ke folder map, atau klik baris itu di hasil pemeriksaan. Peluru tidak menembus terrain. Potongan yang jauh dari yang lain mungkin tidak terbawa, pemeriksaan akan memberi tahu.

## Mesh, union, dan tekstur

- **Mesh** harus sudah diunggah ke Roblox dan berstatus **Open Use**, kalau tidak game tidak bisa memuatnya. Aturannya ada di halaman mesh itu di Creator Hub.
- **Union** bisa dipakai. Game merakitnya lagi dari part-nya, jadi jangan menarik union yang sudah jadi: pisahkan, ubah ukuran part-nya, lalu gabungkan lagi. Union dari mesh tidak bisa.
- **Tekstur** bisa dipakai: `Decal`, `Texture`, dan `SurfaceAppearance`. Gambarnya harus sudah diunggah ke Roblox.
- `MaterialVariant` buatanmu tetap di place milikmu. Pakai `Texture` atau `SurfaceAppearance`.
- Untuk mesh kecil dan sederhana, atur `CollisionFidelity` ke `Box` atau `Hull`.

## Papan tulisan

Papan tulisan adalah `SurfaceGui` di sebuah part dengan `TextLabel` atau `ImageLabel` di dalamnya. `BillboardGui` juga bisa. Maksimal 300 huruf per teks. Roblox menyaring semua teks, dan yang tidak lolos akan kosong. Tombol dan kolom isian tidak berfungsi.

Setelah map dengan tulisan, orang yang sama baru bisa memuat map baru berikutnya satu menit kemudian. Itu aturan Roblox.

## Suara dan efek

- `Sound` di dalam part terdengar di dekat part itu, jaraknya diatur `RollOffMaxDistance`. Langsung di folder `Sounds`, suaranya terdengar di mana-mana.
- Untuk suara yang terus berbunyi, nyalakan `Looped` dan `Playing`. `Volume` maksimal 1.
- Pakai suara dari Creator Store yang boleh dipakai semua orang. Yang lain tidak akan berbunyi.
- `ParticleEmitter`, `Beam`, `Fire`, dan `Smoke` bisa dipakai.

## Tempat duduk

`Seat` yang di-anchor dengan `CanTouch` mati dan tag `SitSpot`. Pemain menghadap ke arah sisi depannya. Tempat duduk boleh tidak terlihat dan berada di dalam kursi.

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

## Yang diterima game

Apa pun yang tidak ada di daftar ini tidak akan muncul di game. Pemeriksaan akan memberi tahu.

**Class:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Tag:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. Tag `Door`, `BreakableGlass`, dan `ThinGlass` dipasang sendiri oleh game.

**Atribut:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`. Tulis namanya persis seperti ini.

Skrip, karakter dengan `Humanoid`, tool, `ScreenGui`, constraint, dan kendaraan tidak berfungsi.

Anchor semuanya. Part yang tidak di-anchor dan tidak di-weld ke part yang di-anchor akan jatuh saat ronde dimulai.

## Batas

| Apa | Batas | Ponsel mulai berat di atas |
|---|---|---|
| File | 10 MB | |
| Part | 60.000 | 15.000 |
| Cahaya | 1500 | 400 |
| Cahaya dengan bayangan | 200 | 60 |
| Partikel | 300 | 60 |
| Gambar dan tekstur | 15.000 | 3000 |
| Suara | 150 | |
| Teks | 400 | |
| Union yang berbeda | 3000 | |

Banyak orang bermain di ponsel. Yang paling membantu: lebih sedikit part, lebih sedikit bayangan, dan mesh yang sama dipakai berulang.

## Memeriksa tanpa plugin

Skrip ini menemukan error yang sama seperti plugin, ditambah spawn yang melayang atau berada di dalam dinding. Di baris pertama tulis nama map-mu.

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

`ERROR` menghalangi unggahan. `WARNING` sebaiknya dilihat.

## Mengunggah dan bermain

1. Buka jendela plugin dan klik **Upload**. Pertama kali, Studio meminta izin untuk terhubung ke helmetcam.dev, izinkan.
2. Kamu mendapat kode enam huruf dan angka. Kode itu juga tersimpan di atribut `MapCode` pada folder map.
3. Buat server privat di Helmetcam dan masuk ke sana.
4. Tekan **F2**, buka **Match**, dan masukkan kodenya. Atau ketik `load KODE` di tab **Console**. Tambahkan `ffa`, `tdm`, atau `gungame` untuk memilih mode: `load 7KQ2MX tdm`.

Pemilik server privat dan adminnya bisa memuat map. Untuk saat ini map buatan pemain hanya dimainkan di server privat.

Untuk memperbarui map, unggah lagi. Kodenya tetap sama. **Upload as a new map** memberi kode baru. Map hanya bisa diperbarui dari komputer dan akun Roblox yang sama.

## Kalau ada yang salah

| Yang kamu lihat | Yang harus dilakukan |
|---|---|
| Plugin tidak melihat map | Map harus berupa `Folder` langsung di `Workspace` atau `ServerStorage` dengan atribut `Format` = 1, berupa angka |
| Tidak ada tombol **Maps** | File tidak ada di folder plugin atau Studio belum dimulai ulang |
| "helmetcam.dev cannot be reached" | Izinkan koneksi saat Studio bertanya. Kalau sudah, coba lagi semenit kemudian. |
| Mesh tidak muncul di game | Mesh itu belum Open Use |
| Pintu tidak terbuka | Pintu menyentuh bingkai atau lantai, atau tidak ada di `Doors` |
| Engsel di sisi yang salah | Ganti `HingeSide` |
| Jendela tidak pecah | Tidak ada di `Glass`, atau berupa mesh |
| Peluru menembus perlindungan | Tag `BulletStop` |
| Peluru tertahan di pagar | Tag `BulletPassthrough` |
| Part jatuh di awal | Anchor part itu |
| Terlalu gelap atau terang | Ubah atribut di folder `Lighting`, bukan layanan Lighting |
