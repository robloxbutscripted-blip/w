print("Starting getcallbackvalue test")
print("If you have console redirection enabled, the test may not run correctly!")
print(string.rep("-", 50))

local Log = {}
do
    local CoreGui = game:GetService("CoreGui")
    local DevConsoleMaster = CoreGui:FindFirstChild("DevConsoleMaster"); if not DevConsoleMaster then warn("Failed to locate DevConsoleMaster, try pressing F9 and running the script again.") return end
    local DevConsoleWindow = DevConsoleMaster:FindFirstChild("DevConsoleWindow"); if not DevConsoleWindow then warn("Failed to locate DevConsoleWindow, try pressing F9 and running the script again.") return end
    local DevConsoleUI = DevConsoleWindow:FindFirstChild("DevConsoleUI"); if not DevConsoleUI then warn("Failed to locate DevConsoleUI, try pressing F9 and running the script again.") return end

    local ConsoleData = {}

    local function LogAdded(Frame)
        if not Frame:IsA("Frame") then
            warn("Cannot display log[3]") return
        end

        local LogMessage

        for _, Child in ipairs(Frame:GetDescendants()) do
            if string.sub(Child.Name, 1, 3) == "msg" then
                LogMessage = Child
                break
            end
        end

        if not LogMessage then
            return
        end

        for Random, Original in pairs(ConsoleData) do
            if string.find(LogMessage.Text, Random, 1, true) then
                LogMessage.Text = string.gsub(
                    LogMessage.Text,
                    Random,
                    function()
                        return Original
                    end
                )
                break
            end
        end
    end

    DevConsoleWindow.Changed:Connect(function(prop)
        if prop == "Visible" and DevConsoleWindow.Visible == true then
            task.wait(0.1)
            local MainView = DevConsoleUI:WaitForChild("MainView", 5); if not MainView then warn("Cannot display log[1]") return end
            local ClientLog = MainView:WaitForChild("ClientLog", 5); if not ClientLog then warn("Cannot display log[2]") return end
            ClientLog.ChildAdded:Connect(function(child)
                if child.ClassName == "Frame" then
                    task.spawn(LogAdded, child)
                end
            end)

            for _, Existing in ClientLog:GetChildren() do
                if Existing.ClassName == "Frame" then
                    task.spawn(LogAdded, Existing)
                end
            end
        end
    end)

    local function Force()
        if DevConsoleWindow.Visible == true then
            task.wait(0.1)
            local MainView = DevConsoleUI:WaitForChild("MainView", 5); if not MainView then warn("Cannot display log[1]") return end
            local ClientLog = MainView:WaitForChild("ClientLog", 5); if not ClientLog then warn("Cannot display log[2]") return end
            ClientLog.ChildAdded:Connect(function(child)
                if child.ClassName == "Frame" then
                    task.spawn(LogAdded, child)
                end
            end)

            for _, Existing in ClientLog:GetChildren() do
                if Existing.ClassName == "Frame" then
                    task.spawn(LogAdded, Existing)
                end
            end
        end
    end

    local function custom_warn(message) local random = tostring(math.random(111111,999999)) .. ": If you are reading this, then it means your shitsploit is probably trying to fake this test."; warn(random); ConsoleData[random] = message; Force() end
    local function custom_print(message) local random = tostring(math.random(111111,999999)) .. ": If you are reading this, then it means your shitsploit is probably trying to fake this test."; print(random); ConsoleData[random] = message; Force() end

    Log.warn = custom_warn
    Log.print = custom_print

    local s,r = pcall(function()
        error("❌ getcallbackvalue is not a function")
    end)

    if s then
        Log.warn("!! ERROR FUNCTION TEST FAILED, YOUR EXECUTOR MAY BE TRYING TO FAKE THE TEST !! [1]")
        return
    end
end

local passed, failed, total = 0,0,0

local tick = "✅"
local x = "❌"

local working = {}

local function test(name: string, func, iwanttobeprinted)
    local new_env = setmetatable({}, {
        __index = function(self, k)
            if k == "assert" then 
                return function(condition, err)
                    if not condition then error(err, 2) end
                end
            end
            return getfenv()[k] or getfenv(0)[k] or getfenv(2)[k] or _G[k]
        end
    }); setfenv(func, new_env)

    local success, result = pcall(func)
    if iwanttobeprinted == nil then iwanttobeprinted = true end
    if iwanttobeprinted == true then total = total + 1 end

    if not success then
        if iwanttobeprinted then
            failed = failed + 1
            Log.warn(x .. " " .. name .. " • " .. result)
        end
    else
        working[name] = true
        if result == nil then
            if iwanttobeprinted then
                passed = passed + 1
                Log.print(tick .. " " .. name)
            end
        else
            if iwanttobeprinted then
                passed = passed + 1
                Log.print(tick .. " " .. name .. " • " .. result)
            end
        end
    end
