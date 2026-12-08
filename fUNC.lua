local CONFIG = {
    MAX_DEPTH = 2,
    MAX_TARGETS = 250,
    ARG_COUNTS = { 0, 1, 2 },
    TESTS_PER_COUNT = 2,
    YIELD_EVERY_N_CALLS = 5,
    YIELD_DURATION = 0.04,
    CALL_TIMEOUT = 0.35,
    SKIP_NAMES = {
        openfiledialog = true,
        openfilesdialog = true,
        filedialog = true,
        savefiledialog = true,
        mousescroll = true,
        mouse_scroll = true,
        writefile = true,
        appendfile = true,
        delfile = true,
        makefolder = true,
        delfolder = true,
        setclipboard = true,
        toclipboard = true,
        queue_on_teleport = true,
        queueonteleport = true,
        hookfunction = true,
        replaceclosure = true,
        hookmetamethod = true,
        setrawmetatable = true,
        setreadonly = true,
        make_writeable = true,
        make_readonly = true,
        request = true,
        http_request = true,
        loadstring = true,
        fireclickdetector = true,
        fireproximityprompt = true,
        firesignal = true,
        firetouchinterest = true,
        setfpscap = true,
        window = true,
        windows = true,
        ui = true,
        gui = true,
        coregui = true,
        startergui = true,
        overlay = true,
        console_input = true,
        rconsoleinput = true,
        consoleinput = true,
    },
    SKIP_SUBSTRINGS = {
        "window", "scroll", "dialog", "file", "folder", "browse", "explorer",
        "console", "input", "prompt", "hook", "meta", "raw", "debug", "memory",
        "mem", "gc", "thread", "coroutine", "task", "spawn", "teleport",
        "clipboard", "http", "request", "socket", "script", "closure",
        "upvalue", "proto", "bytecode", "destroy", "shutdown", "kick", "crash",
        "render", "draw", "drawing", "camera", "workspace", "players", "instance",
    },
}

local TEST_POOL = {
    { present = false },
    { present = true, value = true },
    { present = true, value = false },
    { present = true, value = 0 },
    { present = true, value = 1 },
    { present = true, value = -1 },
    { present = true, value = "" },
    { present = true, value = "test" },
    { present = true, value = "123" },
    { present = true, value = {} },
    { present = true, value = { 1, 2, 3 } },
    { present = true, value = { key = "value" } },
}

local function getRandomArg()
    local entry = TEST_POOL[math.random(1, #TEST_POOL)]
    if not entry.present then
        return nil
    end
    return entry.value
end

local function shouldSkipKey(key)
    local lowerKey = string.lower(key)
    if CONFIG.SKIP_NAMES[lowerKey] then
        return true
    end
    for _, sub in ipairs(CONFIG.SKIP_SUBSTRINGS) do
        if lowerKey:find(sub, 1, true) then
            return true
        end
    end
    return false
end

local stats = {
    totalTests = 0,
    passedTests = 0,
    warningTests = 0,
    failedTests = 0,
    untestedFunctions = 0,
    callCount = 0,
}

local function runIsolatedCall(fn, args, argCount, timeout)
    local finished = false
    local callOk = false

    task.spawn(function()
        local ok = pcall(fn, table.unpack(args, 1, argCount))
        callOk = ok
        finished = true
    end)

    local elapsed = 0
    while not finished and elapsed < timeout do
        local dt = task.wait(0.02)
        elapsed += dt or 0.02
    end

    if not finished then
        return "warning"
    end
    return callOk and "pass" or "fail"
end

local function fuzzFunction(fn, name)
    local fnPassed = 0
    local fnWarnings = 0
    local fnFailed = 0

    for _, argCount in ipairs(CONFIG.ARG_COUNTS) do
        for _ = 1, CONFIG.TESTS_PER_COUNT do
            local args = table.create(argCount)
            for i = 1, argCount do
                args[i] = getRandomArg()
            end

            stats.totalTests += 1
            local outcome = runIsolatedCall(fn, args, argCount, CONFIG.CALL_TIMEOUT)

            if outcome == "pass" then
                stats.passedTests += 1
                fnPassed += 1
            elseif outcome == "warning" then
                stats.warningTests += 1
                fnWarnings += 1
            else
                stats.failedTests += 1
                fnFailed += 1
            end

            stats.callCount += 1
            if stats.callCount % CONFIG.YIELD_EVERY_N_CALLS == 0 then
                task.wait(CONFIG.YIELD_DURATION)
            end
        end
    end

    local statusIcon = "✅"
    if fnFailed > 0 then
        statusIcon = "⛔"
    elseif fnWarnings > 0 then
        statusIcon = "⚠️"
    end

    print(string.format(
        "%s [TESTING] %s (✅ %d | ⚠️ %d | ⛔ %d)",
        statusIcon,
        name,
        fnPassed,
        fnWarnings,
        fnFailed
    ))
end

local function safeSnapshotPairs(tbl)
    local items = {}
    local ok = pcall(function()
        for k, v in pairs(tbl) do
            table.insert(items, { k = k, v = v })
        end
    end)
    return ok, items
end

local function exploreTable(tbl, path, visited, depth, outList, untestedOut)
    if depth > CONFIG.MAX_DEPTH or type(tbl) ~= "table" or visited[tbl] then
        return
    end
    visited[tbl] = true

    local ok, items = safeSnapshotPairs(tbl)
    if not ok then
        return
    end

    for _, entry in ipairs(items) do
        local key = entry.k
        local value = entry.v
        if type(key) ~= "string" then
            continue
        end

        local fullPath = path .. "." .. key
        if shouldSkipKey(key) then
            if type(value) == "function" or type(value) == "table" then
                table.insert(untestedOut, fullPath)
            end
            continue
        end

        if type(value) == "function" then
            if #outList < CONFIG.MAX_TARGETS then
                table.insert(outList, { fn = value, name = fullPath })
            else
                table.insert(untestedOut, fullPath)
            end
        elseif type(value) == "table" then
            exploreTable(value, fullPath, visited, depth + 1, outList, untestedOut)
        end
    end
end

print("=== ENVIRONMENT FUZZER (SCORED PASS) ===")
math.randomseed(os.clock() * 1e6)

task.spawn(function()
    local okPass, passErr = pcall(function()
        if type(getgenv) ~= "function" then
            error("getgenv() not available")
        end

        local env = getgenv()
        if type(env) ~= "table" then
            error("getgenv() did not return a table")
        end

        local targets = {}
        local untested = {}
        exploreTable(env, "getgenv()", {}, 0, targets, untested)
        stats.untestedFunctions = #untested

        print(string.format("[FUZZER] Testing %d functions once (⏺️ %d untested)", #targets, stats.untestedFunctions))

        for _, target in ipairs(targets) do
            fuzzFunction(target.fn, target.name)
            task.wait(CONFIG.YIELD_DURATION)
        end

        local passRate = stats.totalTests > 0
            and (stats.passedTests / stats.totalTests) * 100
            or 0

        print(string.format(
            "[SCORE] ✅ Passed: %d/%d (%.2f%%) | ⚠️ Warnings: %d | ⛔ Failed: %d | ⏺️ Untested: %d",
            stats.passedTests,
            stats.totalTests,
            passRate,
            stats.warningTests,
            stats.failedTests,
            stats.untestedFunctions
        ))
        print("[FUZZER] Scored pass complete.")
    end)

    if not okPass then
        warn("[FUZZER ERROR] " .. tostring(passErr))
    end
end)
