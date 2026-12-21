-- Turtle Sense UI (Obsidian版)
-- Roblox Studioで作ったUIモックをObsidian互換に変換したもの
-- 元デザイン: 620x265 / 黒(透明度0.25) / 角丸9 / オレンジ(255,153,0)バッジ
--   Turtle = FredokaOne 45 白 / Sense = FredokaOne 45 黒 on オレンジ
--   Name = PressStart2P 35 / Description = PressStart2P 25 / フッター v1
-- Obsidianの最小高さ(360)とヘッダー高さ(48)に合わせて比率は調整してある

local repo = "https://raw.githubusercontent.com/Ali-lov3/Obsidian-UiLibs/refs/heads/main/"

-- Lucideミラー差し替え (Beijing visualsと同じ)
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
local ThemeManager = loadstring(game:HttpGet(repo .. "addons/ThemeManager.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()

-- 画面サイズに応じてウィンドウサイズを決める (最大620x480、画面の9割まで)
local function computeWindowSize()
	local vp = workspace.CurrentCamera.ViewportSize
	local w = math.min(620, math.floor(vp.X * 0.92))
	local h = math.min(480, math.floor(vp.Y * 0.88))
	return UDim2.fromOffset(w, h)
end

local Window = Library:CreateWindow({
	Title = "Turtle",
	Icon = 76562005298017,
	Footer = "v1",
	Size = computeWindowSize(),
	Center = true,
	AutoShow = true,
	CornerRadius = 9,
	DisableSearch = false,
	GlobalSearch = true,
	NotifySide = "Right",
	ShowCustomCursor = true,
})

-- テーマ: 黒背景 + オレンジアクセント (元モックの色)
Window:SetTheme({
	BackgroundColor = Color3.fromRGB(0, 0, 0),
	MainColor = Color3.fromRGB(18, 18, 18),
	AccentColor = Color3.fromRGB(255, 153, 0),
	OutlineColor = Color3.fromRGB(128, 128, 128),
	FontColor = Color3.fromRGB(255, 255, 255),
	FontFace = Enum.Font.GothamBold,
})
Window:SetCornerRadius(9)

----------------------------------------------------------------
-- ヘッダーをモック通りに寄せる (後処理)
----------------------------------------------------------------
local fredoka = Font.new("rbxasset://fonts/families/FredokaOne.json")
local pressStart = Font.new("rbxasset://fonts/families/PressStart2P.json")

local main = Library.ScreenGui:WaitForChild("Main")
main.BackgroundTransparency = 0.25

-- 検索バー側の領域を、広げたタイトル欄と被らない位置にずらす
local searchBox
for _, obj in main:GetDescendants() do
	if obj:IsA("TextBox") and obj.PlaceholderText == "Search.." then
		searchBox = obj
		break
	end
end
local function layoutHeader()
	local w = main.AbsoluteSize.X
	if searchBox and searchBox.Parent then
		local wrapper = searchBox.Parent
		wrapper.Position = UDim2.new(1, -49, 0.5, 0)
		wrapper.Size = UDim2.new(1, -405, 1, -16)
		searchBox.Visible = w >= 560
	end
	local badge = main:FindFirstChild("SenseBadge", true)
	if badge then
		badge.Visible = w >= 560
	end
end

-- 画面サイズが変わったらウィンドウも追従 (中心位置を維持)
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
	local center = main.Position + UDim2.fromOffset(main.AbsoluteSize.X / 2, main.AbsoluteSize.Y / 2)
	local size = computeWindowSize()
	main.Size = size
	main.Position = center - UDim2.fromOffset(size.X.Offset / 2, size.Y.Offset / 2)
	-- 小さい画面ではDPIを下げて要素が収まるようにする
	local vp = workspace.CurrentCamera.ViewportSize
	if vp.X < 700 then
		Library:SetDPIScale(75)
	else
		Library:SetDPIScale(100)
	end
	task.defer(layoutHeader)
end)

local titleLabel, tabNameLabel, tabDescLabel, footerLabel
for _, obj in main:GetDescendants() do
	if obj:IsA("TextLabel") then
		if obj.Text == "Turtle" then
			titleLabel = obj
		elseif obj.Text == "v1" then
			footerLabel = obj
		end
	end
end

if titleLabel then
	titleLabel.Visible = false
	local turtleLabel = Instance.new("TextLabel")
	turtleLabel.Name = "TurtleLabel"
	turtleLabel.BackgroundTransparency = 1
	turtleLabel.Size = UDim2.fromOffset(108, 38)
	turtleLabel.FontFace = fredoka
	turtleLabel.Text = "Turtle"
	turtleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	turtleLabel.TextSize = 36
	turtleLabel.LayoutOrder = 2
	turtleLabel.Parent = titleLabel.Parent

	-- Senseバッジ (オレンジ地に黒文字、角丸9)
	local badge = Instance.new("TextLabel")
	badge.Name = "SenseBadge"
	badge.BackgroundColor3 = Color3.fromRGB(255, 153, 0)
	badge.BorderSizePixel = 0
	badge.Size = UDim2.fromOffset(104, 38)
	badge.FontFace = fredoka
	badge.Text = "Sense"
	badge.TextColor3 = Color3.fromRGB(0, 0, 0)
	badge.TextSize = 32
	badge.LayoutOrder = 3
	badge.Parent = titleLabel.Parent

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 9)
	corner.Parent = badge

	-- タイトル欄を広げて Turtle + Sense が入るようにする
	local titleHolder = titleLabel.Parent
	titleHolder.Size = UDim2.new(0, 345, 1, 0)
	local layout = titleHolder:FindFirstChildOfClass("UIListLayout")
	if layout then
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
		layout.Padding = UDim.new(0, 4)
	end
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 10)
	pad.Parent = titleHolder