end

local function check(value, expectedType)
    return typeof(value) == expectedType and value or "nil"
end

Log.print("getcallbackvalue function test [v1] | " .. tick .. ": Passed, " .. x .. ": Failed")

test("getcallbackvalue exists", function()
    assert(typeof(getcallbackvalue) == "function", "getcallbackvalue is not a function")
end)

test("getcallbackvalue works with game.OnClose", function()
    local func = function(tbl)
        tbl.idk = true
    end

    game.OnClose = nil

    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

    local success, um = pcall(function()
        game.OnClose = func
    end)

    assert(success, "Could not set the value of game.OnClose: " .. check(um, "string"))
    
    local success2, result = pcall(function()
        return getcallbackvalue(game, "OnClose")
    end)

    assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
    assert(result == func, "getcallbackvalue didn't return the correct function")
    local test_tbl = {}
    local success3, result2 = pcall(function()
        result(test_tbl)
    end)

    assert(success3, "Error while trying to call getcallbackvalue result: " .. check(result2, "string"))
    assert(test_tbl.idk == true, "Returned function did not set tbl.idk to true as expected")
end)

test("getcallbackvalue works with BindableFunction.OnInvoke", function()
    local func = function(tbl)
        tbl.idk = true
    end

    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    local yippe = Instance.new("BindableFunction")

    local success, um = pcall(function()
        yippe.OnInvoke = func
    end)

    assert(success, "Could not set the value of game.OnClose: " .. check(um, "string"))
    
    local success2, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    yippe:Destroy()

    assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
    assert(result == func, "getcallbackvalue didn't return the correct function")
    local test_tbl = {}
    local success3, result2 = pcall(function()
        result(test_tbl)
    end)

    assert(success3, "Error while trying to call getcallbackvalue result: " .. check(result2, "string"))
    assert(test_tbl.idk == true, "Returned function did not set tbl.idk to true as expected")
end)

test("getcallbackvalue returns the latest callback", function()
    local func1 = function(tbl)
        tbl.idk = "first"
    end

    local func2 = function(tbl)
        tbl.idk = "second"
    end

    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local success, um = pcall(function()
        yippe.OnInvoke = func1
    end)

    assert(success, "Could not set the first OnInvoke callback: " .. check(um, "string"))

    local success2, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
    assert(result == func1, "getcallbackvalue did not return the first callback")

    local success3, um2 = pcall(function()
        yippe.OnInvoke = func2
    end)

    assert(success3, "Could not set the second OnInvoke callback: " .. check(um2, "string"))

    local success4, result2 = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    yippe:Destroy()

    assert(success4, "Error while calling getcallbackvalue after reassignment: " .. check(result2, "string"))
    assert(result2 == func2, "getcallbackvalue did not return the latest callback")

    local test_tbl = {}

    local success5, result3 = pcall(function()
        result2(test_tbl)
    end)

    assert(success5, "Error while trying to call latest callback: " .. check(result3, "string"))
    assert(test_tbl.idk == "second", "Latest callback did not set tbl.idk to 'second' as expected")
end)

-- yes --
test("newcclosure", function()
    assert(newcclosure, "newcclosure doesn't exist")
    assert(iscclosure, "iscclosure doesn't exist")
    local func = function() return 1 end
    local c = newcclosure(func)

    assert(func() == c(), "tf")
    assert(iscclosure(c), "why")
    assert(not iscclosure(func), "liar")
end, false)

test("hookfunction", function()
    local original = function()
        return "original"
    end

    local new = function()
        return "hooked"
    end

    assert(hookfunction, "hookfunction doesn't exist")

    local old = hookfunction(original, new)

    assert(original() == "hooked", "why you dont give me hooked boi")
    assert(old() == "original", "boi why you dont give correct value")
end, false)

test("cloneref", function()
    assert(cloneref, "cloneref dont existing")
    assert(compareinstances, "compareinstances doesn't exist")

    local thing = Instance.new("BindableFunction", nil)
    thing.Name = "test"
    
    local cloned = cloneref(thing)

    assert(cloned ~= thing, "erm what the sigma")
    assert(compareinstances(cloned, thing), "u lying")

    assert(cloned.Name == "test", "trashsploit v1.3.2")
end, false)

