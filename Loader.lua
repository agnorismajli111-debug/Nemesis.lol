-- ===== ANTI-CHEAT BYPASS =====

local _stbl
_stbl = hookfunction(getrenv().setmetatable, newcclosure(function(tbl, mt)
    if mt and typeof(mt) == "table" and rawget(mt, "__mode") == "kv" then
        local tr = debug.traceback()
        if tr:find("MiscellaneousController") then
            return _stbl({1,2,3}, {})
        end
    end
    return _stbl(tbl, mt)
end))

coroutine.wrap(function()
    pcall(function()
        local function disableScripts(obj)
            pcall(function()
                if obj:IsA("LocalScript") or obj:IsA("ModuleScript") then
                    local success, name = pcall(function() return obj.Name:lower() end)
                    if not success or not name then return end
                    local keywords = {"anticheat","ac","detection","ban","kick","security","moderation","anti","cheat","exploit","inject","protect"}
                    for i = 1, #keywords do
                        if name:find(keywords[i]) then
                            pcall(function() obj.Disabled = true end)
                            break
                        end
                    end
                end
            end)
        end
        
        pcall(function()
            local descendants = game:GetDescendants()
            for i = 1, #descendants do disableScripts(descendants[i]) end
        end)
        pcall(function() game.DescendantAdded:Connect(disableScripts) end)
    end)
    
    pcall(function()
        local network = game:GetService("NetworkClient")
        if not network then return end
        network.ChildAdded:Connect(function(child)
            pcall(function()
                local success, name = pcall(function() return child.Name:lower() end)
                if success and name then
                    if name:find("anticheat") or name:find("detection") or name:find("anti") or name:find("cheat") then
                        pcall(function() child:Destroy() end)
                    end
                end
            end)
        end)
    end)
end)()

pcall(function()
    local fakeEvent = Instance.new("RemoteEvent")
    fakeEvent.Name = "ClientAlert"
    fakeEvent.Parent = game.Players.LocalPlayer
end)

pcall(function()
    local replicatedFirst = game:GetService("ReplicatedFirst")
    local targetScript = replicatedFirst:WaitForChild("LocalScript3", 10)
    local gc = getgc(false)
    
    for i = 1, #gc do
        local func = gc[i]
        if type(func) ~= "function" then continue end
        
        local success, env = pcall(getfenv, func)
        if not success or type(env) ~= "table" then continue end
        
        local success2, scriptObj = pcall(function() return rawget(env, "script") end)
        if not success2 or not scriptObj or typeof(scriptObj) ~= "Instance" then continue end
        
        if scriptObj == targetScript then
            local success3, constants = pcall(debug.getconstants, func)
            if not success3 or type(constants) ~= "table" then continue end
            
            for j = 1, #constants do
                local const = constants[j]
                if type(const) == "string" and (const:find("TakeTheL") or const:find("ban") or const:find("kick") or const:find("detect")) then
                    pcall(function() hookfunction(func, function() end) end)
                    break
                end
            end
        end
    end
end)


print("🛡️ Anti-Cheat Bypass: ACTIVE")


-- NEMESIS.LOL | KEY SYSTEM

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

local KEYS = {
    ["R1Oblo7FDdJ9Lk9PPKikVLBgImHeVugi"] = true,
    ["vj54ZIBsx7lSQRDzwwEAX6R27RY588Ob"] = true
}

local KEY_WEBSITE = "https://cooing-frog-xmkoz.ship.place/"

local SCRIPT_URL = "https://raw.githubusercontent.com/agnorismajli111-debug/Nemesis.lol/refs/heads/main/Nemesis.lol.lua"

-- GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "NemesisKeySystem"
GUI.ResetOnSpawn = false

local success = pcall(function()
    GUI.Parent = CoreGui
end)

if not success then
    GUI.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 330, 0, 210)
Main.Position = UDim2.new(0.5, -165, 0.5, -105)
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Main.BorderSizePixel = 0
Main.Parent = GUI

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(160, 0, 0)
Stroke.Thickness = 1.5
Stroke.Parent = Main

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundTransparency = 1
Title.Text = "NEMESIS.LOL"
Title.TextColor3 = Color3.fromRGB(190, 0, 0)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.Parent = Main

