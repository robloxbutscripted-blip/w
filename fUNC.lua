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

-- Safe baseline inputs first; avoids NaN/Inf/proxy/thread values that often trigger C faults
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

local callCount = 0

local function runIsolatedCall(fn, args, argCount, timeout)
    local finished = false
    task.spawn(function()
        pcall(fn, table.unpack(args, 1, argCount))
        finished = true
    end)

    local elapsed = 0
    while not finished and elapsed < timeout do
        local dt = task.wait(0.02)
        elapsed += dt or 0.02
    end
end

local function fuzzFunction(fn, name)
    print(string.format("[TESTING] %s", name))

    for _, argCount in ipairs(CONFIG.ARG_COUNTS) do
        for runIdx = 1, CONFIG.TESTS_PER_COUNT do
            local args = table.create(argCount)
            for i = 1, argCount do
                args[i] = getRandomArg()
            end

            print(string.format("[CALLING] %s (args=%d, run=%d)", name, argCount, runIdx))
            runIsolatedCall(fn, args, argCount, CONFIG.CALL_TIMEOUT)

            callCount += 1
            if callCount % CONFIG.YIELD_EVERY_N_CALLS == 0 then
                task.wait(CONFIG.YIELD_DURATION)
            end
        end
    end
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

local function exploreTable(tbl, path, visited, depth, outList)
    if #outList >= CONFIG.MAX_TARGETS then
        return
    end
    if depth > CONFIG.MAX_DEPTH or type(tbl) ~= "table" or visited[tbl] then
        return
    end
    visited[tbl] = true

    local ok, items = safeSnapshotPairs(tbl)
    if not ok then
        return
    end

    for _, entry in ipairs(items) do
        if #outList >= CONFIG.MAX_TARGETS then
            break
        end

        local key = entry.k
        local value = entry.v
        if type(key) == "string" and not shouldSkipKey(key) then
            local fullPath = path .. "." .. key
            if type(value) == "function" then
                table.insert(outList, { fn = value, name = fullPath })
            elseif type(value) == "table" then
                exploreTable(value, fullPath, visited, depth + 1, outList)
            end
        end
    end
end

print("=== ENVIRONMENT FUZZER (OPTIMIZED SAFE PASS) ===")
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
        exploreTable(env, "getgenv()", {}, 0, targets)
        print(string.format("[FUZZER] Testing %d functions once", #targets))

        for _, target in ipairs(targets) do
            fuzzFunction(target.fn, target.name)
            task.wait(CONFIG.YIELD_DURATION)
        end

        print("[FUZZER] Optimized pass complete.")
    end)

    if not okPass then
        warn("[FUZZER ERROR] " .. tostring(passErr))
    end
end)