end

if footerLabel then
	footerLabel.FontFace = pressStart
	footerLabel.TextSize = 12
	footerLabel.TextTransparency = 0
end

-- タブ名/説明 (Name/Description) をPressStart2Pに。
-- タブ切り替えでテキストが変わるので、表示中ラベルを定期的に拾って適用する
task.spawn(function()
	while main.Parent do
		for _, obj in main:GetDescendants() do
			if obj:IsA("TextLabel") and obj ~= titleLabel and obj ~= footerLabel and obj.Name ~= "SenseBadge" then
				local parent = obj.Parent
				if parent and parent:IsA("Frame") and parent:FindFirstChildOfClass("UIListLayout")
					and parent:FindFirstChildOfClass("UIListLayout").FillDirection == Enum.FillDirection.Vertical
					and obj.TextXAlignment == Enum.TextXAlignment.Left
					and (obj.TextSize == 18 or obj.TextSize == 14) then
					obj.FontFace = pressStart
					obj.TextSize = obj.TextSize == 18 and 18 or 11
				end
			end
		end
		task.wait(1)
	end
end)

----------------------------------------------------------------
-- タブ (Name / Description はモックのプレースホルダそのまま)
----------------------------------------------------------------
local Tabs = {
	Main = Window:AddTab("Name", "house", "Description"),
	Settings = Window:AddTab("UI Settings", "settings", "Theme and config settings."),
}

local group = Tabs.Main:AddLeftGroupbox("Groupbox", "wrench")
group:AddToggle("ExampleToggle", {
	Text = "Example Toggle",
	Default = false,
	Callback = function(value)
		print("Toggle:", value)
	end,
})
group:AddSlider("ExampleSlider", {
	Text = "Example Slider",
	Default = 50,
	Min = 0,
	Max = 100,
	Rounding = 0,
	Callback = function(value)
		print("Slider:", value)
	end,
})
group:AddButton({
	Text = "Example Button",
	Func = function()
		Library:Notify({ Title = "Turtle Sense", Description = "Button pressed", Time = 3 })
	end,
})

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
ThemeManager:SetFolder("TurtleSense")
SaveManager:SetFolder("TurtleSense/specific-game")
SaveManager:BuildConfigSection(Tabs.Settings)
ThemeManager:ApplyToTab(Tabs.Settings)

Library:OnUnload(function()
	print("Unloaded!")
end)

layoutHeader()

print("[TurtleSense] loaded")