-- Subtitle
local Subtitle = Instance.new("TextLabel")
Subtitle.Position = UDim2.new(0, 0, 0, 42)
Subtitle.Size = UDim2.new(1, 0, 0, 25)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Enter Your Key"
Subtitle.TextColor3 = Color3.fromRGB(190, 190, 190)
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 13
Subtitle.Parent = Main

-- Textbox
local KeyBox = Instance.new("TextBox")
KeyBox.Position = UDim2.new(0, 20, 0, 78)
KeyBox.Size = UDim2.new(1, -40, 0, 38)
KeyBox.BackgroundColor3 = Color3.fromRGB(27, 27, 27)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Enter your key..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 110)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 13
KeyBox.ClearTextOnFocus = false
KeyBox.Text = ""
KeyBox.Parent = Main

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 5)
BoxCorner.Parent = KeyBox

-- Get Key
local GetKey = Instance.new("TextButton")
GetKey.Position = UDim2.new(0, 20, 0, 128)
GetKey.Size = UDim2.new(0.47, -5, 0, 35)
GetKey.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
GetKey.Text = "Get Key"
GetKey.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKey.Font = Enum.Font.GothamBold
GetKey.TextSize = 13
GetKey.Parent = Main

local GetCorner = Instance.new("UICorner")
GetCorner.CornerRadius = UDim.new(0, 5)
GetCorner.Parent = GetKey

-- Verify
local Verify = Instance.new("TextButton")
Verify.Position = UDim2.new(0.53, 0, 0, 128)
Verify.Size = UDim2.new(0.47, -15, 0, 35)
Verify.BackgroundColor3 = Color3.fromRGB(145, 0, 0)
Verify.Text = "Verify"
Verify.TextColor3 = Color3.fromRGB(255, 255, 255)
Verify.Font = Enum.Font.GothamBold
Verify.TextSize = 13
Verify.Parent = Main

local VerifyCorner = Instance.new("UICorner")
VerifyCorner.CornerRadius = UDim.new(0, 5)
VerifyCorner.Parent = Verify

-- Status
local Status = Instance.new("TextLabel")
Status.Position = UDim2.new(0, 10, 0, 172)
Status.Size = UDim2.new(1, -20, 0, 25)
Status.BackgroundTransparency = 1
Status.Text = "Waiting for key..."
Status.TextColor3 = Color3.fromRGB(150, 150, 150)
Status.Font = Enum.Font.Gotham
Status.TextSize = 11
Status.Parent = Main

-- Get Key
GetKey.MouseButton1Click:Connect(function()
    if setclipboard then
        pcall(setclipboard, KEY_WEBSITE)
    end

    if syn and syn.request then
        pcall(function()
            syn.request({
                Url = KEY_WEBSITE,
                Method = "GET"
            })
        end)
    elseif request then
        pcall(function()
            request({
                Url = KEY_WEBSITE,
                Method = "GET"
            })
        end)
    end

    Status.Text = "Visit the website to get your key."
    Status.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

-- Verify Key
Verify.MouseButton1Click:Connect(function()
    local Key = KeyBox.Text

    if Key == "" then
        Status.Text = "Please enter your key!"
        Status.TextColor3 = Color3.fromRGB(255, 70, 70)
        return
    end

    if KEYS[Key] then
        Status.Text = "Key accepted! Loading..."
        Status.TextColor3 = Color3.fromRGB(0, 220, 100)

        task.wait(1)

        GUI:Destroy()

        local success, result = pcall(function()
            local code = game:HttpGet(SCRIPT_URL)
            local func = loadstring(code)

            if not func then
                error("Failed to compile script")
            end

            func()
        end)

        if not success then
            warn("[Nemesis.lol] " .. tostring(result))
        end
    else
        Status.Text = "Invalid Key!"
        Status.TextColor3 = Color3.fromRGB(255, 50, 50)
    end
end)
