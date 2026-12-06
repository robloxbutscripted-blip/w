local module = loadstring(
    game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua")
)()
local SaveManager = loadstring(
    game:HttpGet(
        "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"
    )
)()
local InterfaceManager = loadstring(
    game:HttpGet(
        "https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"
    )
)()
local TeleportService = game:GetService("TeleportService")
local LogService = game:GetService("LogService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")
local VirtualInputManager = nil
pcall(function()
    VirtualInputManager = game:GetService("VirtualInputManager")
end)

local str = "Universal SSI"
local flag = true
local str1 = "wUNC V1.2"
local flag1 = false
local flag2 = false
local pauseConsoleCapture = false
local connection
local tbl = {}
local tbl1 = {}
local lastEnvSnapshot = "No environment snapshot taken yet."
local lastQoTReport = "No QueueOnTeleport speed test run yet."
local QOT_RESULT_FILE = "qot_speed_result.txt"

local testedApiListText = table.concat({
    "Tested APIs (14):",
    "- Environment: getgenv, getrenv, checkcaller",
    "- Closures & Metatables: getrawmetatable, setreadonly, hookmetamethod, hookfunction, newcclosure",
    "- Network & Filesystem: request, writefile, readfile, isfile, getcustomasset",
    "- World / Gameplay: fireproximityprompt"
}, "\n")

local tbl2 = {
    Title = "Executor Tester | v2.8",
    SubTitle = "by tj_t33j4y",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 520),
    Acrylic = false,
    Theme = "Darker",
    MinimizeKey = Enum.KeyCode.LeftControl
}

local Window = module:CreateWindow(tbl2)

local Tabs = {
    UNC = Window:AddTab({Title = "UNC Test", Icon = "shield"}),
    sUNC = Window:AddTab({Title = "sUNC Test", Icon = "check-circle"}),
    eUNC = Window:AddTab({Title = "eUNC Test", Icon = "bolt"}),
    ThoroughTest = Window:AddTab({Title = "ThoroughTest", Icon = "lock"}),
    EnvSnapshot = Window:AddTab({Title = "Env Snapshot", Icon = "cpu"}),
    rUNC = Window:AddTab({Title = "rUNC Test", Icon = "shield-check"}),
    cUNC = Window:AddTab({Title = "cUNC Test", Icon = "component"}),
    debUNC = Window:AddTab({Title = "debUNC Test", Icon = "layers"}),
    wUNC = Window:AddTab({Title = "wUNC Test", Icon = "code"}),
    func = Window:AddTab({Title = "fUNC Test", Icon = "box"}),
    IFert = Window:AddTab({Title = "IFert Test", Icon = "activity"}),
    Decompiler = Window:AddTab({Title = "Decompiler/SaveInstance Test", Icon = "save"}),
    Vuln = Window:AddTab({Title = "Vulnerability Test", Icon = "lock"}),
    Myriad = Window:AddTab({Title = "Myriad Test", Icon = "fingerprint"}),
    Hook = Window:AddTab({Title = "HookFunction Test", Icon = "anchor"}),
    CallbackValue = Window:AddTab({Title = "GetCallbackValue Test", Icon = "database"}),
    BadTP = Window:AddTab({Title = "BadTPHandling Test", Icon = "wind"}),
    Hop = Window:AddTab({Title = "Server Hop Test", Icon = "refresh-cw"}),
    QueueTP = Window:AddTab({Title = "QueueTP Speed", Icon = "clock"}),
    Level = Window:AddTab({Title = "Level Test", Icon = "terminal"}),
    Console = Window:AddTab({Title = "Console", Icon = "code"}),
    Updates = Window:AddTab({Title = "Updates", Icon = "list"}),
    Issues = Window:AddTab({Title = "Known Issues", Icon = "alert-circle"}),
    Info = Window:AddTab({Title = "Information", Icon = "info"}),
    Other = Window:AddTab({Title = "Other", Icon = "more-horizontal"}),
    Settings = Window:AddTab({Title = "Settings", Icon = "settings"})
}

-- Ensure eUNC Test displays a lightning bolt icon even if Lucide name isn't bundled
local function createFullSizeBoltOutline(parent, strokeThickness)
    local thickness = strokeThickness or 1.4
    local strokeColor = Color3.fromRGB(240, 240, 240)

    for _, name in ipairs({ "eUNCHollowBolt", "eUNCMinimalBolt", "eUNCFullBolt", "eUNCBoltBadge" }) do
        local existing = parent:FindFirstChild(name)
        if existing then
            existing:Destroy()
        end
    end

    local holder = Instance.new("Frame")
    holder.Name = "eUNCFullBolt"
    holder.AnchorPoint = Vector2.new(0.5, 0.5)
    holder.Position = UDim2.fromScale(0.5, 0.5)
    holder.Size = UDim2.fromScale(0.7, 0.7)
    holder.BackgroundTransparency = 1
    holder.BorderSizePixel = 0
    holder.ZIndex = (parent.ZIndex or 1) + 2
    holder.Parent = parent

    -- Hollow bolt outline (no fill inside)
    local pts = {
        Vector2.new(0.60, 0.08), -- top tip
        Vector2.new(0.22, 0.53), -- upper-left outer
        Vector2.new(0.46, 0.53), -- inner step left
        Vector2.new(0.36, 0.92), -- bottom tip
        Vector2.new(0.78, 0.45), -- lower-right outer
        Vector2.new(0.54, 0.45), -- inner step right
    }

    local lines = {}
    for i = 1, #pts do
        local line = Instance.new("Frame")
        line.AnchorPoint = Vector2.new(0.5, 0.5)
        line.BackgroundColor3 = strokeColor
        line.BackgroundTransparency = 0
        line.BorderSizePixel = 0
        line.ZIndex = holder.ZIndex
        line.Parent = holder
        table.insert(lines, line)
    end

    local function updateSegments()
        local w = holder.AbsoluteSize.X
        local h = holder.AbsoluteSize.Y
        if w <= 0 or h <= 0 then
            return
        end

        for i = 1, #pts do
            local p1 = pts[i]
            local p2 = pts[(i % #pts) + 1]
            local line = lines[i]

            local x1, y1 = p1.X * w, p1.Y * h
            local x2, y2 = p2.X * w, p2.Y * h
            local dx, dy = x2 - x1, y2 - y1
            local dist = math.sqrt(dx * dx + dy * dy)
            local deg = math.deg(math.atan2(dy, dx))

            line.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
            line.Size = UDim2.fromOffset(math.max(1, dist + thickness * 0.4), thickness)
            line.Rotation = deg
        end
    end

    holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateSegments)
    task.defer(updateSegments)

    return holder
end

local function applyEUNCBoltIcon()
    if not Window or not Window.TabHolder then
        return
    end

    for _, child in ipairs(Window.TabHolder:GetDescendants()) do
        if child:IsA("TextButton") then
            local titleLabel = child:FindFirstChild("Title", true) or child:FindFirstChildOfClass("TextLabel")
            if titleLabel and titleLabel:IsA("TextLabel") and titleLabel.Text == "eUNC Test" then
                local iconLabel = child:FindFirstChild("Icon", true) or child:FindFirstChildOfClass("ImageLabel")
                if iconLabel and iconLabel:IsA("ImageLabel") then
                    iconLabel.Image = ""
                    iconLabel.ImageTransparency = 1

                    createFullSizeBoltOutline(iconLabel, 1.4)

                    if not iconLabel:GetAttribute("eUNCBoltWatched") then
                        iconLabel:SetAttribute("eUNCBoltWatched", true)
                        iconLabel:GetPropertyChangedSignal("Image"):Connect(function()
                            if iconLabel.Image ~= "" then
                                iconLabel.Image = ""
                                iconLabel.ImageTransparency = 1
                            end
                        end)
                    end
                end
                break
            end
        end
    end
end

task.defer(applyEUNCBoltIcon)
task.delay(0.5, applyEUNCBoltIcon)

-- Replace the ThoroughTest tab icon with large white bold "tt" text
for _, child in ipairs(Window.TabHolder:GetChildren()) do
    if child:IsA("TextButton") then
        local titleLabel = child:FindFirstChildOfClass("TextLabel")
        local iconLabel = child:FindFirstChildOfClass("ImageLabel")
        if titleLabel and titleLabel.Text == "ThoroughTest" and iconLabel then
            iconLabel.Image = ""
            iconLabel.ImageTransparency = 1
            for _, oldBadge in ipairs(iconLabel:GetChildren()) do
                if oldBadge:IsA("TextLabel") and oldBadge.Name == "ThoroughTestBadge" then
                    oldBadge:Destroy()
                end
            end

            local ttBadge = Instance.new("TextLabel")
            ttBadge.Name = "ThoroughTestBadge"
            ttBadge.Size = UDim2.fromScale(1, 1)
            ttBadge.BackgroundTransparency = 1
            ttBadge.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
            ttBadge.TextSize = 16
            ttBadge.TextColor3 = Color3.fromRGB(240, 240, 240)
            ttBadge.TextXAlignment = Enum.TextXAlignment.Center
            ttBadge.TextYAlignment = Enum.TextYAlignment.Center
            ttBadge.Text = "tt"
            ttBadge.Parent = iconLabel
            break
        end
    end
end

-- Replace the Env Snapshot tab icon with bold "ES" text
for _, child in ipairs(Window.TabHolder:GetChildren()) do
    if child:IsA("TextButton") then
        local titleLabel = child:FindFirstChildOfClass("TextLabel")
        local iconLabel = child:FindFirstChildOfClass("ImageLabel")
        if titleLabel and titleLabel.Text == "Env Snapshot" and iconLabel then
            iconLabel.Image = ""
            iconLabel.ImageTransparency = 1
            for _, oldBadge in ipairs(iconLabel:GetChildren()) do
                if oldBadge:IsA("TextLabel") and oldBadge.Name == "EnvSnapshotBadge" then
                    oldBadge:Destroy()
                end
            end

            local esBadge = Instance.new("TextLabel")
            esBadge.Name = "EnvSnapshotBadge"
            esBadge.Size = UDim2.fromScale(1, 1)
            esBadge.BackgroundTransparency = 1
            esBadge.FontFace = Font.new(
                "rbxasset://fonts/families/GothamSSm.json",
                Enum.FontWeight.Bold,
                Enum.FontStyle.Normal
            )
            esBadge.TextSize = 11
            esBadge.TextColor3 = Color3.fromRGB(240, 240, 240)
            esBadge.TextXAlignment = Enum.TextXAlignment.Center
            esBadge.TextYAlignment = Enum.TextYAlignment.Center
            esBadge.Text = "ES"
            esBadge.Parent = iconLabel
            break
        end
    end
end

local function func(arg1)
    if pauseConsoleCapture then
        return
    end
    Tabs.Console:AddParagraph({Title = "[" .. os.date("%H:%M:%S") .. "]", Content = tostring(arg1)})
end

local function func1(arg1, arg2, arg3)
    module:Notify({Title = arg1, Content = arg2, Duration = arg3 or 3})
end

local function sendRobloxNotification(title, text, duration)
    local notifTitle = tostring(title or "QueueTP Speed Result")
    local notifText = tostring(text or "")
    local notifDuration = tonumber(duration) or 6

    task.spawn(function()
        for _ = 1, 20 do
            local ok = pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = notifTitle,
                    Text = notifText,
                    Duration = notifDuration
                })
            end)
            if ok then
                break
            end
            task.wait(0.5)
        end
    end)
