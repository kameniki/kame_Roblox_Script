--!native
--!optimize 2
-- ===== Drone Freecam (standalone) =====
-- Copyright (c) 2026 kameniki
-- Licensed under the MIT License.
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/kameniki/kame_Roblox_Script/refs/heads/main/drone_freecam.lua"))()

local repo = "https://raw.githubusercontent.com/Ali-lov3/Obsidian-UiLibs/refs/heads/main/"
local LUCIDE_DEAD_URL = "https://raw.githubusercontent.com/mstudio45/lucide-roblox-direct/refs/heads/main/source.lua"
local LUCIDE_MIRROR_URL = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/lucide-source.lua"

local function loadLibrary()
	local source = game:HttpGet(repo .. "Library.lua")
	local startPos, endPos = source:find(LUCIDE_DEAD_URL, 1, true)
	if startPos then
		source = source:sub(1, startPos - 1) .. LUCIDE_MIRROR_URL .. source:sub(endPos + 1)
	end
	return loadstring(source)()
end

local Library = loadLibrary()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local DroneState = {}

local Window = Library:CreateWindow({
	Title = "Drone Freecam",
	Footer = "Drone Freecam | V1.1.2 | \u{00A9} 2026 kameniki",
	Icon = 76562005298017,
	AutoShow = true,
	NotifySide = "Right",
	ShowCustomCursor = true,
})

local Tabs = {
	Main = Window:AddTab("Drone", "eye", "Drone freecam (PC + mobile)."),
}

Library:OnUnload(function()
	if DroneState.cleanup then DroneState.cleanup() end
end)

