--!native
--!optimize 2
-- ===== Beijing visuals =====
-- Copyright (c) 2026 kameniki
-- Licensed under the MIT License. See the LICENSE file in the repository.
-- loadstring(game:HttpGet("https://raw.githubusercontent.com/kameniki/kame_Roblox_Script/refs/heads/main/obsidian_visuals_en.lua"))()
local main
main = function()
local repo = "https://raw.githubusercontent.com/Ali-lov3/Obsidian-UiLibs/refs/heads/main/"

----------------------------------------------------------------
-- Lucide icon fix (see header note)
----------------------------------------------------------------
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

print("[ObsidianVisuals] Lucide icons: " .. (Library:GetIcon("sparkles") and "OK" or "FAILED - tab icons may be missing"))

local Options = Library.Options
local Toggles = Library.Toggles

----------------------------------------------------------------

----------------------------------------------------------------
local LANG_NAMES = {
	en = "English",
	ja = "日本語",
	ko = "한국어",
	zh = "中文 (简体)",
	es = "Español",
	pt = "Português",
	ru = "Русский",
}

local function loadLanguage()
	if isfile and readfile and isfile("ObsidianVisuals/language.txt") then
		local ok, content = pcall(readfile, "ObsidianVisuals/language.txt")
		if ok and type(content) == "string" then
			local code = content:match("^%s*(%a+)")
			if code and LANG_NAMES[code] then
				return code
			end
		end
	end
	return "en"
end

local LANG = loadLanguage()

local function saveLanguage(code)
	pcall(function()
		if isfolder and makefolder and not isfolder("ObsidianVisuals") then
			makefolder("ObsidianVisuals")
		end
		if writefile then
			writefile("ObsidianVisuals/language.txt", code)
		end
	end)
end

local LOCALES = {
	ja = {
		["Angel Color"] = "羽の色",
		["Angel Wings"] = "天使の羽",
		["Applied live while Resolution Stretch is on."] = "解像度ストレッチがONの間、その場で反映されます。",
		["Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."] = "下のポストプロセス用プリセットを適用します。Lighting に専用エフェクトを使うので、ゲーム側のエフェクトには触りません。",
		["Arcade Font for All UI Text"] = "全UIテキストをアーケードフォントに",
		["Audio asset ID"] = "音声アセットID",
		["Brainrot Followers (3 dummies)"] = "ブレインロット フォロワー（ダミー3体）",
		["Cannot play in this environment: listfiles is not available."] = "この環境では再生できません: listfiles が使えません。",
		["Copied the Job ID."] = "ジョブIDをコピーしました。",
		["Copied the Place ID."] = "プレースIDをコピーしました。",
		["Copy Invite Link"] = "招待リンクをコピー",
		["Copy Job ID"] = "ジョブIDをコピー",
		["Copy Place ID"] = "プレースIDをコピー",
		["Copy this place's ID"] = "このプレースのIDをコピーします",
		["Copy this server's Job ID"] = "このサーバーのジョブIDをコピーします",
		["Corner Radius"] = "角の丸み",
		["Custom Cursor"] = "カスタムカーソル",
		["DPI Scale"] = "DPIスケール",
		["Discord Server"] = "Discordサーバー",
		["Effects"] = "エフェクト",
		["Emote Animation ID"] = "エモートのアニメーションID",
		["Emote Player"] = "エモートプレイヤー",
		["Emote Speed"] = "エモートの速度",
		["Emote catalog is not loaded yet."] = "エモートカタログがまだ読み込まれていません。",
		["Emote catalog: %d emotes loaded. Search by name below."] = "エモートカタログ: %d 件読み込み完了。下で名前検索できます。",
		["Emote catalog: failed to load (manual ID still works)."] = "エモートカタログ: 読み込み失敗（手入力IDは使えます）。",
		["Emote catalog: loading..."] = "エモートカタログ: 読み込み中...",
		["Enable Shader"] = "シェーダーを有効化",
		["Executor: "] = "エグゼキューター: ",
		["FPS: "] = "FPS: ",
		["FPS: ..."] = "FPS: ...",
		["ForceField Material (whole character)"] = "ForceField マテリアル（全身）",
		["Gloss (max reflectance on all parts)"] = "ツヤ（全パーツの反射を最大に）",
		["Halo"] = "天使の輪（ヘイロー）",
		["Halo Amount"] = "輪の量",
		["Halo Color"] = "輪の色",
		["Halo Color (when rainbow is off)"] = "輪の色（レインボーOFF時）",
		["Headless + Horns"] = "頭なし + 角",
		["Home"] = "ホーム",
		["Horns"] = "角",
		["Invite link copied: "] = "招待リンクをコピーしました: ",
		["Job ID"] = "ジョブID",
		["Job ID: "] = "ジョブID: ",
		["Language"] = "言語",
		["Language saved. Reloading..."] = "言語を保存しました。再読み込み中...",
		["Loading..."] = "読み込み中...",
		["Loops rain ambience while Rain is on."] = "雨がONの間、雨音をループ再生します。",
		["Loops the emote animation below on your character. Turning it off stops the emote."] = "下のエモートアニメーションを自分のキャラでループ再生します。OFFにすると止まります。",
		["Makes your head invisible and adds the horns picked below. Local visual only."] = "頭を透明にして、下で選んだ角を付けます。ローカルの見た目のみ。",
		["Map: "] = "マップ: ",
		["Map: ..."] = "マップ: ...",
		["Members: "] = "メンバー: ",
		["Members: ..."] = "メンバー: ...",
		["Members: failed to load"] = "メンバー: 読み込み失敗",
		["Menu"] = "メニュー",
		["Menu bind"] = "メニューのキー",
		["Menu keybind"] = "メニュー開閉キー",
		["Music Volume"] = "音楽の音量",
		["No emotes matched that name."] = "その名前のエモートは見つかりませんでした。",
		["No music files found in the turtlemusic folder."] = "turtlemusic フォルダに音楽ファイルがありません。",
		["No other server was found."] = "他のサーバーが見つかりませんでした。",
		["Notification Side"] = "通知の位置",
		["On-Screen Text"] = "画面テキスト",
		["Online: "] = "オンライン: ",
		["Online: ..."] = "オンライン: ...",
		["Online: failed to load"] = "オンライン: 読み込み失敗",
		["Open Keybind Menu"] = "キーバインドメニューを開く",
		["Particle rain that follows you. Local visual only."] = "あなたについてくるパーティクルの雨。ローカルの見た目のみ。",
		["Particle snow that follows you. Local visual only."] = "あなたについてくるパーティクルの雪。ローカルの見た目のみ。",
		["Ping: "] = "Ping: ",
		["Ping: ..."] = "Ping: ...",
		["Place ID"] = "プレースID",
		["Place ID: "] = "プレースID: ",
		["Play Emote"] = "エモートを再生",
		["Play Music"] = "音楽を再生",
		["Player"] = "プレイヤー",
		["Players: %d / %d"] = "プレイヤー: %d / %d",
		["Players: ..."] = "プレイヤー: ...",
		["Rain"] = "雨",
		["Rain Amount"] = "雨の量",
		["Rain Sound"] = "雨の音",
		["Rain Sound ID"] = "雨音のID",
		["Skybox"] = "スカイボックス",
		["Custom Skybox"] = "カスタムスカイボックス",
		["Skybox Preset"] = "スカイボックスのプリセット",
		["Replaces the game's sky with the preset below. Turning it off restores the original sky."] = "ゲームの空を下のプリセットに置き換えます。OFFにすると元の空に戻ります。",
		["Failed to load the skybox images."] = "スカイボックスの画像を読み込めませんでした。",
		["Copy Site URL"] = "サイトのURLをコピー",
		["Site URL copied: "] = "サイトのURLをコピーしました: ",
		["Avatar Sync"] = "アバター同期",
		["Sync Target"] = "同期先プレイヤー",
		["Refresh Players"] = "プレイヤー一覧を更新",
		["Enable Avatar Sync"] = "アバター同期を有効化",
		["Include Others"] = "他のプレイヤーも変える",
		["Also change other players' avatars on your screen."] = "他のプレイヤーのアバターも自分の画面で変えます。",
		["Restore Avatars"] = "アバターを元に戻す",
				["Sounds"] = "サウンド",
		["Misc"] = "その他",
		["Landing Effect"] = "着地エフェクト",
		["Shows a shockwave ring where you land after jumping or falling."] = "ジャンプや落下の着地点に衝撃波のリングを表示します。",
		["Rainbow Landing"] = "虹色の着地エフェクト",
		["Landing Color (when rainbow is off)"] = "着地エフェクトの色（虹色オフ時）",
		["Landing Color"] = "着地エフェクトの色",
		["Car Mode"] = "カーモード",
		["Hides your body and puts a car that follows you. Local visual only."] = "自分の体を透明にして、追従する車を表示します。ローカル表示のみです。",
		["Rainbow Car"] = "虹色の車",
		["Car Color (when rainbow is off)"] = "車の色（虹色オフ時）",
		["Car Color"] = "車の色",
		["Self Box (see your body)"] = "自分用ボックス（体の位置表示）",
		["Draws a box around your own body so you can see where you are while invisible."] = "透明でも自分の位置が分かるように、自分の体の周りに箱を表示します。",
		["Pick a Sound"] = "サウンドを選ぶ",
		["Preview & Copy"] = "プレビューとコピー",
		["Sound (searchable)"] = "サウンド（検索可）",
		["%d sounds to choose from. Type to filter."] = "全%d件。入力すると絞り込めます。",
		["Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."] = "選んだサウンドは右のプレビューで再生、コピーでIDをコピーできます。名前のないサウンドは、Marketplaceで名前が分かり次第、出力に表示されます。",
		["Volume"] = "音量",
		["Saved tracks"] = "保存済みトラック",
		["Save"] = "保存",
		["Delete"] = "削除",
		["Deleted: "] = "削除しました: ",
		["Failed to delete: "] = "削除に失敗しました: ",
		["delfile is not available."] = "delfile が使えません。",
		["Pick a track to loop it. Pick a track and press Delete to remove it."] = "選んだ曲をループ再生します。選んでDeleteを押すと削除できます。",
		["Delete the track picked in the dropdown (double-click)"] = "ドロップダウンで選んだ曲を削除（ダブルクリック）",
		["ON: loop the picked track. OFF: stop."] = "ON: 選んだ曲をループ再生。OFF: 停止。",
		["Loop"] = "ループ",
		["When on, the previewed sound repeats."] = "オンにするとプレビューが繰り返し再生されます。",
		["↻ Reload .son (GitHub)"] = "↻ .sonを再読み込み (GitHub)",
		[".son Reload"] = ".son 再読み込み",
		["%d new sounds added (total %d)"] = "新しいサウンドを%d件追加しました（合計%d件）",
		["No new sounds found (total %d)"] = "新しいサウンドはありませんでした（合計%d件）",
		["Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."] = "GitHubから hit_kill_sounds.son を読み直し、新しいIDをリストに追加します。",
		["▶ Preview (press again to stop)"] = "▶ プレビュー（もう一度押すと停止）",
		["Plays the selected sound. Press again while it is playing to stop."] = "選んだサウンドを再生します。再生中にもう一度押すと止まります。",
		["■ Stop"] = "■ 停止",
		["Stops the preview."] = "プレビューを止めます。",
		["Copy ID only (no rbxassetid://)"] = "IDだけコピー（rbxassetid://なし）",
		["When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."] = "オンだと数字のIDだけ、オフだと rbxassetid://ID の形でコピーします。",
		["Copy: rbxassetid://ID"] = "コピー: rbxassetid://ID",
		["Copies the selected sound as rbxassetid://ID."] = "選んだサウンドを rbxassetid://ID の形でコピーします。",
		["Custom ID (try sounds not in the list)"] = "カスタムID（リストにないサウンド用）",
		["▶ Preview Custom ID"] = "▶ カスタムIDをプレビュー",
		["Plays the sound for the ID entered above."] = "上に入力したIDのサウンドを再生します。",
		["Copy: Custom ID"] = "コピー: カスタムID",
		["Copies the ID entered above with rbxassetid://."] = "上に入力したIDを rbxassetid:// 付きでコピーします。",
		["About unnamed sounds: their display name in the list is the ID itself. When a Marketplace name is found, it is printed to the output as \"ID = Name\"."] = "名前のないサウンドについて: リスト上の表示名はIDそのものです。Marketplaceで名前が見つかると、「ID = 名前」の形で出力に表示されます。",
		["No sound selected"] = "サウンド未選択",
		["Pick one from the dropdown, or enter a custom ID."] = "ドロップダウンから選ぶか、カスタムIDを入力してください。",
		["Stopped"] = "停止しました",
		["Playing"] = "再生中",
		["Cannot copy"] = "コピーできません",
		["Select a sound first."] = "先にサウンドを選んでください。",
		["Copied"] = "コピーしました",
		["Copy failed"] = "コピーに失敗",
		["setclipboard is not available here"] = "この環境ではsetclipboardが使えません",
		["Printed the ID to the output:"] = "IDを出力に表示しました:",
				["Vehicle"] = "車両",
		["Rainbow Box"] = "虹色ボックス",
		["Box Color (when rainbow is off)"] = "ボックスの色（虹色オフ時）",
		["Box Color"] = "ボックスの色",
		["Failed to load the vehicle model."] = "車両モデルの読み込みに失敗しました。",
				["Effect Type"] = "エフェクトの種類",
				["Show Joints"] = "関節を表示",
		["Rainbow Joints"] = "関節を虹色に",
		["Joint Color"] = "関節の色",
		["Draws your joints as a skeleton so you can see where you are while invisible."] = "透明な間も自分の位置が分かるよう、関節をスケルトン表示します",
		["Joint Color (when rainbow is off)"] = "関節の色（虹色オフ時）",
				["Intro Music"] = "イントロ音楽",
		["Intro Song"] = "イントロ曲",
		["Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."] = "ハブ起動時に1回だけ再生されます。曲ファイルはGitHubのScript-Assetリポジトリからダウンロードされます",
		["▶ Preview"] = "▶ プレビュー",
		["Proximity Environment"] = "近くの人の環境を反映",
		["When another script user is near, their rain, snow, skybox and shader apply to you."] = "近くに別のスクリプトユーザーがいると、その人の雨・雪・スカイボックス・シェーダーが自分にも適用されます",
				["About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."] = "名前のないサウンドについて：IDのまま表示されているサウンドは、名前を自動で取得してリストに反映します",
				["Headless"] = "ヘッドレス",
		["Makes your head invisible. Local visual only."] = "頭を透明にします。自分だけの見た目変更です。",
		["Shows the horns picked below. Local visual only."] = "下で選んだ角を表示します。自分だけの見た目変更です。",
		["Which horns to equip. Changing this while Horns is on swaps the horns right away."] = "装備する角の種類。ホーンがオンのときに変更すると、すぐに角が切り替わります。",
["Target not found."] = "同期先が見つかりません。",
		["Peer"] = "ピア",
		["Skybox Source"] = "スカイボックスの参照元",
		["Profile Message"] = "プロフィールメッセージ",
		["Write a short bio"] = "自己紹介を書く",
		["Peer Music"] = "ピア音楽",
		["Peer Music Volume"] = "ピア音楽の音量",
		["Peer Chat"] = "ピアチャット",
		["Send"] = "送信",
		["Message"] = "メッセージ",
		["No messages yet."] = "まだメッセージがありません。",
		["Peer Sync"] = "ピア同期",
		["Enable Peer Sync"] = "ピア同期を有効化",
		["Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."] = "このサーバーの他の実行者と、同期サーバー経由でエフェクト状態を共有し、相手のエフェクトを自分の画面に再現します。",
		["HTTP requests are not supported by this executor."] = "このエグゼキューターはHTTPリクエストに対応していません。",
		["Peer sync needs a server with a JobId."] = "ピア同期にはJobIdのあるサーバーが必要です。",
		["Peers connected: %d"] = "接続中のピア: %d人",
		["Not connected"] = "未接続",
		["On your screen, you (and optionally everyone) wear the target's avatar. Other players don't see this."] = "あなたの画面では、あなた（と全員）が同期先のアバターになります。他の人には見えません。",
		["Rain Sound Volume"] = "雨音の音量",
		["Rainbow (cycles through colors)"] = "レインボー（色が循環します）",
		["Rainbow Halo"] = "レインボーの輪",
		["Rainbow Speed"] = "レインボーの速度",
		["Rainbow Trail"] = "レインボーの軌跡",
		["Rainbow Wings"] = "レインボーの羽",
		["Refresh Counts"] = "人数を更新",
		["Rejoin"] = "再参加",
		["Resolution Stretch (vertical)"] = "解像度ストレッチ（縦）",
		["Rotating Crosshair (screen center)"] = "回転クロスヘア（画面中央）",
		["Changes the UI language and reloads automatically."] = "UIの言語を変更し、自動で再読み込みします。",
		["Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."] = "毎フレームカメラのY軸をスケールして、画面を縦に伸ばします。1.0 = 伸ばしなし、小さいほど強く伸びます。",
		["Screen & Appearance"] = "画面と見た目",
		["Search Emotes"] = "エモートを検索",
		["Search Emotes by Name"] = "エモートを名前で検索",
		["Search Results (pick to set the ID)"] = "検索結果（選ぶとIDが入ります）",
		["Server"] = "サーバー",
		["Server Hop"] = "サーバー移動",
		["Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."] = "キャラの全パーツを ForceField マテリアルにします。ローカルの見た目のみ。OFFで元のマテリアルに戻ります。",
		["Shader Preset"] = "シェーダープリセット",
		["Shaders & Weather"] = "シェーダーと天気",
		["Show On-Screen Text (off by default)"] = "画面テキストを表示（デフォルトOFF）",
		["Skips to the next track if one is playing."] = "再生中なら次の曲にスキップします。",
		["Snow"] = "雪",
		["Snow Amount"] = "雪の量",
		["Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."] = "Tung Tung Tung Sahur、Brr Brr Patapim、67 Brainrot のダミーを出現させ、あなたを追ってアニメーションを真似します。ローカルのみ。",
		["Stretch Scale"] = "ストレッチ倍率",
		["Teleport back into this same server"] = "同じサーバーにテレポートし直します",
		["Teleport to a different public server"] = "別の公開サーバーにテレポートします",
		["Teleporting to another server..."] = "別のサーバーにテレポート中...",
		["Trail"] = "軌跡（トレイル）",
		["Trail Color"] = "軌跡の色",
		["Trail Color (when rainbow is off)"] = "軌跡の色（レインボーOFF時）",
		["Trail Length (lifetime)"] = "軌跡の長さ（持続時間）",
		["Turning it off resets reflectance to 0 (including parts that originally had reflectance)."] = "OFFにすると反射が0にリセットされます（元々反射があったパーツも含みます）。",
		["Type the text to show"] = "表示するテキストを入力",
		["UI Settings"] = "UI設定",
		["Unload"] = "アンロード",
		["User ID: "] = "ユーザーID: ",
		["Visuals"] = "ビジュアル",
		["Visuals + ForceField Material"] = "ビジュアル + ForceField マテリアル",
		["Web view is not available here, so the invite link was copied instead."] = "ここではウェブビューが使えないため、代わりに招待リンクをコピーしました。",
		["Web view is not available in this environment."] = "この環境ではウェブビューが使えません。",
		["When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."] = "ONにすると全てのUIテキストがアーケードフォントになります。変更済みのテキストを戻すには再参加してください。",
		["Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away."] = "頭なし機能が付ける角です。頭なしがONの時に変えると、その場で角が切り替わります。",
		["Wing Amount"] = "羽の量",
		["Wing Color (when rainbow is off)"] = "羽の色（レインボーOFF時）",
		["e.g. Gangnam"] = "例: Gangnam",
		["setclipboard is not available in this environment."] = "この環境では setclipboard が使えません。",
		["turtlemusic - Now Playing"] = "turtlemusic - 再生中",
		["unknown"] = "不明",
		["Teleport"] = "テレポート",
		["Auto Reload on Teleport"] = "テレポート時に自動再実行",
		["Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."] = "別の場所やサーバーへテレポートした後にこのスクリプトを再実行します。OFFにすると今後のキュー追加は止まりますが、既にキューに入っているコードは1回だけ実行されます。",
		["Custom Queue Code"] = "カスタムキューコード",
		["Auto Queue Custom Code"] = "カスタムコードを自動でキュー",
		["Queue Now"] = "今すぐキューに入れる",
		["Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."] = "キューに入れたコードはテレポート後に実行されます。自動キューがONなら、このスクリプトが読み込まれるたびに再度キューに入ります。",
		["Teleport Queue"] = "テレポートキュー",
		["Script queued. It will re-run after teleport."] = "スクリプトをキューに入れました。テレポート後に再実行されます。",
		["Code queued for teleport."] = "コードをテレポート用キューに入れました。",
		["queue_on_teleport is not supported by this executor."] = "このexecutorはqueue_on_teleportに対応していません。",
		["Enter code first."] = "先にコードを入力してください。",
		["Spawn as Character"] = "キャラクターとして生まれる",
		["Character"] = "キャラクター",
		["Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."] = "自分のキャラクターを透明にして、その位置にブレインロットのダミーを配置し、アニメーションを真似させます。このスクリプトを使っている相手からも見えます。",
		["Your info, server info and Discord server."] = "自分の情報、サーバー情報、Discordサーバー。",
		["Wings, halo, trail, shaders, skybox and more."] = "羽、ヘイロー、トレイル、シェーダー、スカイボックスなど。",
		["Brainrot followers, spawn as a character and emotes."] = "ブレインロット フォロワー、キャラクターとして生まれる、エモート。",
		["Hit/kill sounds and turtlemusic."] = "ヒット/キルサウンドとturtlemusic。",
		["See other script users' effects and chat."] = "他のスクリプト使用者のエフェクト表示とチャット。",
		["Menu, peer sync, teleport queue and intro music."] = "メニュー、ピア同期、テレポートキュー、イントロ音楽。",
		["Theme and config settings."] = "テーマと設定の保存。",
		["Rotation Offset"] = "回転オフセット",
		["Spin"] = "回転",
		["Spin Speed"] = "回転速度",
		["Accessories"] = "アクセサリー",
		["Equip catalog accessories on your character. Local only."] = "キャラクターにカタログのアクセサリーを装着します。自分の画面のみ。",
		["Equip catalog accessories on your character. Peers running this script see them too."] = "キャラクターにカタログのアクセサリーを装着します。このスクリプトを使っているピアにも見えます。",
		["Korblox Legs"] = "コルブロックスの足",
		["Equip the Korblox Deathspeaker legs. Peers running this script see them too."] = "Korblox Deathspeakerの足を装着します。このスクリプトを使っているピアにも見えます。",
		["AI Story"] = "AIものがたり",
		["Story Prompt"] = "書き出し",
		["Generate Story"] = "ものがたりを生成",
		["A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."] = "ちいさい日本語AIが簡単な物語を生成します。重みは初回にGitHubからダウンロードされます",
		["Press Generate to load the AI."] = "生成ボタンを押すとAIを読み込みます",
		["Generating..."] = "生成中...",
		["Translating..."] = "翻訳中...",
		["Story Language"] = "物語の言語",
		["Translation error"] = "翻訳エラー",
		["Translation rate limited (429). Wait a bit and try again."] = "翻訳がレート制限されました (429)。少し待ってから再試行してください",
		["Translation failed. Showing Japanese."] = "翻訳に失敗しました。日本語で表示します",
		["Done."] = "生成完了",
		["FOV Changer"] = "FOVチェンジャー",
		["Field of View"] = "視野角 (FOV)",
		["Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."] = "ONの間、毎フレームカメラのFOVを書き換えます。OFFでゲームの初期値に戻ります",
		["Applied live while FOV Changer is on."] = "FOVチェンジャーがONの間、その場で反映されます。",
		["Streamer Mode"] = "ストリーマーモード",
		["Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."] = "名前・ユーザーID・ジョブIDをTurtle_Protectに伏せます。ゲーム内の名前表示も対象です。ローカル表示のみです",
		["Script Analyzer"] = "スクリプト解析",
		["Script URL"] = "スクリプトURL",
		["Analyze Script"] = "スクリプトを解析",
		["Copy Report"] = "レポートをコピー",
		["No report yet."] = "レポートはまだありません。",
		["Report copied."] = "レポートをコピーしました。",
		["Enter a script URL first."] = "先にスクリプトURLを入力してください。",
		["Analyzing..."] = "解析中...",
		["Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."] = "フックした環境でスクリプトを実行します。外部通信は記録してダミー応答でブロックし、全文レポートはコンソールに出力されます。",
		["Safety"] = "セーフティ",
		["Peer chat and safety tools."] = "ピアチャットと安全ツール。",
		["Anti-Logger"] = "アンチロガー",
		["Blocked a logger/webhook request: "] = "ロガー/Webhook通信をブロック: ",
		["Blocks known logger and webhook destinations and notifies you. Active from startup."] = "既知のロガーやWebhook宛の通信をブロックして通知します。起動直後から有効。",
		["Script Code"] = "スクリプトコード",
		["Enter script code first."] = "先にスクリプトコードを入力してください。",
		["Script analyzer and anti-logger."] = "スクリプト解析とアンチロガー。",
		["Active from startup. Hooks: "] = "起動直後から有効。フック: ",
		["none available on this executor"] = "このexecutorでは利用不可",
		["Hook: game HttpGet (__namecall)"] = "フック: game HttpGet (__namecall)",
		["Block: Webhooks"] = "ブロック: Webhook",
		["Block: Logger Sites"] = "ブロック: ロガーサイト",
		["Block: IP Lookup APIs"] = "ブロック: IP取得API",
		["Weather"] = "天気",
		["Weather Amount"] = "天気の量",
		["Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."] = "雨・雪・雷雨・落ち葉・桜吹雪から選べます。ローカルの見た目のみ。",
		["⏭ Next Track"] = "⏭ 次の曲",
		["Loop One Track"] = "1曲ループ",
		["Select Track"] = "曲を選択",
		["Play Selected Track"] = "選択した曲を再生",
		["Refresh Track List"] = "曲リストを更新",
		["Track not found: "] = "曲が見つかりません: ",
		["New track: "] = "新しい曲: ",
		["Add from URL"] = "URLから追加",
		["Add Track from URL"] = "URLから曲を追加",
		["Downloads the track into the turtlemusic folder. YouTube/Spotify links are converted via the cobalt API."] = "曲をturtlemusicフォルダにダウンロードします。YouTube/Spotifyリンクはcobalt APIで変換します。",
		["Converting via cobalt API..."] = "cobalt APIで変換中...",
		["Conversion failed"] = "変換に失敗",
		["Conversion failed: no response from cobalt API."] = "変換に失敗: cobalt APIから応答がありません。",
		["Download failed."] = "ダウンロードに失敗しました。",
		["Added"] = "追加しました",
		["Failed to save the file."] = "ファイルの保存に失敗しました。",
		["Cannot save files in this environment."] = "この環境ではファイルを保存できません。",
		["No HTTP request function available."] = "HTTPリクエスト関数がありません。",
	},
	ko = {
		["Angel Color"] = "날개 색상",
		["Angel Wings"] = "천사 날개",
		["Applied live while Resolution Stretch is on."] = "해상도 스트레치가 켜져 있는 동안 실시간으로 적용됩니다.",
		["Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."] = "아래 후처리 프리셋을 적용합니다. Lighting에 전용 효과를 사용하므로 게임의 효과는 건드리지 않습니다.",
		["Arcade Font for All UI Text"] = "모든 UI 텍스트를 아케이드 폰트로",
		["Audio asset ID"] = "오디오 에셋 ID",
		["Brainrot Followers (3 dummies)"] = "브레인롯 팔로워 (더미 3개)",
		["Cannot play in this environment: listfiles is not available."] = "이 환경에서는 재생할 수 없습니다: listfiles를 사용할 수 없습니다.",
		["Copied the Job ID."] = "작업 ID를 복사했습니다.",
		["Copied the Place ID."] = "플레이스 ID를 복사했습니다.",
		["Copy Invite Link"] = "초대 링크 복사",
		["Copy Job ID"] = "작업 ID 복사",
		["Copy Place ID"] = "플레이스 ID 복사",
		["Copy this place's ID"] = "이 플레이스의 ID를 복사합니다",
		["Copy this server's Job ID"] = "이 서버의 작업 ID를 복사합니다",
		["Corner Radius"] = "모서리 반경",
		["Custom Cursor"] = "커스텀 커서",
		["DPI Scale"] = "DPI 배율",
		["Discord Server"] = "Discord 서버",
		["Effects"] = "효과",
		["Emote Animation ID"] = "이모트 애니메이션 ID",
		["Emote Player"] = "이모트 플레이어",
		["Emote Speed"] = "이모트 속도",
		["Emote catalog is not loaded yet."] = "이모트 카탈로그가 아직 로드되지 않았습니다.",
		["Emote catalog: %d emotes loaded. Search by name below."] = "이모트 카탈로그: %d개 로드됨. 아래에서 이름으로 검색하세요.",
		["Emote catalog: failed to load (manual ID still works)."] = "이모트 카탈로그: 불러오기 실패 (수동 ID는 사용 가능).",
		["Emote catalog: loading..."] = "이모트 카탈로그: 로딩 중...",
		["Enable Shader"] = "셰이더 활성화",
		["Executor: "] = "실행기: ",
		["FPS: "] = "FPS: ",
		["FPS: ..."] = "FPS: ...",
		["ForceField Material (whole character)"] = "ForceField 재질 (전신)",
		["Gloss (max reflectance on all parts)"] = "광택 (모든 파트 반사 최대)",
		["Halo"] = "헤일로",
		["Halo Amount"] = "헤일로 양",
		["Halo Color"] = "헤일로 색상",
		["Halo Color (when rainbow is off)"] = "헤일로 색상 (무지개 꺼짐 시)",
		["Headless + Horns"] = "머리 없음 + 뿔",
		["Home"] = "홈",
		["Horns"] = "뿔",
		["Invite link copied: "] = "초대 링크 복사됨: ",
		["Job ID"] = "작업 ID",
		["Job ID: "] = "작업 ID: ",
		["Language"] = "언어",
		["Language saved. Reloading..."] = "언어가 저장되었습니다. 다시 로드 중...",
		["Loading..."] = "로딩 중...",
		["Loops rain ambience while Rain is on."] = "비가 켜져 있는 동안 빗소리를 반복 재생합니다.",
		["Loops the emote animation below on your character. Turning it off stops the emote."] = "아래 이모트 애니메이션을 내 캐릭터에서 반복 재생합니다. 끄면 멈춥니다.",
		["Makes your head invisible and adds the horns picked below. Local visual only."] = "머리를 투명하게 만들고 아래에서 고른 뿔을 추가합니다. 로컬 시각 효과만.",
		["Map: "] = "맵: ",
		["Map: ..."] = "맵: ...",
		["Members: "] = "멤버: ",
		["Members: ..."] = "멤버: ...",
		["Members: failed to load"] = "멤버: 불러오기 실패",
		["Menu"] = "메뉴",
		["Menu bind"] = "메뉴 키",
		["Menu keybind"] = "메뉴 키 바인드",
		["Music Volume"] = "음악 볼륨",
		["No emotes matched that name."] = "그 이름과 일치하는 이모트가 없습니다.",
		["No music files found in the turtlemusic folder."] = "turtlemusic 폴더에 음악 파일이 없습니다.",
		["No other server was found."] = "다른 서버를 찾을 수 없습니다.",
		["Notification Side"] = "알림 위치",
		["On-Screen Text"] = "화면 텍스트",
		["Online: "] = "온라인: ",
		["Online: ..."] = "온라인: ...",
		["Online: failed to load"] = "온라인: 불러오기 실패",
		["Open Keybind Menu"] = "키 바인드 메뉴 열기",
		["Particle rain that follows you. Local visual only."] = "당신을 따라다니는 파티클 비. 로컬 시각 효과만.",
		["Particle snow that follows you. Local visual only."] = "당신을 따라다니는 파티클 눈. 로컬 시각 효과만.",
		["Ping: "] = "핑: ",
		["Ping: ..."] = "핑: ...",
		["Place ID"] = "플레이스 ID",
		["Place ID: "] = "플레이스 ID: ",
		["Play Emote"] = "이모트 재생",
		["Play Music"] = "음악 재생",
		["Player"] = "플레이어",
		["Players: %d / %d"] = "플레이어: %d / %d",
		["Players: ..."] = "플레이어: ...",
		["Rain"] = "비",
		["Rain Amount"] = "비의 양",
		["Rain Sound"] = "빗소리",
		["Rain Sound ID"] = "빗소리 ID",
		["Skybox"] = "스카이박스",
		["Custom Skybox"] = "커스텀 스카이박스",
		["Skybox Preset"] = "스카이박스 프리셋",
		["Replaces the game's sky with the preset below. Turning it off restores the original sky."] = "게임의 하늘을 아래 프리셋으로 바꿉니다. 끄면 원래 하늘로 돌아갑니다.",
		["Failed to load the skybox images."] = "스카이박스 이미지를 불러오지 못했습니다.",
		["Copy Site URL"] = "사이트 URL 복사",
		["Site URL copied: "] = "사이트 URL이 복사되었습니다: ",
		["Avatar Sync"] = "아바타 동기화",
		["Sync Target"] = "동기화 대상",
		["Refresh Players"] = "플레이어 목록 새로고침",
		["Enable Avatar Sync"] = "아바타 동기화 켜기",
		["Include Others"] = "다른 플레이어도 변경",
		["Also change other players' avatars on your screen."] = "다른 플레이어의 아바타도 내 화면에서 바꿉니다.",
		["Restore Avatars"] = "아바타 복원",
				["Sounds"] = "사운드",
		["Misc"] = "기타",
		["Landing Effect"] = "착지 이펙트",
		["Shows a shockwave ring where you land after jumping or falling."] = "점프나 낙하 후 착지한 곳에 충격파 링을 표시합니다.",
		["Rainbow Landing"] = "무지개 착지 이펙트",
		["Landing Color (when rainbow is off)"] = "착지 이펙트 색상 (무지개 꺼짐 시)",
		["Landing Color"] = "착지 이펙트 색상",
		["Car Mode"] = "카 모드",
		["Hides your body and puts a car that follows you. Local visual only."] = "자신의 몸을 투명하게 하고 따라다니는 자동차를 표시합니다. 로컬 표시 전용입니다.",
		["Rainbow Car"] = "무지개 자동차",
		["Car Color (when rainbow is off)"] = "자동차 색상 (무지개 꺼짐 시)",
		["Car Color"] = "자동차 색상",
		["Self Box (see your body)"] = "내 박스 (몸 위치 표시)",
		["Draws a box around your own body so you can see where you are while invisible."] = "투명해도 내 위치를 알 수 있도록 내 몸 주위에 상자를 표시합니다.",
		["Pick a Sound"] = "사운드 선택",
		["Preview & Copy"] = "미리듣기와 복사",
		["Sound (searchable)"] = "사운드 (검색 가능)",
		["%d sounds to choose from. Type to filter."] = "총 %d개. 입력하면 필터링됩니다.",
		["Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."] = "선택한 사운드는 오른쪽 미리듣기로 재생하고, 복사로 ID를 복사할 수 있습니다. 이름이 없는 사운드는 Marketplace에서 이름을 찾으면 출력에 표시됩니다.",
		["Volume"] = "볼륨",
		["Saved tracks"] = "저장된 트랙",
		["Save"] = "저장",
		["Delete"] = "삭제",
		["Deleted: "] = "삭제됨: ",
		["Failed to delete: "] = "삭제 실패: ",
		["delfile is not available."] = "delfile을 사용할 수 없습니다.",
		["Pick a track to loop it. Pick a track and press Delete to remove it."] = "선택한 곡을 반복 재생합니다. 선택 후 Delete를 누르면 삭제됩니다.",
		["Delete the track picked in the dropdown (double-click)"] = "드롭다운에서 선택한 곡 삭제 (더블 클릭)",
		["ON: loop the picked track. OFF: stop."] = "ON: 선택한 곡 반복 재생. OFF: 정지.",
		["Loop"] = "반복 재생",
		["When on, the previewed sound repeats."] = "켜면 미리듣기 사운드가 반복 재생됩니다.",
		["↻ Reload .son (GitHub)"] = "↻ .son 다시 불러오기 (GitHub)",
		[".son Reload"] = ".son 다시 불러오기",
		["%d new sounds added (total %d)"] = "새 사운드 %d개가 추가되었습니다 (총 %d개)",
		["No new sounds found (total %d)"] = "새 사운드가 없습니다 (총 %d개)",
		["Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."] = "GitHub에서 hit_kill_sounds.son을 다시 읽어 새 ID를 목록에 추가합니다.",
		["▶ Preview (press again to stop)"] = "▶ 미리듣기 (다시 누르면 정지)",
		["Plays the selected sound. Press again while it is playing to stop."] = "선택한 사운드를 재생합니다. 재생 중에 다시 누르면 정지합니다.",
		["■ Stop"] = "■ 정지",
		["Stops the preview."] = "미리듣기를 정지합니다.",
		["Copy ID only (no rbxassetid://)"] = "ID만 복사 (rbxassetid:// 없음)",
		["When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."] = "켜면 숫자 ID만, 끄면 rbxassetid://ID 형식으로 복사합니다.",
		["Copy: rbxassetid://ID"] = "복사: rbxassetid://ID",
		["Copies the selected sound as rbxassetid://ID."] = "선택한 사운드를 rbxassetid://ID 형식으로 복사합니다.",
		["Custom ID (try sounds not in the list)"] = "사용자 지정 ID (목록에 없는 사운드용)",
		["▶ Preview Custom ID"] = "▶ 사용자 지정 ID 미리듣기",
		["Plays the sound for the ID entered above."] = "위에 입력한 ID의 사운드를 재생합니다.",
		["Copy: Custom ID"] = "복사: 사용자 지정 ID",
		["Copies the ID entered above with rbxassetid://."] = "위에 입력한 ID를 rbxassetid://와 함께 복사합니다.",
		["About unnamed sounds: their display name in the list is the ID itself. When a Marketplace name is found, it is printed to the output as \"ID = Name\"."] = "이름 없는 사운드 정보: 목록의 표시 이름은 ID 자체입니다. Marketplace에서 이름을 찾으면 \"ID = 이름\" 형식으로 출력됩니다.",
		["No sound selected"] = "선택된 사운드 없음",
		["Pick one from the dropdown, or enter a custom ID."] = "드롭다운에서 선택하거나 사용자 지정 ID를 입력하세요.",
		["Stopped"] = "정지됨",
		["Playing"] = "재생 중",
		["Cannot copy"] = "복사할 수 없음",
		["Select a sound first."] = "먼저 사운드를 선택하세요.",
		["Copied"] = "복사됨",
		["Copy failed"] = "복사 실패",
		["setclipboard is not available here"] = "이 환경에서는 setclipboard를 사용할 수 없습니다",
		["Printed the ID to the output:"] = "ID를 출력에 표시했습니다:",
				["Vehicle"] = "차량",
		["Rainbow Box"] = "무지개 상자",
		["Box Color (when rainbow is off)"] = "상자 색상 (무지개 꺼짐 시)",
		["Box Color"] = "상자 색상",
		["Failed to load the vehicle model."] = "차량 모델을 불러오지 못했습니다.",
				["Effect Type"] = "이펙트 종류",
				["Show Joints"] = "관절 표시",
		["Rainbow Joints"] = "무지개 관절",
		["Joint Color"] = "관절 색상",
		["Draws your joints as a skeleton so you can see where you are while invisible."] = "투명한 동안에도 위치를 알 수 있도록 관절을 스켈레톤으로 표시합니다",
		["Joint Color (when rainbow is off)"] = "관절 색상 (무지개 꺼짐 시)",
				["Intro Music"] = "인트로 음악",
		["Intro Song"] = "인트로 곡",
		["Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."] = "허브가 시작될 때 한 번 재생됩니다. 곡 파일은 GitHub의 Script-Asset 저장소에서 다운로드됩니다",
		["▶ Preview"] = "▶ 미리듣기",
		["Proximity Environment"] = "근처 사람의 환경 반영",
		["When another script user is near, their rain, snow, skybox and shader apply to you."] = "근처에 다른 스크립트 사용자가 있으면 그 사람의 비, 눈, 스카이박스, 셰이더가 나에게도 적용됩니다",
				["About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."] = "이름 없는 사운드 정보: ID로 표시된 사운드의 이름을 자동으로 가져와 목록에 반영합니다",
				["Headless"] = "헤드리스",
		["Makes your head invisible. Local visual only."] = "머리를 투명하게 합니다. 본인에게만 보이는 시각 효과입니다.",
		["Shows the horns picked below. Local visual only."] = "아래에서 선택한 뿔을 표시합니다. 본인에게만 보이는 시각 효과입니다.",
		["Which horns to equip. Changing this while Horns is on swaps the horns right away."] = "장착할 뿔의 종류입니다. 뿔이 켜져 있을 때 변경하면 바로 교체됩니다.",
["Target not found."] = "대상을 찾을 수 없습니다.",
		["Peer"] = "피어",
		["Skybox Source"] = "스카이박스 소스",
		["Profile Message"] = "프로필 메시지",
		["Write a short bio"] = "자기소개를 입력",
		["Peer Music"] = "피어 음악",
		["Peer Music Volume"] = "피어 음악 볼륨",
		["Peer Chat"] = "피어 채팅",
		["Send"] = "보내기",
		["Message"] = "메시지",
		["No messages yet."] = "아직 메시지가 없습니다.",
		["Peer Sync"] = "피어 동기화",
		["Enable Peer Sync"] = "피어 동기화 켜기",
		["Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."] = "같은 서버의 다른 사용자와 동기화 서버를 통해 이펙트 상태를 공유하고, 상대의 이펙트를 내 화면에 재현합니다.",
		["HTTP requests are not supported by this executor."] = "이 이그제큐터는 HTTP 요청을 지원하지 않습니다.",
		["Peer sync needs a server with a JobId."] = "피어 동기화에는 JobId가 있는 서버가 필요합니다.",
		["Peers connected: %d"] = "연결된 피어: %d명",
		["Not connected"] = "연결 안 됨",
		["On your screen, you (and optionally everyone) wear the target's avatar. Other players don't see this."] = "내 화면에서만 나와 (선택 시) 전원이 대상의 아바타가 됩니다. 다른 사람에게는 보이지 않습니다.",
		["Rain Sound Volume"] = "빗소리 볼륨",
		["Rainbow (cycles through colors)"] = "무지개 (색상 순환)",
		["Rainbow Halo"] = "무지개 헤일로",
		["Rainbow Speed"] = "무지개 속도",
		["Rainbow Trail"] = "무지개 트레일",
		["Rainbow Wings"] = "무지개 날개",
		["Refresh Counts"] = "인원 새로고침",
		["Rejoin"] = "재참여",
		["Resolution Stretch (vertical)"] = "해상도 스트레치 (세로)",
		["Rotating Crosshair (screen center)"] = "회전 십자선 (화면 중앙)",
		["Changes the UI language and reloads automatically."] = "UI 언어를 변경하고 자동으로 다시 로드합니다.",
		["Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."] = "매 프레임 카메라 Y축을 조정해 화면을 세로로 늘립니다. 1.0 = 늘림 없음; 작을수록 더 늘어납니다.",
		["Screen & Appearance"] = "화면 및 외형",
		["Search Emotes"] = "이모트 검색",
		["Search Emotes by Name"] = "이름으로 이모트 검색",
		["Search Results (pick to set the ID)"] = "검색 결과 (선택하면 ID 설정)",
		["Server"] = "서버",
		["Server Hop"] = "서버 이동",
		["Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."] = "캐릭터의 모든 파트를 ForceField 재질로 만듭니다. 로컬 시각 효과만; 끄면 원래 재질로 돌아갑니다.",
		["Shader Preset"] = "셰이더 프리셋",
		["Shaders & Weather"] = "셰이더 및 날씨",
		["Show On-Screen Text (off by default)"] = "화면 텍스트 표시 (기본 꺼짐)",
		["Skips to the next track if one is playing."] = "재생 중이면 다음 곡으로 건너뜁니다.",
		["Snow"] = "눈",
		["Snow Amount"] = "눈의 양",
		["Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."] = "Tung Tung Tung Sahur, Brr Brr Patapim, 67 Brainrot 더미를 소환해 당신을 따라다니며 애니메이션을 따라 합니다. 로컬 전용.",
		["Stretch Scale"] = "스트레치 배율",
		["Teleport back into this same server"] = "같은 서버로 다시 텔레포트합니다",
		["Teleport to a different public server"] = "다른 공개 서버로 텔레포트합니다",
		["Teleporting to another server..."] = "다른 서버로 텔레포트 중...",
		["Trail"] = "트레일",
		["Trail Color"] = "트레일 색상",
		["Trail Color (when rainbow is off)"] = "트레일 색상 (무지개 꺼짐 시)",
		["Trail Length (lifetime)"] = "트레일 길이 (지속 시간)",
		["Turning it off resets reflectance to 0 (including parts that originally had reflectance)."] = "끄면 반사가 0으로 초기화됩니다 (원래 반사가 있던 파트 포함).",
		["Type the text to show"] = "표시할 텍스트 입력",
		["UI Settings"] = "UI 설정",
		["Unload"] = "언로드",
		["User ID: "] = "사용자 ID: ",
		["Visuals"] = "비주얼",
		["Visuals + ForceField Material"] = "비주얼 + ForceField 재질",
		["Web view is not available here, so the invite link was copied instead."] = "여기서는 웹 뷰를 사용할 수 없어 대신 초대 링크를 복사했습니다.",
		["Web view is not available in this environment."] = "이 환경에서는 웹 뷰를 사용할 수 없습니다.",
		["When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."] = "켜면 모든 UI 텍스트가 아케이드 폰트가 됩니다. 이미 바뀐 텍스트를 되돌리려면 재참여하세요.",
		["Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away."] = "머리 없음 기능이 착용할 뿔입니다. 켜진 상태에서 바꾸면 바로 교체됩니다.",
		["Wing Amount"] = "날개 양",
		["Wing Color (when rainbow is off)"] = "날개 색상 (무지개 꺼짐 시)",
		["e.g. Gangnam"] = "예: Gangnam",
		["setclipboard is not available in this environment."] = "이 환경에서는 setclipboard를 사용할 수 없습니다.",
		["turtlemusic - Now Playing"] = "turtlemusic - 재생 중",
		["unknown"] = "알 수 없음",
		["Teleport"] = "텔레포트",
		["Auto Reload on Teleport"] = "텔레포트 시 자동 재실행",
		["Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."] = "다른 장소나 서버로 텔레포트한 뒤 이 스크립트를 다시 실행합니다. 끄면 이후 큐 추가는 멈추지만, 이미 큐에 들어간 코드는 한 번 실행됩니다.",
		["Custom Queue Code"] = "사용자 큐 코드",
		["Auto Queue Custom Code"] = "사용자 코드 자동 큐",
		["Queue Now"] = "지금 큐에 넣기",
		["Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."] = "큐에 넣은 코드는 텔레포트 후 실행됩니다. 자동 큐가 켜져 있으면 이 스크립트가 로드될 때마다 다시 큐에 들어갑니다.",
		["Teleport Queue"] = "텔레포트 큐",
		["Script queued. It will re-run after teleport."] = "스크립트를 큐에 넣었습니다. 텔레포트 후 다시 실행됩니다.",
		["Code queued for teleport."] = "코드를 텔레포트 큐에 넣었습니다。",
		["queue_on_teleport is not supported by this executor."] = "이 익스큐터는 queue_on_teleport를 지원하지 않습니다.",
		["Enter code first."] = "먼저 코드를 입력하세요.",
		["Spawn as Character"] = "캐릭터로 스폰",
		["Character"] = "캐릭터",
		["Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."] = "자신의 캐릭터를 투명하게 만들고 그 위치에 브레인롯 더미를 배치해 애니메이션을 따라 합니다. 이 스크립트를 쓰는 상대에게도 보입니다.",
		["Your info, server info and Discord server."] = "내 정보, 서버 정보, Discord 서버.",
		["Wings, halo, trail, shaders, skybox and more."] = "날개, 헤일로, 트레일, 셰이더, 스카이박스 등.",
		["Brainrot followers, spawn as a character and emotes."] = "브레인롯 팔로워, 캐릭터로 스폰, 이모트.",
		["Hit/kill sounds and turtlemusic."] = "히트/킬 사운드와 turtlemusic.",
		["See other script users' effects and chat."] = "다른 스크립트 사용자의 효과 표시와 채팅.",
		["Menu, peer sync, teleport queue and intro music."] = "메뉴, 피어 동기화, 텔레포트 큐, 인트로 음악.",
		["Theme and config settings."] = "테마와 설정 저장.",
		["Rotation Offset"] = "회전 오프셋",
		["Spin"] = "회전",
		["Spin Speed"] = "회전 속도",
		["Accessories"] = "액세서리",
		["Equip catalog accessories on your character. Local only."] = "캐릭터에 카탈로그 액세서리를 장착합니다. 내 화면에만 보입니다.",
		["Equip catalog accessories on your character. Peers running this script see them too."] = "캐릭터에 카탈로그 액세서리를 장착합니다. 이 스크립트를 쓰는 피어에게도 보입니다.",
		["Korblox Legs"] = "코르블록스 다리",
		["Equip the Korblox Deathspeaker legs. Peers running this script see them too."] = "Korblox Deathspeaker 다리를 장착합니다. 이 스크립트를 쓰는 피어에게도 보입니다.",
		["AI Story"] = "AI 이야기",
		["Story Prompt"] = "시작 문장",
		["Generate Story"] = "이야기 생성",
		["A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."] = "작은 일본어 AI가 간단한 이야기를 생성합니다. 가중치는 처음에 GitHub에서 다운로드됩니다",
		["Press Generate to load the AI."] = "생성 버튼을 누르면 AI를 불러옵니다",
		["Generating..."] = "생성 중...",
		["Translating..."] = "번역 중...",
		["Story Language"] = "이야기 언어",
		["Translation error"] = "번역 오류",
		["Translation rate limited (429). Wait a bit and try again."] = "번역이 제한되었습니다 (429). 잠시 후 다시 시도하세요",
		["Translation failed. Showing Japanese."] = "번역에 실패했습니다. 일본어로 표시합니다",
		["Done."] = "생성 완료",
		["FOV Changer"] = "FOV 변경",
		["Field of View"] = "시야각 (FOV)",
		["Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."] = "켜져 있는 동안 매 프레임 카메라 FOV를 다시 씁니다. 끄면 게임 초기값으로 복원됩니다",
		["Applied live while FOV Changer is on."] = "FOV 변경이 켜져 있는 동안 실시간으로 적용됩니다.",
		["Streamer Mode"] = "스트리머 모드",
		["Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."] = "이름, 유저 ID, 작업 ID를 Turtle_Protect로 가립니다. 게임 내 이름 표시도 포함됩니다. 로컬 표시 전용입니다",
		["Script Analyzer"] = "스크립트 분석기",
		["Script URL"] = "스크립트 URL",
		["Analyze Script"] = "스크립트 분석",
		["Copy Report"] = "보고서 복사",
		["No report yet."] = "아직 보고서가 없습니다.",
		["Report copied."] = "보고서를 복사했습니다.",
		["Enter a script URL first."] = "먼저 스크립트 URL을 입력하세요.",
		["Analyzing..."] = "분석 중...",
		["Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."] = "후킹된 환경에서 스크립트를 실행합니다. 외부 요청은 기록되고 더미 응답으로 차단되며 전체 보고서는 콘솔에 출력됩니다.",
		["Safety"] = "안전",
		["Peer chat and safety tools."] = "피어 채팅과 안전 도구.",
		["Anti-Logger"] = "안티로거",
		["Blocked a logger/webhook request: "] = "로거/웹훅 요청 차단: ",
		["Blocks known logger and webhook destinations and notifies you. Active from startup."] = "알려진 로거와 웹훅 목적지를 차단하고 알립니다. 시작부터 활성화.",
		["Script Code"] = "스크립트 코드",
		["Enter script code first."] = "먼저 스크립트 코드를 입력하세요.",
		["Script analyzer and anti-logger."] = "스크립트 분석기와 안티로거.",
		["Active from startup. Hooks: "] = "시작부터 활성화. 후크: ",
		["none available on this executor"] = "이 executor에서는 사용 불가",
		["Hook: game HttpGet (__namecall)"] = "후크: game HttpGet (__namecall)",
		["Block: Webhooks"] = "차단: 웹훅",
		["Block: Logger Sites"] = "차단: 로거 사이트",
		["Block: IP Lookup APIs"] = "차단: IP 조회 API",
		["Weather"] = "날씨",
		["Weather Amount"] = "날씨 양",
		["Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."] = "비, 눈, 뇌우, 낙엽, 벚꽃 중에서 선택. 로컬 시각 효과만.",
		["⏭ Next Track"] = "⏭ 다음 곡",
	},
	zh = {
		["Angel Color"] = "翅膀颜色",
		["Angel Wings"] = "天使之翼",
		["Applied live while Resolution Stretch is on."] = "分辨率拉伸开启时实时应用。",
		["Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."] = "应用下方的后期处理预设。使用专属的 Lighting 特效，不影响游戏自身的特效。",
		["Arcade Font for All UI Text"] = "所有界面文字使用街机字体",
		["Audio asset ID"] = "音频素材ID",
		["Brainrot Followers (3 dummies)"] = "Brainrot 跟随者（3个假人）",
		["Cannot play in this environment: listfiles is not available."] = "此环境中无法播放：listfiles 不可用。",
		["Copied the Job ID."] = "已复制作业ID。",
		["Copied the Place ID."] = "已复制场所ID。",
		["Copy Invite Link"] = "复制邀请链接",
		["Copy Job ID"] = "复制作业ID",
		["Copy Place ID"] = "复制场所ID",
		["Copy this place's ID"] = "复制此场所的ID",
		["Copy this server's Job ID"] = "复制此服务器的作业ID",
		["Corner Radius"] = "圆角半径",
		["Custom Cursor"] = "自定义光标",
		["DPI Scale"] = "DPI 缩放",
		["Discord Server"] = "Discord 服务器",
		["Effects"] = "特效",
		["Emote Animation ID"] = "表情动画ID",
		["Emote Player"] = "表情播放器",
		["Emote Speed"] = "表情速度",
		["Emote catalog is not loaded yet."] = "表情目录尚未加载。",
		["Emote catalog: %d emotes loaded. Search by name below."] = "表情目录：已加载 %d 个。可在下方按名称搜索。",
		["Emote catalog: failed to load (manual ID still works)."] = "表情目录：加载失败（仍可手动输入ID）。",
		["Emote catalog: loading..."] = "表情目录：加载中...",
		["Enable Shader"] = "启用着色器",
		["Executor: "] = "执行器：",
		["FPS: "] = "FPS：",
		["FPS: ..."] = "FPS：...",
		["ForceField Material (whole character)"] = "力场材质（全身）",
		["Gloss (max reflectance on all parts)"] = "光泽（所有部件反射最大）",
		["Halo"] = "光环",
		["Halo Amount"] = "光环数量",
		["Halo Color"] = "光环颜色",
		["Halo Color (when rainbow is off)"] = "光环颜色（彩虹关闭时）",
		["Headless + Horns"] = "无头 + 角",
		["Home"] = "主页",
		["Horns"] = "角",
		["Invite link copied: "] = "已复制邀请链接：",
		["Job ID"] = "作业ID",
		["Job ID: "] = "作业ID：",
		["Language"] = "语言",
		["Language saved. Reloading..."] = "语言已保存。正在重新加载...",
		["Loading..."] = "加载中...",
		["Loops rain ambience while Rain is on."] = "下雨开启时循环播放雨声。",
		["Loops the emote animation below on your character. Turning it off stops the emote."] = "在你的角色上循环播放下方的表情动画。关闭后停止。",
		["Makes your head invisible and adds the horns picked below. Local visual only."] = "让你的头隐形并添加下方选择的角。仅本地视觉效果。",
		["Map: "] = "地图：",
		["Map: ..."] = "地图：...",
		["Members: "] = "成员：",
		["Members: ..."] = "成员：...",
		["Members: failed to load"] = "成员：加载失败",
		["Menu"] = "菜单",
		["Menu bind"] = "菜单按键",
		["Menu keybind"] = "菜单快捷键",
		["Music Volume"] = "音乐音量",
		["No emotes matched that name."] = "没有与该名称匹配的表情。",
		["No music files found in the turtlemusic folder."] = "turtlemusic 文件夹中没有音乐文件。",
		["No other server was found."] = "未找到其他服务器。",
		["Notification Side"] = "通知位置",
		["On-Screen Text"] = "屏幕文字",
		["Online: "] = "在线：",
		["Online: ..."] = "在线：...",
		["Online: failed to load"] = "在线：加载失败",
		["Open Keybind Menu"] = "打开按键绑定菜单",
		["Particle rain that follows you. Local visual only."] = "跟随你的粒子雨。仅本地视觉效果。",
		["Particle snow that follows you. Local visual only."] = "跟随你的粒子雪。仅本地视觉效果。",
		["Ping: "] = "延迟：",
		["Ping: ..."] = "延迟：...",
		["Place ID"] = "场所ID",
		["Place ID: "] = "场所ID：",
		["Play Emote"] = "播放表情",
		["Play Music"] = "播放音乐",
		["Player"] = "玩家",
		["Players: %d / %d"] = "玩家：%d / %d",
		["Players: ..."] = "玩家：...",
		["Rain"] = "雨",
		["Rain Amount"] = "雨量",
		["Rain Sound"] = "雨声",
		["Rain Sound ID"] = "雨声ID",
		["Skybox"] = "天空盒",
		["Custom Skybox"] = "自定义天空盒",
		["Skybox Preset"] = "天空盒预设",
		["Replaces the game's sky with the preset below. Turning it off restores the original sky."] = "将游戏的天空替换为下方预设。关闭后恢复原天空。",
		["Failed to load the skybox images."] = "无法加载天空盒图片。",
		["Copy Site URL"] = "复制网站链接",
		["Site URL copied: "] = "网站链接已复制: ",
		["Avatar Sync"] = "头像同步",
		["Sync Target"] = "同步目标",
		["Refresh Players"] = "刷新玩家列表",
		["Enable Avatar Sync"] = "启用头像同步",
		["Include Others"] = "同时更改其他玩家",
		["Also change other players' avatars on your screen."] = "在你的屏幕上同时更改其他玩家的头像。",
		["Restore Avatars"] = "还原头像",
				["Sounds"] = "声音",
		["Misc"] = "其他",
		["Landing Effect"] = "落地特效",
		["Shows a shockwave ring where you land after jumping or falling."] = "在跳跃或下落的落地点显示冲击波圆环。",
		["Rainbow Landing"] = "彩虹落地特效",
		["Landing Color (when rainbow is off)"] = "落地特效颜色（关闭彩虹时）",
		["Landing Color"] = "落地特效颜色",
		["Car Mode"] = "汽车模式",
		["Hides your body and puts a car that follows you. Local visual only."] = "将你的身体变为透明，并显示一辆跟随你的汽车。仅本地可见。",
		["Rainbow Car"] = "彩虹汽车",
		["Car Color (when rainbow is off)"] = "汽车颜色（关闭彩虹时）",
		["Car Color"] = "汽车颜色",
		["Self Box (see your body)"] = "自身方框（显示身体位置）",
		["Draws a box around your own body so you can see where you are while invisible."] = "在你的身体周围绘制一个方框，这样即使隐形也能看到自己的位置。",
		["Pick a Sound"] = "选择声音",
		["Preview & Copy"] = "预览与复制",
		["Sound (searchable)"] = "声音（可搜索）",
		["%d sounds to choose from. Type to filter."] = "共 %d 个。输入即可筛选。",
		["Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."] = "用右侧的预览播放所选声音，用复制按钮复制 ID。没有名字的声音在 Marketplace 查到名字后会打印到输出中。",
		["Volume"] = "音量",
		["Saved tracks"] = "已保存的曲目",
		["Save"] = "保存",
		["Delete"] = "删除",
		["Deleted: "] = "已删除: ",
		["Failed to delete: "] = "删除失败: ",
		["delfile is not available."] = "delfile 不可用。",
		["Pick a track to loop it. Pick a track and press Delete to remove it."] = "循环播放所选曲目。选中后按 Delete 可删除。",
		["Delete the track picked in the dropdown (double-click)"] = "删除下拉菜单中所选曲目（双击）",
		["ON: loop the picked track. OFF: stop."] = "ON: 循环播放所选曲目。OFF: 停止。",
		["Loop"] = "循环",
		["When on, the previewed sound repeats."] = "开启后，预览声音会循环播放。",
		["↻ Reload .son (GitHub)"] = "↻ 重新加载 .son (GitHub)",
		[".son Reload"] = ".son 重新加载",
		["%d new sounds added (total %d)"] = "已添加 %d 个新声音（共 %d 个）",
		["No new sounds found (total %d)"] = "没有发现新声音（共 %d 个）",
		["Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."] = "从 GitHub 重新读取 hit_kill_sounds.son，并将新 ID 添加到列表中。",
		["▶ Preview (press again to stop)"] = "▶ 预览（再按一次停止）",
		["Plays the selected sound. Press again while it is playing to stop."] = "播放所选声音。播放时再按一次即可停止。",
		["■ Stop"] = "■ 停止",
		["Stops the preview."] = "停止预览。",
		["Copy ID only (no rbxassetid://)"] = "仅复制 ID（不带 rbxassetid://）",
		["When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."] = "开启时仅复制数字 ID，关闭时复制为 rbxassetid://ID 形式。",
		["Copy: rbxassetid://ID"] = "复制: rbxassetid://ID",
		["Copies the selected sound as rbxassetid://ID."] = "将所选声音复制为 rbxassetid://ID。",
		["Custom ID (try sounds not in the list)"] = "自定义 ID（试试列表外的声音）",
		["▶ Preview Custom ID"] = "▶ 预览自定义 ID",
		["Plays the sound for the ID entered above."] = "播放上面输入的 ID 的声音。",
		["Copy: Custom ID"] = "复制: 自定义 ID",
		["Copies the ID entered above with rbxassetid://."] = "将上面输入的 ID 以 rbxassetid:// 形式复制。",
		["About unnamed sounds: their display name in the list is the ID itself. When a Marketplace name is found, it is printed to the output as \"ID = Name\"."] = "关于未命名的声音：列表中显示的名称就是 ID 本身。在 Marketplace 找到名字后，会以“ID = 名称”的形式打印到输出中。",
		["No sound selected"] = "未选择声音",
		["Pick one from the dropdown, or enter a custom ID."] = "请从下拉列表中选择，或输入自定义 ID。",
		["Stopped"] = "已停止",
		["Playing"] = "播放中",
		["Cannot copy"] = "无法复制",
		["Select a sound first."] = "请先选择一个声音。",
		["Copied"] = "已复制",
		["Copy failed"] = "复制失败",
		["setclipboard is not available here"] = "此环境无法使用 setclipboard",
		["Printed the ID to the output:"] = "已将 ID 打印到输出:",
				["Vehicle"] = "载具",
		["Rainbow Box"] = "彩虹方框",
		["Box Color (when rainbow is off)"] = "方框颜色（关闭彩虹时）",
		["Box Color"] = "方框颜色",
		["Failed to load the vehicle model."] = "无法加载载具模型。",
				["Effect Type"] = "特效类型",
				["Show Joints"] = "显示关节",
		["Rainbow Joints"] = "关节彩虹",
		["Joint Color"] = "关节颜色",
		["Draws your joints as a skeleton so you can see where you are while invisible."] = "在隐身时以骨骼形式显示关节，方便确认自己的位置",
		["Joint Color (when rainbow is off)"] = "关节颜色（关闭彩虹时）",
				["Intro Music"] = "开场音乐",
		["Intro Song"] = "开场曲目",
		["Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."] = "每次启动时播放一次。歌曲文件从 GitHub 的 Script-Asset 仓库下载",
		["▶ Preview"] = "▶ 试听",
		["Proximity Environment"] = "反映附近玩家的环境",
		["When another script user is near, their rain, snow, skybox and shader apply to you."] = "当附近有其他脚本用户时，他们的雨、雪、天空盒和着色器会应用到你身上",
				["About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."] = "关于未命名声音：以 ID 显示的声音会自动获取名称并反映到列表中",
				["Headless"] = "无头",
		["Makes your head invisible. Local visual only."] = "让头部不可见。仅本地视觉效果。",
		["Shows the horns picked below. Local visual only."] = "显示下方选择的角。仅本地视觉效果。",
		["Which horns to equip. Changing this while Horns is on swaps the horns right away."] = "要装备的角。在角开启时更改会立即切换。",
["Target not found."] = "找不到同步目标。",
		["Peer"] = "同伴",
		["Skybox Source"] = "天空盒来源",
		["Profile Message"] = "个人简介",
		["Write a short bio"] = "写一句自我介绍",
		["Peer Music"] = "同伴音乐",
		["Peer Music Volume"] = "同伴音乐音量",
		["Peer Chat"] = "同伴聊天",
		["Send"] = "发送",
		["Message"] = "消息",
		["No messages yet."] = "暂无消息。",
		["Peer Sync"] = "同伴同步",
		["Enable Peer Sync"] = "启用同伴同步",
		["Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."] = "通过同步服务器与本服务器的其他使用者共享特效状态，并在你的屏幕上再现对方的特效。",
		["HTTP requests are not supported by this executor."] = "此执行器不支持 HTTP 请求。",
		["Peer sync needs a server with a JobId."] = "同伴同步需要有 JobId 的服务器。",
		["Peers connected: %d"] = "已连接的同伴: %d",
		["Not connected"] = "未连接",
		["On your screen, you (and optionally everyone) wear the target's avatar. Other players don't see this."] = "只在你的屏幕上，你（以及可选的所有人）会变成目标的头像。其他玩家看不到。",
		["Rain Sound Volume"] = "雨声音量",
		["Rainbow (cycles through colors)"] = "彩虹（颜色循环）",
		["Rainbow Halo"] = "彩虹光环",
		["Rainbow Speed"] = "彩虹速度",
		["Rainbow Trail"] = "彩虹拖尾",
		["Rainbow Wings"] = "彩虹之翼",
		["Refresh Counts"] = "刷新人数",
		["Rejoin"] = "重新加入",
		["Resolution Stretch (vertical)"] = "分辨率拉伸（垂直）",
		["Rotating Crosshair (screen center)"] = "旋转准星（屏幕中央）",
		["Changes the UI language and reloads automatically."] = "更改界面语言并自动重新加载。",
		["Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."] = "每帧缩放相机Y轴，垂直拉伸画面。1.0 = 不拉伸；数值越小拉伸越多。",
		["Screen & Appearance"] = "画面与外观",
		["Search Emotes"] = "搜索表情",
		["Search Emotes by Name"] = "按名称搜索表情",
		["Search Results (pick to set the ID)"] = "搜索结果（选择后设置ID）",
		["Server"] = "服务器",
		["Server Hop"] = "切换服务器",
		["Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."] = "将角色所有部件设为力场材质。仅本地视觉效果；关闭后恢复原材质。",
		["Shader Preset"] = "着色器预设",
		["Shaders & Weather"] = "着色器与天气",
		["Show On-Screen Text (off by default)"] = "显示屏幕文字（默认关闭）",
		["Skips to the next track if one is playing."] = "如果正在播放，则跳到下一首。",
		["Snow"] = "雪",
		["Snow Amount"] = "雪量",
		["Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."] = "生成 Tung Tung Tung Sahur、Brr Brr Patapim 和 67 Brainrot 假人，跟随你并模仿你的动画。仅本地可见。",
		["Stretch Scale"] = "拉伸倍率",
		["Teleport back into this same server"] = "传送回同一个服务器",
		["Teleport to a different public server"] = "传送到另一个公共服务器",
		["Teleporting to another server..."] = "正在传送到另一个服务器...",
		["Trail"] = "拖尾",
		["Trail Color"] = "拖尾颜色",
		["Trail Color (when rainbow is off)"] = "拖尾颜色（彩虹关闭时）",
		["Trail Length (lifetime)"] = "拖尾长度（持续时间）",
		["Turning it off resets reflectance to 0 (including parts that originally had reflectance)."] = "关闭后反射重置为0（包括原本有反射的部件）。",
		["Type the text to show"] = "输入要显示的文字",
		["UI Settings"] = "界面设置",
		["Unload"] = "卸载",
		["User ID: "] = "用户ID：",
		["Visuals"] = "视觉效果",
		["Visuals + ForceField Material"] = "视觉效果 + 力场材质",
		["Web view is not available here, so the invite link was copied instead."] = "此处无法使用网页视图，已改为复制邀请链接。",
		["Web view is not available in this environment."] = "此环境中无法使用网页视图。",
		["When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."] = "开启后所有界面文字变为街机字体。重新加入可恢复已更改的文字。",
		["Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away."] = "无头功能佩戴的角。开启时更改会立即更换。",
		["Wing Amount"] = "翅膀数量",
		["Wing Color (when rainbow is off)"] = "翅膀颜色（彩虹关闭时）",
		["e.g. Gangnam"] = "例如：Gangnam",
		["setclipboard is not available in this environment."] = "此环境中无法使用 setclipboard。",
		["turtlemusic - Now Playing"] = "turtlemusic - 正在播放",
		["unknown"] = "未知",
		["Teleport"] = "传送",
		["Auto Reload on Teleport"] = "传送时自动重新运行",
		["Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."] = "传送到其他地点或服务器后重新运行此脚本。关闭后将停止继续加入队列，但已加入队列的代码仍会运行一次。",
		["Custom Queue Code"] = "自定义队列代码",
		["Auto Queue Custom Code"] = "自动加入自定义代码",
		["Queue Now"] = "立即加入队列",
		["Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."] = "加入队列的代码将在传送后运行。开启自动加入后，每次加载此脚本都会再次加入队列。",
		["Teleport Queue"] = "传送队列",
		["Script queued. It will re-run after teleport."] = "脚本已加入队列，传送后将重新运行。",
		["Code queued for teleport."] = "代码已加入传送队列。",
		["queue_on_teleport is not supported by this executor."] = "此执行器不支持 queue_on_teleport。",
		["Enter code first."] = "请先输入代码。",
		["Spawn as Character"] = "以角色身份生成",
		["Character"] = "角色",
		["Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."] = "将你的角色变透明，并在其位置放置 Brainrot 假人模仿你的动画。使用此脚本的其他玩家也能看到。",
		["Your info, server info and Discord server."] = "你的信息、服务器信息和 Discord 服务器。",
		["Wings, halo, trail, shaders, skybox and more."] = "翅膀、光环、拖尾、着色器、天空盒等。",
		["Brainrot followers, spawn as a character and emotes."] = "Brainrot 跟随者、以角色身份生成和表情动作。",
		["Hit/kill sounds and turtlemusic."] = "命中/击杀音效和 turtlemusic。",
		["See other script users' effects and chat."] = "查看其他脚本用户的效果并聊天。",
		["Menu, peer sync, teleport queue and intro music."] = "菜单、同伴同步、传送队列和开场音乐。",
		["Theme and config settings."] = "主题和配置设置。",
		["Rotation Offset"] = "旋转偏移",
		["Spin"] = "旋转",
		["Spin Speed"] = "旋转速度",
		["Accessories"] = "配饰",
		["Equip catalog accessories on your character. Local only."] = "给角色佩戴目录配饰。仅自己可见。",
		["Equip catalog accessories on your character. Peers running this script see them too."] = "给角色佩戴目录配饰。使用此脚本的同伴也能看到。",
		["Korblox Legs"] = "Korblox 腿",
		["Equip the Korblox Deathspeaker legs. Peers running this script see them too."] = "佩戴 Korblox Deathspeaker 的腿。使用此脚本的同伴也能看到。",
		["AI Story"] = "AI故事",
		["Story Prompt"] = "开头",
		["Generate Story"] = "生成故事",
		["A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."] = "小型日语AI生成简单故事。权重首次从GitHub下载",
		["Press Generate to load the AI."] = "按生成按钮加载AI",
		["Generating..."] = "生成中...",
		["Translating..."] = "翻译中...",
		["Story Language"] = "故事语言",
		["Translation error"] = "翻译错误",
		["Translation rate limited (429). Wait a bit and try again."] = "翻译被限流 (429)，请稍后再试",
		["Translation failed. Showing Japanese."] = "翻译失败，显示日语原文",
		["Done."] = "生成完成",
		["FOV Changer"] = "FOV 修改",
		["Field of View"] = "视野角 (FOV)",
		["Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."] = "开启时每帧重写相机 FOV，关闭后恢复游戏初始值",
		["Applied live while FOV Changer is on."] = "FOV 修改开启时实时应用。",
		["Streamer Mode"] = "主播模式",
		["Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."] = "将名字、用户ID和作业ID遮蔽为 Turtle_Protect，包括游戏内名字显示。仅本地显示",
		["Script Analyzer"] = "脚本分析器",
		["Script URL"] = "脚本 URL",
		["Analyze Script"] = "分析脚本",
		["Copy Report"] = "复制报告",
		["No report yet."] = "尚无报告。",
		["Report copied."] = "报告已复制。",
		["Enter a script URL first."] = "请先输入脚本 URL。",
		["Analyzing..."] = "分析中...",
		["Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."] = "在挂钩环境中运行脚本。外部请求会被记录并以虚拟响应阻止；完整报告输出到控制台。",
		["Safety"] = "安全",
		["Peer chat and safety tools."] = "同伴聊天与安全工具。",
		["Anti-Logger"] = "反日志器",
		["Blocked a logger/webhook request: "] = "已阻止日志器/Webhook 请求: ",
		["Blocks known logger and webhook destinations and notifies you. Active from startup."] = "阻止已知的日志器和 Webhook 目的地并通知。启动即生效。",
		["Script Code"] = "脚本代码",
		["Enter script code first."] = "请先输入脚本代码。",
		["Script analyzer and anti-logger."] = "脚本分析器与反日志器。",
		["Active from startup. Hooks: "] = "启动即生效。钩子: ",
		["none available on this executor"] = "此 executor 不可用",
		["Hook: game HttpGet (__namecall)"] = "钩子: game HttpGet (__namecall)",
		["Block: Webhooks"] = "阻止: Webhook",
		["Block: Logger Sites"] = "阻止: 日志器网站",
		["Block: IP Lookup APIs"] = "阻止: IP 查询 API",
		["Weather"] = "天气",
		["Weather Amount"] = "天气量",
		["Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."] = "可选择雨、雪、雷雨、落叶、樱花。仅本地视觉效果。",
		["⏭ Next Track"] = "⏭ 下一首",
	},
	es = {
		["Angel Color"] = "Color de las alas",
		["Angel Wings"] = "Alas de ángel",
		["Applied live while Resolution Stretch is on."] = "Se aplica en vivo mientras el estiramiento está activo.",
		["Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."] = "Aplica el preset de posprocesado de abajo. Usa sus propios efectos en Lighting; los del juego no se tocan.",
		["Arcade Font for All UI Text"] = "Fuente Arcade para todo el texto de la IU",
		["Audio asset ID"] = "ID del audio",
		["Brainrot Followers (3 dummies)"] = "Seguidores Brainrot (3 maniquíes)",
		["Cannot play in this environment: listfiles is not available."] = "No se puede reproducir en este entorno: listfiles no está disponible.",
		["Copied the Job ID."] = "ID del servidor copiado.",
		["Copied the Place ID."] = "ID del lugar copiado.",
		["Copy Invite Link"] = "Copiar enlace de invitación",
		["Copy Job ID"] = "Copiar ID del servidor",
		["Copy Place ID"] = "Copiar ID del lugar",
		["Copy this place's ID"] = "Copia el ID de este lugar",
		["Copy this server's Job ID"] = "Copia el ID de este servidor",
		["Corner Radius"] = "Radio de esquinas",
		["Custom Cursor"] = "Cursor personalizado",
		["DPI Scale"] = "Escala DPI",
		["Discord Server"] = "Servidor de Discord",
		["Effects"] = "Efectos",
		["Emote Animation ID"] = "ID de la animación del emote",
		["Emote Player"] = "Reproductor de emotes",
		["Emote Speed"] = "Velocidad del emote",
		["Emote catalog is not loaded yet."] = "El catálogo de emotes aún no se ha cargado.",
		["Emote catalog: %d emotes loaded. Search by name below."] = "Catálogo de emotes: %d cargados. Busca por nombre abajo.",
		["Emote catalog: failed to load (manual ID still works)."] = "Catálogo de emotes: error al cargar (el ID manual sigue funcionando).",
		["Emote catalog: loading..."] = "Catálogo de emotes: cargando...",
		["Enable Shader"] = "Activar shader",
		["Executor: "] = "Ejecutor: ",
		["FPS: "] = "FPS: ",
		["FPS: ..."] = "FPS: ...",
		["ForceField Material (whole character)"] = "Material ForceField (personaje entero)",
		["Gloss (max reflectance on all parts)"] = "Brillo (reflectancia máxima en todo)",
		["Halo"] = "Halo",
		["Halo Amount"] = "Cantidad de halo",
		["Halo Color"] = "Color del halo",
		["Halo Color (when rainbow is off)"] = "Color del halo (sin arcoíris)",
		["Headless + Horns"] = "Sin cabeza + cuernos",
		["Home"] = "Inicio",
		["Horns"] = "Cuernos",
		["Invite link copied: "] = "Enlace de invitación copiado: ",
		["Job ID"] = "ID del servidor",
		["Job ID: "] = "ID del servidor: ",
		["Language"] = "Idioma",
		["Language saved. Reloading..."] = "Idioma guardado. Recargando...",
		["Loading..."] = "Cargando...",
		["Loops rain ambience while Rain is on."] = "Reproduce el ambiente de lluvia en bucle mientras la lluvia está activa.",
		["Loops the emote animation below on your character. Turning it off stops the emote."] = "Reproduce en bucle la animación de emote de abajo en tu personaje. Al apagarlo se detiene.",
		["Makes your head invisible and adds the horns picked below. Local visual only."] = "Hace tu cabeza invisible y añade los cuernos elegidos abajo. Solo visual local.",
		["Map: "] = "Mapa: ",
		["Map: ..."] = "Mapa: ...",
		["Members: "] = "Miembros: ",
		["Members: ..."] = "Miembros: ...",
		["Members: failed to load"] = "Miembros: error al cargar",
		["Menu"] = "Menú",
		["Menu bind"] = "Tecla del menú",
		["Menu keybind"] = "Tecla del menú",
		["Music Volume"] = "Volumen de la música",
		["No emotes matched that name."] = "Ningún emote coincide con ese nombre.",
		["No music files found in the turtlemusic folder."] = "No se encontraron archivos de música en la carpeta turtlemusic.",
		["No other server was found."] = "No se encontró otro servidor.",
		["Notification Side"] = "Lado de notificaciones",
		["On-Screen Text"] = "Texto en pantalla",
		["Online: "] = "En línea: ",
		["Online: ..."] = "En línea: ...",
		["Online: failed to load"] = "En línea: error al cargar",
		["Open Keybind Menu"] = "Abrir menú de teclas",
		["Particle rain that follows you. Local visual only."] = "Lluvia de partículas que te sigue. Solo visual local.",
		["Particle snow that follows you. Local visual only."] = "Nieve de partículas que te sigue. Solo visual local.",
		["Ping: "] = "Ping: ",
		["Ping: ..."] = "Ping: ...",
		["Place ID"] = "ID del lugar",
		["Place ID: "] = "ID del lugar: ",
		["Play Emote"] = "Reproducir emote",
		["Play Music"] = "Reproducir música",
		["Player"] = "Jugador",
		["Players: %d / %d"] = "Jugadores: %d / %d",
		["Players: ..."] = "Jugadores: ...",
		["Rain"] = "Lluvia",
		["Rain Amount"] = "Cantidad de lluvia",
		["Rain Sound"] = "Sonido de lluvia",
		["Rain Sound ID"] = "ID del sonido de lluvia",
		["Skybox"] = "Skybox",
		["Custom Skybox"] = "Skybox personalizado",
		["Skybox Preset"] = "Preset de skybox",
		["Replaces the game's sky with the preset below. Turning it off restores the original sky."] = "Reemplaza el cielo del juego con el preset de abajo. Al apagarlo se restaura el cielo original.",
		["Failed to load the skybox images."] = "No se pudieron cargar las imágenes del skybox.",
		["Copy Site URL"] = "Copiar URL del sitio",
		["Site URL copied: "] = "URL del sitio copiada: ",
		["Avatar Sync"] = "Sincronizar avatar",
		["Sync Target"] = "Objetivo de sincronización",
		["Refresh Players"] = "Actualizar jugadores",
		["Enable Avatar Sync"] = "Activar sincronización de avatar",
		["Include Others"] = "Incluir a otros jugadores",
		["Also change other players' avatars on your screen."] = "También cambia los avatares de otros jugadores en tu pantalla.",
		["Restore Avatars"] = "Restaurar avatares",
				["Sounds"] = "Sonidos",
		["Misc"] = "Otros",
		["Landing Effect"] = "Efecto de aterrizaje",
		["Shows a shockwave ring where you land after jumping or falling."] = "Muestra un anillo de onda expansiva donde aterrizas tras saltar o caer.",
		["Rainbow Landing"] = "Aterrizaje arcoíris",
		["Landing Color (when rainbow is off)"] = "Color de aterrizaje (sin arcoíris)",
		["Landing Color"] = "Color de aterrizaje",
		["Car Mode"] = "Modo coche",
		["Hides your body and puts a car that follows you. Local visual only."] = "Oculta tu cuerpo y muestra un coche que te sigue. Solo visual local.",
		["Rainbow Car"] = "Coche arcoíris",
		["Car Color (when rainbow is off)"] = "Color del coche (sin arcoíris)",
		["Car Color"] = "Color del coche",
		["Self Box (see your body)"] = "Caja propia (ver tu cuerpo)",
		["Draws a box around your own body so you can see where you are while invisible."] = "Dibuja una caja alrededor de tu cuerpo para que veas dónde estás aunque seas invisible.",
		["Pick a Sound"] = "Elige un sonido",
		["Preview & Copy"] = "Vista previa y copia",
		["Sound (searchable)"] = "Sonido (con búsqueda)",
		["%d sounds to choose from. Type to filter."] = "%d sonidos para elegir. Escribe para filtrar.",
		["Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."] = "Reproduce el sonido seleccionado con Vista previa a la derecha, o cópialo con Copiar. Los sonidos sin nombre se imprimen en la salida cuando se encuentra su nombre en el Marketplace.",
		["Volume"] = "Volumen",
		["Saved tracks"] = "Pistas guardadas",
		["Save"] = "Guardar",
		["Delete"] = "Eliminar",
		["Deleted: "] = "Eliminada: ",
		["Failed to delete: "] = "No se pudo eliminar: ",
		["delfile is not available."] = "delfile no está disponible.",
		["Pick a track to loop it. Pick a track and press Delete to remove it."] = "Repite la pista elegida. Elígela y pulsa Delete para eliminarla.",
		["Delete the track picked in the dropdown (double-click)"] = "Elimina la pista elegida en el menú (doble clic)",
		["ON: loop the picked track. OFF: stop."] = "ON: repite la pista elegida. OFF: detener.",
		["Loop"] = "Bucle",
		["When on, the previewed sound repeats."] = "Cuando está activado, el sonido de vista previa se repite.",
		["↻ Reload .son (GitHub)"] = "↻ Recargar .son (GitHub)",
		[".son Reload"] = "Recarga de .son",
		["%d new sounds added (total %d)"] = "Se añadieron %d sonidos nuevos (total %d)",
		["No new sounds found (total %d)"] = "No se encontraron sonidos nuevos (total %d)",
		["Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."] = "Vuelve a leer hit_kill_sounds.son de GitHub y añade los ID nuevos a la lista.",
		["▶ Preview (press again to stop)"] = "▶ Vista previa (pulsa de nuevo para parar)",
		["Plays the selected sound. Press again while it is playing to stop."] = "Reproduce el sonido seleccionado. Pulsa de nuevo mientras suena para pararlo.",
		["■ Stop"] = "■ Parar",
		["Stops the preview."] = "Detiene la vista previa.",
		["Copy ID only (no rbxassetid://)"] = "Copiar solo el ID (sin rbxassetid://)",
		["When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."] = "Activado: solo el ID numérico. Desactivado: en forma rbxassetid://ID.",
		["Copy: rbxassetid://ID"] = "Copiar: rbxassetid://ID",
		["Copies the selected sound as rbxassetid://ID."] = "Copia el sonido seleccionado como rbxassetid://ID.",
		["Custom ID (try sounds not in the list)"] = "ID personalizado (prueba sonidos fuera de la lista)",
		["▶ Preview Custom ID"] = "▶ Vista previa del ID personalizado",
		["Plays the sound for the ID entered above."] = "Reproduce el sonido del ID introducido arriba.",
		["Copy: Custom ID"] = "Copiar: ID personalizado",
		["Copies the ID entered above with rbxassetid://."] = "Copia el ID introducido arriba con rbxassetid://.",
		["About unnamed sounds: their display name in the list is the ID itself. When a Marketplace name is found, it is printed to the output as \"ID = Name\"."] = "Sobre los sonidos sin nombre: su nombre en la lista es el propio ID. Cuando se encuentra un nombre en el Marketplace, se imprime en la salida como \"ID = Nombre\".",
		["No sound selected"] = "Ningún sonido seleccionado",
		["Pick one from the dropdown, or enter a custom ID."] = "Elige uno de la lista o introduce un ID personalizado.",
		["Stopped"] = "Detenido",
		["Playing"] = "Reproduciendo",
		["Cannot copy"] = "No se puede copiar",
		["Select a sound first."] = "Primero selecciona un sonido.",
		["Copied"] = "Copiado",
		["Copy failed"] = "Error al copiar",
		["setclipboard is not available here"] = "setclipboard no está disponible aquí",
		["Printed the ID to the output:"] = "ID impreso en la salida:",
				["Vehicle"] = "Vehículo",
		["Rainbow Box"] = "Caja arcoíris",
		["Box Color (when rainbow is off)"] = "Color de la caja (sin arcoíris)",
		["Box Color"] = "Color de la caja",
		["Failed to load the vehicle model."] = "No se pudo cargar el modelo del vehículo.",
				["Effect Type"] = "Tipo de efecto",
				["Show Joints"] = "Mostrar articulaciones",
		["Rainbow Joints"] = "Articulaciones arcoíris",
		["Joint Color"] = "Color de las articulaciones",
		["Draws your joints as a skeleton so you can see where you are while invisible."] = "Dibuja tus articulaciones como un esqueleto para que veas dónde estás mientras eres invisible",
		["Joint Color (when rainbow is off)"] = "Color de las articulaciones (sin arcoíris)",
				["Intro Music"] = "Música de intro",
		["Intro Song"] = "Canción de intro",
		["Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."] = "Se reproduce una vez al iniciar el hub. Las canciones se descargan del repositorio Script-Asset en GitHub",
		["▶ Preview"] = "▶ Escuchar",
		["Proximity Environment"] = "Reflejar ambiente cercano",
		["When another script user is near, their rain, snow, skybox and shader apply to you."] = "Cuando otro usuario del script está cerca, su lluvia, nieve, skybox y shader se aplican a ti",
				["About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."] = "Sobre los sonidos sin nombre: los sonidos que se muestran como ID obtienen su nombre automáticamente y se actualiza la lista",
				["Headless"] = "Sin cabeza",
		["Makes your head invisible. Local visual only."] = "Hace tu cabeza invisible. Solo visual local.",
		["Shows the horns picked below. Local visual only."] = "Muestra los cuernos elegidos abajo. Solo visual local.",
		["Which horns to equip. Changing this while Horns is on swaps the horns right away."] = "Qué cuernos equipar. Cambiarlo con los cuernos activados los cambia al instante.",
["Target not found."] = "Objetivo no encontrado.",
		["Peer"] = "Pares",
		["Skybox Source"] = "Origen del skybox",
		["Profile Message"] = "Mensaje de perfil",
		["Write a short bio"] = "Escribe una breve bio",
		["Peer Music"] = "Música de pares",
		["Peer Music Volume"] = "Volumen de música de pares",
		["Peer Chat"] = "Chat entre pares",
		["Send"] = "Enviar",
		["Message"] = "Mensaje",
		["No messages yet."] = "Aún no hay mensajes.",
		["Peer Sync"] = "Sincronización entre pares",
		["Enable Peer Sync"] = "Activar sincronización entre pares",
		["Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."] = "Comparte tu estado de efectos con otros usuarios del script en este servidor a través del servidor de sincronización y reproduce los suyos en tu pantalla.",
		["HTTP requests are not supported by this executor."] = "Este ejecutor no admite solicitudes HTTP.",
		["Peer sync needs a server with a JobId."] = "La sincronización entre pares necesita un servidor con JobId.",
		["Peers connected: %d"] = "Pares conectados: %d",
		["Not connected"] = "Sin conexión",
		["On your screen, you (and optionally everyone) wear the target's avatar. Other players don't see this."] = "Solo en tu pantalla, tú (y opcionalmente todos) llevan el avatar del objetivo. Los demás no lo ven.",
		["Rain Sound Volume"] = "Volumen del sonido de lluvia",
		["Rainbow (cycles through colors)"] = "Arcoíris (cicla colores)",
		["Rainbow Halo"] = "Halo arcoíris",
		["Rainbow Speed"] = "Velocidad del arcoíris",
		["Rainbow Trail"] = "Estela arcoíris",
		["Rainbow Wings"] = "Alas arcoíris",
		["Refresh Counts"] = "Actualizar conteos",
		["Rejoin"] = "Volver a unirse",
		["Resolution Stretch (vertical)"] = "Estiramiento de resolución (vertical)",
		["Rotating Crosshair (screen center)"] = "Mira giratoria (centro de la pantalla)",
		["Changes the UI language and reloads automatically."] = "Cambia el idioma de la IU y recarga automáticamente.",
		["Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."] = "Escala el eje Y de la cámara cada frame, estirando la vista verticalmente. 1.0 = sin estirar; valores menores estiran más.",
		["Screen & Appearance"] = "Pantalla y apariencia",
		["Search Emotes"] = "Buscar emotes",
		["Search Emotes by Name"] = "Buscar emotes por nombre",
		["Search Results (pick to set the ID)"] = "Resultados (elige para fijar el ID)",
		["Server"] = "Servidor",
		["Server Hop"] = "Cambiar de servidor",
		["Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."] = "Pone cada parte de tu personaje en material ForceField. Solo visual local; al apagarlo se restauran los materiales originales.",
		["Shader Preset"] = "Preset de shader",
		["Shaders & Weather"] = "Shaders y clima",
		["Show On-Screen Text (off by default)"] = "Mostrar texto en pantalla (apagado por defecto)",
		["Skips to the next track if one is playing."] = "Salta a la siguiente pista si hay una sonando.",
		["Snow"] = "Nieve",
		["Snow Amount"] = "Cantidad de nieve",
		["Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."] = "Invoca maniquíes de Tung Tung Tung Sahur, Brr Brr Patapim y 67 Brainrot que te siguen y copian tus animaciones. Solo local.",
		["Stretch Scale"] = "Escala de estiramiento",
		["Teleport back into this same server"] = "Te teletransporta al mismo servidor",
		["Teleport to a different public server"] = "Te teletransporta a otro servidor público",
		["Teleporting to another server..."] = "Teletransportando a otro servidor...",
		["Trail"] = "Estela",
		["Trail Color"] = "Color de la estela",
		["Trail Color (when rainbow is off)"] = "Color de la estela (sin arcoíris)",
		["Trail Length (lifetime)"] = "Longitud de la estela (duración)",
		["Turning it off resets reflectance to 0 (including parts that originally had reflectance)."] = "Al apagarlo, la reflectancia se reinicia a 0 (incluidas las partes que ya tenían).",
		["Type the text to show"] = "Escribe el texto a mostrar",
		["UI Settings"] = "Ajustes de IU",
		["Unload"] = "Descargar",
		["User ID: "] = "ID de usuario: ",
		["Visuals"] = "Visuales",
		["Visuals + ForceField Material"] = "Visuales + Material ForceField",
		["Web view is not available here, so the invite link was copied instead."] = "La vista web no está disponible aquí, así que se copió el enlace de invitación.",
		["Web view is not available in this environment."] = "La vista web no está disponible en este entorno.",
		["When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."] = "Al activarlo, todo el texto de la IU se vuelve Arcade. Vuelve a unirte para restaurar el texto ya cambiado.",
		["Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away."] = "Qué cuernos equipa la función Sin cabeza. Cambiarlo con la función activa los cambia al instante.",
		["Wing Amount"] = "Cantidad de alas",
		["Wing Color (when rainbow is off)"] = "Color de las alas (sin arcoíris)",
		["e.g. Gangnam"] = "ej. Gangnam",
		["setclipboard is not available in this environment."] = "setclipboard no está disponible en este entorno.",
		["turtlemusic - Now Playing"] = "turtlemusic - Reproduciendo",
		["unknown"] = "desconocido",
		["Teleport"] = "Teletransporte",
		["Auto Reload on Teleport"] = "Recargar al teletransportarse",
		["Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."] = "Vuelve a ejecutar este script tras teletransportarte a otro lugar o servidor. Al desactivarlo se deja de añadir a la cola, pero el código ya encolado se ejecutará una vez.",
		["Custom Queue Code"] = "Código personalizado en cola",
		["Auto Queue Custom Code"] = "Encolar código automáticamente",
		["Queue Now"] = "Añadir a la cola ahora",
		["Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."] = "El código en cola se ejecuta tras el teletransporte. Con la cola automática activada, se vuelve a encolar cada vez que se carga este script.",
		["Teleport Queue"] = "Cola de teletransporte",
		["Script queued. It will re-run after teleport."] = "Script en cola. Se ejecutará tras el teletransporte.",
		["Code queued for teleport."] = "Código en cola para el teletransporte.",
		["queue_on_teleport is not supported by this executor."] = "Este executor no admite queue_on_teleport.",
		["Enter code first."] = "Primero introduce el código.",
		["Spawn as Character"] = "Aparecer como personaje",
		["Character"] = "Personaje",
		["Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."] = "Oculta tu personaje y pone un maniquí Brainrot en su lugar, copiando tus animaciones. Quienes usen este script también lo verán.",
		["Your info, server info and Discord server."] = "Tu información, el servidor y el servidor de Discord.",
		["Wings, halo, trail, shaders, skybox and more."] = "Alas, halo, estela, shaders, skybox y más.",
		["Brainrot followers, spawn as a character and emotes."] = "Seguidores Brainrot, aparecer como personaje y gestos.",
		["Hit/kill sounds and turtlemusic."] = "Sonidos de impacto y turtlemusic.",
		["See other script users' effects and chat."] = "Efectos de otros usuarios del script y chat.",
		["Menu, peer sync, teleport queue and intro music."] = "Menú, sincronización entre pares, cola de teletransporte y música de intro.",
		["Theme and config settings."] = "Tema y configuración.",
		["Rotation Offset"] = "Desplazamiento de rotación",
		["Spin"] = "Girar",
		["Spin Speed"] = "Velocidad de giro",
		["Accessories"] = "Accesorios",
		["Equip catalog accessories on your character. Local only."] = "Equipa accesorios del catálogo en tu personaje. Solo local.",
		["Equip catalog accessories on your character. Peers running this script see them too."] = "Equipa accesorios del catálogo en tu personaje. Los pares con este script también los ven.",
		["Korblox Legs"] = "Piernas Korblox",
		["Equip the Korblox Deathspeaker legs. Peers running this script see them too."] = "Equipa las piernas de Korblox Deathspeaker. Los pares con este script también las ven.",
		["AI Story"] = "Historia IA",
		["Story Prompt"] = "Inicio",
		["Generate Story"] = "Generar historia",
		["A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."] = "Una IA japonesa pequeña genera una historia simple. Los pesos se descargan de GitHub la primera vez",
		["Press Generate to load the AI."] = "Pulsa Generar para cargar la IA",
		["Generating..."] = "Generando...",
		["Translating..."] = "Traduciendo...",
		["Story Language"] = "Idioma de la historia",
		["Translation error"] = "Error de traducción",
		["Translation rate limited (429). Wait a bit and try again."] = "Traducción limitada (429). Espera un poco e inténtalo de nuevo",
		["Translation failed. Showing Japanese."] = "La traducción falló. Mostrando japonés",
		["Done."] = "Listo",
		["FOV Changer"] = "Cambiador de FOV",
		["Field of View"] = "Campo de visión (FOV)",
		["Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."] = "Reescribe el FOV de la cámara en cada fotograma. Al apagarlo vuelve al FOV inicial del juego",
		["Applied live while FOV Changer is on."] = "Se aplica en vivo mientras el cambiador de FOV está activo.",
		["Streamer Mode"] = "Modo streamer",
		["Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."] = "Oculta nombres, ID de usuario e ID del servidor como Turtle_Protect, incluidos los nombres en el juego. Solo visual local",
		["Script Analyzer"] = "Analizador de scripts",
		["Script URL"] = "URL del script",
		["Analyze Script"] = "Analizar script",
		["Copy Report"] = "Copiar informe",
		["No report yet."] = "Aún no hay informe.",
		["Report copied."] = "Informe copiado.",
		["Enter a script URL first."] = "Primero introduce la URL del script.",
		["Analyzing..."] = "Analizando...",
		["Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."] = "Ejecuta un script en un entorno interceptado. Las solicitudes externas se registran y se bloquean con respuestas ficticias; el informe completo va a la consola.",
		["Safety"] = "Seguridad",
		["Peer chat and safety tools."] = "Chat entre pares y herramientas de seguridad.",
		["Anti-Logger"] = "Anti-Logger",
		["Blocked a logger/webhook request: "] = "Solicitud de logger/webhook bloqueada: ",
		["Blocks known logger and webhook destinations and notifies you. Active from startup."] = "Bloquea destinos conocidos de logger y webhook y avisa. Activo desde el inicio.",
		["Script Code"] = "Código del script",
		["Enter script code first."] = "Primero introduce el código del script.",
		["Script analyzer and anti-logger."] = "Analizador de scripts y anti-logger.",
		["Active from startup. Hooks: "] = "Activo desde el inicio. Hooks: ",
		["none available on this executor"] = "no disponible en este executor",
		["Hook: game HttpGet (__namecall)"] = "Hook: game HttpGet (__namecall)",
		["Block: Webhooks"] = "Bloquear: Webhooks",
		["Block: Logger Sites"] = "Bloquear: sitios logger",
		["Block: IP Lookup APIs"] = "Bloquear: APIs de IP",
		["Weather"] = "Clima",
		["Weather Amount"] = "Cantidad de clima",
		["Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."] = "Elige lluvia, nieve, tormenta, hojas caídas o pétalos de cerezo. Solo visual local.",
		["⏭ Next Track"] = "⏭ Siguiente pista",
	},
	pt = {
		["Angel Color"] = "Cor das asas",
		["Angel Wings"] = "Asas de anjo",
		["Applied live while Resolution Stretch is on."] = "Aplicado ao vivo enquanto o alongamento está ativo.",
		["Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."] = "Aplica o preset de pós-processamento abaixo. Usa efeitos próprios em Lighting; os do jogo não são tocados.",
		["Arcade Font for All UI Text"] = "Fonte Arcade para todo o texto da IU",
		["Audio asset ID"] = "ID do áudio",
		["Brainrot Followers (3 dummies)"] = "Seguidores Brainrot (3 bonecos)",
		["Cannot play in this environment: listfiles is not available."] = "Não é possível tocar neste ambiente: listfiles não está disponível.",
		["Copied the Job ID."] = "ID do servidor copiado.",
		["Copied the Place ID."] = "ID do local copiado.",
		["Copy Invite Link"] = "Copiar link de convite",
		["Copy Job ID"] = "Copiar ID do servidor",
		["Copy Place ID"] = "Copiar ID do local",
		["Copy this place's ID"] = "Copia o ID deste local",
		["Copy this server's Job ID"] = "Copia o ID deste servidor",
		["Corner Radius"] = "Raio dos cantos",
		["Custom Cursor"] = "Cursor personalizado",
		["DPI Scale"] = "Escala DPI",
		["Discord Server"] = "Servidor do Discord",
		["Effects"] = "Efeitos",
		["Emote Animation ID"] = "ID da animação do emote",
		["Emote Player"] = "Reprodutor de emotes",
		["Emote Speed"] = "Velocidade do emote",
		["Emote catalog is not loaded yet."] = "O catálogo de emotes ainda não foi carregado.",
		["Emote catalog: %d emotes loaded. Search by name below."] = "Catálogo de emotes: %d carregados. Pesquise pelo nome abaixo.",
		["Emote catalog: failed to load (manual ID still works)."] = "Catálogo de emotes: falha ao carregar (o ID manual ainda funciona).",
		["Emote catalog: loading..."] = "Catálogo de emotes: carregando...",
		["Enable Shader"] = "Ativar shader",
		["Executor: "] = "Executor: ",
		["FPS: "] = "FPS: ",
		["FPS: ..."] = "FPS: ...",
		["ForceField Material (whole character)"] = "Material ForceField (personagem inteiro)",
		["Gloss (max reflectance on all parts)"] = "Brilho (reflexo máximo em tudo)",
		["Halo"] = "Halo",
		["Halo Amount"] = "Quantidade de halo",
		["Halo Color"] = "Cor do halo",
		["Halo Color (when rainbow is off)"] = "Cor do halo (sem arco-íris)",
		["Headless + Horns"] = "Sem cabeça + chifres",
		["Home"] = "Início",
		["Horns"] = "Chifres",
		["Invite link copied: "] = "Link de convite copiado: ",
		["Job ID"] = "ID do servidor",
		["Job ID: "] = "ID do servidor: ",
		["Language"] = "Idioma",
		["Language saved. Reloading..."] = "Idioma salvo. Recarregando...",
		["Loading..."] = "Carregando...",
		["Loops rain ambience while Rain is on."] = "Repete o ambiente de chuva enquanto a chuva está ativa.",
		["Loops the emote animation below on your character. Turning it off stops the emote."] = "Repete a animação de emote abaixo no seu personagem. Desligar para o emote.",
		["Makes your head invisible and adds the horns picked below. Local visual only."] = "Torna sua cabeça invisível e adiciona os chifres escolhidos abaixo. Apenas visual local.",
		["Map: "] = "Mapa: ",
		["Map: ..."] = "Mapa: ...",
		["Members: "] = "Membros: ",
		["Members: ..."] = "Membros: ...",
		["Members: failed to load"] = "Membros: falha ao carregar",
		["Menu"] = "Menu",
		["Menu bind"] = "Tecla do menu",
		["Menu keybind"] = "Atalho do menu",
		["Music Volume"] = "Volume da música",
		["No emotes matched that name."] = "Nenhum emote corresponde a esse nome.",
		["No music files found in the turtlemusic folder."] = "Nenhum arquivo de música encontrado na pasta turtlemusic.",
		["No other server was found."] = "Nenhum outro servidor foi encontrado.",
		["Notification Side"] = "Lado das notificações",
		["On-Screen Text"] = "Texto na tela",
		["Online: "] = "Online: ",
		["Online: ..."] = "Online: ...",
		["Online: failed to load"] = "Online: falha ao carregar",
		["Open Keybind Menu"] = "Abrir menu de atalhos",
		["Particle rain that follows you. Local visual only."] = "Chuva de partículas que segue você. Apenas visual local.",
		["Particle snow that follows you. Local visual only."] = "Neve de partículas que segue você. Apenas visual local.",
		["Ping: "] = "Ping: ",
		["Ping: ..."] = "Ping: ...",
		["Place ID"] = "ID do local",
		["Place ID: "] = "ID do local: ",
		["Play Emote"] = "Reproduzir emote",
		["Play Music"] = "Tocar música",
		["Player"] = "Jogador",
		["Players: %d / %d"] = "Jogadores: %d / %d",
		["Players: ..."] = "Jogadores: ...",
		["Rain"] = "Chuva",
		["Rain Amount"] = "Quantidade de chuva",
		["Rain Sound"] = "Som da chuva",
		["Rain Sound ID"] = "ID do som da chuva",
		["Skybox"] = "Skybox",
		["Custom Skybox"] = "Skybox personalizado",
		["Skybox Preset"] = "Preset de skybox",
		["Replaces the game's sky with the preset below. Turning it off restores the original sky."] = "Substitui o céu do jogo pelo preset abaixo. Desligar restaura o céu original.",
		["Failed to load the skybox images."] = "Não foi possível carregar as imagens do skybox.",
		["Copy Site URL"] = "Copiar URL do site",
		["Site URL copied: "] = "URL do site copiada: ",
		["Avatar Sync"] = "Sincronizar avatar",
		["Sync Target"] = "Alvo de sincronização",
		["Refresh Players"] = "Atualizar jogadores",
		["Enable Avatar Sync"] = "Ativar sincronização de avatar",
		["Include Others"] = "Incluir outros jogadores",
		["Also change other players' avatars on your screen."] = "Também muda os avatares de outros jogadores na sua tela.",
		["Restore Avatars"] = "Restaurar avatares",
				["Sounds"] = "Sons",
		["Misc"] = "Outros",
		["Landing Effect"] = "Efeito de pouso",
		["Shows a shockwave ring where you land after jumping or falling."] = "Mostra um anel de onda de choque onde você pousa após pular ou cair.",
		["Rainbow Landing"] = "Pouso arco-íris",
		["Landing Color (when rainbow is off)"] = "Cor do pouso (sem arco-íris)",
		["Landing Color"] = "Cor do pouso",
		["Car Mode"] = "Modo carro",
		["Hides your body and puts a car that follows you. Local visual only."] = "Oculta seu corpo e mostra um carro que te segue. Apenas visual local.",
		["Rainbow Car"] = "Carro arco-íris",
		["Car Color (when rainbow is off)"] = "Cor do carro (sem arco-íris)",
		["Car Color"] = "Cor do carro",
		["Self Box (see your body)"] = "Caixa própria (ver seu corpo)",
		["Draws a box around your own body so you can see where you are while invisible."] = "Desenha uma caixa ao redor do seu corpo para você ver onde está mesmo invisível.",
		["Pick a Sound"] = "Escolha um som",
		["Preview & Copy"] = "Prévia e cópia",
		["Sound (searchable)"] = "Som (pesquisável)",
		["%d sounds to choose from. Type to filter."] = "%d sons para escolher. Digite para filtrar.",
		["Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."] = "Toque o som selecionado com Prévia à direita, ou copie com Copiar. Sons sem nome são impressos na saída quando o nome é encontrado no Marketplace.",
		["Volume"] = "Volume",
		["Saved tracks"] = "Faixas salvas",
		["Save"] = "Salvar",
		["Delete"] = "Excluir",
		["Deleted: "] = "Excluída: ",
		["Failed to delete: "] = "Falha ao excluir: ",
		["delfile is not available."] = "delfile não está disponível.",
		["Pick a track to loop it. Pick a track and press Delete to remove it."] = "Repete a faixa escolhida. Escolha e pressione Delete para excluir.",
		["Delete the track picked in the dropdown (double-click)"] = "Exclui a faixa escolhida no menu (clique duplo)",
		["ON: loop the picked track. OFF: stop."] = "ON: repete a faixa escolhida. OFF: parar.",
		["Loop"] = "Repetir",
		["When on, the previewed sound repeats."] = "Quando ativado, o som da prévia se repete.",
		["↻ Reload .son (GitHub)"] = "↻ Recarregar .son (GitHub)",
		[".son Reload"] = "Recarga do .son",
		["%d new sounds added (total %d)"] = "%d novos sons adicionados (total %d)",
		["No new sounds found (total %d)"] = "Nenhum som novo encontrado (total %d)",
		["Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."] = "Relê hit_kill_sounds.son do GitHub e adiciona novos IDs à lista.",
		["▶ Preview (press again to stop)"] = "▶ Prévia (pressione de novo para parar)",
		["Plays the selected sound. Press again while it is playing to stop."] = "Toca o som selecionado. Pressione de novo enquanto toca para parar.",
		["■ Stop"] = "■ Parar",
		["Stops the preview."] = "Para a prévia.",
		["Copy ID only (no rbxassetid://)"] = "Copiar só o ID (sem rbxassetid://)",
		["When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."] = "Ativado: só o ID numérico. Desativado: no formato rbxassetid://ID.",
		["Copy: rbxassetid://ID"] = "Copiar: rbxassetid://ID",
		["Copies the selected sound as rbxassetid://ID."] = "Copia o som selecionado como rbxassetid://ID.",
		["Custom ID (try sounds not in the list)"] = "ID personalizado (teste sons fora da lista)",
		["▶ Preview Custom ID"] = "▶ Prévia do ID personalizado",
		["Plays the sound for the ID entered above."] = "Toca o som do ID inserido acima.",
		["Copy: Custom ID"] = "Copiar: ID personalizado",
		["Copies the ID entered above with rbxassetid://."] = "Copia o ID inserido acima com rbxassetid://.",
		["About unnamed sounds: their display name in the list is the ID itself. When a Marketplace name is found, it is printed to the output as \"ID = Name\"."] = "Sobre sons sem nome: o nome exibido na lista é o próprio ID. Quando um nome é encontrado no Marketplace, ele é impresso na saída como \"ID = Nome\".",
		["No sound selected"] = "Nenhum som selecionado",
		["Pick one from the dropdown, or enter a custom ID."] = "Escolha um da lista ou insira um ID personalizado.",
		["Stopped"] = "Parado",
		["Playing"] = "Tocando",
		["Cannot copy"] = "Não é possível copiar",
		["Select a sound first."] = "Selecione um som primeiro.",
		["Copied"] = "Copiado",
		["Copy failed"] = "Falha ao copiar",
		["setclipboard is not available here"] = "setclipboard não está disponível aqui",
		["Printed the ID to the output:"] = "ID impresso na saída:",
				["Vehicle"] = "Veículo",
		["Rainbow Box"] = "Caixa arco-íris",
		["Box Color (when rainbow is off)"] = "Cor da caixa (sem arco-íris)",
		["Box Color"] = "Cor da caixa",
		["Failed to load the vehicle model."] = "Falha ao carregar o modelo do veículo.",
				["Effect Type"] = "Tipo de efeito",
				["Show Joints"] = "Mostrar articulações",
		["Rainbow Joints"] = "Articulações arco-íris",
		["Joint Color"] = "Cor das articulações",
		["Draws your joints as a skeleton so you can see where you are while invisible."] = "Desenha suas articulações como um esqueleto para você ver onde está enquanto invisível",
		["Joint Color (when rainbow is off)"] = "Cor das articulações (sem arco-íris)",
				["Intro Music"] = "Música de Introdução",
		["Intro Song"] = "Música de introdução",
		["Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."] = "Toca uma vez ao iniciar o hub. As músicas são baixadas do repositório Script-Asset no GitHub",
		["▶ Preview"] = "▶ Ouvir",
		["Proximity Environment"] = "Refletir ambiente próximo",
		["When another script user is near, their rain, snow, skybox and shader apply to you."] = "Quando outro usuário do script está perto, a chuva, a neve, o skybox e o shader dele se aplicam a você",
				["About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."] = "Sobre sons sem nome: sons exibidos como ID têm o nome buscado automaticamente e a lista é atualizada",
				["Headless"] = "Sem cabeça",
		["Makes your head invisible. Local visual only."] = "Torna sua cabeça invisível. Apenas visual local.",
		["Shows the horns picked below. Local visual only."] = "Mostra os chifres escolhidos abaixo. Apenas visual local.",
		["Which horns to equip. Changing this while Horns is on swaps the horns right away."] = "Quais chifres equipar. Alterar com os chifres ativados troca na hora.",
["Target not found."] = "Alvo não encontrado.",
		["Peer"] = "Pares",
		["Skybox Source"] = "Origem do skybox",
		["Profile Message"] = "Mensagem de perfil",
		["Write a short bio"] = "Escreva uma bio curta",
		["Peer Music"] = "Música de pares",
		["Peer Music Volume"] = "Volume da música de pares",
		["Peer Chat"] = "Chat entre pares",
		["Send"] = "Enviar",
		["Message"] = "Mensagem",
		["No messages yet."] = "Ainda não há mensagens.",
		["Peer Sync"] = "Sincronização entre pares",
		["Enable Peer Sync"] = "Ativar sincronização entre pares",
		["Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."] = "Compartilha seu estado de efeitos com outros usuários do script neste servidor pelo servidor de sincronização e reproduz os deles na sua tela.",
		["HTTP requests are not supported by this executor."] = "Este executor não suporta requisições HTTP.",
		["Peer sync needs a server with a JobId."] = "A sincronização entre pares precisa de um servidor com JobId.",
		["Peers connected: %d"] = "Pares conectados: %d",
		["Not connected"] = "Não conectado",
		["On your screen, you (and optionally everyone) wear the target's avatar. Other players don't see this."] = "Apenas na sua tela, você (e opcionalmente todos) usa o avatar do alvo. Os outros não veem.",
		["Rain Sound Volume"] = "Volume do som da chuva",
		["Rainbow (cycles through colors)"] = "Arco-íris (cicla cores)",
		["Rainbow Halo"] = "Halo arco-íris",
		["Rainbow Speed"] = "Velocidade do arco-íris",
		["Rainbow Trail"] = "Rastro arco-íris",
		["Rainbow Wings"] = "Asas arco-íris",
		["Refresh Counts"] = "Atualizar contagens",
		["Rejoin"] = "Entrar novamente",
		["Resolution Stretch (vertical)"] = "Alongamento de resolução (vertical)",
		["Rotating Crosshair (screen center)"] = "Mira giratória (centro da tela)",
		["Changes the UI language and reloads automatically."] = "Muda o idioma da IU e recarrega automaticamente.",
		["Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."] = "Escala o eixo Y da câmera a cada frame, esticando a vista verticalmente. 1.0 = sem esticar; valores menores esticam mais.",
		["Screen & Appearance"] = "Tela e aparência",
		["Search Emotes"] = "Pesquisar emotes",
		["Search Emotes by Name"] = "Pesquisar emotes pelo nome",
		["Search Results (pick to set the ID)"] = "Resultados (escolha para definir o ID)",
		["Server"] = "Servidor",
		["Server Hop"] = "Trocar de servidor",
		["Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."] = "Define cada parte do seu personagem como material ForceField. Apenas visual local; desligar restaura os materiais originais.",
		["Shader Preset"] = "Preset de shader",
		["Shaders & Weather"] = "Shaders e clima",
		["Show On-Screen Text (off by default)"] = "Mostrar texto na tela (desligado por padrão)",
		["Skips to the next track if one is playing."] = "Pula para a próxima faixa se houver uma tocando.",
		["Snow"] = "Neve",
		["Snow Amount"] = "Quantidade de neve",
		["Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."] = "Invoca bonecos Tung Tung Tung Sahur, Brr Brr Patapim e 67 Brainrot que seguem você e copiam suas animações. Apenas local.",
		["Stretch Scale"] = "Escala de alongamento",
		["Teleport back into this same server"] = "Teleporta de volta ao mesmo servidor",
		["Teleport to a different public server"] = "Teleporta para outro servidor público",
		["Teleporting to another server..."] = "Teleportando para outro servidor...",
		["Trail"] = "Rastro",
		["Trail Color"] = "Cor do rastro",
		["Trail Color (when rainbow is off)"] = "Cor do rastro (sem arco-íris)",
		["Trail Length (lifetime)"] = "Comprimento do rastro (duração)",
		["Turning it off resets reflectance to 0 (including parts that originally had reflectance)."] = "Desligar redefine o reflexo para 0 (incluindo peças que já tinham reflexo).",
		["Type the text to show"] = "Digite o texto a mostrar",
		["UI Settings"] = "Config. de IU",
		["Unload"] = "Descarregar",
		["User ID: "] = "ID do usuário: ",
		["Visuals"] = "Visuais",
		["Visuals + ForceField Material"] = "Visuais + Material ForceField",
		["Web view is not available here, so the invite link was copied instead."] = "A visualização web não está disponível aqui, então o link de convite foi copiado.",
		["Web view is not available in this environment."] = "A visualização web não está disponível neste ambiente.",
		["When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."] = "Quando ligado, todo o texto da IU vira Arcade. Entre novamente para restaurar o texto já alterado.",
		["Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away."] = "Quais chifres o recurso Sem cabeça equipa. Mudar com ele ligado troca os chifres na hora.",
		["Wing Amount"] = "Quantidade de asas",
		["Wing Color (when rainbow is off)"] = "Cor das asas (sem arco-íris)",
		["e.g. Gangnam"] = "ex. Gangnam",
		["setclipboard is not available in this environment."] = "setclipboard não está disponível neste ambiente.",
		["turtlemusic - Now Playing"] = "turtlemusic - Tocando agora",
		["unknown"] = "desconhecido",
		["Teleport"] = "Teletransporte",
		["Auto Reload on Teleport"] = "Recarregar ao teletransportar",
		["Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."] = "Executa este script novamente após o teletransporte para outro lugar ou servidor. Desativar interrompe novas adições à fila, mas o código já na fila ainda será executado uma vez.",
		["Custom Queue Code"] = "Código personalizado da fila",
		["Auto Queue Custom Code"] = "Enfileirar código automaticamente",
		["Queue Now"] = "Adicionar à fila agora",
		["Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."] = "O código na fila é executado após o teletransporte. Com a fila automática ativada, ele volta à fila sempre que este script é carregado.",
		["Teleport Queue"] = "Fila de teletransporte",
		["Script queued. It will re-run after teleport."] = "Script na fila. Será executado após o teletransporte.",
		["Code queued for teleport."] = "Código na fila para o teletransporte.",
		["queue_on_teleport is not supported by this executor."] = "Este executor não suporta queue_on_teleport.",
		["Enter code first."] = "Insira o código primeiro.",
		["Spawn as Character"] = "Nascer como personagem",
		["Character"] = "Personagem",
		["Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."] = "Esconde seu personagem e coloca um boneco Brainrot no lugar, copiando suas animações. Quem usa este script também vê.",
		["Your info, server info and Discord server."] = "Suas informações, o servidor e o servidor do Discord.",
		["Wings, halo, trail, shaders, skybox and more."] = "Asas, halo, rastro, shaders, skybox e mais.",
		["Brainrot followers, spawn as a character and emotes."] = "Seguidores Brainrot, nascer como personagem e emotes.",
		["Hit/kill sounds and turtlemusic."] = "Sons de hit/kill e turtlemusic.",
		["See other script users' effects and chat."] = "Efeitos de outros usuários do script e chat.",
		["Menu, peer sync, teleport queue and intro music."] = "Menu, sincronização entre pares, fila de teletransporte e música de introdução.",
		["Theme and config settings."] = "Tema e configurações.",
		["Rotation Offset"] = "Deslocamento de rotação",
		["Spin"] = "Girar",
		["Spin Speed"] = "Velocidade de giro",
		["Accessories"] = "Acessórios",
		["Equip catalog accessories on your character. Local only."] = "Equipe acessórios do catálogo no seu personagem. Apenas local.",
		["Equip catalog accessories on your character. Peers running this script see them too."] = "Equipe acessórios do catálogo no seu personagem. Pares com este script também veem.",
		["Korblox Legs"] = "Pernas Korblox",
		["Equip the Korblox Deathspeaker legs. Peers running this script see them too."] = "Equipe as pernas do Korblox Deathspeaker. Pares com este script também veem.",
		["AI Story"] = "História IA",
		["Story Prompt"] = "Início",
		["Generate Story"] = "Gerar história",
		["A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."] = "Uma IA japonesa pequena gera uma história simples. Os pesos são baixados do GitHub na primeira vez",
		["Press Generate to load the AI."] = "Pressione Gerar para carregar a IA",
		["Generating..."] = "Gerando...",
		["Translating..."] = "Traduzindo...",
		["Story Language"] = "Idioma da história",
		["Translation error"] = "Erro de tradução",
		["Translation rate limited (429). Wait a bit and try again."] = "Tradução limitada (429). Aguarde um pouco e tente novamente",
		["Translation failed. Showing Japanese."] = "A tradução falhou. Mostrando japonês",
		["Done."] = "Concluído",
		["FOV Changer"] = "Alterador de FOV",
		["Field of View"] = "Campo de visão (FOV)",
		["Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."] = "Reescreve o FOV da câmera a cada quadro. Ao desligar volta ao FOV inicial do jogo",
		["Applied live while FOV Changer is on."] = "Aplicado ao vivo enquanto o alterador de FOV está ativo.",
		["Streamer Mode"] = "Modo streamer",
		["Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."] = "Oculta nomes, ID de usuário e ID do servidor como Turtle_Protect, incluindo os nomes no jogo. Apenas visual local",
		["Script Analyzer"] = "Analisador de scripts",
		["Script URL"] = "URL do script",
		["Analyze Script"] = "Analisar script",
		["Copy Report"] = "Copiar relatório",
		["No report yet."] = "Ainda sem relatório.",
		["Report copied."] = "Relatório copiado.",
		["Enter a script URL first."] = "Primeiro insira a URL do script.",
		["Analyzing..."] = "Analisando...",
		["Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."] = "Executa um script em ambiente interceptado. Requisições externas são registradas e bloqueadas com respostas falsas; o relatório completo vai ao console.",
		["Safety"] = "Segurança",
		["Peer chat and safety tools."] = "Chat entre pares e ferramentas de segurança.",
		["Anti-Logger"] = "Anti-Logger",
		["Blocked a logger/webhook request: "] = "Requisição de logger/webhook bloqueada: ",
		["Blocks known logger and webhook destinations and notifies you. Active from startup."] = "Bloqueia destinos conhecidos de logger e webhook e avisa. Ativo desde a inicialização.",
		["Script Code"] = "Código do script",
		["Enter script code first."] = "Primeiro insira o código do script.",
		["Script analyzer and anti-logger."] = "Analisador de scripts e anti-logger.",
		["Active from startup. Hooks: "] = "Ativo desde a inicialização. Hooks: ",
		["none available on this executor"] = "indisponível neste executor",
		["Hook: game HttpGet (__namecall)"] = "Hook: game HttpGet (__namecall)",
		["Block: Webhooks"] = "Bloquear: Webhooks",
		["Block: Logger Sites"] = "Bloquear: sites logger",
		["Block: IP Lookup APIs"] = "Bloquear: APIs de IP",
		["Weather"] = "Clima",
		["Weather Amount"] = "Quantidade do clima",
		["Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."] = "Escolha chuva, neve, tempestade, folhas caindo ou pétalos de cerejeira. Apenas visual local.",
		["⏭ Next Track"] = "⏭ Próxima faixa",
	},
	ru = {
		["Angel Color"] = "Цвет крыльев",
		["Angel Wings"] = "Крылья ангела",
		["Applied live while Resolution Stretch is on."] = "Применяется в реальном времени, пока растяжение включено.",
		["Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."] = "Применяет пресет постобработки ниже. Использует свои эффекты в Lighting; эффекты игры не трогаются.",
		["Arcade Font for All UI Text"] = "Шрифт Arcade для всего текста интерфейса",
		["Audio asset ID"] = "ID аудио",
		["Brainrot Followers (3 dummies)"] = "Фолловеры Brainrot (3 манекена)",
		["Cannot play in this environment: listfiles is not available."] = "Нельзя воспроизвести в этой среде: listfiles недоступен.",
		["Copied the Job ID."] = "ID сервера скопирован.",
		["Copied the Place ID."] = "ID места скопирован.",
		["Copy Invite Link"] = "Копировать ссылку-приглашение",
		["Copy Job ID"] = "Копировать ID сервера",
		["Copy Place ID"] = "Копировать ID места",
		["Copy this place's ID"] = "Копирует ID этого места",
		["Copy this server's Job ID"] = "Копирует ID этого сервера",
		["Corner Radius"] = "Радиус углов",
		["Custom Cursor"] = "Свой курсор",
		["DPI Scale"] = "Масштаб DPI",
		["Discord Server"] = "Сервер Discord",
		["Effects"] = "Эффекты",
		["Emote Animation ID"] = "ID анимации эмоции",
		["Emote Player"] = "Плеер эмоций",
		["Emote Speed"] = "Скорость эмоции",
		["Emote catalog is not loaded yet."] = "Каталог эмоций ещё не загружен.",
		["Emote catalog: %d emotes loaded. Search by name below."] = "Каталог эмоций: загружено %d. Ищите по имени ниже.",
		["Emote catalog: failed to load (manual ID still works)."] = "Каталог эмоций: ошибка загрузки (ручной ID работает).",
		["Emote catalog: loading..."] = "Каталог эмоций: загрузка...",
		["Enable Shader"] = "Включить шейдер",
		["Executor: "] = "Исполнитель: ",
		["FPS: "] = "FPS: ",
		["FPS: ..."] = "FPS: ...",
		["ForceField Material (whole character)"] = "Материал ForceField (всё тело)",
		["Gloss (max reflectance on all parts)"] = "Глянец (макс. отражение всех частей)",
		["Halo"] = "Нимб",
		["Halo Amount"] = "Количество нимба",
		["Halo Color"] = "Цвет нимба",
		["Halo Color (when rainbow is off)"] = "Цвет нимба (без радуги)",
		["Headless + Horns"] = "Без головы + рога",
		["Home"] = "Главная",
		["Horns"] = "Рога",
		["Invite link copied: "] = "Ссылка-приглашение скопирована: ",
		["Job ID"] = "ID сервера",
		["Job ID: "] = "ID сервера: ",
		["Language"] = "Язык",
		["Language saved. Reloading..."] = "Язык сохранён. Перезагрузка...",
		["Loading..."] = "Загрузка...",
		["Loops rain ambience while Rain is on."] = "Зацикливает звук дождя, пока дождь включён.",
		["Loops the emote animation below on your character. Turning it off stops the emote."] = "Зацикливает анимацию эмоции ниже на вашем персонаже. Выключение останавливает её.",
		["Makes your head invisible and adds the horns picked below. Local visual only."] = "Делает голову невидимой и добавляет рога, выбранные ниже. Только локальный визуал.",
		["Map: "] = "Карта: ",
		["Map: ..."] = "Карта: ...",
		["Members: "] = "Участники: ",
		["Members: ..."] = "Участники: ...",
		["Members: failed to load"] = "Участники: ошибка загрузки",
		["Menu"] = "Меню",
		["Menu bind"] = "Клавиша меню",
		["Menu keybind"] = "Бинд меню",
		["Music Volume"] = "Громкость музыки",
		["No emotes matched that name."] = "Эмоций с таким именем не найдено.",
		["No music files found in the turtlemusic folder."] = "В папке turtlemusic нет музыкальных файлов.",
		["No other server was found."] = "Другой сервер не найден.",
		["Notification Side"] = "Сторона уведомлений",
		["On-Screen Text"] = "Текст на экране",
		["Online: "] = "Онлайн: ",
		["Online: ..."] = "Онлайн: ...",
		["Online: failed to load"] = "Онлайн: ошибка загрузки",
		["Open Keybind Menu"] = "Открыть меню биндов",
		["Particle rain that follows you. Local visual only."] = "Дождь из частиц, следующий за вами. Только локальный визуал.",
		["Particle snow that follows you. Local visual only."] = "Снег из частиц, следующий за вами. Только локальный визуал.",
		["Ping: "] = "Пинг: ",
		["Ping: ..."] = "Пинг: ...",
		["Place ID"] = "ID места",
		["Place ID: "] = "ID места: ",
		["Play Emote"] = "Играть эмоцию",
		["Play Music"] = "Играть музыку",
		["Player"] = "Игрок",
		["Players: %d / %d"] = "Игроки: %d / %d",
		["Players: ..."] = "Игроки: ...",
		["Rain"] = "Дождь",
		["Rain Amount"] = "Количество дождя",
		["Rain Sound"] = "Звук дождя",
		["Rain Sound ID"] = "ID звука дождя",
		["Skybox"] = "Скайбокс",
		["Custom Skybox"] = "Свой скайбокс",
		["Skybox Preset"] = "Пресет скайбокса",
		["Replaces the game's sky with the preset below. Turning it off restores the original sky."] = "Заменяет небо игры пресетом ниже. Выключение возвращает исходное небо.",
		["Failed to load the skybox images."] = "Не удалось загрузить изображения скайбокса.",
		["Copy Site URL"] = "Копировать URL сайта",
		["Site URL copied: "] = "URL сайта скопирован: ",
		["Avatar Sync"] = "Синхронизация аватара",
		["Sync Target"] = "Цель синхронизации",
		["Refresh Players"] = "Обновить список игроков",
		["Enable Avatar Sync"] = "Включить синхронизацию аватара",
		["Include Others"] = "Менять и других игроков",
		["Also change other players' avatars on your screen."] = "Также меняет аватары других игроков на вашем экране.",
		["Restore Avatars"] = "Вернуть аватары",
				["Sounds"] = "Звуки",
		["Misc"] = "Прочее",
		["Landing Effect"] = "Эффект приземления",
		["Shows a shockwave ring where you land after jumping or falling."] = "Показывает кольцо ударной волны в месте приземления после прыжка или падения.",
		["Rainbow Landing"] = "Радужное приземление",
		["Landing Color (when rainbow is off)"] = "Цвет приземления (когда радуга выкл.)",
		["Landing Color"] = "Цвет приземления",
		["Car Mode"] = "Режим машины",
		["Hides your body and puts a car that follows you. Local visual only."] = "Скрывает ваше тело и показывает следующую за вами машину. Только локальный эффект.",
		["Rainbow Car"] = "Радужная машина",
		["Car Color (when rainbow is off)"] = "Цвет машины (когда радуга выкл.)",
		["Car Color"] = "Цвет машины",
		["Self Box (see your body)"] = "Своя рамка (видеть своё тело)",
		["Draws a box around your own body so you can see where you are while invisible."] = "Рисует рамку вокруг вашего тела, чтобы вы видели, где находитесь, даже будучи невидимым.",
		["Pick a Sound"] = "Выбор звука",
		["Preview & Copy"] = "Прослушивание и копирование",
		["Sound (searchable)"] = "Звук (с поиском)",
		["%d sounds to choose from. Type to filter."] = "Всего звуков: %d. Введите текст для фильтра.",
		["Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."] = "Воспроизведите выбранный звук кнопкой прослушивания справа или скопируйте его. Звуки без названия выводятся в консоль, когда их название находится в Marketplace.",
		["Volume"] = "Громкость",
		["Saved tracks"] = "Сохранённые треки",
		["Save"] = "Сохранить",
		["Delete"] = "Удалить",
		["Deleted: "] = "Удалено: ",
		["Failed to delete: "] = "Не удалось удалить: ",
		["delfile is not available."] = "delfile недоступен.",
		["Pick a track to loop it. Pick a track and press Delete to remove it."] = "Повторяет выбранный трек. Выберите и нажмите Delete, чтобы удалить.",
		["Delete the track picked in the dropdown (double-click)"] = "Удалить выбранный в списке трек (двойной клик)",
		["ON: loop the picked track. OFF: stop."] = "ON: повтор выбранного трека. OFF: стоп.",
		["Loop"] = "Зацикливание",
		["When on, the previewed sound repeats."] = "Когда включено, звук при прослушивании повторяется.",
		["↻ Reload .son (GitHub)"] = "↻ Перезагрузить .son (GitHub)",
		[".son Reload"] = "Перезагрузка .son",
		["%d new sounds added (total %d)"] = "Добавлено новых звуков: %d (всего %d)",
		["No new sounds found (total %d)"] = "Новых звуков не найдено (всего %d)",
		["Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."] = "Перечитывает hit_kill_sounds.son с GitHub и добавляет новые ID в список.",
		["▶ Preview (press again to stop)"] = "▶ Прослушать (ещё раз — стоп)",
		["Plays the selected sound. Press again while it is playing to stop."] = "Воспроизводит выбранный звук. Нажмите ещё раз во время воспроизведения, чтобы остановить.",
		["■ Stop"] = "■ Стоп",
		["Stops the preview."] = "Останавливает прослушивание.",
		["Copy ID only (no rbxassetid://)"] = "Копировать только ID (без rbxassetid://)",
		["When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."] = "Включено — только числовой ID. Выключено — в виде rbxassetid://ID.",
		["Copy: rbxassetid://ID"] = "Копировать: rbxassetid://ID",
		["Copies the selected sound as rbxassetid://ID."] = "Копирует выбранный звук в виде rbxassetid://ID.",
		["Custom ID (try sounds not in the list)"] = "Свой ID (звуки не из списка)",
		["▶ Preview Custom ID"] = "▶ Прослушать свой ID",
		["Plays the sound for the ID entered above."] = "Воспроизводит звук по ID, введённому выше.",
		["Copy: Custom ID"] = "Копировать: свой ID",
		["Copies the ID entered above with rbxassetid://."] = "Копирует ID, введённый выше, с rbxassetid://.",
		["About unnamed sounds: their display name in the list is the ID itself. When a Marketplace name is found, it is printed to the output as \"ID = Name\"."] = "О звуках без названия: в списке отображается сам ID. Когда название находится в Marketplace, оно выводится в консоль как «ID = Название».",
		["No sound selected"] = "Звук не выбран",
		["Pick one from the dropdown, or enter a custom ID."] = "Выберите из списка или введите свой ID.",
		["Stopped"] = "Остановлено",
		["Playing"] = "Воспроизведение",
		["Cannot copy"] = "Нельзя скопировать",
		["Select a sound first."] = "Сначала выберите звук.",
		["Copied"] = "Скопировано",
		["Copy failed"] = "Ошибка копирования",
		["setclipboard is not available here"] = "setclipboard здесь недоступен",
		["Printed the ID to the output:"] = "ID выведен в консоль:",
				["Vehicle"] = "Транспорт",
		["Rainbow Box"] = "Радужная рамка",
		["Box Color (when rainbow is off)"] = "Цвет рамки (когда радуга выкл.)",
		["Box Color"] = "Цвет рамки",
		["Failed to load the vehicle model."] = "Не удалось загрузить модель транспорта.",
				["Effect Type"] = "Тип эффекта",
				["Show Joints"] = "Показывать суставы",
		["Rainbow Joints"] = "Радужные суставы",
		["Joint Color"] = "Цвет суставов",
		["Draws your joints as a skeleton so you can see where you are while invisible."] = "Рисует ваши суставы в виде скелета, чтобы вы видели, где находитесь, пока невидимы",
		["Joint Color (when rainbow is off)"] = "Цвет суставов (без радуги)",
				["Intro Music"] = "Музыка интро",
		["Intro Song"] = "Песня интро",
		["Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."] = "Воспроизводится один раз при запуске хаба. Файлы песен загружаются из репозитория Script-Asset на GitHub",
		["▶ Preview"] = "▶ Слушать",
		["Proximity Environment"] = "Отражать окружение рядом",
		["When another script user is near, their rain, snow, skybox and shader apply to you."] = "Когда другой пользователь скрипта рядом, его дождь, снег, скайбокс и шейдер применяются к вам",
				["About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."] = "О звуках без названия: для звуков, отображаемых как ID, название получается автоматически и добавляется в список",
				["Headless"] = "Без головы",
		["Makes your head invisible. Local visual only."] = "Делает вашу голову невидимой. Только локальный визуальный эффект.",
		["Shows the horns picked below. Local visual only."] = "Показывает рога, выбранные ниже. Только локальный визуальный эффект.",
		["Which horns to equip. Changing this while Horns is on swaps the horns right away."] = "Какие рога надеть. Изменение при включённых рогах сразу меняет их.",
["Target not found."] = "Цель не найдена.",
		["Peer"] = "Игроки",
		["Skybox Source"] = "Источник скайбокса",
		["Profile Message"] = "Сообщение профиля",
		["Write a short bio"] = "Напишите коротко о себе",
		["Peer Music"] = "Музыка игроков",
		["Peer Music Volume"] = "Громкость музыки игроков",
		["Peer Chat"] = "Чат игроков",
		["Send"] = "Отправить",
		["Message"] = "Сообщение",
		["No messages yet."] = "Пока нет сообщений.",
		["Peer Sync"] = "Синхронизация между игроками",
		["Enable Peer Sync"] = "Включить синхронизацию между игроками",
		["Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."] = "Делится вашим состоянием эффектов с другими пользователями скрипта на этом сервере через сервер синхронизации и воспроизводит их эффекты на вашем экране.",
		["HTTP requests are not supported by this executor."] = "Этот исполнитель не поддерживает HTTP-запросы.",
		["Peer sync needs a server with a JobId."] = "Для синхронизации нужен сервер с JobId.",
		["Peers connected: %d"] = "Подключено игроков: %d",
		["Not connected"] = "Нет подключения",
		["On your screen, you (and optionally everyone) wear the target's avatar. Other players don't see this."] = "Только на вашем экране вы (и при желании все) носите аватар цели. Другие этого не видят.",
		["Rain Sound Volume"] = "Громкость звука дождя",
		["Rainbow (cycles through colors)"] = "Радуга (переливание цветов)",
		["Rainbow Halo"] = "Радужный нимб",
		["Rainbow Speed"] = "Скорость радуги",
		["Rainbow Trail"] = "Радужный шлейф",
		["Rainbow Wings"] = "Радужные крылья",
		["Refresh Counts"] = "Обновить счётчики",
		["Rejoin"] = "Перезайти",
		["Resolution Stretch (vertical)"] = "Растяжение разрешения (по вертикали)",
		["Rotating Crosshair (screen center)"] = "Вращающийся прицел (центр экрана)",
		["Changes the UI language and reloads automatically."] = "Меняет язык интерфейса и автоматически перезагружается.",
		["Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."] = "Масштабирует ось Y камеры каждый кадр, растягивая вид по вертикали. 1.0 = без растяжения; чем меньше, тем сильнее.",
		["Screen & Appearance"] = "Экран и внешний вид",
		["Search Emotes"] = "Искать эмоции",
		["Search Emotes by Name"] = "Поиск эмоций по имени",
		["Search Results (pick to set the ID)"] = "Результаты (выбор задаст ID)",
		["Server"] = "Сервер",
		["Server Hop"] = "Смена сервера",
		["Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."] = "Задаёт каждой части персонажа материал ForceField. Только локальный визуал; выключение возвращает исходные материалы.",
		["Shader Preset"] = "Пресет шейдера",
		["Shaders & Weather"] = "Шейдеры и погода",
		["Show On-Screen Text (off by default)"] = "Показывать текст на экране (по умолчанию выкл.)",
		["Skips to the next track if one is playing."] = "Переходит к следующему треку, если что-то играет.",
		["Snow"] = "Снег",
		["Snow Amount"] = "Количество снега",
		["Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."] = "Создаёт манекенов Tung Tung Tung Sahur, Brr Brr Patapim и 67 Brainrot, которые следуют за вами и повторяют ваши анимации. Только локально.",
		["Stretch Scale"] = "Масштаб растяжения",
		["Teleport back into this same server"] = "Телепорт обратно на этот же сервер",
		["Teleport to a different public server"] = "Телепорт на другой публичный сервер",
		["Teleporting to another server..."] = "Телепорт на другой сервер...",
		["Trail"] = "Шлейф",
		["Trail Color"] = "Цвет шлейфа",
		["Trail Color (when rainbow is off)"] = "Цвет шлейфа (без радуги)",
		["Trail Length (lifetime)"] = "Длина шлейфа (время жизни)",
		["Turning it off resets reflectance to 0 (including parts that originally had reflectance)."] = "Выключение сбрасывает отражение в 0 (включая части, у которых оно было).",
		["Type the text to show"] = "Введите текст для показа",
		["UI Settings"] = "Настройки интерфейса",
		["Unload"] = "Выгрузить",
		["User ID: "] = "ID пользователя: ",
		["Visuals"] = "Визуал",
		["Visuals + ForceField Material"] = "Визуал + материал ForceField",
		["Web view is not available here, so the invite link was copied instead."] = "Веб-просмотр здесь недоступен, поэтому ссылка-приглашение была скопирована.",
		["Web view is not available in this environment."] = "Веб-просмотр недоступен в этой среде.",
		["When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."] = "Когда включено, весь текст интерфейса становится Arcade. Перезайдите, чтобы вернуть уже изменённый текст.",
		["Which horns the Headless feature equips. Changing this while Headless is on swaps the horns right away."] = "Какие рога надевает функция «Без головы». Смена при включённой функции меняет рога сразу.",
		["Wing Amount"] = "Количество крыльев",
		["Wing Color (when rainbow is off)"] = "Цвет крыльев (без радуги)",
		["e.g. Gangnam"] = "напр. Gangnam",
		["setclipboard is not available in this environment."] = "setclipboard недоступен в этой среде.",
		["turtlemusic - Now Playing"] = "turtlemusic - Сейчас играет",
		["unknown"] = "неизвестно",
		["Teleport"] = "Телепорт",
		["Auto Reload on Teleport"] = "Перезапуск при телепортации",
		["Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."] = "Повторно запускает этот скрипт после телепортации в другое место или на сервер. Отключение останавливает добавление в очередь, но уже добавленный код всё равно выполнится один раз.",
		["Custom Queue Code"] = "Свой код для очереди",
		["Auto Queue Custom Code"] = "Автоматически добавлять свой код",
		["Queue Now"] = "Добавить в очередь сейчас",
		["Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."] = "Код из очереди выполняется после телепортации. При включённом автодобавлении он снова добавляется в очередь при каждой загрузке скрипта.",
		["Teleport Queue"] = "Очередь телепортации",
		["Script queued. It will re-run after teleport."] = "Скрипт добавлен в очередь и запустится после телепортации.",
		["Code queued for teleport."] = "Код добавлен в очередь телепортации.",
		["queue_on_teleport is not supported by this executor."] = "Этот экзекутор не поддерживает queue_on_teleport.",
		["Enter code first."] = "Сначала введите код.",
		["Spawn as Character"] = "Появиться персонажем",
		["Character"] = "Персонаж",
		["Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."] = "Скрывает вашего персонажа и ставит на его место манекен Brainrot, повторяющий ваши анимации. Другие пользователи скрипта тоже это увидят.",
		["Your info, server info and Discord server."] = "Ваша информация, сервер и сервер Discord.",
		["Wings, halo, trail, shaders, skybox and more."] = "Крылья, нимб, след, шейдеры, скайбокс и другое.",
		["Brainrot followers, spawn as a character and emotes."] = "Фолловеры Brainrot, появление персонажем и эмоции.",
		["Hit/kill sounds and turtlemusic."] = "Звуки попаданий/убийств и turtlemusic.",
		["See other script users' effects and chat."] = "Эффекты других пользователей скрипта и чат.",
		["Menu, peer sync, teleport queue and intro music."] = "Меню, синхронизация между игроками, очередь телепортации и интро-музыка.",
		["Theme and config settings."] = "Тема и настройки конфига.",
		["Rotation Offset"] = "Смещение поворота",
		["Spin"] = "Вращение",
		["Spin Speed"] = "Скорость вращения",
		["Accessories"] = "Аксессуары",
		["Equip catalog accessories on your character. Local only."] = "Надевает аксессуары из каталога на персонажа. Только локально.",
		["Equip catalog accessories on your character. Peers running this script see them too."] = "Надевает аксессуары из каталога на персонажа. Пиры с этим скриптом тоже их видят.",
		["Korblox Legs"] = "Ноги Korblox",
		["Equip the Korblox Deathspeaker legs. Peers running this script see them too."] = "Надевает ноги Korblox Deathspeaker. Пиры с этим скриптом тоже их видят.",
		["AI Story"] = "ИИ-история",
		["Story Prompt"] = "Начало",
		["Generate Story"] = "Сгенерировать историю",
		["A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."] = "Маленький японский ИИ генерирует простую историю. Веса скачиваются с GitHub при первом использовании",
		["Press Generate to load the AI."] = "Нажмите «Сгенерировать», чтобы загрузить ИИ",
		["Generating..."] = "Генерация...",
		["Translating..."] = "Перевод...",
		["Story Language"] = "Язык истории",
		["Translation error"] = "Ошибка перевода",
		["Translation rate limited (429). Wait a bit and try again."] = "Перевод ограничен (429). Подождите немного и попробуйте снова",
		["Translation failed. Showing Japanese."] = "Перевод не удался. Показан японский текст",
		["Done."] = "Готово",
		["FOV Changer"] = "Изменение FOV",
		["Field of View"] = "Поле зрения (FOV)",
		["Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."] = "Перезаписывает FOV камеры каждый кадр. При выключении возвращается начальный FOV игры",
		["Applied live while FOV Changer is on."] = "Применяется в реальном времени, пока изменение FOV включено.",
		["Streamer Mode"] = "Режим стримера",
		["Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."] = "Скрывает имена, ID пользователя и ID сервера как Turtle_Protect, включая имена в игре. Только локально",
		["Script Analyzer"] = "Анализатор скриптов",
		["Script URL"] = "URL скрипта",
		["Analyze Script"] = "Анализировать скрипт",
		["Copy Report"] = "Копировать отчёт",
		["No report yet."] = "Отчёта пока нет.",
		["Report copied."] = "Отчёт скопирован.",
		["Enter a script URL first."] = "Сначала введите URL скрипта.",
		["Analyzing..."] = "Анализ...",
		["Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."] = "Запускает скрипт в перехваченной среде. Внешние запросы записываются и блокируются фиктивными ответами; полный отчёт выводится в консоль.",
		["Safety"] = "Безопасность",
		["Peer chat and safety tools."] = "Чат между игроками и инструменты безопасности.",
		["Anti-Logger"] = "Анти-логгер",
		["Blocked a logger/webhook request: "] = "Заблокирован запрос логгера/вебхука: ",
		["Blocks known logger and webhook destinations and notifies you. Active from startup."] = "Блокирует известные логгеры и вебхуки и уведомляет. Активно с запуска.",
		["Script Code"] = "Код скрипта",
		["Enter script code first."] = "Сначала введите код скрипта.",
		["Script analyzer and anti-logger."] = "Анализатор скриптов и анти-логгер.",
		["Active from startup. Hooks: "] = "Активно с запуска. Хуки: ",
		["none available on this executor"] = "недоступно в этом executor",
		["Hook: game HttpGet (__namecall)"] = "Хук: game HttpGet (__namecall)",
		["Block: Webhooks"] = "Блокировать: вебхуки",
		["Block: Logger Sites"] = "Блокировать: логгер-сайты",
		["Block: IP Lookup APIs"] = "Блокировать: IP API",
		["Weather"] = "Погода",
		["Weather Amount"] = "Количество погоды",
		["Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."] = "Дождь, снег, гроза, падающие листья или лепестки сакуры. Только локальный визуал.",
		["⏭ Next Track"] = "⏭ Следующий трек",
	},
}

local function t(text)
	local dict = LOCALES[LANG]
	if dict and dict[text] then
		return dict[text]
	end
	return text
end

Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer

local VisualsAPI = {}

----------------------------------------------------------------
-- Obsidian UI
----------------------------------------------------------------
-- Turtle Sense UI: 画面サイズに応じてウィンドウサイズを決める
local function computeWindowSize()
	local vp = workspace.CurrentCamera.ViewportSize
	local w = math.min(660, math.floor(vp.X * 0.92))
	local h = math.min(520, math.floor(vp.Y * 0.88))
	return UDim2.fromOffset(w, h)
end

local Window = Library:CreateWindow({
	Title = t("Visuals"),
	Footer = "Beijing visuals | V4.18.3 | \u{00A9} 2026 kameniki",
	Icon = 76562005298017,
	AutoShow = true,
	NotifySide = "Right",
	ShowCustomCursor = true,
})

local Tabs = {
	Home = Window:AddTab(t("Home"), "house", t("Your info, server info and Discord server.")),
	Character = Window:AddTab(t("Character"), "user-round", t("Brainrot followers, spawn as a character and emotes.")),
	Visuals = Window:AddTab(t("Visuals"), "sparkles", t("Wings, halo, trail, shaders, skybox and more.")),
	Sounds = Window:AddTab(t("Sounds"), "music", t("Hit/kill sounds and turtlemusic.")),
	Safety = Window:AddTab(t("Safety"), "shield", t("Script analyzer.")),
	Misc = Window:AddTab(t("Misc"), "layout-grid", t("Menu, teleport queue and intro music.")),
	Beta = Window:AddTab("Beta", "sparkles", t("Beta features and debug tools.")),
	["UI Settings"] = Window:AddTab(t("UI Settings"), "settings", t("Theme and config settings.")),
}



----------------------------------------------------------------
-- UI選択 (Obsidianのキー入力タブ AddKeyTab / AddKeyBox)
-- yes/y = 新しいTurtle Sense UI、no/n = 旧UI。言語はスクリプトの言語設定に合わせる
----------------------------------------------------------------
do
	local texts = {
		en = { name = "UI Select", desc = "Use the new Turtle Sense UI?", hint = "Type yes or no, then press Execute.", invalid = "Please type yes or no." },
		ja = { name = "UI選択", desc = "新しいTurtle Sense UIを使いますか？", hint = "yes か no と入力して Execute を押してね。", invalid = "yes か no と入力してね。" },
		ko = { name = "UI 선택", desc = "새 Turtle Sense UI를 사용하시겠습니까?", hint = "yes 또는 no를 입력하고 Execute를 누르세요.", invalid = "yes 또는 no를 입력하세요." },
		zh = { name = "UI选择", desc = "要使用新的 Turtle Sense UI 吗？", hint = "输入 yes 或 no，然后按 Execute。", invalid = "请输入 yes 或 no。" },
		es = { name = "Elegir UI", desc = "¿Usar la nueva UI Turtle Sense?", hint = "Escribe yes o no y pulsa Execute.", invalid = "Escribe yes o no." },
		pt = { name = "Escolher UI", desc = "Usar a nova UI Turtle Sense?", hint = "Digite yes ou no e pressione Execute.", invalid = "Digite yes ou no." },
		ru = { name = "Выбор UI", desc = "Использовать новый Turtle Sense UI?", hint = "Введите yes или no и нажмите Execute.", invalid = "Введите yes или no." },
	}
	local txt = texts[LANG] or texts.en
	local choicePath = "ObsidianVisuals/ui_choice.txt"
	local function saveChoice(v)
		pcall(function()
			if isfolder and makefolder and not isfolder("ObsidianVisuals") then makefolder("ObsidianVisuals") end
			if writefile then writefile(choicePath, v) end
		end)
	end
	local savedChoice
	pcall(function()
		if isfile and readfile and isfile(choicePath) then
			savedChoice = tostring(readfile(choicePath)):lower():match("^%s*(.-)%s*$")
		end
	end)
	-- UI Settingsにリセットボタン (次回起動で選び直せる)
	local resetGroup = Tabs["UI Settings"]:AddLeftGroupbox(txt.name, "key")
	resetGroup:AddButton({
		Text = txt.name .. " Reset",
		Func = function()
			pcall(function() if delfile then delfile(choicePath) end end)
			Library:Notify({ Title = txt.name, Description = "Reset. Restart the script to choose again.", Time = 4 })
		end,
	})
	if savedChoice == "yes" then
		task.spawn(function()
			while not VisualsAPI.ApplyTurtleSense do task.wait(0.1) end
			task.wait(0.5)
			VisualsAPI.ApplyTurtleSense()
		end)
	elseif savedChoice == "no" then
		-- 旧UIのまま
	else
	local keyTab = Window:AddKeyTab(txt.name, "key", txt.desc)
	keyTab:AddLabel(txt.hint)
	keyTab:AddKeyBox(function(text)
		local answer = tostring(text or ""):lower():match("^%s*(.-)%s*$")
		if answer == "yes" or answer == "y" then
			saveChoice("yes")
			keyTab:SetVisible(false)
			Tabs.Home:Show()
			task.spawn(function()
				while not VisualsAPI.ApplyTurtleSense do task.wait(0.1) end
				VisualsAPI.ApplyTurtleSense()
			end)
		elseif answer == "no" or answer == "n" then
			saveChoice("no")
			keyTab:SetVisible(false)
			Tabs.Home:Show()
		else
			Library:Notify({ Title = txt.name, Description = txt.invalid, Time = 4 })
		end
	end)
	keyTab:Show()
	end
end

Library:OnUnload(function()
	if VisualsAPI.Cleanup then
		VisualsAPI.Cleanup()
	end
	print("Unloaded!")
end)

----------------------------------------------------------------
-- Misc tab: menu settings (moved out of UI Settings on 2026-12-03)
----------------------------------------------------------------
local MenuGroup = Tabs.Misc:AddLeftGroupbox(t("Menu"), "wrench")


MenuGroup:AddToggle("KeybindMenuOpen", {
	Default = Library.KeybindFrame.Visible,
	Text = t("Open Keybind Menu"),
	Callback = function(value)
		Library.KeybindFrame.Visible = value
	end,
})

MenuGroup:AddToggle("ShowCustomCursor", {
	Text = t("Custom Cursor"),
	Default = true,
	Callback = function(Value)
		Library.ShowCustomCursor = Value
	end,
})

MenuGroup:AddDropdown("NotificationSide", {
	Values = { "Left", "Right" },
	Default = "Right",
	Text = t("Notification Side"),
	Callback = function(Value)
		Library:SetNotifySide(Value)
	end,
})

MenuGroup:AddDropdown("DPIDropdown", {
	Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
	Default = "100%",
	Text = t("DPI Scale"),
	Callback = function(Value)
		Value = Value:gsub("%%", "")
		Library:SetDPIScale(tonumber(Value))
	end,
})

MenuGroup:AddSlider("UICornerSlider", {
	Text = t("Corner Radius"),
	Default = Library.CornerRadius,
	Min = 0,
	Max = 20,
	Rounding = 0,
	Callback = function(value)
		Window:SetCornerRadius(value)
	end,
})

MenuGroup:AddDropdown("LanguageDropdown", {
	Values = { "English", "日本語", "한국어", "中文 (简体)", "Español", "Português", "Русский" },
	Default = LANG_NAMES[LANG],
	Text = t("Language"),
	Tooltip = t("Changes the UI language and reloads automatically."),
	Callback = function(Value)
		for code, name in pairs(LANG_NAMES) do
			if name == Value and code ~= LANG then
				saveLanguage(code)
				Library:Notify({ Title = t("Language"), Description = t("Language saved. Reloading..."), Time = 3 })
				task.spawn(function()
					task.wait(0.6)
					Library:Unload()
					task.wait(0.3)
					main()
				end)
			end
		end
	end,
})

MenuGroup:AddDivider()

MenuGroup:AddLabel(t("Menu bind")):AddKeyPicker("MenuKeybind", {
	Default = "RightShift",
	NoUI = true,
	Text = t("Menu keybind"),
})

MenuGroup:AddButton(t("Unload"), function()
	Library:Unload()
end)


-- ===== Update checker =====
do
	local CURRENT_VERSION = "V4.18.3"
	local RAW_URL = "https://raw.githubusercontent.com/kameniki/kame_Roblox_Script/refs/heads/main/obsidian_visuals_en.lua"
	local function parseVersion(v)
		local a, b, c = tostring(v):match("V(%d+)%.(%d+)%.(%d+)")
		if not a then return nil end
		return tonumber(a) * 1000000 + tonumber(b) * 1000 + tonumber(c)
	end
	local function fetchLatest()
		local ok, src = pcall(function()
			return game:HttpGet(RAW_URL .. "?t=" .. tostring(os.time()))
		end)
		if not ok or type(src) ~= "string" then return nil, nil end
		local ver = src:match("Beijing visuals | (V%d+%.%d+%.%d+)")
		return ver, src
	end
	local function checkForUpdate(manual)
		task.spawn(function()
			local ver, src = fetchLatest()
			if not ver then
				if manual then Library:Notify({ Title = "Update", Description = "Update check failed.", Time = 4 }) end
				return
			end
			local latest, current = parseVersion(ver), parseVersion(CURRENT_VERSION)
			if latest and current and latest > current then
				VisualsAPI._pendingUpdate = src
				Library:Notify({ Title = "Update", Description = "New version " .. ver .. " is available. Use Apply Update in Misc.", Time = 8 })
			elseif manual then
				Library:Notify({ Title = "Update", Description = "You are on the latest version (" .. CURRENT_VERSION .. ").", Time = 4 })
			end
		end)
	end
	MenuGroup:AddButton({
		Text = "Check for Updates",
		Func = function() checkForUpdate(true) end,
	})
	MenuGroup:AddButton({
		Text = "Apply Update",
		Tooltip = "Downloads the latest version and reloads the script.",
		Func = function()
			task.spawn(function()
				local ver, src = fetchLatest()
				if not src then
					Library:Notify({ Title = "Update", Description = "Download failed.", Time = 4 })
					return
				end
				if ver == CURRENT_VERSION then
					Library:Notify({ Title = "Update", Description = "Already on " .. CURRENT_VERSION .. ".", Time = 4 })
					return
				end
				Library:Notify({ Title = "Update", Description = "Updating to " .. tostring(ver) .. "...", Time = 3 })
				task.wait(0.5)
				pcall(function() Library:Unload() end)
				task.wait(0.3)
				local fn = loadstring(src)
				if fn then fn() end
			end)
		end,
	})
	task.delay(3, function() checkForUpdate(false) end)
end

Library.ToggleKeybind = Options.MenuKeybind

ThemeManager:SetLibrary(Library)
SaveManager:SetLibrary(Library)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "MenuKeybind", "IntroSong", "AIStoryPrompt", "StreamerToggle", "AnalyzerCode" })

ThemeManager:SetFolder("ObsidianVisuals")
SaveManager:SetFolder("ObsidianVisuals/specific-game")
SaveManager:SetSubFolder("specific-place")

SaveManager:BuildConfigSection(Tabs["UI Settings"])
ThemeManager:ApplyToTab(Tabs["UI Settings"])

----------------------------------------------------------------
-- Home tab: player info, Discord server stats, rejoin / server hop
----------------------------------------------------------------
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")

local DISCORD_INVITE_CODE = "984vjKPkAq"
local DISCORD_INVITE_URL = "https://discord.com/invite/" .. DISCORD_INVITE_CODE
local INVITE_PAGE_URL = "https://kameniki.github.io/invite"

local function formatCount(n)
	local s = tostring(math.floor(tonumber(n) or 0))
	return (s:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""))
end

local PlayerBox = Tabs.Home:AddLeftGroupbox(t("Player"), "user-round")

PlayerBox:AddImage("PlayerAvatar", {
	Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=420&h=420", LocalPlayer.UserId),
	Height = 110,
})

VisualsAPI.Streamer = { on = false, conn = nil, originals = {} }
-- While Streamer Mode rewrites Player.Name locally, internal matching
-- (skybox source, kameme detection) must still use the real name.
function VisualsAPI.realPlayerName(player)
	local orig = VisualsAPI.Streamer.originals[player]
	if orig and orig.name then
		return orig.name
	end
	return player.Name
end
VisualsAPI.Streamer.displayLabel = PlayerBox:AddLabel({ Text = LocalPlayer.DisplayName, Size = 16 })
VisualsAPI.Streamer.nameLabel = PlayerBox:AddLabel("@" .. LocalPlayer.Name)
VisualsAPI.Streamer.idLabel = PlayerBox:AddLabel(t("User ID: ") .. LocalPlayer.UserId)

local executorName = "Unknown"
pcall(function()
	local name, version = identifyexecutor()
	if name then
		executorName = tostring(name)
		if version then
			executorName = executorName .. " " .. tostring(version)
		end
	end
end)
PlayerBox:AddLabel(t("Executor: ") .. executorName)

PlayerBox:AddDivider()

PlayerBox:AddToggle("FovToggle", {
	Text = t("FOV Changer"),
	Default = false,
	Tooltip = t("Rewrites the camera FOV every frame while on. Turning it off restores the game's initial FOV."),
	Callback = function(Value)
		if VisualsAPI.setFovChanger then
			VisualsAPI.setFovChanger(Value)
		end
	end,
})

PlayerBox:AddSlider("FovValue", {
	Text = t("Field of View"),
	Default = 90,
	Min = 30,
	Max = 120,
	Rounding = 0,
	Tooltip = t("Applied live while FOV Changer is on."),
})

local ServerBox = Tabs.Home:AddLeftGroupbox(t("Server"), "server")

local universeId = nil
pcall(function()
	local body = game:HttpGet("https://apis.roblox.com/universes/v1/places/" .. game.PlaceId .. "/universe")
	local decoded = HttpService:JSONDecode(body)
	if type(decoded) == "table" then
		universeId = decoded.universeId
	end
end)

if universeId then
	ServerBox:AddImage("GameIcon", {
		Image = string.format("rbxthumb://type=GameIcon&id=%d&w=512&h=512", universeId),
		Height = 90,
	})
end

local MapNameLabel = ServerBox:AddLabel({
	Text = t("Map: ..."),
	Size = 14,
	DoesWrap = true,
})

task.spawn(function()
	local placeName = nil
	pcall(function()
		local body = game:HttpGet("https://games.roblox.com/v1/games/multiget-place-details?placeIds=" .. game.PlaceId)
		local decoded = HttpService:JSONDecode(body)
		if type(decoded) == "table" and type(decoded[1]) == "table" and decoded[1].name then
			placeName = decoded[1].name
		end
	end)
	if not placeName and universeId then
		pcall(function()
			local body = game:HttpGet("https://games.roblox.com/v1/games?universeIds=" .. universeId)
			local decoded = HttpService:JSONDecode(body)
			if type(decoded) == "table" and type(decoded.data) == "table" and type(decoded.data[1]) == "table" then
				placeName = decoded.data[1].name
			end
		end)
	end
	MapNameLabel:SetText(t("Map: ") .. (placeName or t("unknown")))
end)

ServerBox:AddLabel(t("Place ID: ") .. game.PlaceId)

ServerBox:AddButton({
	Text = t("Copy Place ID"),
	Tooltip = t("Copy this place's ID"),
	Func = function()
		if setclipboard then
			setclipboard(tostring(game.PlaceId))
			Library:Notify({ Title = t("Place ID"), Description = t("Copied the Place ID."), Time = 3 })
		else
			Library:Notify({ Title = t("Place ID"), Description = t("setclipboard is not available in this environment."), Time = 4 })
		end
	end,
})

VisualsAPI.Streamer.jobLabel = ServerBox:AddLabel({
	Text = t("Job ID: ") .. game.JobId,
	Size = 13,
	DoesWrap = true,
})

ServerBox:AddButton({
	Text = t("Copy Job ID"),
	Tooltip = t("Copy this server's Job ID"),
	Func = function()
		if setclipboard then
			setclipboard((VisualsAPI.Streamer and VisualsAPI.Streamer.on) and "Turtle_Protect" or game.JobId)
			Library:Notify({ Title = t("Job ID"), Description = t("Copied the Job ID."), Time = 3 })
		else
			Library:Notify({ Title = t("Job ID"), Description = t("setclipboard is not available in this environment."), Time = 4 })
		end
	end,
})

ServerBox:AddDivider()

local ServerPlayersLabel = ServerBox:AddLabel(t("Players: ..."))
local ServerPingLabel = ServerBox:AddLabel(t("Ping: ..."))
local ServerFpsLabel = ServerBox:AddLabel(t("FPS: ..."))

ServerBox:AddDivider()

ServerBox:AddButton({
	Text = t("Rejoin"),
	DoubleClick = true,
	Tooltip = t("Teleport back into this same server"),
	Func = function()
		local ok = pcall(function()
			TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
		end)
		if not ok then
			pcall(function()
				TeleportService:Teleport(game.PlaceId, LocalPlayer)
			end)
		end
	end,
})

ServerBox:AddButton({
	Text = t("Server Hop"),
	DoubleClick = true,
	Tooltip = t("Teleport to a different public server"),
	Func = function()
		task.spawn(function()
			local ok, body = pcall(function()
				return game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100")
			end)
			local data = nil
			if ok and type(body) == "string" then
				local dok, decoded = pcall(function()
					return HttpService:JSONDecode(body)
				end)
				if dok then
					data = decoded
				end
			end
			local candidates = {}
			if type(data) == "table" and type(data.data) == "table" then
				for _, server in ipairs(data.data) do
					if server.id ~= game.JobId and (tonumber(server.playing) or 0) < (tonumber(server.maxPlayers) or 0) then
						table.insert(candidates, server.id)
					end
				end
			end
			if #candidates == 0 then
				Library:Notify({ Title = t("Server Hop"), Description = t("No other server was found."), Time = 4 })
				return
			end
			local target = candidates[math.random(1, #candidates)]
			Library:Notify({ Title = t("Server Hop"), Description = t("Teleporting to another server..."), Time = 3 })
			pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, target, LocalPlayer)
			end)
		end)
	end,
})

local DiscordBox = Tabs.Home:AddRightGroupbox(t("Discord Server"), "message-circle")

local StreamerBox = Tabs.Home:AddRightGroupbox(t("Streamer Mode"), "eye-off")

local function setStreamerMode(on, keepSaved)
	local S = VisualsAPI.Streamer
	S.on = on
	if not keepSaved then
		pcall(function()
			if isfolder and makefolder and not isfolder("ObsidianVisuals") then
				makefolder("ObsidianVisuals")
			end
			if writefile then
				writefile("ObsidianVisuals/streamer.txt", on and "on" or "off")
			end
		end)
	end
	if on then
		pcall(function()
			if Options.PlayerAvatar then
				Options.PlayerAvatar:SetVisible(false)
			end
		end)
		if S.displayLabel then
			S.displayLabel:SetText("Turtle_Protect")
		end
		if S.nameLabel then
			S.nameLabel:SetText("@Turtle_Protect")
		end
		if S.idLabel then
			S.idLabel:SetText(t("User ID: ") .. "Turtle_Protect")
		end
		if S.jobLabel then
			S.jobLabel:SetText(t("Job ID: ") .. "Turtle_Protect")
		end
		if S.conn then
			S.conn:Disconnect()
		end
		local runService = game:GetService("RunService")
		S.conn = runService.Heartbeat:Connect(function()
			for _, player in ipairs(Players:GetPlayers()) do
				if not S.originals[player] then
					S.originals[player] = { name = player.Name }
					pcall(function()
						S.originals[player].displayName = player.DisplayName
					end)
				end
				local mask = (player == LocalPlayer) and "Turtle_Protect" or "hidden"
				pcall(function()
					player.Name = mask
				end)
				local character = player.Character
				if character then
					local humanoid = character:FindFirstChildOfClass("Humanoid")
					if humanoid and humanoid.DisplayName ~= mask then
						pcall(function()
							humanoid.DisplayName = mask
						end)
					end
				end
			end
		end)
	else
		pcall(function()
			if Options.PlayerAvatar then
				Options.PlayerAvatar:SetVisible(true)
			end
		end)
		if S.conn then
			S.conn:Disconnect()
			S.conn = nil
		end
		for player, orig in pairs(S.originals) do
			pcall(function()
				player.Name = orig.name
			end)
			local character = player.Character
			if character then
				local humanoid = character:FindFirstChildOfClass("Humanoid")
				if humanoid then
					pcall(function()
						humanoid.DisplayName = orig.displayName or orig.name
					end)
				end
			end
		end
		local myOriginal = S.originals[LocalPlayer]
		S.originals = {}
		if S.displayLabel then
			S.displayLabel:SetText(myOriginal and myOriginal.displayName or LocalPlayer.DisplayName)
		end
		if S.nameLabel then
			S.nameLabel:SetText("@" .. (myOriginal and myOriginal.name or LocalPlayer.Name))
		end
		if S.idLabel then
			S.idLabel:SetText(t("User ID: ") .. LocalPlayer.UserId)
		end
		if S.jobLabel then
			S.jobLabel:SetText(t("Job ID: ") .. game.JobId)
		end
	end
end

StreamerBox:AddToggle("StreamerToggle", {
	Text = t("Streamer Mode"),
	Default = false,
	Tooltip = t("Masks names, User ID and Job ID as Turtle_Protect, including in-game nameplates. Local visual only."),
	Callback = function(Value)
		setStreamerMode(Value)
	end,
})

-- !ping / ping chat command: Ping notification with send-to-chat / copy buttons
do
	local TextChatService = game:GetService("TextChatService")
	local StarterGui = game:GetService("StarterGui")
	local Stats = game:GetService("Stats")
	if VisualsAPI._pingConn then
		pcall(function() VisualsAPI._pingConn:Disconnect() end)
	end
	VisualsAPI._pingConn = TextChatService.MessageReceived:Connect(function(message)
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
		local result = tostring(math.round(ping)) .. " ms"
		local bindable = Instance.new("BindableFunction")
		bindable.OnInvoke = function(button)
			if button == "チャットに送信" then
				local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
				if channel then
					pcall(function() channel:SendAsync(result) end)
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
	end)
end

local DiscordIconLabel = Instance.new("ImageLabel")
DiscordIconLabel.Name = "DiscordServerIcon"
DiscordIconLabel.BackgroundTransparency = 1
DiscordIconLabel.AnchorPoint = Vector2.new(0.5, 0)
DiscordIconLabel.Position = UDim2.new(0.5, 0, 0, 0)
DiscordIconLabel.Size = UDim2.fromOffset(64, 64)
DiscordIconLabel.Visible = false

DiscordBox:AddUIPassthrough("DiscordServerIcon", {
	Instance = DiscordIconLabel,
	Height = 68,
})

local DiscordNameLabel = DiscordBox:AddLabel({ Text = t("Loading..."), Size = 15 })
local DiscordMembersLabel = DiscordBox:AddLabel(t("Members: ..."))
local DiscordOnlineLabel = DiscordBox:AddLabel(t("Online: ..."))

local function refreshDiscordStats()
	task.spawn(function()
		local ok, body = pcall(function()
			return game:HttpGet("https://discord.com/api/v9/invites/" .. DISCORD_INVITE_CODE .. "?with_counts=true")
		end)
		local data = nil
		if ok and type(body) == "string" then
			local dok, decoded = pcall(function()
				return HttpService:JSONDecode(body)
			end)
			if dok then
				data = decoded
			end
		end
		if type(data) == "table" and type(data.guild) == "table" then
			DiscordNameLabel:SetText(data.guild.name or "Discord Server")
			DiscordMembersLabel:SetText(t("Members: ") .. formatCount(data.approximate_member_count))
			DiscordOnlineLabel:SetText(t("Online: ") .. formatCount(data.approximate_presence_count))
			if data.guild.id and data.guild.icon then
				task.spawn(function()
					local iconOk, png = pcall(function()
						return game:HttpGet(string.format("https://cdn.discordapp.com/icons/%s/%s.png?size=256", data.guild.id, data.guild.icon))
					end)
					if iconOk and type(png) == "string" and png:sub(1, 4) == "\137PNG" and writefile and getcustomasset then
						pcall(function()
							if isfolder and makefolder and not isfolder("ObsidianVisuals") then
								makefolder("ObsidianVisuals")
							end
							writefile("ObsidianVisuals/discord_icon.png", png)
							DiscordIconLabel.Image = getcustomasset("ObsidianVisuals/discord_icon.png")
							DiscordIconLabel.Visible = true
						end)
					end
				end)
			end
		else
			DiscordNameLabel:SetText(t("Discord Server"))
			DiscordMembersLabel:SetText(t("Members: failed to load"))
			DiscordOnlineLabel:SetText(t("Online: failed to load"))
		end
	end)
end

DiscordBox:AddButton({
	Text = t("Copy Site URL"),
	Func = function()
		if setclipboard then
			setclipboard(INVITE_PAGE_URL)
			Library:Notify({ Title = t("Discord"), Description = t("Site URL copied: ") .. INVITE_PAGE_URL, Time = 3 })
		else
			Library:Notify({ Title = t("Discord"), Description = t("setclipboard is not available in this environment."), Time = 4 })
		end
	end,
})

DiscordBox:AddButton({
	Text = t("Copy Invite Link"),
	Func = function()
		if setclipboard then
			setclipboard(DISCORD_INVITE_URL)
			Library:Notify({ Title = t("Discord"), Description = t("Invite link copied: ") .. DISCORD_INVITE_URL, Time = 3 })
		else
			Library:Notify({ Title = t("Discord"), Description = t("setclipboard is not available in this environment."), Time = 4 })
		end
	end,
})

DiscordBox:AddButton({
	Text = t("Refresh Counts"),
	Func = refreshDiscordStats,
})

refreshDiscordStats()

local HomeRunService = game:GetService("RunService")
local statsFrames = 0
local statsFpsConnection = HomeRunService.RenderStepped:Connect(function()
	statsFrames += 1
end)
task.spawn(function()
	while not Library.Unloaded do
		task.wait(1)
		local fps = statsFrames
		statsFrames = 0
		pcall(function()
			ServerPlayersLabel:SetText(string.format(t("Players: %d / %d"), #Players:GetPlayers(), Players.MaxPlayers))
			ServerPingLabel:SetText(t("Ping: ") .. math.floor(LocalPlayer:GetNetworkPing() * 1000) .. " ms")
			ServerFpsLabel:SetText(t("FPS: ") .. fps)
		end)
	end
	statsFpsConnection:Disconnect()
end)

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

-- Turtle Sense UI適用 (キー入力でyesを選んだときに呼ばれる)
VisualsAPI.ApplyTurtleSense = function()
	Window:SetTheme({
		BackgroundColor = Color3.fromRGB(0, 0, 0),
		MainColor = Color3.fromRGB(18, 18, 18),
		AccentColor = Color3.fromRGB(255, 153, 0),
		OutlineColor = Color3.fromRGB(128, 128, 128),
		FontColor = Color3.fromRGB(255, 255, 255),
		FontFace = Enum.Font.GothamBold,
	})
	Window:SetCornerRadius(9)
	Library.GlobalSearch = true
	pcall(function() Window:SetCompact(false) end)
	pcall(function() Window:SetSidebarWidth(190) end)
	if Library.GradientOverlay then Library.GradientOverlay.Visible = false end
	if Library.TabButtons then
		for _, entry in Library.TabButtons do
			if entry.Label then entry.Label.Visible = true end
			if entry.Icon then entry.Icon.Visible = true end
		end
	end
	local main0 = Library.ScreenGui:WaitForChild("Main")
	main0.Size = computeWindowSize()
	main0.Position = UDim2.new(0.5, -main0.Size.X.Offset / 2, 0.5, -main0.Size.Y.Offset / 2)
	local vp0 = workspace.CurrentCamera.ViewportSize
	Library:SetDPIScale(vp0.X < 700 and 75 or (vp0.X < 1200 and 85 or 100))
	local fredoka = Font.new("rbxasset://fonts/families/FredokaOne.json")
	local pressStart = Font.new("rbxasset://fonts/families/PressStart2P.json")
	local main = Library.ScreenGui:WaitForChild("Main")
	main.BackgroundTransparency = 0.25

	local titleLabel, footerLabel, searchBox
	for _, obj in main:GetDescendants() do
		if obj:IsA("TextLabel") and obj.Text == t("Visuals") and obj.TextSize == 20 then
			titleLabel = obj
		elseif obj:IsA("TextLabel") and obj.Text == "Beijing visuals | V4.18.3 | \u{00A9} 2026 kameniki" then
			footerLabel = obj
		elseif obj:IsA("TextBox") and obj.PlaceholderText == "Search.." then
			searchBox = obj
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
		turtleLabel.Position = UDim2.fromOffset(52, 5)
		turtleLabel.ZIndex = 100
		turtleLabel.Parent = main
		-- アイコンもオーバーレイ位置へ移す
		for _, obj in titleLabel.Parent:GetChildren() do
			if obj:IsA("ImageLabel") then
				obj.Position = UDim2.fromOffset(10, 9)
				obj.Size = UDim2.fromOffset(30, 30)
				obj.ZIndex = 100
				obj.Parent = main
				break
			end
		end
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
		badge.Position = UDim2.fromOffset(164, 5)
		badge.ZIndex = 100
		badge.Parent = main
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 9)
		corner.Parent = badge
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
		footerLabel.TextSize = 11
		footerLabel.TextTransparency = 0
	end

	-- タブ名/説明をPressStart2Pに (一度だけ適用、テキストが変わってもフォントは残る)
	for _, obj in main:GetDescendants() do
		if obj:IsA("TextLabel") and obj ~= titleLabel and obj ~= footerLabel and obj.Name ~= "SenseBadge"
			and obj.TextXAlignment == Enum.TextXAlignment.Left
			and (obj.TextSize == 18 or obj.TextSize == 14) then
			local parent = obj.Parent
			local layout = parent and parent:FindFirstChildOfClass("UIListLayout")
			if layout and layout.FillDirection == Enum.FillDirection.Vertical then
				obj.FontFace = pressStart
				obj.TextSize = obj.TextSize == 18 and 15 or 10
			end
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
	layoutHeader()

	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
		if not main.Parent then return end
		local center = main.Position + UDim2.fromOffset(main.AbsoluteSize.X / 2, main.AbsoluteSize.Y / 2)
		local size = computeWindowSize()
		main.Size = size
		main.Position = center - UDim2.fromOffset(size.X.Offset / 2, size.Y.Offset / 2)
		local vp = workspace.CurrentCamera.ViewportSize
		Library:SetDPIScale(vp.X < 700 and 75 or (vp.X < 1200 and 85 or 100))
		task.defer(layoutHeader)
	end)
end


print("[ObsidianVisuals] loaded")

local visualsOk, visualsErr = pcall(function()
----------------------------------------------------------------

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
	emoteTrack = nil,
	emoteChar = nil,
	emoteAnim = nil,
	emoteAnimId = nil,
	emotePlayingId = nil,
	shaderCC = nil,
	shaderBloom = nil,
	shaderSun = nil,
	shaderDOF = nil,
	shaderBlur = nil,
	emoteCatalog = nil,
	emoteCatalogStatus = t("Emote catalog: loading..."),
	emoteStatusLabel = nil,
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

-- ===== Store Model Loader =====
local noCollideGroupReady = false
do
	local PhysicsService = game:GetService("PhysicsService")
	pcall(function()
		PhysicsService:RegisterCollisionGroup("OVNoCollide")
	end)
	noCollideGroupReady = pcall(function()
		PhysicsService:CollisionGroupSetCollidable("OVNoCollide", "Default", false)
		PhysicsService:CollisionGroupSetCollidable("OVNoCollide", "OVNoCollide", false)
	end)
end

local function sanitizeLoadedModel(model)
	local junk = {}
	for _, inst in ipairs(model:GetDescendants()) do
		if inst:IsA("BaseScript") or inst:IsA("ModuleScript") or inst:IsA("Sound") then
			table.insert(junk, inst)
		end
	end
	for _, inst in ipairs(junk) do
		inst:Destroy()
	end
	for _, inst in ipairs(model:GetDescendants()) do
		if inst:IsA("Seat") or inst:IsA("VehicleSeat") then
			inst.Disabled = true
		elseif inst:IsA("BasePart") then
			inst.Anchored = true
			inst.CanCollide = false
			inst.CanTouch = false
			inst.CanQuery = false
			inst.CastShadow = false
			if noCollideGroupReady then
				inst.CollisionGroup = "OVNoCollide"
			end
		end
	end
end

local function loadStoreModel(id, targetLongest)
	local ok, objects = pcall(function()
		return game:GetObjects("rbxassetid://" .. id)
	end)
	if not ok or not objects or not objects[1] then
		return nil
	end
	local root = objects[1]
	if root:IsA("BaseScript") or root:IsA("ModuleScript") then
		return nil
	end
	local model = Instance.new("Model")
	root.Parent = model
	if root:IsA("BasePart") then
		root.Anchored = true
		root.CanCollide = false
		root.CanTouch = false
		root.CanQuery = false
		root.CastShadow = false
	end
	sanitizeLoadedModel(model)
	if not model:FindFirstChildWhichIsA("BasePart", true) then
		model:Destroy()
		return nil
	end
	if targetLongest then
		local _, size = model:GetBoundingBox()
		local longest = math.max(size.X, size.Z)
		if longest > 0.1 then
			local scale = targetLongest / longest
			if scale < 0.98 or scale > 1.02 then
				model:ScaleTo(scale)
			end
		end
	end
	local cf, size = model:GetBoundingBox()
	local pivot = model:GetPivot()
	model.WorldPivot = CFrame.new(cf.Position.X, cf.Position.Y - size.Y / 2, cf.Position.Z) * pivot.Rotation
	return model
end

-- ===== Landing Effect =====
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")

local landingFolder = Instance.new("Folder")
landingFolder.Name = "OVLandingFx"
landingFolder.Parent = workspace_

local landingState = { conn = nil, airStart = nil }

local LANDING_PRESETS = {
	{ Name = "Shockwave", Decal = 1057939775, Size = 5.3 },
	{ Name = "Ring Shockwave", Decal = 4500693223, Size = 4.7 },
	{ Name = "Energy Smash", Decal = 88003034413469, Size = 4.7 },
	{ Name = "Magic Circle", Decal = 127817122, Size = 5.3 },
	{ Name = "Star of David", Decal = 70837857350611, Size = 4.7 },
	{ Name = "Ground Slam", Decal = 122061993685886, Size = 6 },
	{ Name = "Flipbook Explosion", Decal = 12682465981, Size = 4.7 },
	{ Name = "Crystal Explosion", Decal = 121256302388543, Size = 5.3 },
	{ Name = "Light Explosion", Decal = 252246910, Size = 4.7 },
	{ Name = "Fire Explosion", Decal = 113381948353149, Size = 4.7 },
	{ Name = "Shockwave Particle", Decal = 132454830710191, Size = 5.3 },
	{ Name = "Manji", CustomImage = "manji", Size = 5.3 },
}
local landingFxTemplates = {}

task.spawn(function()
local CUSTOM_LANDING_IMAGES = {
	manji = "iVBORw0KGgoAAAANSUhEUgAAAgAAAAIACAYAAAD0eNT6AAAGgUlEQVR42u3Y0Q2EIABEQdfYf8trByb6QRBmOrg9Ay8cBwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAwL/FBHtrWyswzYGUOJNgkNMEACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAACAAAQAADA6mICGKdtrfBwICXOJN+j79ELAAAgAAAAAQAACAAAQAAAAAIAABAAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAABPsvoPbFt/MwCvL8hk6TvSCwAAbEgAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAIAABgN5cJ9pYkVhinba3gewQvAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAB8FhPAOG1rBaa5ABJ3gBcAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAAIAAAAAEAAAgAAAAAQAACAAAQAAAAAIAABAAACAATAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAAEAAAgAAAAAQAACAAAAABAAAIAABAAAAAAgAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAAIAAAAAEAAAgAAEAAAAACAAAQAACAAAAABAAACAAAQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAMzqBoLCGyO0mEqEAAAAAElFTkSuQmCC",
}
local customLandingImageCache = {}
local function decodeBase64(data)
	local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local lookup = {}
	for i = 1, #chars do
		lookup[chars:sub(i, i)] = i - 1
	end
	local out = {}
	local buffer, bits = 0, 0
	for i = 1, #data do
		local v = lookup[data:sub(i, i)]
		if v then
			buffer = buffer * 64 + v
			bits += 6
			if bits >= 8 then
				bits -= 8
				table.insert(out, string.char(math.floor(buffer / 2 ^ bits) % 256))
				buffer = buffer % 2 ^ bits
			end
		end
	end
	return table.concat(out)
end
local function customLandingImage(name)
	if customLandingImageCache[name] then
		return customLandingImageCache[name]
	end
	local b64 = CUSTOM_LANDING_IMAGES[name]
	if not b64 or not (writefile and getcustomasset) then
		return nil
	end
	local ok, asset = pcall(function()
		if makefolder and isfolder and not isfolder("ObsidianVisuals") then
			makefolder("ObsidianVisuals")
		end
		writefile("ObsidianVisuals/landing_" .. name .. ".png", decodeBase64(b64))
		return getcustomasset("ObsidianVisuals/landing_" .. name .. ".png")
	end)
	if ok and asset then
		customLandingImageCache[name] = asset
		return asset
	end
	return nil
end

VisualsAPI.resolveDecalImage = function(decalId)
	local ok, objs = pcall(function()
		return game:GetObjects("rbxassetid://" .. decalId)
	end)
	if ok and objs and objs[1] then
		local d = objs[1]:IsA("Decal") and objs[1] or objs[1]:FindFirstChildWhichIsA("Decal", true)
		if d and d.Texture and d.Texture ~= "" then
			local tex = d.Texture
			for _, o in ipairs(objs) do
				o:Destroy()
			end
			return tex
		end
	end
	return "rbxassetid://" .. decalId
end

local function buildImageLandingTemplate(preset)
	local size = preset.Size or 9
	local model = Instance.new("Model")
	local part = Instance.new("Part")
	part.Name = "ImagePlane"
	part.Size = Vector3.new(size, 0.1, size)
	part.CFrame = CFrame.new(0, 0.05, 0)
	part.Anchored = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	part.Transparency = 1
	part.Parent = model
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Top
	gui.PixelsPerStud = 60
	gui.Parent = part
	local img = Instance.new("ImageLabel")
	img.Size = UDim2.new(1, 0, 1, 0)
	img.BackgroundTransparency = 1
	img.ImageTransparency = 0.5
	img.Image = preset.CustomImage and (customLandingImage(preset.CustomImage) or "") or VisualsAPI.resolveDecalImage(preset.Decal)
	img.Parent = gui
	model.WorldPivot = CFrame.new()
	return model
end

	for _, preset in ipairs(LANDING_PRESETS) do
		if preset.Decal or preset.CustomImage then
			landingFxTemplates[preset.Name] = buildImageLandingTemplate(preset)
		else
			landingFxTemplates[preset.Name] = loadStoreModel(preset.Id)
		end
	end
end)

local function landingPresetNames()
	local names = {}
	for i, preset in ipairs(LANDING_PRESETS) do
		names[i] = preset.Name
	end
	return names
end

local function landingColor()
	return Color3.new(1, 1, 1)
end

local function landingGroundPosition(hrp, humanoid)
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { LocalPlayer.Character }
	local hit = workspace_:Raycast(hrp.Position, Vector3.new(0, -16, 0), params)
	if hit then
		return hit.Position
	end
	local hip = humanoid and humanoid.HipHeight or 2
	return hrp.Position - Vector3.new(0, hip + hrp.Size.Y / 2, 0)
end

local function fadeOutAndDestroy(root, duration)
	task.spawn(function()
		if not root.Parent then
			return
		end
		local parts = {}
		local decals = {}
		local emitters = {}
		local lights = {}
		local images = {}
		for _, obj in ipairs(root:GetDescendants()) do
			if obj:IsA("BasePart") then
				table.insert(parts, { obj = obj, t = obj.Transparency })
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				table.insert(decals, { obj = obj, t = obj.Transparency })
			elseif obj:IsA("ParticleEmitter") then
				obj.Enabled = false
				table.insert(emitters, { obj = obj, seq = obj.Transparency })
			elseif obj:IsA("Light") then
				table.insert(lights, { obj = obj, b = obj.Brightness })
			elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				table.insert(images, { obj = obj, t = obj.ImageTransparency })
			end
		end
		if root:IsA("BasePart") then
			table.insert(parts, { obj = root, t = root.Transparency })
		end
		local steps = math.max(1, math.floor(duration / 0.05 + 0.5))
		for i = 1, steps do
			if not root.Parent then
				return
			end
			local f = i / steps
			for _, d in ipairs(parts) do
				if d.obj.Parent then
					d.obj.Transparency = d.t + (1 - d.t) * f
				end
			end
			for _, d in ipairs(decals) do
				if d.obj.Parent then
					d.obj.Transparency = d.t + (1 - d.t) * f
				end
			end
			for _, d in ipairs(emitters) do
				if d.obj.Parent then
					local kps = {}
					for j, kp in ipairs(d.seq.Keypoints) do
						kps[j] = NumberSequenceKeypoint.new(kp.Time, kp.Value + (1 - kp.Value) * f, kp.Envelope)
					end
					d.obj.Transparency = NumberSequence.new(kps)
				end
			end
			for _, d in ipairs(lights) do
				if d.obj.Parent then
					d.obj.Brightness = d.b * (1 - f)
				end
			end
			for _, d in ipairs(images) do
				if d.obj.Parent then
					d.obj.ImageTransparency = d.t + (1 - d.t) * f
				end
			end
			if i < steps then
				task.wait(duration / steps)
			end
		end
		root:Destroy()
	end)
end

local function playStoreLandingEffect(position, presetName)
	presetName = presetName or op("LandingPreset") or "Shockwave"
	local template = landingFxTemplates[presetName]
	if not template then
		return false
	end
	local clone = template:Clone()
	clone.Parent = landingFolder
	clone:PivotTo(CFrame.new(position))
	for _, preset in ipairs(LANDING_PRESETS) do
		if preset.Name == presetName and preset.Rot then
			local rot = CFrame.Angles(math.rad(preset.Rot[1]), math.rad(preset.Rot[2]), math.rad(preset.Rot[3]))
			local bboxCf = clone:GetBoundingBox()
			local centerCf = CFrame.new(bboxCf.Position)
			clone:PivotTo(centerCf * rot * centerCf:Inverse() * clone:GetPivot())
			local newCf, newSize = clone:GetBoundingBox()
			local dy = position.Y - (newCf.Position.Y - newSize.Y / 2)
			if math.abs(dy) > 0.001 then
				clone:PivotTo(clone:GetPivot() + Vector3.new(0, dy, 0))
			end
			break
		end
	end
	for _, inst in ipairs(clone:GetDescendants()) do
		if inst:IsA("ParticleEmitter") then
			inst:Emit(inst:GetAttribute("EmitCount") or 25)
		end
	end
	task.spawn(function()
		task.wait(1.7)
		fadeOutAndDestroy(clone, 0.8)
	end)
	return true
end

local function spawnPrimitiveLandingEffect(position)
	local color = landingColor()
	local ring = Instance.new("Part")
	ring.Name = "LandingRing"
	ring.Shape = Enum.PartType.Cylinder
	ring.Size = Vector3.new(0.16, 1.2, 1.2)
	ring.CFrame = CFrame.new(position + Vector3.new(0, 0.14, 0)) * CFrame.Angles(0, 0, math.rad(90))
	ring.Color = color
	ring.Material = Enum.Material.Neon
	ring.Transparency = 0.25
	ring.Anchored = true
	ring.CanCollide = false
	ring.CanTouch = false
	ring.CanQuery = false
	ring.CastShadow = false
	ring.Parent = landingFolder
	local tween = TweenService:Create(ring, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Size = Vector3.new(0.16, 8, 8),
		Transparency = 1,
	})
	tween:Play()
	Debris:AddItem(ring, 0.6)

	local burstPart = Instance.new("Part")
	burstPart.Name = "LandingBurst"
	burstPart.Size = Vector3.new(0.4, 0.4, 0.4)
	burstPart.CFrame = CFrame.new(position + Vector3.new(0, 0.3, 0))
	burstPart.Transparency = 1
	burstPart.Anchored = true
	burstPart.CanCollide = false
	burstPart.CanTouch = false
	burstPart.CanQuery = false
	burstPart.CastShadow = false
	burstPart.Parent = landingFolder
	local burst = Instance.new("ParticleEmitter")
	burst.Color = ColorSequence.new(color)
	burst.LightEmission = 1
	burst.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.4),
		NumberSequenceKeypoint.new(1, 0),
	})
	burst.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.1),
		NumberSequenceKeypoint.new(1, 1),
	})
	burst.Lifetime = NumberRange.new(0.35, 0.6)
	burst.Speed = NumberRange.new(8, 14)
	burst.SpreadAngle = Vector2.new(180, 180)
	burst.Rate = 0
	burst.Parent = burstPart
	burst:Emit(26)
	local flash = Instance.new("PointLight")
	flash.Color = color
	flash.Brightness = 3
	flash.Range = 13
	flash.Parent = burstPart
	task.spawn(function()
		task.wait(0.2)
		fadeOutAndDestroy(burstPart, 0.8)
	end)
end

local function spawnLandingEffect(position)
	local ok, played = pcall(playStoreLandingEffect, position)
	if not (ok and played) then
		spawnPrimitiveLandingEffect(position)
	end
	local now = os.clock()
	if now - (vState.peerLandAt or 0) >= 1.5 then
		vState.peerLandAt = now
		vState.peerLand = { p = op("LandingPreset") or "Shockwave", t = math.floor(os.time() * 1000) }
		vState.peerLandDirty = true
	end
end

local function bindLandingCharacter(character)
	if landingState.conn then
		landingState.conn:Disconnect()
		landingState.conn = nil
	end
	landingState.airStart = nil
	local humanoid = character:WaitForChild("Humanoid", 5)
	if not humanoid then
		return
	end
	landingState.conn = humanoid.StateChanged:Connect(function(_, newState)
		if newState == Enum.HumanoidStateType.Jumping or newState == Enum.HumanoidStateType.Freefall then
			if not landingState.airStart then
				landingState.airStart = os.clock()
			end
		elseif newState == Enum.HumanoidStateType.Landed then
			local airTime = landingState.airStart and (os.clock() - landingState.airStart) or 0
			landingState.airStart = nil
			if airTime >= 0.25 and tg("LandingToggle") then
				local hrp = character:FindFirstChild("HumanoidRootPart")
				if hrp then
					spawnLandingEffect(landingGroundPosition(hrp, humanoid))
				end
			end
		end
	end)
end

table.insert(vState.connections, LocalPlayer.CharacterAdded:Connect(bindLandingCharacter))
if LocalPlayer.Character then
	task.spawn(bindLandingCharacter, LocalPlayer.Character)
end

-- ===== Car Mode =====
local Car = {}
do

local CAR_PRESETS = {
	{ Name = "Tank (Panzer IV)", Id = 1379706428, Yaw = 0, YawForce = 270 },
	{ Name = "Sports Car", Id = 6433323089, Yaw = 0 },
	{ Name = "Police Car", Id = 6418230807, Yaw = 0 },
	{ Name = "Jeep", Id = 59524622, Yaw = 0 },
	{ Name = "School Bus", Id = 1972763122, Yaw = 0 },
	{ Name = "Pickup Truck", Id = 9562232802, Yaw = 0 },
	{ Name = "Box Truck", Id = 7170735914, Yaw = 0, YawForce = 270 },
	{ Name = "Race Car", Id = 1276294917, Yaw = 0 },
	{ Name = "Limousine", Id = 4893597123, Yaw = 0 },
	{ Name = "Monster Truck", Id = 6483099712, Yaw = 0 },
}
local CAR_PRESET_BY_NAME = {}
for _, preset in ipairs(CAR_PRESETS) do
	CAR_PRESET_BY_NAME[preset.Name] = preset
end

local function carPresetNames()
	local names = {}
	for i, preset in ipairs(CAR_PRESETS) do
		names[i] = preset.Name
	end
	return names
end

local carState = { model = nil, presetName = nil, loading = false, transTimer = 0, yaw = 0 }
local carOriginals = setmetatable({}, { __mode = "k" })

local skeletonGui = Instance.new("ScreenGui")
skeletonGui.Name = "OVJointSkeleton"
skeletonGui.ResetOnSpawn = false
skeletonGui.DisplayOrder = 50
skeletonGui.Enabled = false
skeletonGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local jointDots = {}
local jointLines = {}

local function getSkeletonDot(i)
	local dot = jointDots[i]
	if not dot then
		dot = Instance.new("Frame")
		dot.AnchorPoint = Vector2.new(0.5, 0.5)
		dot.Size = UDim2.fromOffset(7, 7)
		dot.BorderSizePixel = 0
		dot.ZIndex = 2
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = dot
		dot.Parent = skeletonGui
		jointDots[i] = dot
	end
	return dot
end

local function getSkeletonLine(i)
	local line = jointLines[i]
	if not line then
		line = Instance.new("Frame")
		line.AnchorPoint = Vector2.new(0.5, 0.5)
		line.BorderSizePixel = 0
		line.ZIndex = 1
		line.Parent = skeletonGui
		jointLines[i] = line
	end
	return line
end

local skeletonCache = { char = nil, joints = {}, edges = {} }

local function collectSkeleton(character)
	local joints, edges = {}, {}
	local byPart = {}
	for _, inst in ipairs(character:GetDescendants()) do
		if inst:IsA("Motor6D") and inst.Part0 and inst.Part1 then
			local entry = { m = inst }
			joints[#joints + 1] = entry
			for _, p in ipairs({ inst.Part0, inst.Part1 }) do
				byPart[p] = byPart[p] or {}
				table.insert(byPart[p], entry)
			end
		end
	end
	local seen = {}
	for _, list in pairs(byPart) do
		for i = 1, #list - 1 do
			for j = i + 1, #list do
				local a, b = list[i], list[j]
				local key = tostring(a) .. "|" .. tostring(b)
				if not seen[key] then
					seen[key] = true
					edges[#edges + 1] = { a, b }
				end
			end
		end
	end
	return joints, edges
end

local function boxColor()
	if tg("RainbowToggle") and tg("CarRainbow") then
		return Color3.fromHSV(vState.hue, 0.85, 1)
	end
	return op("CarColor") or Color3.fromRGB(235, 64, 64)
end

local function applyCarTransparency()
	local character = LocalPlayer.Character
	if not character then
		return
	end
	for _, inst in ipairs(character:GetDescendants()) do
		if inst:IsA("BasePart") or inst:IsA("Decal") then
			if carOriginals[inst] == nil then
				carOriginals[inst] = inst.Transparency
			end
			inst.Transparency = 1
		end
	end
end

local function restoreCarTransparency()
	for inst, value in pairs(carOriginals) do
		if inst and inst.Parent then
			inst.Transparency = value
		end
	end
end

local function computeVehicleYaw(model)
	local pivot = model:GetPivot()
	local seat = model:FindFirstChildWhichIsA("VehicleSeat", true) or model:FindFirstChildWhichIsA("Seat", true)
	if seat then
		local d = pivot:ToObjectSpace(seat.CFrame).LookVector
		d = Vector3.new(d.X, 0, d.Z)
		if d.Magnitude > 0.01 then
			d = d.Unit
			return math.deg(math.atan2(d.Z, d.X)) + 90
		end
	end
	local sum, count = Vector3.zero, 0
	for _, inst in ipairs(model:GetDescendants()) do
		if inst:IsA("BasePart") and inst.Name:lower():find("headlight", 1, true) then
			sum = sum + inst.Position
			count = count + 1
		end
	end
	if count > 0 then
		local d = (sum / count) - pivot.Position
		local dLocal = pivot:VectorToObjectSpace(pivot.Position + d)
		dLocal = Vector3.new(dLocal.X, 0, dLocal.Z)
		if dLocal.Magnitude > 0.05 then
			dLocal = dLocal.Unit
			return math.deg(math.atan2(dLocal.Z, dLocal.X)) + 90
		end
	end
	return nil
end

local function ensureVehicle()
	local want = op("CarPreset") or "Sports Car"
	if carState.presetName == want and carState.model then
		return
	end
	if carState.loading then
		return
	end
	local preset = CAR_PRESET_BY_NAME[want]
	if not preset then
		return
	end
	carState.loading = true
	task.spawn(function()
		local model = loadStoreModel(preset.Id, 15)
		carState.loading = false
		if not model then
			Library:Notify({ Title = t("Car Mode"), Description = t("Failed to load the vehicle model."), Time = 4 })
			return
		end
		if (op("CarPreset") or "Sports Car") ~= want then
			model:Destroy()
			ensureVehicle()
			return
		end
		if carState.model then
			carState.model:Destroy()
		end
		carState.model = model
		carState.presetName = want
		carState.yaw = preset.YawForce or computeVehicleYaw(model) or preset.Yaw or 0
		model.Name = "OVVehicle"
		model.Parent = tg("CarToggle") and workspace_ or nil
	end)
end

local function updateSkeleton(character)
	if skeletonCache.char ~= character then
		skeletonCache.char = character
		skeletonCache.joints, skeletonCache.edges = collectSkeleton(character)
	end
	local camera = workspace.CurrentCamera
	if not camera then
		skeletonGui.Enabled = false
		return
	end
	skeletonGui.Enabled = true
	local color = boxColor()
	local joints = skeletonCache.joints
	local screen = {}
	for i, entry in ipairs(joints) do
		local m = entry.m
		local dot = getSkeletonDot(i)
		if m.Part0 and m.Part1 and m.Part0.Parent and m.Part1.Parent then
			local worldPos = (m.Part0.CFrame * m.C0).Position
			local sp, onScreen = camera:WorldToViewportPoint(worldPos)
			if onScreen then
				screen[entry] = sp
				dot.Position = UDim2.fromOffset(sp.X, sp.Y)
				dot.BackgroundColor3 = color
				dot.Visible = true
			else
				dot.Visible = false
			end
		else
			dot.Visible = false
		end
	end
	for i = #joints + 1, #jointDots do
		jointDots[i].Visible = false
	end
	local edges = skeletonCache.edges
	for i, edge in ipairs(edges) do
		local line = getSkeletonLine(i)
		local a, b = screen[edge[1]], screen[edge[2]]
		local shown = false
		if a and b then
			local dx, dy = b.X - a.X, b.Y - a.Y
			local len = math.sqrt(dx * dx + dy * dy)
			if len > 1 then
				line.Position = UDim2.fromOffset((a.X + b.X) / 2, (a.Y + b.Y) / 2)
				line.Size = UDim2.fromOffset(len, 2)
				line.Rotation = math.deg(math.atan2(dy, dx))
				line.BackgroundColor3 = color
				line.Visible = true
				shown = true
			end
		end
		if not shown then
			line.Visible = false
		end
	end
	for i = #edges + 1, #jointLines do
		jointLines[i].Visible = false
	end
end

local function setCarMode(on)
	if on then
		ensureVehicle()
		if carState.model then
			carState.model.Parent = workspace_
		end
		applyCarTransparency()
	else
		if carState.model then
			carState.model.Parent = nil
		end
		restoreCarTransparency()
		skeletonGui.Enabled = false
	end
end

local function updateCarVisual(dt)
	if not tg("CarToggle") then
		return
	end
	local character, _, hrp = getCharParts()
	if not (character and hrp) then
		return
	end
	carState.transTimer = carState.transTimer + dt
	if carState.transTimer > 0.4 then
		carState.transTimer = 0
		applyCarTransparency()
		local currentModel = carState.model
		if currentModel then
			for _, inst in ipairs(currentModel:GetDescendants()) do
				if inst:IsA("BasePart") then
					inst.CanCollide = false
					inst.CanTouch = false
					inst.CanQuery = false
					if noCollideGroupReady then
						inst.CollisionGroup = "OVNoCollide"
					end
				end
			end
		end
	end
	local model = carState.model
	if model and model.Parent then
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local hip = humanoid and humanoid.HipHeight or 2
		local feetY = hrp.Position.Y - (hip + hrp.Size.Y / 2)
		local look = hrp.CFrame.LookVector
		look = Vector3.new(look.X, 0, look.Z)
		if look.Magnitude < 0.01 then
			look = Vector3.new(0, 0, -1)
		else
			look = look.Unit
		end
		local origin = Vector3.new(hrp.Position.X, feetY, hrp.Position.Z)
		local yaw = carState.yaw or 0
		model:PivotTo(CFrame.lookAt(origin, origin + look) * CFrame.Angles(0, math.rad(yaw), 0))
	end
	if tg("CarBoxToggle") then
		updateSkeleton(character)
	else
		skeletonGui.Enabled = false
	end
end

table.insert(vState.connections, LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.3)
	if tg("CarToggle") then
		applyCarTransparency()
	end
end))

	Car.setMode = setCarMode
	Car.ensure = ensureVehicle
	Car.presetNames = carPresetNames
	Car.update = updateCarVisual
	Car.state = carState
	Car.gui = skeletonGui
	Car.presetsByName = CAR_PRESET_BY_NAME
	Car.computeYaw = computeVehicleYaw
end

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

-- ===== Arcade Font (all UI text; Japanese text uses k8x12S, CoreGui untouched) =====
VisualsAPI.ArcadeFont = { jpFace = nil, jpLoading = false, textConns = setmetatable({}, { __mode = "k" }), jpObjects = setmetatable({}, { __mode = "k" }), loopConn = nil, loggedApply = false }

VisualsAPI.ArcadeFont.loadFace = function(callback)
	local AF = VisualsAPI.ArcadeFont
	if not AF.jpFace then
		local ok, face = pcall(function()
			return Font.fromId(115505072169205)
		end)
		if ok and face then
			AF.jpFace = face
			print("[Beijing visuals] Japanese font (DotGothic16) loaded: " .. tostring(face.Family))
		else
			print("[Beijing visuals] Japanese font (DotGothic16) failed: " .. tostring(face))
		end
	end
	callback(AF.jpFace)
end

VisualsAPI.ArcadeFont.hasJapanese = function(text)
	if type(text) ~= "string" then
		return false
	end
	for _, code in utf8.codes(text) do
		if (code >= 0x3040 and code <= 0x30FF) or (code >= 0x3400 and code <= 0x9FFF) or (code >= 0xFF00 and code <= 0xFFEF) then
			return true
		end
	end
	return false
end

local function applyArcadeFont(on)
	if on then
		if vState.fontConn then return end
		VisualsAPI.ArcadeFont.loadFace(function() end)
		local coreGui = game:GetService("CoreGui")
		local function applyFont(obj)
			if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then
				return
			end
			if obj:IsDescendantOf(coreGui) then
				return
			end
			local parent = obj.Parent
			while parent do
				if parent:IsA("ImageLabel") or parent:IsA("ImageButton") then
					return
				end
				parent = parent.Parent
			end
			local function setFont()
				if VisualsAPI.ArcadeFont.hasJapanese(obj.Text) then
					VisualsAPI.ArcadeFont.jpObjects[obj] = true
					VisualsAPI.ArcadeFont.loadFace(function(face)
						if face and obj.Parent and vState.fontConn then
							pcall(function()
								obj.FontFace = face
							end)
							if not VisualsAPI.ArcadeFont.loggedApply then
								VisualsAPI.ArcadeFont.loggedApply = true
								print("[Beijing visuals] k8x12S applied to '" .. tostring(obj.Text) .. "' family=" .. tostring(obj.FontFace.Family))
							end
						end
					end)
				else
					VisualsAPI.ArcadeFont.jpObjects[obj] = nil
					obj.Font = Enum.Font.Arcade
				end
			end
			setFont()
			if not VisualsAPI.ArcadeFont.textConns[obj] then
				VisualsAPI.ArcadeFont.textConns[obj] = obj:GetPropertyChangedSignal("Text"):Connect(function()
					if vState.fontConn then
						setFont()
					end
				end)
			end
		end
		for _, obj in ipairs(game:GetDescendants()) do
			applyFont(obj)
		end
		vState.fontConn = game.DescendantAdded:Connect(applyFont)
		if VisualsAPI.ArcadeFont.loopConn then
			VisualsAPI.ArcadeFont.loopConn:Disconnect()
		end
		VisualsAPI.ArcadeFont.loopConn = game:GetService("RunService").Heartbeat:Connect(function()
			local face = VisualsAPI.ArcadeFont.jpFace
			if not face then
				return
			end
			for obj in pairs(VisualsAPI.ArcadeFont.jpObjects) do
				if obj.Parent and obj.FontFace.Family ~= face.Family then
					pcall(function()
						obj.FontFace = face
					end)
				end
			end
		end)
		print("[HitKillSoundPlayer] Arcade font applied (Japanese: DotGothic16, CoreGui untouched)")
	else
		if vState.fontConn then
			vState.fontConn:Disconnect()
			vState.fontConn = nil
		end
		if VisualsAPI.ArcadeFont.loopConn then
			VisualsAPI.ArcadeFont.loopConn:Disconnect()
			VisualsAPI.ArcadeFont.loopConn = nil
		end
		print("[HitKillSoundPlayer] Stopped following new UI for the Arcade font (already-applied text resets on rejoin)")
	end
end

-- ===== Headless =====
local function applyHeadFx(character, forceOff)
	if not character then return end
	local headlessOn = (not forceOff) and tg("HeadlessToggle")
	local head = character:FindFirstChild("Head")
	if head then
		local target = headlessOn and 1 or 0
		head.Transparency = target
		head.LocalTransparencyModifier = target
		for _, obj in ipairs(head:GetDescendants()) do
			if obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = target
			end
		end
	end
end

vState.headlessConn = LocalPlayer.CharacterAdded:Connect(function(character)
	task.wait(0.5)
	if tg("HeadlessToggle") then
		applyHeadFx(character)
	end
end)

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
	loopOne = false,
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

-- ===== FOV Changer (camera FieldOfView rewritten every render step, right after the camera update) =====
local fovBound = false
VisualsAPI.FovSignal = { conn = nil, camera = nil }
local initialFov = 70
pcall(function()
	local camera = workspace_.CurrentCamera
	if camera then
		initialFov = camera.FieldOfView
	end
end)

local function setFovChanger(on)
	if on then
		if fovBound then
			pcall(function()
				RunService:UnbindFromRenderStep("OVFovChanger")
			end)
		end
		RunService:BindToRenderStep("OVFovChanger", Enum.RenderPriority.Camera.Value + 1, function()
			local camera = workspace_.CurrentCamera
			if camera then
				if VisualsAPI.FovSignal.camera ~= camera then
					if VisualsAPI.FovSignal.conn then
						VisualsAPI.FovSignal.conn:Disconnect()
					end
					VisualsAPI.FovSignal.camera = camera
					VisualsAPI.FovSignal.conn = camera:GetPropertyChangedSignal("FieldOfView"):Connect(function()
						local target = op("FovValue") or 70
						if camera.FieldOfView ~= target then
							camera.FieldOfView = target
						end
					end)
				end
				camera.FieldOfView = op("FovValue") or 70
			end
		end)
		fovBound = true
		local camera = workspace_.CurrentCamera
		if camera then
			camera.FieldOfView = op("FovValue") or 70
		end
	else
		if fovBound then
			pcall(function()
				RunService:UnbindFromRenderStep("OVFovChanger")
			end)
			fovBound = false
		end
		if VisualsAPI.FovSignal.conn then
			VisualsAPI.FovSignal.conn:Disconnect()
			VisualsAPI.FovSignal.conn = nil
			VisualsAPI.FovSignal.camera = nil
		end
		local camera = workspace_.CurrentCamera
		if camera then
			camera.FieldOfView = initialFov
		end
	end
end

VisualsAPI.setFovChanger = setFovChanger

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

local ASSET_TYPE_BY_NUMBER = {
	[8] = "Hat",
	[17] = "Head",
	[18] = "Face",
	[27] = "Torso",
	[28] = "RightArm",
	[29] = "LeftArm",
	[30] = "LeftLeg",
	[31] = "RightLeg",
	[41] = "HairAccessory",
	[42] = "FaceAccessory",
	[43] = "NeckAccessory",
	[44] = "ShoulderAccessory",
	[45] = "FrontAccessory",
	[46] = "BackAccessory",
	[47] = "WaistAccessory",
	[79] = "DynamicHead",
}

local function assetTypeName(raw)
	if raw == nil then
		return nil
	end
	if typeof(raw) == "EnumItem" then
		return raw.Name
	end
	local asNumber = tonumber(raw)
	if asNumber then
		return ASSET_TYPE_BY_NUMBER[asNumber]
	end
	return tostring(raw)
end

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
			local assetType = assetTypeName(item.AssetType)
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

function VisualsAPI.enforceNoCollide(model)
	if not model then
		return
	end
	for _, obj in ipairs(model:GetDescendants()) do
		if obj:IsA("BasePart") then
			if obj.CanCollide then
				obj.CanCollide = false
			end
			if obj.CanTouch then
				obj.CanTouch = false
			end
			if obj.CanQuery then
				obj.CanQuery = false
			end
			if not obj.Massless then
				obj.Massless = true
			end
			if noCollideGroupReady and obj.CollisionGroup ~= "OVNoCollide" then
				obj.CollisionGroup = "OVNoCollide"
			end
		end
	end
end

local function createFollowerDummy(bundle)
	local desc = getBundleDescription(bundle.Id)

	local model = nil
	local ok, created = pcall(function()
		return Players:CreateHumanoidModelFromDescriptionAsync(
			desc,
			Enum.HumanoidRigType.R15
		)
	end)

	if ok and created then
		model = created
	else
		local char = LocalPlayer.Character
		if char then
			local clone = char:Clone()

			for _, obj in ipairs(clone:GetDescendants()) do
				if obj:IsA("Accessory")
					or obj:IsA("Clothing")
					or obj:IsA("ShirtGraphic")
					or obj:IsA("BaseScript")
					or obj:IsA("Tool")
					or obj:IsA("Sound")
				then
					obj:Destroy()
				end
			end

			clone.Parent = workspace

			local hum = clone:FindFirstChildOfClass("Humanoid")
			if hum then
				pcall(function()
					hum:ApplyDescription(desc)
				end)
			end

			model = clone
		end
	end

	desc:Destroy()

	if not model then
		error("Could not create a rig for bundle " .. tostring(bundle.Id))
	end

	model.Name = bundle.Name

	local humanoid = model:FindFirstChildOfClass("Humanoid")
	local root = model:FindFirstChild("HumanoidRootPart")

	assert(humanoid and root, "Invalid dummy rig")

	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	humanoid.BreakJointsOnDeath = false

	VisualsAPI.enforceNoCollide(model)
	root.Anchored = true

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

local function startFollowers(character)
	followerCleanup()

	local humanoid = character:WaitForChild("Humanoid")
	local root = character:WaitForChild("HumanoidRootPart")

	for _, bundle in ipairs(FOLLOWER_BUNDLES) do
		local success, result = pcall(function()
			return createFollowerDummy(bundle)
		end)

		if success then
			FollowerDummies[bundle.Name] = result
			print("[Follower] Created:", bundle.Name)
		else
			warn("[Follower] Creation failed:", bundle.Name, result)
			Library:Notify({
				Title = t("Brainrot Followers (3 dummies)"),
				Description = bundle.Name .. ": " .. tostring(result):sub(1, 120),
				Time = 6,
			})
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

			for _, data in pairs(FollowerDummies) do
				if data.Model and data.Model.Parent then
					data.Model:PivotTo(root.CFrame * data.Offset)
				end
			end

			elapsed += dt

			if elapsed >= FOLLOWER_UPDATE_RATE then
				elapsed = 0

				for _, data in pairs(FollowerDummies) do
					syncFollowerAnimations(humanoid, data)
				end
			end

			for _, data in pairs(FollowerDummies) do
				VisualsAPI.enforceNoCollide(data.Model)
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

local playNextTrack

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
			Library:Notify({ Title = t("turtlemusic"), Description = t("No music files found in the turtlemusic folder."), Time = 4 })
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
	newSound.Looped = music.loopOne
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
	Library:Notify({ Title = t("turtlemusic - Now Playing"), Description = path, Time = 3 })

	local advanced = false
	local function advanceNext()
		if music.loopOne then return end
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
		Library:Notify({ Title = t("turtlemusic"), Description = t("Cannot play in this environment: listfiles is not available."), Time = 4 })
		if Toggles.MusicToggle then Toggles.MusicToggle:SetValue(false) end
		return
	end
	music.playing = true
	music.playlist = {}
	music.index = 0
	fallbackTried = false
	task.spawn(playNextTrack)
end

-- ドロップダウンで選んだ曲を再生 (ファイル名で指定)
VisualsAPI.playTrackByName = function(name)
	if not name or name == "" or name == "(no tracks)" then return end
	local files = getMusicFiles()
	for i, path in ipairs(files) do
		if path:match("([^/\\]+)$") == name then
			if Toggles.MusicToggle and not Toggles.MusicToggle.Value then
				-- SetValue(true) would fire startMusic() and overwrite the
				-- selected playlist/index with a shuffle; suppress it once.
				VisualsAPI._suppressMusicStart = true
				Toggles.MusicToggle:SetValue(true)
				VisualsAPI._suppressMusicStart = false
			end
			music.playing = true
			music.playlist = files
			music.index = i - 1
			task.spawn(playNextTrack)
			return
		end
	end
	Library:Notify({ Title = "turtlemusic", Description = t("Track not found: ") .. tostring(name), Time = 4 })
end

-- ドロップダウンで選んだ曲を削除 (再生中なら止める)
VisualsAPI.deleteTrackByName = function(name)
	if not name or name == "" or name == "(no tracks)" then return end
	if not delfile then
		Library:Notify({ Title = "turtlemusic", Description = t("delfile is not available."), Time = 4 })
		return
	end
	for _, path in ipairs(getMusicFiles()) do
		if path:match("([^/\\]+)$") == name then
			if music.playlist[music.index] == path then
				stopMusic()
				if Toggles.MusicToggle then Toggles.MusicToggle:SetValue(false) end
				if Toggles.MusicLoopOne then Toggles.MusicLoopOne:SetValue(false) end
			end
			local ok = pcall(delfile, path)
			if ok then
				pcall(delfile, "turtlemusic/.thumbs/" .. name .. ".txt")
				pcall(delfile, "turtlemusic/.thumbs/" .. name .. ".jpg")
				for i = #music.playlist, 1, -1 do
					if music.playlist[i] == path then
						table.remove(music.playlist, i)
						if i < music.index then music.index = music.index - 1 end
					end
				end
				Library:Notify({ Title = "turtlemusic", Description = t("Deleted: ") .. name, Time = 4 })
				VisualsAPI.refreshMusicTrackSelect(nil)
			else
				Library:Notify({ Title = "turtlemusic", Description = t("Failed to delete: ") .. name, Time = 4 })
			end
			return
		end
	end
end

VisualsAPI.showTrackThumb = function(name)
	task.spawn(function()
		local img = Options.MusicThumb
		if not img or not name then return end
		local ok, thumbUrl = pcall(function()
			return readfile("turtlemusic/.thumbs/" .. name .. ".txt")
		end)
		if not ok or not thumbUrl or thumbUrl == "" then
			pcall(function() img:SetImage("music") end)
			return
		end
		local cachePath = "turtlemusic/.thumbs/" .. name .. ".jpg"
		local data = nil
		if isfile and isfile(cachePath) then
			local rok, r = pcall(readfile, cachePath)
			if rok and r and #r > 1000 then data = r end
		end
		if not data then
			local hok, h = pcall(function() return game:HttpGet(thumbUrl) end)
			if hok and h and #h > 1000 then
				data = h
				pcall(writefile, cachePath, h)
			end
		end
		if data and getcustomasset then
			local aok, asset = pcall(getcustomasset, cachePath)
			if aok and asset then
				pcall(function() img:SetImage(asset) end)
			end
		end
	end)
end

VisualsAPI.musicTrackNames = function()
	local names = {}
	for _, path in ipairs(getMusicFiles()) do
		table.insert(names, path:match("([^/\\]+)$") or path)
	end
	if #names == 0 then names = { "(no tracks)" } end
	return names
end

-- SetValues alone does not change the dropdown's Value/Display, so after
-- Save/Delete/auto-refresh the old (possibly deleted) name stayed selected.
-- Refresh the list and re-select: preferred, else current if it still
-- exists, else the first track. Selection here never starts playback.
VisualsAPI.refreshMusicTrackSelect = function(preferred)
	local dropdown = Options.MusicTrackSelect
	if not dropdown then return end
	local names = VisualsAPI.musicTrackNames()
	dropdown:SetValues(names)
	local pick = nil
	if preferred and table.find(names, preferred) then
		pick = preferred
	elseif dropdown.Value and table.find(names, dropdown.Value) then
		pick = dropdown.Value
	else
		pick = names[1]
	end
	if pick and dropdown.Value ~= pick then
		VisualsAPI._suppressMusicSelectPlay = true
		dropdown:SetValue(pick)
		VisualsAPI._suppressMusicSelectPlay = false
	else
		VisualsAPI.showTrackThumb(pick)
	end
end

-- URLから曲を追加: 直接の音声URL(mp3/ogg/wav/m4a)はそのまま保存。
-- YouTube/Spotifyはcobalt APIで音声化を試みる (失敗したら理由を通知)。
VisualsAPI.addMusicFromUrl = function(rawUrl)
	local url = tostring(rawUrl or ""):match("^%s*(.-)%s*$")
	if url == "" then return end
	task.spawn(function()
		local function notify(desc)
			Library:Notify({ Title = "turtlemusic", Description = desc, Time = 5 })
		end
		if not (writefile and makefolder) then
			notify(t("Cannot save files in this environment."))
			return
		end
		if isfolder and not isfolder("turtlemusic") then pcall(makefolder, "turtlemusic") end
		local isYouTube = url:find("youtube%.com") or url:find("youtu%.be")
		local isSpotify = url:find("spotify%.com")
		local downloadUrl = url
		local fileName = nil
		local pendingThumb = nil
		if isYouTube or isSpotify then
			notify(t("Converting via cobalt API..."))
			local req = (syn and syn.request) or http_request or request or (http and http.request)
			if not req then
				notify(t("No HTTP request function available."))
				return
			end
			-- 認証不要のコミュニティインスタンスを順に試す (公式はJWT必須で使えない)
			local instances = {
				"https://turtlemusic-api.yk8c8kpv49.workers.dev/convert",
				"https://api.cobalt.liubquanti.click/",
				"https://cobaltapi.cjs.nz/",
			}
			local data = nil
			local lastCode = "no response"
			for _, instance in ipairs(instances) do
				local ok, res = pcall(function()
					return req({
						Url = instance,
						Method = "POST",
						Headers = { ["Content-Type"] = "application/json", ["Accept"] = "application/json", ["X-App-Key"] = tostring(LocalPlayer.UserId) },
						Body = game:GetService("HttpService"):JSONEncode({
							url = url, downloadMode = "audio", audioFormat = "mp3",
						}),
					})
				end)
				if ok and res and res.Body then
					local dok, decoded = pcall(function()
						return game:GetService("HttpService"):JSONDecode(res.Body)
					end)
					if dok and decoded and decoded.url then
						data = decoded
						break
					elseif dok and decoded and decoded.error and decoded.error.code then
						lastCode = decoded.error.code
					end
				end
			end
			if not data then
				notify(t("Conversion failed") .. ": " .. tostring(lastCode))
				return
			end
			downloadUrl = data.url
			fileName = data.filename
			pendingThumb = data.thumbnail
		end
		local ok, data = pcall(function()
			return game:HttpGet(downloadUrl)
		end)
		if not ok or not data or #data < 10000 then
			notify(t("Download failed."))
			return
		end
		if not fileName or fileName == "" then
			fileName = downloadUrl:match("([^/%?]+%.%w+)%??") or ("track_" .. tostring(os.time()) .. ".mp3")
		end
		fileName = fileName:gsub("[^%w%._%-]", "_")
		if not fileName:match("%.mp3$") and not fileName:match("%.ogg$") and not fileName:match("%.wav$") and not fileName:match("%.m4a$") then
			fileName = fileName .. ".mp3"
		end
		if pcall(writefile, "turtlemusic/" .. fileName, data) then
			if pendingThumb then
				pcall(function()
					if makefolder and isfolder and not isfolder("turtlemusic/.thumbs") then makefolder("turtlemusic/.thumbs") end
					writefile("turtlemusic/.thumbs/" .. fileName .. ".txt", pendingThumb)
				end)
			end
			VisualsAPI._musicJustAdded = fileName
			notify(t("Added") .. ": " .. fileName)
			VisualsAPI.refreshMusicTrackSelect(fileName)
			music.playlist = {}
		else
			notify(t("Failed to save the file."))
		end
	end)
end

-- ===== Startup song / intro music (song files live in the Script-Asset repo) =====
local Intro = {}
do

local INTRO_REPO_RAW = "https://raw.githubusercontent.com/kameniki/Script-Asset/refs/heads/main/"
local INTRO_LIST_API = "https://api.github.com/repos/kameniki/Script-Asset/contents/"
local INTRO_DIR = "ObsidianVisuals/intro"
local INTRO_CHOICE_FILE = "ObsidianVisuals/intro.txt"
local INTRO_FALLBACK_FILES = {
	"67.mp3",
	"capcut-explosion-sound.mp3",
	"dun-dun-dun-sound-effect-brass_8nFBccR.mp3",
	"gay.mp3",
	"huss-huss-huss_LEJDb5h.mp3",
	"kids-saying-yay-sound-effect_3.mp3",
	"metal-pipe-clang.mp3",
	"yippee-meme-sound-effect.mp3",
}
local STARTUP_SONG_URL = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/wassup-beijing.mp3"
local STARTUP_SONG_FILE = "wassup-beijing.mp3"
local startupSong = nil

local function introUrlEncode(name)
	return (name:gsub("[^%w%-%.%_%~]", function(c)
		return string.format("%%%02X", c:byte())
	end))
end

local function ensureIntroFolders()
	if makefolder and isfolder then
		pcall(function()
			if not isfolder("ObsidianVisuals") then
				makefolder("ObsidianVisuals")
			end
			if not isfolder(INTRO_DIR) then
				makefolder(INTRO_DIR)
			end
		end)
	end
end

local function readIntroChoice()
	if not (isfile and readfile) then
		return nil
	end
	local ok, data = pcall(readfile, INTRO_CHOICE_FILE)
	if ok and data then
		local name = tostring(data):match("^%s*(.-)%s*$")
		if name and name ~= "" then
			return name
		end
	end
	return nil
end

local function playIntroAsset(path)
	if not getcustomasset then
		return
	end
	local ok, asset = pcall(getcustomasset, path)
	if not ok or not asset then
		return
	end
	if startupSong then
		startupSong:Destroy()
		startupSong = nil
	end
	startupSong = Instance.new("Sound")
	startupSong.Name = "StartupSong"
	startupSong.SoundId = asset
	startupSong.Volume = 1
	startupSong.Parent = SoundService
	startupSong:Play()
end

local function downloadIntroFile(name)
	local path = INTRO_DIR .. "/" .. name
	if isfile and isfile(path) then
		return true
	end
	if not writefile then
		return false
	end
	local ok, data = pcall(function()
		return game:HttpGet(INTRO_REPO_RAW .. introUrlEncode(name))
	end)
	if not ok or not data or data == "" then
		return false
	end
	ensureIntroFolders()
	return pcall(writefile, path, data)
end

local function setIntroSong(name)
	if (readIntroChoice() or "Default") == (name or "Default") then
		return
	end
	ensureIntroFolders()
	if not name or name == "Default" then
		if delfile and isfile and isfile(INTRO_CHOICE_FILE) then
			pcall(delfile, INTRO_CHOICE_FILE)
		elseif writefile then
			pcall(writefile, INTRO_CHOICE_FILE, "")
		end
		Library:Notify({ Title = t("Intro Music"), Description = t("Intro Song") .. ": Default", Time = 3 })
		return
	end
	if writefile then
		pcall(writefile, INTRO_CHOICE_FILE, name)
	end
	task.spawn(function()
		downloadIntroFile(name)
	end)
	Library:Notify({ Title = t("Intro Music"), Description = t("Intro Song") .. ": " .. name, Time = 3 })
end

task.spawn(function()
	if not (writefile and getcustomasset) then
		print("[ObsidianVisuals] Startup song: writefile / getcustomasset is not available here")
		return
	end
	local chosen = readIntroChoice()
	if chosen then
		if downloadIntroFile(chosen) then
			playIntroAsset(INTRO_DIR .. "/" .. chosen)
			return
		end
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
	playIntroAsset(STARTUP_SONG_FILE)
end)

	Intro.readChoice = readIntroChoice
	Intro.setSong = setIntroSong
	Intro.download = downloadIntroFile
	Intro.playAsset = playIntroAsset
	Intro.defaultFile = STARTUP_SONG_FILE
	Intro.defaultUrl = STARTUP_SONG_URL
	Intro.fallbackFiles = INTRO_FALLBACK_FILES
	Intro.listApi = INTRO_LIST_API
	Intro.dir = INTRO_DIR
	Intro.stop = function()
		if startupSong then
			startupSong:Destroy()
			startupSong = nil
		end
	end
end

-- ===== Emote Player (ported from the user's emote script) =====

local function getEmoteAnimation(id)
	if vState.emoteAnim and vState.emoteAnimId == id then
		return vState.emoteAnim
	end
	local ok, objs = pcall(function()
		return game:GetObjects("rbxassetid://" .. tostring(id))
	end)
	if ok and objs and #objs > 0 then
		local anim = objs[1]:FindFirstChildOfClass("Animation", true) or objs[1]
		if anim and anim:IsA("Animation") then
			vState.emoteAnim = anim
			vState.emoteAnimId = id
			return anim
		end
	end
	return nil
end

local function stopEmote()
	if vState.emoteTrack then
		pcall(function()
			vState.emoteTrack:Stop()
		end)
		vState.emoteTrack = nil
	end
	vState.emotePlayingId = nil
end

local function ensureEmote()
	if not tg("EmoteToggle") then
		stopEmote()
		return
	end

	local id = tonumber(op("EmoteId")) or 77642313770606
	local speed = op("EmoteSpeed") or 1

	if vState.emotePlayingId ~= nil and vState.emotePlayingId ~= id then
		stopEmote()
	end

	local char = LocalPlayer.Character
	if not char then
		return
	end
	if char ~= vState.emoteChar then
		vState.emoteChar = char
		vState.emoteTrack = nil
		vState.emotePlayingId = nil
	end

	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum or hum.Health <= 0 then
		stopEmote()
		return
	end
	local animator = hum:FindFirstChildOfClass("Animator")
	if not animator then
		return
	end

	local anim = getEmoteAnimation(id)
	if not anim then
		return
	end

	local isPlaying = false
	if vState.emoteTrack then
		pcall(function()
			isPlaying = vState.emoteTrack.IsPlaying
		end)
	end

	if not isPlaying then
		for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
			pcall(function()
				tr:Stop()
			end)
		end
		local ok, tr = pcall(function()
			return animator:LoadAnimation(anim)
		end)
		if ok and tr then
			tr.Priority = Enum.AnimationPriority.Action4
			tr.Looped = true
			tr:Play()
			pcall(function()
				tr:AdjustSpeed(speed)
			end)
			vState.emoteTrack = tr
			vState.emotePlayingId = id
		end
	else
		pcall(function()
			vState.emoteTrack:AdjustSpeed(speed)
		end)
	end
end

table.insert(vState.connections, RunService.Heartbeat:Connect(function()
	pcall(ensureEmote)
end))

-- ===== Emote catalog (EmoteSniper.json) =====

local EMOTE_CATALOG_URL = "https://raw.githubusercontent.com/7yd7/sniper-Emote/refs/heads/test/EmoteSniper.json"
local EMOTE_RESULT_LIMIT = 20

local function setEmoteStatus(text)
	vState.emoteCatalogStatus = text
	if vState.emoteStatusLabel then
		pcall(function()
			vState.emoteStatusLabel:SetText(text)
		end)
	end
end

local function searchEmoteCatalog(query)
	local results = {}
	local catalog = vState.emoteCatalog
	if not catalog or not query or query == "" then
		return results
	end
	local q = string.lower(query)
	for _, entry in ipairs(catalog) do
		if entry and entry.name and entry.id and string.find(string.lower(entry.name), q, 1, true) then
			table.insert(results, entry.name .. " [" .. tostring(entry.id) .. "]")
			if #results >= EMOTE_RESULT_LIMIT then
				break
			end
		end
	end
	return results
end

task.spawn(function()
	local ok, decoded = pcall(function()
		local body = game:HttpGet(EMOTE_CATALOG_URL)
		return game:GetService("HttpService"):JSONDecode(body)
	end)
	if ok and decoded and type(decoded.data) == "table" then
		vState.emoteCatalog = decoded.data
		setEmoteStatus(string.format(t("Emote catalog: %d emotes loaded. Search by name below."), #decoded.data))
		print("[ObsidianVisuals] Emote catalog loaded: " .. tostring(#decoded.data) .. " emotes")
	else
		setEmoteStatus(t("Emote catalog: failed to load (manual ID still works)."))
		warn("[ObsidianVisuals] Emote catalog failed to load")
	end
end)

-- ===== Shaders (post-processing presets) =====

local SHADER_PRESETS = {
	Realistic = {
		Tint = Color3.fromRGB(255, 255, 255), Saturation = 0.2, Contrast = 0.3, Brightness = 0.01,
		BloomIntensity = 0.7, BloomSize = 38, BloomThreshold = 0.65,
		SunIntensity = 0.14, SunSpread = 0.95,
		DofFar = 0.35, DofFocus = 45, DofRadius = 35,
		Lighting = { ClockTime = 14, Brightness = 2.3, ExposureCompensation = 0.05 },
		Atmo = { Density = 0.28, Haze = 1.2 },
	},
	Vibrant = {
		Tint = Color3.fromRGB(255, 255, 255), Saturation = 0.95, Contrast = 0.3, Brightness = 0.04,
		BloomIntensity = 1.15, BloomSize = 48, BloomThreshold = 0.5,
		SunIntensity = 0.2, SunSpread = 1,
		DofFar = 0.3, DofFocus = 45, DofRadius = 35,
		Lighting = { ClockTime = 12.5, Brightness = 2.6, ExposureCompensation = 0.1 },
		Atmo = { Density = 0.25, Haze = 1, Glare = 0.2 },
	},
	Warm = {
		Tint = Color3.fromRGB(255, 190, 128), Saturation = 0.38, Contrast = 0.18, Brightness = 0.03,
		BloomIntensity = 0.85, BloomSize = 38, BloomThreshold = 0.6,
		SunIntensity = 0.36, SunSpread = 1,
		DofFar = 0.35, DofFocus = 45, DofRadius = 35,
		Lighting = { ClockTime = 16.8, Brightness = 2.3, ExposureCompensation = 0.08, OutdoorAmbient = Color3.fromRGB(150, 118, 88) },
		Atmo = { Density = 0.32, Haze = 2.2, Color = Color3.fromRGB(232, 196, 160), Decay = Color3.fromRGB(196, 140, 90) },
	},
	Cold = {
		Tint = Color3.fromRGB(148, 192, 255), Saturation = 0.24, Contrast = 0.26, Brightness = -0.01,
		BloomIntensity = 0.75, BloomSize = 42, BloomThreshold = 0.55,
		SunIntensity = 0.06, SunSpread = 0.9,
		DofFar = 0.4, DofFocus = 45, DofRadius = 35,
		Lighting = { ClockTime = 10, Brightness = 2.0, ExposureCompensation = 0, Ambient = Color3.fromRGB(82, 96, 122), OutdoorAmbient = Color3.fromRGB(108, 124, 150), FogColor = Color3.fromRGB(168, 194, 226), FogStart = 80, FogEnd = 700 },
		Atmo = { Density = 0.38, Haze = 3, Color = Color3.fromRGB(192, 212, 242), Decay = Color3.fromRGB(140, 166, 204) },
	},
	Night = {
		Tint = Color3.fromRGB(140, 160, 220), Saturation = 0.12, Contrast = 0.25, Brightness = -0.08,
		BloomIntensity = 1.1, BloomSize = 34, BloomThreshold = 0.35,
		SunIntensity = 0, SunSpread = 0.9,
		DofFar = 0.45, DofFocus = 40, DofRadius = 30,
		Lighting = { ClockTime = 2, Brightness = 1.6, ExposureCompensation = 0.05, Ambient = Color3.fromRGB(52, 58, 86), OutdoorAmbient = Color3.fromRGB(70, 80, 118), EnvironmentDiffuseScale = 0.5, EnvironmentSpecularScale = 0.7, FogColor = Color3.fromRGB(22, 26, 48), FogStart = 60, FogEnd = 600 },
		Atmo = { Density = 0.4, Haze = 2, Color = Color3.fromRGB(88, 100, 146), Decay = Color3.fromRGB(40, 46, 80), Glare = 0 },
	},
	Vintage = {
		Tint = Color3.fromRGB(255, 210, 148), Saturation = -0.55, Contrast = 0.24, Brightness = 0.02,
		BloomIntensity = 0.55, BloomSize = 30, BloomThreshold = 0.7,
		SunIntensity = 0.14, SunSpread = 1,
		DofFar = 0.5, DofFocus = 35, DofRadius = 25, Blur = 1.5,
		Lighting = { ClockTime = 15.5, Brightness = 2.1, ExposureCompensation = 0.05, FogColor = Color3.fromRGB(216, 192, 156), FogStart = 100, FogEnd = 650 },
		Atmo = { Density = 0.36, Haze = 3, Color = Color3.fromRGB(224, 196, 152), Decay = Color3.fromRGB(182, 150, 108) },
	},
	Noir = {
		Tint = Color3.fromRGB(255, 255, 255), Saturation = -1, Contrast = 0.6, Brightness = -0.02,
		BloomIntensity = 0.6, BloomSize = 28, BloomThreshold = 0.6,
		SunIntensity = 0, SunSpread = 0.9,
		DofFar = 0.4, DofFocus = 40, DofRadius = 30,
		Lighting = { ClockTime = 23.5, Brightness = 1.5, ExposureCompensation = 0, Ambient = Color3.fromRGB(58, 58, 58), OutdoorAmbient = Color3.fromRGB(80, 80, 80), FogColor = Color3.fromRGB(18, 18, 18), FogStart = 60, FogEnd = 520 },
		Atmo = { Density = 0.42, Haze = 2, Color = Color3.fromRGB(150, 150, 150), Decay = Color3.fromRGB(40, 40, 40) },
	},
	Sunset = {
		Tint = Color3.fromRGB(255, 158, 88), Saturation = 0.55, Contrast = 0.22, Brightness = 0.02,
		BloomIntensity = 1.25, BloomSize = 52, BloomThreshold = 0.45,
		SunIntensity = 0.45, SunSpread = 1,
		DofFar = 0.35, DofFocus = 45, DofRadius = 35,
		Lighting = { ClockTime = 17.8, Brightness = 2.2, ExposureCompensation = 0.1, OutdoorAmbient = Color3.fromRGB(152, 106, 74), FogColor = Color3.fromRGB(242, 172, 120), FogStart = 120, FogEnd = 850 },
		Atmo = { Density = 0.3, Haze = 2.6, Color = Color3.fromRGB(255, 182, 122), Decay = Color3.fromRGB(255, 118, 58), Glare = 0.7 },
	},
	Dream = {
		Tint = Color3.fromRGB(255, 203, 236), Saturation = 0.45, Contrast = -0.08, Brightness = 0.1,
		BloomIntensity = 1.5, BloomSize = 64, BloomThreshold = 0.35,
		SunIntensity = 0.22, SunSpread = 1,
		DofFar = 0.7, DofFocus = 30, DofRadius = 20, Blur = 2.5,
		Lighting = { ClockTime = 18.2, Brightness = 2.4, ExposureCompensation = 0.12, FogColor = Color3.fromRGB(255, 202, 232), FogStart = 90, FogEnd = 560 },
		Atmo = { Density = 0.36, Haze = 3.6, Color = Color3.fromRGB(255, 192, 222), Decay = Color3.fromRGB(255, 150, 202), Glare = 0.4 },
	},
}

local function ensureShaderEffects()
	if vState.shaderCC and vState.shaderCC.Parent then
		return
	end
	for _, name in ipairs({ "OVShaderCC", "OVShaderBloom", "OVShaderSun", "OVShaderDOF", "OVShaderBlur" }) do
		local old = Lighting:FindFirstChild(name)
		if old then
			old:Destroy()
		end
	end
	local cc = Instance.new("ColorCorrectionEffect")
	cc.Name = "OVShaderCC"
	cc.Parent = Lighting
	local bloom = Instance.new("BloomEffect")
	bloom.Name = "OVShaderBloom"
	bloom.Parent = Lighting
	local sun = Instance.new("SunRaysEffect")
	sun.Name = "OVShaderSun"
	sun.Parent = Lighting
	local dof = Instance.new("DepthOfFieldEffect")
	dof.Name = "OVShaderDOF"
	dof.Parent = Lighting
	local blur = Instance.new("BlurEffect")
	blur.Name = "OVShaderBlur"
	blur.Parent = Lighting
	vState.shaderCC = cc
	vState.shaderBloom = bloom
	vState.shaderSun = sun
	vState.shaderDOF = dof
	vState.shaderBlur = blur
end

local shaderSnapshot = nil
local shaderOwnAtmo = nil

local SHADER_LIGHTING_PROPS = {
	"ClockTime", "Brightness", "ExposureCompensation", "Ambient", "OutdoorAmbient",
	"EnvironmentDiffuseScale", "EnvironmentSpecularScale", "FogColor", "FogStart", "FogEnd",
}
local SHADER_EFFECT_PROPS = {
	ColorCorrectionEffect = { "TintColor", "Saturation", "Contrast", "Brightness", "Enabled" },
	BloomEffect = { "Intensity", "Size", "Threshold", "Enabled" },
	SunRaysEffect = { "Intensity", "Spread", "Enabled" },
	DepthOfFieldEffect = { "FarIntensity", "NearIntensity", "FocusDistance", "InFocusRadius", "Enabled" },
	BlurEffect = { "Size", "Enabled" },
}
local SHADER_EFFECT_NEUTRAL = {
	ColorCorrectionEffect = { TintColor = Color3.fromRGB(255, 255, 255), Saturation = 0, Contrast = 0, Brightness = 0 },
	BloomEffect = { Intensity = 0 },
	SunRaysEffect = { Intensity = 0 },
	DepthOfFieldEffect = { FarIntensity = 0, NearIntensity = 0 },
	BlurEffect = { Size = 0 },
}
local SHADER_ATMO_PROPS = { "Density", "Haze", "Color", "Decay", "Glare", "Offset" }

local function snapshotShaderEnvironment()
	if shaderSnapshot then
		return
	end
	local snap = { lighting = {}, effects = {}, atmoProps = nil }
	for _, prop in ipairs(SHADER_LIGHTING_PROPS) do
		snap.lighting[prop] = Lighting[prop]
	end
	for _, child in ipairs(Lighting:GetChildren()) do
		local props = SHADER_EFFECT_PROPS[child.ClassName]
		if props and child.Name:sub(1, 8) ~= "OVShader" then
			local saved = {}
			for _, prop in ipairs(props) do
				saved[prop] = child[prop]
			end
			snap.effects[child] = saved
		end
	end
	local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
	if atmo and atmo.Name ~= "OVShaderAtmo" then
		local saved = {}
		for _, prop in ipairs(SHADER_ATMO_PROPS) do
			saved[prop] = atmo[prop]
		end
		snap.atmoProps = saved
	end
	shaderSnapshot = snap
end

local function restoreShaderEnvironment(clearSnapshot)
	if shaderSnapshot then
		for prop, value in pairs(shaderSnapshot.lighting) do
			pcall(function()
				Lighting[prop] = value
			end)
		end
		for inst, saved in pairs(shaderSnapshot.effects) do
			if inst and inst.Parent then
				for prop, value in pairs(saved) do
					pcall(function()
						inst[prop] = value
					end)
				end
			end
		end
		if shaderSnapshot.atmoProps then
			local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
			if atmo and atmo.Name ~= "OVShaderAtmo" then
				for prop, value in pairs(shaderSnapshot.atmoProps) do
					pcall(function()
						atmo[prop] = value
					end)
				end
			end
		end
	end
	if shaderOwnAtmo then
		shaderOwnAtmo:Destroy()
		shaderOwnAtmo = nil
	end
	if clearSnapshot then
		shaderSnapshot = nil
	end
end

local function neutralizeGameEffects()
	if not shaderSnapshot then
		return
	end
	for inst in pairs(shaderSnapshot.effects) do
		if inst and inst.Parent then
			local neutral = SHADER_EFFECT_NEUTRAL[inst.ClassName]
			if neutral then
				for prop, value in pairs(neutral) do
					pcall(function()
						inst[prop] = value
					end)
				end
			end
		end
	end
end

local function getShaderAtmosphere()
	local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
	if atmo and atmo.Name ~= "OVShaderAtmo" then
		return atmo
	end
	if shaderOwnAtmo and shaderOwnAtmo.Parent then
		return shaderOwnAtmo
	end
	local created = Instance.new("Atmosphere")
	created.Name = "OVShaderAtmo"
	created.Parent = Lighting
	shaderOwnAtmo = created
	return created
end

local function applyPresetEnvironment(preset)
	if preset.Lighting then
		for prop, value in pairs(preset.Lighting) do
			pcall(function()
				Lighting[prop] = value
			end)
		end
	end
	if preset.Atmo then
		local atmo = getShaderAtmosphere()
		for prop, value in pairs(preset.Atmo) do
			pcall(function()
				atmo[prop] = value
			end)
		end
	end
end

local function applyShaderImpl(on, presetName)
	local preset = SHADER_PRESETS[presetName or "Realistic"]
	if not on or not preset then
		for _, key in ipairs({ "shaderCC", "shaderBloom", "shaderSun", "shaderDOF", "shaderBlur" }) do
			if vState[key] then
				vState[key].Enabled = false
			end
		end
		restoreShaderEnvironment(true)
		return
	end
	snapshotShaderEnvironment()
	restoreShaderEnvironment(false)
	neutralizeGameEffects()
	ensureShaderEffects()
	local cc, bloom, sun = vState.shaderCC, vState.shaderBloom, vState.shaderSun
	local dof, blur = vState.shaderDOF, vState.shaderBlur
	cc.TintColor = preset.Tint
	cc.Saturation = preset.Saturation
	cc.Contrast = preset.Contrast
	cc.Brightness = preset.Brightness
	cc.Enabled = true
	bloom.Intensity = preset.BloomIntensity
	bloom.Size = preset.BloomSize
	bloom.Threshold = preset.BloomThreshold
	bloom.Enabled = true
	sun.Intensity = preset.SunIntensity
	sun.Spread = preset.SunSpread
	sun.Enabled = preset.SunIntensity > 0
	local dofFar = preset.DofFar or 0
	local dofNear = preset.DofNear or 0
	dof.FarIntensity = dofFar
	dof.NearIntensity = dofNear
	dof.FocusDistance = preset.DofFocus or 45
	dof.InFocusRadius = preset.DofRadius or 35
	dof.Enabled = dofFar > 0 or dofNear > 0
	local blurSize = preset.Blur or 0
	blur.Size = blurSize
	blur.Enabled = blurSize > 0
	applyPresetEnvironment(preset)
end

local function applyShader()
	applyShaderImpl(tg("ShaderToggle"), op("ShaderPreset") or "Realistic")
end

local function removeShader()
	restoreShaderEnvironment(true)
	for _, key in ipairs({ "shaderCC", "shaderBloom", "shaderSun", "shaderDOF", "shaderBlur" }) do
		if vState[key] then
			vState[key]:Destroy()
			vState[key] = nil
		end
	end
end

-- ===== Weather (rain / snow) =====

local RAIN_TEXTURE = "rbxassetid://97568157179715"
local SNOW_TEXTURE = ""

local weatherFolder = Instance.new("Folder")
weatherFolder.Name = "HKVisualsWeather"
weatherFolder.Parent = workspace_

local weatherPart = Instance.new("Part")
weatherPart.Name = "WeatherPart"
weatherPart.Size = Vector3.new(90, 1, 90)
weatherPart.Anchored = true
weatherPart.CanCollide = false
weatherPart.CanTouch = false
weatherPart.CanQuery = false
weatherPart.CastShadow = false
weatherPart.Transparency = 1
weatherPart.Parent = weatherFolder

local snowPart = Instance.new("Part")
snowPart.Name = "SnowPart"
snowPart.Size = Vector3.new(500, 1, 500)
snowPart.Anchored = true
snowPart.CanCollide = false
snowPart.CanTouch = false
snowPart.CanQuery = false
snowPart.CastShadow = false
snowPart.Transparency = 1
snowPart.Parent = weatherFolder

local rainEmitter = Instance.new("ParticleEmitter")
rainEmitter.Name = "Rain"
rainEmitter.Texture = RAIN_TEXTURE
rainEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
rainEmitter.Rate = 600
rainEmitter.Lifetime = NumberRange.new(0.45, 0.7)
rainEmitter.Speed = NumberRange.new(55, 70)
rainEmitter.EmissionDirection = Enum.NormalId.Bottom
rainEmitter.SpreadAngle = Vector2.new(4, 4)
rainEmitter.Size = NumberSequence.new(0.55)
rainEmitter.Transparency = NumberSequence.new(0.35)
rainEmitter.Color = ColorSequence.new(Color3.fromRGB(190, 210, 255))
rainEmitter.LightEmission = 0.3
rainEmitter.Enabled = false
rainEmitter.Parent = weatherPart

local snowEmitter = Instance.new("ParticleEmitter")
snowEmitter.Name = "Snow"
if SNOW_TEXTURE ~= "" then
	snowEmitter.Texture = SNOW_TEXTURE
end
snowEmitter.Rate = 400
snowEmitter.Lifetime = NumberRange.new(3, 4.5)
snowEmitter.Speed = NumberRange.new(3, 6)
snowEmitter.Acceleration = Vector3.new(0, -1.5, 0)
snowEmitter.EmissionDirection = Enum.NormalId.Bottom
snowEmitter.SpreadAngle = Vector2.new(15, 15)
snowEmitter.Size = NumberSequence.new(0.55)
snowEmitter.Transparency = NumberSequence.new(0.05)
snowEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
snowEmitter.LightEmission = 0.4
snowEmitter.Enabled = false
snowEmitter.Parent = snowPart

local snowCorePart = Instance.new("Part")
snowCorePart.Name = "SnowCorePart"
snowCorePart.Size = Vector3.new(50, 1, 50)
snowCorePart.Anchored = true
snowCorePart.CanCollide = false
snowCorePart.CanTouch = false
snowCorePart.CanQuery = false
snowCorePart.CastShadow = false
snowCorePart.Transparency = 1
snowCorePart.Parent = weatherFolder

local snowCoreEmitter = Instance.new("ParticleEmitter")
snowCoreEmitter.Name = "SnowCore"
if SNOW_TEXTURE ~= "" then
	snowCoreEmitter.Texture = SNOW_TEXTURE
end
snowCoreEmitter.Rate = 400
snowCoreEmitter.Lifetime = NumberRange.new(4, 7)
snowCoreEmitter.Speed = NumberRange.new(3, 6)
snowCoreEmitter.Acceleration = Vector3.new(0, -1.5, 0)
snowCoreEmitter.EmissionDirection = Enum.NormalId.Bottom
snowCoreEmitter.SpreadAngle = Vector2.new(15, 15)
snowCoreEmitter.Size = NumberSequence.new(0.55)
snowCoreEmitter.Transparency = NumberSequence.new(0.05)
snowCoreEmitter.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
snowCoreEmitter.LightEmission = 0.4
snowCoreEmitter.Enabled = false
snowCoreEmitter.Parent = snowCorePart

VisualsAPI.Weather = { nextStrike = 0, flashUntil = 0, flashCC = nil }
do
local leavesPart = Instance.new("Part")
leavesPart.Name = "LeavesPart"
leavesPart.Size = Vector3.new(120, 1, 120)
leavesPart.Anchored = true
leavesPart.CanCollide = false
leavesPart.CanTouch = false
leavesPart.CanQuery = false
leavesPart.CastShadow = false
leavesPart.Transparency = 1
leavesPart.Parent = weatherFolder

local function makePetalEmitter(name, texture, size)
	local pe = Instance.new("ParticleEmitter")
	pe.Name = name
	pe.Texture = texture
	pe.Rate = 100
	pe.Lifetime = NumberRange.new(4, 7)
	pe.Speed = NumberRange.new(2, 4)
	pe.Acceleration = Vector3.new(4, -1.2, 1)
	pe.EmissionDirection = Enum.NormalId.Bottom
	pe.SpreadAngle = Vector2.new(25, 25)
	pe.Size = NumberSequence.new(size)
	pe.Transparency = NumberSequence.new(0.1)
	pe.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
	pe.Rotation = NumberRange.new(0, 360)
	pe.RotSpeed = NumberRange.new(-180, 180)
	pe.LightEmission = 0.3
	pe.Enabled = false
	pe.Parent = leavesPart
	return pe
end
VisualsAPI.Weather.leavesEmitter = makePetalEmitter("FallingLeaves", "", 1)
VisualsAPI.Weather.sakuraEmitter = makePetalEmitter("CherryBlossoms", "", 0.7)
task.spawn(function()
	VisualsAPI.Weather.leavesEmitter.Texture = VisualsAPI.resolveDecalImage(899737089)
	VisualsAPI.Weather.sakuraEmitter.Texture = VisualsAPI.resolveDecalImage(2266315773)
end)
VisualsAPI.Weather.leavesPart = leavesPart
end

-- ===== Rain sound =====

local RAIN_SOUND_ID = 9064263922
local rainSound = nil

local function setRainSound(on)
	if on then
		local id = RAIN_SOUND_ID
		if not rainSound then
			rainSound = Instance.new("Sound")
			rainSound.Name = "OVRainSound"
			rainSound.Looped = true
			rainSound.Parent = game:GetService("SoundService")
		end
		local want = "rbxassetid://" .. tostring(id)
		if rainSound.SoundId ~= want then
			rainSound.SoundId = want
		end
		rainSound.Volume = (op("RainSoundVolume") or 50) / 100
		if not rainSound.IsPlaying then
			rainSound:Play()
		end
	elseif rainSound and rainSound.IsPlaying then
		rainSound:Stop()
	end
end

local function destroyRainSound()
	if rainSound then
		rainSound:Stop()
		rainSound:Destroy()
		rainSound = nil
	end
end

-- ===== Skybox changer =====

local SKYBOX_BASE = "https://raw.githubusercontent.com/kameniki/kameniki.github.io/refs/heads/main/"
local SKYBOX_SETS = {
	owner = {
		kind = "url",
		faces = {
			Bk = SKYBOX_BASE .. "back.png",
			Ft = SKYBOX_BASE .. "front.png",
			Lf = SKYBOX_BASE .. "left.png",
			Rt = SKYBOX_BASE .. "right.png",
			Up = SKYBOX_BASE .. "up.png",
			Dn = SKYBOX_BASE .. "down.png",
		},
	},

	Space = {
		kind = "id",
		faces = {
			Bk = 149397692,
			Ft = 149397697,
			Lf = 149397684,
			Rt = 149397688,
			Up = 149397702,
			Dn = 149397686,
		},
	},
	Night = {
		kind = "id",
		faces = {
			Bk = 12064107,
			Ft = 12064121,
			Lf = 12063984,
			Rt = 12064115,
			Up = 12064131,
			Dn = 12064152,
		},
	},

	["Purple Nebula"] = {
		kind = "id",
		faces = { Bk = 159454299, Ft = 159454293, Lf = 159454286, Rt = 159454300, Up = 159454288, Dn = 159454296 },
	},
	Christmas = {
		kind = "id",
		faces = { Bk = 155657655, Ft = 155657609, Lf = 155657671, Rt = 155657619, Up = 155674931, Dn = 155674246 },
	},
	Tattletail = {
		kind = "id",
		faces = { Bk = 140303809601361, Ft = 123928107244181, Lf = 75856428387182, Rt = 104710795412949, Up = 120327360847306, Dn = 120327360847306 },
	},
	Clouds = {
		kind = "id",
		faces = { Bk = 225469345, Ft = 225469359, Lf = 225469364, Rt = 225469372, Up = 225469380, Dn = 225469349 },
	},
	Sunrise = {
		kind = "id",
		faces = { Bk = 600830446, Ft = 600832720, Lf = 600886090, Rt = 600833862, Up = 600835177, Dn = 600831635 },
	},
	["Dark Storms"] = {
		kind = "id",
		faces = { Bk = 150283828, Ft = 150283781, Lf = 150283702, Rt = 150283748, Up = 150283877, Dn = 150283728 },
	},
	["Pink Daylight"] = {
		kind = "id",
		faces = { Bk = 271042516, Ft = 271042556, Lf = 271042310, Rt = 271042467, Up = 271077958, Dn = 271077243 },
	},
	["Morning Glow"] = {
		kind = "id",
		faces = { Bk = 1417494030, Ft = 1417494253, Lf = 1417494402, Rt = 1417494499, Up = 1417494643, Dn = 1417494146 },
	},
	["Setting Sun"] = {
		kind = "id",
		faces = { Bk = 626460377, Ft = 626460513, Lf = 626473032, Rt = 626458639, Up = 626460625, Dn = 626460216 },
	},
	["Fade Blue"] = {
		kind = "id",
		faces = { Bk = 153695414, Ft = 153695452, Lf = 153695320, Rt = 153695383, Up = 153695471, Dn = 153695352 },
	},
	["Elegant Morning"] = {
		kind = "id",
		faces = { Bk = 153767241, Ft = 153767266, Lf = 153767200, Rt = 153767231, Up = 153767288, Dn = 153767216 },
	},
	Neptune = {
		kind = "id",
		faces = { Bk = 218955819, Ft = 218954524, Lf = 218958493, Rt = 218957134, Up = 218950090, Dn = 218953419 },
	},
	Redshift = {
		kind = "id",
		faces = { Bk = 401664839, Ft = 401664960, Lf = 401664881, Rt = 401664901, Up = 401664936, Dn = 401664862 },
	},
	["Aesthetic Night"] = {
		kind = "id",
		faces = { Bk = 1045964490, Ft = 1045964655, Lf = 1045964655, Rt = 1045964655, Up = 1045962969, Dn = 1045964368 },
	},
	GoldenHiveSky = {
		kind = "id",
		faces = { Bk = 94794171422863, Ft = 94794171422863, Lf = 94794171422863, Rt = 94794171422863, Up = 94794171422863, Dn = 94794171422863 },
	},

	Planet = {
		kind = "id",
		faces = { Bk = 11844076072, Ft = 11844067209, Lf = 11844063543, Rt = 11844058446, Up = 11844053742, Dn = 11844069700 },
	},
	["Night Sky"] = {
		kind = "id",
		faces = { Bk = 15536110634, Ft = 15536116141, Lf = 15536114370, Rt = 15536118762, Up = 15536117282, Dn = 15536112543 },
	},
	["Day Sky"] = {
		kind = "id",
		faces = { Bk = 9544505500, Ft = 9544504852, Lf = 9544547694, Rt = 9544547542, Up = 9544547398, Dn = 9544547905 },
	},
	["Construction Site"] = {
		kind = "id",
		faces = { Bk = 133184290, Ft = 133184318, Lf = 133184299, Rt = 133184333, Up = 133184341, Dn = 133184311 },
	},
	["Red Sky"] = {
		kind = "id",
		faces = { Bk = 1012890, Ft = 1012887, Lf = 1012889, Rt = 1012888, Up = 1014449, Dn = 1012891 },
	},
	["Half Rain"] = {
		kind = "id",
		faces = { Bk = 4495864450, Ft = 4495865458, Lf = 4495866035, Rt = 4495866584, Up = 4495867486, Dn = 4495864887 },
	},
	["Rain Sky"] = {
		kind = "id",
		faces = { Bk = 4498828382, Ft = 4498829917, Lf = 4498830911, Rt = 4498830417, Up = 4498831746, Dn = 4498828812 },
	},
	Daytime = {
		kind = "id",
		faces = { Bk = 153258865, Ft = 153258844, Lf = 153258851, Rt = 153259421, Up = 153259943, Dn = 153259937 },
	},
	["Black Ice"] = {
		kind = "id",
		faces = { Bk = 6444884337, Ft = 6444884337, Lf = 6444884337, Rt = 6444884337, Up = 6412503613, Dn = 6444884785 },
	},
	["Evening Sky"] = {
		kind = "id",
		faces = { Bk = 16136021536, Ft = 16136021536, Lf = 16136021536, Rt = 16136021536, Up = 16136023362, Dn = 16136025360 },
	},
	["Starry Night"] = {
		kind = "id",
		faces = { Bk = 147590803, Ft = 147590803, Lf = 147590803, Rt = 147590803, Up = 147590803, Dn = 147590803 },
	},
	Storm = {
		kind = "id",
		faces = { Bk = 10258337305, Ft = 10258337305, Lf = 10258337305, Rt = 10258337305, Up = 10258337305, Dn = 10258337305 },
	},
}
local SKYBOX_FACE_PROPS = {
	Bk = "SkyboxBk",
	Ft = "SkyboxFt",
	Lf = "SkyboxLf",
	Rt = "SkyboxRt",
	Up = "SkyboxUp",
	Dn = "SkyboxDn",
}

local skyState = {
	sky = nil,
	parked = nil,
	applying = false,
	appliedName = nil,
}

local function ensureSkyboxFolder(path)
	if isfolder and makefolder and not isfolder(path) then
		pcall(makefolder, path)
	end
end

local function fetchSkyboxFaces(setName, set)
	if set.kind == "id" then
		local faces = {}
		for faceKey, id in pairs(set.faces) do
			faces[faceKey] = "rbxassetid://" .. tostring(id)
		end
		return faces
	end
	if not (writefile and getcustomasset) then
		return nil
	end
	ensureSkyboxFolder("ObsidianVisuals")
	ensureSkyboxFolder("ObsidianVisuals/skybox")
	ensureSkyboxFolder("ObsidianVisuals/skybox/" .. setName)
	local faces = {}
	for faceKey, url in pairs(set.faces) do
		local path = "ObsidianVisuals/skybox/" .. setName .. "/" .. faceKey .. ".png"
		if not (isfile and isfile(path)) then
			local ok, body = pcall(function()
				return game:HttpGet(url)
			end)
			if not ok or type(body) ~= "string" or body:sub(1, 4) ~= "\137PNG" then
				return nil
			end
			local wok = pcall(writefile, path, body)
			if not wok then
				return nil
			end
		end
		local aok, asset = pcall(getcustomasset, path)
		if not aok or not asset then
			return nil
		end
		faces[faceKey] = asset
	end
	return faces
end

local function removeSkybox()
	if skyState.sky then
		skyState.sky:Destroy()
		skyState.sky = nil
	end
	if skyState.parked then
		skyState.parked.Parent = Lighting
		skyState.parked = nil
	end
	skyState.appliedName = nil
	skyState.appliedFrom = nil
end

local function applySkybox(setNameOverride, fromTag)
	local setName = setNameOverride or op("SkyboxPreset") or "owner"
	local set = SKYBOX_SETS[setName]
	if not set then
		removeSkybox()
		return
	end
	if not setNameOverride and not tg("SkyboxToggle") then
		removeSkybox()
		return
	end
	if skyState.applying or (skyState.appliedName == setName and skyState.appliedFrom == fromTag) then
		return
	end
	skyState.applying = true
	task.spawn(function()
		local ok, faces = pcall(fetchSkyboxFaces, setName, set)
		skyState.applying = false
		if not ok or not faces then
			Library:Notify({ Title = t("Skybox"), Description = t("Failed to load the skybox images."), Time = 4 })
			return
		end
		if fromTag then
			if skyState.desiredFrom ~= fromTag or skyState.desiredName ~= setName then
				return
			end
		elseif not tg("SkyboxToggle") then
			return
		end
		removeSkybox()
		local existing = Lighting:FindFirstChildOfClass("Sky")
		if existing then
			skyState.parked = existing
			existing.Parent = nil
		end
		local sky = Instance.new("Sky")
		sky.Name = "OVSkybox"
		for faceKey, prop in pairs(SKYBOX_FACE_PROPS) do
			sky[prop] = faces[faceKey]
		end
		sky.Parent = Lighting
		skyState.sky = sky
		skyState.appliedName = setName
		skyState.appliedFrom = fromTag
	end)
end

-- ===== Peer sync (via the user's Cloudflare Worker) =====

local AVPlayers = game:GetService("Players")
local AVLocalPlayer = AVPlayers.LocalPlayer

local PEER_SYNC_URL = "https://ovsync.yk8c8kpv49.workers.dev"
local PEER_SYNC_KEY = "ovsync-v1"
local HttpService = game:GetService("HttpService")

local peerState = {
	enabled = false,
	rigs = {},
	connections = {},
	statusLabel = nil,
	profile = nil,
	lastSig = nil,
	lastReportAt = 0,
	lastStates = {},
	skySourceUserId = nil,
	skyDropdown = nil,
	skyValuesKey = nil,
	chatPrimed = false,
	chatLines = {},
	chatSeen = {},
	chatLastTs = 0,
	chatLabel = nil,
	sentLog = {},
}

local function peerHttpRequest()
	local f = nil
	pcall(function()
		if syn and syn.request then
			f = syn.request
		elseif http_request then
			f = http_request
		elseif request then
			f = request
		elseif http and http.request then
			f = http.request
		end
	end)
	return f
end

local function peerCall(method, path, body)
	local req = peerHttpRequest()
	if not req then
		return nil
	end
	local ok, res = pcall(function()
		return req({
			Url = PEER_SYNC_URL .. path,
			Method = method,
			Headers = {
				["Content-Type"] = "application/json",
				["X-App-Key"] = PEER_SYNC_KEY,
			},
			Body = body and HttpService:JSONEncode(body) or nil,
		})
	end)
	if not ok or not res or not res.Body then
		return nil
	end
	local dok, decoded = pcall(function()
		return HttpService:JSONDecode(res.Body)
	end)
	if not dok then
		return nil
	end
	return decoded
end

local function myExecutorName()
	local name = "Unknown"
	pcall(function()
		if identifyexecutor then
			local n, v = identifyexecutor()
			name = tostring(n)
			if v then
				name = name .. " " .. tostring(v)
			end
		end
	end)
	return name
end

local function myProfile()
	if peerState.profile then
		return peerState.profile
	end
	local device = "PC"
	pcall(function()
		local uis = game:GetService("UserInputService")
		local gui = game:GetService("GuiService")
		local vrOk, vr = pcall(function()
			return game:GetService("VRService").VREnabled
		end)
		if vrOk and vr then
			device = "VR"
		elseif gui:IsTenFootInterface() then
			device = "Console"
		elseif uis.TouchEnabled and not uis.KeyboardEnabled then
			device = "Mobile"
		end
	end)
	local country = "??"
	pcall(function()
		local loc = game:GetService("LocalizationService")
		local rid = loc.RobloxLocaleId
		local suffix = rid and (rid:match("[-_](%a%a)$") or rid:match("^(%a%a)$"))
		if suffix then
			country = suffix:upper()
		end
	end)
	peerState.profile = { country = country, device = device }

	task.spawn(function()
		local ok, code = pcall(function()
			return game:GetService("LocalizationService"):GetCountryCodeForPlayerAsync(LocalPlayer)
		end)
		if ok and code and code ~= "" and peerState.profile then
			peerState.profile.country = code
		end
	end)
	return peerState.profile
end

local envOverride = {
	active = false,
	userId = nil,
	sig = nil,
	rain = false,
	rainAmt = 600,
	snow = false,
	snowAmt = 400,
	weather = "None",
	weatherAmt = 100,
}

local function myPeerState()
	local profile = myProfile()
	local function colorArr(c)
		if typeof(c) == "Color3" then
			return { math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5) }
		end
		return { 133, 220, 255 }
	end
	local musicState = { playing = false, track = "", pos = 0, vol = music.volume or 0.5 }
	if music.playing and music.sound then
		local path = music.playlist[music.index]
		musicState.playing = music.sound.IsPlaying == true
		musicState.track = path and path:match("[^/\\]+$") or ""
		musicState.pos = music.sound.TimePosition or 0
	end
	return {
		userId = LocalPlayer.UserId,
		jobId = game.JobId,
		placeId = game.PlaceId,
		name = LocalPlayer.Name,
		executor = myExecutorName(),
		bio = op("PeerBio") or "",
		country = profile.country,
		device = profile.device,
		fx = {
			wings = tg("AngelToggle"),
			halo = tg("HaloToggle"),
			trail = tg("TrailToggle"),
			forcefield = tg("ForceFieldToggle"),
			rainbow = tg("RainbowToggle"),
			headless = tg("HeadlessToggle"),
			brainrot = tg("FollowersToggle"),
			gloss = tg("GlossToggle"),
			hc = colorArr(op("HaloColor")),
			wc = colorArr(op("AngelColor")),
			tc = colorArr(op("TrailColor")),
		},
		skybox = {
			on = tg("SkyboxToggle"),
			preset = op("SkyboxPreset") or "owner",
		},
		car = {
			on = tg("CarToggle"),
			preset = op("CarPreset") or "Sports Car",
		},
		spawn = {
			on = tg("SpawnAsToggle"),
			character = op("SpawnAsCharacter") or "Tung Tung Tung Sahur",
			yaw = op("SpawnAsYaw") or 0,
			spin = tg("SpawnAsSpin"),
			spinSpeed = op("SpawnAsSpinSpeed") or 90,
		},
		accessories = VisualsAPI.Accessories and VisualsAPI.Accessories.selectedIds() or {},
		korblox = VisualsAPI.KorbloxLegs and VisualsAPI.KorbloxLegs.choice or "None",
		env = {
			rain = (op("Weather") == "Rain" or op("Weather") == "Thunderstorm"),
			rainAmt = math.floor(600 * ((op("WeatherAmount") or 100) / 100)),
			snow = op("Weather") == "Snow",
			snowAmt = math.floor(400 * ((op("WeatherAmount") or 100) / 100)),
			weather = op("Weather") or "None",
			weatherAmt = op("WeatherAmount") or 100,
			shaderOn = tg("ShaderToggle"),
			shader = op("ShaderPreset") or "Realistic",
		},
		music = musicState,
		land = vState.peerLand or { p = "", t = 0 },
	}
end

local function newPeerHaloRing(parent, size, name)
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
	pe.Parent = parent
	return pe
end

local function buildPeerRig(player, state)
	local rig = {
		userId = player.UserId,
		fx = state.fx or {},
		ffOriginals = setmetatable({}, { __mode = "k" }),
		carOriginals = setmetatable({}, { __mode = "k" }),
		charRef = nil,
	}
	local folder = Instance.new("Folder")
	folder.Name = "OVPeerFx_" .. player.UserId
	folder.Parent = workspace_
	rig.folder = folder

	local haloPart = Instance.new("Part")
	haloPart.Name = "HaloPart"
	haloPart.Size = Vector3.new(2, 1, 1)
	haloPart.Material = Enum.Material.ForceField
	haloPart.Anchored = true
	haloPart.CanCollide = false
	haloPart.Transparency = 1
	haloPart.Parent = folder
	local haloAtt = Instance.new("Attachment")
	haloAtt.CFrame = haloAttachment.CFrame
	haloAtt.Visible = false
	haloAtt.Parent = haloPart
	rig.haloPart = haloPart
	rig.haloEmitters = {
		newPeerHaloRing(haloAtt, NumberSequence.new({
			NumberSequenceKeypoint.new(0, 2.5),
			NumberSequenceKeypoint.new(1, 3),
		}), "Ring1"),
		newPeerHaloRing(haloAtt, NumberSequence.new({
			NumberSequenceKeypoint.new(0, 2),
			NumberSequenceKeypoint.new(1, 3),
		}), "Ring2"),
	}

	local wingPart = Instance.new("Part")
	wingPart.Name = "AngelRoot"
	wingPart.Size = Vector3.new(2, 2, 1)
	wingPart.Material = Enum.Material.ForceField
	wingPart.Anchored = true
	wingPart.CanCollide = false
	wingPart.Transparency = 1
	wingPart.Parent = folder
	local wAttL = Instance.new("Attachment")
	wAttL.CFrame = attL.CFrame
	wAttL.Parent = wingPart
	local wAttR = Instance.new("Attachment")
	wAttR.CFrame = attR.CFrame
	wAttR.Parent = wingPart
	local wAttC = Instance.new("Attachment")
	wAttC.CFrame = attCenter.CFrame
	wAttC.Parent = wingPart
	rig.wingPart = wingPart
	rig.wingEmitters = {
		mkWingParticle(wAttL, Enum.NormalId.Back),
		mkWingParticle(wAttR, Enum.NormalId.Front),
		mkAmbientParticle(wAttC),
	}

	local trailRoot = Instance.new("Part")
	trailRoot.Name = "TrailRoot"
	trailRoot.Size = Vector3.new(0.1, 0.1, 0.1)
	trailRoot.Transparency = 1
	trailRoot.Anchored = true
	trailRoot.CanCollide = false
	trailRoot.Massless = true
	trailRoot.Parent = folder
	local tAtt0 = Instance.new("Attachment")
	tAtt0.Position = Vector3.new(0, 0.5, 0)
	tAtt0.Parent = trailRoot
	local tAtt1 = Instance.new("Attachment")
	tAtt1.Position = Vector3.new(0, -0.5, 0)
	tAtt1.Parent = trailRoot
	local tr = Instance.new("Trail")
	tr.Attachment0 = tAtt0
	tr.Attachment1 = tAtt1
	tr.Lifetime = 0.4
	tr.MinLength = 0.01
	tr.FaceCamera = true
	tr.LightEmission = 1
	tr.LightInfluence = 0
	tr.Brightness = 2
	tr.WidthScale = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.4, 0.6),
		NumberSequenceKeypoint.new(0.7, 0.25),
		NumberSequenceKeypoint.new(1, 0),
	})
	tr.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.5, 0.1),
		NumberSequenceKeypoint.new(0.8, 0.5),
		NumberSequenceKeypoint.new(1, 1),
	})
	tr.Color = ColorSequence.new(Color3.fromRGB(133, 220, 255))
	tr.Parent = trailRoot
	rig.trailRoot = trailRoot
	rig.trail = tr

	local tag = Instance.new("BillboardGui")
	tag.Name = "OVPeerTag"
	tag.Size = UDim2.new(7, 0, 1.9, 0)
	tag.StudsOffset = Vector3.new(0, 3.9, 0)
	tag.AlwaysOnTop = true
	tag.MaxDistance = 80
	local tagFrame = Instance.new("Frame")
	tagFrame.Size = UDim2.new(1, 0, 1, 0)
	tagFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tagFrame.BackgroundTransparency = 0.45
	tagFrame.BorderSizePixel = 0
	tagFrame.Parent = tag
	local tagLayout = Instance.new("UIListLayout")
	tagLayout.FillDirection = Enum.FillDirection.Vertical
	tagLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	tagLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	tagLayout.Parent = tagFrame
	local function tagLine(font, color)
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(1, 0, 0.33, 0)
		l.BackgroundTransparency = 1
		l.TextColor3 = color
		l.Font = font
		l.TextScaled = true
		l.Text = ""
		l.Parent = tagFrame
		return l
	end
	rig.tag = tag
	rig.tagLabel = tagLine(Enum.Font.GothamBold, Color3.fromRGB(255, 255, 255))
	rig.tagBio = tagLine(Enum.Font.Gotham, Color3.fromRGB(220, 235, 255))
	rig.tagMeta = tagLine(Enum.Font.Gotham, Color3.fromRGB(170, 170, 170))
	rig.tagLabel.Text = state.executor or "Unknown"

	local musicSound = Instance.new("Sound")
	musicSound.Name = "PeerMusic"
	musicSound.RollOffMode = Enum.RollOffMode.InverseTapered
	musicSound.RollOffMinDistance = 6
	musicSound.RollOffMaxDistance = 45
	musicSound.Looped = false
	musicSound.Parent = wingPart
	rig.musicSound = musicSound
	rig.musicTrack = nil

	return rig
end

local function peerForceField(rig, character, on)
	if on then
		for _, obj in ipairs(character:GetDescendants()) do
			if obj:IsA("BasePart") then
				if rig.ffOriginals[obj] == nil then
					rig.ffOriginals[obj] = obj.Material
				end
				obj.Material = Enum.Material.ForceField
			end
		end
	else
		for part, material in pairs(rig.ffOriginals) do
			if part and part.Parent then
				part.Material = material
			end
		end
		rig.ffOriginals = setmetatable({}, { __mode = "k" })
	end
end

peerState.applyGloss = function(rig, character, on)
	rig.glossOriginals = rig.glossOriginals or setmetatable({}, { __mode = "k" })
	if on then
		for _, obj in ipairs(character:GetDescendants()) do
			if obj:IsA("BasePart") then
				if rig.glossOriginals[obj] == nil then
					rig.glossOriginals[obj] = obj.Reflectance
				end
				obj.Reflectance = 1
			end
		end
	else
		for part, val in pairs(rig.glossOriginals) do
			if part and part.Parent then
				part.Reflectance = val
			end
		end
	end
end

peerState.setHeadHidden = function(rig, character, hidden)
	local head = character and character:FindFirstChild("Head")
	if not head then
		return
	end
	if hidden then
		head.Transparency = 1
		head.LocalTransparencyModifier = 1
		for _, obj in ipairs(head:GetDescendants()) do
			if obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 1
			end
		end
		rig.headHidden = true
	elseif rig.headHidden then
		head.Transparency = 0
		head.LocalTransparencyModifier = 0
		for _, obj in ipairs(head:GetDescendants()) do
			if obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 0
			end
		end
		rig.headHidden = false
	end
end

local function stopPeerBrainrot(rig)
	rig.brainrotWanted = false
	if rig.brainrotConn then
		rig.brainrotConn:Disconnect()
		rig.brainrotConn = nil
	end
	if rig.brainrotDummies then
		for _, data in pairs(rig.brainrotDummies) do
			local tracks = FollowerSyncedTracks[data]
			if tracks then
				for _, track in pairs(tracks) do
					pcall(function()
						track:Stop(0)
						track:Destroy()
					end)
				end
				FollowerSyncedTracks[data] = nil
			end
			if data.Model then
				data.Model:Destroy()
			end
		end
		rig.brainrotDummies = nil
	end
end

local function startPeerBrainrot(rig, player)
	if rig.brainrotDummies or rig.brainrotSpawning then
		return
	end
	rig.brainrotWanted = true
	rig.brainrotSpawning = true
	task.spawn(function()
		local dummies = {}
		for _, bundle in ipairs(FOLLOWER_BUNDLES) do
			local success, result = pcall(function()
				return createFollowerDummy(bundle)
			end)
			if success and result then
				dummies[bundle.Name] = result
			end
		end
		rig.brainrotSpawning = false
		if not rig.brainrotWanted or peerState.rigs[player.UserId] ~= rig then
			for _, data in pairs(dummies) do
				if data.Model then
					data.Model:Destroy()
				end
			end
			return
		end
		rig.brainrotDummies = dummies
		local elapsed = 0
		rig.brainrotConn = RunService.Heartbeat:Connect(function(dt)
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not root then
				return
			end
			for _, data in pairs(dummies) do
				if data.Model and data.Model.Parent then
					data.Model:PivotTo(root.CFrame * data.Offset)
				end
			end
			elapsed += dt
			if elapsed >= FOLLOWER_UPDATE_RATE then
				elapsed = 0
				for _, data in pairs(dummies) do
					syncFollowerAnimations(humanoid, data)
				end
			end
			for _, data in pairs(dummies) do
				VisualsAPI.enforceNoCollide(data.Model)
			end
		end)
	end)
end

local function removePeerRig(userId)
	local rig = peerState.rigs[userId]
	if not rig then
		return
	end
	peerState.rigs[userId] = nil
	if rig.musicSound then
		pcall(function()
			rig.musicSound:Stop()
		end)
	end
	rig.musicTrack = nil
	local rigPlayer = AVPlayers:GetPlayerByUserId(userId)
	if rigPlayer and rigPlayer.Character then
		peerState.setHeadHidden(rig, rigPlayer.Character, false)
	end
	stopPeerBrainrot(rig)
	stopPeerCar(rig, rigPlayer)
	peerState.stopPeerSpawn(rig, rigPlayer)
	if rig.accCtx and VisualsAPI.Accessories then
		VisualsAPI.Accessories.removeAll(rig.accCtx)
		rig.accCtx = nil
	end
	if rig.korbloxState and VisualsAPI.KorbloxLegs and rigPlayer then
		VisualsAPI.KorbloxLegs.stop(rig.korbloxState)
		rig.korbloxState = nil
		rig.korbloxChoice = nil
	end
	for part, material in pairs(rig.ffOriginals) do
		if part and part.Parent then
			part.Material = material
		end
	end
	if rig.glossOriginals then
		for part, val in pairs(rig.glossOriginals) do
			if part and part.Parent then
				part.Reflectance = val
			end
		end
	end
	if rig.folder then
		rig.folder:Destroy()
	end
	if rig.tag then
		rig.tag:Destroy()
	end
end

local function countryFlag(code)
	if not code or #code ~= 2 then
		return ""
	end
	local a, b = code:upper():byte(1, 2)
	if not a or not b or a < 65 or a > 90 or b < 65 or b > 90 then
		return ""
	end
	local ok, flag = pcall(function()
		return utf8.char(0x1F1E6 + (a - 65), 0x1F1E6 + (b - 65))
	end)
	return ok and (flag .. " ") or ""
end

local REPO_TRACK_URLS = {}
for _, track in ipairs(FALLBACK_TRACKS) do
	REPO_TRACK_URLS[track.name] = track.url
end

local function stopPeerMusic(rig)
	if rig.musicSound then
		pcall(function()
			rig.musicSound:Stop()
		end)
	end
	rig.musicTrack = nil
end

local function startPeerMusic(rig, trackName, startPos, vol)
	rig.musicTrack = trackName
	task.spawn(function()
		local base = trackName:match("[^/\\]+$") or trackName
		local path = "turtlemusic/" .. base
		local have = false
		pcall(function()
			have = (isfile and isfile(path)) and true or false
		end)
		if not have and REPO_TRACK_URLS[base] and writefile then
			local ok, data = pcall(function()
				return game:HttpGet(REPO_TRACK_URLS[base])
			end)
			if ok and data and data ~= "" then
				pcall(function()
					if makefolder and isfolder and not isfolder("turtlemusic") then
						makefolder("turtlemusic")
					end
					writefile(path, data)
					have = true
				end)
			end
		end
		if not have or rig.musicTrack ~= trackName or not rig.musicSound then
			return
		end
		local asset = getSafeAsset(path)
		if not asset then
			return
		end
		rig.musicSound.SoundId = asset
		rig.musicSound.Volume = vol
		pcall(function()
			rig.musicSound:Play()
			rig.musicSound.TimePosition = math.max(0, startPos)
		end)
	end)
end

local function peerCarBody(rig, character, on)
	if on then
		for _, obj in ipairs(character:GetDescendants()) do
			if obj:IsA("BasePart") or obj:IsA("Decal") then
				if rig.carOriginals[obj] == nil then
					rig.carOriginals[obj] = obj.Transparency
				end
				obj.Transparency = 1
			end
		end
	else
		for part, value in pairs(rig.carOriginals) do
			if part and part.Parent then
				part.Transparency = value
			end
		end
		rig.carOriginals = setmetatable({}, { __mode = "k" })
	end
end

local function stopPeerCar(rig, player)
	rig.carPreset = nil
	rig.carLoading = false
	if rig.carModel then
		rig.carModel:Destroy()
		rig.carModel = nil
	end
	rig.carYaw = 0
	if player and player.Character then
		peerCarBody(rig, player.Character, false)
	end
end

local function startPeerCar(rig, presetName)
	if rig.carPreset == presetName and (rig.carModel or rig.carLoading) then
		return
	end
	local preset = Car.presetsByName[presetName]
	if not preset then
		return
	end
	if rig.carModel then
		rig.carModel:Destroy()
		rig.carModel = nil
	end
	rig.carPreset = presetName
	rig.carLoading = true
	task.spawn(function()
		local model = loadStoreModel(preset.Id, 15)
		if peerState.rigs[rig.userId] ~= rig or rig.carPreset ~= presetName then
			if model then
				model:Destroy()
			end
			return
		end
		rig.carLoading = false
		if not model then
			rig.carPreset = nil
			return
		end
		rig.carYaw = preset.YawForce or Car.computeYaw(model) or preset.Yaw or 0
		model.Name = "OVPeerVehicle"
		model.Parent = rig.folder
		rig.carModel = model
	end)
end

function peerState.peerSpawnBody(rig, character, on)
	if on then
		rig.spawnOriginals = rig.spawnOriginals or setmetatable({}, { __mode = "k" })
		local accRoots = {}
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("Accessory") and child.Name:sub(1, 16) == "OVPeerAccessory_" then
				accRoots[child] = true
			end
		end
		for _, obj in ipairs(character:GetDescendants()) do
			if obj:IsA("BasePart") or obj:IsA("Decal") then
				local keepVisible = false
				if not keepVisible then
					local node = obj
					while node and node ~= character do
						if accRoots[node] then
							keepVisible = true
							break
						end
						node = node.Parent
					end
				end
				if keepVisible then
					if obj.Transparency ~= 0 then
						obj.Transparency = 0
					end
				else
					if rig.spawnOriginals[obj] == nil then
						rig.spawnOriginals[obj] = obj.Transparency
					end
					obj.Transparency = 1
				end
			end
		end
	else
		if rig.spawnOriginals then
			for part, value in pairs(rig.spawnOriginals) do
				if part and part.Parent then
					part.Transparency = value
				end
			end
			rig.spawnOriginals = setmetatable({}, { __mode = "k" })
		end
	end
end

function peerState.stopPeerSpawn(rig, player)
	rig.spawnWanted = false
	rig.spawnCharacter = nil
	if rig.spawnConn then
		rig.spawnConn:Disconnect()
		rig.spawnConn = nil
	end
	if rig.spawnData then
		local tracks = FollowerSyncedTracks[rig.spawnData]
		if tracks then
			for _, track in pairs(tracks) do
				pcall(function()
					track:Stop(0)
					track:Destroy()
				end)
			end
			FollowerSyncedTracks[rig.spawnData] = nil
		end
		if rig.spawnData.Model then
			rig.spawnData.Model:Destroy()
		end
		rig.spawnData = nil
	end
	if player and player.Character then
		peerState.peerSpawnBody(rig, player.Character, false)
	end
	if rig.accCtx and VisualsAPI.Accessories then
		VisualsAPI.Accessories.restore(rig.accCtx)
	end
end

function peerState.startPeerSpawn(rig, player, characterName)
	if rig.spawnCharacter == characterName and (rig.spawnData or rig.spawnSpawning) then
		return
	end
	if rig.spawnConn then
		rig.spawnConn:Disconnect()
		rig.spawnConn = nil
	end
	if rig.spawnData then
		local tracks = FollowerSyncedTracks[rig.spawnData]
		if tracks then
			for _, track in pairs(tracks) do
				pcall(function()
					track:Stop(0)
					track:Destroy()
				end)
			end
			FollowerSyncedTracks[rig.spawnData] = nil
		end
		if rig.spawnData.Model then
			rig.spawnData.Model:Destroy()
		end
		rig.spawnData = nil
	end
	rig.spawnWanted = true
	rig.spawnCharacter = characterName
	rig.spawnSpawning = true
	task.spawn(function()
		local bundleId = (VisualsAPI.SpawnAs and VisualsAPI.SpawnAs.bundles[characterName]) or 144713363604198
		local success, result = pcall(function()
			return createFollowerDummy({ Name = "OVPeerSpawnDummy", Id = bundleId, Offset = CFrame.new() })
		end)
		rig.spawnSpawning = false
		if not rig.spawnWanted or rig.spawnCharacter ~= characterName or peerState.rigs[player.UserId] ~= rig then
			if success and result and result.Model then
				result.Model:Destroy()
			end
			return
		end
		if not success or not result then
			rig.spawnCharacter = nil
			return
		end
		local data = result
		rig.spawnData = data
		local dummyHumanoid = data.Model:FindFirstChildOfClass("Humanoid")
		local dummyRoot = data.Model:FindFirstChild("HumanoidRootPart")
		local elapsed = 0
		rig.spawnConn = RunService.Heartbeat:Connect(function(dt)
			local character = player.Character
			local humanoid = character and character:FindFirstChildOfClass("Humanoid")
			local root = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not root then
				return
			end
			if data.Model and data.Model.Parent then
				local yOffset = 0
				if dummyHumanoid and dummyRoot then
					yOffset = (dummyHumanoid.HipHeight + dummyRoot.Size.Y / 2)
						- (humanoid.HipHeight + root.Size.Y / 2)
				end
				if rig.spawnSpin then
					rig.spawnSpinAngle = (rig.spawnSpinAngle or 0) + dt * (rig.spawnSpinSpeed or 90)
				end
				local totalYaw = (rig.spawnYaw or 0) + (rig.spawnSpinAngle or 0)
				data.Model:PivotTo(CFrame.new(root.Position + Vector3.new(0, yOffset, 0)) * (root.CFrame - root.Position) * CFrame.Angles(0, math.rad(totalYaw), 0))
				local dummyHead = data.Model:FindFirstChild("Head")
				if dummyRoot then
					rig.wingPart.CFrame = dummyRoot.CFrame
					rig.trailRoot.CFrame = dummyRoot.CFrame
				end
				if dummyHead then
					rig.haloPart.CFrame = CFrame.new(dummyHead.Position.X, dummyHead.Position.Y + 1.5, dummyHead.Position.Z)
				end
				if rig.accCtx and VisualsAPI.Accessories then
					VisualsAPI.Accessories.followDummy(rig.accCtx, data.Model)
				end
			end
			VisualsAPI.enforceNoCollide(data.Model)
			elapsed += dt
			if elapsed >= FOLLOWER_UPDATE_RATE then
				elapsed = 0
				syncFollowerAnimations(humanoid, data)
			end
		end)
	end)
end

local function applyPeerFx(rig, player, state)
	rig.fx = state.fx or {}
	if rig.tagLabel and state.executor then
		rig.tagLabel.Text = state.executor
	end
	if rig.tagBio then
		rig.tagBio.Text = state.bio or ""
		rig.tagBio.Visible = (state.bio or "") ~= ""
	end
	if rig.tagMeta then
		local code = state.country or "??"
		rig.tagMeta.Text = countryFlag(code) .. code .. " · " .. (state.device or "")
	end
	local char = player.Character
	if char then
		peerForceField(rig, char, rig.fx.forcefield == true)
		peerState.applyGloss(rig, char, rig.fx.gloss == true)
	end

	if state.land and (state.land.t or 0) > (rig.landT or 0) then
		rig.landT = state.land.t
		if char and state.land.p and state.land.p ~= "" and os.time() * 1000 - state.land.t < 10000 then
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local pos = landingGroundPosition(hrp, char:FindFirstChildOfClass("Humanoid"))
				pcall(playStoreLandingEffect, pos, state.land.p)
			end
		end
	end

	if char then
		peerState.setHeadHidden(rig, char, state.fx.headless == true)
	end

	if VisualsAPI.KorbloxLegs then
		local korbloxChoice = state.korblox or "None"
		if rig.korbloxChoice ~= korbloxChoice then
			rig.korbloxChoice = korbloxChoice
			rig.korbloxState = rig.korbloxState or {}
			VisualsAPI.KorbloxLegs.applyTo(player, korbloxChoice, rig.korbloxState, {
				spawnRoot = function()
					return rig.spawnData and rig.spawnData.Model and rig.spawnData.Model:FindFirstChild("HumanoidRootPart") or nil
				end,
				carOn = function()
					return rig.carPreset ~= nil
				end,
			})
		end
	end

	if state.fx.brainrot then
		startPeerBrainrot(rig, player)
	else
		stopPeerBrainrot(rig)
	end

	if state.car and state.car.on then
		startPeerCar(rig, state.car.preset or "Sports Car")
		if char then
			peerCarBody(rig, char, true)
		end
	else
		stopPeerCar(rig, player)
	end

	if VisualsAPI.Accessories then
		if not rig.accCtx then
			rig.accCtx = VisualsAPI.Accessories.newContext(player, "OVPeerAccessory_")
			rig.accCtx.onEquipped = function()
				if rig.accCtx and rig.accCtx.following and rig.spawnData and rig.spawnData.Model then
					VisualsAPI.Accessories.followDummy(rig.accCtx, rig.spawnData.Model)
				end
			end
		end
		local wanted = {}
		for _, id in ipairs(state.accessories or {}) do
			local name = VisualsAPI.Accessories.byId[id]
			if name then
				wanted[name] = true
			end
		end
		VisualsAPI.Accessories.setSelected(rig.accCtx, wanted)
	end
	if state.spawn and state.spawn.on and not (state.car and state.car.on) then
		rig.spawnYaw = state.spawn.yaw or 0
		rig.spawnSpin = state.spawn.spin == true
		rig.spawnSpinSpeed = state.spawn.spinSpeed or 90
		peerState.startPeerSpawn(rig, player, state.spawn.character or "Tung Tung Tung Sahur")
		if char then
			peerState.peerSpawnBody(rig, char, true)
		end
	else
		peerState.stopPeerSpawn(rig, player)
	end

	local m = state.music
	local myVol = (op("PeerMusicVolume") or 80) / 100
	if tg("PeerMusicToggle") and m and m.playing and m.track and m.track ~= "" then
		local expected = (m.pos or 0) + math.max(0, (os.time() * 1000 - (state.ts or 0)) / 1000)
		local vol = math.clamp((m.vol or 0.5) * myVol, 0, 1)
		if rig.musicTrack ~= m.track then
			startPeerMusic(rig, m.track, expected, vol)
		elseif rig.musicSound and rig.musicSound.IsPlaying then
			rig.musicSound.Volume = vol
			if rig.musicSound.TimeLength > 0 and math.abs(rig.musicSound.TimePosition - expected) > 3.5 then
				pcall(function()
					rig.musicSound.TimePosition = math.min(expected, rig.musicSound.TimeLength - 0.25)
				end)
			end
		end
	else
		stopPeerMusic(rig)
	end
end

local function updateProximityEnv()
	local sourceId, sourceState = nil, nil
	if tg("ProximityEnvToggle") then
		local myChar = LocalPlayer.Character
		local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if myHrp then
			local best = 50
			for userId in pairs(peerState.rigs) do
				local p = AVPlayers:GetPlayerByUserId(userId)
				local pChar = p and p.Character
				local pHrp = pChar and pChar:FindFirstChild("HumanoidRootPart")
				if pHrp then
					local d = (pHrp.Position - myHrp.Position).Magnitude
					if d <= best then
						best = d
						sourceId = userId
						sourceState = peerState.lastStates[userId]
					end
				end
			end
		end
	end
	if sourceId and sourceState and sourceState.env then
		local e = sourceState.env
		local sb = sourceState.skybox
		local sig = table.concat({
			tostring(sourceId),
			tostring(e.rain), tostring(e.rainAmt),
			tostring(e.snow), tostring(e.snowAmt), e.weather or "", tostring(e.weatherAmt),
			tostring(e.shaderOn), e.shader or "",
			tostring(sb and sb.on), sb and sb.preset or "",
		}, "|")
		if sig ~= envOverride.sig then
			envOverride.sig = sig
			envOverride.active = true
			envOverride.userId = sourceId
			envOverride.rain = e.rain == true
			envOverride.rainAmt = e.rainAmt or 600
			envOverride.snow = e.snow == true
			envOverride.snowAmt = e.snowAmt or 400
			envOverride.weather = e.weather or (e.rain and "Rain") or (e.snow and "Snow") or "None"
			envOverride.weatherAmt = e.weatherAmt or 100
			applyShaderImpl(e.shaderOn == true, e.shader or "Realistic")
			updateDesiredSkybox()
		end
	elseif envOverride.active then
		envOverride.sig = nil
		envOverride.active = false
		envOverride.userId = nil
		applyShader()
		updateDesiredSkybox()
	end
end

local function peerFrameLoop()
	local now = os.clock()
	if now - (peerState.envCheckAt or 0) >= 0.5 then
		peerState.envCheckAt = now
		updateProximityEnv()
	end
	for userId, rig in pairs(peerState.rigs) do
		local player = AVPlayers:GetPlayerByUserId(userId)
		local char = player and player.Character
		if char then
			local hrp = char:FindFirstChild("HumanoidRootPart")
			local head = char:FindFirstChild("Head")
			if hrp then
				rig.wingPart.CFrame = hrp.CFrame
				rig.trailRoot.CFrame = hrp.CFrame
			end
			if rig.carModel and hrp then
				local humanoid = char:FindFirstChildOfClass("Humanoid")
				local hip = humanoid and humanoid.HipHeight or 0
				local origin = hrp.Position - Vector3.new(0, hip + hrp.Size.Y / 2, 0)
				local look = hrp.CFrame.LookVector
				look = Vector3.new(look.X, 0, look.Z)
				if look.Magnitude > 0.01 then
					look = look.Unit
					rig.carModel:PivotTo(CFrame.lookAt(origin, origin + look) * CFrame.Angles(0, math.rad(rig.carYaw or 0), 0))
				end
			end
			if head then
				rig.haloPart.CFrame = CFrame.new(head.Position.X, head.Position.Y + 1.5, head.Position.Z)
				if rig.tag.Parent ~= head then
					rig.tag.Parent = head
				end
			end
			local function rigSeq(arr)
				if rig.fx.rainbow then
					return ColorSequence.new(Color3.fromHSV(vState.hue, 0.85, 1))
				end
				if arr then
					return ColorSequence.new(Color3.fromRGB(arr[1] or 133, arr[2] or 220, arr[3] or 255))
				end
				return ColorSequence.new(Color3.fromRGB(133, 220, 255))
			end
			for _, pe in ipairs(rig.wingEmitters) do
				pe.Enabled = rig.fx.wings == true
				pe.Color = rigSeq(rig.fx.wc)
			end
			for _, pe in ipairs(rig.haloEmitters) do
				pe.Enabled = rig.fx.halo == true
				pe.Color = rigSeq(rig.fx.hc)
			end
			rig.trail.Enabled = rig.fx.trail == true
			rig.trail.Color = rigSeq(rig.fx.tc)
			if rig.charRef ~= char then
				rig.charRef = char
				if rig.fx.forcefield then
					peerForceField(rig, char, true)
				end
				if rig.fx.gloss then
					peerState.applyGloss(rig, char, true)
				end
				if rig.fx.headless then
					peerState.setHeadHidden(rig, char, true)
				end
				if rig.carPreset then
					peerCarBody(rig, char, true)
				end
				if rig.spawnCharacter then
					peerState.peerSpawnBody(rig, char, true)
				end
				if rig.accCtx and VisualsAPI.Accessories then
					VisualsAPI.Accessories.respawnReequip(rig.accCtx)
				end
				if rig.korbloxChoice and rig.korbloxChoice ~= "None" and VisualsAPI.KorbloxLegs then
					rig.korbloxState = rig.korbloxState or {}
					VisualsAPI.KorbloxLegs.applyTo(player, rig.korbloxChoice, rig.korbloxState, {
						spawnRoot = function()
							return rig.spawnData and rig.spawnData.Model and rig.spawnData.Model:FindFirstChild("HumanoidRootPart") or nil
						end,
						carOn = function()
							return rig.carPreset ~= nil
						end,
					})
				end
			end
		end
	end
end

local function updateDesiredSkybox()
	local desiredName, desiredFrom = nil, nil
	if envOverride.active and envOverride.userId then
		local pst = peerState.lastStates[envOverride.userId]
		if pst and pst.skybox and pst.skybox.on and pst.skybox.preset and SKYBOX_SETS[pst.skybox.preset] then
			desiredName = pst.skybox.preset
			desiredFrom = "prox:" .. envOverride.userId
		end
	end
	local srcId = peerState.skySourceUserId
	if not desiredName and srcId then
		local st = peerState.lastStates[srcId]
		if st and st.skybox and st.skybox.on and st.skybox.preset and SKYBOX_SETS[st.skybox.preset] then
			desiredName = st.skybox.preset
			desiredFrom = "peer:" .. srcId
		end
	end
	if not desiredName and tg("SkyboxToggle") then
		desiredName = op("SkyboxPreset") or "owner"
	end
	skyState.desiredName = desiredName
	skyState.desiredFrom = desiredFrom
	if not desiredName then
		if skyState.appliedName then
			removeSkybox()
		end
	elseif skyState.appliedName ~= desiredName or skyState.appliedFrom ~= desiredFrom then
		if desiredFrom then
			applySkybox(desiredName, desiredFrom)
		else
			applySkybox()
		end
	end
end

local function refreshSkySourceDropdown()
	if not peerState.skyDropdown then
		return
	end
	local names = {}
	for userId in pairs(peerState.lastStates) do
		local p = AVPlayers:GetPlayerByUserId(userId)
		if p then
			table.insert(names, VisualsAPI.realPlayerName(p))
		end
	end
	table.sort(names)
	table.insert(names, 1, "None")
	local key = table.concat(names, "|")
	if peerState.skyValuesKey ~= key then
		peerState.skyValuesKey = key
		peerState.skyDropdown:SetValues(names)
	end
end

local function reconcilePeers(states)
	local now = os.time() * 1000
	local seen = {}
	for _, st in ipairs(states) do
		if st.userId ~= LocalPlayer.UserId and (not st.ts or now - st.ts < 60000) then
			local player = AVPlayers:GetPlayerByUserId(st.userId)
			if player then
				seen[st.userId] = true
				peerState.lastStates[st.userId] = st
				local rig = peerState.rigs[st.userId]
				if not rig then
					rig = buildPeerRig(player, st)
					peerState.rigs[st.userId] = rig
				end
				applyPeerFx(rig, player, st)
			end
		end
	end
	for userId in pairs(peerState.rigs) do
		if not seen[userId] then
			removePeerRig(userId)
		end
	end
	for userId in pairs(peerState.lastStates) do
		if not seen[userId] then
			peerState.lastStates[userId] = nil
		end
	end
	refreshSkySourceDropdown()

	for userId in pairs(peerState.lastStates) do
		local p = AVPlayers:GetPlayerByUserId(userId)
		if p and VisualsAPI.realPlayerName(p) == "kameinRoblox" then
			if peerState.skySourceUserId ~= userId then
				peerState.skySourceUserId = userId
				if peerState.skyDropdown then
					peerState.skyDropdown:SetValue("kameinRoblox")
				end
			end
			break
		end
	end
	updateDesiredSkybox()
	if peerState.statusLabel then
		local n = 0
		for _ in pairs(peerState.rigs) do
			n = n + 1
		end
		peerState.statusLabel:SetText(string.format(t("Peers connected: %d"), n))
	end
end

local function refreshChatLabel()
	if not peerState.chatLabel then
		return
	end
	local lines = peerState.chatLines
	if #lines == 0 then
		peerState.chatLabel:SetText(t("No messages yet."))
		return
	end
	local shown = {}
	for i = math.max(1, #lines - 9), #lines do
		table.insert(shown, lines[i])
	end
	peerState.chatLabel:SetText(table.concat(shown, "\n"))
end

local function addChatLine(name, text)
	if VisualsAPI.Streamer and VisualsAPI.Streamer.on then
		local mine = VisualsAPI.Streamer.originals[LocalPlayer]
		if name == LocalPlayer.Name or (mine and name == mine.name) then
			name = "Turtle_Protect"
		else
			name = "hidden"
		end
	end
	table.insert(peerState.chatLines, name .. ": " .. text)
	while #peerState.chatLines > 40 do
		table.remove(peerState.chatLines, 1)
	end
	refreshChatLabel()
end

local function pollChat()
	local res = peerCall("GET", "/chat?jobId=" .. HttpService:UrlEncode(game.JobId) .. "&since=" .. peerState.chatLastTs)
	if not res or not res.messages then
		return
	end
	for _, msg in ipairs(res.messages) do
		local key = tostring(msg.ts) .. ":" .. tostring(msg.userId)
		if msg.ts > peerState.chatLastTs then
			peerState.chatLastTs = msg.ts
		end
		if not peerState.chatSeen[key] then
			peerState.chatSeen[key] = true
			local mine = false
			if msg.userId == LocalPlayer.UserId then
				for _, sent in ipairs(peerState.sentLog) do
					if sent.text == msg.text and math.abs(msg.ts / 1000 - sent.at) < 25 then
						mine = true
						break
					end
				end
			end
			if not mine then
				addChatLine(msg.name or "?", msg.text or "")
				if peerState.chatPrimed then
					Library:Notify({ Title = t("Peer Chat"), Description = ((VisualsAPI.Streamer and VisualsAPI.Streamer.on) and "hidden" or (msg.name or "?")) .. ": " .. (msg.text or ""), Time = 4 })
				end
			end
		end
	end
	peerState.chatPrimed = true
end

local function sendChat()
	local text = op("PeerChatInput")
	if not text or text == "" then
		return
	end
	if Options.PeerChatInput then
		Options.PeerChatInput:SetValue("")
	end
	table.insert(peerState.sentLog, { text = text, at = os.time() })
	addChatLine(LocalPlayer.Name, text)
	task.spawn(function()
		peerCall("POST", "/chat", {
			userId = LocalPlayer.UserId,
			jobId = game.JobId,
			name = LocalPlayer.Name,
			text = text,
		})
	end)
end

local function stateSignature(s)
	local fx = s.fx
	return table.concat({
		s.executor,
		s.bio,
		s.country,
		s.device,
		tostring(fx.wings),
		tostring(fx.halo),
		tostring(fx.trail),
		tostring(fx.forcefield),
		tostring(fx.rainbow),
		tostring(fx.headless),
		tostring(fx.brainrot),
		tostring(fx.gloss),
		fx.hc and table.concat(fx.hc, ",") or "",
		fx.wc and table.concat(fx.wc, ",") or "",
		fx.tc and table.concat(fx.tc, ",") or "",
		s.env and s.env.weather or "",
		tostring(s.env and s.env.weatherAmt),
		tostring(s.skybox.on),
		s.skybox.preset,
		tostring(s.car and s.car.on),
		s.car and s.car.preset or "",
		tostring(s.spawn and s.spawn.on),
		s.spawn and s.spawn.character or "",
		tostring(s.spawn and s.spawn.yaw),
		tostring(s.spawn and s.spawn.spin),
		tostring(s.spawn and s.spawn.spinSpeed),
		table.concat(s.accessories or {}, ","),
		s.korblox or "None",
		tostring(s.env and s.env.rain),
		tostring(s.env and s.env.rainAmt),
		tostring(s.env and s.env.snow),
		tostring(s.env and s.env.snowAmt),
		tostring(s.env and s.env.shaderOn),
		s.env and s.env.shader or "",
		tostring(s.music.playing),
		s.music.track,
		string.format("%.2f", s.music.vol),
	}, "|")
end

local function syncPeers()
	local state = myPeerState()
	state.v = 2
	local sig = stateSignature(state)
	local now = os.time()
	if sig ~= peerState.lastSig or now - peerState.lastReportAt >= 30 or vState.peerLandDirty then
		local res = peerCall("POST", "/report", state)
		if res then
			peerState.lastSig = sig
			peerState.lastReportAt = now
			vState.peerLandDirty = false
			if res.peers then
				reconcilePeers(res.peers)
				return
			end
		end
	end
	local res = peerCall("GET", "/peers?jobId=" .. HttpService:UrlEncode(game.JobId))
	if res and res.peers then
		reconcilePeers(res.peers)
	end
end

local function startPeerSync()
	if peerState.enabled then
		return
	end
	if not peerHttpRequest() then
		Library:Notify({ Title = t("Peer Sync"), Description = t("HTTP requests are not supported by this executor."), Time = 5 })
		if Toggles.PeerSyncToggle then
			Toggles.PeerSyncToggle:SetValue(false)
		end
		return
	end
	if game.JobId == "" then
		Library:Notify({ Title = t("Peer Sync"), Description = t("Peer sync needs a server with a JobId."), Time = 5 })
		if Toggles.PeerSyncToggle then
			Toggles.PeerSyncToggle:SetValue(false)
		end
		return
	end
	peerState.enabled = true
	peerState.chatPrimed = false
	peerState.lastSig = nil
	peerState.lastReportAt = 0
	table.insert(peerState.connections, RunService.RenderStepped:Connect(peerFrameLoop))
	task.spawn(function()
		while peerState.enabled and not Library.Unloaded do
			syncPeers()
			task.wait(8)
		end
	end)

	task.spawn(function()
		while peerState.enabled and not Library.Unloaded do
			pollChat()
			if vState.peerLandDirty then
				syncPeers()
			end
			task.wait(3)
		end
	end)
end

local function stopPeerSync()
	if not peerState.enabled then
		return
	end
	peerState.enabled = false
	for _, conn in ipairs(peerState.connections) do
		pcall(function()
			conn:Disconnect()
		end)
	end
	peerState.connections = {}
	task.spawn(function()
		peerCall("POST", "/leave", { userId = LocalPlayer.UserId, jobId = game.JobId })
	end)
	for userId in pairs(peerState.rigs) do
		removePeerRig(userId)
	end
	peerState.lastStates = {}
	if envOverride.active then
		envOverride.active = false
		envOverride.userId = nil
		envOverride.sig = nil
		applyShader()
	end
	updateDesiredSkybox()
	if peerState.statusLabel then
		peerState.statusLabel:SetText(t("Not connected"))
	end
end

----------------------------------------------------------------
-- Visuals tab UI
----------------------------------------------------------------
----------------------------------------------------------------

----------------------------------------------------------------
local MarketplaceService = game:GetService("MarketplaceService")

local SND_PRESETS = {
	{"AR2 Head", "2062016772"},
	{"AR2 Body", "2062015952"},
	{"AR2 Limb", "6659353525"},
	{"BB HitM", "4645745735"},
	{"BB Kill", "2636743632"},
	{"PD Head", "4585351098"},
	{"PD Body", "4585364605"},
	{"Neverlose", "6607204501"},
	{"Gamesense", "4817809188"},
	{"Baimware", "3124331820"},
	{"Steve", "4965083997"},
	{"Body", "3213738472"},
	{"Ding", "7149516994"},
	{"Mario", "2815207981"},
	{"Mario 2", "5709456554"},
	{"Minecraft", "4018616850"},
	{"Among Us", "5700183626"},
	{"Button", "12221967"},
	{"Oof", "4792539171"},
	{"Sparkle", "132463144859699"},
	{"Osu", "7149919358"},
	{"Osu Combobreak", "3547118594"},
	{"Bambi", "8437203821"},
	{"Click", "8053704437"},
	{"Snow", "6455527632"},
	{"Stone", "3581383408"},
	{"Rust", "5043539486"},
	{"Splat", "12222152"},
	{"Bell", "6534947240"},
	{"Slime", "6916371803"},
	{"Saber", "8415678813"},
	{"Bat", "3333907347"},
	{"Bubble", "6534947588"},
	{"Pick", "1347140027"},
	{"Pop", "18803667669"},
	{"EmptyGun", "203691822"},
	{"Bamboo", "3769434519"},
	{"Stomp", "200632875"},
	{"Bag", "364942410"},
	{"Hitmarker", "1129547534"},
	{"LaserSlash", "199145497"},
	{"RailGunF", "199145534"},
	{"Bruh", "4275842574"},
	{"Crit", "296102734"},
	{"Bonk", "3765689841"},
	{"Clink", "711751971"},
	{"CoD", "160432334"},
	{"Lazer Beam", "130791043"},
	{"Windows", "9066167010"},
	{"HL Med Kit", "4720445506"},
	{"HL Door", "4996094887"},
	{"HL Crowbar", "546410481"},
	{"HL Revolver", "1678424590"},
	{"HL Elevator", "237877850"},
	{"TF2 HitSound", "3455144981"},
	{"TF2", "8255306220"},
	{"TF2 Squasher", "3466981613"},
	{"TF2 Retro", "3466984142"},
	{"TF2 Space", "3466982899"},
	{"TF2 Vortex", "3466980212"},
	{"TF2 Beepo", "3466987025"},
	{"TF2 Pow", "679798995"},
	{"TF2 You Suck", "1058417264"},
	{"Quake Hitsound", "4868633804"},
	{"Fart", "131314452"},
	{"Fart2", "6367774932"},
	{"FortniteGuns", "3008769599"},
	{"Crickets", "2101148"},
	{"ScreamingKid", "5980352978"},
	{"BitchBot Body", "3744371342"},
	{"Minecraft Experience", "1053296915"},
	{"BameWare", "7898991882"},
	{"Fatality", "7347423703"},
	{"Fatality MKX", "6721975770"},
	{"Fatality Original", "158012252"},
	{"Doublekill 1", "1950547222"},
	{"Doublekill 2", "130819307"},
	{"Killing Spree 1", "723054723"},
	{"Killing Spree 2", "937898383"},
	{"Sit Dog", "7349055654"},
	{"Csgo", "5764885315"},
	{"Bop", "8829676038"},
	{"Grenade Hit", "5684745272"},
	{"KillTrocity", "6818544945"},
	{"Double Kill", "6818527307"},
	{"Triple kill", "6818526855"},
	{"Over Kill", "6818526995"},
	{"Kill Tacular", "6818527070"},
	{"Kill Imanjaro", "6818527258"},
	{"Kill Tastrophe", "6818526916"},
	{"Kill Pocalypse", "6818527144"},
	{"Kill Ionaire", "6818527200"},
	{"Killing Spree", "6822465178"},
	{"Killing Frenzy", "6822465319"},
	{"Carrier Kill", "7139067012"},
	{"Clutch Kill", "7379106527"},
	{"Taco Bell", "5689199277"},
	{"Kombat", "8527433497"},
	{"Headshot", "8418469749"},
	{"Elevator", "8322227967"},
	{"79347646107717", "79347646107717"},
	{"130990339683290", "130990339683290"},
	{"138750331387064", "138750331387064"},
	{"133749572213659", "133749572213659"},
	{"94970221280272", "94970221280272"},
	{"114361503583259", "114361503583259"},
	{"136585577123891", "136585577123891"},
	{"140095282951107", "140095282951107"},
	{"135478009117226", "135478009117226"},
	{"124373733066783", "124373733066783"},
	{"140084776912218", "140084776912218"},
	{"3267691010", "3267691010"},
	{"5176930264", "5176930264"},
	{"1255040462", "1255040462"},
	{"5633695679", "5633695679"},
	{"3997129949", "3997129949"},
	{"5143383166", "5143383166"},
	{"6607204928", "6607204928"},
	{"6534948092", "6534948092"},
	{"マンボー", "72270862303024"},
	{"弱いもん五条悟", "7147847068"},
	{"サーターアンダギー", "135097031120155"},
	{"4764109000", "4764109000"},
	{"103966419660274", "103966419660274"},
	{"90763320252335", "90763320252335"},
	{"おまえ精神状態おかしいよ", "111995072401284"},
}

local SON_URL = "https://raw.githubusercontent.com/kameniki/Tomato/refs/heads/main/hit_kill_sounds.son"

local function fetchSonIds()
	local ok, body = pcall(function()
		return game:HttpGet(SON_URL)
	end)
	if not ok or not body or body == "" then
		print("[ObsidianVisuals] Failed to load! Could not load the .son file")
		return nil
	end
	local ids = {}
	for id in string.gmatch(body, "%d+") do
		table.insert(ids, id)
	end
	return ids
end

local presetSeen = {}
for _, p in ipairs(SND_PRESETS) do
	presetSeen[p[2]] = true
end

local sndNames = { cacheFile = "ObsidianVisuals/sound_names.txt", cache = {} }
if isfile and readfile then
	local ok, data = pcall(readfile, sndNames.cacheFile)
	if ok and data and data ~= "" then
		local okDecode, decoded = pcall(function()
			return HttpService:JSONDecode(data)
		end)
		if okDecode and type(decoded) == "table" then
			sndNames.cache = decoded
		end
	end
end
for _, p in ipairs(SND_PRESETS) do
	if p[1] == p[2] and sndNames.cache[p[2]] then
		p[1] = sndNames.cache[p[2]]
	end
end

sndNames.save = function()
	if not writefile then
		return
	end
	if makefolder and isfolder then
		pcall(function()
			if not isfolder("ObsidianVisuals") then
				makefolder("ObsidianVisuals")
			end
		end)
	end
	pcall(function()
		writefile(sndNames.cacheFile, HttpService:JSONEncode(sndNames.cache))
	end)
end

local function mergeSonIds()
	local ids = fetchSonIds()
	if not ids then
		return 0
	end
	local added = 0
	for _, id in ipairs(ids) do
		if not presetSeen[id] then
			presetSeen[id] = true
			table.insert(SND_PRESETS, { id, id })
			added = added + 1
		end
	end
	return added
end

local function buildSoundDropdownValues()
	local values = {}
	for i, p in ipairs(SND_PRESETS) do
		values[i] = string.format("%03d. %s [%s]", i, p[1], p[2])
	end
	return values
end

local nameLookedUp = {}
sndNames.refresh = function()
	if not Options.SoundDropdown then
		return
	end
	local current = op("SoundDropdown")
	local idx = current and tonumber(string.match(current, "^(%d+)%."))
	Options.SoundDropdown:SetValues(buildSoundDropdownValues())
	if idx and SND_PRESETS[idx] then
		Options.SoundDropdown:SetValue(string.format("%03d. %s [%s]", idx, SND_PRESETS[idx][1], SND_PRESETS[idx][2]))
	end
end

local function lookupSoundNames()
	local changed = false
	for _, preset in ipairs(SND_PRESETS) do
		local name, id = preset[1], preset[2]
		if name == id and not nameLookedUp[id] then
			nameLookedUp[id] = true
			local ok, info = pcall(function()
				return MarketplaceService:GetProductInfo(tonumber(id), Enum.InfoType.Asset)
			end)
			if ok and info and info.Name and info.Name ~= "" then
				preset[1] = info.Name
				sndNames.cache[id] = info.Name
				changed = true
				print("[ObsidianVisuals] " .. id .. " = " .. info.Name)
			else
				print("[ObsidianVisuals] Failed to fetch song name for ID: " .. id)
			end
			task.wait(0.2)
		end
	end
	if changed then
		sndNames.save()
		sndNames.refresh()
	end
end

local function soundIdFromLabel(label)
	return string.match(label, "%[(%d+)%]$")
end

local function soundNameFromLabel(label)
	local name = string.match(label, "^%d+%. (.+) %[%d+%]$")
	return name or label
end

local sndPreview = Instance.new("Sound")
sndPreview.Name = "OVSoundPreview"
sndPreview.Volume = 0.7
sndPreview.Parent = SoundService

local sndVolume = 0.7
local sndNowPlayingId = nil

local function stopSoundPreview()
	sndPreview:Stop()
	sndNowPlayingId = nil
end

local function playSoundPreview(id, name)
	if not id or id == "" then
		Library:Notify({ Title = t("No sound selected"), Description = t("Pick one from the dropdown, or enter a custom ID."), Time = 3 })
		return
	end
	if sndNowPlayingId == id and sndPreview.IsPlaying then
		stopSoundPreview()
		Library:Notify({ Title = t("Stopped"), Description = (name or id), Time = 2 })
		return
	end
	sndPreview.SoundId = "rbxassetid://" .. id
	sndPreview.Volume = sndVolume
	sndPreview:Play()
	sndNowPlayingId = id
	Library:Notify({ Title = t("Playing"), Description = (name or id) .. " (" .. id .. ")", Time = 3 })
end

local function copySoundId(id, name)
	if not id or id == "" then
		Library:Notify({ Title = t("Cannot copy"), Description = t("Select a sound first."), Time = 3 })
		return
	end
	local text = tg("BareIdCopy") and tostring(id) or ("rbxassetid://" .. id)
	if setclipboard then
		local ok = pcall(setclipboard, text)
		if ok then
			Library:Notify({ Title = t("Copied"), Description = text, Time = 3 })
		else
			Library:Notify({ Title = t("Copy failed"), Description = text, Time = 3 })
		end
	else
		print(text)
		Library:Notify({ Title = t("setclipboard is not available here"), Description = t("Printed the ID to the output:") .. " " .. text, Time = 4 })
	end
end

local function selectedSoundId()
	local value = op("SoundDropdown")
	if not value then
		return nil, nil
	end
	return soundIdFromLabel(value), soundNameFromLabel(value)
end

local function cleanupSounds()
	stopSoundPreview()
	sndPreview:Destroy()
end

local PickBox = Tabs.Sounds:AddLeftGroupbox(t("Pick a Sound"), "boxes")

PickBox:AddDropdown("SoundDropdown", {
	Values = buildSoundDropdownValues(),
	Default = 1,
	Multi = false,
	Text = t("Sound (searchable)"),
	Tooltip = string.format(t("%d sounds to choose from. Type to filter."), #SND_PRESETS),
	Searchable = true,
	MaxVisibleDropdownItems = 12,
	Callback = function(Value)
		print("[ObsidianVisuals] Selected: " .. tostring(Value))
	end,
})

PickBox:AddLabel(t("Play the selected sound with Preview on the right, or copy it with Copy. Sounds without a name are printed to the output once their Marketplace name is found."), true)

PickBox:AddSlider("SoundVolumeSlider", {
	Text = t("Volume"),
	Default = 70,
	Min = 0,
	Max = 100,
	Rounding = 0,
	Callback = function(Value)
		sndVolume = Value / 100
		sndPreview.Volume = sndVolume
	end,
})

PickBox:AddToggle("SoundLoopToggle", {
	Text = t("Loop"),
	Default = false,
	Tooltip = t("When on, the previewed sound repeats."),
	Callback = function(Value)
		sndPreview.Looped = Value
	end,
})

PickBox:AddButton({
	Text = t("↻ Reload .son (GitHub)"),
	Func = function()
		local added = mergeSonIds()
		if added > 0 then
			Options.SoundDropdown:SetValues(buildSoundDropdownValues())
			Library:Notify({ Title = t(".son Reload"), Description = string.format(t("%d new sounds added (total %d)"), added, #SND_PRESETS), Time = 4 })
			task.spawn(lookupSoundNames)
		else
			Library:Notify({ Title = t(".son Reload"), Description = string.format(t("No new sounds found (total %d)"), #SND_PRESETS), Time = 3 })
		end
	end,
	Tooltip = t("Re-reads hit_kill_sounds.son from GitHub and adds any new IDs to the list."),
})

local PlayBox = Tabs.Sounds:AddRightGroupbox(t("Preview & Copy"), "play")

local SoundPlayButton = PlayBox:AddButton({
	Text = t("▶ Preview (press again to stop)"),
	Func = function()
		local id, name = selectedSoundId()
		playSoundPreview(id, name)
	end,
	Tooltip = t("Plays the selected sound. Press again while it is playing to stop."),
})

SoundPlayButton:AddButton({
	Text = t("■ Stop"),
	Func = function()
		stopSoundPreview()
	end,
	Tooltip = t("Stops the preview."),
})

PlayBox:AddToggle("BareIdCopy", {
	Text = t("Copy ID only (no rbxassetid://)"),
	Default = false,
	Tooltip = t("When on, only the numeric ID is copied. When off, it copies in rbxassetid://ID form."),
})

PlayBox:AddButton({
	Text = t("Copy: rbxassetid://ID"),
	Func = function()
		local id, name = selectedSoundId()
		copySoundId(id, name)
	end,
	Tooltip = t("Copies the selected sound as rbxassetid://ID."),
})

PlayBox:AddDivider()

PlayBox:AddInput("CustomSoundId", {
	Default = "",
	Numeric = true,
	Finished = false,
	Text = t("Custom ID (try sounds not in the list)"),
	Placeholder = "e.g. 2062016772",
	Callback = function(Value)
		print("[ObsidianVisuals] Custom ID: " .. tostring(Value))
	end,
})

PlayBox:AddButton({
	Text = t("▶ Preview Custom ID"),
	Func = function()
		local raw = op("CustomSoundId") or ""
		local id = tostring(raw):match("(%d+)")
		playSoundPreview(id, id)
	end,
	Tooltip = t("Plays the sound for the ID entered above."),
})

PlayBox:AddButton({
	Text = t("Copy: Custom ID"),
	Func = function()
		local raw = op("CustomSoundId") or ""
		local id = tostring(raw):match("(%d+)")
		copySoundId(id, id)
	end,
	Tooltip = t("Copies the ID entered above with rbxassetid://."),
})

PlayBox:AddDivider()

PlayBox:AddLabel(t("About unnamed sounds: sounds shown as their ID get their name fetched automatically and added to the list."), true)

sndPreview.Ended:Connect(function()
	sndNowPlayingId = nil
end)

task.spawn(function()
	local added = mergeSonIds()
	if added > 0 then
		print("[ObsidianVisuals] .son: added " .. added .. " new sounds (total " .. #SND_PRESETS .. ")")
		if Options.SoundDropdown then
			Options.SoundDropdown:SetValues(buildSoundDropdownValues())
		end
	end
	lookupSoundNames()
end)

local MusicBox = Tabs.Sounds:AddRightGroupbox("turtlemusic", "music")

-- Layout follows the turtlemusic standalone: URL, Saved tracks,
-- Save / Delete, Loop, Volume. Shuffle play stays below.
MusicBox:AddInput("MusicUrl", {
	Text = "URL",
	Default = "",
	Placeholder = "YouTube / Spotify / direct audio URL",
	ClearTextOnFocus = false,
	Finished = false,
})

MusicBox:AddImage("MusicThumb", {
	Image = "music",
	Height = 90,
})

MusicBox:AddDropdown("MusicTrackSelect", {
	Text = t("Saved tracks"),
	Values = { "(no tracks)" },
	Default = 1,
	Searchable = true,
	Tooltip = t("Pick a track to loop it. Pick a track and press Delete to remove it."),
	Callback = function(Value)
		VisualsAPI.showTrackThumb(Value)
		if not VisualsAPI._suppressMusicSelectPlay
			and Toggles.MusicLoopOne and Toggles.MusicLoopOne.Value then
			VisualsAPI.playTrackByName(Value)
		end
	end,
})

local MusicSaveButton = MusicBox:AddButton({
	Text = t("Save"),
	Func = function()
		VisualsAPI.addMusicFromUrl(op("MusicUrl"))
	end,
	Tooltip = t("Downloads the track into the turtlemusic folder. YouTube/Spotify links are converted via the cobalt API."),
})

MusicSaveButton:AddButton({
	Text = t("Delete"),
	Func = function()
		VisualsAPI.deleteTrackByName(op("MusicTrackSelect"))
	end,
	DoubleClick = true,
	Tooltip = t("Delete the track picked in the dropdown (double-click)"),
})

task.spawn(function()
	local known = {}
	local first = true
	while not VisualsAPI._musicRefreshStop do
		local names = VisualsAPI.musicTrackNames()
		local changed = false
		local current = {}
		for _, name in ipairs(names) do
			current[name] = true
			if not known[name] then
				changed = true
				if not first and name ~= "(no tracks)" and name ~= VisualsAPI._musicJustAdded then
					Library:Notify({ Title = "turtlemusic", Description = t("New track: ") .. name, Time = 4 })
				end
			end
		end
		for name in pairs(known) do
			if not current[name] then changed = true end
		end
		if changed and Options.MusicTrackSelect then
			VisualsAPI.refreshMusicTrackSelect(nil)
		end
		known = current
		first = false
		task.wait(5)
	end
end)

MusicBox:AddDivider()

MusicBox:AddToggle("MusicLoopOne", {
	Text = t("Loop"),
	Tooltip = t("ON: loop the picked track. OFF: stop."),
	Default = false,
	Callback = function(Value)
		if VisualsAPI._suppressMusicLoopCallback then return end
		if Value then
			local selected = op("MusicTrackSelect")
			if not selected or selected == "" or selected == "(no tracks)" then
				VisualsAPI._suppressMusicLoopCallback = true
				Toggles.MusicLoopOne:SetValue(false)
				VisualsAPI._suppressMusicLoopCallback = false
				Library:Notify({ Title = "turtlemusic", Description = t("No music files found in the turtlemusic folder."), Time = 4 })
				return
			end
			music.loopOne = true
			VisualsAPI.playTrackByName(selected)
		else
			music.loopOne = false
			stopMusic()
			if Toggles.MusicToggle and Toggles.MusicToggle.Value then
				Toggles.MusicToggle:SetValue(false)
			end
		end
	end,
})

MusicBox:AddSlider("MusicVolume", {
	Text = t("Volume"),
	Default = 100,
	Min = 0,
	Max = 100,
	Rounding = 0,
	Suffix = "%",
	Callback = function(Value)
		music.volume = Value / 100
		if music.sound then
			music.sound.Volume = music.volume
		end
	end,
})

MusicBox:AddDivider()

MusicBox:AddToggle("MusicToggle", {
	Text = t("Play Music"),
	Default = false,
	Callback = function(Value)
		if Value then
			if not VisualsAPI._suppressMusicStart then
				startMusic()
			end
		else
			stopMusic()
		end
	end,
})

MusicBox:AddButton({
	Text = t("⏭ Next Track"),
	Func = function()
		if music.playing then
			playNextTrack()
		end
	end,
	Tooltip = t("Skips to the next track if one is playing."),
})


local FxBox = Tabs.Visuals:AddLeftGroupbox(t("Effects"), "sparkles")

FxBox:AddToggle("RainbowToggle", {
	Text = t("Rainbow (cycles through colors)"),
	Default = true,
})

FxBox:AddSlider("RainbowSpeed", {
	Text = t("Rainbow Speed"),
	Default = 0.5,
	Min = 0.1,
	Max = 3,
	Rounding = 1,
})

FxBox:AddDivider()

FxBox:AddToggle("HaloToggle", {
	Text = t("Halo"),
	Default = true,
})

FxBox:AddToggle("HaloRainbow", {
	Text = t("Rainbow Halo"),
	Default = true,
})

FxBox:AddLabel(t("Halo Color (when rainbow is off)")):AddColorPicker("HaloColor", {
	Default = Color3.fromRGB(133, 220, 255),
	Title = t("Halo Color"),
})

FxBox:AddSlider("HaloRate", {
	Text = t("Halo Amount"),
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
	Text = t("Angel Wings"),
	Default = true,
})

FxBox:AddToggle("AngelRainbow", {
	Text = t("Rainbow Wings"),
	Default = true,
})

FxBox:AddLabel(t("Wing Color (when rainbow is off)")):AddColorPicker("AngelColor", {
	Default = Color3.fromRGB(133, 220, 255),
	Title = t("Angel Color"),
})

FxBox:AddSlider("AngelRate", {
	Text = t("Wing Amount"),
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
	Text = t("Trail"),
	Default = true,
})

FxBox:AddToggle("TrailRainbow", {
	Text = t("Rainbow Trail"),
	Default = true,
})

FxBox:AddLabel(t("Trail Color (when rainbow is off)")):AddColorPicker("TrailColor", {
	Default = Color3.fromRGB(133, 220, 255),
	Title = t("Trail Color"),
})

FxBox:AddSlider("TrailLifetime", {
	Text = t("Trail Length (lifetime)"),
	Default = 0.4,
	Min = 0.1,
	Max = 2,
	Rounding = 1,
	Callback = function(Value)
		trail.Lifetime = Value
	end,
})

FxBox:AddToggle("LandingToggle", {
	Text = t("Landing Effect"),
	Default = false,
	Tooltip = t("Shows a shockwave ring where you land after jumping or falling."),
})

FxBox:AddDropdown("LandingPreset", {
	Values = landingPresetNames(),
	Default = "Shockwave",
	Multi = false,
	Text = t("Effect Type"),
})

local ScreenBox = Tabs.Visuals:AddRightGroupbox(t("Screen & Appearance"), "eye")

ScreenBox:AddToggle("WatermarkToggle", {
	Text = t("Show On-Screen Text (off by default)"),
	Default = false,
})

ScreenBox:AddInput("WatermarkText", {
	Default = "Turtle_Sense",
	Numeric = false,
	Finished = false,
	Text = t("On-Screen Text"),
	Placeholder = t("Type the text to show"),
	Callback = function(Value)
		if Value and Value ~= "" then
			wmLabel.Text = Value
		end
	end,
})

ScreenBox:AddToggle("CrosshairToggle", {
	Text = t("Rotating Crosshair (screen center)"),
	Default = true,
})

ScreenBox:AddToggle("ArcadeFontToggle", {
	Text = t("Arcade Font for All UI Text"),
	Default = false,
	Tooltip = t("When on, all UI text becomes Arcade. Rejoin to restore text that was already changed."),
	Callback = function(Value)
		applyArcadeFont(Value)
	end,
})

----------------------------------------------------------------
-- Korblox Deathspeaker legs (Right / Left / Both, peer-synced)
-- ApplyDescription is server-only, so overlay a dummy wearing the
-- Korblox legs (head/torso/arms transparent, same AnimationIds
-- playing) and hide the real legs. Works for R15 and R6.
----------------------------------------------------------------
VisualsAPI.KorbloxLegs = {
	rightId = 139607718,
	leftId = 139607673,
	choice = "None",
	localState = { notify = true },
}

function VisualsAPI.KorbloxLegs.legPartNames(side)
	return { side .. "UpperLeg", side .. "LowerLeg", side .. "Foot", side .. " Leg" }
end

function VisualsAPI.KorbloxLegs.selectedSides(choice)
	return {
		Right = choice == "Right" or choice == "Both",
		Left = choice == "Left" or choice == "Both",
	}
end

function VisualsAPI.KorbloxLegs.hideRealLegs(state, character, choice)
	local sides = VisualsAPI.KorbloxLegs.selectedSides(choice)
	state.originals = state.originals or setmetatable({}, { __mode = "k" })
	for side, selected in pairs(sides) do
		for _, partName in ipairs(VisualsAPI.KorbloxLegs.legPartNames(side)) do
			local part = character:FindFirstChild(partName)
			if part and part:IsA("BasePart") then
				if selected then
					if state.originals[part] == nil then
						state.originals[part] = part.Transparency
					end
					if part.Transparency ~= 1 then
						part.Transparency = 1
					end
					if part.LocalTransparencyModifier ~= 1 then
						part.LocalTransparencyModifier = 1
					end
				elseif state.originals[part] ~= nil then
					part.Transparency = state.originals[part]
					part.LocalTransparencyModifier = 0
					state.originals[part] = nil
				end
			end
		end
	end
end

function VisualsAPI.KorbloxLegs.restoreRealLegs(state)
	if state.originals then
		for part, value in pairs(state.originals) do
			if part and part.Parent then
				part.Transparency = value
				part.LocalTransparencyModifier = 0
			end
		end
	end
	state.originals = setmetatable({}, { __mode = "k" })
end

function VisualsAPI.KorbloxLegs.stop(state)
	if state.conn then
		state.conn:Disconnect()
		state.conn = nil
	end
	if state.data then
		local tracks = FollowerSyncedTracks[state.data]
		if tracks then
			for _, track in pairs(tracks) do
				pcall(function()
					track:Stop(0)
					track:Destroy()
				end)
			end
			FollowerSyncedTracks[state.data] = nil
		end
		if state.data.Model then
			state.data.Model:Destroy()
		end
		state.data = nil
	end
	VisualsAPI.KorbloxLegs.restoreRealLegs(state)
	state.choice = "None"
end

function VisualsAPI.KorbloxLegs.applyTo(player, choice, state, opts)
	if not player then
		return
	end
	opts = opts or {}
	state.generation = (state.generation or 0) + 1
	local generation = state.generation
	VisualsAPI.KorbloxLegs.stop(state)
	state.choice = choice
	if choice == "None" then
		return
	end
	task.spawn(function()
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root then
			return
		end
		local sides = VisualsAPI.KorbloxLegs.selectedSides(choice)
		local desc = Instance.new("HumanoidDescription")
		desc.RightLeg = sides.Right and VisualsAPI.KorbloxLegs.rightId or 0
		desc.LeftLeg = sides.Left and VisualsAPI.KorbloxLegs.leftId or 0
		desc.RightLegColor = Color3.new(1, 1, 1)
		desc.LeftLegColor = Color3.new(1, 1, 1)
		local function scaleValue(name)
			local v = humanoid:FindFirstChild(name)
			return v and v.Value or 1
		end
		local isR15 = humanoid.RigType == Enum.HumanoidRigType.R15
		local scaleFactor = 1
		if isR15 then
			local legLength = 0
			for _, partName in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
				local part = character:FindFirstChild(partName)
				if part then
					legLength += part.Size.Y
				end
			end
			if legLength <= 0 then
				legLength = 2.6
			end
			scaleFactor = legLength / 1.55
		end
		desc.HeightScale = scaleValue("BodyHeightScale") * scaleFactor
		desc.WidthScale = scaleValue("BodyWidthScale") * scaleFactor
		desc.DepthScale = scaleValue("BodyDepthScale") * scaleFactor
		desc.HeadScale = scaleValue("HeadScale")
		local ok, model = pcall(function()
			return Players:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R6)
		end)
		desc:Destroy()
		if state.generation ~= generation or player.Character ~= character then
			if ok and model then
				model:Destroy()
			end
			return
		end
		if not ok or not model then
			if state.notify then
				Library:Notify({
					Title = t("Korblox Legs"),
					Description = tostring(model),
					Time = 6,
				})
			end
			return
		end
		local dummyHumanoid = model:FindFirstChildOfClass("Humanoid")
		local dummyRoot = model:FindFirstChild("HumanoidRootPart")
		if not dummyHumanoid or not dummyRoot then
			model:Destroy()
			return
		end
		model.Name = "OVKorbloxLegs"
		dummyHumanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		dummyHumanoid.BreakJointsOnDeath = false
		local keepParts = {}
		local legPartBySide = {}
		for side, selected in pairs(sides) do
			if selected then
				local part = model:FindFirstChild(side .. " Leg")
				if part then
					keepParts[part] = true
					legPartBySide[side] = part
				end
			end
		end
		local legParts = {}
		for _, obj in ipairs(model:GetDescendants()) do
			if obj:IsA("BasePart") then
				if keepParts[obj] then
					obj.Transparency = 0
					table.insert(legParts, obj)
				else
					obj.Transparency = 1
				end
			elseif obj:IsA("Decal") or obj:IsA("Texture") then
				obj.Transparency = 1
			end
		end
		VisualsAPI.enforceNoCollide(model)
		dummyRoot.Anchored = true
		model.Parent = workspace
		local animator = dummyHumanoid:FindFirstChildOfClass("Animator")
		if not animator then
			animator = Instance.new("Animator")
			animator.Parent = dummyHumanoid
		end
		local data = { Model = model, Animator = animator }
		state.data = data
		VisualsAPI.KorbloxLegs.hideRealLegs(state, character, choice)
		local yOffset = (dummyHumanoid.HipHeight + dummyRoot.Size.Y / 2) - (humanoid.HipHeight + root.Size.Y / 2)
		local animTimer = 0
		state.conn = RunService.Heartbeat:Connect(function(dt)
			if state.generation ~= generation or not model.Parent then
				return
			end
			local char = player.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local charRoot = char and char:FindFirstChild("HumanoidRootPart")
			if not hum or not charRoot then
				return
			end
			local targetRoot = (opts.spawnRoot and opts.spawnRoot()) or charRoot
			model:PivotTo(CFrame.new(targetRoot.Position + Vector3.new(0, yOffset, 0)) * (targetRoot.CFrame - targetRoot.Position))
			VisualsAPI.enforceNoCollide(model)
			VisualsAPI.KorbloxLegs.hideRealLegs(state, char, choice)
			local carOn = opts.carOn and opts.carOn()
			for _, part in ipairs(legParts) do
				local target = carOn and 1 or 0
				if part.Transparency ~= target then
					part.Transparency = target
				end
			end
			for side, legPart in pairs(legPartBySide) do
				if isR15 then
					local thigh = char:FindFirstChild(side .. "UpperLeg")
					if thigh then
						local hipCFrame = thigh.CFrame * CFrame.new(0, thigh.Size.Y / 2, 0)
						legPart.CFrame = hipCFrame * CFrame.new(0, -legPart.Size.Y / 2, 0)
					end
				else
					local realLeg = char:FindFirstChild(side .. " Leg")
					if realLeg then
						legPart.CFrame = realLeg.CFrame * CFrame.new(0, 0.3, 0)
					end
				end
			end
		end)
	end)
end

function VisualsAPI.KorbloxLegs.localOpts()
	return {
		spawnRoot = function()
			local data = VisualsAPI.SpawnAs and VisualsAPI.SpawnAs.data
			return data and data.Model and data.Model:FindFirstChild("HumanoidRootPart") or nil
		end,
		carOn = function()
			return tg("CarToggle")
		end,
	}
end

function VisualsAPI.KorbloxLegs.setChoice(choice)
	VisualsAPI.KorbloxLegs.choice = choice or "None"
	VisualsAPI.KorbloxLegs.applyTo(LocalPlayer, VisualsAPI.KorbloxLegs.choice, VisualsAPI.KorbloxLegs.localState, VisualsAPI.KorbloxLegs.localOpts())
end

table.insert(vState.connections, LocalPlayer.CharacterAdded:Connect(function(character)
	task.wait(0.5)
	if VisualsAPI.KorbloxLegs.choice ~= "None" then
		VisualsAPI.KorbloxLegs.applyTo(LocalPlayer, VisualsAPI.KorbloxLegs.choice, VisualsAPI.KorbloxLegs.localState, VisualsAPI.KorbloxLegs.localOpts())
	end
end))

ScreenBox:AddToggle("HeadlessToggle", {
	Text = t("Headless"),
	Default = false,
	Tooltip = t("Makes your head invisible. Local visual only."),
	Callback = function()
		if LocalPlayer.Character then
			applyHeadFx(LocalPlayer.Character)
		end
	end,
})

ScreenBox:AddDropdown("KorbloxLegsDropdown", {
	Values = { "None", "Right", "Left", "Both" },
	Default = "None",
	Text = t("Korblox Legs"),
	Tooltip = t("Equip the Korblox Deathspeaker legs. Peers running this script see them too."),
	ValueImages = {
		["Right"] = "rbxthumb://type=BundleThumbnail&id=192&w=150&h=150",
		["Left"] = "rbxthumb://type=BundleThumbnail&id=192&w=150&h=150",
		["Both"] = "rbxthumb://type=BundleThumbnail&id=192&w=150&h=150",
	},
	Callback = function(Value)
		VisualsAPI.KorbloxLegs.setChoice(Value)
	end,
})

ScreenBox:AddToggle("GlossToggle", {
	Text = t("Gloss (max reflectance on all parts)"),
	Default = false,
	Tooltip = t("Turning it off resets reflectance to 0 (including parts that originally had reflectance)."),
	Callback = function(Value)
		setGloss(Value)
	end,
})

ScreenBox:AddToggle("ForceFieldToggle", {
	Text = t("ForceField Material (whole character)"),
	Default = false,
	Tooltip = t("Sets every part of your character to the ForceField material. Local visual only; turning it off restores the original materials."),
	Callback = function(Value)
		setForceField(Value)
	end,
})

ScreenBox:AddToggle("ResStretchToggle", {
	Text = t("Resolution Stretch (vertical)"),
	Default = false,
	Tooltip = t("Scales the camera's Y axis every frame, stretching the view vertically. 1.0 = no stretch; smaller values stretch more."),
	Callback = function(Value)
		setResStretch(Value)
	end,
})

ScreenBox:AddSlider("ResStretchScale", {
	Text = t("Stretch Scale"),
	Default = 0.65,
	Min = 0.1,
	Max = 1,
	Rounding = 2,
	Tooltip = t("Applied live while Resolution Stretch is on."),
})


local CarBox = Tabs.Character:AddRightGroupbox(t("Car Mode"), "car")

CarBox:AddToggle("CarToggle", {
	Text = t("Car Mode"),
	Default = false,
	Tooltip = t("Hides your body and puts a car that follows you. Local visual only."),
	Callback = function(Value)
		if Value and Toggles.SpawnAsToggle and tg("SpawnAsToggle") then
			Toggles.SpawnAsToggle:SetValue(false)
		end
		Car.setMode(Value)
	end,
})

CarBox:AddDropdown("CarPreset", {
	Values = Car.presetNames(),
	Default = "Sports Car",
	Multi = false,
	Text = t("Vehicle"),
	Callback = function(Value)
		if tg("CarToggle") then
			Car.ensure()
		end
	end,
})

CarBox:AddToggle("CarRainbow", {
	Text = t("Rainbow Joints"),
	Default = true,
})

CarBox:AddLabel(t("Joint Color (when rainbow is off)")):AddColorPicker("CarColor", {
	Default = Color3.fromRGB(235, 64, 64),
	Title = t("Joint Color"),
})

CarBox:AddToggle("CarBoxToggle", {
	Text = t("Show Joints"),
	Default = true,
	Tooltip = t("Draws your joints as a skeleton so you can see where you are while invisible."),
})

local ShaderBox = Tabs.Visuals:AddRightGroupbox(t("Shaders & Weather"), "cloud-rain")

ShaderBox:AddToggle("ShaderToggle", {
	Text = t("Enable Shader"),
	Default = false,
	Tooltip = t("Applies the post-processing preset below. Uses its own effects in Lighting; the game's own effects are untouched."),
	Callback = function()
		applyShader()
	end,
})

ShaderBox:AddDropdown("ShaderPreset", {
	Values = { "Realistic", "Vibrant", "Warm", "Cold", "Night", "Vintage", "Noir", "Sunset", "Dream" },
	Default = "Realistic",
	Text = t("Shader Preset"),
	Callback = function()
		applyShader()
	end,
})

ShaderBox:AddDivider()

ShaderBox:AddDropdown("Weather", {
	Values = { "None", "Rain", "Snow", "Thunderstorm", "Falling Leaves", "Cherry Blossoms" },
	Default = "None",
	Text = t("Weather"),
	Tooltip = t("Choose rain, snow, thunderstorm, falling leaves or cherry blossoms. Local visual only."),
})

ShaderBox:AddSlider("WeatherAmount", {
	Text = t("Weather Amount"),
	Default = 100,
	Min = 10,
	Max = 250,
	Rounding = 0,
	Suffix = "%",
})

ShaderBox:AddDivider()

ShaderBox:AddToggle("RainSoundToggle", {
	Text = t("Rain Sound"),
	Default = true,
	Tooltip = t("Loops rain ambience while Rain is on."),
})

ShaderBox:AddSlider("RainSoundVolume", {
	Text = t("Rain Sound Volume"),
	Default = 50,
	Min = 0,
	Max = 100,
	Rounding = 0,
	Suffix = "%",
})

local SkyBox = Tabs.Visuals:AddRightGroupbox(t("Skybox"), "image")

SkyBox:AddToggle("SkyboxToggle", {
	Text = t("Custom Skybox"),
	Default = false,
	Tooltip = t("Replaces the game's sky with the preset below. Turning it off restores the original sky."),
	Callback = function()
		updateDesiredSkybox()
	end,
})

local skyboxNames = {}
for name in pairs(SKYBOX_SETS) do
	table.insert(skyboxNames, name)
end
table.sort(skyboxNames)

SkyBox:AddDropdown("SkyboxPreset", {
	Values = skyboxNames,
	Default = "owner",
	Text = t("Skybox Preset"),
	Callback = function()
		updateDesiredSkybox()
	end,
})

local PeerBox = Tabs.Beta:AddLeftGroupbox(t("Peer Sync"), "network")

PeerBox:AddToggle("PeerSyncToggle", {
	Text = t("Enable Peer Sync"),
	Default = true,
	Tooltip = t("Shares your effect state with other script users in this server through the sync server, and mirrors theirs on your screen."),
	Callback = function(Value)
		if Value then
			startPeerSync()
		else
			stopPeerSync()
		end
	end,
})

peerState.statusLabel = PeerBox:AddLabel(t("Not connected"))

PeerBox:AddInput("PeerBio", {
	Text = t("Profile Message"),
	Placeholder = t("Write a short bio"),
	Finished = true,
})

PeerBox:AddToggle("PeerMusicToggle", {
	Text = t("Peer Music"),
	Default = true,
})

PeerBox:AddSlider("PeerMusicVolume", {
	Text = t("Peer Music Volume"),
	Default = 80,
	Min = 0,
	Max = 100,
	Rounding = 0,
	Suffix = "%",
})

PeerBox:AddToggle("ProximityEnvToggle", {
	Text = t("Proximity Environment"),
	Default = true,
	Tooltip = t("When another script user is near, their rain, snow, skybox and shader apply to you."),
})

peerState.skyDropdown = PeerBox:AddDropdown("PeerSkyboxSource", {
	Values = { "None" },
	Default = "None",
	Text = t("Skybox Source"),
	Callback = function(Value)
		peerState.skySourceUserId = nil
		if Value and Value ~= "None" then
			for userId, st in pairs(peerState.lastStates) do
				local p = AVPlayers:GetPlayerByUserId(userId)
				if p and VisualsAPI.realPlayerName(p) == Value then
					peerState.skySourceUserId = userId
					break
				end
			end
		end
		updateDesiredSkybox()
	end,
})

local ChatBox = Tabs.Beta:AddLeftGroupbox(t("Peer Chat"), "message-circle")

peerState.chatLabel = ChatBox:AddLabel({
	Text = t("No messages yet."),
	DoesWrap = true,
	Size = 13,
})

ChatBox:AddInput("PeerChatInput", {
	Text = t("Message"),
	Placeholder = t("Message"),
	Finished = false,
})

ChatBox:AddButton({
	Text = t("Send"),
	Func = function()
		sendChat()
	end,
})


-- ===== Beta: Debug report (console + executor + UNC, base64 -> pastefy) =====
do
local DebugBox = (Tabs.Beta or Tabs.Misc):AddRightGroupbox(t("Debug"), "bug")

VisualsAPI._b64encode = function(data)
	local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local out = {}
	for i = 1, #data, 3 do
		local a, b, c = string.byte(data, i, i + 2)
		local n = a * 65536 + (b or 0) * 256 + (c or 0)
		out[#out + 1] = chars:sub(math.floor(n / 262144) % 64 + 1, math.floor(n / 262144) % 64 + 1)
		out[#out + 1] = chars:sub(math.floor(n / 4096) % 64 + 1, math.floor(n / 4096) % 64 + 1)
		out[#out + 1] = b and chars:sub(math.floor(n / 64) % 64 + 1, math.floor(n / 64) % 64 + 1) or "="
		out[#out + 1] = c and chars:sub(n % 64 + 1, n % 64 + 1) or "="
	end
	return table.concat(out)
end

VisualsAPI._UNC_CHECKS = {
	"writefile", "readfile", "appendfile", "isfile", "delfile", "listfiles",
	"makefolder", "isfolder", "delfolder", "getcustomasset", "loadstring",
	"getgenv", "gethui", "getgc", "getinstances", "getnilinstances",
	"getconnections", "firesignal", "fireclickdetector", "fireproximityprompt",
	"firetouchinterest", "hookfunction", "hookmetamethod", "newcclosure",
	"checkcaller", "getnamecallmethod", "getrawmetatable", "setreadonly",
	"isreadonly", "gethui", "cloneref", "compareinstances", "identifyexecutor",
	"setclipboard", "queue_on_teleport", "request", "http_request",
	"getfpscap", "setfpscap", "mouse1click", "keypress", "crypt",
	"base64encode", "base64decode", "lz4compress", "lz4decompress",
	"getscriptbytecode", "getscripthash", "decompile", "saveinstance",
	"getthreadidentity", "setthreadidentity", "gethiddenproperty",
	"sethiddenproperty", "setsimulationradius", "isnetworkowner",
}

VisualsAPI._buildDebugReport = function()
	local lines = {}
	local name, version = "unknown", "unknown"
	if identifyexecutor then
		local ok, n, v = pcall(identifyexecutor)
		if ok and n then name, version = tostring(n), tostring(v or "?") end
	end
	lines[#lines + 1] = "Beijing visuals debug report"
	lines[#lines + 1] = "Executor: " .. name
	lines[#lines + 1] = "Executor version: " .. version
	lines[#lines + 1] = "PlaceId: " .. tostring(game.PlaceId)
	lines[#lines + 1] = ""
	local passed = 0
	local results = {}
	for _, fn in ipairs(VisualsAPI._UNC_CHECKS) do
		local ok = false
		local v = nil
		pcall(function() v = getgenv()[fn] end)
		if v == nil then pcall(function() v = _G[fn] end) end
		ok = v ~= nil
		if ok then passed = passed + 1 end
		results[#results + 1] = (ok and "[PASS] " or "[FAIL] ") .. fn
	end
	lines[#lines + 1] = string.format("UNC: %d/%d (%.0f%%)", passed, #VisualsAPI._UNC_CHECKS, passed / #VisualsAPI._UNC_CHECKS * 100)
	for _, r in ipairs(results) do lines[#lines + 1] = r end
	lines[#lines + 1] = ""
	lines[#lines + 1] = "===== Console ====="
	local ok, history = pcall(function()
		return game:GetService("LogService"):GetLogHistory()
	end)
	if ok and type(history) == "table" then
		for _, entry in ipairs(history) do
			lines[#lines + 1] = string.format("[%s] %s", tostring(entry.messageType), tostring(entry.message))
		end
	else
		lines[#lines + 1] = "(console history unavailable)"
	end
	return table.concat(lines, "\n")
end

DebugBox:AddButton({
	Text = t("Upload Debug Report"),
	Tooltip = t("Collects console output, executor name/version and UNC results, base64-encodes and uploads to pastefy, then copies the link."),
	Func = function()
		task.spawn(function()
			local outerOk, outerErr = pcall(function()
			local req = (syn and syn.request) or http_request or request or (http and http.request)
			if not req then
				Library:Notify({ Title = "Beta", Description = t("HTTP requests are not supported by this executor."), Time = 5 })
				return
			end
			Library:Notify({ Title = "Beta", Description = t("Uploading debug report..."), Time = 3 })
			local report = VisualsAPI._buildDebugReport()
			local encoded = VisualsAPI._b64encode(report)
			local ok, res = pcall(req, {
				Url = "https://pastefy.app/api/v2/paste",
				Method = "POST",
				Headers = { ["Content-Type"] = "application/json" },
				Body = HttpService:JSONEncode({
					type = "PASTE",
					title = "beijing-visuals-debug",
					content = encoded,
					visibility = "UNLISTED",
				}),
			})
			local id = nil
			if ok and res and res.Body then
				local dok, decoded = pcall(function() return HttpService:JSONDecode(res.Body) end)
				if dok and type(decoded) == "table" and type(decoded.paste) == "table" then
					id = decoded.paste.id
				end
			end
			if id then
				local link = "https://pastefy.app/" .. id
				if setclipboard then pcall(setclipboard, id) end
				Library:Notify({ Title = "Beta", Description = t("Debug report uploaded and link copied: ") .. link, Time = 6 })
			else
				Library:Notify({ Title = "Beta", Description = t("Debug report upload failed."), Time = 5 })
			end
			end)
			if not outerOk then
				Library:Notify({ Title = "Beta", Description = tostring(outerErr), Time = 8 })
				warn("[BeijingVisuals] debug report error: " .. tostring(outerErr))
			end
		end)
	end,
})

end


-- ===== Beta: 67 mode =====
do
	local FunBox = (Tabs.Beta or Tabs.Misc):AddRightGroupbox("67 Mode", "sparkles")
	FunBox:AddToggle("Mode67Toggle", {
		Text = "67 Mode",
		Default = false,
		Tooltip = "very good very real very true sigma ultra aura 6767+",
		Callback = function(Value)
			if VisualsAPI._mode67Gui then
				VisualsAPI._mode67Gui:Destroy()
				VisualsAPI._mode67Gui = nil
			end
			if VisualsAPI._mode67Conn then
				VisualsAPI._mode67Conn:Disconnect()
				VisualsAPI._mode67Conn = nil
			end
			if not Value then return end
			local gui = Instance.new("ScreenGui")
			gui.Name = "Mode67"
			gui.ResetOnSpawn = false
			gui.IgnoreGuiInset = true
			local label = Instance.new("TextLabel")
			label.BackgroundTransparency = 1
			label.AnchorPoint = Vector2.new(0.5, 1)
			label.Position = UDim2.new(0.5, 0, 1, -90)
			label.Size = UDim2.fromOffset(600, 90)
			label.Font = Enum.Font.FredokaOne
			label.Text = "67"
			label.TextSize = 72
			label.TextColor3 = Color3.fromRGB(255, 153, 0)
			label.TextStrokeTransparency = 0.4
			label.Parent = gui
			local sub = Instance.new("TextLabel")
			sub.BackgroundTransparency = 1
			sub.AnchorPoint = Vector2.new(0.5, 1)
			sub.Position = UDim2.new(0.5, 0, 1, -55)
			sub.Size = UDim2.fromOffset(800, 30)
			sub.Font = Enum.Font.FredokaOne
			sub.Text = "very good very real very true sigma ultra aura 6767+ very very Pro and hacker"
			sub.TextSize = 18
			sub.TextColor3 = Color3.fromRGB(255, 255, 255)
			sub.TextStrokeTransparency = 0.4
			sub.Parent = gui
			local parent = nil
			pcall(function() parent = gethui and gethui() end)
			gui.Parent = parent or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
			VisualsAPI._mode67Gui = gui
			local t0 = tick()
			VisualsAPI._mode67Conn = game:GetService("RunService").RenderStepped:Connect(function()
				local t = tick() - t0
				label.TextSize = 72 + math.sin(t * 4) * 10
				label.Rotation = math.sin(t * 2) * 4
				label.TextColor3 = Color3.fromHSV((t * 0.15) % 1, 0.85, 1)
			end)
			Library:Notify({ Title = "67 Mode", Description = "sigma ultra aura 6767+", Time = 4 })
		end,
	})
end

-- ===== Character: Drone Freecam (PC + mobile) =====
do
	local DroneBox = Tabs.Character:AddRightGroupbox("Drone Freecam", "eye")
	local DRONE_MODELS = {
		["Drone (Roblox)"] = 980213529,
		["Recon Drone"] = 2580028799,
		["FPV Drone"] = 11723434000,
		["Camera drone"] = 17183959939,
		["Recon drone 2"] = 10832548487,
	}
	VisualsAPI._droneModelId = VisualsAPI._droneModelId or 980213529
	DroneBox:AddDropdown("DroneModelDropdown", {
		Values = { "Drone (Roblox)", "Recon Drone", "FPV Drone", "Camera drone", "Recon drone 2" },
		Default = "Drone (Roblox)",
		Text = "Drone Model",
		Callback = function(Value)
			VisualsAPI._droneModelId = DRONE_MODELS[Value] or 980213529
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
			if VisualsAPI._droneCleanup then
				VisualsAPI._droneCleanup()
				VisualsAPI._droneCleanup = nil
			end
			if not Value then return end

			local char = LocalPlayer.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			local startCF = root and (root.CFrame * CFrame.new(0, 6, 8)) or camera.CFrame

			-- Drone model from Roblox Toolbox ("Drone" by Roblox, asset 980213529)
			local drone = nil
			local rotors = {}
			pcall(function()
				local objs = game:GetObjects("rbxassetid://" .. tostring(VisualsAPI._droneModelId or 980213529))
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

			VisualsAPI._droneCleanup = function()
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

function Intro.preview(name)

	name = name or "Default"
	Intro.previewGen = (Intro.previewGen or 0) + 1
	local gen = Intro.previewGen
	task.spawn(function()
		if name ~= "Default" then
			if Intro.download(name) and gen == Intro.previewGen then
				Intro.playAsset(Intro.dir .. "/" .. name)
			end
		else
			if not (isfile and isfile(Intro.defaultFile)) then
				local ok, data = pcall(function()
					return game:HttpGet(Intro.defaultUrl)
				end)
				if ok and data and data ~= "" then
					pcall(writefile, Intro.defaultFile, data)
				end
			end
			if gen == Intro.previewGen then
				Intro.playAsset(Intro.defaultFile)
			end
		end
	end)
end

local IntroBox = Tabs.Misc:AddRightGroupbox(t("Intro Music"), "music")

IntroBox:AddLabel(t("Plays once when the hub starts. Song files are downloaded from the Script-Asset repository on GitHub."), true)

local introDropdown = IntroBox:AddDropdown("IntroSong", {
	Values = { "Default" },
	Default = Intro.readChoice() or "Default",
	Multi = false,
	Text = t("Intro Song"),
	Callback = function(Value)
		local changed = (Intro.readChoice() or "Default") ~= (Value or "Default")
		Intro.setSong(Value)
		if changed then
			Intro.preview(Value)
		end
	end,
})

IntroBox:AddButton({
	Text = t("▶ Preview"),
	Func = function()
		Intro.preview(op("IntroSong") or "Default")
	end,
	Tooltip = t("Plays the sound for the ID entered above."),
})

task.spawn(function()
	local names = {}
	local seen = {}
	local function addName(n)
		if n and not seen[n] then
			seen[n] = true
			table.insert(names, n)
		end
	end
	for _, n in ipairs(Intro.fallbackFiles) do
		addName(n)
	end
	local ok, body = pcall(function()
		return game:HttpGet(Intro.listApi)
	end)
	if ok and body and body ~= "" then
		local okDecode, decoded = pcall(function()
			return HttpService:JSONDecode(body)
		end)
		if okDecode and type(decoded) == "table" then
			names = {}
			seen = {}
			for _, item in ipairs(decoded) do
				if type(item) == "table" and item.type == "file" and type(item.name) == "string" then
					local lower = item.name:lower()
					if lower:match("%.mp3$") or lower:match("%.ogg$") or lower:match("%.wav$") or lower:match("%.flac$") or lower:match("%.m4a$") then
						addName(item.name)
					end
				end
			end
		end
	end
	table.sort(names)
	local values = { "Default" }
	for _, n in ipairs(names) do
		table.insert(values, n)
	end
	introDropdown:SetValues(values)
	local saved = Intro.readChoice()
	if saved and seen[saved] then
		introDropdown:SetValue(saved)
	end
end)

----------------------------------------------------------------
-- AI Story: TinyJA tiny Japanese language model
----------------------------------------------------------------
VisualsAPI.TinyJA = { busy = false, model = nil }
(function()
local WEIGHTS_URL = "https://raw.githubusercontent.com/kameniki/Script-Asset/main/tinyja_weights.b64"
local EXPECTED_BIN_SIZE = 659544
local EXPECTED_CHECKSUM = 83418142
local CACHE_FOLDER = "TinyJA"
local CACHE_FILE = CACHE_FOLDER .. "/tinyja_weights.b64"
local VOCAB = "\n、。「」あいうえおかがきぎくぐけげこごさしじすずせぜそぞただちっつてでとどなにぬねのはばぱひびぴふぶぷへべぺほぼぽまみむめもゃやゅゆょよらりるれろわをんガスダトペランー？"

-- ===== 語彙 =====
local chars = {}
local stoi = {}
for _, code in utf8.codes(VOCAB) do
	local ch = utf8.char(code)
	table.insert(chars, ch)
	stoi[ch] = #chars - 1 -- 0-based id
end

-- ===== base64デコード =====
local B64 = {}
do
	local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	for i = 1, #alphabet do
		B64[string.byte(alphabet, i)] = i - 1
	end
end

local function base64Decode(text)
	text = string.gsub(text, "%s", "")
	local outLen = math.floor(#text * 3 / 4)
	local buf = buffer.create(outLen)
	local acc = 0
	local accBits = 0
	local pos = 0
	for i = 1, #text do
		local v = B64[string.byte(text, i)]
		if v ~= nil then
			acc = acc * 64 + v
			accBits += 6
			if accBits >= 8 then
				accBits -= 8
				local byte = math.floor(acc / 2 ^ accBits) % 256
				if pos < outLen then
					buffer.writeu8(buf, pos, byte)
					pos += 1
				end
				acc = acc % 2 ^ accBits
			end
		end
	end
	return buffer.tostring(buf)
end

local function checksum(bin)
	local sum = 0
	for i = 1, #bin do
		sum = (sum + string.byte(bin, i)) % 1000000007
	end
	return sum
end

local function validateBin(bin)
	if not bin or #bin ~= EXPECTED_BIN_SIZE then
		return false
	end
	if string.sub(bin, 1, 4) ~= "TJ01" then
		return false
	end
	return checksum(bin) == EXPECTED_CHECKSUM
end

-- ===== 重みの取得 (キャッシュ優先) =====
local function fetchWeights(statusFn)
	-- キャッシュ確認
	if typeof(isfile) == "function" and typeof(readfile) == "function" then
		local ok, cached = pcall(function()
			if isfile(CACHE_FILE) then
				return readfile(CACHE_FILE)
			end
			return nil
		end)
		if ok and cached then
			local bin = base64Decode(cached)
			if validateBin(bin) then
				statusFn("AI weights loaded from cache.")
				return bin
			end
		end
	end
	-- ダウンロード
	statusFn("Downloading AI weights from GitHub...")
	local ok, text = pcall(function()
		return game:HttpGet(WEIGHTS_URL)
	end)
	if not ok or not text then
		statusFn("Failed to download AI weights.")
		return nil
	end
	local bin = base64Decode(text)
	if not validateBin(bin) then
		statusFn("AI weights validation failed.")
		return nil
	end
	-- キャッシュ保存
	if typeof(writefile) == "function" then
		pcall(function()
			if typeof(makefolder) == "function" and typeof(isfolder) == "function" then
				if not isfolder(CACHE_FOLDER) then
					makefolder(CACHE_FOLDER)
				end
			end
			writefile(CACHE_FILE, text)
		end)
	end
	statusFn("AI weights downloaded and saved.")
	return bin
end

-- ===== 重みのパース =====

local function parseWeights(bin)
	local buf = buffer.fromstring(bin)
	local off = 4
	local function readU32()
		local v = buffer.readu32(buf, off)
		off += 4
		return v
	end
	local _version = readU32()
	local vocab = readU32()
	local d = readU32()
	local nLayer = readU32()
	local nHead = readU32()
	local ctx = readU32()
	local hidden = readU32()

	local function readQuant(rows, cols)
		local scales = table.create(rows)
		for i = 1, rows do
			scales[i] = buffer.readf32(buf, off)
			off += 4
		end
		local dataOff = off
		off += rows * cols
		return { buf = buf, off = dataOff, rows = rows, cols = cols, scales = scales }
	end
	local function readFloat(n)
		local t = table.create(n)
		for i = 1, n do
			t[i] = buffer.readf32(buf, off)
			off += 4
		end
		return t
	end

	local m = {
		vocab = vocab, d = d, nLayer = nLayer, nHead = nHead,
		ctx = ctx, hidden = hidden,
		emb = readQuant(vocab, d),
		pos = readQuant(ctx, d),
		layers = {},
	}
	for i = 1, nLayer do
		m.layers[i] = {
			ln1 = readFloat(d),
			wqkv = readQuant(3 * d, d), bqkv = readFloat(3 * d),
			wo = readQuant(d, d), bo = readFloat(d),
			ln2 = readFloat(d),
			w1 = readQuant(hidden, d), b1 = readFloat(hidden),
			w2 = readQuant(d, hidden), b2 = readFloat(d),
		}
	end
	m.lnf = readFloat(d)
	return m
end

-- ===== 推論 =====
local readI8 = buffer.readi8

local function matvec(mat, x, out, bias)
	local cols = mat.cols
	local buf = mat.buf
	local base = mat.off
	for r = 1, mat.rows do
		local rowOff = base + (r - 1) * cols
		local sum = 0
		for c = 1, cols do
			sum += readI8(buf, rowOff + c - 1) * x[c]
		end
		out[r] = sum * mat.scales[r] + (bias and bias[r] or 0)
	end
end

local function rmsnorm(x, g, out, d)
	local sum = 0
	for i = 1, d do
		sum += x[i] * x[i]
	end
	local inv = 1 / math.sqrt(sum / d + 1e-5)
	for i = 1, d do
		out[i] = x[i] * inv * g[i]
	end
end

local function newState(m)
	local kcache, vcache = {}, {}
	for i = 1, m.nLayer do
		kcache[i] = table.create(m.ctx * m.d, 0)
		vcache[i] = table.create(m.ctx * m.d, 0)
	end
	return { pos = 0, kcache = kcache, vcache = vcache }
end

local function step(m, state, token)
	local d = m.d
	local nh = m.nHead
	local hd = math.floor(d / nh)
	local t = state.pos -- 0-based
	local x = table.create(d)
	-- embedding + position
	do
		local emb, pos = m.emb, m.pos
		local eOff = emb.off + token * d
		local pOff = pos.off + t * d
		local eScale = emb.scales[token + 1]
		local pScale = pos.scales[t + 1]
		for i = 1, d do
			x[i] = readI8(emb.buf, eOff + i - 1) * eScale
				+ readI8(pos.buf, pOff + i - 1) * pScale
		end
	end
	local h = table.create(math.max(d, m.hidden))
	local qkv = table.create(3 * d)
	local attOut = table.create(d)
	local tmp = table.create(d)
	for li = 1, m.nLayer do
		local layer = m.layers[li]
		rmsnorm(x, layer.ln1, h, d)
		matvec(layer.wqkv, h, qkv, layer.bqkv)
		local kcache = state.kcache[li]
		local vcache = state.vcache[li]
		for i = 1, d do
			kcache[t * d + i] = qkv[d + i]
			vcache[t * d + i] = qkv[2 * d + i]
		end
		for head = 0, nh - 1 do
			local hOff = head * hd
			local scores = table.create(t + 1)
			local maxScore = -math.huge
			for s = 0, t do
				local sum = 0
				local kOff = s * d + hOff
				for i = 1, hd do
					sum += kcache[kOff + i] * qkv[hOff + i]
				end
				sum /= math.sqrt(hd)
				scores[s + 1] = sum
				if sum > maxScore then
					maxScore = sum
				end
			end
			local denom = 0
			for s = 1, t + 1 do
				scores[s] = math.exp(scores[s] - maxScore)
				denom += scores[s]
			end
			for i = 1, hd do
				local sum = 0
				for s = 0, t do
					sum += scores[s + 1] * vcache[s * d + hOff + i]
				end
				attOut[hOff + i] = sum / denom
			end
		end
		matvec(layer.wo, attOut, tmp, layer.bo)
		for i = 1, d do
			x[i] += tmp[i]
		end
		rmsnorm(x, layer.ln2, h, d)
		local hiddenVec = table.create(m.hidden)
		matvec(layer.w1, h, hiddenVec, layer.b1)
		for i = 1, m.hidden do
			local v = hiddenVec[i]
			hiddenVec[i] = v / (1 + math.exp(-v)) -- SiLU
		end
		matvec(layer.w2, hiddenVec, tmp, layer.b2)
		for i = 1, d do
			x[i] += tmp[i]
		end
	end
	state.pos += 1
	rmsnorm(x, m.lnf, h, d)
	local logits = table.create(m.vocab)
	matvec(m.emb, h, logits, nil) -- tied head
	return logits
end

local function sample(logits, temp, topK)
	local idx = table.create(#logits)
	for i = 1, #logits do
		idx[i] = i
	end
	table.sort(idx, function(a, b)
		return logits[a] > logits[b]
	end)
	local maxLogit = logits[idx[1]] / temp
	local probs = {}
	local denom = 0
	for i = 1, math.min(topK, #idx) do
		local p = math.exp(logits[idx[i]] / temp - maxLogit)
		probs[i] = p
		denom += p
	end
	local r = math.random() * denom
	for i = 1, #probs do
		r -= probs[i]
		if r <= 0 then
			return idx[i] - 1 -- 0-based token id
		end
	end
	return idx[1] - 1
end

local function generate(m, prompt, onText)
	local state = newState(m)
	local ids = { stoi["\n"] }
	for _, code in utf8.codes(prompt) do
		local id = stoi[utf8.char(code)]
		if id ~= nil then
			table.insert(ids, id)
		end
	end
	local logits = nil
	for _, id in ipairs(ids) do
		if state.pos >= m.ctx then
			break
		end
		logits = step(m, state, id)
	end
	local out = prompt
	onText(out)
	for _ = 1, 220 do
		if state.pos >= m.ctx or not logits then
			break
		end
		local nxt = sample(logits, 0.8, 20)
		local ch = chars[nxt + 1]
		if ch == "\n" and #out > 30 then
			break
		end
		out ..= ch
		onText(out)
		logits = step(m, state, nxt)
		task.wait() -- フリーズ防止に1文字ごとにyield
	end
	return out
end


	local function translateFetch(url)
		local req = peerHttpRequest()
		if req then
			local ok, res = pcall(function()
				return req({ Url = url, Method = "GET" })
			end)
			if not ok then
				return nil, tostring(res)
			end
			if not res then
				return nil, "no response"
			end
			local status = res.StatusCode or res.Status
			if status and status ~= 200 then
				return nil, "HTTP " .. tostring(status)
			end
			if res.Body then
				return res.Body, nil
			end
			return nil, "empty response"
		end
		local ok, body = pcall(function()
			return game:HttpGet(url)
		end)
		if not ok then
			local errText = tostring(body)
			local code = string.match(errText, "(%d%d%d)")
			if code then
				return nil, "HTTP " .. code
			end
			return nil, errText
		end
		return body, nil
	end

	local function translateText(text, targetLang)
		if not text or text == "" or not targetLang then
			return text, nil
		end
		local httpService = game:GetService("HttpService")
		local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl="
			.. targetLang .. "&dt=t&q=" .. httpService:UrlEncode(text)
		local body, err = translateFetch(url)
		if not body then
			return text, err
		end
		local ok, decoded = pcall(function()
			return httpService:JSONDecode(body)
		end)
		if not ok or type(decoded) ~= "table" or type(decoded[1]) ~= "table" then
			return text, "bad response"
		end
		local parts = {}
		for _, seg in ipairs(decoded[1]) do
			if type(seg) == "table" and type(seg[1]) == "string" then
				table.insert(parts, seg[1])
			end
		end
		if #parts > 0 then
			return table.concat(parts), nil
		end
		return text, "empty translation"
	end

	local function promptNeedsTranslation(prompt)
		for _, code in utf8.codes(prompt) do
			if stoi[utf8.char(code)] == nil then
				return true
			end
		end
		return false
	end

	local ROMAJI_MAP = { ["kya"] = "きゃ", ["kyu"] = "きゅ", ["kyo"] = "きょ", ["sha"] = "しゃ", ["shu"] = "しゅ", ["sho"] = "しょ", ["cha"] = "ちゃ", ["chu"] = "ちゅ", ["cho"] = "ちょ", ["nya"] = "にゃ", ["nyu"] = "にゅ", ["nyo"] = "にょ", ["hya"] = "ひゃ", ["hyu"] = "ひゅ", ["hyo"] = "ひょ", ["mya"] = "みゃ", ["myu"] = "みゅ", ["myo"] = "みょ", ["rya"] = "りゃ", ["ryu"] = "りゅ", ["ryo"] = "りょ", ["gya"] = "ぎゃ", ["gyu"] = "ぎゅ", ["gyo"] = "ぎょ", ["ja"] = "じゃ", ["ju"] = "じゅ", ["jo"] = "じょ", ["jya"] = "じゃ", ["jyu"] = "じゅ", ["jyo"] = "じょ", ["bya"] = "びゃ", ["byu"] = "びゅ", ["byo"] = "びょ", ["pya"] = "ぴゃ", ["pyu"] = "ぴゅ", ["pyo"] = "ぴょ", ["shi"] = "し", ["chi"] = "ち", ["tsu"] = "つ", ["ka"] = "か", ["ki"] = "き", ["ku"] = "く", ["ke"] = "け", ["ko"] = "こ", ["sa"] = "さ", ["su"] = "す", ["se"] = "せ", ["so"] = "そ", ["ta"] = "た", ["te"] = "て", ["to"] = "と", ["ti"] = "ち", ["tu"] = "つ", ["na"] = "な", ["ni"] = "に", ["nu"] = "ぬ", ["ne"] = "ね", ["no"] = "の", ["ha"] = "は", ["hi"] = "ひ", ["fu"] = "ふ", ["hu"] = "ふ", ["he"] = "へ", ["ho"] = "ほ", ["ma"] = "ま", ["mi"] = "み", ["mu"] = "む", ["me"] = "め", ["mo"] = "も", ["ya"] = "や", ["yu"] = "ゆ", ["yo"] = "よ", ["ra"] = "ら", ["ri"] = "り", ["ru"] = "る", ["re"] = "れ", ["ro"] = "ろ", ["wa"] = "わ", ["wi"] = "うぃ", ["we"] = "うぇ", ["wo"] = "を", ["ga"] = "が", ["gi"] = "ぎ", ["gu"] = "ぐ", ["ge"] = "げ", ["go"] = "ご", ["za"] = "ざ", ["ji"] = "じ", ["zu"] = "ず", ["ze"] = "ぜ", ["zo"] = "ぞ", ["di"] = "ぢ", ["du"] = "づ", ["da"] = "だ", ["de"] = "で", ["do"] = "ど", ["ba"] = "ば", ["bi"] = "び", ["bu"] = "ぶ", ["be"] = "べ", ["bo"] = "ぼ", ["pa"] = "ぱ", ["pi"] = "ぴ", ["pu"] = "ぷ", ["pe"] = "ぺ", ["po"] = "ぽ", ["fa"] = "ふぁ", ["fi"] = "ふぃ", ["fe"] = "ふぇ", ["fo"] = "ふぉ", ["a"] = "あ", ["i"] = "い", ["u"] = "う", ["e"] = "え", ["o"] = "お" }

	local function romajiToHiragana(text)
		local s = string.lower(text)
		s = string.gsub(s, "'", "")
		s = string.gsub(s, "ā", "aa")
		s = string.gsub(s, "ī", "ii")
		s = string.gsub(s, "ū", "uu")
		s = string.gsub(s, "ē", "ee")
		s = string.gsub(s, "ō", "ou")
		local words = {}
		for word in string.gmatch(s, "%S+") do
			if string.find(word, "⓶", 1, true) then
				-- 翻訳APIは「昔々」を "Mukashi ⓶" と返すので、直前の単語で置き換える
				local prev = string.gsub(words[#words] or "", "[,.%?]$", "")
				word = string.gsub(word, "⓶", prev)
			end
			if word == "wa" then
				word = "ha"
			elseif word == "e" then
				word = "he"
			elseif word == "o" then
				word = "wo"
			end
			table.insert(words, word)
		end
		s = table.concat(words, " ")
		local out = {}
		local i = 1
		while i <= #s do
			local c = string.sub(s, i, i)
			if c == "," then
				table.insert(out, "、")
				i += 1
			elseif c == "." then
				table.insert(out, "。")
				i += 1
			elseif c == "?" then
				table.insert(out, "？")
				i += 1
			elseif c == " " then
				i += 1
			elseif string.sub(s, i, i + 2) == "tch" then
				table.insert(out, "っ")
				i += 1
			elseif string.sub(s, i + 1, i + 1) == c and not string.find("aiueon", c, 1, true) then
				table.insert(out, "っ")
				i += 1
			else
				local matched = false
				for len = 3, 1, -1 do
					local sub = string.sub(s, i, i + len - 1)
					if ROMAJI_MAP[sub] then
						table.insert(out, ROMAJI_MAP[sub])
						i += len
						matched = true
						break
					end
				end
				if not matched then
					if c == "n" then
						table.insert(out, "ん")
					end
					i += 1
				end
			end
		end
		return table.concat(out)
	end

	local function translatePromptToHiragana(prompt)
		local httpService = game:GetService("HttpService")
		local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=ja&dt=t&dt=rm&q="
			.. httpService:UrlEncode(prompt)
		local body, err = translateFetch(url)
		if not body then
			return prompt, err
		end
		local ok, decoded = pcall(function()
			return httpService:JSONDecode(body)
		end)
		if not ok or type(decoded) ~= "table" or type(decoded[1]) ~= "table" then
			return prompt, "bad response"
		end
		for _, seg in ipairs(decoded[1]) do
			if type(seg) == "table" and seg[1] == nil and type(seg[3]) == "string" and seg[3] ~= "" then
				return romajiToHiragana(seg[3]), nil
			end
		end
		local parts = {}
		for _, seg in ipairs(decoded[1]) do
			if type(seg) == "table" and type(seg[1]) == "string" then
				table.insert(parts, seg[1])
			end
		end
		if #parts > 0 then
			return table.concat(parts), nil
		end
		return prompt, "empty translation"
	end

	local AIBox = Tabs.Misc:AddRightGroupbox(t("AI Story"), "sparkles")
	AIBox:AddLabel(t("A tiny Japanese AI generates a simple story. Weights download from GitHub on first use."), true)
	AIBox:AddInput("AIStoryPrompt", {
		Default = "むかしむかし、",
		Finished = false,
		Text = t("Story Prompt"),
		Placeholder = "むかしむかし、",
	})
	AIBox:AddDropdown("AIStoryLanguage", {
		Values = { "Auto", "English", "日本語", "한국어", "中文 (简体)", "Español", "Português", "Русский" },
		Default = "Auto",
		Text = t("Story Language"),
	})
	AIBox:AddButton({
		Text = t("Generate Story"),
		Func = function()
			local TJ = VisualsAPI.TinyJA
			if TJ.busy then
				return
			end
			TJ.busy = true
			task.spawn(function()
				local function setStatus(key)
					if TJ.statusLabel then
						TJ.statusLabel:SetText(t(key))
					end
				end
				if not TJ.model then
					local bin = fetchWeights(setStatus)
					if not bin then
						TJ.busy = false
						return
					end
					TJ.model = parseWeights(bin)
				end
				setStatus("Generating...")
				local prompt = op("AIStoryPrompt") or "むかしむかし、"
				if prompt == "" then
					prompt = "むかしむかし、"
				end
				local translateError = nil
				if promptNeedsTranslation(prompt) then
					setStatus("Translating...")
					local translatedPrompt, promptErr = translatePromptToHiragana(prompt)
					prompt = translatedPrompt
					if promptErr then
						translateError = promptErr
						print("[TinyJA] prompt translation error: " .. tostring(promptErr))
					end
				end
				setStatus("Generating...")
				local text = generate(TJ.model, prompt, function(partial)
					if TJ.outputLabel then
						TJ.outputLabel:SetText(partial)
					end
				end)
				print("[TinyJA] " .. text)
				local targetLang = LANG
				local langChoice = op("AIStoryLanguage")
				if langChoice and langChoice ~= "Auto" then
					for code, name in pairs(LANG_NAMES) do
						if name == langChoice then
							targetLang = code
							break
						end
					end
				end
				if targetLang ~= "ja" then
					setStatus("Translating...")
					local translated, outputErr = translateText(text, targetLang)
					if outputErr then
						translateError = outputErr
						print("[TinyJA] output translation error: " .. tostring(outputErr))
					else
						if TJ.outputLabel then
							TJ.outputLabel:SetText(translated)
						end
						print("[TinyJA translated] " .. translated)
					end
				end
				if translateError then
					if string.find(tostring(translateError), "429", 1, true) then
						setStatus("Translation rate limited (429). Wait a bit and try again.")
					elseif TJ.statusLabel then
						TJ.statusLabel:SetText(t("Translation error") .. ": " .. tostring(translateError))
					end
				else
					setStatus("Done.")
				end
				TJ.busy = false
			end)
		end,
	})
	VisualsAPI.TinyJA.outputLabel = AIBox:AddLabel("", true)
	VisualsAPI.TinyJA.statusLabel = AIBox:AddLabel(t("Press Generate to load the AI."), true)
end)()

----------------------------------------------------------------
-- Character tab: Brainrot Followers + Spawn as Character
----------------------------------------------------------------
VisualsAPI.SpawnAs = {
	bundles = {
		["Tung Tung Tung Sahur"] = 144713363604198,
		["Brr Brr Patapim"] = 108321067027541,
		["67 Brainrot"] = 189020661701506,
		["Brown Chicken"] = 105418763457273,
		["Israel Triple T"] = 146411543941828,
		["Chunky Tung Tung Tung Sahur"] = 7720256308433,
		["Tung Sahur Sigma Buff"] = 157026183545898,
		["BIG Verity"] = 33498031238003,
		["CJ - GTA San Andreas"] = 127092532646205,
		["Big Fat Man"] = 101372682812592,
	},
	data = nil,
	conn = nil,
	charConn = nil,
	originals = setmetatable({}, { __mode = "k" }),
	generation = 0,
}

function VisualsAPI.SpawnAs.applyTransparency()
	local character = LocalPlayer.Character
	if not character then
		return
	end
	local accRoots = {}
	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Accessory") and child.Name:sub(1, 12) == "OVAccessory_" then
			accRoots[child] = true
		end
	end
	for _, inst in ipairs(character:GetDescendants()) do
		if inst:IsA("BasePart") or inst:IsA("Decal") then
			local keepVisible = false
			if not keepVisible then
				local node = inst
				while node and node ~= character do
					if accRoots[node] then
						keepVisible = true
						break
					end
					node = node.Parent
				end
			end
			if keepVisible then
				if inst.Transparency ~= 0 then
					inst.Transparency = 0
				end
			else
				if VisualsAPI.SpawnAs.originals[inst] == nil then
					VisualsAPI.SpawnAs.originals[inst] = inst.Transparency
				end
				inst.Transparency = 1
			end
		end
	end
end

function VisualsAPI.SpawnAs.restoreTransparency()
	for inst, value in pairs(VisualsAPI.SpawnAs.originals) do
		if inst and inst.Parent then
			inst.Transparency = value
		end
	end
	table.clear(VisualsAPI.SpawnAs.originals)
end

function VisualsAPI.SpawnAs.cleanupDummy()
	if VisualsAPI.SpawnAs.conn then
		VisualsAPI.SpawnAs.conn:Disconnect()
		VisualsAPI.SpawnAs.conn = nil
	end
	local data = VisualsAPI.SpawnAs.data
	if data then
		local tracks = FollowerSyncedTracks[data]
		if tracks then
			for _, track in pairs(tracks) do
				pcall(function()
					track:Stop(0)
					track:Destroy()
				end)
			end
			FollowerSyncedTracks[data] = nil
		end
		if data.Model then
			data.Model:Destroy()
		end
		VisualsAPI.SpawnAs.data = nil
	end
end

function VisualsAPI.SpawnAs.start(character)
	VisualsAPI.SpawnAs.generation += 1
	local generation = VisualsAPI.SpawnAs.generation
	VisualsAPI.SpawnAs.cleanupDummy()
	VisualsAPI.SpawnAs.applyTransparency()

	local humanoid = character:WaitForChild("Humanoid")
	local root = character:WaitForChild("HumanoidRootPart")

	local name = op("SpawnAsCharacter") or "Tung Tung Tung Sahur"
	local bundleId = VisualsAPI.SpawnAs.bundles[name] or 144713363604198

	local success, result = pcall(function()
		return createFollowerDummy({ Name = "SpawnAsDummy", Id = bundleId, Offset = CFrame.new() })
	end)

	if generation ~= VisualsAPI.SpawnAs.generation or not tg("SpawnAsToggle") then
		if success and result and result.Model then
			result.Model:Destroy()
		end
		return
	end

	if not success then
		warn("[SpawnAs] Creation failed:", name, result)
		Library:Notify({
			Title = t("Spawn as Character"),
			Description = name .. ": " .. tostring(result):sub(1, 120),
			Time = 6,
		})
		VisualsAPI.SpawnAs.restoreTransparency()
		if VisualsAPI.Accessories then
			VisualsAPI.Accessories.restore(VisualsAPI.Accessories.ctx)
		end
		return
	end

	local data = result
	VisualsAPI.SpawnAs.data = data

	-- Align feet: the dummy pivot sits at its HRP center, so offset by the
	-- hip-height difference between the dummy and the character.
	local yOffset = 0
	local dummyHumanoid = data.Model:FindFirstChildOfClass("Humanoid")
	local dummyRoot = data.Model:FindFirstChild("HumanoidRootPart")
	if dummyHumanoid and dummyRoot then
		yOffset = (dummyHumanoid.HipHeight + dummyRoot.Size.Y / 2)
			- (humanoid.HipHeight + root.Size.Y / 2)
	end

	VisualsAPI.SpawnAs.applyTransparency()

	local elapsed = 0
	local transTimer = 0
	VisualsAPI.SpawnAs.conn = RunService.Heartbeat:Connect(function(dt)
		if not character.Parent or humanoid.Health <= 0 then
			VisualsAPI.SpawnAs.cleanupDummy()
			return
		end
		if data.Model and data.Model.Parent then
			if tg("SpawnAsSpin") then
				VisualsAPI.SpawnAs.spinAngle = (VisualsAPI.SpawnAs.spinAngle or 0) + dt * (op("SpawnAsSpinSpeed") or 90)
			end
			local totalYaw = (op("SpawnAsYaw") or 0) + (VisualsAPI.SpawnAs.spinAngle or 0)
			data.Model:PivotTo(CFrame.new(root.Position + Vector3.new(0, yOffset, 0)) * (root.CFrame - root.Position) * CFrame.Angles(0, math.rad(totalYaw), 0))
			local dummyRoot = data.Model:FindFirstChild("HumanoidRootPart")
			local dummyHead = data.Model:FindFirstChild("Head")
			if dummyRoot then
				angelPart.CFrame = dummyRoot.CFrame
				trailRoot.CFrame = dummyRoot.CFrame
			end
			if dummyHead then
				haloPart.CFrame = CFrame.new(dummyHead.Position.X, dummyHead.Position.Y + 1.5, dummyHead.Position.Z)
			end
			if VisualsAPI.Accessories then
				VisualsAPI.Accessories.followDummy(VisualsAPI.Accessories.ctx, data.Model)
			end
		end
		VisualsAPI.enforceNoCollide(data.Model)
		transTimer += dt
		if transTimer > 0.4 then
			transTimer = 0
			VisualsAPI.SpawnAs.applyTransparency()
		end
		elapsed += dt
		if elapsed >= FOLLOWER_UPDATE_RATE then
			elapsed = 0
			syncFollowerAnimations(humanoid, data)
		end
	end)
end

function VisualsAPI.SpawnAs.set(on)
	if on then
		if tg("CarToggle") and Toggles.CarToggle then
			Toggles.CarToggle:SetValue(false)
		end
		if LocalPlayer.Character then
			task.spawn(VisualsAPI.SpawnAs.start, LocalPlayer.Character)
		end
		if not VisualsAPI.SpawnAs.charConn then
			VisualsAPI.SpawnAs.charConn = LocalPlayer.CharacterAdded:Connect(function(character)
				task.wait(0.3)
				if tg("SpawnAsToggle") then
					VisualsAPI.SpawnAs.start(character)
				end
			end)
		end
	else
		VisualsAPI.SpawnAs.generation += 1
		if VisualsAPI.SpawnAs.charConn then
			VisualsAPI.SpawnAs.charConn:Disconnect()
			VisualsAPI.SpawnAs.charConn = nil
		end
		VisualsAPI.SpawnAs.cleanupDummy()
		VisualsAPI.SpawnAs.restoreTransparency()
		if VisualsAPI.Accessories then
			VisualsAPI.Accessories.restore(VisualsAPI.Accessories.ctx)
		end
	end
end

VisualsAPI.SpawnAs.followersBox = Tabs.Character:AddLeftGroupbox(t("Brainrot Followers (3 dummies)"), "users")

VisualsAPI.SpawnAs.followersBox:AddToggle("FollowersToggle", {
	Text = t("Brainrot Followers (3 dummies)"),
	Default = false,
	Tooltip = t("Spawns Tung Tung Tung Sahur, Brr Brr Patapim and 67 Brainrot dummies that follow you and copy your animations. Local only."),
	Callback = function(Value)
		setFollowers(Value)
	end,
})

VisualsAPI.EmoteBox = Tabs.Character:AddLeftGroupbox(t("Emote Player"), "smile")

VisualsAPI.EmoteBox:AddToggle("EmoteToggle", {
	Text = t("Play Emote"),
	Default = false,
	Tooltip = t("Loops the emote animation below on your character. Turning it off stops the emote."),
	Callback = function(Value)
		if not Value then
			stopEmote()
		end
	end,
})

VisualsAPI.EmoteBox:AddInput("EmoteId", {
	Default = "77642313770606",
	Numeric = true,
	Finished = true,
	Text = t("Emote Animation ID"),
	Placeholder = "77642313770606",
})

VisualsAPI.EmoteBox:AddSlider("EmoteSpeed", {
	Text = t("Emote Speed"),
	Default = 1,
	Min = 0.1,
	Max = 3,
	Rounding = 1,
})

VisualsAPI.EmoteBox:AddDivider()

vState.emoteStatusLabel = VisualsAPI.EmoteBox:AddLabel({
	Text = vState.emoteCatalogStatus,
	Size = 13,
	DoesWrap = true,
})

VisualsAPI.EmoteBox:AddInput("EmoteSearch", {
	Default = "",
	Numeric = false,
	Finished = false,
	Text = t("Search Emotes by Name"),
	Placeholder = t("e.g. Gangnam"),
})

VisualsAPI.EmoteBox:AddButton({
	Text = t("Search Emotes"),
	Func = function()
		if not vState.emoteCatalog then
			Library:Notify(t("Emote catalog is not loaded yet."), 3)
			return
		end
		local results = searchEmoteCatalog(op("EmoteSearch"))
		if #results == 0 then
			Library:Notify(t("No emotes matched that name."), 3)
		end
		Options.EmoteResults:SetValues(results)
	end,
})

VisualsAPI.EmoteBox:AddDropdown("EmoteResults", {
	Values = {},
	Text = t("Search Results (pick to set the ID)"),
	Callback = function(Value)
		local id = type(Value) == "string" and Value:match("%[(%d+)%]")
		if id and Options.EmoteId then
			Options.EmoteId:SetValue(id)
		end
	end,
})

VisualsAPI.SpawnAs.box = Tabs.Character:AddRightGroupbox(t("Spawn as Character"), "ghost")

VisualsAPI.SpawnAs.box:AddToggle("SpawnAsToggle", {
	Text = t("Spawn as Character"),
	Default = false,
	Tooltip = t("Hides your character and puts a Brainrot dummy in its place, copying your animations. Peers running this script see it too."),
	Callback = function(Value)
		VisualsAPI.SpawnAs.set(Value)
	end,
})

VisualsAPI.SpawnAs.box:AddDropdown("SpawnAsCharacter", {
	Values = { "Tung Tung Tung Sahur", "Brr Brr Patapim", "67 Brainrot", "Brown Chicken", "Israel Triple T", "Chunky Tung Tung Tung Sahur", "Tung Sahur Sigma Buff", "BIG Verity", "CJ - GTA San Andreas", "Big Fat Man" },
	Default = "Tung Tung Tung Sahur",
	Multi = false,
	Text = t("Character"),
	Callback = function(Value)
		if tg("SpawnAsToggle") and LocalPlayer.Character then
			task.spawn(VisualsAPI.SpawnAs.start, LocalPlayer.Character)
		end
	end,
})

VisualsAPI.SpawnAs.box:AddSlider("SpawnAsYaw", {
	Text = t("Rotation Offset"),
	Default = 0,
	Min = -180,
	Max = 180,
	Rounding = 0,
})

VisualsAPI.SpawnAs.box:AddToggle("SpawnAsSpin", {
	Text = t("Spin"),
	Default = false,
})

VisualsAPI.SpawnAs.box:AddSlider("SpawnAsSpinSpeed", {
	Text = t("Spin Speed"),
	Default = 90,
	Min = 10,
	Max = 1440,
	Rounding = 0,
})
----------------------------------------------------------------
-- Character tab: Accessories (catalog items, multi-select)
----------------------------------------------------------------
VisualsAPI.Accessories = {
	items = {
		["Wings of Duality"] = 493489765,
		["Ice Valkyrie"] = 4390891467,
		["Clockwork's Shades"] = 11748356,
		["The Ice Crown"] = 1323384,
		["Dominus Aureus"] = 138932314,
		["Lord of the Federation"] = 88885069,
		["8-Bit Royal Crown"] = 10159600649,
		["Shaggy"] = 20573078,
		["Gold Clockwork Headphones"] = 16477149823,
		["Verdant Crown"] = 13241836994,
		["Violet Valkyrie"] = 1402432199,
		["Frozen Horns"] = 74891470,
		["Poisoned Horns of the Toxic Wasteland"] = 1744060292,
		["Fiery Horns of the Netherworld"] = 215718515,
	},
	byId = {},
}

for name, id in pairs(VisualsAPI.Accessories.items) do
	VisualsAPI.Accessories.byId[id] = name
end

function VisualsAPI.Accessories.newContext(player, prefix)
	return {
		player = player,
		prefix = prefix,
		selected = {},
		equipped = {},
		loadTokens = {},
		following = false,
		notify = false,
		onEquipped = nil,
	}
end

function VisualsAPI.Accessories.selectedIds()
	local ids = {}
	for name in pairs(VisualsAPI.Accessories.ctx.selected) do
		local id = VisualsAPI.Accessories.items[name]
		if id then
			table.insert(ids, id)
		end
	end
	table.sort(ids)
	return ids
end

function VisualsAPI.Accessories.findAttachment(model, name)
	if not model or not name then
		return nil
	end
	for _, inst in ipairs(model:GetDescendants()) do
		if inst:IsA("Attachment") and inst.Name == name then
			local part = inst.Parent
			if part and part:IsA("BasePart") and part.Parent == model then
				return inst
			end
		end
	end
	return nil
end

function VisualsAPI.Accessories.stripOutsideWelds(entry)
	local handle = entry.handle
	for _, obj in ipairs(handle:GetChildren()) do
		if obj:IsA("WeldConstraint") or obj:IsA("Weld") or obj:IsA("Motor6D") then
			local other = obj.Part0 == handle and obj.Part1 or obj.Part0
			if not other or not other:IsDescendantOf(entry.accessory) then
				obj:Destroy()
			end
		end
	end
end

function VisualsAPI.Accessories.weldToCharacter(ctx, entry)
	local character = ctx.player and ctx.player.Character
	local handle = entry.handle
	if not character or not handle or not handle.Parent then
		return
	end
	VisualsAPI.Accessories.stripOutsideWelds(entry)
	local charAtt = VisualsAPI.Accessories.findAttachment(character, entry.attName)
	local targetPart = charAtt and charAtt.Parent or character:FindFirstChild("Head")
	if not targetPart then
		return
	end
	handle.Anchored = false
	if charAtt and entry.offset then
		handle.CFrame = charAtt.WorldCFrame * entry.offset
	else
		handle.CFrame = targetPart.CFrame * CFrame.new(0, 1.2, 0)
	end
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = targetPart
	weld.Part1 = handle
	weld.Parent = handle
end

function VisualsAPI.Accessories.equip(ctx, name)
	local id = VisualsAPI.Accessories.items[name]
	if not id then
		return
	end
	local existing = ctx.equipped[name]
	if existing then
		local character = ctx.player and ctx.player.Character
		if existing.loading or (existing.accessory and character and existing.accessory:IsDescendantOf(character)) then
			return
		end
		if existing.accessory then
			existing.accessory:Destroy()
		end
		ctx.equipped[name] = nil
	end
	ctx.equipped[name] = { loading = true }
	ctx.loadTokens[name] = (ctx.loadTokens[name] or 0) + 1
	local token = ctx.loadTokens[name]
	task.spawn(function()
		local success, objects = pcall(function()
			return game:GetObjects("rbxassetid://" .. id)
		end)
		if ctx.loadTokens[name] ~= token or not ctx.selected[name] then
			if success and objects then
				for _, obj in ipairs(objects) do
					obj:Destroy()
				end
			end
			return
		end
		local character = ctx.player and ctx.player.Character
		if character then
			character:WaitForChild("Head", 5)
			if ctx.loadTokens[name] ~= token or not ctx.selected[name] or (ctx.player and ctx.player.Character ~= character) then
				if success and objects then
					for _, obj in ipairs(objects) do
						obj:Destroy()
					end
				end
				if ctx.equipped[name] and ctx.equipped[name].loading then
					ctx.equipped[name] = nil
				end
				return
			end
		end
		local asset = success and objects and objects[1] or nil
		local accessory = asset and (asset:IsA("Accessory") and asset or asset:FindFirstChildWhichIsA("Accessory", true)) or nil
		local handle = accessory and accessory:FindFirstChild("Handle") or nil
		if not character or not accessory or not handle or not handle:IsA("BasePart") then
			if asset then
				asset:Destroy()
			end
			ctx.equipped[name] = nil
			if ctx.notify then
				Library:Notify({
					Title = t("Accessories"),
					Description = name .. ": " .. tostring(objects),
					Time = 5,
				})
			end
			return
		end
		accessory.Name = ctx.prefix .. name
		for _, inst in ipairs(accessory:GetDescendants()) do
			if inst:IsA("BasePart") then
				inst.CanCollide = false
				inst.CanTouch = false
				inst.CanQuery = false
				inst.Massless = true
			end
		end
		handle.Anchored = true
		local handleAtt = handle:FindFirstChildWhichIsA("Attachment")
		local attName = handleAtt and handleAtt.Name or nil
		local charAtt = VisualsAPI.Accessories.findAttachment(character, attName)
		local entry = {
			accessory = accessory,
			handle = handle,
			attName = attName,
			offset = (handleAtt and charAtt) and handleAtt.CFrame:Inverse() or nil,
		}
		accessory.Parent = character
		ctx.equipped[name] = entry
		VisualsAPI.Accessories.weldToCharacter(ctx, entry)
		if ctx.onEquipped then
			ctx.onEquipped()
		end
	end)
end

function VisualsAPI.Accessories.unequip(ctx, name)
	ctx.loadTokens[name] = (ctx.loadTokens[name] or 0) + 1
	local entry = ctx.equipped[name]
	ctx.equipped[name] = nil
	if entry and entry.accessory then
		entry.accessory:Destroy()
	end
end

function VisualsAPI.Accessories.removeAll(ctx)
	for name in pairs(ctx.equipped) do
		VisualsAPI.Accessories.unequip(ctx, name)
	end
	ctx.following = false
end

function VisualsAPI.Accessories.setSelected(ctx, value)
	local selected = {}
	if type(value) == "table" then
		for k, v in pairs(value) do
			if type(k) == "string" and v == true and VisualsAPI.Accessories.items[k] then
				selected[k] = true
			elseif type(k) == "number" and type(v) == "string" and VisualsAPI.Accessories.items[v] then
				selected[v] = true
			end
		end
	end
	ctx.selected = selected
	for name in pairs(VisualsAPI.Accessories.items) do
		if selected[name] and not ctx.equipped[name] then
			VisualsAPI.Accessories.equip(ctx, name)
		elseif not selected[name] and ctx.equipped[name] then
			VisualsAPI.Accessories.unequip(ctx, name)
		end
	end
end

function VisualsAPI.Accessories.followDummy(ctx, dummyModel)
	ctx.following = true
	for _, entry in pairs(ctx.equipped) do
		local handle = entry.handle
		if handle and handle.Parent then
			if not handle.Anchored then
				VisualsAPI.Accessories.stripOutsideWelds(entry)
				handle.Anchored = true
				handle.CanCollide = false
			end
			local dummyAtt = VisualsAPI.Accessories.findAttachment(dummyModel, entry.attName)
			if dummyAtt and entry.offset then
				handle.CFrame = dummyAtt.WorldCFrame * entry.offset
			else
				local dummyHead = dummyModel:FindFirstChild("Head")
				if dummyHead then
					handle.CFrame = dummyHead.CFrame * CFrame.new(0, 1.2, 0)
				end
			end
		end
	end
end

function VisualsAPI.Accessories.restore(ctx)
	if not ctx.following then
		return
	end
	ctx.following = false
	for _, entry in pairs(ctx.equipped) do
		if entry.handle and entry.handle.Parent then
			VisualsAPI.Accessories.weldToCharacter(ctx, entry)
		end
	end
end

function VisualsAPI.Accessories.respawnReequip(ctx)
	local character = ctx.player and ctx.player.Character
	for name, entry in pairs(ctx.equipped) do
		if not entry.accessory or not character or not entry.accessory:IsDescendantOf(character) then
			if entry.accessory then
				entry.accessory:Destroy()
			end
			ctx.equipped[name] = nil
		end
	end
	ctx.following = false
	for name in pairs(ctx.selected) do
		VisualsAPI.Accessories.equip(ctx, name)
	end
end

VisualsAPI.Accessories.ctx = VisualsAPI.Accessories.newContext(LocalPlayer, "OVAccessory_")
VisualsAPI.Accessories.ctx.notify = true
VisualsAPI.Accessories.ctx.onEquipped = function()
	local ctx = VisualsAPI.Accessories.ctx
	if ctx.following and VisualsAPI.SpawnAs.data and VisualsAPI.SpawnAs.data.Model then
		VisualsAPI.Accessories.followDummy(ctx, VisualsAPI.SpawnAs.data.Model)
	end
end

table.insert(vState.connections, LocalPlayer.CharacterAdded:Connect(function(character)
	task.wait(0.5)
	VisualsAPI.Accessories.respawnReequip(VisualsAPI.Accessories.ctx)
end))

VisualsAPI.Accessories.box = Tabs.Character:AddRightGroupbox(t("Accessories"), "crown")

VisualsAPI.Accessories.box:AddDropdown("AccessorySelect", {
	Values = { "Wings of Duality", "Ice Valkyrie", "Clockwork's Shades", "The Ice Crown", "Dominus Aureus", "Lord of the Federation", "8-Bit Royal Crown", "Shaggy", "Gold Clockwork Headphones", "Verdant Crown", "Violet Valkyrie", "Frozen Horns", "Poisoned Horns of the Toxic Wasteland", "Fiery Horns of the Netherworld" },
	Default = {},
	Multi = true,
	Text = t("Accessories"),
	Tooltip = t("Equip catalog accessories on your character. Peers running this script see them too."),
	ValueImages = {
		["Wings of Duality"] = "rbxthumb://type=Asset&id=493489765&w=150&h=150",
		["Ice Valkyrie"] = "rbxthumb://type=Asset&id=4390891467&w=150&h=150",
		["Clockwork's Shades"] = "rbxthumb://type=Asset&id=11748356&w=150&h=150",
		["The Ice Crown"] = "rbxthumb://type=Asset&id=1323384&w=150&h=150",
		["Dominus Aureus"] = "rbxthumb://type=Asset&id=138932314&w=150&h=150",
		["Lord of the Federation"] = "rbxthumb://type=Asset&id=88885069&w=150&h=150",
		["8-Bit Royal Crown"] = "rbxthumb://type=Asset&id=10159600649&w=150&h=150",
		["Shaggy"] = "rbxthumb://type=Asset&id=20573078&w=150&h=150",
		["Gold Clockwork Headphones"] = "rbxthumb://type=Asset&id=16477149823&w=150&h=150",
		["Verdant Crown"] = "rbxthumb://type=Asset&id=13241836994&w=150&h=150",
		["Violet Valkyrie"] = "rbxthumb://type=Asset&id=1402432199&w=150&h=150",
		["Frozen Horns"] = "rbxthumb://type=Asset&id=74891470&w=150&h=150",
		["Poisoned Horns of the Toxic Wasteland"] = "rbxthumb://type=Asset&id=1744060292&w=150&h=150",
		["Fiery Horns of the Netherworld"] = "rbxthumb://type=Asset&id=215718515&w=150&h=150",
	},
	Callback = function(Value)
		VisualsAPI.Accessories.setSelected(VisualsAPI.Accessories.ctx, Value)
	end,
})


----------------------------------------------------------------
-- Misc tab: teleport queue (queue_on_teleport)
----------------------------------------------------------------
VisualsAPI.TeleportQueue = {}

VisualsAPI.TeleportQueue.selfCode = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/kameniki/kame_Roblox_Script/refs/heads/main/obsidian_visuals_en.lua"))()'

function VisualsAPI.TeleportQueue.resolve()
	if type(queue_on_teleport) == "function" then
		return queue_on_teleport
	end
	if type(queueonteleport) == "function" then
		return queueonteleport
	end
	if type(syn) == "table" and type(syn.queue_on_teleport) == "function" then
		return syn.queue_on_teleport
	end
	return nil
end

function VisualsAPI.TeleportQueue.genv()
	if type(getgenv) == "function" then
		local ok, env = pcall(getgenv)
		if ok and type(env) == "table" then
			return env
		end
	end
	return _G
end

function VisualsAPI.TeleportQueue.notify(desc)
	Library:Notify({ Title = t("Teleport Queue"), Description = desc, Time = 4 })
end

-- Returns "queued", "already" (deduped for this server), or false.
function VisualsAPI.TeleportQueue.enqueue(code, flagKey)
	local env = VisualsAPI.TeleportQueue.genv()
	local jobId = game.JobId
	if flagKey and jobId ~= "" and env[flagKey] == jobId then
		return "already"
	end
	local qot = VisualsAPI.TeleportQueue.resolve()
	if not qot then
		return false
	end
	local ok = pcall(qot, code)
	if not ok then
		return false
	end
	if flagKey and jobId ~= "" then
		env[flagKey] = jobId
	end
	return "queued"
end

function VisualsAPI.TeleportQueue.report(status, queuedText)
	if status == "queued" then
		VisualsAPI.TeleportQueue.notify(queuedText)
	elseif status == false then
		local env = VisualsAPI.TeleportQueue.genv()
		if env.__BVQueueUnsupportedJob ~= game.JobId then
			env.__BVQueueUnsupportedJob = game.JobId
			VisualsAPI.TeleportQueue.notify(t("queue_on_teleport is not supported by this executor."))
		end
	end
end

function VisualsAPI.TeleportQueue.queueSelf(notify)
	local status = VisualsAPI.TeleportQueue.enqueue(VisualsAPI.TeleportQueue.selfCode, "__BVQueuedSelfJob")
	if notify then
		VisualsAPI.TeleportQueue.report(status, t("Script queued. It will re-run after teleport."))
	end
	return status
end

function VisualsAPI.TeleportQueue.queueCustom(notify, dedupe)
	local code = op("QueueCodeInput")
	if not code or code:match("^%s*$") then
		if notify then
			VisualsAPI.TeleportQueue.notify(t("Enter code first."))
		end
		return false
	end
	local status = VisualsAPI.TeleportQueue.enqueue(code, dedupe and "__BVQueuedCodeJob" or nil)
	if notify then
		VisualsAPI.TeleportQueue.report(status, t("Code queued for teleport."))
	end
	return status
end

-- ===== Script Analyzer =====
-- Fetches a script, statically scans it, then runs it in a hooked
-- environment: external requests are logged and answered with dummy
-- responses instead of being sent, and dangerous executor calls
-- (writefile, queue_on_teleport, setclipboard, hooks) are logged
-- and blocked. Game services other than HttpService are real, so
-- the analyzed script can still create GUI / touch the character.
VisualsAPI.ScriptAnalyzer = { busy = false, report = "", label = nil }

(function()
	local SA = VisualsAPI.ScriptAnalyzer

	local function trunc(s, n)
		s = tostring(s)
		if #s > n then
			return s:sub(1, n) .. "..."
		end
		return s
	end

	-- Loader-URL guard only (no hooks, nothing runs at startup):
	-- fetching a logger/webhook URL would reveal the user's IP, so
	-- the Analyzer refuses to fetch known logger destinations.
	-- This check lived in the removed Anti-Logger and was lost with
	-- it in V4.3.5; restored here as a plain string match that runs
	-- only when Analyze is pressed.
	local LOGGER_PATTERNS = {
		"discord.com/api/webhooks", "discordapp.com/api/webhooks",
		"canary.discord.com/api/webhooks", "ptb.discord.com/api/webhooks",
		"webhook.site", "requestbin", "pipedream.net",
		"api.telegram.org", "telegram.org/bot",
		"grabify", "iplogger", "ip-logger", "blasze", "2no.co",
		"yip.su", "stopify", "leancoding", "whatstheirip",
		"ngrok.io", "ngrok-free.app", "trycloudflare.com", "loca.lt",
		"api.ipify.org", "api64.ipify.org", "ipinfo.io", "ip-api.com",
		"ipapi.co", "checkip.amazonaws.com", "ident.me", "ifconfig.me",
		"myexternalip", "icanhazip", "wtfismyip", "ipwho.is",
		"freegeoip", "geoplugin", "ipgeolocation", "ip2location",
	}
	local function loggerPattern(url)
		if type(url) ~= "string" then
			return nil
		end
		local lower = string.lower(url)
		-- Normalize spellings that reach the same host/path but dodge a
		-- plain substring match: explicit port (discord.com:443/...),
		-- trailing-dot host (discord.com./...), doubled path slashes.
		lower = string.gsub(lower, "^(https?://[^/]*):%d+", "%1")
		lower = string.gsub(lower, "^(https?://[^/]*)%./", "%1/")
		lower = string.gsub(lower, "([^:])//+", "%1/")
		if string.match(lower, "discord%.com/api/v%d+/webhooks")
			or string.match(lower, "discordapp%.com/api/v%d+/webhooks") then
			return "discord webhook (versioned api)"
		end
		for _, pattern in ipairs(LOGGER_PATTERNS) do
			if string.find(lower, pattern, 1, true) then
				return pattern
			end
		end
		return nil
	end

	local API_WORDS = {
		"loadstring", "HttpGet", "HttpPost", "request", "http_request",
		"FireServer", "InvokeServer", "FireClient", "GetService",
		"getgenv", "gethui", "identifyexecutor", "setclipboard",
		"writefile", "readfile", "appendfile", "delfile", "makefolder",
		"queue_on_teleport", "hookfunction", "hookmetamethod",
		"getrawmetatable", "setreadonly", "WebSocket", "syn",
		"getconnections", "firesignal", "getgc", "debug.getinfo",
		"TeleportService", "MarketplaceService", "PromptPurchase",
		"getcustomasset", "isfile", "isfolder", "listfiles",
	}

	local OBF_MARKERS = {
		"luraph", "ironbrew", "iron brew", "moonsec", "psu",
		"prometheus", "obfuscator", "wearedevs", "vmprotect",
	}

	local function containsWord(src, word)
		local start = 1
		while true do
			local a, b = string.find(src, word, start, true)
			if not a then
				return false
			end
			local before = a > 1 and string.sub(src, a - 1, a - 1) or ""
			local after = string.sub(src, b + 1, b + 1)
			if not string.match(before, "[%w_]") and not string.match(after, "[%w_]") then
				return true
			end
			start = b + 1
		end
	end

	local function staticScan(src, lines)
		local urls, seenUrl = {}, {}
		for url in string.gmatch(src, "https?://[^%s\"'%)%]]+") do
			url = string.gsub(url, "[,;%}]+$", "")
			if not seenUrl[url] then
				seenUrl[url] = true
				table.insert(urls, url)
			end
		end
		table.insert(lines, "[static] size=" .. #src .. " bytes, lines=" .. (select(2, string.gsub(src, "\n", "\n")) + 1))
		if #urls > 0 then
			table.insert(lines, "[static] URLs (" .. #urls .. "):")
			for _, url in ipairs(urls) do
				table.insert(lines, "  " .. trunc(url, 160))
			end
		else
			table.insert(lines, "[static] URLs: none found")
		end
		local services, seenSvc = {}, {}
		for name in string.gmatch(src, "GetService%(%s*[\"']([%w_]+)[\"']") do
			if not seenSvc[name] then
				seenSvc[name] = true
				table.insert(services, name)
			end
		end
		if #services > 0 then
			table.insert(lines, "[static] GetService: " .. table.concat(services, ", "))
		end
		local apis = {}
		for _, word in ipairs(API_WORDS) do
			if containsWord(src, word) then
				table.insert(apis, word)
			end
		end
		if #apis > 0 then
			table.insert(lines, "[static] API words: " .. table.concat(apis, ", "))
		end
		local lower = string.lower(src:sub(1, 200000))
		for _, marker in ipairs(OBF_MARKERS) do
			if containsWord(lower, marker) then
				table.insert(lines, "[static] obfuscator marker: " .. marker)
			end
		end
		local longest = 0
		for line in string.gmatch(src, "[^\n]+") do
			if #line > longest then
				longest = #line
			end
		end
		table.insert(lines, "[static] longest line: " .. longest .. " chars")
	end

	local function runSandbox(src, lines)
		local realLoadstring = loadstring
		local globalAccess = {}
		local env = {}

		local function logNet(kind, method, url, extra)
			table.insert(lines, "[net] " .. kind .. " " .. tostring(method or "GET") .. " " .. trunc(url, 200) .. (extra and (" " .. extra) or ""))
		end

		local function fakeRequest(opts)
			if type(opts) == "table" then
				local headerNames = {}
				if type(opts.Headers) == "table" then
					for k in pairs(opts.Headers) do
						table.insert(headerNames, tostring(k))
					end
				end
				logNet("request", opts.Method, opts.Url, "(headers: " .. table.concat(headerNames, ",") .. "; body " .. #(tostring(opts.Body or "")) .. " bytes) [blocked, dummy 200]")
			else
				logNet("request", "GET", opts, "[blocked, dummy 200]")
			end
			return { StatusCode = 200, StatusMessage = "OK", Body = "", Headers = {}, Success = true }
		end

		local wrapInstance, wrapValue, unwrapValue, wrapSignal, wrapReturns, unwrapArgs
		local httpServiceProxy = setmetatable({}, {
			__index = function(_, k)
				if k == "RequestAsync" then
					return function(_, opts)
						return fakeRequest(opts)
					end
				elseif k == "GetAsync" then
					return function(_, url)
						logNet("HttpService:GetAsync", "GET", url, "[blocked, dummy empty]")
						return ""
					end
				elseif k == "PostAsync" then
					return function(_, url, body)
						logNet("HttpService:PostAsync", "POST", url, "(body " .. #tostring(body or "") .. " bytes) [blocked, dummy empty]")
						return ""
					end
				end
				local svc = game:GetService("HttpService")
				local v = svc[k]
				if type(v) == "function" then
					return function(_, ...)
						return wrapReturns(v(svc, unwrapArgs(...)))
					end
				end
				-- Instance-valued properties (.Parent above all) must stay
				-- proxied, or .Parent.HttpGet is the real, unblocked one.
				return wrapValue(v)
			end,
		})

		-- Generic Instance proxy. Wrapping only `game` is not enough:
		-- workspace.Parent (or any service's .Parent, or a signal
		-- callback argument) leads straight back to the real game and
		-- its real HttpGet/HttpService. So every Instance handed to the
		-- analyzed script goes through this proxy: Parent chains stay
		-- proxied, HttpService always resolves to the logging proxy,
		-- method arguments are unwrapped, return values and signal
		-- callback arguments are wrapped. typeof(proxy) is "table",
		-- so scripts that type-check Instances may behave differently;
		-- that is the price of keeping the network hooks on.
		local proxyToInst = {}
		local instToProxy = {}
		local BLOCKED_METHODS = {
			Teleport = true, TeleportAsync = true, TeleportToPlaceInstance = true,
			TeleportToPrivateServer = true, PromptPurchase = true,
			PromptProductPurchase = true, PromptGamePassPurchase = true,
			PromptPremiumPurchase = true, PromptBundlePurchase = true,
			PromptRobuxPurchase = true, OpenBrowserWindow = true, Kick = true,
		}
		wrapReturns = function(...)
			local packed = table.pack(...)
			for i = 1, packed.n do
				packed[i] = wrapValue(packed[i])
			end
			return table.unpack(packed, 1, packed.n)
		end
		unwrapArgs = function(...)
			local packed = table.pack(...)
			for i = 1, packed.n do
				packed[i] = unwrapValue(packed[i])
			end
			return table.unpack(packed, 1, packed.n)
		end
		unwrapValue = function(v)
			if type(v) == "table" then
				local inst = proxyToInst[v]
				if inst then
					return inst
				end
				if not getmetatable(v) then
					local out = {}
					for key, val in pairs(v) do
						out[key] = proxyToInst[val] or val
					end
					return out
				end
			end
			return v
		end
		wrapValue = function(v, depth)
			depth = depth or 0
			local tv = typeof(v)
			if tv == "Instance" then
				return wrapInstance(v)
			elseif tv == "RBXScriptSignal" then
				return wrapSignal(v)
			elseif type(v) == "table" and not getmetatable(v) and depth < 3 then
				local out = {}
				for key, val in pairs(v) do
					out[key] = wrapValue(val, depth + 1)
				end
				return out
			end
			return v
		end
		wrapSignal = function(sig)
			return setmetatable({}, {
				__index = function(_, k)
					if k == "Connect" or k == "Once" then
						return function(_, callback)
							return sig[k](sig, function(...)
								callback(wrapReturns(...))
							end)
						end
					elseif k == "Wait" then
						return function(_)
							return wrapReturns(sig:Wait())
						end
					end
					local v = sig[k]
					if type(v) == "function" then
						return function(_, ...)
							return wrapReturns(v(sig, unwrapArgs(...)))
						end
					end
					return wrapValue(v)
				end,
			})
		end
		wrapInstance = function(inst)
			if inst == nil then
				return nil
			end
			if inst.ClassName == "HttpService" then
				return httpServiceProxy
			end
			local cached = instToProxy[inst]
			if cached then
				return cached
			end
			local proxy = setmetatable({}, {
				__index = function(_, k)
					if inst == game and (k == "HttpGet" or k == "HttpGetAsync") then
						return function(_, url)
							logNet("game:" .. k, "GET", url, "[blocked, dummy empty]")
							return ""
						end
					elseif inst == game and (k == "HttpPost" or k == "HttpPostAsync") then
						return function(_, url, body)
							logNet("game:" .. k, "POST", url, "(body " .. #tostring(body or "") .. " bytes) [blocked, dummy empty]")
							return ""
						end
					elseif inst == game and k == "HttpService" then
						return httpServiceProxy
					elseif BLOCKED_METHODS[k] then
						return function()
							table.insert(lines, "[api] " .. tostring(inst.ClassName) .. ":" .. tostring(k) .. " [blocked]")
						end
					end
					local ok, v = pcall(function()
						return inst[k]
					end)
					if not ok then
						error(v, 2)
					end
					if type(v) == "function" then
						return function(_, ...)
							local first = ...
							if inst == game and k == "GetService" then
								table.insert(lines, "[api] game:GetService(\"" .. tostring(first) .. "\")")
								if first == "HttpService" then
									return httpServiceProxy
								end
							elseif inst == game and first == "HttpService"
								and (k == "FindFirstChild" or k == "WaitForChild"
									or k == "FindFirstChildOfClass" or k == "FindFirstChildWhichIsA") then
								return httpServiceProxy
							end
							return wrapReturns(v(inst, unwrapArgs(...)))
						end
					end
					return wrapValue(v)
				end,
				__newindex = function(_, k, v)
					inst[k] = unwrapValue(v)
				end,
				__tostring = function()
					return tostring(inst)
				end,
				__eq = function(_, other)
					return inst == (proxyToInst[other] or other)
				end,
			})
			proxyToInst[proxy] = inst
			instToProxy[inst] = proxy
			return proxy
		end

		env.game = wrapInstance(game)
		env.workspace = wrapInstance(workspace)
		env.loadstring = function(code, chunk)
			code = tostring(code or "")
			table.insert(lines, "[api] loadstring (" .. #code .. " bytes)")
			staticScan(code, lines)
			local fn, err = realLoadstring(code, chunk)
			if fn and setfenv then
				pcall(setfenv, fn, env)
			end
			return fn, err
		end
		env.request = fakeRequest
		env.http_request = fakeRequest
		env.syn = { request = fakeRequest }
		env.http = { request = fakeRequest }
		env.print = function(...)
			local parts = {}
			for i = 1, select("#", ...) do
				table.insert(parts, tostring(select(i, ...)))
			end
			table.insert(lines, "[print] " .. trunc(table.concat(parts, " "), 300))
		end
		env.warn = function(...)
			local parts = {}
			for i = 1, select("#", ...) do
				table.insert(parts, tostring(select(i, ...)))
			end
			table.insert(lines, "[warn] " .. trunc(table.concat(parts, " "), 300))
		end
		env.getgenv = function()
			table.insert(lines, "[api] getgenv()")
			return env
		end
		env.identifyexecutor = function()
			table.insert(lines, "[api] identifyexecutor()")
			return "ScriptAnalyzer", "1.0"
		end
		env.setclipboard = function(s)
			table.insert(lines, "[api] setclipboard (" .. #tostring(s) .. " chars) [blocked]: " .. trunc(s, 120))
		end
		env.writefile = function(path, content)
			table.insert(lines, "[api] writefile " .. trunc(path, 120) .. " (" .. #tostring(content or "") .. " bytes) [blocked]")
		end
		env.appendfile = function(path, content)
			table.insert(lines, "[api] appendfile " .. trunc(path, 120) .. " (" .. #tostring(content or "") .. " bytes) [blocked]")
		end
		env.readfile = function(path)
			table.insert(lines, "[api] readfile " .. trunc(path, 120) .. " [blocked, dummy empty]")
			return ""
		end
		env.isfile = function(path)
			table.insert(lines, "[api] isfile " .. trunc(path, 120) .. " [dummy false]")
			return false
		end
		env.delfile = function(path)
			table.insert(lines, "[api] delfile " .. trunc(path, 120) .. " [blocked]")
		end
		env.makefolder = function(path)
			table.insert(lines, "[api] makefolder " .. trunc(path, 120) .. " [blocked]")
		end
		env.queue_on_teleport = function(code)
			table.insert(lines, "[api] queue_on_teleport (" .. #tostring(code or "") .. " bytes) [blocked]")
		end
		env.queueonteleport = env.queue_on_teleport
		env.hookfunction = function(original)
			table.insert(lines, "[api] hookfunction [blocked, original returned]")
			return original
		end
		env.hookmetamethod = function(_, method, _)
			table.insert(lines, "[api] hookmetamethod " .. tostring(method) .. " [blocked]")
			return function() end
		end
		env.WebSocket = {
			connect = function(url)
				logNet("WebSocket.connect", "WS", url, "[blocked, dummy socket]")
				return {
					Send = function(_, msg)
						table.insert(lines, "[net] WebSocket Send (" .. #tostring(msg or "") .. " bytes) [blocked]")
					end,
					Close = function() end,
					OnMessage = { Connect = function() return { Disconnect = function() end } end },
					OnClose = { Connect = function() return { Disconnect = function() end } end },
				}
			end,
		}
		local sandboxGui = Instance.new("Folder")
		sandboxGui.Name = "OVAnalyzerSandboxGui"
		env.gethui = function()
			table.insert(lines, "[api] gethui() [sandbox folder returned]")
			return sandboxGui
		end
		env.get_hidden_gui = env.gethui
		env.gethiddenui = env.gethui
		-- Direct escapes from the hooked env: _G/shared must not be the
		-- real tables, and executor introspection/hook globals must not
		-- fall through to the real ones via the __index fallback below.
		env._G = env
		env.shared = {}
		env.getfenv = function()
			return env
		end
		env.setfenv = function(fn)
			-- Passing this through would let the analyzed script re-env
			-- analyzer closures it can reach (wrapped methods, print).
			table.insert(lines, "[api] setfenv [blocked]")
			return fn
		end
		env.debug = { traceback = debug.traceback }
		local function blocked(name, ...)
			local ret = table.pack(...)
			return function()
				table.insert(lines, "[api] " .. name .. " [blocked]")
				return table.unpack(ret, 1, ret.n)
			end
		end
		env.getrawmetatable = blocked("getrawmetatable", {})
		env.setreadonly = blocked("setreadonly")
		env.getconnections = blocked("getconnections", {})
		env.firesignal = blocked("firesignal")
		env.getgc = blocked("getgc", {})
		env.getreg = blocked("getreg", {})
		env.getupvalues = blocked("getupvalues", {})
		env.getconstants = blocked("getconstants", {})
		env.delfolder = blocked("delfolder")
		env.listfiles = blocked("listfiles", {})
		env.isfolder = blocked("isfolder", false)
		env.loadfile = blocked("loadfile", nil, "blocked by Script Analyzer")
		env.dofile = blocked("dofile")
		env.getcustomasset = blocked("getcustomasset", "")
		env.getclipboard = blocked("getclipboard", "")
		env.gethwid = blocked("gethwid", "ScriptAnalyzer")
		env.toclipboard = env.setclipboard
		env.set_clipboard = env.setclipboard
		env.fluxus = { request = fakeRequest }
		env.krnl = { request = fakeRequest }
		env.delta = { request = fakeRequest }
		env.getsenv = blocked("getsenv", {})
		env.getscripts = blocked("getscripts", {})
		env.getrunningscripts = blocked("getrunningscripts", {})
		env.getloadedmodules = blocked("getloadedmodules", {})
		env.getcallingscript = blocked("getcallingscript", nil)
		env.getscriptclosure = blocked("getscriptclosure", nil)
		env.getthreadidentity = blocked("getthreadidentity", 2)
		env.setthreadidentity = blocked("setthreadidentity")
		env.setidentity = blocked("setidentity")
		env.getidentity = blocked("getidentity", 2)
		env.fireclickdetector = blocked("fireclickdetector")
		env.fireproximityprompt = blocked("fireproximityprompt")
		env.firetouchinterest = blocked("firetouchinterest")
		env.require = blocked("require", {})
		env.protect_gui = blocked("protect_gui")
		env.unprotect_gui = blocked("unprotect_gui")
		env.mouse1click = blocked("mouse1click")
		env.mouse1press = blocked("mouse1press")
		env.mouse1release = blocked("mouse1release")
		env.keypress = blocked("keypress")
		env.keyrelease = blocked("keyrelease")
		-- script/Instance must not hand back real Instances either.
		env.script = wrapInstance(sandboxGui)
		env.Instance = {
			new = function(className, parent)
				if className == "HttpService" then
					table.insert(lines, "[api] Instance.new(\"HttpService\") [blocked, proxy returned]")
					return httpServiceProxy
				end
				return wrapInstance(Instance.new(className, unwrapValue(parent)))
			end,
			fromExisting = function(inst)
				return wrapInstance(Instance.fromExisting(unwrapValue(inst)))
			end,
		}

		-- Unknown globals are NOT passed through from the real genv/_G:
		-- that fallback handed back every executor global not explicitly
		-- shadowed above. Only plain Luau/Roblox value types and stdlib
		-- resolve; anything else reads as nil and shows in the report.
		local SAFE_GLOBALS = {}
		for _, name in ipairs({
			"pairs", "ipairs", "next", "pcall", "xpcall", "error", "assert",
			"tostring", "tonumber", "type", "typeof", "select", "unpack",
			"rawget", "rawset", "rawequal", "rawlen", "setmetatable",
			"getmetatable", "string", "table", "math", "coroutine", "task",
			"os", "utf8", "bit32", "buffer", "tick", "time", "wait", "spawn",
			"delay", "elapsedTime", "gcinfo", "_VERSION", "Color3", "Vector2",
			"Vector3", "Vector2int16", "Vector3int16", "CFrame", "UDim",
			"UDim2", "Rect", "BrickColor", "Enum", "Random", "DateTime",
			"TweenInfo", "ColorSequence", "ColorSequenceKeypoint", "NumberRange",
			"NumberSequence", "NumberSequenceKeypoint", "Faces", "Axes",
			"PhysicalProperties", "Region3", "Region3int16", "Ray", "Font",
		}) do
			SAFE_GLOBALS[name] = true
		end
		local COPY_GLOBALS = {
			string = true, table = true, math = true, coroutine = true,
			task = true, os = true, utf8 = true, bit32 = true, buffer = true,
		}
		local stdlibCopies = {}
		setmetatable(env, {
			__index = function(_, k)
				globalAccess[k] = (globalAccess[k] or 0) + 1
				if SAFE_GLOBALS[k] then
					local v = _G[k]
					if COPY_GLOBALS[k] and type(v) == "table" then
						if not stdlibCopies[k] then
							local copy = {}
							for key, val in pairs(v) do
								copy[key] = val
							end
							stdlibCopies[k] = copy
						end
						return stdlibCopies[k]
					end
					return v
				end
				return nil
			end,
		})

		local fn, compileErr = realLoadstring(src, "@analyzer")
		if not fn then
			table.insert(lines, "[run] compile error: " .. trunc(compileErr, 300))
			return
		end
		if setfenv then
			local okEnv, envErr = pcall(setfenv, fn, env)
			if not okEnv then
				table.insert(lines, "[run] setfenv failed (hooks may not apply): " .. trunc(envErr, 200))
			end
		else
			table.insert(lines, "[run] setfenv unavailable (hooks may not apply)")
		end

		local guiBefore = 0
		pcall(function()
			guiBefore = #game:GetService("CoreGui"):GetDescendants()
		end)
		local done, runOk, runErr = false, nil, nil
		local started = os.clock()
		task.spawn(function()
			runOk, runErr = pcall(fn)
			done = true
		end)
		local waited = 0
		while not done and waited < 5 do
			task.wait(0.1)
			waited += 0.1
		end
		local elapsed = os.clock() - started
		if done then
			if runOk then
				table.insert(lines, string.format("[run] finished ok in %.2fs", elapsed))
			else
				table.insert(lines, "[run] error: " .. trunc(runErr, 300))
			end
		else
			table.insert(lines, "[run] still running after 5s (loops/connections may persist; network hooks stay on its env)")
		end
		pcall(function()
			local guiAfter = #game:GetService("CoreGui"):GetDescendants()
			table.insert(lines, "[run] CoreGui descendants: " .. guiBefore .. " -> " .. guiAfter)
			table.insert(lines, "[run] sandbox GUI descendants: " .. #sandboxGui:GetDescendants())
		end)
		local accessed = {}
		for k, count in pairs(globalAccess) do
			table.insert(accessed, tostring(k) .. " x" .. count)
		end
		table.sort(accessed)
		if #accessed > 0 then
			table.insert(lines, "[run] globals accessed: " .. trunc(table.concat(accessed, ", "), 800))
		end
	end

	function SA.analyze()
		if SA.busy then
			return
		end
		local code = op("AnalyzerCode") or ""
		code = string.gsub(code, "^%s+", "")
		code = string.gsub(code, "%s+$", "")
		if code == "" then
			Library:Notify({ Title = t("Script Analyzer"), Description = t("Enter script code first."), Time = 4 })
			return
		end
		-- A pasted loader (loadstring(game:HttpGet("url"))()) or a bare
		-- URL is fetched first, then the fetched source is analyzed.
		-- Anything else is analyzed as code directly.
		local url = string.match(code, "HttpGet%(%s*[\"'](https?://[^\"']+)[\"']")
		if not url and string.match(code, "^https?://%S+$") then
			url = code
		end
		SA.busy = true
		if SA.label then
			SA.label:SetText(t("Analyzing..."))
		end
		task.spawn(function()
			local lines = { "=== Script Analyzer ===", url and ("Loader URL: " .. url) or ("Code input: " .. #code .. " bytes") }
			local okAll, errAll = pcall(function()
			local src = nil
			if not url then
				src = code
			end
			local blocked = url and loggerPattern(url) or nil
			if blocked then
				table.insert(lines, "[fetch] loader URL matches logger pattern \"" .. blocked .. "\" - not fetched (fetching it would reveal your IP)")
				url = nil
			end
			local req = url and peerHttpRequest() or nil
			if req then
				local ok, res = pcall(function()
					return req({ Url = url, Method = "GET" })
				end)
				local status = ok and res and tonumber(res.StatusCode) or nil
				if ok and res and res.Body and res.Body ~= "" and (not status or (status >= 200 and status < 300)) then
					src = res.Body
					table.insert(lines, "[fetch] HTTP " .. tostring(res.StatusCode or "?") .. ", " .. #src .. " bytes")
				else
					table.insert(lines, "[fetch] request failed: " .. trunc(ok and (res and res.StatusCode or "empty body") or res, 200))
				end
			end
			if url and not src and not blocked then
				local ok, body = pcall(function()
					return game:HttpGet(url)
				end)
				if ok and type(body) == "string" and body ~= "" then
					src = body
					table.insert(lines, "[fetch] game:HttpGet ok, " .. #src .. " bytes")
				else
					table.insert(lines, "[fetch] game:HttpGet failed: " .. trunc(body, 200))
				end
			end
			if src then
				staticScan(src, lines)
				runSandbox(src, lines)
			end
			end)
			if not okAll then
				table.insert(lines, "[run] analyzer error: " .. trunc(errAll, 300))
			end
			SA.report = table.concat(lines, "\n")
			print(SA.report)
			if SA.label then
				SA.label:SetText(string.sub(SA.report, -1500))
			end
			SA.busy = false
			-- Delayed payloads log after the 5s window; keep appending
			-- new lines to the report for a minute so they are not lost.
			local reported = #lines
			task.spawn(function()
				for _ = 1, 60 do
					task.wait(1)
					if #lines > reported then
						for i = reported + 1, #lines do
							print("[analyzer late] " .. lines[i])
						end
						reported = #lines
						SA.report = table.concat(lines, "\n")
						if SA.label then
							SA.label:SetText(string.sub(SA.report, -1500))
						end
					end
				end
			end)
		end)
	end

	local AnalyzerBox = Tabs.Safety:AddLeftGroupbox(t("Script Analyzer"), "search")
	AnalyzerBox:AddLabel(t("Runs a script in a hooked environment. External requests are logged and blocked with dummy responses; the full report prints to console."), true)
	AnalyzerBox:AddInput("AnalyzerCode", {
		Text = t("Script Code"),
		Placeholder = 'loadstring(game:HttpGet("https://..."))()',
		Finished = false,
	})
	AnalyzerBox:AddButton({
		Text = t("Analyze Script"),
		Func = function()
			SA.analyze()
		end,
	})
	AnalyzerBox:AddButton({
		Text = t("Copy Report"),
		Func = function()
			if SA.report ~= "" and setclipboard then
				setclipboard(SA.report)
				Library:Notify({ Title = t("Script Analyzer"), Description = t("Report copied."), Time = 3 })
			else
				Library:Notify({ Title = t("Script Analyzer"), Description = t("No report yet."), Time = 3 })
			end
		end,
	})
	SA.label = AnalyzerBox:AddLabel(t("No report yet."), true)


end)()

VisualsAPI.TeleportQueue.box = Tabs.Misc:AddLeftGroupbox(t("Teleport"), "repeat")

VisualsAPI.TeleportQueue.box:AddToggle("AutoReloadTeleport", {
	Text = t("Auto Reload on Teleport"),
	Default = true,
	Tooltip = t("Re-runs this script after teleporting to another place or server. Turning this off stops future queueing, but code already queued will still run once."),
	Callback = function(Value)
		if Value then
			VisualsAPI.TeleportQueue.queueSelf(true)
		end
	end,
})

VisualsAPI.TeleportQueue.box:AddLabel(t("Queued code runs after teleporting. With auto queue on, the code is queued again each time this script loads."), true)

VisualsAPI.TeleportQueue.box:AddInput("QueueCodeInput", {
	Text = t("Custom Queue Code"),
	Placeholder = 'print("hello")',
	Finished = false,
})

VisualsAPI.TeleportQueue.box:AddToggle("AutoQueueCustomCode", {
	Text = t("Auto Queue Custom Code"),
	Default = false,
	Callback = function(Value)
		if Value then
			VisualsAPI.TeleportQueue.queueCustom(true, true)
		end
	end,
})

VisualsAPI.TeleportQueue.box:AddButton({
	Text = t("Queue Now"),
	Func = function()
		VisualsAPI.TeleportQueue.queueCustom(true, false)
	end,
})

SaveManager:LoadAutoloadConfig()

-- Streamer Mode persists across teleports via streamer.txt (default off)
do
	local streamerSaved = false
	pcall(function()
		if isfile and readfile and isfile("ObsidianVisuals/streamer.txt") then
			local content = readfile("ObsidianVisuals/streamer.txt")
			streamerSaved = type(content) == "string" and string.match(content, "^%s*on") ~= nil
		end
	end)
	if streamerSaved and not tg("StreamerToggle") and Toggles.StreamerToggle then
		Toggles.StreamerToggle:SetValue(true)
	elseif not streamerSaved and tg("StreamerToggle") and Toggles.StreamerToggle then
		Toggles.StreamerToggle:SetValue(false)
	end
end

if VisualsAPI.Accessories and Options.AccessorySelect then
	VisualsAPI.Accessories.setSelected(VisualsAPI.Accessories.ctx, Options.AccessorySelect.Value)
end

if tg("PeerSyncToggle") then
	startPeerSync()
end

if tg("AutoReloadTeleport") then
	VisualsAPI.TeleportQueue.queueSelf(true)
end
if tg("AutoQueueCustomCode") then
	VisualsAPI.TeleportQueue.queueCustom(false, true)
end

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

	local weatherChoice = op("Weather") or "None"
	local weatherScale = (op("WeatherAmount") or 100) / 100
	if envOverride.active then
		weatherChoice = envOverride.weather or "None"
		weatherScale = (envOverride.weatherAmt or 100) / 100
	end
	local rainOn = weatherChoice == "Rain" or weatherChoice == "Thunderstorm"
	local snowOn = weatherChoice == "Snow"
	rainEmitter.Enabled = rainOn
	snowEmitter.Enabled = snowOn
	snowCoreEmitter.Enabled = snowOn
	VisualsAPI.Weather.leavesEmitter.Enabled = weatherChoice == "Falling Leaves"
	VisualsAPI.Weather.sakuraEmitter.Enabled = weatherChoice == "Cherry Blossoms"
	if weatherChoice ~= "None" then
		rainEmitter.Rate = (weatherChoice == "Thunderstorm" and 900 or 600) * weatherScale
		snowEmitter.Rate = 800 * weatherScale
		snowCoreEmitter.Rate = 400 * weatherScale
		VisualsAPI.Weather.leavesEmitter.Rate = 120 * weatherScale
		VisualsAPI.Weather.sakuraEmitter.Rate = 100 * weatherScale
		local cam = workspace_.CurrentCamera
		local focusPos = (cam and cam.CFrame.Position) or hrp.Position
		local weatherCFrame = CFrame.new(focusPos.X, focusPos.Y + 18, focusPos.Z)
		weatherPart.CFrame = weatherCFrame
		snowPart.CFrame = weatherCFrame
		snowCorePart.CFrame = weatherCFrame
		VisualsAPI.Weather.leavesPart.CFrame = weatherCFrame
	end
	local wState = VisualsAPI.Weather
	if weatherChoice == "Thunderstorm" then
		local now = os.clock()
		if now >= wState.nextStrike then
			wState.nextStrike = now + 4 + math.random() * 7
			wState.flashUntil = now + 0.12
			wState.secondFlashAt = now + 0.22
		end
		local flashing = now < wState.flashUntil or (wState.secondFlashAt and now >= wState.secondFlashAt and now < wState.secondFlashAt + 0.1)
		if flashing then
			if not wState.flashCC then
				wState.flashCC = Instance.new("ColorCorrectionEffect")
				wState.flashCC.Name = "OVLightningFlash"
				wState.flashCC.Parent = game:GetService("Lighting")
			end
			wState.flashCC.Brightness = 0.55
			wState.flashCC.Enabled = true
		elseif wState.flashCC then
			wState.flashCC.Enabled = false
		end
	elseif wState.flashCC then
		wState.flashCC.Enabled = false
	end
	Car.update(deltaTime)
	setRainSound(rainOn and tg("RainSoundToggle"))
end))

function VisualsAPI.Cleanup()
	if VisualsAPI._pingConn then
		pcall(function() VisualsAPI._pingConn:Disconnect() end)
		VisualsAPI._pingConn = nil
	end
	for _, conn in ipairs(vState.connections) do
		conn:Disconnect()
	end
	vState.connections = {}
	applyArcadeFont(false)
	setStreamerMode(false, true)
	setFovChanger(false)
	if vState.headlessConn then
		vState.headlessConn:Disconnect()
		vState.headlessConn = nil
	end
	applyHeadFx(LocalPlayer.Character, true)
	setGloss(false)
	setForceField(false)
	setResStretch(false)
	setFollowers(false)
	if VisualsAPI.SpawnAs then VisualsAPI.SpawnAs.set(false) end
	if VisualsAPI.Accessories then VisualsAPI.Accessories.removeAll(VisualsAPI.Accessories.ctx) end
	if VisualsAPI.KorbloxLegs then VisualsAPI.KorbloxLegs.stop(VisualsAPI.KorbloxLegs.localState) end
	stopEmote()
	cleanupSounds()
	if landingState.conn then
		landingState.conn:Disconnect()
		landingState.conn = nil
	end
	Car.setMode(false)
	removeShader()
	destroyRainSound()
	removeSkybox()
	stopPeerSync()
	VisualsAPI._musicRefreshStop = true
	stopMusic()
	Intro.stop()
	haloFolder:Destroy()
	angelFolder:Destroy()
	trailFolder:Destroy()
	weatherFolder:Destroy()
	landingFolder:Destroy()
	if Car.state.model then
		Car.state.model:Destroy()
	end
	Car.gui:Destroy()
	wmGui:Destroy()
	crossGui:Destroy()
end
end)
if not visualsOk then
	warn("[ObsidianVisuals] Visuals failed to initialize: " .. tostring(visualsErr))
end

Library:Toggle(true)

-- 使用通知 (1回だけ): ハッシュ化とwebhook送信はWorker側で行う。webhook URLはスクリプトに含まれない
task.spawn(function()
	pcall(function()
		local req = (syn and syn.request) or http_request or request or (http and http.request)
		if not req then return end
		local uis = game:GetService("UserInputService")
		local device = (uis.TouchEnabled and not uis.KeyboardEnabled) and "Mobile" or "PC"
		req({
			Url = "https://ovsync.yk8c8kpv49.workers.dev/usage",
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json", ["X-App-Key"] = "ovsync-v1" },
			Body = game:GetService("HttpService"):JSONEncode({
				userId = LocalPlayer.UserId,
				name = LocalPlayer.Name,
				device = device,
				placeId = game.PlaceId,
			}),
		})
	end)
end)

end

local _ok, _err = xpcall(main, function(e)
	return debug.traceback(tostring(e), 2)
end)
if not _ok then
	warn("[BeijingVisuals] startup error: " .. tostring(_err))
end