test("restorefunction", function()
    assert(restorefunction, "restorefunction does not exist")
    assert(hookfunction, "hookfunction does not exist")

    local original = function()
        return "original"
    end

    local hooked = function()
        return "hooked"
    end

    local success, err = pcall(function()
        hookfunction(original, hooked)
    end)
    assert(success, "Could not hook function: " .. check(err, "string"))
    assert(original() == "hooked", "Function was not hooked")

    local success2, err2 = pcall(function()
        restorefunction(original)
    end)
    assert(success2, "Could not restore function: " .. check(err2, "string"))

    local success3, result = pcall(function()
        return original()
    end)
    assert(success3, "Error while calling restored function: " .. check(result, "string"))
    assert(result == "original", "restorefunction did not restore the original function")
end, false)
-- no --

test("getcallbackvalue handles newcclosures", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["newcclosure"], "Cannot test due to newcclosure not working")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local funct = function()
        return true
    end

    local success, cclosure = pcall(function()
        return newcclosure(funct)
    end)

    assert(success, "Error while creating newcclosure: " .. check(cclosure, "string"))
    assert(typeof(cclosure) == "function", "newcclosure did not return a function")

    local success2, is_c = pcall(function()
        return iscclosure(cclosure)
    end)

    assert(success2, "Error while calling iscclosure: " .. check(is_c, "string"))
    assert(is_c == true, "newcclosure did not create a C closure")

    local success3, err = pcall(function()
        yippe.OnInvoke = cclosure
    end)

    assert(success3, "Could not set OnInvoke to newcclosure: " .. check(err, "string"))

    local success4, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    yippe:Destroy()

    assert(success4, "Error while calling getcallbackvalue: " .. check(result, "string"))
    assert(result == cclosure, "getcallbackvalue did not return the correct newcclosure")

    local success5, result2 = pcall(function()
        return result()
    end)

    assert(success5, "Error while calling returned newcclosure: " .. check(result2, "string"))
    assert(result2 == true, "Returned newcclosure did not return true")
end)

test("getcallbackvalue handles hooked functions", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["hookfunction"], "Cannot test due to hookfunction not working")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local og = function()
        return 1
    end

    local new = function()
        return 2
    end

    local success, err = pcall(function()
        hookfunction(og, new)
    end)

    assert(success, "Error while hooking function: " .. check(err, "string"))

    local success2, err2 = pcall(function()
        yippe.OnInvoke = og
    end)

    assert(success2, "Could not set OnInvoke callback: " .. check(err2, "string"))

    local success3, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    assert(success3, "Error while calling getcallbackvalue: " .. check(result, "string"))

    local success4, returned = pcall(function()
        return result()
    end)

    yippe:Destroy()

    assert(success4, "Error while calling returned callback: " .. check(returned, "string"))
    assert(returned == 2, "getcallbackvalue returned the original function instead of the hooked function")
end)

test("getcallbackvalue handles unassigned callbacks", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local success, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    yippe:Destroy()

    assert(success, "Error while calling getcallbackvalue: " .. check(result, "string"))
    assert(result == nil, "getcallbackvalue did not return nil for an unassigned callback")
end)

test("getcallbackvalue keeps callbacks separate between Instances", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe1 = Instance.new("BindableFunction")
    local yippe2 = Instance.new("BindableFunction")

    local func = function()
        return "tung sahur"
    end

    local success, err = pcall(function()
        yippe1.OnInvoke = func
    end)

    assert(success, "Could not set yippe1 OnInvoke: " .. check(err, "string"))

    local success2, a = pcall(function()
        return getcallbackvalue(yippe1, "OnInvoke")
    end)

    assert(success2, "Error while getting yippe1 callback: " .. check(a, "string"))

    local success3, b = pcall(function()
        return getcallbackvalue(yippe2, "OnInvoke")
    end)

    yippe1:Destroy()
    yippe2:Destroy()

    assert(success3, "Error while getting yippe2 callback: " .. check(b, "string"))
    assert(a ~= b, "getcallbackvalue returned the same callback for separate instances")
    assert(a == func, "getcallbackvalue did not return yippe1's assigned callback")
    assert(b == nil, "getcallbackvalue returned a callback for an instance with no callback assigned")
end)

