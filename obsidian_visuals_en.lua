-- Visuals (Obsidian UI) -- English version
-- Derived from hit_kill_sound_player_obsidian_v4_en.lua at the user's request:
--   - Removed the library watermark (the FPS / Ping overlay from SetupWatermark, and its UI Settings group).
--   - Removed the hit / kill sound player entirely (Sounds tab, the 126 presets, and the .son auto-merge).
--   - Added a ForceField Material toggle (Visuals tab, Screen & Appearance): sets every BasePart of
--     your character to Enum.Material.ForceField and hooks DescendantAdded / CharacterAdded, following
--     the snippet shared by the user. Turning it off restores each part's original material.
-- Kept as-is: the Visuals features from upload.txt (Halo / Angel Wings / Trail / Turtle_Sense on-screen
-- text / Rotating Crosshair / Arcade Font / Headless + Horns / Gloss) and turtlemusic playback.
-- The horns are selectable in a dropdown: Frozen Horns (74891470), Poisoned Horns of the
-- Toxic Wasteland (1744060292), Fiery Horns of the Netherworld (215718515).
-- Contains no cheat features; everything here is a local visual effect.
-- Usage: Run as a LocalScript. The Obsidian menu opens/closes with RightShift.
-- Note: Not tested inside Roblox. Structure checked only.
-- The sound-player versions remain as hit_kill_sound_player_obsidian_v4.lua / hit_kill_sound_player_obsidian_v4_en.lua.

local repo = "https://raw.githubusercontent.com/Ali-lov3/Obsidian-UiLibs/refs/heads/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

local Options = Library.Options
local Toggles = Library.Toggles

Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer


local VisualsAPI = {}

----------------------------------------------------------------
-- Obsidian UI
----------------------------------------------------------------
local Window = Library:CreateWindow({
	Title = "Visuals",
	Footer = "Visuals + ForceField Material",
	Icon = 76562005298017,
	AutoShow = true,
	NotifySide = "Right",
	ShowCustomCursor = true,
})

local Tabs = {
	Visuals = Window:AddTab("Visuals", "sparkles"),
	["UI Settings"] = Window:AddTab("UI Settings", "settings"),
}


Library:OnUnload(function()
	if VisualsAPI.Cleanup then
		VisualsAPI.Cleanup()
	end
	print("Unloaded!")
end)

----------------------------------------------------------------
-- UI Settings (same layout as the sample)
----------------------------------------------------------------
local MenuGroup = Tabs["UI Settings"]:AddLeftGroupbox("Menu", "wrench")

MenuGroup:AddToggle("KeybindMenuOpen", {
	Default = Library.KeybindFrame.Visible,
	Text = "Open Keybind Menu",
	Callback = function(value)
		Library.KeybindFrame.Visible = value
	end,
})

MenuGroup:AddToggle("ShowCustomCursor", {
	Text = "Custom Cursor",
	Default = true,
	Callback = function(Value)
		Library.ShowCustomCursor = Value
	end,
})

MenuGroup:AddDropdown("NotificationSide", {
	Values = { "Left", "Right" },
	Default = "Right",
	Text = "Notification Side",
	Callback = function(Value)
		Library:SetNotifySide(Value)
	end,
})

MenuGroup:AddDropdown("DPIDropdown", {
	Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
	Default = "100%",
	Text = "DPI Scale",
	Callback = function(Value)
		Value = Value:gsub("%%", "")
		Library:SetDPIScale(tonumber(Value))
	end,
})

MenuGroup:AddSlider("UICornerSlider", {
	Text = "Corner Radius",
	Default = Library.CornerRadius,
	Min = 0,
	Max = 20,
	Rounding = 0,
	Callback = function(value)
		Window:SetCornerRadius(value)
	end,
})

MenuGroup:AddDivider()

MenuGroup:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
	Default = "RightShift",
	NoUI = true,
	Text = "Menu keybind",
})

MenuGroup:AddButton("Unload", function()
	Library:Unload()
end)

Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })

ThemeManager:SetFolder("ObsidianVisuals")
SaveManager:SetFolder("ObsidianVisuals/specific-game")
SaveManager:SetSubFolder("specific-place")

SaveManager:BuildConfigSection(Tabs["UI Settings"])
ThemeManager:ApplyToTab(Tabs["UI Settings"])

SaveManager:LoadAutoloadConfig()

local BlackWhite = {
	BackgroundColor = Color3.fromRGB(8, 8, 8),
	MainColor = Color3.fromRGB(18, 18, 18),
	AccentColor = Color3.fromRGB(255, 255, 255),
	OutlineColor = Color3.fromRGB(55, 55, 55),
	FontColor = Color3.fromRGB(245, 245, 245),
	FontFace = Enum.Font.GothamBold,
}

Window:SetTheme(BlackWhite)
Window:SetCornerRadius(14)

print("[ObsidianVisuals] loaded")

