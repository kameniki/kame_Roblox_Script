-- owner skybox (no GUI)
-- Heartbeatで常にownerスカイボックスを適用し続ける。
-- queue_on_teleportで別サーバーに移動しても自動で再実行される。

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local LOADSTRING = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/kameniki/kame_Roblox_Script/refs/heads/main/owner_skybox.lua"))()'

-- テレポート先でも適用されるようキューに入れる
pcall(function()
	local queue = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
	if queue and not getgenv().__OwnerSkyboxQueued then
		getgenv().__OwnerSkyboxQueued = true
		queue(LOADSTRING)
	end
end)

-- ownerスカイボックスの6面 (kameniki.github.io)
local FACES = {
	SkyboxBk = "back.png",
	SkyboxFt = "front.png",
	SkyboxLf = "left.png",
	SkyboxRt = "right.png",
	SkyboxUp = "up.png",
	SkyboxDn = "down.png",
}
local BASE = "https://kameniki.github.io/"

-- 画像をダウンロードしてgetcustomassetで使える形にする (失敗したらURLをそのまま使う)
local function resolveFace(fileName)
	local url = BASE .. fileName
	local ok, content = pcall(function()
		return game:HttpGet(url)
	end)
	if ok and content and #content > 0 and writefile and getcustomasset then
		local folder = "OwnerSkybox"
		pcall(function()
			if isfolder and makefolder and not isfolder(folder) then
				makefolder(folder)
			end
		end)
		local path = folder .. "/" .. fileName
		local wrote = pcall(writefile, path, content)
		if wrote then
			local got, asset = pcall(getcustomasset, path)
			if got and asset then
				return asset
			end
		end
	end
	return url
end

local faceAssets = {}
for prop, fileName in FACES do
	faceAssets[prop] = resolveFace(fileName)
end

local function applySkybox()
	local sky = Lighting:FindFirstChild("OwnerSkybox")
	if not sky or not sky:IsA("Sky") then
		if sky then
			sky:Destroy()
		end
		sky = Instance.new("Sky")
		sky.Name = "OwnerSkybox"
		sky.Parent = Lighting
	end
	-- 他のSkyが割り込んでいたら消す
	for _, obj in Lighting:GetChildren() do
		if obj:IsA("Sky") and obj ~= sky then
			obj:Destroy()
		end
	end
	for prop, asset in faceAssets do
		if sky[prop] ~= asset then
			sky[prop] = asset
		end
	end
	if sky.StarCount ~= 0 then
		sky.StarCount = 0
	end
	if sky.SunAngularSize ~= 0 then
		sky.SunAngularSize = 0
	end
	if sky.MoonAngularSize ~= 0 then
		sky.MoonAngularSize = 0
	end
end

applySkybox()

-- Heartbeatで常時適用 (ゲーム側に上書きされても戻す)
if getgenv().__OwnerSkyboxConn then
	pcall(function()
		getgenv().__OwnerSkyboxConn:Disconnect()
	end)
end
getgenv().__OwnerSkyboxConn = RunService.Heartbeat:Connect(applySkybox)

print("[OwnerSkybox] applied")

-- ===== !ping / ping でPing通知 =====
local TextChatService = game:GetService("TextChatService")
local StarterGui = game:GetService("StarterGui")
local Stats = game:GetService("Stats")

local function notifyPing(result)
	local bindable = Instance.new("BindableFunction")
	bindable.OnInvoke = function(button)
		if button == "チャットに送信" then
			local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
			if channel then
				pcall(function()
					channel:SendAsync(result)
				end)
			end
		elseif button == "コピー" then
			if setclipboard then
				pcall(setclipboard, result)
			end
		end
		bindable:Destroy()
	end
	StarterGui:SetCore("SendNotification", {
		Title = "Ping",
		Text = "Ping: " .. result .. "\nどうする？",
		Duration = 5,
		Button1 = "チャットに送信",
		Button2 = "コピー",
		Callback = bindable,
	})
end

if getgenv().__OwnerSkyboxPingConn then
	pcall(function()
		getgenv().__OwnerSkyboxPingConn:Disconnect()
	end)
end
getgenv().__OwnerSkyboxPingConn = TextChatService.MessageReceived:Connect(function(message)
	local command = message.Text:lower()
	if command ~= "!ping" and command ~= "ping" then
		return
	end
	local ok, pingText = pcall(function()
		return Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
	end)
	if not ok or not pingText then
		return
	end
	local ping = tonumber(pingText:match("[%d%.]+"))
	if not ping then
		return
	end
	notifyPing(tostring(math.round(ping)) .. " ms")
end)
