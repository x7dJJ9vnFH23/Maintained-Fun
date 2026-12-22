local Players = game:GetService("Players")
local LoaderData = loadstring(game:HttpGet("https://raw.githubusercontent.com/x7dJJ9vnFH23/Maintained-Fun/refs/heads/main/FUNC/Loaders/LoaderData.luau", true))()

local games = type(LoaderData) == "table" and LoaderData.Games or LoaderData
local entry = type(games) == "table" and (games[game.PlaceId] or games[game.GameId])
local scriptId = type(entry) == "table" and entry[1] or entry

if type(scriptId) ~= "string" then
	game.Players.LocalPlayer:Kick("Game not supported!")
	return
end

local GET_KEY_URL = "https://luaprot.net/ad/bd36fa73"

local KeySystem = loadstring(game:HttpGet("https://raw.githubusercontent.com/memejames/GEEEEEEEEEEEEEEE/main/GUI.lua"))()
local sdk = loadstring(game:HttpGet("https://sdk.luaprot.net/"))()
sdk.scriptId = scriptId

KeySystem:Show({
	ServiceID = "Purge",
	Version = "1.2.5",
	FolderName = "PurgeHub",
})

KeySystem:Discord({
	Title = "Join Discord",
	Callback = function()
		if setclipboard then
			setclipboard("https://discord.gg/pEzmU5Argx")
		end
		if type(request) == "function" then
			pcall(request, {
				Url = "http://127.0.0.1:6463/rpc?v=1",
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = '{"url":"https://discord.gg/pEzmU5Argx"}',
			})
		end
	end,
})

KeySystem:GetKey({
	Title = "Get Key",
	Callback = function()
		if setclipboard then
			setclipboard(GET_KEY_URL)
		end
	end,
})

KeySystem:Input({
	Title = "Enter Key...",
	Callback = function(Value)
		getgenv().input = Value
	end,
})

local isChecking = false

local function ValidateKey(key)
	if isChecking then return end
	key = tostring(key or ""):gsub("%s+", "")
	if #key == 0 then
		warn("Please enter a key first!")
		return
	end

	isChecking = true
	local ok, result = pcall(function()
		return sdk:checkKey(key)
	end)

	if ok and result and result.status == "VALID" then
		KeySystem:SuccessGui()
		task.spawn(function()
			task.wait(1)
			getgenv().script_key = key
			script_key = key
			sdk:loadScript()
		end)
		return true
	else
		warn((ok and result and result.message) or "Invalid or Wrong!")
		isChecking = false
		return false
	end
end

KeySystem:Validate({
	Title = "Validate",
	Callback = function()
		if ValidateKey(getgenv().input) and writefile then
			writefile("PurgeKey.bruh", getgenv().input)
		end
	end,
})

if isfile and readfile and writefile then
	if isfile("PurgeKey.bruh") then
		local key = readfile("PurgeKey.bruh")
		key = key:gsub("%s+", "") or ""
		if #key == 0 or not ValidateKey(key) then
			writefile("PurgeKey.bruh", "")
		end
	end
end