-- Visuals are initialized after the whole UI has been built.
-- Wrapped in pcall so the UI itself survives even if this fails.
local visualsOk, visualsErr = pcall(function()
----------------------------------------------------------------
-- Visuals / Music (features from upload.txt)
-- Halo, Angel Wings, Trail, Turtle_Sense text, Rotating Crosshair, Arcade Font,
-- Headless + Frozen Horns, Gloss, and turtlemusic playback. Everything is toggleable.
----------------------------------------------------------------
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local workspace_ = workspace

local function tg(idx)
	local t = Toggles[idx]
	return t and t.Value or false
end
local function op(idx)
	local o = Options[idx]
	return o and o.Value or nil
end

local vState = {
	hue = 0,
	connections = {},
	fontConn = nil,
	glossConn = nil,
	headlessConn = nil,
	oldSpecular = nil,
}

local function getCharParts()
	local character = LocalPlayer.Character
	if character
		and character:FindFirstChild("HumanoidRootPart")
		and character:FindFirstChild("Head")
		and character:FindFirstChild("Humanoid")
	then
		return character, character.Head, character.HumanoidRootPart
	end
	return nil, nil, nil
end

-- ===== Halo =====
local haloFolder = Instance.new("Folder")
haloFolder.Name = "HKVisualsHalo"
haloFolder.Parent = workspace_

local haloPart = Instance.new("Part")
haloPart.Name = "HaloPart"
haloPart.Size = Vector3.new(2, 1, 1)
haloPart.Material = Enum.Material.ForceField
haloPart.Anchored = true
haloPart.CanCollide = false
haloPart.Transparency = 1
haloPart.Parent = haloFolder

local haloAttachment = Instance.new("Attachment")
haloAttachment.CFrame = CFrame.new(
	-0.25, 0.93, 0.25,
	0.4689, -0.2499, -0.8471,
	-0.1171, 0.933, -0.3401,
	0.8754, 0.2587, 0.4082
)
haloAttachment.Visible = false
haloAttachment.Parent = haloPart

local function newHaloRing(size, name)
	local pe = Instance.new("ParticleEmitter")
	pe.Name = name
	pe.Texture = "rbxassetid://8819682608"
	pe.Rate = 7
	pe.Lifetime = NumberRange.new(1, 1)
	pe.Speed = NumberRange.new(0.001, 0.001)
	pe.RotSpeed = NumberRange.new(-400, 400)
	pe.Rotation = NumberRange.new(0, 360)
	pe.Size = size
	pe.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 0),
		NumberSequenceKeypoint.new(0.8, 0),
		NumberSequenceKeypoint.new(1, 1),
	})
	pe.Color = ColorSequence.new(Color3.fromRGB(133, 220, 255))
	pe.LightEmission = 1
	pe.Brightness = 2
	pe.SpreadAngle = Vector2.new(5, 5)
	pe.LockedToPart = true
	pe.Shape = Enum.ParticleEmitterShape.Box
	pe.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	pe.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
	pe.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
	pe.Parent = haloAttachment
	return pe
end

local haloRings = {
	newHaloRing(NumberSequence.new({
		NumberSequenceKeypoint.new(0, 2.5),
		NumberSequenceKeypoint.new(1, 3),
	}), "Ring1"),
	newHaloRing(NumberSequence.new({
		NumberSequenceKeypoint.new(0, 2),
		NumberSequenceKeypoint.new(1, 3),
	}), "Ring2"),
}

-- ===== Angel Wings =====
local angelFolder = Instance.new("Folder")
angelFolder.Name = "HKVisualsAngelWings"
angelFolder.Parent = workspace_

local angelPart = Instance.new("Part")
angelPart.Name = "AngelRoot"
angelPart.Size = Vector3.new(2, 2, 1)
angelPart.Material = Enum.Material.ForceField
angelPart.Anchored = true
angelPart.CanCollide = false
angelPart.Transparency = 1
angelPart.Parent = angelFolder

local attL = Instance.new("Attachment")
attL.CFrame = CFrame.new(-1.012, 0.5, 0.852) * CFrame.Angles(0, 0.26179938779914941, 0)
attL.Parent = angelPart

local attR = Instance.new("Attachment")
attR.CFrame = CFrame.new(1.167, 0.5, 0.852) * CFrame.Angles(0, -0.26179938779914941, 0)
attR.Parent = angelPart

local attCenter = Instance.new("Attachment")
attCenter.CFrame = CFrame.new(0, 0.3, 0)
attCenter.Parent = angelPart

local function mkWingParticle(parent, emissionDirection)
	local pe = Instance.new("ParticleEmitter")
	pe.Texture = "http://www.roblox.com/asset/?id=13267054240"
	pe.Rate = 4
	pe.Lifetime = NumberRange.new(1, 1)
	pe.Speed = NumberRange.new(0.05, 0.05)
	pe.RotSpeed = NumberRange.new(0, 0)
	pe.Rotation = NumberRange.new(-15, -15)
	pe.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 2.75),
		NumberSequenceKeypoint.new(1, 3.5),
	})
	pe.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.944),
		NumberSequenceKeypoint.new(0.2, 0),
		NumberSequenceKeypoint.new(0.8, 0),
		NumberSequenceKeypoint.new(1, 1),
	})
	pe.Color = ColorSequence.new(Color3.fromRGB(133, 220, 255))
	pe.LightEmission = 1
	pe.Brightness = 1
	pe.LockedToPart = true
	pe.Shape = Enum.ParticleEmitterShape.Box
	pe.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	pe.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
	pe.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
	pe.EmissionDirection = emissionDirection
	pe.SpreadAngle = Vector2.new(0, 0)
	pe.VelocitySpread = 0
	pe.Parent = parent
	return pe
end

local function mkAmbientParticle(parent)
	local pe = Instance.new("ParticleEmitter")
	pe.Texture = "rbxassetid://11402221943"
	pe.Rate = 5
	pe.Lifetime = NumberRange.new(2, 2)
	pe.Speed = NumberRange.new(0.5, 0.5)
	pe.RotSpeed = NumberRange.new(0, 0)
	pe.Rotation = NumberRange.new(0, 360)
	pe.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 3),
		NumberSequenceKeypoint.new(1, 4),
	})
	pe.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.3),
		NumberSequenceKeypoint.new(1, 1),
	})
	pe.Color = ColorSequence.new(Color3.fromRGB(133, 220, 255))
	pe.LightEmission = 1
	pe.Brightness = 2
	pe.LockedToPart = true
	pe.Shape = Enum.ParticleEmitterShape.Box
	pe.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
	pe.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
	pe.Orientation = Enum.ParticleOrientation.FacingCamera
	pe.EmissionDirection = Enum.NormalId.Top
	pe.SpreadAngle = Vector2.new(180, 180)
	pe.VelocitySpread = 180
	pe.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
	pe.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
	pe.Parent = parent
	return pe
end

