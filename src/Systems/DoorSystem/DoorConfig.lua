local Config = {}

Config.tag = "Door"
Config.classAttribute = "DoorClass"
Config.lockedAttribute = "DoorLocked"
Config.edgeAttribute = "DoorEdgeThickness"
Config.defaultClass = "Wooden"
Config.hingeName = "Hinge"
Config.constraintName = "DoorHinge"
Config.partnerName = "Partner"
Config.solidTag = "BulletStop"

Config.attributes = {
	owner = "DoorOwner",
	handTorque = "DoorHandTorque",
	impact = "DoorImpact",
}

-- Classes are written in real units. An 80 kg body weighs 12.6 here (R6 at default density) and a
-- stud is 0.33 m, the scale the movement speeds were set to.
Config.scale = {
	metresPerStud = 0.33,
	kilogramsPerUnit = 80 / 12.6,
}

Config.use = {
	keys = { Enum.KeyCode.F },
	priority = 94,
	reach = 4.5,
	probeRadius = 0.3,
}

-- The left hand meets a leaf the body walks into where the view looks `aimYaw` left and `aimPitch`
-- down, at least `leverage` of its width out from the hinge, and turns it to clear the torso's `front`
-- edge and the muzzle by `clearance` studs where they will be `lookahead` seconds on, holding it there.
-- `reach` is the arm's length from the shoulder pivot plus how far the shoulder can follow it; the hand
-- goes out to a leaf `engage` studs ahead and lets go past `letGo`.
-- Held on F the palm keeps its spot between `gripNear` and `gripFar` studs from the eye and within
-- `gripReach` of the shoulder, as far as the arm others see reaches with `protraction` and growing to
-- `maxLength`; a notch of the wheel swings the leaf `wheelTurn` degrees, and the hand takes up its spot
-- again once the leaf is within `wheelSettle` of it or `wheelTimeout` on.
Config.hand = {
	shoulder = Vector3.new(-1.5, 0.5, 0),
	height = 0.3,
	aimYaw = math.rad(14),
	aimPitch = math.rad(-16),
	edge = 0.25,
	front = {
		Vector3.new(-1, 0, -0.5),
		Vector3.new(0, 0, -0.5),
		Vector3.new(1, 0, -0.5),
	},
	clearance = 0.3,
	lookahead = 0.2,
	reach = 2,
	engage = 2.3,
	letGo = 3,
	touchSlack = 0.3,
	leverage = 0.35,
	across = 1.2,
	armLength = 2,
	pivotDepth = 0.5,
	protraction = 0.6,
	maxLength = 4.5,
	gain = 16,
	facing = 0.3,
	minPace = 0.1,
	passed = 0.25,
	idleRelease = 0.35,
	openLimit = 88,
	stopTime = 0.1,
	blendRate = 16,
	gripNear = 1,
	gripFar = 4,
	wheelTurn = 15,
	wheelSettle = 2,
	wheelTimeout = 1,
	gripGain = 10,
	gripSpin = 6,
	gripBreak = 2.5,
	gripReach = 3.6,
	gripSlack = 0.3,
	swingTo = 90,
	openFrom = 20,
	tapTurn = 6,
	swingTimeout = 1.5,
	aimSlack = 0.7,
	viewShoulder = Vector3.new(-1.1, -1.5, 0.5),
	viewLength = 3.5,
	sendEvery = 0.1,
	serverReach = 7,
}

-- What the touch button says it will do to the door in front of the player.
Config.texts = {
	open = "OPEN",
	close = "CLOSE",
}

-- Hinge limits come from sweeping a leaf shrunk by `inset` round the hinge until it meets the
-- level, then backing off `margin` degrees.
Config.sweep = {
	step = 3,
	limit = 120,
	margin = 3,
	inset = 0.15,
	grazeStep = 2,
	pad = 0.1,
}

-- A leaf belongs to the player whose hand is on it, or else the nearest one within `reach`, so their
-- own push, and a shot from across the room, moves it with no round trip. It stays theirs out to
-- `keep`, and further while it is still turning (`linger`), since a hand-over mid-swing freezes it for
-- the round trip. A leaf spinning past `maxSpin` rad/s or pulled `drift` studs off its hinge goes back
-- to the server and that player waits `ban` seconds.
Config.lease = {
	every = 0.1,
	reach = 25,
	keep = 30,
	linger = 40,
	resting = 0.05,
	maxSpin = 20,
	drift = 1,
	ban = 10,
}

-- Roller gates slide up by their `GateTravel` attribute at `GateSpeed` studs a second; F on the gate or
-- on a part tagged `buttonTag` (linked by an ObjectValue `link`) within `reach` of the head turns them.
Config.gate = {
	tag = "Gate",
	buttonTag = "GateButton",
	link = "Gate",
	travelAttribute = "GateTravel",
	speedAttribute = "GateSpeed",
	openAttribute = "GateOpen",
	moveSound = "Move",
	stopSound = "Stop",
	soundGroup = "Ambience",
	reach = 6,
	serverSlack = 2,
	defaultSpeed = 5,
	cooldown = 0.35,
}

-- `reference` is a 5.56 round's momentum in kg m/s, the unit of DamageConfig's caliber `push`. A real
-- round moves a 25 kg leaf a degree or two, which reads as the door ignoring the shot, so `scale`
-- buys the visible kick.
Config.impact = {
	reference = 3.7,
	scale = 5,
}

return Config
