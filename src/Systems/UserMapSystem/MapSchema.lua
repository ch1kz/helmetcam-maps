-- Everything a player's map may carry. The packer writes nothing else and the game builds nothing else, whatever the
-- file says: a class, a property, a tag or an attribute missing here does not exist for player maps.
local MapSchema = {}

export type Property = {
	type: string,
	enum: any?,
	min: number?,
	max: number?,
	construct: boolean?,
}

local FAR = 20000
local LARGEST = 2048
local SMALLEST = 0.001

MapSchema.largest = LARGEST
MapSchema.smallest = SMALLEST
MapSchema.root = "Folder"

-- What the game takes at all. A map this big plays on a private server, the public vote gets the ones we have looked at.
MapSchema.limits = {
	instances = 150000,
	parts = 60000,
	lights = 1500,
	shadowLights = 200,
	emitters = 300,
	sounds = 150,
	decals = 15000,
	texts = 400,
	solids = 3000,
	operands = 60000,
	operandsOfOne = 1000,
	terrainChunks = 4000,
	depth = 64,
	nameLength = 100,
	textLength = 300,
	rawBytes = 64 * 1024 * 1024,
	packedBytes = 10 * 1000 * 1000,
}

-- Above these the plugin says that phones will have a hard time: the sizes of our own maps with some room.
MapSchema.heavy = {
	parts = 15000,
	lights = 400,
	shadowLights = 60,
	emitters = 60,
	decals = 3000,
}

local function kind(type: string): Property
	return {
		type = type,
	}
end

local function number(min: number, max: number): Property
	return {
		type = "number",
		min = min,
		max = max,
	}
end

local function vector(limit: number): Property
	return {
		type = "Vector3",
		min = -limit,
		max = limit,
	}
end

local function frame(limit: number): Property
	return {
		type = "CFrame",
		min = -limit,
		max = limit,
	}
end

local function enum(of: any): Property
	return {
		type = "EnumItem",
		enum = of,
	}
end

-- Only a constructor takes it, the property itself cannot be written while the game runs.
local function constructed(property: Property): Property
	property.construct = true

	return property
end

local function with(base: { [string]: Property }, own: { [string]: Property }): { [string]: Property }
	local merged = table.clone(base)
	for name, property in pairs(own) do merged[name] = property end

	return merged
end

local PART = {
	Anchored = kind("boolean"),
	CanCollide = kind("boolean"),
	CanQuery = kind("boolean"),
	CanTouch = kind("boolean"),
	CastShadow = kind("boolean"),
	CFrame = frame(FAR),
	Color = kind("Color3"),
	CustomPhysicalProperties = kind("PhysicalProperties"),
	Massless = kind("boolean"),
	Material = enum(Enum.Material),
	MaterialVariant = kind("string"),
	PivotOffset = frame(FAR),
	Reflectance = number(0, 1),
	Size = {
		type = "Vector3",
		min = SMALLEST,
		max = LARGEST,
	},
	Transparency = number(0, 1),
}

local LIGHT = {
	Brightness = number(0, 40),
	Color = kind("Color3"),
	Enabled = kind("boolean"),
	Range = number(0, 120),
	Shadows = kind("boolean"),
}

local FACED_LIGHT = with(LIGHT, {
	Angle = number(0, 180),
	Face = enum(Enum.NormalId),
})

local DECAL = {
	Color3 = kind("Color3"),
	Face = enum(Enum.NormalId),
	Rotation = number(-360, 360),
	Texture = kind("asset"),
	Transparency = number(0, 1),
	UVOffset = kind("Vector2"),
	UVScale = kind("Vector2"),
	ZIndex = number(-1000, 1000),
}

local MESH = {
	Offset = vector(LARGEST),
	Scale = vector(LARGEST),
	VertexColor = vector(100),
}

local EFFECT = {
	Enabled = kind("boolean"),
}

local SOLID = with(PART, {
	CollisionFidelity = constructed(enum(Enum.CollisionFidelity)),
	RenderFidelity = constructed(enum(Enum.RenderFidelity)),
	Shape = constructed(kind("solid")),
	UsePartColor = kind("boolean"),
})