local wingParticles = {
	mkWingParticle(attL, Enum.NormalId.Back),
	mkWingParticle(attR, Enum.NormalId.Front),
}
local angelAmbient = mkAmbientParticle(attCenter)
local angelList = { wingParticles[1], wingParticles[2], angelAmbient }

-- ===== Trail =====
local trailFolder = Instance.new("Folder")
trailFolder.Name = "HKVisualsTrail"
trailFolder.Parent = workspace_

local trailRoot = Instance.new("Part")
trailRoot.Name = "TrailRoot"
trailRoot.Size = Vector3.new(0.1, 0.1, 0.1)
trailRoot.Transparency = 1
trailRoot.Anchored = true
trailRoot.CanCollide = false
trailRoot.Massless = true
trailRoot.Parent = trailFolder

local trailAtt0 = Instance.new("Attachment")
trailAtt0.Position = Vector3.new(0, 0.5, 0)
trailAtt0.Parent = trailRoot

local trailAtt1 = Instance.new("Attachment")
trailAtt1.Position = Vector3.new(0, -0.5, 0)
trailAtt1.Parent = trailRoot

local trail = Instance.new("Trail")
trail.Attachment0 = trailAtt0
trail.Attachment1 = trailAtt1
trail.Lifetime = 0.4
trail.MinLength = 0.01
trail.FaceCamera = true
trail.LightEmission = 1
trail.LightInfluence = 0
trail.Brightness = 2
trail.WidthScale = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.4, 0.6),
	NumberSequenceKeypoint.new(0.7, 0.25),
	NumberSequenceKeypoint.new(1, 0),
})
trail.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.5, 0.1),
	NumberSequenceKeypoint.new(0.8, 0.5),
	NumberSequenceKeypoint.new(1, 1),
})
trail.Color = ColorSequence.new(Color3.fromRGB(133, 220, 255))
trail.Parent = trailRoot

-- ===== Turtle_Sense Text =====
local wmGui = Instance.new("ScreenGui")
wmGui.Name = "HKVisualsWatermark"
wmGui.ResetOnSpawn = false
wmGui.IgnoreGuiInset = true
wmGui.DisplayOrder = 999
wmGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local wmLabel = Instance.new("TextLabel")
wmLabel.Name = "Turtle_Sense"
wmLabel.AnchorPoint = Vector2.new(0.5, 0.5)
wmLabel.Position = UDim2.new(0.5, 0, 0.6, 0)
wmLabel.Size = UDim2.new(0, 200, 0, 30)
wmLabel.BackgroundTransparency = 1
wmLabel.Text = "Turtle_Sense"
wmLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
wmLabel.TextStrokeTransparency = 0
wmLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
wmLabel.TextScaled = false
wmLabel.TextSize = 20
wmLabel.Font = Enum.Font.Arcade
wmLabel.Parent = wmGui

-- ===== Rotating Crosshair =====
local crossGui = Instance.new("ScreenGui")
crossGui.Name = "HKVisualsCrosshair"
crossGui.ResetOnSpawn = false
crossGui.IgnoreGuiInset = true
crossGui.DisplayOrder = 1000
crossGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local crossFrame = Instance.new("Frame")
crossFrame.Name = "CrossContainer"
crossFrame.AnchorPoint = Vector2.new(0.5, 0.5)
crossFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
crossFrame.Size = UDim2.new(0, 0, 0, 0)
crossFrame.BackgroundTransparency = 1
crossFrame.Parent = crossGui

local CROSS_GAP = 12
local CROSS_LEN = 18
local CROSS_THICK = 3
local crossBars = {}
for i = 1, 4 do
	local bar = Instance.new("Frame")
	bar.Name = "Bar" .. i
	bar.AnchorPoint = Vector2.new(0.5, 0.5)
	bar.BorderSizePixel = 0
	bar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	bar.Parent = crossFrame
	crossBars[i] = bar
end

local crossAngle = 0
local function layoutCross(rotationRad, color)
	for i, bar in ipairs(crossBars) do
		local angle = rotationRad + (i - 1) * (math.pi / 2)
		local dist = CROSS_GAP + CROSS_LEN / 2
		bar.Position = UDim2.new(0, math.cos(angle) * dist, 0, math.sin(angle) * dist)
		bar.Size = UDim2.new(0, CROSS_LEN, 0, CROSS_THICK)
		bar.Rotation = math.deg(angle)
		bar.BackgroundColor3 = color
	end
end

-- ===== Arcade Font (all UI text) =====
local function applyArcadeFont(on)
	if on then
		if vState.fontConn then return end
		local function applyFont(obj)
			if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then
				return
			end
			local parent = obj.Parent
			while parent do
				if parent:IsA("ImageLabel") or parent:IsA("ImageButton") then
					return
				end
				parent = parent.Parent
			end
			obj.Font = Enum.Font.Arcade
		end
		for _, obj in ipairs(game:GetDescendants()) do
			applyFont(obj)
		end
		vState.fontConn = game.DescendantAdded:Connect(applyFont)
		print("[HitKillSoundPlayer] Arcade font applied")
	else
		if vState.fontConn then
			vState.fontConn:Disconnect()
			vState.fontConn = nil
		end
		print("[HitKillSoundPlayer] Stopped following new UI for the Arcade font (already-applied text resets on rejoin)")
	end
end

-- ===== Headless + Horns =====
local HORNS = {
	["Frozen Horns"] = 74891470,
	["Poisoned Horns of the Toxic Wasteland"] = 1744060292,
	["Fiery Horns of the Netherworld"] = 215718515,
}
local function currentHornsId()
	local name = op("HornsDropdown")
	return HORNS[name] or HORNS["Frozen Horns"]