end

-- Toggles Roblox Developer Console via F9 key event (with SetCore fallback)
-- Forces or toggles Roblox Developer Console reliably
local function toggleDevConsole(forceOpen)
    local opened = false

    pcall(function()
        if forceOpen == true then
            StarterGui:SetCore("DevConsoleVisible", true)
            opened = StarterGui:GetCore("DevConsoleVisible") == true
        else
            local current = StarterGui:GetCore("DevConsoleVisible")
            StarterGui:SetCore("DevConsoleVisible", not current)
            opened = StarterGui:GetCore("DevConsoleVisible") == (not current)
        end
    end)

    if not opened and VirtualInputManager then
        pcall(function()
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F9, false, game)
            task.wait(0.04)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F9, false, game)
        end)
    end
end

local CONSOLE_PRINT_MSG = "check ur executor console if results doesnt appear here"
local THEME_NOTIFY_TITLE = "Developer Console"
local THEME_NOTIFY_MSG = "Check your executor's console if results fail to appear in the devs console!"
local THEME_NOTIFY_DURATION = 5

-- Toggles F9 dev console, prints console message, shows a 5s Fluent theme notification, then starts the test
-- Toggles F9 dev console, prints console message, shows the Fluent notification, and starts the test immediately
local function runConsoleTestWithNotice(testTitle, startFn)
    toggleDevConsole(true)
    func(CONSOLE_PRINT_MSG)
    pcall(function()
        print("[" .. tostring(testTitle or "Executor Tester") .. "] " .. CONSOLE_PRINT_MSG)
    end)
    func1(THEME_NOTIFY_TITLE, THEME_NOTIFY_MSG, THEME_NOTIFY_DURATION)

    if type(startFn) == "function" then
        task.spawn(startFn)
    end
end

local function getHttpRequestFn()
    if type(request) == "function" then
        return request
    end
    if type(http_request) == "function" then
        return http_request
    end
    if type(syn) == "table" and type(syn.request) == "function" then
        return syn.request
    end
    if type(http) == "table" and type(http.request) == "function" then
        return http.request
    end
    return nil
end

local function encodeBase64Safe(rawBytes)
    if type(crypt) == "table" then
        if type(crypt.base64) == "table" and type(crypt.base64.encode) == "function" then
            return crypt.base64.encode(rawBytes)
        end
        if type(crypt.base64encode) == "function" then
            return crypt.base64encode(rawBytes)
        end
    end
    if type(base64encode) == "function" then
        return base64encode(rawBytes)
    end
    if type(base64) == "table" and type(base64.encode) == "function" then
        return base64.encode(rawBytes)
    end
    return nil
end

local function fetchAndRunSaveInstance(optionsTable)
    local candidateUrls = {
        "https://raw.githubusercontent.com/luau/UniversalSynSaveInstance/main/saveinstance.luau",
        "https://raw.githubusercontent.com/luau/UniversalSynSaveInstance/main/source.lua",
        "https://raw.githubusercontent.com/luau/SynSaveInstance/main/saveinstance.luau"
    }

    for _, url in ipairs(candidateUrls) do
        local okFetch, src = pcall(function()
            return game:HttpGet(url, true)
        end)
        if okFetch and type(src) == "string" and #src > 0 then
            local fn, loadErr = loadstring(src, "saveinstance")
            if type(fn) == "function" then
                local okRun, runResult = pcall(fn)
                if okRun then
                    if type(runResult) == "function" then
                        local okCall, callErr = pcall(runResult, optionsTable or {})
                        if okCall then
                            return true, nil
                        end
                        return false, tostring(callErr)
                    end
                    return true, nil
                end
                return false, tostring(runResult)
            elseif loadErr then
                warn("SaveInstance load error from " .. url .. ": " .. tostring(loadErr))
            end
        end
    end

    return false, "Failed to fetch or compile a valid saveinstance script."
end

local function func2(arg1, arg2)
    if setclipboard then
        setclipboard(tostring(arg1))
        func1("Executor Tester", arg2 .. " copied to clipboard!")
        func("System: Copied " .. arg2)
    else
        func1("Error", "Executor doesn't support setclipboard")
    end
end

local function syncSavedQoTResult(showRobloxNotify)
    if isfile and readfile and isfile(QOT_RESULT_FILE) then
        local ok, content = pcall(function()
            return readfile(QOT_RESULT_FILE)
        end)
        if ok and type(content) == "string" and #content > 0 then
            lastQoTReport = content
            if showRobloxNotify then
                sendRobloxNotification("QueueTP Speed Result", content, 6)
            end
            return true, content
        end
    end
    return false, nil
end