local SURFACE = {
	Adornee = kind("reference"),
	Brightness = number(0, 100),
	ClipsDescendants = kind("boolean"),
	Enabled = kind("boolean"),
	LightInfluence = number(0, 1),
	MaxDistance = number(0, 1000),
	ZIndexBehavior = enum(Enum.ZIndexBehavior),
}

local DRAWN = {
	AnchorPoint = kind("Vector2"),
	AutomaticSize = enum(Enum.AutomaticSize),
	BackgroundColor3 = kind("Color3"),
	BackgroundTransparency = number(0, 1),
	BorderColor3 = kind("Color3"),
	BorderSizePixel = number(0, 100),
	ClipsDescendants = kind("boolean"),
	LayoutOrder = number(-10000, 10000),
	Position = kind("UDim2"),
	Rotation = number(-360, 360),
	Size = kind("UDim2"),
	SizeConstraint = enum(Enum.SizeConstraint),
	Visible = kind("boolean"),
	ZIndex = number(-10000, 10000),
}

local LAYOUT = {
	FillDirection = enum(Enum.FillDirection),
	HorizontalAlignment = enum(Enum.HorizontalAlignment),
	SortOrder = enum(Enum.SortOrder),
	VerticalAlignment = enum(Enum.VerticalAlignment),
}