end
local function equipHorns(character)
	local head = character:WaitForChild("Head", 10)
	if not head then return end

	head.Transparency = 1
	head.LocalTransparencyModifier = 1
	for _, obj in ipairs(head:GetDescendants()) do
		if obj:IsA("Decal") or obj:IsA("Texture") then
			obj.Transparency = 1
		end
	end

	local old = character:FindFirstChild("FrozenHorns_Local")
	if old then old:Destroy() end

	local success, objects = pcall(function()
		return game:GetObjects("rbxassetid://" .. currentHornsId())
	end)
	if not success or not objects or not objects[1] then
		warn("[ObsidianVisuals] Could not load the selected horns")
		return
	end

	local asset = objects[1]
	local accessory = asset:IsA("Accessory") and asset or asset:FindFirstChildWhichIsA("Accessory", true)
	if not accessory then
		asset:Destroy()
		return
	end
	local handle = accessory:FindFirstChild("Handle")
	if not handle or not handle:IsA("BasePart") then
		asset:Destroy()
		return
	end

	accessory.Name = "FrozenHorns_Local"
	accessory.Parent = character

	for _, obj in ipairs(handle:GetChildren()) do
		if obj:IsA("Weld") or obj:IsA("WeldConstraint") or obj:IsA("Motor6D") then
			obj:Destroy()
		end
	end

	handle.Anchored = false
	handle.CanCollide = false
	handle.Massless = true
	handle.CFrame = head.CFrame * CFrame.new(0, 1.2, 0)

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = head
	weld.Part1 = handle
	weld.Parent = handle
end

local function removeHorns(character)
	if not character then return end
	local old = character:FindFirstChild("FrozenHorns_Local")
	if old then old:Destroy() end
	local head = character:FindFirstChild("Head")
	if head then
		head.Transparency = 0
		head.LocalTransparencyModifier = 0
		for _, obj in ipairs(head:GetDescendants()) do
			if obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 0
			end
		end
	end
end

local function setHeadless(on)
	if on then
		if LocalPlayer.Character then
			task.spawn(equipHorns, LocalPlayer.Character)
		end
		if not vState.headlessConn then
			vState.headlessConn = LocalPlayer.CharacterAdded:Connect(function(character)
				task.wait(0.5)
				if tg("HeadlessToggle") then
					equipHorns(character)
				end
			end)
		end
	else
		if vState.headlessConn then
			vState.headlessConn:Disconnect()
			vState.headlessConn = nil
		end
		removeHorns(LocalPlayer.Character)
	end
end

-- ===== Gloss (Reflectance) =====
local function setGloss(on)
	if on then
		if vState.glossConn then return end
		vState.oldSpecular = Lighting.EnvironmentSpecularScale
		Lighting.EnvironmentSpecularScale = 1
		local function apply(obj)
			if obj:IsA("BasePart") then
				obj.Reflectance = 1
			end
		end
		for _, obj in ipairs(workspace_:GetDescendants()) do
			apply(obj)
		end
		vState.glossConn = workspace_.DescendantAdded:Connect(apply)
	else
		if vState.glossConn then
			vState.glossConn:Disconnect()
			vState.glossConn = nil
		end
		if vState.oldSpecular ~= nil then
			Lighting.EnvironmentSpecularScale = vState.oldSpecular
			vState.oldSpecular = nil
		end
		for _, obj in ipairs(workspace_:GetDescendants()) do
			if obj:IsA("BasePart") then
				obj.Reflectance = 0
			end
		end
	end
end

-- ===== turtlemusic Playback =====
local music = {
	playing = false,
	playlist = {},
	index = 0,
	sound = nil,
	volume = 1,
}

-- ===== ForceField Material (whole character) =====
local ffOriginals = setmetatable({}, { __mode = "k" })
local ffDescConn = nil
local ffCharConn = nil

local function ffApplyPart(obj)
	if obj:IsA("BasePart") then
		if ffOriginals[obj] == nil then
			ffOriginals[obj] = obj.Material
		end
		obj.Material = Enum.Material.ForceField
	end
end

local function setForceField(on)
	if on then
		local function hookCharacter(character)
			for _, obj in ipairs(character:GetDescendants()) do
				ffApplyPart(obj)
			end
			if ffDescConn then
				ffDescConn:Disconnect()
			end
			ffDescConn = character.DescendantAdded:Connect(ffApplyPart)
		end
		if LocalPlayer.Character then
			hookCharacter(LocalPlayer.Character)
		end
		if not ffCharConn then
			ffCharConn = LocalPlayer.CharacterAdded:Connect(function(character)
				character:WaitForChild("HumanoidRootPart")
				hookCharacter(character)
			end)
		end
	else
		if ffDescConn then
			ffDescConn:Disconnect()
			ffDescConn = nil
		end
		if ffCharConn then
			ffCharConn:Disconnect()
			ffCharConn = nil
		end
		for part, material in pairs(ffOriginals) do
			if part and part.Parent then
				part.Material = material
			end
		end
		ffOriginals = setmetatable({}, { __mode = "k" })
	end
end

-- ===== Resolution Stretch (camera Y scale, from the snippet shared by the user) =====
local resConn = nil

local function setResStretch(on)
	if on then
		if resConn then
			resConn:Disconnect()
		end
		resConn = RunService.RenderStepped:Connect(function()
			local camera = workspace_.CurrentCamera
			if camera then
				local scale = op("ResStretchScale") or 0.65
				camera.CFrame = camera.CFrame * CFrame.new(
					0, 0, 0,
					1, 0, 0,
					0, scale, 0,
					0, 0, 1
				)
			end
		end)
	else
		if resConn then
			resConn:Disconnect()
			resConn = nil
		end
	end
end

-- ===== Brainrot Followers (3 dummies that follow you and copy your animations) =====
local AssetService = game:GetService("AssetService")

local FOLLOWER_BUNDLES = {
	{ Name = "SahurDummy", Id = 144713363604198, Offset = CFrame.new(3, 0, 0) },
	{ Name = "PatapimDummy", Id = 108321067027541, Offset = CFrame.new(-3, 0, 0) },
	{ Name = "Brainrot67Dummy", Id = 189020661701506, Offset = CFrame.new(0, 0, 4) },
}