-- ===== Character: Drone Freecam (PC + mobile) =====
do
	local DroneBox = Tabs.Main:AddLeftGroupbox("Drone Freecam", "eye")
	local DRONE_MODELS = {
		["Drone (Roblox)"] = 980213529,
		["Recon Drone"] = 2580028799,
		["FPV Drone"] = 11723434000,
		["Camera drone"] = 17183959939,
		["Recon drone 2"] = 10832548487,
	}
	DroneState.modelId = DroneState.modelId or 980213529
	DroneBox:AddDropdown("DroneModelDropdown", {
		Values = { "Drone (Roblox)", "Recon Drone", "FPV Drone", "Camera drone", "Recon drone 2" },
		Default = "Drone (Roblox)",
		Text = "Drone Model",
		Callback = function(Value)
			DroneState.modelId = DRONE_MODELS[Value] or 980213529
		end,
	})
	DroneBox:AddToggle("DroneFreecamToggle", {
		Text = "Drone Freecam",
		Default = false,
		Tooltip = "PC: WASD + Q/E, Shift boost, drag mouse to look. Mobile: left stick to move, drag right side to look, buttons for up/down.",
		Callback = function(Value)
			local UIS = game:GetService("UserInputService")
			local RS = game:GetService("RunService")
			local camera = workspace.CurrentCamera
			if DroneState.cleanup then
				DroneState.cleanup()
				DroneState.cleanup = nil
			end
			if not Value then return end

			local char = LocalPlayer.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local startCF = root and (root.CFrame * CFrame.new(0, 6, 8)) or camera.CFrame

			-- Drone model from Roblox Toolbox ("Drone" by Roblox, asset 980213529)
			local drone = nil
			local rotors = {}
			pcall(function()
				local objs = game:GetObjects("rbxassetid://" .. tostring(DroneState.modelId or 980213529))
				if objs and objs[1] then
					if objs[1]:IsA("Model") then
						drone = objs[1]
					else
						-- Asset root is not a Model (e.g. MaterialVariant): gather its parts
						local m = Instance.new("Model")
						for _, obj in ipairs(objs) do
							if obj:IsA("BasePart") then
								obj.Parent = m
							end
							for _, d in ipairs(obj:GetDescendants()) do
								if d:IsA("BasePart") then
									d.Parent = m
								end
							end
						end
						if #m:GetChildren() > 0 then
							drone = m
						else
							m:Destroy()
						end
					end
				end
			end)
			if drone then
				drone.Name = "BeijingDrone"
				for _, d in ipairs(drone:GetDescendants()) do
					if d:IsA("BaseScript") or d:IsA("ModuleScript") then
						d:Destroy()
					elseif d:IsA("BasePart") then
						d.Anchored = true
						d.CanCollide = false
						d.CanQuery = false
						d.CanTouch = false
					end
				end
				local okScale, _, size = pcall(function() return drone:GetBoundingBox() end)
				if okScale and size and size.Magnitude > 0 then
					pcall(function() drone:ScaleTo(4 / math.max(size.X, size.Z)) end)
				end
				-- Recenter: shift parts so bounding-box center sits on the pivot
				local bbCF = drone:GetBoundingBox()
				local pivotCF = drone:GetPivot()
				local shift = pivotCF:ToObjectSpace(bbCF).Position
				if shift.Magnitude > 0.01 then
					for _, d in ipairs(drone:GetDescendants()) do
						if d:IsA("BasePart") then
							d.CFrame = d.CFrame - pivotCF:VectorToWorldSpace(shift)
						end
					end
				end
				drone:PivotTo(startCF)
				drone.Parent = workspace
			else
				Library:Notify({ Title = "Drone Freecam", Description = "Failed to load drone model from Toolbox.", Time = 5 })
				return
			end

			local yaw, pitch = startCF:ToEulerAnglesYXZ()
			local pos = startCF.Position
			local keys = {}
			local conns = {}
			local dragging = false
			local dragInput = nil
			local lastDrag = nil
			local stickVec = Vector2.zero
			local vertInput = 0

			-- Mobile controls
			local gui = Instance.new("ScreenGui")
			gui.Name = "DroneControls"
			gui.ResetOnSpawn = false
			local function mkButton(text, posUDim, size)
				local b = Instance.new("TextButton")
				b.Text = text
				b.Font = Enum.Font.FredokaOne
				b.TextSize = 22
				b.TextColor3 = Color3.fromRGB(255, 255, 255)
				b.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
				b.BackgroundTransparency = 0.35
				b.AnchorPoint = Vector2.new(0.5, 0.5)
				b.Position = posUDim
				b.Size = size
				local c = Instance.new("UICorner")
				c.CornerRadius = UDim.new(1, 0)
				c.Parent = b
				b.Parent = gui
				return b
			end
			local upBtn = mkButton("▲", UDim2.new(1, -70, 1, -190), UDim2.fromOffset(64, 64))
			local downBtn = mkButton("▼", UDim2.new(1, -70, 1, -110), UDim2.fromOffset(64, 64))
			local boostBtn = mkButton("»", UDim2.new(1, -150, 1, -110), UDim2.fromOffset(64, 64))
			local boostHeld = false
			local parent = nil
			pcall(function() parent = gethui and gethui() end)
			gui.Parent = parent or LocalPlayer:WaitForChild("PlayerGui")
			if not UIS.TouchEnabled then gui.Enabled = false end

			local controls = nil
			pcall(function()
				controls = require(LocalPlayer.PlayerScripts.PlayerModule):GetControls()
			end)
			conns[#conns + 1] = UIS.InputChanged:Connect(function(input)
				if dragging and (input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement) then
					if lastDrag then
						local d = Vector2.new(input.Position.X, input.Position.Y) - lastDrag
						d = Vector2.new(math.clamp(d.X, -60, 60), math.clamp(d.Y, -60, 60))
						yaw = yaw - d.X * 0.005
						pitch = math.clamp(pitch - d.Y * 0.005, -1.4, 1.4)
					end
					lastDrag = Vector2.new(input.Position.X, input.Position.Y)
				end
			end)
			conns[#conns + 1] = UIS.InputEnded:Connect(function(input)
				if input == dragInput then
					dragging = false
					dragInput = nil
					lastDrag = nil
				end
			end)
			conns[#conns + 1] = UIS.InputBegan:Connect(function(input, processed)
				if input.UserInputType == Enum.UserInputType.MouseButton2 then
					dragging = true
					dragInput = input
					lastDrag = Vector2.new(input.Position.X, input.Position.Y)
				elseif input.UserInputType == Enum.UserInputType.Touch and not dragging and input.Position.X > camera.ViewportSize.X * 0.45 then
					dragging = true
					dragInput = input
					lastDrag = Vector2.new(input.Position.X, input.Position.Y)
				elseif input.UserInputType == Enum.UserInputType.Keyboard then
					keys[input.KeyCode] = true
				end
			end)
			conns[#conns + 1] = UIS.InputEnded:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.Keyboard then
					keys[input.KeyCode] = nil
				end
			end)
			local function hold(btn, on, off)
				conns[#conns + 1] = btn.InputBegan:Connect(function(i)
					if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then on() end
				end)
				conns[#conns + 1] = btn.InputEnded:Connect(function() off() end)
			end
			hold(upBtn, function() vertInput = 1 end, function() if vertInput == 1 then vertInput = 0 end end)
			hold(downBtn, function() vertInput = -1 end, function() if vertInput == -1 then vertInput = 0 end end)
			hold(boostBtn, function() boostHeld = true end, function() boostHeld = false end)

			-- Freeze the real character while droning
			local humanoid = char and char:FindFirstChildOfClass("Humanoid")
			local prevWalk, prevJump, prevRotate, prevAnchored
			if humanoid then
				prevWalk, prevJump, prevRotate = humanoid.WalkSpeed, humanoid.JumpPower, humanoid.AutoRotate
				humanoid.WalkSpeed = 0
				humanoid.JumpPower = 0
				humanoid.AutoRotate = false
			end
			if root then
				prevAnchored = root.Anchored
				root.Anchored = true
			end
			-- If first person, switch to third person first
			local prevCameraMode = LocalPlayer.CameraMode
			local head = char and char:FindFirstChild("Head")
			local isFirstPerson = prevCameraMode == Enum.CameraMode.LockFirstPerson
				or (head and (camera.CFrame.Position - head.Position).Magnitude < 2)
			if isFirstPerson then
				LocalPlayer.CameraMode = Enum.CameraMode.Classic
			end
			-- First person hides the body via LocalTransparencyModifier; force visible
			if char then
				for _, d in ipairs(char:GetDescendants()) do
					if d:IsA("BasePart") then
						d.LocalTransparencyModifier = 0
					end
				end
			end
			-- Respawn during freecam: re-freeze the new body, keep camera on drone
			conns[#conns + 1] = LocalPlayer.CharacterAdded:Connect(function(newChar)
				char = newChar
				root = newChar:WaitForChild("HumanoidRootPart", 5)
				humanoid = newChar:WaitForChild("Humanoid", 5)
				if humanoid then
					humanoid.WalkSpeed = 0
					humanoid.JumpPower = 0
					humanoid.AutoRotate = false
				end
				if root then root.Anchored = true end
				for _, d in ipairs(newChar:GetDescendants()) do
					if d:IsA("BasePart") then d.LocalTransparencyModifier = 0 end
				end
				camera.CameraType = Enum.CameraType.Scriptable
			end)
			local prevFOV = camera.FieldOfView
			local prevCamType = camera.CameraType
			local prevSubject = camera.CameraSubject
			camera.CameraType = Enum.CameraType.Scriptable

			local spin = 0
			local smoothPos = pos
			local smoothYaw, smoothPitch = yaw, pitch
			RS:BindToRenderStep("BeijingDrone", Enum.RenderPriority.Camera.Value + 1, function(dt)
				dt = math.min(dt, 1 / 30)
				local cf = CFrame.new(pos) * CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch, 0, 0)
				local move = Vector3.zero
				if keys[Enum.KeyCode.E] or keys[Enum.KeyCode.Space] then move += Vector3.yAxis end
				if keys[Enum.KeyCode.Q] or keys[Enum.KeyCode.LeftControl] then move -= Vector3.yAxis end
				if controls then
					local okMv, mv = pcall(function() return controls:GetMoveVector() end)
					if okMv and mv and mv.Magnitude > 0.08 then
						stickVec = Vector2.new(mv.X, mv.Z)
						move += cf.RightVector * mv.X - cf.LookVector * mv.Z
					else
						stickVec = Vector2.zero
					end
				end
				if vertInput ~= 0 then move += Vector3.yAxis * vertInput end
				local speed = (keys[Enum.KeyCode.LeftShift] or boostHeld) and 90 or 32
				if move.Magnitude > 0 then
					pos += move.Unit * speed * dt
				end
				spin += dt * 45
				local alpha = 1 - math.exp(-dt * 14)
				smoothPos = smoothPos:Lerp(pos, alpha)
				local yawDiff = (yaw - smoothYaw + math.pi) % (math.pi * 2) - math.pi
				smoothYaw += yawDiff * alpha
				smoothPitch += (pitch - smoothPitch) * alpha
				local tilt = CFrame.Angles(math.clamp(-stickVec.Y, -1, 1) * 0.18, 0, math.clamp(-stickVec.X, -1, 1) * 0.18)
				local droneCF = CFrame.new(smoothPos) * CFrame.Angles(0, smoothYaw, 0) * tilt
				drone:PivotTo(droneCF)
				for _, r in ipairs(rotors) do
					r.blade.CFrame = droneCF * r.offset * CFrame.Angles(0, spin * r.dir, 0)
				end
				camera.FieldOfView = 120
				if char then
					for _, d in ipairs(char:GetDescendants()) do
						if d:IsA("BasePart") and d.LocalTransparencyModifier ~= 0 then
							d.LocalTransparencyModifier = 0
						end
					end
				end
				camera.CFrame = CFrame.new(smoothPos + Vector3.new(0, 1.6, 0)) * CFrame.Angles(0, smoothYaw, 0) * CFrame.Angles(smoothPitch, 0, 0) * CFrame.new(0, 0, 7)
			end)

			DroneState.cleanup = function()
				pcall(function() RS:UnbindFromRenderStep("BeijingDrone") end)
				for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
				pcall(function() drone:Destroy() end)
				pcall(function() gui:Destroy() end)
				-- Always return camera to the real character
				local curChar = LocalPlayer.Character
				local curHum = curChar and curChar:FindFirstChildOfClass("Humanoid")
				camera.CameraType = Enum.CameraType.Custom
				if curHum then
					camera.CameraSubject = curHum
				elseif prevSubject then
					pcall(function() camera.CameraSubject = prevSubject end)
				end
				if humanoid then
					humanoid.WalkSpeed = prevWalk or 16
					humanoid.JumpPower = prevJump or 50
					humanoid.AutoRotate = prevRotate ~= false
				end
				if root and prevAnchored ~= nil then root.Anchored = prevAnchored end
				camera.FieldOfView = prevFOV or 70
				if prevCameraMode then LocalPlayer.CameraMode = prevCameraMode end
			end
			Library:Notify({ Title = "Drone Freecam", Description = "WASD/QE + drag, or stick + drag", Time = 4 })
		end,
	})
end