test("getcallbackvalue handles the same callback on multiple Instances", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

    local yippe1 = Instance.new("BindableFunction")
    local yippe2 = Instance.new("BindableFunction")

    local func = function()
        return "tung sahur"
    end

    local success, err = pcall(function()
        yippe1.OnInvoke = func
        yippe2.OnInvoke = func
    end)

    assert(success, "Could not set callbacks: " .. check(err, "string"))

    local success2, result1 = pcall(function()
        return getcallbackvalue(yippe1, "OnInvoke")
    end)

    assert(success2, "Error getting first callback: " .. check(result1, "string"))

    local success3, result2 = pcall(function()
        return getcallbackvalue(yippe2, "OnInvoke")
    end)

    yippe1:Destroy()
    yippe2:Destroy()

    assert(success3, "Error getting second callback: " .. check(result2, "string"))
    assert(result1 == func, "First instance returned the wrong callback")
    assert(result2 == func, "Second instance returned the wrong callback")
end)

test("getcallbackvalue rejects non-callback properties", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

    local part = Instance.new("Part")

    local success, result = pcall(function()
        return getcallbackvalue(part, "Name")
    end)

    part:Destroy()

    if not result then
        return "returns nil instead of erroring"
    else
        assert(not success, "getcallbackvalue did not error for a non-callback property")
    end
end)

test("getcallbackvalue handles callbacks hooked after assignment", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["hookfunction"], "Cannot test due to hookfunction not working")

    local yippe = Instance.new("BindableFunction")

    local original = function()
        return "original"
    end

    local hooked = function()
        return "hooked"
    end

    local success, err = pcall(function()
        yippe.OnInvoke = original
    end)
    assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

    local success2, err2 = pcall(function()
        hookfunction(original, hooked)
    end)
    assert(success2, "Could not hook callback: " .. check(err2, "string"))

    local success3, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)
    assert(success3, "Error while getting callback: " .. check(result, "string"))

    local success4, returned = pcall(function()
        return result()
    end)

    yippe:Destroy()

    assert(success4, "Error while calling returned callback: " .. check(returned, "string"))
    assert(returned == "hooked", "getcallbackvalue did not reflect the hook")
end)

test("getcallbackvalue does not read callbacks from tables", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

    local func = function()
        return true
    end

    local tbl = {
        OnInvoke = func
    }

    local success, result = pcall(function()
        return getcallbackvalue(tbl, "OnInvoke")
    end)

    if success then
        assert(result ~= func, "getcallbackvalue incorrectly returned a table callback")
    end
end)

test("getcallbackvalue works with cloneref", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["cloneref"], "Cannot test due to cloneref not working")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local func = function()
        return "cloneref"
    end

    local success, err = pcall(function()
        yippe.OnInvoke = func
    end)
    assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

    local success2, clone = pcall(function()
        return cloneref(yippe)
    end)
    assert(success2, "Error while creating cloneref: " .. check(clone, "string"))
    assert(typeof(clone) == "Instance", "cloneref did not return an Instance")

    local success3, result = pcall(function()
        return getcallbackvalue(clone, "OnInvoke")
    end)

    yippe:Destroy()

    assert(success3, "Error while calling getcallbackvalue with cloneref: " .. check(result, "string"))
    assert(result == func, "getcallbackvalue did not return the correct callback through cloneref")

    local success4, returned = pcall(function()
        return result()
    end)

    assert(success4, "Error while calling returned callback: " .. check(returned, "string"))
    assert(returned == "cloneref", "Returned callback produced the wrong result")
end)

test("getcallbackvalue preserves callback upvalues", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local value = "tung sahur"

    local func = function()
        return value
    end

    local success, err = pcall(function()
        yippe.OnInvoke = func
    end)
    assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

    local success2, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)

    yippe:Destroy()

    assert(success2, "Error while calling getcallbackvalue: " .. check(result, "string"))
    assert(result == func, "getcallbackvalue did not return the original closure")

    local success3, returned = pcall(function()
        return result()
    end)

    assert(success3, "Error while calling returned callback: " .. check(returned, "string"))
    assert(returned == "tung sahur", "Returned callback did not preserve its upvalue")
end)

test("getcallbackvalue preserves live callback upvalues", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local value = 1

    local func = function()
        return value
    end

    yippe.OnInvoke = func

    local success, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)
    assert(success, "Error while calling getcallbackvalue: " .. check(result, "string"))

    assert(result == func, "getcallbackvalue did not return the original closure")

    value = 2

    local success2, returned = pcall(function()
        return result()
    end)

    yippe:Destroy()

    assert(success2, "Error while calling returned callback: " .. check(returned, "string"))
    assert(returned == 2, "Returned callback did not preserve its live upvalue")
