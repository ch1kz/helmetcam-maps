local Config = {}

Config.stateAttribute = "GlassState"
Config.brittlenessAttribute = "GlassBrittleness"
Config.noBodyBreakAttribute = "GlassNoBodyBreak"
Config.solidAttribute = "GlassSolid"
Config.leftoverAttribute = "GlassBodySpeed"
Config.brokenTag = "GlassBroken"
Config.forceTag = "BreakableGlass"
Config.solidTag = "BulletStop"

Config.pane = {
	maxThickness = 0.5,
	maxTunedThickness = 2,
	minSide = 0.2,
	minArea = 0.5,
	minTransparency = 0.1,
	supportProbe = 0.25,
}

Config.lattice = {
	grain = 0.22,
	maxCells = 1500,
	jitter = 0.24,
	variants = 2,
}

Config.hole = {
	base = 0.26,
	perPower = 0.11,
	largest = 1.1,
	weakened = 1.3,
	defaultPower = 1.3,
}

Config.brittleness = {
	step = 0.01,
	spallWithin = 0.6,

	byThickness = {
		thin = 0.05,
		thick = 0.5,
		thinValue = 1,
		thickValue = 0.5,
	},

	grades = {
		{
			at = 0,
			hole = 0.32,
			crush = 0.3,
			spokes = { 10, 14 },
			tip = { 0.85, 1.2 },
			valley = { 0.6, 0.8 },
			crackChance = 1,
			reach = { 1.2, 4.5 },
			branches = 0.6,
			rings = 0.65,
			grip = 0.6,
			neck = 0.5,
			keep = 0.6,
			deviation = 200,
			debris = 0.25,
			stopsBelow = 4.5,
			spallAfter = 6,
			severReach = 0,
		},

		{
			at = 0.5,
			hole = 0.5,
			crush = 0.22,
			spokes = { 9, 13 },
			tip = { 0.85, 1.25 },
			valley = { 0.55, 0.8 },
			crackChance = 0.9,
			reach = { 1, 6 },
			branches = 0.5,
			rings = 0.5,
			grip = 0.5,
			neck = 0.5,
			keep = 0.76,
			deviation = 110,
			debris = 0.6,
			stopsBelow = 0,
			spallAfter = 3,
			severReach = 0,
		},

		{
			at = 1,
			hole = 1,
			crush = 0.14,
			spokes = { 7, 11 },
			tip = { 0.8, 1.3 },
			valley = { 0.5, 0.78 },
			crackChance = 0.85,
			reach = { 0.5, 5 },
			branches = 0.35,
			rings = 0.3,
			grip = 0.35,
			neck = 0.5,
			keep = 0.94,
			deviation = 25,
			debris = 1,
			stopsBelow = 0,
			spallAfter = 2,
			severReach = 3,
		},
	},
}

Config.web = {
	piece = { 0.07, 0.13 },
	jitter = 0.07,
	drift = 0.05,
	settle = 0.8,
	branchAt = { 0.25, 0.7 },
	branchTurn = { 0.3, 0.65 },
	branchLength = { 0.25, 0.6 },
	ringAt = { 0.3, 0.75 },
	ringBow = { 0.04, 0.16 },
	outerRing = 0.4,
	longSpike = 0.18,
	longSpikeScale = 1.5,
	sample = 0.4,
	impactsKept = 24,
}

Config.push = {
	radius = 1.1,
	reach = 7,
	touch = 0.3,
	interval = 0.05,
	maxPoints = 8,
	intent = 0.3,
	box = Vector3.new(8, 8, 8),
}

Config.body = {
	breaksAt = 3.6,
	falloff = 2,
	crackedShare = 0.3,
	rimShare = 0.55,
	hole = { 0.8, 1.3 },
	surplus = 1.5,
	memory = 0.25,
	lookahead = 0.08,
	lead = 2.5,
	cooldown = 0.4,
	press = 20,
	trust = 1.25,
	slack = 3,
	window = 1,
	quantum = 16,
}

Config.blast = {
	breakShare = 0.65,
	crackShare = 1.1,
	resistFrom = 3,
}

Config.bullet = {
	exitNudge = 0.02,
	grazing = 0.2,
}

-- A thrown object smashes glass at `breaksAt / brittleness ^ falloff` studs/s into the pane: any map
-- window (0.07-0.1 thick) at a lob, 0.28 at a firm throw, 0.5 only at a straight hard one, tougher
-- never. Over `crackShare` of that it only cracks it. The hole is sized by brittleness and overspeed.
Config.thrown = {
	breaksAt = 5,
	falloff = 3,
	crackShare = 0.5,
	crack = 1.2,
	hole = {
		0.5,
		0.85,
	},
	surplus = 1.4,
}

Config.repair = {
	waitingAfter = 120,
	sweep = 5,
	clearance = 45,
}

Config.prediction = {
	hold = 1.5,
}

Config.view = {
	skinDensity = 64,
	skinLimit = 1024,
	skinLift = 0.004,
	thinnest = 0.02,
	skinTransparency = 0.02,
	skinColor = Color3.fromRGB(232, 240, 240),
	paintPerFrame = 2,
	crackAlpha = { 0.85, 0.12 },
	crackWidth = { 1.8, 0.6 },
	ringAlpha = 0.5,
	ringWidth = 0.9,
	frostAlpha = 0.3,
	frostReach = 1.4,
	bruiseAlpha = 0.8,
	chips = 45,
	chipLength = { 0.02, 0.09 },
	chipAlpha = { 0.3, 0.65 },
	drawSlice = 0.002,
	blockPool = 192,
	solidPool = 96,
	retryAfter = 60,
	budgetRetry = 15,
	rebalanceEvery = 1,
	spareWalls = 240,
	bloodSweep = 0.25,
	bloodRange = 220,
	bloodDepth = 0.35,
}

Config.debris = {
	limit = 84,
	perEvent = 14,
	lifetime = 9,
	fade = 1.5,
	gravity = 70,
	thickness = { 0.04, 0.3 },
	size = { 0.12, 0.42 },
	speed = { 2, 9 },
	spin = { 3, 12 },
	spread = 0.55,
	backShare = 0.25,
	burstReach = 1,
	fallPieces = 28,
	fallPiece = 0.12,
	fallSize = { 0.14, 0.9 },
	fallSpin = { 1, 4 },
	fallDrift = { 0.2, 1 },
	fallOnward = 0.7,
	floorProbe = 60,
	visibility = 0.2,
	dustPerStud = 14,
	dustMax = 14,
	range = 220,
}

Config.audio = {
	group = "Impacts",
	voices = 2,
	rollOff = { 8, 260 },
	pitch = { 0.92, 1.1 },
	shatterArea = 1.2,
	settleGap = 0.3,
	chip = { ids = { "9114031849", "9114590645" }, volume = 0.45 },
	shatter = { ids = { "9114590269", "9116938119", "9114592867" }, volume = 0.7 },
	settle = { ids = { "9114601337", "9114601455" }, volume = 0.25 },
	thud = { ids = { "9113631722", "9113631914", "9113631898" }, volume = 0.5 },
}

return Config