local FOLLOWER_UPDATE_RATE = 1 / 30

local FollowerDummies = {}
local FollowerConnections = {}
local FollowerSyncedTracks = {}
local followerCharConn = nil

local function followerCleanup()
	for _, connection in ipairs(FollowerConnections) do
		connection:Disconnect()
	end
	table.clear(FollowerConnections)

	for _, data in pairs(FollowerDummies) do
		if data.Model then
			data.Model:Destroy()
		end
	end

	for _, tracks in pairs(FollowerSyncedTracks) do
		for _, track in pairs(tracks) do
			pcall(function()
				track:Stop(0)
				track:Destroy()
			end)
		end
	end

	table.clear(FollowerDummies)
	table.clear(FollowerSyncedTracks)
end

-- Bundle -> HumanoidDescription
local function getBundleDescription(bundleId)
	local details = AssetService:GetBundleDetailsAsync(bundleId)
	local desc = Instance.new("HumanoidDescription")

	local bodyParts = {
		Head = "Head",
		DynamicHead = "Head",
		Torso = "Torso",
		LeftArm = "LeftArm",
		RightArm = "RightArm",
		LeftLeg = "LeftLeg",
		RightLeg = "RightLeg",
		Face = "Face",
	}

	local accessories = {
		Hat = "HatAccessory",
		HairAccessory = "HairAccessory",
		FaceAccessory = "FaceAccessory",
		NeckAccessory = "NeckAccessory",
		ShoulderAccessory = "ShouldersAccessory",
		FrontAccessory = "FrontAccessory",
		BackAccessory = "BackAccessory",
		WaistAccessory = "WaistAccessory",
	}

	for _, item in ipairs(details.Items) do
		if item.Type == "Asset" then
			local assetType = item.AssetType
			local assetId = tostring(item.Id)

			if bodyParts[assetType] then
				desc[bodyParts[assetType]] = tonumber(assetId)
			elseif accessories[assetType] then
				local property = accessories[assetType]
				local current = desc[property]

				desc[property] = current == ""
					and assetId
					or current .. "," .. assetId
			end
		end
	end

	return desc
end

-- Create R15 dummy
local function createFollowerDummy(bundle)
	local desc = getBundleDescription(bundle.Id)

	local model = Players:CreateHumanoidModelFromDescriptionAsync(
		desc,
		Enum.HumanoidRigType.R15
	)

	desc:Destroy()

	model.Name = bundle.Name

	local humanoid = model:FindFirstChildOfClass("Humanoid")
	local root = model:FindFirstChild("HumanoidRootPart")

	assert(humanoid and root, "Invalid dummy rig")

	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	humanoid.BreakJointsOnDeath = false

	for _, obj in ipairs(model:GetDescendants()) do
		if obj:IsA("BasePart") then
			obj.CanCollide = false
			obj.CanTouch = false
			obj.CanQuery = false
			obj.Massless = true
		end
	end

	model.Parent = workspace

	local animator = humanoid:FindFirstChildOfClass("Animator")

	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = humanoid
	end

	return {
		Model = model,
		Animator = animator,
		Offset = bundle.Offset,
	}
end

-- Synchronize animations
local function syncFollowerAnimations(sourceHumanoid, data)
	local sourceAnimator = sourceHumanoid:FindFirstChildOfClass("Animator")

	if not sourceAnimator or not data.Animator then
		return
	end

	local active = {}
	local tracks = FollowerSyncedTracks[data]

	if not tracks then
		tracks = {}
		FollowerSyncedTracks[data] = tracks
	end

	for _, sourceTrack in ipairs(sourceAnimator:GetPlayingAnimationTracks()) do
		local animation = sourceTrack.Animation

		if animation and animation.AnimationId ~= "" then
			active[sourceTrack] = true

			local targetTrack = tracks[sourceTrack]

			if not targetTrack then
				local newAnimation = Instance.new("Animation")
				newAnimation.AnimationId = animation.AnimationId

				local success, result = pcall(function()
					return data.Animator:LoadAnimation(newAnimation)
				end)

				newAnimation:Destroy()

				if success then
					targetTrack = result
					tracks[sourceTrack] = targetTrack

					targetTrack:Play(
						0.1,
						sourceTrack.WeightCurrent,
						sourceTrack.Speed
					)
				end
			end

			if targetTrack then
				targetTrack:AdjustSpeed(sourceTrack.Speed)
				targetTrack:AdjustWeight(sourceTrack.WeightCurrent, 0.05)

				if math.abs(targetTrack.TimePosition - sourceTrack.TimePosition) > 0.15 then
					pcall(function()
						targetTrack.TimePosition = sourceTrack.TimePosition
					end)
				end
			end
		end
	end

	-- Stop animations that are no longer playing
	for sourceTrack, targetTrack in pairs(tracks) do
		if not active[sourceTrack] then
			pcall(function()
				targetTrack:Stop(0.15)
				targetTrack:Destroy()
			end)

			tracks[sourceTrack] = nil
		end
	end
end

-- Character initialization
local function startFollowers(character)
	followerCleanup()

	local humanoid = character:WaitForChild("Humanoid")
	local root = character:WaitForChild("HumanoidRootPart")

	-- Create all three characters
	for _, bundle in ipairs(FOLLOWER_BUNDLES) do
		local success, result = pcall(function()
			return createFollowerDummy(bundle)
		end)

		if success then
			FollowerDummies[bundle.Name] = result
			print("[Follower] Created:", bundle.Name)
		else
			warn("[Follower] Creation failed:", bundle.Name, result)
		end
	end

	local elapsed = 0

	table.insert(
		FollowerConnections,
		RunService.Heartbeat:Connect(function(dt)
			if not character.Parent or humanoid.Health <= 0 then
				followerCleanup()
				return
			end

			-- Follow player
			for _, data in pairs(FollowerDummies) do
				if data.Model and data.Model.Parent then
					data.Model:PivotTo(root.CFrame * data.Offset)
				end
			end

			-- Animation synchronization
			elapsed += dt

			if elapsed >= FOLLOWER_UPDATE_RATE then
				elapsed = 0

				for _, data in pairs(FollowerDummies) do
					syncFollowerAnimations(humanoid, data)
				end
			end
		end)
	)

	print("[Follower] All three characters initialized!")