MapSchema.classes = {
	Folder = {},
	Configuration = {},

	Model = {
		PrimaryPart = kind("reference"),
		WorldPivot = frame(FAR),
	},

	Part = with(PART, {
		Shape = enum(Enum.PartType),
	}),
	WedgePart = PART,
	CornerWedgePart = PART,
	TrussPart = with(PART, {
		Style = enum(Enum.Style),
	}),
	MeshPart = with(PART, {
		CollisionFidelity = constructed(enum(Enum.CollisionFidelity)),
		DoubleSided = kind("boolean"),
		MeshId = constructed(kind("asset")),
		RenderFidelity = constructed(enum(Enum.RenderFidelity)),
		TextureID = kind("asset"),
	}),
	UnionOperation = SOLID,
	IntersectOperation = SOLID,
	SpawnLocation = with(PART, {
		Enabled = kind("boolean"),
		Shape = enum(Enum.PartType),
	}),
	Seat = with(PART, {
		Disabled = kind("boolean"),
		Shape = enum(Enum.PartType),
	}),

	SpecialMesh = with(MESH, {
		MeshId = kind("asset"),
		MeshType = enum(Enum.MeshType),
		TextureId = kind("asset"),
	}),
	BlockMesh = MESH,
	CylinderMesh = MESH,

	SurfaceGui = with(SURFACE, {
		CanvasSize = kind("Vector2"),
		Face = enum(Enum.NormalId),
		PixelsPerStud = number(1, 500),
		SizingMode = enum(Enum.SurfaceGuiSizingMode),
		ZOffset = number(-10, 10),
	}),
	BillboardGui = with(SURFACE, {
		ExtentsOffset = vector(100),
		Size = kind("UDim2"),
		StudsOffset = vector(100),
		StudsOffsetWorldSpace = vector(100),
	}),
	Frame = DRAWN,
	TextLabel = with(DRAWN, {
		FontFace = kind("Font"),
		LineHeight = number(1, 3),
		Text = kind("text"),
		TextColor3 = kind("Color3"),
		TextScaled = kind("boolean"),
		TextSize = number(1, 100),
		TextStrokeColor3 = kind("Color3"),
		TextStrokeTransparency = number(0, 1),
		TextTransparency = number(0, 1),
		TextTruncate = enum(Enum.TextTruncate),
		TextWrapped = kind("boolean"),
		TextXAlignment = enum(Enum.TextXAlignment),
		TextYAlignment = enum(Enum.TextYAlignment),
	}),
	ImageLabel = with(DRAWN, {
		Image = kind("asset"),
		ImageColor3 = kind("Color3"),
		ImageRectOffset = kind("Vector2"),
		ImageRectSize = kind("Vector2"),
		ImageTransparency = number(0, 1),
		ScaleType = enum(Enum.ScaleType),
		SliceCenter = kind("Rect"),
		SliceScale = number(0, 100),
		TileSize = kind("UDim2"),
	}),
	UIAspectRatioConstraint = {
		AspectRatio = number(0.01, 100),
		AspectType = enum(Enum.AspectType),
		DominantAxis = enum(Enum.DominantAxis),
	},
	UICorner = {
		CornerRadius = kind("UDim"),
	},
	UIGradient = {
		Color = kind("ColorSequence"),
		Enabled = kind("boolean"),
		Offset = kind("Vector2"),
		Rotation = number(-360, 360),
		Transparency = kind("NumberSequence"),
	},
	UIGridLayout = with(LAYOUT, {
		CellPadding = kind("UDim2"),
		CellSize = kind("UDim2"),
		FillDirectionMaxCells = number(0, 1000),
		StartCorner = enum(Enum.StartCorner),
	}),
	UIListLayout = with(LAYOUT, {
		Padding = kind("UDim"),
		Wraps = kind("boolean"),
	}),
	UIPadding = {
		PaddingBottom = kind("UDim"),
		PaddingLeft = kind("UDim"),
		PaddingRight = kind("UDim"),
		PaddingTop = kind("UDim"),
	},
	UIScale = {
		Scale = number(0, 100),
	},
	UIStroke = {
		ApplyStrokeMode = enum(Enum.ApplyStrokeMode),
		Color = kind("Color3"),
		Enabled = kind("boolean"),
		LineJoinMode = enum(Enum.LineJoinMode),
		Thickness = number(0, 100),
		Transparency = number(0, 1),
	},
	UITextSizeConstraint = {
		MaxTextSize = number(1, 100),
		MinTextSize = number(1, 100),
	},

	Decal = DECAL,
	Texture = with(DECAL, {
		OffsetStudsU = number(-LARGEST, LARGEST),
		OffsetStudsV = number(-LARGEST, LARGEST),
		StudsPerTileU = number(0.01, LARGEST),
		StudsPerTileV = number(0.01, LARGEST),
	}),
	SurfaceAppearance = {
		AlphaMode = enum(Enum.AlphaMode),
		Color = kind("Color3"),
		ColorMap = constructed(kind("asset")),
		EmissiveMask = constructed(kind("asset")),
		EmissiveStrength = number(0, 100),
		EmissiveTint = kind("Color3"),
		MetalnessMap = constructed(kind("asset")),
		NormalMap = constructed(kind("asset")),
		RoughnessMap = constructed(kind("asset")),
	},

	PointLight = LIGHT,
	SpotLight = FACED_LIGHT,
	SurfaceLight = FACED_LIGHT,

	Attachment = {
		CFrame = frame(FAR),
	},
	WeldConstraint = {
		Enabled = kind("boolean"),
		Part0 = kind("reference"),
		Part1 = kind("reference"),
	},
	Weld = {
		C0 = frame(FAR),
		C1 = frame(FAR),
		Enabled = kind("boolean"),
		Part0 = kind("reference"),
		Part1 = kind("reference"),
	},
	ObjectValue = {
		Value = kind("reference"),
	},

	ParticleEmitter = {
		Acceleration = vector(1000),
		Brightness = number(0, 100),
		Color = kind("ColorSequence"),
		Drag = number(-100, 100),
		EmissionDirection = enum(Enum.NormalId),
		Enabled = kind("boolean"),
		FlipbookFramerate = kind("NumberRange"),
		FlipbookLayout = enum(Enum.ParticleFlipbookLayout),
		FlipbookMode = enum(Enum.ParticleFlipbookMode),
		FlipbookStartRandom = kind("boolean"),
		Lifetime = kind("NumberRange"),
		LightEmission = number(0, 1),
		LightInfluence = number(0, 1),
		LockedToPart = kind("boolean"),
		Orientation = enum(Enum.ParticleOrientation),
		Rate = number(0, 200),
		Rotation = kind("NumberRange"),
		RotSpeed = kind("NumberRange"),
		Shape = enum(Enum.ParticleEmitterShape),
		ShapeInOut = enum(Enum.ParticleEmitterShapeInOut),
		ShapePartial = number(0, 1),
		ShapeStyle = enum(Enum.ParticleEmitterShapeStyle),
		Size = kind("NumberSequence"),
		Speed = kind("NumberRange"),
		SpreadAngle = kind("Vector2"),
		Squash = kind("NumberSequence"),
		Texture = kind("asset"),
		TimeScale = number(0, 1),
		Transparency = kind("NumberSequence"),
		VelocityInheritance = number(0, 1),
		WindAffectsDrag = kind("boolean"),
		ZOffset = number(-100, 100),
	},
	Beam = {
		Attachment0 = kind("reference"),
		Attachment1 = kind("reference"),
		Brightness = number(0, 100),
		Color = kind("ColorSequence"),
		CurveSize0 = number(-LARGEST, LARGEST),
		CurveSize1 = number(-LARGEST, LARGEST),
		Enabled = kind("boolean"),
		FaceCamera = kind("boolean"),
		LightEmission = number(0, 1),
		LightInfluence = number(0, 1),
		Segments = number(1, 100),
		Texture = kind("asset"),
		TextureLength = number(0.01, LARGEST),
		TextureMode = enum(Enum.TextureMode),
		TextureSpeed = number(-100, 100),
		Transparency = kind("NumberSequence"),
		Width0 = number(0, LARGEST),
		Width1 = number(0, LARGEST),
		ZOffset = number(-100, 100),
	},
	Fire = {
		Color = kind("Color3"),
		Enabled = kind("boolean"),
		Heat = number(-25, 25),
		SecondaryColor = kind("Color3"),
		Size = number(2, 30),
		TimeScale = number(0, 1),
	},
	Smoke = {
		Color = kind("Color3"),
		Enabled = kind("boolean"),
		Opacity = number(0, 1),
		RiseVelocity = number(-25, 25),
		Size = number(0.1, 100),
		TimeScale = number(0, 1),
	},

	Sound = {
		Looped = kind("boolean"),
		PlaybackSpeed = number(0.05, 4),
		Playing = kind("boolean"),
		RollOffMaxDistance = number(0, 1000),
		RollOffMinDistance = number(0, 1000),
		RollOffMode = enum(Enum.RollOffMode),
		SoundId = kind("asset"),
		Volume = number(0, 1),
	},

	Sky = {
		CelestialBodiesShown = kind("boolean"),
		MoonAngularSize = number(0, 60),
		MoonTextureId = kind("asset"),
		SkyboxBk = kind("asset"),
		SkyboxDn = kind("asset"),
		SkyboxFt = kind("asset"),
		SkyboxLf = kind("asset"),
		SkyboxOrientation = vector(360),
		SkyboxRt = kind("asset"),
		SkyboxUp = kind("asset"),
		StarCount = number(0, 5000),
		SunAngularSize = number(0, 60),
		SunTextureId = kind("asset"),
	},
	Atmosphere = {
		Color = kind("Color3"),
		Decay = kind("Color3"),
		Density = number(0, 1),
		Glare = number(0, 10),
		Haze = number(0, 10),
		Offset = number(0, 1),
	},
	BloomEffect = with(EFFECT, {
		Intensity = number(0, 4),
		Size = number(0, 56),
		Threshold = number(0, 4),
	}),
	ColorCorrectionEffect = with(EFFECT, {
		Brightness = number(-1, 1),
		Contrast = number(-1, 1),
		Saturation = number(-1, 1),
		TintColor = kind("Color3"),
	}),
	ColorGradingEffect = with(EFFECT, {
		TonemapperPreset = enum(Enum.TonemapperPreset),
	}),
	SunRaysEffect = with(EFFECT, {
		Intensity = number(0, 1),
		Spread = number(0, 1),
	}),
} :: { [string]: { [string]: Property } }

