local Config = {}

Config.url = "https://helmetcam.dev/mod"
Config.site = "helmetcam.dev"

-- The key the map server knows the game by lives in Creator Dashboard > Secrets. Studio has no secrets of the live
-- game, there both come from attributes of ServerStorage.
Config.secret = "MapServerKey"
Config.studioUrlAttribute = "MapServerUrl"
Config.studioKeyAttribute = "MapServerKey"

Config.codePattern = "^[2-9A-Z][2-9A-Z][2-9A-Z][2-9A-Z][2-9A-Z][2-9A-Z]$"
Config.attempts = 3
Config.retry = 2

-- Seconds of a frame that unpacking may take: a round goes on meanwhile.
Config.budget = 0.004

-- A map goes over the network in pieces: Roblox takes requests up to 999 KB. The map server cuts it the same way.
Config.partBytes = 700 * 1000
Config.partThreads = 4

-- Roblox lets players change a text that others read once a minute, or signs would be a chat of their own.
Config.signDelay = 60
Config.textThreads = 4
Config.textsShown = 20

-- Seconds between two loads of one player: the whole server shares one limit of HTTP requests a minute.
Config.askDelay = 2
Config.stepDelay = 0.15

-- Players' maps a server holds at once, the one being played included.
Config.kept = 3

Config.vote = {
	minPlayers = 2,
	modes = { "ffa", "tdm", "gungame" },
	delay = 30,
}

Config.store = "UserMaps"
Config.approvedKey = "approved"
Config.topic = "UserMaps"
Config.nameLength = 40
Config.reasonLength = 4

return Config
