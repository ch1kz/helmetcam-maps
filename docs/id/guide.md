# Panduan map Helmetcam

Panduan ini berisi aturan untuk map Helmetcam. Panduan ini menjelaskan cara memeriksa, mengunggah, dan memainkan map. Panduan ini tidak menjelaskan cara membangun di Roblox Studio.

Antarmuka plugin menggunakan bahasa Inggris. Nama tombol tidak diterjemahkan.

## Memasang plugin

1. Unduh [HelmetcamMaps.rbxm](https://helmetcam.dev/HelmetcamMaps.rbxm).
2. Buka Roblox Studio.
3. Buka tab **Plugins**.
4. Klik **Plugins Folder**.
5. Letakkan file di folder ini.
6. Tutup Studio, lalu buka kembali.
7. Pastikan tab **Plugins** menampilkan tombol **Maps**.

## Menambahkan map yang sudah jadi dengan cepat

Gunakan prosedur ini jika map Anda sudah selesai dibangun.

1. Buka place yang berisi map. Jika map berupa model, masukkan model ke `Workspace`.
2. Klik **Maps**. Jendela plugin terbuka.
3. Klik **Use this place**. Plugin memindahkan semua part dan model di `Workspace` ke folder map, mengunci posisi semua part (`Anchored`), dan menyalin pencahayaan.
4. Masukkan nama map di kolom **MAP NAME**.
5. Arahkan pusat tampilan ke lantai, lalu klik **Spawn**. Tambahkan minimal satu titik muncul. Jumlah yang disarankan adalah 16.
6. Klik **Upload**. Jika Studio meminta akses ke helmetcam.dev, berikan izin.
7. Salin kode map.
8. Masukkan kode di [server pribadi](#play) Anda: **F2**, tab **Match**.

- Jika map sudah memiliki objek `SpawnLocation`, plugin memindahkannya ke `Spawns/FFA`. Jika jumlahnya 16 atau lebih, lewati langkah 5.
- Untuk menambahkan hanya sebagian place, pilih objeknya, lalu klik **Use the selection**.
- Untuk membatalkan langkah 3, tekan **Ctrl+Z**.
- Skrip map tidak berfungsi di game. Agar pintu dapat dibuka, pilih hanya pintu itu, lalu klik **A door**.
- Mesh harus [Open Use](#objects).

## Membuat map baru

1. Buka sebuah place di Studio.
2. Klik **Maps**. Jendela plugin terbuka.
3. Klik **New map**. Plugin menambahkan folder map dengan contoh.
4. Bangun map Anda di folder ini. Patuhi aturan dalam panduan ini.
5. Hapus contoh yang tidak Anda gunakan.
6. Klik **Check only**.
7. Perbaiki penyebab setiap baris merah. Map dengan baris merah tidak dapat diunggah.
8. Baca setiap baris kuning. Baris kuning menunjukkan kemungkinan masalah.

## Mengunggah map

1. Klik **Upload**.
2. Jika Studio meminta akses ke helmetcam.dev, berikan izin.
3. Salin kode map. Kode terdiri dari enam karakter.

Plugin juga menulis kode di atribut `MapCode` pada folder map.

Untuk memperbarui map, klik **Upload the update**. Kode tidak berubah. Gunakan komputer yang sama dan akun Roblox yang sama.

Untuk mendapatkan kode baru bagi map yang sama, klik **Upload as a new map**.

## Memainkan map

Map ini hanya dapat dimainkan di server pribadi. Hanya pemilik dan administrator server yang dapat memuat map.

1. Jalankan server pribadi Anda di Helmetcam.
2. Tekan **F2**.
3. Buka tab **Match**.
4. Masukkan kode map.

Anda juga dapat menggunakan perintah. Buka tab **Console** dan masukkan salah satu perintah berikut:

| Perintah | Hasil |
|---|---|
| `load 7KQ2MX` | Memuat map |
| `load 7KQ2MX ffa` | Memuat map dalam mode semua lawan semua |
| `load 7KQ2MX tdm` | Memuat map dalam mode tim |
| `load 7KQ2MX gungame` | Memuat map dalam mode Gun Game |

## Menggunakan AI

AI dapat membuat map tanpa jendela plugin. AI harus dapat menjalankan kode di Studio. Gunakan Roblox Assistant atau [server MCP Studio](https://create.roblox.com/docs/studio/mcp).

1. Klik **Salin untuk AI** di bagian atas halaman ini. Teks ini juga berisi data dan skrip untuk AI.
2. Berikan teks tersebut kepada AI.
3. Beri tahu AI map apa yang harus dibuat.
4. Lakukan [pemeriksaan](#check) map.
5. Klik **Upload** di jendela plugin. AI tidak dapat melakukan langkah ini.

Anda juga dapat memberikan tautan ini kepada AI: `https://helmetcam.dev/id/guide.md`

## Folder map

Map adalah satu `Folder` di `Workspace` atau di `ServerStorage`. Nama folder adalah nama map. Folder harus memiliki atribut `Format` dengan angka 1.

Letakkan setiap objek di folder yang benar:

| Folder | Isi | Tombol plugin |
|---|---|---|
| `World` | Lantai, dinding, dan bangunan. Folder ini wajib jika map tidak memiliki terrain. | **Part of the world** |
| `Props` | Perabot, kendaraan, dan objek lain | **A prop** |
| `Spawns/FFA` | Titik muncul untuk semua pemain. Folder ini wajib. | **Spawn** |
| `Spawns/SideA` | Titik muncul tim A | **Team A spawn** |
| `Spawns/SideB` | Titik muncul tim B | **Team B spawn** |
| `Doors` | Pintu dan gerbang | **A door** |
| `Glass` | Kaca yang dapat pecah | **Breakable glass** |
| `Lights` | Lampu | |
| `Sounds` | Suara | |
| `Collision` | Dinding tak terlihat yang menghentikan pemain dan peluru | |
| `Collision/Clip` | Dinding tak terlihat yang hanya menghentikan pemain | **A wall for players only** |
| `Collision/Barriers` | Batas map. Batas ini hanya menghentikan pemain. | **The edge of the map** |
| `Lighting` | Waktu, langit, dan efek | **Copy from Lighting** |

Untuk memindahkan objek dengan plugin, pilih objek lalu klik tombolnya. Tombol titik muncul menambahkan titik baru di tengah tampilan.

- Di tingkat teratas, gunakan hanya nama folder dari tabel ini.
- Gunakan setiap nama hanya satu kali.
- Anda dapat menambahkan folder lain di dalam folder ini.
- `World` dan `Props` memiliki fungsi yang sama di dalam game.
- Aktifkan `Anchored` pada semua part. Part tanpa `Anchored` jatuh saat ronde dimulai.

## Ukuran

| Item | Ukuran |
|---|---|
| Pemain berdiri | Tinggi 5 stud |
| Pemain jongkok | Tinggi 4 stud |
| Bukaan pintu | Lebar 4 stud, tinggi 8 stud |
| Lorong | Lebar 3 stud atau lebih |
| Jendela yang dapat dilewati pemain | Ambang pada 3 stud. Bukaan 3 × 4 stud atau lebih. |
| Tinggi maksimum untuk memanjat dari lantai | 6 stud |
| Tinggi maksimum untuk memanjat dengan lompatan | 9 stud |
| Jatuh yang menyebabkan cedera | 13 stud atau lebih |
| Kecepatan pemain | 11 stud per detik (berjalan), 17 stud per detik (berlari) |

Satu stud kira-kira 33 cm. Game menghapus semua part di bawah Y = -500.

## Titik muncul

| Folder | Jumlah yang disarankan |
|---|---|
| `Spawns/FFA` | 16 |
| `Spawns/SideA` | 8 |
| `Spawns/SideB` | 8 |

- Gunakan hanya objek `SpawnLocation`.
- Letakkan setiap titik muncul di atas lantai.
- Sisi depan titik muncul menentukan arah pandang pemain.
- Isi `SideA` dan `SideB`, atau biarkan kedua folder kosong. Jika kosong, game membagi titik FFA untuk kedua tim.
- Titik muncul tidak terlihat di dalam game. Pemain dapat melewatinya.

## Pintu dan gerbang

Letakkan setiap pintu di folder `Doors` dalam posisi tertutup. Pintu adalah satu part atau satu model. Dalam model, daun pintu adalah `PrimaryPart`. Jika tidak ada `PrimaryPart`, daun pintu adalah part terbesar.

- Tebal maksimum daun pintu adalah 1.2 stud.
- Sisakan celah 0.1 stud antara daun pintu dan kusen.
- Dua daun pintu dalam satu bukaan otomatis menjadi pintu ganda.

| Atribut | Nilai |
|---|---|
| `HingeSide` | `Left` atau `Right` |
| `DoorClass` | `Wooden`, `Metal`, `Double`, atau `Stall`. Menentukan berat dan suara. |
| `DoorLocked` | `true`: pintu tidak terbuka |
| `DoorEdgeThickness` | Tebal tepi pintu dalam stud. Gunakan jika pintu tebal tidak terbuka sepenuhnya. |

Untuk menentukan posisi engsel, tambahkan `Attachment` dengan nama `Hinge` ke daun pintu. Sumbu X-nya harus mengarah ke atas.

Gerbang adalah satu part di `Doors` dengan tag `Gate`. Gerbang bergerak ke atas. Pemain membukanya dengan tombol **F**.

| Atribut atau tag | Fungsi |
|---|---|
| `GateTravel` | Jarak gerak gerbang, dalam stud |
| `GateSpeed` | Kecepatan gerbang, dalam stud per detik |
| `GateButton` | Tag untuk part yang mengoperasikan gerbang. Tambahkan `ObjectValue` dengan nama `Gate` ke part ini. Atur nilainya ke gerbang tersebut. |

## Kaca

Letakkan setiap kaca di folder `Glass`. Peluru dan pemain memecahkan kaca.

- Gunakan hanya `Part` dengan bentuk `Block`.
- Tebal maksimum adalah 0.5 stud. Jika kaca memiliki atribut `GlassBrittleness`, tebal maksimum adalah 2 stud.
- Gunakan satu kaca untuk setiap bukaan. Kaca harus menyentuh bingkai.
- Biarkan kaca pintu di dalam model pintu. Peluru menembus kaca ini.

| Atribut | Nilai |
|---|---|
| `GlassBrittleness` | Angka dari 0 sampai 1. Pada 0, peluru membuat lubang dan retakan. Pada 1, seluruh kaca pecah. |
| `GlassNoBodyBreak` | `true`: hanya peluru yang memecahkan kaca |

## Peluru

Material dan tebal part menentukan apakah peluru menembusnya.

| Material | Senapan | Pistol |
|---|---|---|
| Kayu, beton, bata, plester, plastik | 1 stud | 0.5 stud |
| Logam | 0.5 stud | 0.2 stud |
| Kain, kulit, karet | 0.8 stud | 0.4 stud |

Nilai ini adalah perkiraan. Untuk mengubah hasil pada suatu objek, gunakan salah satu pengaturan berikut:

| Tombol plugin | Pengaturan | Hasil |
|---|---|---|
| **Hollow** | Atribut `PierceDepth` = 0.5 | Game menggunakan tebal ini dalam perhitungan. Gunakan untuk kotak dan lemari. |
| **Never go through** | Tag `BulletStop` | Objek menghentikan semua peluru |
| **Fly through** | Tag `BulletPassthrough` | Semua peluru menembus objek. Gunakan untuk pagar. |
| **By material** | Tanpa tag dan tanpa atribut | Material menentukan hasilnya |

- Anda dapat menerapkan pengaturan pada folder atau model. Pengaturan itu berlaku untuk semua part di dalamnya.
- Pengaturan part memiliki prioritas di atas pengaturan foldernya.
- Part yang berada langsung di `Collision` menghentikan semua peluru. Agar material menentukan hasilnya, tambahkan tag `BulletPierce`.

## Lampu

Letakkan `SpotLight`, `SurfaceLight`, atau `PointLight` di dalam part. Cahaya dengan bayangan menurunkan performa game.

- Gunakan `Shadows` hanya untuk cahaya yang penting.
- Untuk cahaya dengan bayangan, gunakan `SpotLight` atau `SurfaceLight`. Nilai maksimum `Angle` adalah 120.

Pemain dapat mematikan lampu dengan tembakan jika lampu memiliki pengaturan berikut:

| Tag atau atribut | Fungsi |
|---|---|
| `Lamp` | Tag untuk part yang berisi cahaya |
| `LampGlass` | Tag untuk part yang harus terkena peluru. Bisa berupa part yang sama. |
| `LampId` | Angka yang sama pada kedua part |
| `LampFlicker` | `faulty`: lampu kadang berkedip. `dying`: lampu hampir mati. |

## Pencahayaan

Game tidak membaca layanan Lighting dari place Anda. Game membaca folder `Lighting` pada map. Salin pengaturan ke folder ini.

**Dengan plugin**

1. Atur layanan Lighting di Studio.
2. Klik **Copy from Lighting**.

Plugin mengganti seluruh isi folder `Lighting`. Jika Anda mengubah layanan Lighting lagi, ulangi langkah ini.

**Tanpa plugin**

1. Tulis nama folder map di baris pertama skrip.
2. Jalankan skrip di **Command Bar**.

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

Plugin dan skrip menyalin item berikut:

- Pengaturan: `Ambient`, `Brightness`, `ClockTime`, `ColorShift_Bottom`, `ColorShift_Top`, `EnvironmentDiffuseScale`, `EnvironmentSpecularScale`, `ExposureCompensation`, `FogColor`, `FogEnd`, `FogStart`, `GeographicLatitude`, `GlobalShadows`, `OutdoorAmbient`, `ShadowSoftness`
- Objek: `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`
- Awan: `Configuration` dengan nama `Clouds` dan atribut `Color`, `Cover`, `Density`, `Enabled`

Game tidak menggunakan `BlurEffect` dan `DepthOfFieldEffect`.

## Objek lain

| Objek | Aturan |
|---|---|
| Terrain | Plugin menambahkan terrain dari place ke map. Agar terrain tidak ikut, atur atribut `LeaveTerrain` = `true` pada folder map. Peluru tidak menembus terrain. |
| Mesh | Mesh harus berada di Roblox dan harus **Open Use**. Atur ini di halaman mesh di Creator Hub. |
| Union | Jangan mengubah ukuran union yang sudah jadi. Pisahkan union, ubah part-nya, lalu buat union lagi. Union dari mesh tidak diizinkan. |
| Gambar | Gambar harus berada di Roblox. Gunakan `Decal`, `Texture`, atau `SurfaceAppearance`. Dari `SurfaceAppearance`, game hanya menampilkan `ColorMap` dan `Color`. Game tidak memuat `MaterialVariant` buatan sendiri. |
| Papan tanda | Gunakan `SurfaceGui` atau `BillboardGui` dengan `TextLabel` atau `ImageLabel`. Panjang maksimum teks adalah 300 karakter. Roblox memfilter setiap teks. |
| Suara | Suara di dalam part berasal dari part tersebut. Suara yang berada langsung di `Sounds` terdengar di seluruh map. Semua pengguna harus memiliki izin untuk menggunakan suara tersebut. |
| Tempat duduk | Gunakan `Seat` dengan `Anchored` aktif dan tag `SitSpot`. Atur `CanTouch` ke `false`. Sisi depan menentukan arah pandang pemain. |

Setelah map dengan papan tanda, orang yang sama harus menunggu satu menit sebelum memuat map baru yang lain.

## Objek yang diizinkan

Game mengabaikan semua objek yang tidak ada dalam daftar ini. Tulis setiap nama persis seperti yang ditampilkan.

**Class:** `Folder`, `Configuration`, `Model`, `Part`, `WedgePart`, `CornerWedgePart`, `TrussPart`, `MeshPart`, `UnionOperation`, `IntersectOperation`, `SpawnLocation`, `Seat`, `SpecialMesh`, `BlockMesh`, `CylinderMesh`, `SurfaceGui`, `BillboardGui`, `Frame`, `TextLabel`, `ImageLabel`, `UIAspectRatioConstraint`, `UICorner`, `UIGradient`, `UIGridLayout`, `UIListLayout`, `UIPadding`, `UIScale`, `UIStroke`, `UITextSizeConstraint`, `Decal`, `Texture`, `SurfaceAppearance`, `PointLight`, `SpotLight`, `SurfaceLight`, `Attachment`, `WeldConstraint`, `Weld`, `ObjectValue`, `ParticleEmitter`, `Beam`, `Fire`, `Smoke`, `Sound`, `Sky`, `Atmosphere`, `BloomEffect`, `ColorCorrectionEffect`, `ColorGradingEffect`, `SunRaysEffect`

**Tag:** `BulletStop`, `BulletPierce`, `BulletPassthrough`, `Gate`, `GateButton`, `Lamp`, `LampGlass`, `SitSpot`. Game menambahkan tag `Door`, `BreakableGlass`, dan `ThinGlass` secara otomatis.

**Atribut:** `Format`, `PierceDepth`, `HingeSide`, `DoorClass`, `DoorLocked`, `DoorEdgeThickness`, `GateTravel`, `GateSpeed`, `GlassBrittleness`, `GlassNoBodyBreak`, `LampId`, `LampFlicker`.

Skrip, karakter, alat (Tool), constraint, dan kendaraan tidak diizinkan.

## Batas

| Item | Maksimum | Maksimum yang disarankan untuk ponsel |
|---|---|---|
| Ukuran file | 10 MB | |
| Part | 60.000 | 15.000 |
| Cahaya | 1500 | 400 |
| Cahaya dengan bayangan | 200 | 60 |
| Efek partikel | 300 | 60 |
| Gambar dan tekstur | 15.000 | 3000 |
| Suara | 150 | |
| Teks | 400 | |
| Union yang berbeda | 3000 | |

## Pemeriksaan tanpa plugin

Skrip ini menemukan kesalahan yang mencegah pengunggahan. Skrip ini juga menemukan titik muncul yang tidak memiliki lantai atau berada di dalam dinding.

1. Tulis nama folder map di baris pertama skrip.
2. Jalankan skrip di **Command Bar**.
3. Buka jendela **Output**.
4. Perbaiki setiap `ERROR`.
5. Baca setiap `WARNING`. Baris ini menunjukkan kemungkinan masalah.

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

## Pemecahan masalah

| Masalah | Solusi |
|---|---|
| Tombol **Maps** tidak muncul | Pastikan file berada di folder plugin. Buka Studio kembali. |
| Plugin tidak menemukan map | Letakkan folder map langsung di `Workspace` atau `ServerStorage`. Atur atribut `Format` ke angka 1. |
| Pesan "helmetcam.dev cannot be reached" muncul | Berikan plugin akses ke helmetcam.dev. Coba lagi setelah satu menit. |
| Mesh tidak muncul di game | Atur mesh ke **Open Use** |
| Pintu tidak terbuka | Pastikan pintu berada di `Doors`. Pastikan pintu tidak menyentuh kusen atau lantai. |
| Pintu berputar di sisi yang salah | Ubah `HingeSide` |
| Kaca tidak pecah | Pastikan kaca berada di `Glass` dan merupakan `Part` |
| Peluru menembus dinding | Tambahkan tag `BulletStop` |
| Peluru tidak menembus pagar | Tambahkan tag `BulletPassthrough` |
| Part jatuh saat ronde dimulai | Aktifkan `Anchored` pada part |
| Pencahayaan di game berbeda dari pencahayaan di Studio | Klik **Copy from Lighting** dan unggah map lagi |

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