-- The first part of a union leaves its own looks on the result, so the file has to name every property.
MapSchema.whole = {
	UnionOperation = true,
	IntersectOperation = true,
}

-- A sign that takes clicks would swallow the shots aimed at it.
MapSchema.fixed = {
	SurfaceGui = {
		Active = false,
	},
	BillboardGui = {
		Active = false,
	},
} :: { [string]: { [string]: any } }

MapSchema.terrainMaterials = {}

for _, material in ipairs({
	"Air", "Asphalt", "Basalt", "Brick", "Cobblestone", "Concrete", "CrackedLava", "Glacier", "Grass", "Ground", "Ice",
	"LeafyGrass", "Limestone", "Mud", "Pavement", "Rock", "Salt", "Sand", "Sandstone", "Slate", "Snow", "WoodPlanks",
}) do
	MapSchema.terrainMaterials[(Enum.Material :: any)[material]] = true
end

MapSchema.waterNumbers = { "WaterReflectance", "WaterTransparency", "WaterWaveSize", "WaterWaveSpeed" }
MapSchema.fastestWater = 100

MapSchema.tags = {
	BulletStop = true,
	BulletPierce = true,
	BulletPassthrough = true,
	BreakableGlass = true,
	ThinGlass = true,
	Door = true,
	Gate = true,
	GateButton = true,
	Lamp = true,
	LampGlass = true,
	SitSpot = true,
}