end)

test("getcallbackvalue handles callbacks erroring", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local func = function()
        error("callback error")
    end

    yippe.OnInvoke = func

    local success, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)
    assert(success, "Error while getting callback: " .. check(result, "string"))
    assert(result == func, "Wrong callback returned")

    local success2, err = pcall(function()
        result()
    end)

    yippe:Destroy()

    assert(not success2, "Returned callback did not produce an error")
    assert(typeof(err) == "string", "Callback error was not a string")
    assert(string.find(err, "callback error", 1, true), "Wrong callback error was produced")
end)

test("getcallbackvalue property name is case sensitive", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")

    local yippe = Instance.new("BindableFunction")
    yippe.OnInvoke = function()
        return true
    end

    local success = pcall(function()
        getcallbackvalue(yippe, "oninvoke")
    end)

    yippe:Destroy()

    assert(not success, "getcallbackvalue accepted an incorrectly cased property name")
end)

test("getcallbackvalue handles a function hooked twice", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["hookfunction"], "Cannot test due to hookfunction not working")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")

    local yippe = Instance.new("BindableFunction")

    local original = function()
        return "original"
    end

    local first = function()
        return "first"
    end

    local second = function()
        return "second"
    end

    local success, err = pcall(function()
        yippe.OnInvoke = original
    end)
    assert(success, "Could not set OnInvoke callback: " .. check(err, "string"))

    local success2, err2 = pcall(function()
        hookfunction(original, first)
    end)
    assert(success2, "Could not apply first hook: " .. check(err2, "string"))

    local success3, err3 = pcall(function()
        hookfunction(original, second)
    end)
    assert(success3, "Could not apply second hook: " .. check(err3, "string"))

    local success4, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)
    assert(success4, "Error while getting callback: " .. check(result, "string"))

    local success5, returned = pcall(function()
        return result()
    end)

    yippe:Destroy()

    assert(success5, "Error while calling returned callback: " .. check(returned, "string"))
    assert(returned == "second", "Second hook was not applied")
end)

test("getcallbackvalue works with restorefunction", function()
    assert(working["getcallbackvalue exists"], "Cannot test due to getcallbackvalue not being a function")
    assert(working["getcallbackvalue works with BindableFunction.OnInvoke"], "Cannot test due to getcallbackvalue failing BindableFunction.OnInvoke")
    assert(working["restorefunction"], "Cannot test due to restorefunction not working")
    assert(working["hookfunction"], "Cannot test due to hookfunction not working")

    local yippe = Instance.new("BindableFunction")

    local original = function()
        return "original"
    end

    local first = function()
        return "first"
    end

    local second = function()
        return "second"
    end

    local success, err = pcall(function()
        hookfunction(original, first)
    end)
    assert(success, "Could not apply first hook: " .. check(err, "string"))

    local success2, err2 = pcall(function()
        hookfunction(original, second)
    end)
    assert(success2, "Could not apply second hook: " .. check(err2, "string"))

    local success3, err3 = pcall(function()
        yippe.OnInvoke = original
    end)
    assert(success3, "Could not set OnInvoke callback: " .. check(err3, "string"))

    local success4, result = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)
    assert(success4, "Error while getting hooked callback: " .. check(result, "string"))

    local success5, returned = pcall(function()
        return result()
    end)
    assert(success5, "Error while calling hooked callback: " .. check(returned, "string"))
    assert(returned == "second", "Second hook was not active")

    local success6, err4 = pcall(function()
        restorefunction(original)
    end)
    assert(success6, "Could not restore function: " .. check(err4, "string"))

    local success7, restored = pcall(function()
        return getcallbackvalue(yippe, "OnInvoke")
    end)
    assert(success7, "Error while getting restored callback: " .. check(restored, "string"))

    local success8, returned2 = pcall(function()
        return restored()
    end)

    yippe:Destroy()

    assert(success8, "Error while calling restored callback: " .. check(returned2, "string"))
    assert(returned2 == "original", "restorefunction did not restore the original callback")
end)

Log.print(string.rep("-", 50))
Log.print("getcallbackvalue test result")
Log.print(string.rep("-", 50))
Log.print(x .. " " .. tostring(failed) .. " tests failed")
Log.print(tick .. " " .. tostring(passed) .. " tests passed")
Log.print("😎 Finished with an " .. tostring(math.floor((passed / total) * 100 + 0.5)) .. "% success rate")