end

local function setFollowers(on)
	if on then
		if LocalPlayer.Character then
			task.spawn(startFollowers, LocalPlayer.Character)
		end
		if not followerCharConn then
			followerCharConn = LocalPlayer.CharacterAdded:Connect(function(character)
				task.spawn(startFollowers, character)
			end)
		end
	else
		if followerCharConn then
			followerCharConn:Disconnect()
			followerCharConn = nil
		end
		followerCleanup()
	end
end

local function getMusicFiles()
	local files = {}
	if not listfiles then return files end
	if makefolder and isfolder and not isfolder("turtlemusic") then
		pcall(makefolder, "turtlemusic")
	end
	local ok, list = pcall(listfiles, "turtlemusic")
	if not ok or not list then return files end
	for _, path in ipairs(list) do
		local lower = string.lower(path)
		if lower:match("%.mp3$") or lower:match("%.ogg$") or lower:match("%.wav$")
			or lower:match("%.flac$") or lower:match("%.m4a$") then
			table.insert(files, path)
		end
	end
	return files
end

-- ===== Fallback tracks (downloaded into the turtlemusic folder when it is empty) =====
local FALLBACK_TRACKS = {
	{ name = "MUSIC-1.mp3", url = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/MUSIC-1.mp3" },
	{ name = "MUSIC-2.mp3", url = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/MUSIC-2.mp3" },
	{ name = "MUSIC-3.mp3", url = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/MUSIC-3.mp3" },
}
local fallbackTried = false

local function downloadFallbackMusic()
	if not writefile then return end
	if makefolder and isfolder and not isfolder("turtlemusic") then
		pcall(makefolder, "turtlemusic")
	end
	for _, track in ipairs(FALLBACK_TRACKS) do
		local ok, data = pcall(function()
			return game:HttpGet(track.url)
		end)
		if ok and data and data ~= "" then
			if pcall(writefile, "turtlemusic/" .. track.name, data) then
				print("[ObsidianVisuals] turtlemusic: downloaded " .. track.name)
			else
				print("[ObsidianVisuals] turtlemusic: failed to save " .. track.name)
			end
		else
			print("[ObsidianVisuals] turtlemusic: failed to download " .. track.name)
		end
	end
end

local function getSafeAsset(path)
	if not (readfile and writefile and getcustomasset) then return nil end
	local ext = path:match("%.([^%.]+)$") or "mp3"
	local okRead, content = pcall(readfile, path)
	if not okRead or not content then return nil end
	local hash = 0
	for i = 1, math.min(#content, 1000) do
		hash = (hash * 31 + string.byte(content, i)) % 0xFFFFFFFF
	end
	local safeName = string.format("turtle_temp_%x.%s", hash, ext)
	if not pcall(writefile, safeName, content) then return nil end
	local okAsset, assetId = pcall(getcustomasset, safeName)
	if okAsset and assetId then
		if string.sub(assetId, 1, 11) == "rbxasset://" then
			return assetId
		end
		return "rbxasset://" .. assetId
	end
	return nil
end

local playNextTrack -- forward declaration

local function stopMusic()
	music.playing = false
	if music.sound then
		pcall(function()
			music.sound:Stop()
			music.sound:Destroy()
		end)
		music.sound = nil
	end
end

playNextTrack = function()
	if not music.playing then return end

	if music.sound then
		pcall(function()
			music.sound:Stop()
			music.sound:Destroy()
		end)
		music.sound = nil
	end

	if #music.playlist == 0 then
		music.playlist = getMusicFiles()
		if #music.playlist == 0 and not fallbackTried then
			fallbackTried = true
			downloadFallbackMusic()
			music.playlist = getMusicFiles()
		end
		if #music.playlist == 0 then
			Library:Notify({ Title = "turtlemusic", Description = "No music files found in the turtlemusic folder.", Time = 4 })
			music.playing = false
			if Toggles.MusicToggle then Toggles.MusicToggle:SetValue(false) end
			return
		end
		for i = #music.playlist, 2, -1 do
			local j = math.random(i)
			music.playlist[i], music.playlist[j] = music.playlist[j], music.playlist[i]
		end
		music.index = 0
	end

	music.index = music.index + 1
	if music.index > #music.playlist then
		music.playlist = getMusicFiles()
		if #music.playlist == 0 then
			music.playing = false
			return
		end
		for i = #music.playlist, 2, -1 do
			local j = math.random(i)
			music.playlist[i], music.playlist[j] = music.playlist[j], music.playlist[i]
		end
		music.index = 1
	end

	local path = music.playlist[music.index]
	local assetId = getSafeAsset(path)
	if not assetId then
		warn("[HitKillSoundPlayer] Failed to load asset: " .. tostring(path))
		task.delay(1, playNextTrack)
		return
	end

	local newSound = Instance.new("Sound")
	newSound.Name = "TurtleMusic_" .. music.index
	newSound.Volume = music.volume
	newSound.Looped = false
	newSound.SoundId = assetId
	newSound.Parent = SoundService
	music.sound = newSound

	local okPlay = pcall(function() newSound:Play() end)
	if not okPlay then
		warn("[HitKillSoundPlayer] Failed to play: " .. tostring(path))
		task.delay(1, playNextTrack)
		return
	end
	print("[HitKillSoundPlayer] Playing: " .. path)
	Library:Notify({ Title = "turtlemusic - Now Playing", Description = path, Time = 3 })

	local advanced = false
	local function advanceNext()
		if advanced then return end
		advanced = true
		task.delay(0.1, playNextTrack)
	end
	newSound.Ended:Connect(advanceNext)
	task.spawn(function()
		task.wait(1)
		while music.sound == newSound and music.playing do
			local length = newSound.TimeLength
			if length and length > 0 and newSound.TimePosition >= (length - 0.5) then
				advanceNext()
				break
			end
			task.wait(0.5)
		end
	end)
end

local function startMusic()
	if not listfiles then
		Library:Notify({ Title = "turtlemusic", Description = "Cannot play in this environment: listfiles is not available.", Time = 4 })
		if Toggles.MusicToggle then Toggles.MusicToggle:SetValue(false) end
		return
	end
	music.playing = true
	music.playlist = {}
	music.index = 0
	fallbackTried = false
	task.spawn(playNextTrack)
end

-- ===== Startup song (downloaded and played once when the script loads) =====
local STARTUP_SONG_URL = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/wassup-beijing.mp3"
local STARTUP_SONG_FILE = "wassup-beijing.mp3"
local startupSong = nil

task.spawn(function()
	if not (writefile and getcustomasset) then
		print("[ObsidianVisuals] Startup song: writefile / getcustomasset is not available here")
		return
	end
	local ok, data = pcall(function()
		return game:HttpGet(STARTUP_SONG_URL)
	end)
	if not ok or not data or data == "" then
		print("[ObsidianVisuals] Startup song: failed to download the mp3")
		return
	end
	if not pcall(writefile, STARTUP_SONG_FILE, data) then
		print("[ObsidianVisuals] Startup song: failed to write the mp3 file")
		return
	end
	startupSong = Instance.new("Sound")
	startupSong.Name = "StartupSong"
	startupSong.SoundId = getcustomasset(STARTUP_SONG_FILE)
	startupSong.Volume = 1
	startupSong.Parent = SoundService
	startupSong:Play()
end)

----------------------------------------------------------------
-- Visuals tab UI
----------------------------------------------------------------
local FxBox = Tabs.Visuals:AddLeftGroupbox("Effects", "sparkles")

FxBox:AddToggle("RainbowToggle", {
	Text = "Rainbow (cycles through colors)",
	Default = true,
})

FxBox:AddSlider("RainbowSpeed", {
	Text = "Rainbow Speed",
	Default = 0.5,
	Min = 0.1,
	Max = 3,
	Rounding = 1,
})

FxBox:AddDivider()

FxBox:AddToggle("HaloToggle", {
	Text = "Halo",
	Default = true,
})

FxBox:AddToggle("HaloRainbow", {
	Text = "Rainbow Halo",
	Default = true,
})

FxBox:AddLabel("Halo Color (when rainbow is off)"):AddColorPicker("HaloColor", {
	Default = Color3.fromRGB(133, 220, 255),
	Title = "Halo Color",
})

FxBox:AddSlider("HaloRate", {
	Text = "Halo Amount",
	Default = 7,
	Min = 1,
	Max = 30,
	Rounding = 0,
	Callback = function(Value)
		for _, pe in ipairs(haloRings) do
			pe.Rate = Value
		end
	end,
})

FxBox:AddDivider()

FxBox:AddToggle("AngelToggle", {
	Text = "Angel Wings",
	Default = true,
})

FxBox:AddToggle("AngelRainbow", {
	Text = "Rainbow Wings",
	Default = true,
})

FxBox:AddLabel("Wing Color (when rainbow is off)"):AddColorPicker("AngelColor", {
	Default = Color3.fromRGB(133, 220, 255),
	Title = "Angel Color",
})

FxBox:AddSlider("AngelRate", {
	Text = "Wing Amount",
	Default = 4,
	Min = 1,
	Max = 20,
	Rounding = 0,
	Callback = function(Value)
		for _, pe in ipairs(wingParticles) do
			pe.Rate = Value
		end
	end,
})

FxBox:AddDivider()

FxBox:AddToggle("TrailToggle", {
	Text = "Trail",
	Default = true,
})

FxBox:AddToggle("TrailRainbow", {
	Text = "Rainbow Trail",
	Default = true,
})

FxBox:AddLabel("Trail Color (when rainbow is off)"):AddColorPicker("TrailColor", {
	Default = Color3.fromRGB(133, 220, 255),
	Title = "Trail Color",
})

FxBox:AddSlider("TrailLifetime", {
	Text = "Trail Length (lifetime)",
	Default = 0.4,
	Min = 0.1,
	Max = 2,
	Rounding = 1,
	Callback = function(Value)
		trail.Lifetime = Value
	end,
})

FxBox:AddDivider()

FxBox:AddToggle("FollowersToggle", {
	Text = "Brainrot Followers (3 dummies)",
	Default = false,
	Tooltip = "Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only.",
	Callback = function(Value)
		setFollowers(Value)
	end,
})

local ScreenBox = Tabs.Visuals:AddRightGroupbox("Screen & Appearance", "eye")

ScreenBox:AddToggle("WatermarkToggle", {
	Text = "Show On-Screen Text (off by default)",
	Default = false,
})

ScreenBox:AddInput("WatermarkText", {
	Default = "Turtle_Sense",
	Numeric = false,
	Finished = false,
	Text = "On-Screen Text",
	Placeholder = "Type the text to show",
	Callback = function(Value)
		if Value and Value ~= "" then
			wmLabel.Text = Value
		end
	end,
})

ScreenBox:AddToggle("CrosshairToggle", {
	Text = "Rotating Crosshair (screen center)",
	Default = true,
})

ScreenBox:AddToggle("ArcadeFontToggle", {
	Text = "Arcade Font for All UI Text",
	Default = false,
	Tooltip = "When on, all UI text becomes Arcade. Rejoin to restore text that was already changed.",
	Callback = function(Value)
		applyArcadeFont(Value)
	end,
})

ScreenBox:AddToggle("HeadlessToggle", {
	Text = "Headless + Horns",
	Default = false,
	Tooltip = "Makes your head invisible and adds the horns picked below. Local visual only.",
	Callback = function(Value)
		setHeadless(Value)
	end,
})

ScreenBox:AddDropdown("HornsDropdown", {
	Values = { "Frozen Horns", "Poisoned Horns of the Toxic Wasteland", "Fiery Horns of the Netherworld" },
	Default = "Frozen Horns",
	Text = "Horns",
	Tooltip = "Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away.",
	Callback = function()
		if tg("HeadlessToggle") and LocalPlayer.Character then
			task.spawn(equipHorns, LocalPlayer.Character)
		end
	end,
})

ScreenBox:AddToggle("GlossToggle", {
	Text = "Gloss (max reflectance on all parts)",
	Default = false,
	Tooltip = "Turning it off resets reflectance to 0 (including parts that originally had reflectance).",
	Callback = function(Value)
		setGloss(Value)
	end,
})

ScreenBox:AddToggle("ForceFieldToggle", {
	Text = "ForceField Material (whole character)",
	Default = false,
	Tooltip = "Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials.",
	Callback = function(Value)
		setForceField(Value)
	end,
})

ScreenBox:AddToggle("ResStretchToggle", {
	Text = "Resolution Stretch (vertical)",
	Default = false,
	Tooltip = "Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more.",
	Callback = function(Value)
		setResStretch(Value)
	end,
})

ScreenBox:AddSlider("ResStretchScale", {
	Text = "Stretch Scale",
	Default = 0.65,
	Min = 0.1,
	Max = 1,
	Rounding = 2,
	Tooltip = "Applied live while Resolution Stretch is on.",
})

local MusicBox = Tabs.Visuals:AddRightGroupbox("turtlemusic", "music")

MusicBox:AddLabel("Shuffles and plays mp3 / ogg / wav / flac / m4a files in the turtlemusic folder. If the folder is empty, 3 built-in tracks (MUSIC-1/2/3) are downloaded from GitHub and played. Requires listfiles / getcustomasset.", true)

MusicBox:AddToggle("MusicToggle", {
	Text = "Play Music",
	Default = false,
	Callback = function(Value)
		if Value then
			startMusic()
		else
			stopMusic()
		end
	end,
})

MusicBox:AddButton({
	Text = "⏭ Next Track",
	Func = function()
		if music.playing then
			playNextTrack()
		end
	end,
	Tooltip = "Skips to the next track if one is playing.",
})

MusicBox:AddSlider("MusicVolume", {
	Text = "Music Volume",
	Default = 100,
	Min = 0,
	Max = 100,
	Rounding = 0,
	Callback = function(Value)
		music.volume = Value / 100
		if music.sound then
			music.sound.Volume = music.volume
		end
	end,
})

----------------------------------------------------------------
-- Main loop (effect positions and colors)
----------------------------------------------------------------
table.insert(vState.connections, RunService.RenderStepped:Connect(function(deltaTime)
	local rainbowOn = tg("RainbowToggle")
	if rainbowOn then
		vState.hue = (vState.hue + (op("RainbowSpeed") or 0.5) * deltaTime) % 1
	end
	local rainbowColor = Color3.fromHSV(vState.hue, 0.85, 1)

	wmGui.Enabled = tg("WatermarkToggle")
	local wmText = op("WatermarkText")
	if wmText and wmText ~= "" and wmLabel.Text ~= wmText then
		wmLabel.Text = wmText
	end
	wmLabel.TextColor3 = rainbowOn and rainbowColor or Color3.fromRGB(255, 255, 255)

	crossGui.Enabled = tg("CrosshairToggle")
	if crossGui.Enabled then
		crossAngle = (crossAngle + 2 * deltaTime) % (math.pi * 2)
		layoutCross(crossAngle, rainbowOn and rainbowColor or Color3.fromRGB(255, 255, 255))
	end

	local character, head, hrp = getCharParts()
	if not (character and head and hrp) then
		return
	end

	local haloOn = tg("HaloToggle")
	for _, pe in ipairs(haloRings) do
		pe.Enabled = haloOn
	end
	if haloOn then
		haloPart.CFrame = CFrame.new(head.Position.X, head.Position.Y + 1.5, head.Position.Z)
		local c = (rainbowOn and tg("HaloRainbow")) and rainbowColor or (op("HaloColor") or Color3.fromRGB(133, 220, 255))
		for _, pe in ipairs(haloRings) do
			pe.Color = ColorSequence.new(c)
		end
	end

	local angelOn = tg("AngelToggle")
	for _, pe in ipairs(angelList) do
		pe.Enabled = angelOn
	end
	if angelOn then
		angelPart.CFrame = hrp.CFrame
		local c = (rainbowOn and tg("AngelRainbow")) and rainbowColor or (op("AngelColor") or Color3.fromRGB(133, 220, 255))
		for _, pe in ipairs(angelList) do
			pe.Color = ColorSequence.new(c)
		end
	end

	local trailOn = tg("TrailToggle")
	trail.Enabled = trailOn
	if trailOn then
		trailRoot.CFrame = hrp.CFrame
		local c = (rainbowOn and tg("TrailRainbow")) and rainbowColor or (op("TrailColor") or Color3.fromRGB(133, 220, 255))
		trail.Color = ColorSequence.new(c)
	end
end))

function VisualsAPI.Cleanup()
	for _, conn in ipairs(vState.connections) do
		conn:Disconnect()
	end
	vState.connections = {}
	applyArcadeFont(false)
	setHeadless(false)
	setGloss(false)
	setForceField(false)
	setResStretch(false)
	setFollowers(false)
	stopMusic()
	if startupSong then
		startupSong:Destroy()
		startupSong = nil
	end
	haloFolder:Destroy()
	angelFolder:Destroy()
	trailFolder:Destroy()
	wmGui:Destroy()
	crossGui:Destroy()
end
end)
if not visualsOk then
	warn("[ObsidianVisuals] Visuals failed to initialize: " .. tostring(visualsErr))
end

-- Always show the window right after startup
Library:Toggle(true)