MapSchema.attributes = {
	Format = number(0, 1000),
	PierceDepth = number(0, 100),
	HingeSide = kind("string"),
	DoorClass = kind("string"),
	DoorLocked = kind("boolean"),
	DoorEdgeThickness = number(0, 10),
	GateTravel = number(-200, 200),
	GateSpeed = number(0.1, 100),
	GlassBrittleness = number(0, 1),
	GlassNoBodyBreak = kind("boolean"),
	GlassSolid = kind("boolean"),
	LampId = number(0, 1e6),
	LampFlicker = kind("string"),
} :: { [string]: Property }

-- The game writes these straight into Lighting, so a name that is not a property of it would break the load.
MapSchema.lighting = {
	Ambient = kind("Color3"),
	Brightness = number(0, 10),
	ClockTime = number(0, 24),
	ColorShift_Bottom = kind("Color3"),
	ColorShift_Top = kind("Color3"),
	EnvironmentDiffuseScale = number(0, 1),
	EnvironmentSpecularScale = number(0, 1),
	ExposureCompensation = number(-3, 3),
	FogColor = kind("Color3"),
	FogEnd = number(0, 1e6),
	FogStart = number(0, 1e6),
	GeographicLatitude = number(-90, 90),
	GlobalShadows = kind("boolean"),
	OutdoorAmbient = kind("Color3"),
	ShadowSoftness = number(0, 1),
} :: { [string]: Property }

MapSchema.clouds = {
	Color = kind("Color3"),
	Cover = number(0, 1),
	Density = number(0, 1),
	Enabled = kind("boolean"),
} :: { [string]: Property }

MapSchema.lightingFolder = "Lighting"
MapSchema.cloudsName = "Clouds"

-- Folders of the format that a player's map goes without. Terrain is not read from its folder but from the place the
-- map stands in: a TerrainRegion does not show what is inside. People on a map are scripts and Humanoids.
MapSchema.leftOut = {
	Terrain = true,
	Sea = true,
	Npcs = true,
}

-- Where an instance stands decides which attributes mean something on it.
function MapSchema.attributesFor(name: string, class: string, parentName: string?, depth: number): { [string]: Property }
	if class == "Folder" and depth == 1 and name == MapSchema.lightingFolder then return MapSchema.lighting end
	if class == "Configuration" and depth == 2 and name == MapSchema.cloudsName and parentName == MapSchema.lightingFolder then return MapSchema.clouds end

	return MapSchema.attributes
end

-- Files on somebody's disk and pictures drawn at runtime mean nothing on another computer.
function MapSchema.asset(text: string): string?
	if text == "" then return "" end

	local id = string.match(text, "^rbxassetid://(%d+)$") or string.match(text, "^https?://[%w%.]*roblox%.com/asset/?%?.-id=(%d+)")
	if id ~= nil then return `rbxassetid://{id}` end
	if string.match(text, "^rbxasset://[%w_%-%./ ]+$") ~= nil and string.find(text, "..", 1, true) == nil then return text end

	return nil
end

return MapSchema
