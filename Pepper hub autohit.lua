--// ================================
--// PEPPER HUB 🌶
--// Universal Loader + Godmode
--// Made by: Soul
--// ================================

--// CONFIG
local PEPPER_HUB_NAME = "PEPPER HUB 🌶"
local SCRIPT_URL = "https://raw.githubusercontent.com/ADSKerOffical/ESASP/refs/heads/main/Main.lua"

--// EXECUTOR REQUEST SUPPORT
local request =
    request or
    (syn and syn.request) or
    (http and http.request) or
    (fluxus and fluxus.request) or
    http_request

--// NOTIFY
local function notify(title, text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title,
            Text = text,
            Duration = 5
        })
    end)
end

notify(PEPPER_HUB_NAME, "Loading Pepper Hub...")

--// LOAD MAIN SCRIPT
local source
local success = pcall(function()
    if request then
        source = request({
            Url = SCRIPT_URL,
            Method = "GET"
        }).Body
    else
        source = game:HttpGet(SCRIPT_URL)
    end
end)

if not source then
    notify(PEPPER_HUB_NAME, "Failed to load script ❌")
    return
end

pcall(function()
    loadstring(source)()
end)

notify(PEPPER_HUB_NAME, "Loaded successfully ✅")

--// ================================
--// INVINCIBILITY (GODMODE)
--// ================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local Invincible = false
local HealthConnection

local function applyGodMode(character)
    local humanoid = character:WaitForChild("Humanoid", 5)
    if not humanoid then return end

    humanoid.MaxHealth = math.huge
    humanoid.Health = humanoid.MaxHealth

    if HealthConnection then
        HealthConnection:Disconnect()
    end

    HealthConnection = humanoid.HealthChanged:Connect(function()
        if Invincible then
            humanoid.Health = humanoid.MaxHealth
        end
    end)
end

local function enableInvincibility()
    Invincible = true
    if LocalPlayer.Character then
        applyGodMode(LocalPlayer.Character)
    end
end

local function disableInvincibility()
    Invincible = false
    if HealthConnection then
        HealthConnection:Disconnect()
        HealthConnection = nil
    end
end

--// REAPPLY ON RESPAWN
LocalPlayer.CharacterAdded:Connect(function(char)
    if Invincible then
        task.wait(0.3)
        applyGodMode(char)
    end
end)

--// ================================
--// INVINCIBILITY BUTTON UI
--// ================================

pcall(function()
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PepperHubInvincible"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = game:GetService("CoreGui")

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 180, 0, 45)
    Button.Position = UDim2.new(0.5, -90, 0.85, 0)
    Button.Text = "Invincible: OFF"
    Button.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 14
    Button.Parent = ScreenGui

    Button.MouseButton1Click:Connect(function()
        Invincible = not Invincible

        if Invincible then
            enableInvincibility()
            Button.Text = "Invincible: ON"
            Button.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
            notify(PEPPER_HUB_NAME, "Invincibility ENABLED 🛡️")
        else
            disableInvincibility()
            Button.Text = "Invincible: OFF"
            Button.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
            notify(PEPPER_HUB_NAME, "Invincibility DISABLED")
        end
    end)
end)
