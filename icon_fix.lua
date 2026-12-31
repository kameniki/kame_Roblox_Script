--!native
--!optimize 2
-- ===== Obsidian UI icon fix (standalone) =====
-- Copyright (c) 2026 kameniki
-- Licensed under the MIT License.
-- Run this BEFORE any Obsidian-based script. It redirects the dead
-- lucide icon source URL to kameniki's mirror, so tab/groupbox icons load.
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/kameniki/kame_Roblox_Script/refs/heads/main/icon_fix.lua"))()

local DEAD_URL = "https://raw.githubusercontent.com/mstudio45/lucide-roblox-direct/refs/heads/main/source.lua"
local MIRROR_URL = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/lucide-source.lua"

if getgenv and getgenv().__BeijingIconFixApplied then
	print("[IconFix] already applied")
	return
end

local oldHttpGet
local ok = pcall(function()
	oldHttpGet = hookfunction(game.HttpGet, function(self, url, ...)
		if type(url) == "string" and url:find(DEAD_URL, 1, true) then
			url = url:gsub(DEAD_URL:gsub("(%W)", "%%%1"), MIRROR_URL)
			print("[IconFix] redirected lucide source to mirror")
		end
		return oldHttpGet(self, url, ...)
	end)
end)

if ok and oldHttpGet then
	if getgenv then getgenv().__BeijingIconFixApplied = true end
	print("[IconFix] applied: lucide icons will load from mirror")
else
	warn("[IconFix] hookfunction not available on this executor; icons may not load")
end
