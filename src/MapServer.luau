local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")
local StudioService = game:GetService("StudioService")

local Config = require(script.Parent.Systems.UserMapSystem.UserMapConfig)
local runWorkers = require(script.Parent.Systems.UserMapSystem.Workers)

local MapServer = {}

export type Answer = {
	code: string,
	version: number,
	status: string,
	reason: string,
	approvedVersion: number?,
	key: string?,
}

type Upload = {
	upload: string,
	parts: number,
	partBytes: number,
}

local KEYS_SETTING = "AuthorKeys"

local settings: Plugin

function MapServer.setup(plugin: Plugin)
	settings = plugin
end

local function site(): string
	return ServerStorage:GetAttribute(Config.studioUrlAttribute) or Config.url
end

-- The first upload answers with a key, later ones show it: that is how the server knows whose map it is. Every
-- Roblox account that uses this computer has its own, and a server on this computer knows nothing of the keys of the site.
local function keyName(): string
	return `{site()} {StudioService:GetUserId()}`
end

local function authorKey(): string?
	local keys = settings:GetSetting(KEYS_SETTING)

	return if type(keys) == "table" then keys[keyName()] else nil
end

local function keepKey(key: string)
	local keys = settings:GetSetting(KEYS_SETTING)
	if type(keys) ~= "table" then keys = {} end

	keys[keyName()] = key
	settings:SetSetting(KEYS_SETTING, keys)
end

local function request(method: string, path: string, body: string?): (any?, string?)
	local ok, answer = pcall(HttpService.RequestAsync, HttpService, {
		Url = `{site()}/api/{path}`,
		Method = method,
		Headers = {
			["X-Author-Key"] = authorKey(),
			["Content-Type"] = if body ~= nil then "application/octet-stream" else nil,
		},
		Body = body,
	})

	if not ok then return nil, `{Config.site} cannot be reached: {answer}` end

	local read, data = pcall(HttpService.JSONDecode, HttpService, answer.Body)
	if not read or type(data) ~= "table" then return nil, `{Config.site} answered with {answer.StatusCode}.` end
	if not answer.Success then return nil, if type(data.error) == "string" then data.error else `{Config.site} answered with {answer.StatusCode}.` end

	return data, nil
end

-- Roblox sends requests up to 999 KB, so a map goes in pieces.
local function sendFile(file: buffer, onProgress: (number) -> ()): (string?, string?)
	local size = buffer.len(file)
	local started: Upload?, err = request("POST", `uploads?size={size}`)
	if started == nil then return nil, err end

	local sent = 0

	local ok, problem = pcall(runWorkers, started.parts, Config.partThreads, function(number: number)
		local from = (number - 1) * started.partBytes
		local body = buffer.readstring(file, from, math.min(started.partBytes, size - from))
		local answer, refusal = request("POST", `uploads/{started.upload}/{number}`, body)
		if answer == nil then error(refusal, 0) end

		sent += #body
		onProgress(sent / size)
	end)

	return if ok then started.upload else nil, problem
end

function MapServer.upload(name: string, code: string?, file: buffer, onProgress: (number) -> ()): (Answer?, string?)
	local userId = StudioService:GetUserId()
	local ok, author = pcall(Players.GetNameFromUserIdAsync, Players, userId)
	if not ok then return nil, "Roblox does not say who is signed in to Studio, try again." end

	local sent, problem = sendFile(file, onProgress)
	if sent == nil then return nil, problem end

	local query = `maps?upload={sent}&name={HttpService:UrlEncode(name)}&author={HttpService:UrlEncode(author)}&authorId={userId}`
	if code ~= nil then query ..= `&code={code}` end

	local answer: Answer?, err = request("POST", query)
	if answer ~= nil and answer.key ~= nil then keepKey(answer.key) end

	return answer, err
end

function MapServer.status(code: string): (Answer?, string?)
	return request("GET", `maps/{code}`)
end

return MapServer
