-- Preview features without UI, for RailUI. Place after `local rail = RailUI.new(...)` and before `rail:LoadAutoConfig()`.

local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local HttpService = game:GetService("HttpService")
local LogService = game:GetService("LogService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

local function reqFn()
    if type(request) == "function" then return request end
    if type(http_request) == "function" then return http_request end
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    return nil
end

local function notifyP(title, content, kind)
    rail:Notify({ Title = title, Content = content, Type = kind or "info", Duration = 4 })
end

--// hide all players ------------------------------------------------------------
local hideOn = false
local charConns = {}

local function applyPart(d, hidden)
    if d:IsA("BasePart") then
        if d.Name == "HumanoidRootPart" or d.Name == "CollisionPart" or d.Name == "RootPart" then
            d.Transparency = 1
        else
            d.Transparency = hidden and 1 or 0
        end
    elseif d:IsA("Decal") then
        d.Transparency = hidden and 1 or 0
    elseif d:IsA("Accessory") then
        local h = d:FindFirstChild("Handle")
        if h and h:IsA("BasePart") then applyPart(h, hidden) end
    elseif d:IsA("BillboardGui") or d:IsA("SurfaceGui") then
        d.Enabled = not hidden
    end
end

local function applyChar(char)
    if not char then return end
    for _, d in ipairs(char:GetDescendants()) do applyPart(d, hideOn) end
end

local function watchChar(player, char)
    if player == LocalPlayer then return end
    task.defer(function() applyChar(char) end)
    if charConns[char] then charConns[char]:Disconnect() end
    charConns[char] = char.DescendantAdded:Connect(function(d)
        if hideOn then task.defer(function() applyPart(d, true) end) end
    end)
end

local function hookPlayer(p)
    if p == LocalPlayer then return end
    p.CharacterAdded:Connect(function(c) watchChar(p, c) end)
    p.CharacterRemoving:Connect(function(c)
        if charConns[c] then
            charConns[c]:Disconnect()
            charConns[c] = nil
        end
    end)
    if p.Character then watchChar(p, p.Character) end
end

for _, p in ipairs(Players:GetPlayers()) do hookPlayer(p) end
Players.PlayerAdded:Connect(hookPlayer)

rail:AddFeature({
    Id = "hideplayers", Name = "Hide players", Category = "Tools", Tags = { "hide", "players" }, Type = "toggle",
    Callback = function(on)
        hideOn = on
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then applyChar(p.Character) end
        end
    end,
})

--// anti-afk --------------------------------------------------------------------
local afkConn
rail:AddFeature({
    Id = "antiafk", Name = "Anti-AFK", Category = "Tools", Tags = { "afk" }, Type = "toggle",
    Callback = function(on)
        if afkConn then afkConn:Disconnect() afkConn = nil end
        if on then
            afkConn = LocalPlayer.Idled:Connect(function()
                VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)
        end
    end,
})

--// christmas tap song + music --------------------------------------------------
local SONGS = {
    ["Jingle Bells"] = {
        BaseSpeed = 0.89,
        Notes = {
            {4, 0.25}, {4, 0.25}, {4, 0.50}, {4, 0.25}, {4, 0.25}, {4, 0.50},
            {4, 0.25}, {7, 0.25}, {0, 0.35}, {2, 0.15}, {4, 0.85},
            {5, 0.25}, {5, 0.25}, {5, 0.35}, {5, 0.15},
            {5, 0.25}, {4, 0.25}, {4, 0.25}, {4, 0.13}, {4, 0.13},
            {4, 0.25}, {2, 0.25}, {2, 0.25}, {4, 0.25}, {2, 0.48}, {7, 0.48},
            {4, 0.25}, {4, 0.25}, {4, 0.50}, {4, 0.25}, {4, 0.25}, {4, 0.50},
            {4, 0.25}, {7, 0.25}, {0, 0.35}, {2, 0.15}, {4, 0.85},
            {5, 0.25}, {5, 0.25}, {5, 0.35}, {5, 0.15},
            {5, 0.25}, {4, 0.25}, {4, 0.25}, {4, 0.13}, {4, 0.13},
            {7, 0.25}, {7, 0.25}, {5, 0.25}, {2, 0.25}, {0, 0.90},
        },
    },
    ["We Wish You a Merry Christmas"] = {
        BaseSpeed = 0.89,
        Notes = {
            {0, 0.35}, {5, 0.35}, {5, 0.18}, {7, 0.18}, {5, 0.18}, {4, 0.18}, {2, 0.35}, {2, 0.35},
            {2, 0.35}, {7, 0.35}, {7, 0.18}, {9, 0.18}, {7, 0.18}, {5, 0.18}, {4, 0.35}, {0, 0.35},
            {0, 0.35}, {9, 0.35}, {9, 0.18}, {10, 0.18}, {9, 0.18}, {7, 0.18}, {5, 0.35}, {2, 0.35},
            {0, 0.18}, {0, 0.18}, {2, 0.35}, {7, 0.35}, {4, 0.35}, {5, 0.70},
        },
    },
}
local SONG_NAMES = { "Jingle Bells", "We Wish You a Merry Christmas" }
local NOTE_ID = "rbxassetid://4590662766"
local MUSIC_ID = "rbxassetid://1839945406"

local music = Instance.new("Sound")
music.Name = "RailXmasMusic"
music.SoundId = MUSIC_ID
music.Looped = true
music.Volume = 0.10
music.Parent = SoundService

local notePool, poolIdx, tapVol = {}, 1, 0.45
for i = 1, 4 do
    local s = Instance.new("Sound")
    s.SoundId = NOTE_ID
    s.Parent = SoundService
    notePool[i] = s
end

local function playNote(semi, base)
    local s = notePool[poolIdx]
    poolIdx = poolIdx % #notePool + 1
    s:Stop()
    s.PlaybackSpeed = math.clamp((base or 0.89) * 2 ^ ((semi or 0) / 12), 0.25, 4)
    s.Volume = math.clamp(tapVol * 0.85, 0, 1)
    s:Play()
end

local songName, noteIdx, previewing = "Jingle Bells", 1, false

local function nextNote()
    local song = SONGS[songName]
    local n = song.Notes[noteIdx]
    playNote(n[1], song.BaseSpeed)
    noteIdx = noteIdx % #song.Notes + 1
end

local function previewSong()
    if previewing then previewing = false return end
    previewing = true
    task.spawn(function()
        local song = SONGS[songName]
        for _, n in ipairs(song.Notes) do
            if not previewing then break end
            playNote(n[1], song.BaseSpeed)
            task.wait(n[2])
        end
        previewing = false
    end)
end

local xmas = rail:AddFeature({
    Id = "xmas", Name = "Christmas song", Category = "Fun", Tags = { "christmas", "music", "sound" }, Type = "page",
    Description = "Tap notes and background music. Nothing plays until you press something.",
})
xmas:AddToggle({ Name = "Background music", Default = false, Callback = function(on)
    if on then music:Play() else music:Pause() end
end })
xmas:AddSlider({ Name = "Music volume", Min = 0, Max = 100, Step = 1, Default = 10, Suffix = "%",
    Callback = function(v) music.Volume = v / 100 end })
xmas:AddSlider({ Name = "Tap volume", Min = 0, Max = 100, Step = 1, Default = 45, Suffix = "%",
    Callback = function(v) tapVol = v / 100 end })
xmas:AddDropdown({ Name = "Song", Options = SONG_NAMES, Default = "Jingle Bells", Callback = function(v)
    songName, noteIdx, previewing = v, 1, false
end })
xmas:AddButton({ Name = "Play next note", ButtonText = "TAP", Callback = nextNote })
xmas:AddButton({ Name = "Preview full song (press again to stop)", ButtonText = "PLAY", Callback = previewSong })
xmas:AddButton({ Name = "Reset song to start", ButtonText = "RESET", Callback = function()
    noteIdx, previewing = 1, false
end })

--// frost ad as a monitor ----------------------------------------------------------
local FROST_BASE = "https://raw.githubusercontent.com/robloxbutscripted-blip/w/refs/heads/Ads-png/"
local FROST_SLIDES = {
    { File = "frost-ad.png",      Title = "Frost: cold start. Clean run." },
    { File = "frost-slide-1.png", Title = "Legacy UI: Home" },
    { File = "frost-slide-2.png", Title = "Legacy UI: Editor" },
    { File = "frost-slide-3.png", Title = "In-built script hub" },
    { File = "frost-slide-4.png", Title = "New UI: Bright mode" },
    { File = "frost-slide-5.png", Title = "New UI: Dark mode" },
    { File = "frost-slide-6.png", Title = "Appearance settings" },
    { File = "frost-slide-7.png", Title = "In-built music player" },
}
local function slideUrl(i) return FROST_BASE .. FROST_SLIDES[i].File .. "?cb=v2" end
local slideIdx = 1

rail:AddFeature({
    Id = "frostad", Name = "Frost ad", Category = "Fun", Tags = { "frost", "ad" }, Type = "toggle",
    Description = "Shows the Frost slides in a monitor next to this toggle.",
})
local frostMon = rail:AddMonitor({
    Id = "frost", Name = "Frost", Feature = "frostad",
    Image = slideUrl(1), Size = Vector2.new(360, 203), Fit = "Fit",
})

local function showSlide(i)
    slideIdx = (i - 1) % #FROST_SLIDES + 1
    frostMon:SetImage(slideUrl(slideIdx))
    frostMon:SetTitle(FROST_SLIDES[slideIdx].Title)
end

local frostFeat = rail:GetFeature("frostad")
frostFeat:AddButton({ Name = "Next slide", ButtonText = "NEXT", Callback = function() showSlide(slideIdx + 1) end })
frostFeat:AddButton({ Name = "Previous slide", ButtonText = "PREV", Callback = function() showSlide(slideIdx - 1) end })
frostFeat:AddButton({ Name = "Reload current slide", ButtonText = "RELOAD", Callback = function() frostMon:Reload() end })

--// analytics + returning-user memory -------------------------------------------------
local WEBHOOK_URL = "https://discord.com/api/webhooks/1583494192007745699/KfDa5B9QJDwir_y_21wfVdiFEIrI7I3yOYtdz5JemTKRwGPekOmDqdLk0qeyJAKoSvl0" -- leave "" to disable; a proxy is safer
local SEEN_FILE = "executor_tester_seen_users.json"
local AD_VER = "v1"

local function readSeen()
    local ok, raw = pcall(function()
        return isfile(SEEN_FILE) and readfile(SEEN_FILE) or nil
    end)
    if ok and type(raw) == "string" and #raw > 1 then
        local okD, data = pcall(HttpService.JSONDecode, HttpService, raw)
        if okD and type(data) == "table" then return data end
    end
    return {}
end

local function sendHook(event, returning)
    if WEBHOOK_URL == "" then return end
    local req = reqFn()
    if not req then return end
    task.spawn(function()
        pcall(req, {
            Url = WEBHOOK_URL, Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({
                username = "Executor Tester Analytics",
                embeds = {{
                    title = "Event: " .. event, color = 0x5865F2,
                    fields = {
                        { name = "Player", value = LocalPlayer.Name, inline = true },
                        { name = "User ID", value = tostring(LocalPlayer.UserId), inline = true },
                        { name = "Returning", value = returning and "Yes" or "No", inline = true },
                        { name = "Ad version", value = AD_VER, inline = true },
                    },
                    timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
                }},
            }),
        })
    end)
end

do
    local seen = readSeen()
    local key = tostring(LocalPlayer.UserId)
    local rec = seen[key]
    if type(rec) == "table" and rec.adVersion == AD_VER then
        sendHook("returning_open", true)
        notifyP("Welcome back", "Frost ad is under Fun, toggle it to view", "info")
    else
        sendHook("new_user", false)
        notifyP("Welcome", "Frost ad is under Fun, toggle it to view", "success")
        seen[key] = { adVersion = AD_VER, seenAt = os.date("!%Y-%m-%dT%H:%M:%SZ") }
        pcall(writefile, SEEN_FILE, HttpService:JSONEncode(seen))
    end
end

--// identity scan (replaces the half-wired one) -----------------------------------
rail:AddFeature({
    Id = "identity", Name = "Identity scan", Category = "Info", Tags = { "identity", "level" }, Type = "page",
    Description = "Reads your thread identity from the console output of the Identity test.",
})
local idFeat = rail:GetFeature("identity")
local levelPara = idFeat:AddParagraph("Detected level", "Click scan to check...")
idFeat:AddButton({ Name = "Scan real level", ButtonText = "SCAN", Callback = function()
    levelPara:SetText("Scanning...")
    local conn
    conn = LogService.MessageOut:Connect(function(msg)
        local lvl = msg:match("identity%s+is%s+(%d+)") or msg:match("is%s+(%d+)")
        if lvl then
            levelPara:SetText("Level " .. lvl)
            if conn then conn:Disconnect() conn = nil end
        end
    end)
    task.delay(2, function()
        if conn then
            conn:Disconnect()
            conn = nil
            levelPara:SetText("Unknown (no identity line caught)")
        end
    end)
    pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/InfernusScripts/Executor-Tests/main/Identity/Test.lua", true))()
    end)
end })

rail:OnUnload(function()
    if afkConn then afkConn:Disconnect() end
    for _, c in pairs(charConns) do c:Disconnect() end
    music:Destroy()
    for _, s in ipairs(notePool) do s:Destroy() end
end)