local function runQuickEnvSnapshot()
    local execName = "Unknown"
    pcall(function()
        if identifyexecutor then
            execName = tostring(identifyexecutor())
        end
    end)

    local genv = nil
    pcall(function()
        if getgenv then
            genv = getgenv()
        end
    end)

    local function resolveGlobal(fnName)
        local ok, val = pcall(function()
            if type(genv) == "table" and genv[fnName] ~= nil then
                return genv[fnName]
            end
            if _G[fnName] ~= nil then
                return _G[fnName]
            end
            if getfenv and getfenv(0)[fnName] ~= nil then
                return getfenv(0)[fnName]
            end
            return nil
        end)
        return ok and val or nil
    end

    local function probeApi(fnName, val)
        if type(val) ~= "function" then
            return {
                ok = false,
                details = {
                    "- missing or not a function (got " .. type(val) .. ")"
                }
            }
        end

        local isC = nil
        if type(iscclosure) == "function" then
            pcall(function()
                isC = iscclosure(val)
            end)
        end

        local details = {
            "- type: function" .. (isC ~= nil and (" (" .. (isC and "C closure" or "Lua closure") .. ")") or "")
        }

        if fnName == "getgenv" then
            local okCall, res = pcall(val)
            table.insert(details, "- call check: " .. (okCall and type(res) == "table" and "returned global table" or "failed/non-table"))
            return {ok = okCall and type(res) == "table", details = details}
        elseif fnName == "getrenv" then
            local okCall, res = pcall(val)
            table.insert(details, "- call check: " .. (okCall and type(res) == "table" and "returned Roblox env table" or "failed/non-table"))
            return {ok = okCall and type(res) == "table", details = details}
        elseif fnName == "checkcaller" then
            local okCall, res = pcall(val)
            table.insert(details, "- call check: returned " .. tostring(res))
            return {ok = okCall and res == true, details = details}
        elseif fnName == "newcclosure" then
            local okCall, wrapped = pcall(val, function(x) return x end)
            table.insert(details, "- wrap check: " .. (okCall and type(wrapped) == "function" and "wrapped test closure" or "failed to wrap"))
            return {ok = okCall and type(wrapped) == "function", details = details}
        elseif fnName == "getrawmetatable" then
            local okCall, mt = pcall(val, setmetatable({}, {}))
            table.insert(details, "- metatable read: " .. (okCall and type(mt) == "table" and "ok" or "failed"))
            return {ok = okCall and type(mt) == "table", details = details}
        elseif fnName == "setreadonly" then
            local testTbl = {k = 1}
            local okSet = pcall(val, testTbl, true)
            local okWrite = pcall(function()
                testTbl.k = 2
            end)
            pcall(val, testTbl, false)
            table.insert(details, "- readonly lock: " .. ((okSet and not okWrite) and "enforced write block" or "could not verify lock"))
            return {ok = okSet and not okWrite, details = details}
        else
            table.insert(details, "- callable check: present in environment")
            return {ok = true, details = details}
        end
    end

    local checks = {
        "getgenv",
        "getrenv",
        "getrawmetatable",
        "setreadonly",
        "hookmetamethod",
        "hookfunction",
        "newcclosure",
        "checkcaller",
        "request",
        "writefile",
        "readfile",
        "isfile",
        "getcustomasset",
        "fireproximityprompt"
    }

    local passedCount = 0
    local reportLines = {
        "Executor: " .. execName,
        "PlaceId: " .. tostring(game.PlaceId),
        "Platform: " .. tostring(UserInputService:GetPlatform().Name),
        "Tested List: " .. table.concat(checks, ", "),
        ""
    }

    for _, fnName in ipairs(checks) do
        local val = resolveGlobal(fnName)
        local result = probeApi(fnName, val)
        if result.ok then
            passedCount = passedCount + 1
        end
        table.insert(reportLines, (result.ok and "[PASS] " or "[FAIL] ") .. fnName)
        for _, detailLine in ipairs(result.details) do
            table.insert(reportLines, "  " .. detailLine)
        end
    end

    table.insert(reportLines, 5, "Verified: " .. passedCount .. "/" .. #checks)

    local summary = table.concat(reportLines, "\n")
    lastEnvSnapshot = summary
    func("Quick Env Snapshot:\n" .. summary)
    func1("Env Snapshot", passedCount .. "/" .. #checks .. " APIs verified", 4)
    return summary
end

local function func3(arg1)
    local connectionRef
    local connection = LogService.MessageOut:Connect(function(arg2)
        local v1 = arg2:match("identity%s+is%s+(%d+)") or arg2:match("is%s+(%d+)")
        if v1 then
            arg1(v1)
            connectionRef:Disconnect()
        end
    end)
    connectionRef = connection
    loadstring(
        game:HttpGet(
            "https://raw.githubusercontent.com/InfernusScripts/Executor-Tests/main/Identity/Test.lua"
        )
    )()
    task.delay(
        2,
        function()
            if connectionRef.Connected then
                connectionRef:Disconnect()
                arg1("Unknown")
            end
        end
    )
end

LogService.MessageOut:Connect(function(arg1)
    if arg1:find("%%") or arg1:find("/") or arg1:find("UNC") or arg1:find("passed") then
        func("TEST DATA: " .. arg1)
    end
end)

local function func4(arg1)
    func1("Teleporting...", "Joining game...", 5)
    TeleportService:Teleport(arg1, Players.LocalPlayer)
end

local function runQueueTeleportSpeedTest(targetPlaceId)
    local qot = queue_on_teleport or (syn and syn.queue_on_teleport)
    if type(qot) ~= "function" then
        sendRobloxNotification("QueueTP Test", "queue_on_teleport is not available on this executor.", 4)
        return
    end

    local placeId = tonumber(targetPlaceId) or game.PlaceId
    local queuedAtClock = os.clock()
    local queuedAtUnix = os.time()

    local payload = table.concat({
        "local _startClock = " .. string.format("%.6f", queuedAtClock),
        "local _queuedUnix = " .. tostring(queuedAtUnix),
        string.format("local _resultFile = %q", QOT_RESULT_FILE),
        [[
local StarterGui = game:GetService("StarterGui")

local function _getRank(ms)
	local val = tonumber(ms) or math.huge
	if val < 50 then
		return "Best"
	elseif val < 150 then
		return "Better"
	elseif val < 350 then
		return "Good"
	elseif val < 750 then
		return "Mild"
	elseif val < 1500 then
		return "Worse"
	else
		return "Trash"
	end
end

local function _notifyRoblox(title, text, duration)
	task.spawn(function()
		for _ = 1, 20 do
			local ok = pcall(function()
				StarterGui:SetCore("SendNotification", {
					Title = tostring(title),
					Text = tostring(text),
					Duration = tonumber(duration) or 6
				})
			end)
			if ok then
				break
			end
			task.wait(0.5)
		end
	end)
end

local function _saveQoT(msg, rank)
	pcall(function()
		if writefile then
			writefile(_resultFile, msg)
		end
	end)
	_notifyRoblox("QueueTP Speed (" .. tostring(rank) .. ")", msg, 6)
end

local execName = "Unknown"
pcall(function()
	if identifyexecutor then
		execName = tostring(identifyexecutor())
	end
end)

local runClock = os.clock()
local deltaFromQueue = runClock - _startClock
local msDelta = deltaFromQueue * 1000
local wallDiff = os.time() - _queuedUnix
local rank = _getRank(msDelta)

local report = string.format(
	"Rank: %s | ClockDelta: %.4fs (%.1fms) | WallDelta: %ds | Executor: %s | PlaceId: %s | SavedAt: %s",
	rank,
	deltaFromQueue,
	msDelta,
	wallDiff,
	execName,
	tostring(game.PlaceId),
	os.date("%Y-%m-%d %H:%M:%S")
)

_saveQoT(report, rank)
]]
    }, "\n")

    local okQueue, queueErr = pcall(function()
        qot(payload)
    end)

    if not okQueue then
        sendRobloxNotification("QueueTP Test", "Failed to queue payload: " .. tostring(queueErr), 4)
        return
    end

    TeleportService:Teleport(placeId, Players.LocalPlayer)
end

SaveManager:SetLibrary(module)
InterfaceManager:SetLibrary(module)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
InterfaceManager:SetFolder("FluentScriptHub")
SaveManager:SetFolder("FluentScriptHub/specific-game")
InterfaceManager:BuildInterfaceSection(Tabs.Settings)
pcall(function()
    if InterfaceManager.SetTheme then
        InterfaceManager.SetTheme("Darker")
    end
end)

Tabs.UNC:AddButton(
    {
        Title = "Run UNC TEST",
        Callback = function()
            runConsoleTestWithNotice("UNC TEST", function()
                func("Status: Running UNC TEST...")
                loadstring(game:HttpGet("https://pastefy.app/rKikccQa/raw", true))()
            end)
        end,
    }
)
local sourceCodeSection = Tabs.UNC:AddSection("Source Code")
sourceCodeSection:AddButton(
    {
        Title = "Copy Original Script from ScriptBlox",
        Callback = function()
            func2("https://scriptblox.com/script/Universal-Script-UNC-Test-13114", "UNC Source")
        end,
    }
)
sourceCodeSection:AddParagraph(
    {
        Title = "History & Background",
        Content = "UNC (Unified Naming Convention) is the legendary foundational standard introduced by the Script-Ware team. Before UNC, different executors used different names for the same functions (e.g., syn_mouse vs fluxus_mouse), causing scripts to constantly break. This test ensures the executor adheres to this universal standard.\n\nUnfortunately, the UNC test by Script-Ware is very outdated, and we are using a modified version by Vxsty on ScriptBlox. The old version of the UNC test lacks support for 5-8 functions, which is why a more modern UNC Test is used. If you want to run the old UNC test from the Script-Ware team, there will be an option below. Currently, such a test is not relevant, as it can be easily spoofed due to its open source code.\n\nCreator: Script-Ware Team / Modified by Vxsty"
    }
)
local Section = Tabs.UNC:AddSection("Old UNC Test (Script-Ware)")
Section:AddButton(
    {
        Title = "Run Old UNC Test",
        Callback = function()
            runConsoleTestWithNotice("Old UNC Test", function()
                func("Status: Running Old UNC TEST...")
                loadstring(game:HttpGet("https://pastebin.com/raw/EEf4Ff0w", true))()
            end)
        end,
    }
)
Section:AddButton(
    {
        Title = "Copy Original Old Script From GitHub",
        Callback = function()
            func2(
                "https://github.com/unified-naming-convention/NamingStandard?tab=readme-ov-file",
                "Old UNC GitHub"
            )
        end,
    }
)
Section:AddButton(
    {
        Title = "Official Website (Down)",
        Callback = function()
            func2("https://scriptunc.org/", "Old UNC Website")
        end,
    }
)
Tabs.sUNC:AddButton(
    {
        Title = "Run sUNC TEST",
        Callback = function()
            runConsoleTestWithNotice("sUNC TEST", function()
                func("Status: Running sUNC TEST...")
                getgenv().sUNCDebug = {
                    printcheckpoints = false,
                    delaybetweentests = 0,
                    printtesttimetaken = false
                }
                loadstring(game:HttpGet("https://script.sunc.io/", true))()
            end)
        end,
    }
)
local Section1 = Tabs.sUNC:AddSection("Links & Requirements")
Section1:AddButton(
    {
        Title = "Join Game for Test",
        Callback = function()
            func4(90441122676618)
        end,
    }
)
Section1:AddButton(
    {
        Title = "Copy Game ID",
        Callback = function()
            func2("90441122676618", "Game ID")
        end,
    }
)
Section1:AddButton(
    {
        Title = "Copy Game Link",
        Callback = function()
            func2(
                "https://www.roblox.com/games/90441122676618/roblox-be-like-yo-ima-need-your-face-and-stuff",
                "Game Link"
            )
        end,
    }
)
Section1:AddButton(
    {
        Title = "Official Website (Sunc.su)",
        Callback = function()
            func2("https://sunc.su/", "Website Link")
        end,
    }
)
Section1:AddButton(
    {
        Title = "Join Discord Server",
        Callback = function()
            func2("https://discord.com/invite/FNNfTUpFYv", "Discord Invite")
        end,
    }
)
local sourceCodeSection1 = Tabs.sUNC:AddSection("Source Code")
sourceCodeSection1:AddButton(
    {
        Title = "Copy Original Script from Sunc.so",
        Callback = function()
            func2("https://sunc.su/", "sUNC Source")
        end,
    }
)
sourceCodeSection1:AddParagraph(
    {
        Title = "History & Background",
        Content = "sUNC (Standard UNC / Custom Environment Standard) is a more modern and robust adaptation designed for newer engine updates. It pushes beyond basic naming conventions and actively tests how well an executor can handle complex, deeply nested execution environments that closely mimic high-security games.\n\nCreator: Sunc.su Team"
    }
)

Tabs.eUNC:AddButton(
    {
        Title = "eUNC with GUI (for begineers)",
        Description = "Runs eUNCMain.lua without toggling the Developer Console",
        Callback = function()
            func("Status: Running eUNC with GUI...")
            loadstring(game:HttpGet("https://raw.githubusercontent.com/EnhancedUNC/eUNC/refs/heads/main/eUNCMain.lua", true))()
        end,
    }
)
Tabs.eUNC:AddButton(
    {
        Title = "eUNC without GUI (advanced)",
        Description = "Toggles F9 Developer Console and runs headless eUNC",
        Callback = function()
            runConsoleTestWithNotice("eUNC Headless", function()
                func("Status: Running eUNC without GUI...")
                loadstring(game:HttpGet("https://raw.githubusercontent.com/robloxbutscripted-blip/TryMe/refs/heads/main/obf_92Z6GG51jRe1Va5gK9t9snM7D4Mxic507DmVew12QkUH8xXpmCvsKPRjV81A1Px1.luau", true))()
            end)
        end,
    }
)
local euncSourceSection = Tabs.eUNC:AddSection("Source Code & Info")
euncSourceSection:AddButton(
    {
        Title = "Copy eUNC Loadstring",
        Callback = function()
            func2(
                'loadstring(game:HttpGet("https://raw.githubusercontent.com/EnhancedUNC/eUNC/refs/heads/main/eUNCMain.lua"))()',
                "eUNC Loadstring"
            )
        end,
    }
)
euncSourceSection:AddButton(
    {
        Title = "Copy README Link",
        Callback = function()
            func2(
                "https://github.com/EnhancedUNC/eUNC/blob/main/README.md",
                "eUNC README"
            )
        end,
    }
)
euncSourceSection:AddParagraph(
    {
        Title = "History & Background",
        Content = "eUNC (EnhancedUNC) provides an enhanced benchmark and GUI workflow built around executor compatibility testing, configuration options, and result inspection for modern Roblox execution environments."
    }
)
local euncCreditsSection = Tabs.eUNC:AddSection("Credits")
euncCreditsSection:AddParagraph(
    {
        Title = "Credits",
        Content = "Credits to EnhancedUNC."
    }
)
euncCreditsSection:AddButton(
    {
        Title = "Copy GitHub Link (EnhancedUNC)",
        Callback = function()
            func2("https://github.com/EnhancedUNC", "EnhancedUNC GitHub")
        end,
    }
)

Tabs.ThoroughTest:AddButton(
    {
        Title = "Run ThoroughTest",
        Callback = function()
            runConsoleTestWithNotice("ThoroughTest", function()
                func("Status: Running ThoroughTest (UI capture paused)...")
                pauseConsoleCapture = true

                -- Optional: minimize Fluent window so CoreGui/UI overlays don't interfere
                pcall(function()
                    if Window and Window.Minimize then
                        Window:Minimize()
                    end
                end)

                task.defer(function()
                    local ok, err = pcall(function()
                        local fn = loadstring(game:HttpGet("https://thoroughtest.lol/script", true))
                        if type(fn) == "function" then
                            -- Reset environment to top-level _G / executor env rather than Fluent's callback env
                            if setfenv then
                                pcall(setfenv, fn, getfenv(0))
                            end
                            fn()
                        end
                    end)

                    -- Give the suite a moment to finish printing before re-enabling UI paragraph creation
                    task.delay(5, function()
                        pauseConsoleCapture = false
                    end)

                    if not ok then
                        func("ThoroughTest Error: " .. tostring(err))
                    end
                end)
            end)
        end,
    }
)
local thoroughTestLinks = Tabs.ThoroughTest:AddSection("Links & Requirements")
thoroughTestLinks:AddButton(
    {
        Title = "Join test game",
        Callback = function()
            func4(136884250234141)
        end,
    }
)
thoroughTestLinks:AddButton(
    {
        Title = "Copy test game link",
        Callback = function()
            func2(
                "https://www.roblox.com/games/136884250234141/bru-dont-buy-no-volt-from-the-gas-station",
                "Test Game Link"
            )
        end,
    }
)
thoroughTestLinks:AddButton(
    {
        Title = "Join discord",
        Callback = function()
            func2("https://discord.gg/CeQDdTn8Sa", "Discord Invite")
        end,
    }
)
thoroughTestLinks:AddButton(
    {
        Title = "Open Official website",
        Callback = function()
            func2("https://thoroughtest.lol/", "Official Website")
        end,
    }
)

local thoroughTestSource = Tabs.ThoroughTest:AddSection("Source Code")
thoroughTestSource:AddButton(
    {
        Title = "Copy ThoroughTest Script",
        Callback = function()
            func2(
                'loadstring(game:HttpGet("https://thoroughtest.lol/script"))()',
                "ThoroughTest Script"
            )
        end,
    }
)
thoroughTestSource:AddParagraph(
    {
        Title = "History & Background",
        Content = "ThoroughTest is a comprehensive executor test suite built to put Luau execution environments through deep, thorough checks across APIs, closures, and runtime behavior rather than relying on surface-level checks.\n\nCreator: skey"
    }
)

Tabs.EnvSnapshot:AddButton(
    {
        Title = "Run Quick Env Snapshot",
        Description = "Checks all 14 core APIs and prints detailed results to Console",
        Callback = function()
            runQuickEnvSnapshot()
        end,
    }
)

Tabs.EnvSnapshot:AddButton(
    {
        Title = "Copy Last Env Snapshot",
        Description = "Copies the latest snapshot output to clipboard",
        Callback = function()
            func2(lastEnvSnapshot, "Env Snapshot")
        end,
    }
)

local envSnapshotScope = Tabs.EnvSnapshot:AddSection("Tested APIs")
envSnapshotScope:AddParagraph(
    {
        Title = "What This Snapshot Tests",
        Content = testedApiListText
    }
)

local envSnapshotInfo = Tabs.EnvSnapshot:AddSection("History & Background")
envSnapshotInfo:AddParagraph(
    {
        Title = "History & Background",
        Content = "Quick Env Snapshot gives a fast, non-spammy check of core executor globals and basic runtime behavior before running heavy suites like sUNC, ThoroughTest, or Myriad. Presence alone does not guarantee full compatibility, so pair it with behavioral suites when diagnosing real script issues."
    }
)

local sourceCodeSection2 = Tabs.rUNC:AddSection("Source Code")
sourceCodeSection2:AddButton(
    {
        Title = "Copy Original Script from GitHub",
        Callback = function()
            func2(
                "https://github.com/DevSugv/rUNC/blob/main/Real%20UNC%20Loadstring%20%5Bv1.1%5D",
                "rUNC Source"
            )
        end,
    }
)
sourceCodeSection2:AddParagraph(
    {
        Title = "History & Background",
        Content = "rUNC (Real UNC) was created to combat 'fake' UNC percentages. Some low-quality executors would inject fake, empty functions just to score 100% on the standard UNC test, even though the functions did nothing. rUNC actively tests if the functions actually execute properly and return real results.\n\nCreator: DevSugv"
    }
)
Tabs.cUNC:AddButton(
    {
        Title = "Run cUNC TEST",
        Callback = function()
            func("Status: Running cUNC TEST...")
            loadstring(
                game:HttpGet(
                    "https://raw.githubusercontent.com/InfernusScripts/Executor-Tests/refs/heads/main/Environment/Test.lua",
                    true
                )
            )()
        end,
    }
)
local sourceCodeSection3 = Tabs.cUNC:AddSection("Source Code")
sourceCodeSection3:AddButton(
    {
        Title = "Copy Original Script from ScriptBlox",
        Callback = function()
            func2("https://scriptblox.com/script/Universal-Script-CET-29327", "cUNC Source")
        end,
    }
)
sourceCodeSection3:AddParagraph(
    {
        Title = "History & Background",
        Content = "cUNC is a part of CET (Custom Environment Test). This test specifically checks how cleanly an executor modifies the Roblox environment. It ensures that standard anti-cheat measures cannot easily detect the hooked functions and verifies full custom C-closure integrity.\n\nCreator: InfernusScripts"
    }
)
Tabs.debUNC:AddButton(
    {
        Title = "Run debUNC TEST",
        Callback = function()
            func("Status: Running debUNC TEST...")

            getgenv().rUNCConfig = {
                delaybetweentests = 0,
                printtimetaken = true,
                hidesuccesses = false,
                hidefails = false
            }

            loadstring(
                game:HttpGet("https://github.com/alyssagithub/debUNC/raw/main/debUNC.luau", true)
            )()
        end,
    }
)
local sourceCodeSection4 = Tabs.debUNC:AddSection("Source Code")
sourceCodeSection4:AddButton(
    {
        Title = "Copy Original Script from ScriptBlox",
        Callback = function()
            func2(
                "https://scriptblox.com/script/Universal-Script-debUNC-like-UNC-and-sUNC-but-better-38351",
                "debUNC ScriptBlox Source"
            )
        end,
    }
)
sourceCodeSection4:AddButton(
    {
        Title = "Copy Original Script from RScripts",
        Callback = function()
            func2(
                "https://rscripts.net/script/debunc-like-unc-and-sunc-but-better-GUfK",
                "debUNC RScripts Source"
            )
        end,
    }
)
sourceCodeSection4:AddParagraph(
    {
        Title = "History & Background",
        Content = "debUNC acts as a cutting-edge environment evaluation suite focusing heavily on debugging mechanisms, closure security, and advanced VM robustness. It patches the vulnerabilities of simpler tests to provide highly non-spoofable metrics.\n\nCreator: alyssagithub"
    }
)
Tabs.wUNC:AddDropdown(
    "WUNCSelect",
    {
        Title = "Select wUNC Version",
        Values = {"wUNC V1", "wUNC V1.1", "wUNC V1.2"},
        Default = "wUNC V1.2",
        Callback = function(value)
            str1 = value
        end,
    }
)
Tabs.wUNC:AddButton(
    {
        Title = "Run Scripts",
        Callback = function()
            local v1 = str1
            runConsoleTestWithNotice(v1, function()
                func("Status: Running " .. v1 .. "...")

                if v1 == "wUNC V1" then
                    loadstring(game:HttpGet("https://pastebin.com/raw/sDg1n43F", true))()
                elseif v1 == "wUNC V1.1" then
                    loadstring(game:HttpGet("https://pastebin.com/raw/6s5aw5Z1", true))()
                elseif v1 == "wUNC V1.2" then
                    loadstring(game:HttpGet("https://pastebin.com/raw/0rk2XLqJ", true))()
                end
            end)
        end,
    }
)
Tabs.wUNC:AddButton(
    {
        Title = "Run All wUNC Versions (V1, V1.1, V1.2)",
        Callback = function()
            runConsoleTestWithNotice("All wUNC Versions", function()
                func("Status: Running all wUNC versions...")
                task.spawn(function()
                    local urls = {
                        {"wUNC V1", "https://pastebin.com/raw/sDg1n43F"},
                        {"wUNC V1.1", "https://pastebin.com/raw/6s5aw5Z1"},
                        {"wUNC V1.2", "https://pastebin.com/raw/0rk2XLqJ"}
                    }
                    for _, item in ipairs(urls) do
                        func("Running " .. item[1] .. "...")
                        pcall(function()
                            loadstring(game:HttpGet(item[2], true))()
                        end)
                        task.wait(0.75)
                    end
                end)
            end)
        end,
    }
)
local Section2 = Tabs.wUNC:AddSection("Links & Source")
Section2:AddButton(
    {
        Title = "Copy scripts from ScriptBlox",
        Callback = function()
            func2(
                "https://scriptblox.com/script/Universal-Script-wUNC-1-2-77371",
                "wUNC ScriptBlox"
            )
        end,
    }
)
Section2:AddParagraph(
    {
        Title = "History",
        Content = "Истории у этого скрипта нету, советуется использовать последнюю версию wUNC 1.2, для лучшего результата, впринцепи, использовать можно.\n\nCredits: infinitescripts"
    }
)
Tabs.func:AddButton(
    {
        Title = "Run fUNC TEST",
        Callback = function()
            runConsoleTestWithNotice("fUNC TEST", function()
                func("Status: Running fUNC TEST...")
                loadstring(game:HttpGet("https://pastebin.com/raw/WJ3260zs", true))()
            end)
        end,
    }
)
local sourceCodeSection6 = Tabs.func:AddSection("Source Code")
sourceCodeSection6:AddButton(
    {
        Title = "Copy original script from Pastebin",
        Callback = function()
            func2("https://pastebin.com/raw/WJ3260zs", "fUNC Source")
        end,
    }
)
sourceCodeSection6:AddParagraph(
    {
        Title = "History & Background",
        Content = "fUNC (Functional UNC) acts as an extended functional integrity test. While standard UNC focuses on function existence, fUNC heavily targets edge cases and error-handling capabilities within the Luau VM to see if the executor crashes under stress or unnatural arguments.\n\nCreator: ?"
    }
)
Tabs.IFert:AddButton(
    {
        Title = "Run IFert Test",
        Callback = function()
            runConsoleTestWithNotice("IFert Test", function()
                func("Status: Running IFert Test...")
                loadstring(
                    game:HttpGet(
                        "https://raw.githubusercontent.com/SvenaEE/Ifert-Release/refs/heads/main/ifert-v3Release",
                        true
                    )
                )()
            end)
        end,
    }
)
local sourceCodeSection7 = Tabs.IFert:AddSection("Source Code")
sourceCodeSection7:AddButton(
    {
        Title = "Copy original script from GitHub",
        Callback = function()
            func2(
                "https://raw.githubusercontent.com/SvenaEE/Ifert-Release/refs/heads/main/ifert-v3Release",
                "IFert Source"
            )
        end,
    }
)
sourceCodeSection7:AddParagraph(
    {
        Title = "History & Background",
        Content = "IFert is considered one of the most comprehensive validity checks in the modern exploiting scene. It simulates high-end script hub requirements to verify whether an executor is truly ready to handle complex and obfuscated payloads without breaking.\n\nCreator: ?"
    }
)
Tabs.Decompiler:AddDropdown(
    "DecompilerSelect",
    {
        Title = "Select Decompiler Test",
        Values = {"Universal SSI", "Medal Method"},
        Default = "Universal SSI",
        Callback = function(value)
            str = value
        end,
    }
)
Tabs.Decompiler:AddToggle(
    "SafeModeToggle",
    {
        Title = "Safe Mode",
        Default = true,
        Callback = function(value)
            flag = value
        end,
    }
)
Tabs.Decompiler:AddButton(
    {
        Title = "Run Selected Test",
        Callback = function()
            if str == "Universal SSI" then
                func("Status: Running Universal SSI...")
                local ok, err = fetchAndRunSaveInstance({
                    SafeMode = flag
                })
                if not ok then
                    func("SaveInstance Error: " .. tostring(err))
                    func1("SaveInstance Failed", tostring(err), 4)
                end
            elseif str == "Medal Method" then
                func("Status: Running Medal Method (SafeMode: " .. tostring(flag) .. ")...")

                local reqFn = getHttpRequestFn()
                if type(getscriptbytecode) ~= "function" then
                    func("Medal Method Warning: getscriptbytecode not found on executor.")
                end
                if not reqFn then
                    func("Medal Method Warning: HTTP request function (request/http_request) not found.")
                end

                getgenv().decompile = function(targetScript)
                    if type(getscriptbytecode) ~= "function" then
                        return "-- getscriptbytecode unavailable"
                    end
                    local okBytecode, bytecode = pcall(getscriptbytecode, targetScript)
                    if not okBytecode or type(bytecode) ~= "string" or #bytecode == 0 then
                        return "-- Failed to read script bytecode"
                    end

                    local encoded = encodeBase64Safe(bytecode)
                    if not encoded then
                        return "-- Base64 encoder unavailable for Medal decompile server"
                    end

                    local activeRequest = getHttpRequestFn()
                    if not activeRequest then
                        return "-- No HTTP request function available"
                    end

                    local okReq, resp = pcall(activeRequest, {
                        Url = "http://localhost:3000/decompile",
                        Method = "POST",
                        Headers = {["Content-Type"] = "text/plain"},
                        Body = encoded
                    })
                    if not okReq or type(resp) ~= "table" or type(resp.Body) ~= "string" then
                        return "-- Medal decompile server unreachable on http://localhost:3000/decompile"
                    end
                    return resp.Body
                end

                local ok, err = fetchAndRunSaveInstance({
                    SafeMode = flag,
                    ShutdownWhenDone = false,
                    mode = "scripts",
                    NilInstances = true
                })
                if not ok then
                    func("Medal SaveInstance Error: " .. tostring(err))
                    func1("SaveInstance Failed", tostring(err), 4)
                end
            end
        end,
    }
)
Tabs.Decompiler:AddParagraph(
    {
        Title = "Important Note",
        Content = "Medal Method - is used for a superior test, especially for those that don't have a decompiler and it is much faster (requires a local decompiler server on localhost:3000), and SafeMode, if the game detects downloading the game, it can be turned on."
    }
)
local Section3 = Tabs.Decompiler:AddSection("Links & Source")
Section3:AddButton(
    {
        Title = "Copy Discord server",
        Callback = function()
            func2("discord.gg/saveinstance", "Discord Invite")
        end,
    }
)
Section3:AddButton(
    {
        Title = "Copy original script from GitHub",
        Callback = function()
            func2("https://github.com/luau/UniversalSynSaveInstance", "Decompiler Source")
        end,
    }
)
Section3:AddParagraph(
    {
        Title = "History & Background",
        Content = "The saveinstance() function and decompilers have long been the holy grail of reverse engineering. Originally mastered by Synapse X, the modern 'Universal SynSaveInstance' was adapted by community developers to allow top-tier executors to correctly download geometry and decompile closed-source LocalScripts back into readable code.\n\nCreators: Luau Team / Synapse Contributors"
    }
)
Tabs.Vuln:AddButton(
    {
        Title = "Run Vulnerability Mitigation",
        Callback = function()
            func("Status: Running Vulnerability Test...")
            loadstring(
                game:HttpGet(
                    "https://raw.githubusercontent.com/aihkw/exe-test/main/executor_vuln_test.lua",
                    true
                )
            )()
        end,
    }
)
local sourceCodeSection8 = Tabs.Vuln:AddSection("Source Code")
sourceCodeSection8:AddButton(
    {
        Title = "Copy Original Script from GitHub",
        Callback = function()
            func2(
                "https://github.com/aihkw/exe-test/blob/main/executor_vuln_test.lua",
                "Vuln Source"
            )
        end,
    }
)
sourceCodeSection8:AddParagraph(
    {
        Title = "History & Background",
        Content = "Security is just as important as execution power. This test checks if the executor correctly blocks malicious scripts from escaping the Roblox sandbox. A failed vulnerability test means a bad script could potentially read your PC files or install malware.\n\nCreator: aihkw"
    }
)
Tabs.Myriad:AddButton(
    {
        Title = "Run Myriad Validity Test",
        Callback = function()
            func("Status: Running Myriad Test...")
            loadstring(
                game:HttpGetAsync(
                    "https://github.com/Standard-2/Myriad/releases/latest/download/myriad.luau"
                )
            )()
        end,
    }
)
local Section4 = Tabs.Myriad:AddSection("Links & Requirements")
Section4:AddButton(
    {
        Title = "Join Game for Test",
        Callback = function()
            func4(79035306837882)
        end,
    }
)
Section4:AddButton(
    {
        Title = "Copy Game ID",
        Callback = function()
            func2("79035306837882", "Game ID")
        end,
    }
)
Section4:AddButton(
    {
        Title = "Copy Game Link",
        Callback = function()
            func2(
                "https://www.roblox.com/games/79035306837882/Car-Simulator-Chapter-2",
                "Game Link"
            )
        end,
    }
)
Section4:AddButton(
    {
        Title = "Official Website",
        Callback = function()
            func2("https://myriad-results-v2.vercel.app/", "Website Link")
        end,
    }
)
Section4:AddButton(
    {
        Title = "Official Website 2",
        Callback = function()
            func2("https://myriad.tools/", "Website Link 2")
        end,
    }
)
Section4:AddButton(
    {
        Title = "Join Discord Server",
        Callback = function()
            func2("https://discord.com/invite/nn4NxHU3Pu", "Discord Invite")
        end,
    }
)
Section4:AddParagraph(
    {
        Title = "History & Background",
        Content = "Myriad is recognized as the definitive 'gold standard' validity test in the 2025-2026 executor landscape. Passing this means the executor has flawless memory reading/writing, metatable handling, and execution pipeline stability. It is one of the hardest tests to spoof.\n\nCreator: Proton Utilities"
    }
)
Tabs.Hook:AddButton(
    {
        Title = "Run HookFunction Test",
        Callback = function()
            runConsoleTestWithNotice("HookFunction Test", function()
                func("Status: Running HookFunction Test...")
                loadstring(game:HttpGet("https://pastebin.com/raw/M1ACZPC9", true))()
            end)
        end,
    }
)
Tabs.Hook:AddParagraph(
    {
        Title = "Warning",
        Content = "HookFunction test works in all games but the test game gives the best and accurate results than a normal game, pls join the test game to see your full accurate results."
    }
)
local hookLinksSection = Tabs.Hook:AddSection("Links & Requirements")
hookLinksSection:AddButton(
    {
        Title = "Join test game",
        Callback = function()
            func4(121340635258391)
        end,
    }
)
hookLinksSection:AddButton(
    {
        Title = "Copy game link",
        Callback = function()
            func2(
                "https://www.roblox.com/games/121340635258391/hookfunc-detect",
                "Game Link"
            )
        end,
    }
)
local sourceCodeSection9 = Tabs.Hook:AddSection("Source Code")
sourceCodeSection9:AddButton(
    {
        Title = "Copy original script from Pastebin",
        Callback = function()
            func2("https://pastebin.com/raw/M1ACZPC9", "HookFunction Source")
        end,
    }
)
sourceCodeSection9:AddParagraph(
    {
        Title = "History & Background",
        Content = "HookFunction is a deeply rooted concept from the old V3rmillion exploiting days. It allows an executor to 'intercept' a call to an internal game function and replace it with a custom one. This specific test checks if the executor can do this securely without breaking the game's thread.\n\nCreator: ?"
    }
)

-- GetCallbackValue Test Tab
Tabs.CallbackValue:AddButton(
    {
        Title = "Run GetCallbackValue Test",
        Callback = function()
            runConsoleTestWithNotice("GetCallbackValue Test", function()
                func("Status: Running GetCallbackValue Test...")
                loadstring(game:HttpGet("https://pastefy.app/XL3ql1Za/raw", true))()
            end)
        end,
    }
)
Tabs.CallbackValue:AddParagraph(
    {
        Title = "Important Note",
        Content = "If this returns nil then the exploit is garbage."
    }
)
local callbackValueSourceSection = Tabs.CallbackValue:AddSection("Source Code")
callbackValueSourceSection:AddButton(
    {
        Title = "Copy Pastefy Script Link",
        Callback = function()
            func2("https://pastefy.app/XL3ql1Za/raw", "GetCallbackValue Pastefy Source")
        end,
    }
)
callbackValueSourceSection:AddParagraph(
    {
        Title = "History & Background",
        Content = "GetCallbackValue is an advanced verification benchmark created to rigorously evaluate how accurately an executor can inspect, track, and interact with internal engine callbacks. Unlike standard checks, this suite deeply examines virtual machine execution reliability and event handling integrity.\n\nCreator: 0x100"
    }
)
local oldGetCallbackValueSection = Tabs.CallbackValue:AddSection("Old GetCallbackValue Test")
oldGetCallbackValueSection:AddButton(
    {
        Title = "Run GetCallbackValue Test (game.OnClose = function(...))",
        Callback = function()
            runConsoleTestWithNotice("Old GetCallbackValue Test", function()
                func("Status: Running Old GetCallbackValue Test...")
                loadstring(game:HttpGet("https://pastebin.com/raw/xJeY2Hd1", true))()
            end)
        end,
    }
)
oldGetCallbackValueSection:AddButton(
    {
        Title = "Copy original script from Pastebin",
        Callback = function()
            func2("https://pastebin.com/raw/xJeY2Hd1", "GetCallbackValue Source")
        end,
    }
)

-- BadTPHandling Test Tab
Tabs.BadTP:AddButton(
    {
        Title = "Run BadTPHandling Test",
        Callback = function()
            runConsoleTestWithNotice("BadTPHandling Test", function()
                func("Status: Running BadTPHandling Test...")
                loadstring(game:HttpGet("https://pastebin.com/raw/iXPkDrbG", true))()
            end)
        end,
    }
)
local badTpSourceSection = Tabs.BadTP:AddSection("Source Code")
badTpSourceSection:AddButton(
    {
        Title = "Copy original script from Pastebin",
        Callback = function()
            func2("https://pastebin.com/raw/iXPkDrbG", "BadTP Source")
        end,
    }
)
badTpSourceSection:AddParagraph(
    {
        Title = "History & Background",
        Content = "Teleportation handling has always been a weak spot for lower-tier executors. When a game forces a server hop, the executor must clear its memory cache safely. BadTPHandling tests if an executor crashes or leaks memory during a chaotic game-to-game teleport request.\n\nCreator: ?"
    }
)

Tabs.Hop:AddParagraph(
    {
        Title = "ATTENTION!",
        Content = "Multi-hop system uses automatic count tracking and queue_on_teleport to seamlessly hop servers.\n\n⚠️ Server hop will be fixed soon!"
    }
)
local tbl3 = {TargetAmount = 1}
Tabs.Hop:AddSlider(
    "HopAmount",
    {
        Title = "Amount of Hops",
        Description = "Choose how many times to server hop",
        Default = 1,
        Min = 1,
        Max = 100,
        Rounding = 0,
        Callback = function(value)
            tbl3.TargetAmount = value
        end,
    }
)
local tbl4 = {}
local Hop = Tabs.Hop

-- https://leakd.fr
local function func5()
    local v1 = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100"

    local function func(arg1)
        local ok, result = pcall(function()
            return HttpService:JSONDecode(arg1)
        end)

        if ok and result.data then
            result.gameId = game.PlaceId
            local ok1, result1 = pcall(function()
                return HttpService:JSONEncode(result)
            end)

            if ok1 then
                writefile("Servers.JSON", result1)
                return result
            end

            warn("Failed to encode JSON string.")
            return nil
        end

        warn("Failed to decode JSONData.")
        return nil
    end

    local function func1(arg1)
        return
            game:HttpGet(
                v1 .. "&excludeFullGames=" .. tostring(true) .. (arg1 and "&cursor=" .. arg1 or "")
            )
    end

    local function func2()
        local v2 = func(readfile("Servers.JSON"))

        if not v2 then
            writefile("Servers.JSON", game:HttpGet(v1))
            func2()
            return
        end

        local num = 0

        while not (#v2.data <= 1) do
            if v2.data[num] then
                local id = v2.data[num].id
                table.remove(v2.data, num)
                local _, result = pcall(function()
                    return HttpService:JSONEncode(v2)
                end)
                writefile("Servers.JSON", result)

                if isfile and isfile("hop_count.txt") then
                    local v3 = tonumber(readfile("hop_count.txt")) or 0
                    if v3 > 1 then
                        local v4 = v3 - 1
                        writefile("hop_count.txt", tostring(v4))

                        if queue_on_teleport then
                            pcall(function()
                                queue_on_teleport(
                                    'writefile("hop_count.txt", "' .. tostring(v4) .. '")'
                                )
                            end)
                        end
                    else
                        pcall(function()
                            delfile("hop_count.txt")
                        end)
                    end
                end

                TeleportService:TeleportToPlaceInstance(game.PlaceId, id, game.Players.LocalPlayer)
                task.wait(0.25)
            end

            num = num + 1

            if num > 99 then
                return
            end
        end

        func(func1(v2.nextPageCursor))

        if isfile and isfile("hop_count.txt") then
            local v5 = tonumber(readfile("hop_count.txt")) or 0
            if v5 > 1 then
                local v6 = v5 - 1
                writefile("hop_count.txt", tostring(v6))

                if queue_on_teleport then
                    pcall(function()
                        queue_on_teleport('writefile("hop_count.txt", "' .. tostring(v6) .. '")')
                    end)
                end
            else
                pcall(function()
                    delfile("hop_count.txt")
                end)
            end
        end

        TeleportService:Teleport(game.PlaceId, game.Players.LocalPlayer)
    end

    local function func3()
        local ok, result = pcall(function()
            return game:HttpGet(v1)
        end)
        if ok and result then
            writefile("Servers.JSON", result)
            func2()
        end
    end

    pcall(function()
        CoreGui:WaitForChild("RobloxGui")
            :WaitForChild("Modules")
            :WaitForChild("ErrorPrompt")
            :Destroy()
        CoreGui.RobloxPromptGui:Destroy()
    end)

    if isfile("Servers.JSON") then
        local ok, result = pcall(function()
            return HttpService:JSONDecode(readfile("Servers.JSON"))
        end)
        if ok and result then
            if result.gameId ~= game.PlaceId then
                warn("Game mismatch from cache, remaking cache for --> " .. game.PlaceId)
                func3()
            end
            if result.data and #result.data >= 1 then
                func2()
            elseif ok and result.nextPageCursor then
                pcall(function()
                    func(func1(result.nextPageCursor))
                end)
                func2()
            else
                func3()
            end
        else
            func3()
        end
    else
        func3()
    end
end

tbl4.Title = "Run Multi-Hop Test"

function tbl4.Callback()
    local TargetAmount = tbl3.TargetAmount
    func("Status: Starting Multi-Hop (" .. TargetAmount .. " times)...")

    if writefile then
        writefile("hop_count.txt", tostring(TargetAmount))
    end

    func5()
end

Hop:AddButton(tbl4)
local sourceCodeSection12 = Tabs.Hop:AddSection("Source Code")
sourceCodeSection12:AddButton(
    {
        Title = "Copy Original Script from Source (robloxscripts.com)",
        Callback = function()
            func2(
                "https://robloxscripts.com/script/cached-serverhop-the-1-server-hop-script-no-rate-limit-with-high-stability",
                "Source Link"
            )
        end,
    }
)
sourceCodeSection12:AddParagraph(
    {
        Title = "History & Background",
        Content = "Server hopping scripts heavily test the queue_on_teleport capability of an executor. If an executor can successfully re-inject and execute code between hundreds of rapid server hops without rate limiting or crashing, its injection pipeline is considered top-tier.\n\nCreator: Cesare0328"
    }
)

local qotSection = Tabs.QueueTP:AddSection("QueueOnTeleport Execution Speed")

qotSection:AddButton({
    Title = "Run QueueTP Speed Test (Current Place)",
    Description = "Queues timed payload and teleports to current PlaceId",
    Callback = function()
        runQueueTeleportSpeedTest(game.PlaceId)
    end,
})

qotSection:AddButton({
    Title = "Read Last Saved QoT Result",
    Description = "Sends saved result from qot_speed_result.txt via Roblox notification",
    Callback = function()
        if not syncSavedQoTResult(true) then
            sendRobloxNotification("QueueTP Test", "No qot_speed_result.txt found yet", 3)
        end
    end,
})

qotSection:AddButton({
    Title = "Copy Last QoT Result",
    Callback = function()
        syncSavedQoTResult(false)
        func2(lastQoTReport, "QoT Speed Result")
    end,
})

qotSection:AddParagraph({
    Title = "How Execution Time Is Measured",
    Content = "Records os.clock() and os.time() right before queuing the payload and teleporting, assigns a rank (Trash, Worse, Mild, Good, Better, Best) from ClockDelta in ms when the queued script runs in the destination instance, sends a Roblox notification, and saves the result to qot_speed_result.txt."
})

Tabs.Level:AddButton(
    {
        Title = "Run Level Test",
        Callback = function()
            runConsoleTestWithNotice("Level Test", function()
                func("Status: Running Identity Test...")
                loadstring(
                    game:HttpGet(
                        "https://raw.githubusercontent.com/InfernusScripts/Executor-Tests/main/Identity/Test.lua",
                        true
                    )
                )()
            end)
        end,
    }
)
Tabs.Level:AddButton(
    {
        Title = "Level test(printidentity)",
        Callback = function()
            runConsoleTestWithNotice("Level Test (printidentity)", function()
                func("Status: Checking Identity (Print)...")
                printidentity()
            end)
        end,
    }
)
local sourceCodeSection13 = Tabs.Level:AddSection("Source Code")
sourceCodeSection13:AddButton(
    {
        Title = "Copy Original Script from ScriptBlox",
        Callback = function()
            func2(
                "https://scriptblox.com/script/Universal-Script-Executor-Identity-Test-18343",
                "Level Source"
            )
        end,
    }
)
sourceCodeSection13:AddParagraph(
    {
        Title = "History & Background",
        Content = "Roblox operates on thread identities (levels). LocalScripts run on Level 2, while true executors must elevate their thread to Level 8 (or sometimes Level 7) to access dangerous APIs without being blocked. This test ensures the executor isn't faking its privilege level.\n\nCreator: InfernusScripts / Exploit Standards"
    }
)
Tabs.Updates:AddSection("Changelog")
Tabs.Updates:AddParagraph(
    {
        Title = "v2.8",
        Content = "04.12.26\n- Added new GetCallbackValue test (by 0x100) and kept Old GetCallbackValue option.\n- Populated GetCallbackValue Test and BadTPHandling Test tabs.\n- Removed rsUNC from the test suite.\n- Updated ThoroughTest creator to skey.\n- Added ThoroughTest, Env Snapshot, QueueTP Speed test, eUNC test, and HookFunction test game."
    }
)
Tabs.Updates:AddParagraph(
    {
        Title = "v2.7",
        Content = "14.10.26\n- Updated some loadstrings (such as Myriad and sUNC).\n- Updated Known Issues tab.\n- Added Other tab.\n- Added some minor features.\n- Added Copy ID and Copy Link functions.\n- Thinking about creating a Discord server (not final yet)."
    }
)
Tabs.Updates:AddParagraph(
    {Title = "v2.6", Content = "22.06.26\n- Updated some credits and histories."}
)
Tabs.Updates:AddParagraph(
    {
        Title = "v2.5",
        Content = "24.05.26\nAdded debUNC Test\nAdded rSUNC Test\nAdded wUNC Test (V1, V1.1, V1.2)"
    }
)
Tabs.Updates:AddParagraph(
    {
        Title = "v2.4",
        Content = "08.04.26\nAdded background information for all tests\nUpdated several test links and logic"
    }
)
Tabs.Updates:AddParagraph(
    {
        Title = "v2.3",
        Content = "22.03.26\nAdded History & Background info for all tests\nAdded new tests: IFert Test, HookFunction Test, GetCallbackValue Test, BadTPHandling Decomplier/Saveinstanse\nAdded UI settings\nUpdated Myriad Game ID\nAdded Multi-Hop system with slider (1-100)\nImproved Level detection in Information tab\nFixed bugs and improved stability"
    }
)
Tabs.Updates:AddParagraph(
    {
        Title = "v2.2",
        Content = "28.02.26\nAdded cUNC Test\nUpdated, added new test in 'Level test'\nFixed some crashes"
    }
)
Tabs.Updates:AddParagraph(
    {
        Title = "v2.1",
        Content = "23.02.26\nFixed teleports\nAdded 'Updates' and 'Known issues' tabs\nFixed some bugs\nFixed script loading failures on low-level executors"
    }
)
Tabs.Issues:AddSection("Current Problems")
Tabs.Issues:AddParagraph(
    {
        Title = "Identity Level Restrictions",
        Content = "If your executor level is low (e.g., Level 3), some administrative or game-protected functions will fail. This is a limitation of your injector, not the script."
    }
)
Tabs.Issues:AddParagraph(
    {
        Title = "Incompatible Executor",
        Content = "If the script does not launch (for example, rUNC or sUNC), your injector does not support these tests. It will either fail to run or cause a crash."
    }
)
Tabs.Issues:AddParagraph(
    {
        Title = "Teleport Restricted",
        Content = "Due to new Roblox rules, you need to verify your identity and be 16+ to join test games like sUNC or Myriad."
    }
)
Tabs.Issues:AddParagraph(
    {
        Title = "Teleportation Bug",
        Content = "If you get teleport errors even on eligible accounts, try joining games like 'Natural Disaster Survival' instead."
    }
)
Tabs.Issues:AddParagraph(
    {
        Title = "Nothing shown in console",
        Content = "If you use executors that redirect the console into the executor (such as Real or Madium), all results will be in your executor's 'Console' tab."
    }
)
Tabs.Info:AddSection("Executor Status")
local Paragraph = Tabs.Info:AddParagraph(
    {Title = "Detected Level", Content = "Click scan to check..."}
)
Tabs.Info:AddParagraph(
    {Title = "Executor Name", Content = identifyexecutor and identifyexecutor() or "Unknown"}
)
Tabs.Info:AddParagraph({Title = "Platform", Content = UserInputService:GetPlatform().Name})
Tabs.Info:AddButton(
    {
        Title = "Scan Real Level",
        Description = "Checks identity using external script",
        Callback = function()
            Paragraph:SetTitle("Scanning...")
            func3(function(arg1)
                Paragraph:SetTitle("Detected Level")
                Paragraph:SetDesc(arg1)
            end)
        end,
    }
)

local function func6(arg1, arg2)
    if not arg1 or not arg1:IsA("BasePart") then
        return
    end

    local Name = arg1.Name

    if Name == "HumanoidRootPart" or Name == "CollisionPart" or Name == "RootPart" then
        arg1.Transparency = 1
        return
    end

    arg1.Transparency = arg2 and 1 or 0
end

local function func7(arg1, arg2)
    if not arg1 then
        return
    end
    for _, descendant in ipairs(arg1:GetDescendants()) do
        if descendant:IsA("BasePart") then
            func6(descendant, arg2)
        elseif descendant:IsA("Decal") then
            descendant.Transparency = arg2 and 1 or 0
        elseif descendant:IsA("Accessory") then
            local Handle = descendant:FindFirstChild("Handle")
            if Handle and Handle:IsA("BasePart") then
                func6(Handle, arg2)
            end
        elseif descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui") then
            descendant.Enabled = not arg2
        end
    end
end

local function func8(arg1, arg2)
    if arg1 == Players.LocalPlayer then
        return
    end

    task.defer(function()
        if arg2 and arg2.Parent then
            func7(arg2, flag1)
        end
    end)

    if tbl1[arg2] then
        tbl1[arg2]:Disconnect()
    end

    tbl1[arg2] = arg2.DescendantAdded:Connect(function(descendant)
        if not flag1 then
            return
        end
        task.defer(function()
            if descendant:IsA("BasePart") then
                func6(descendant, true)
            elseif descendant:IsA("Decal") then
                descendant.Transparency = 1
            elseif descendant:IsA("Accessory") then
                local Handle = descendant:FindFirstChild("Handle")
                if Handle and Handle:IsA("BasePart") then
                    func6(Handle, true)
                end
            elseif descendant:IsA("BillboardGui") or descendant:IsA("SurfaceGui") then
                descendant.Enabled = false
            end
        end)
    end)
end

local GetPlayers = Players.GetPlayers

local function func9(player)
    if player == Players.LocalPlayer then
        return
    end

    if tbl[player] then
        for _, v1 in ipairs(tbl[player]) do
            v1:Disconnect()
        end
    end

    tbl[player] = {
        player.CharacterAdded:Connect(function(character)
            func8(player, character)
        end),
        player.CharacterRemoving:Connect(function(character)
            if tbl1[character] then
                tbl1[character]:Disconnect()
                tbl1[character] = nil
            end
        end)
    }

    if player.Character then
        func8(player, player.Character)
    end
end

for _, v1 in ipairs(GetPlayers(Players)) do
    func9(v1)
end

Players.PlayerAdded:Connect(function(player)
    func9(player)
end)
Players.PlayerRemoving:Connect(function(player)
    if tbl[player] then
        for _, v1 in ipairs(tbl[player]) do
            v1:Disconnect()
        end
        tbl[player] = nil
    end
end)
Tabs.Other:AddToggle(
    "HidePlayersToggle",
    {
        Title = "Hide all Players",
        Description = "Hides all players",
        Default = false,
        Callback = function(value)
            flag1 = value

            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= Players.LocalPlayer and player.Character then
                    func7(player.Character, flag1)
                end
            end

            func("System: Hide all Players set to " .. tostring(value))
        end,
    }
)
Tabs.Other:AddToggle(
    "AntiAfkToggle",
    {
        Title = "Anti-AFK",
        Description = "Prevents you from being kicked for inactivity",
        Default = false,
        Callback = function(value)
            flag2 = value
            if flag2 then
                connection = Players.LocalPlayer.Idled:Connect(function()
                    local VirtualUser = game:GetService("VirtualUser")
                    VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    task.wait(1)
                    VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    func("System: Anti-AFK triggered.")
                end)
                func("System: Anti-AFK enabled.")
            else
                if connection then
                    connection:Disconnect()
                    connection = nil
                end
                func("System: Anti-AFK disabled.")
            end
        end,
    }
)
Tabs.Settings:AddSection("Tutorial")
Tabs.Settings:AddParagraph(
    {
        Title = "How to use",
        Content = "Roblox tests verify your injector's performance: better function support leads to better script stability. If the 'Console' tab is inconvenient, press 'F9' for detailed developer logs. Thank you for reading!"
    }
)
local socialNetworksSection = Tabs.Settings:AddSection("Social Networks")
socialNetworksSection:AddButton(
    {
        Title = "Roblox",
        Callback = function()
            func2("https://www.roblox.com/users/4742763526/profile", "Roblox Profile Link")
        end,
    }
)
socialNetworksSection:AddButton(
    {
        Title = "RScripts",
        Callback = function()
            func2("https://rscripts.net/@tj_t33j4y", "RScripts Profile")
        end,
    }
)
socialNetworksSection:AddButton(
    {
        Title = "Scriptblox",
        Callback = function()
            func2("https://scriptblox.com/u/tj_t33j4y", "Scriptblox Profile")
        end,
    }
)
socialNetworksSection:AddButton(
    {
        Title = "HaxHell",
        Callback = function()
            func2("https://haxhell.com/user/tj_t33j4y", "HaxHell Profile")
        end,
    }
)
Tabs.Settings:AddSection("Management")
Tabs.Settings:AddButton(
    {
        Title = "Destroy GUI",
        Callback = function()
            Window:Destroy()
        end,
    }
)

if isfile and isfile("hop_count.txt") then
    local num = tonumber(readfile("hop_count.txt"))
    if num and num > 0 then
        func("System: Remaining hops: " .. num)
        func1("Hop Test", "Remaining hops: " .. num, 5)
        task.delay(
            3,
            function()
                func5()
            end
        )
    else
        pcall(function()
            delfile("hop_count.txt")
        end)
    end
end

syncSavedQoTResult(true)

Window:SelectTab(1)
func("System: Version 2.8 Loaded.")
func1("Ready", "Executor Tester v2.8 Ready", 5)
