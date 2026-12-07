
-- TEA POT FPS BOOSTER v4.0
-- FPS Monitor + FPS Cap Menu
-- Preserves terrain, textures, trees and effects

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("TeaPotFPS")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "TeaPotFPS"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(250, 190)
panel.Position = UDim2.fromOffset(12, 12)
panel.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
panel.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = panel

local function makeLabel(text, y, height)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -16, 0, height)
    label.Position = UDim2.fromOffset(8, y)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(100, 255, 150)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 15
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = text
    label.Parent = panel
    return label
end

local title = makeLabel("TEA POT FPS v4.0", 5, 25)
local stats = makeLabel("FPS: --", 32, 45)
local status = makeLabel("FPS Cap: Not set", 78, 25)
local menuTitle = makeLabel("เลือก FPS Cap:", 105, 22)

local values = {30, 45, 60, 90, 120}

for i, fps in ipairs(values) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(43, 32)
    button.Position = UDim2.fromOffset(8 + (i-1)*47, 135)
    button.BackgroundColor3 = Color3.fromRGB(45, 65, 85)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = tostring(fps)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = panel

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = button

    button.MouseButton1Click:Connect(function()
        if type(setfpscap) ~= "function" then
            status.Text = "FPS Cap: Not supported"
            return
        end

        local success = pcall(function()
            setfpscap(fps)
        end)

        if success then
            status.Text = "FPS Cap: " .. fps
        else
            status.Text = "FPS Cap: Failed"
        end
    end)
end

local frames = 0
local elapsed = 0
local totalFrames = 0
local startTime = os.clock()

RunService.RenderStepped:Connect(function(dt)
    frames += 1
    totalFrames += 1
    elapsed += dt

    if elapsed >= 1 then
        local fps = frames / elapsed
        local average = totalFrames / (os.clock() - startTime)

        stats.Text = string.format(
            "FPS: %.0f | AVG: %.0f",
            fps, average
        )

        frames = 0
        elapsed = 0
    end
end)

print("TEA POT FPS BOOSTER v4.0 Loaded")
-- TEA POT FPS BOOSTER v2.0
-- Target: 120 FPS
-- Preserve terrain, trees, textures and visual effects

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- Try to set FPS cap
local capStatus = "Not supported"

if type(setfpscap) == "function" then
    local success = pcall(function()
        setfpscap(120)
    end)

    if success then
        capStatus = "120 FPS cap requested"
    end
end

-- Remove old overlay
local oldGui = player.PlayerGui:FindFirstChild("TeaPotFPS")
if oldGui then
    oldGui:Destroy()
end

-- Create FPS display
local gui = Instance.new("ScreenGui")
gui.Name = "TeaPotFPS"
gui.ResetOnSpawn = false

local label = Instance.new("TextLabel")
label.Size = UDim2.fromOffset(230, 65)
label.Position = UDim2.fromOffset(12, 12)
label.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
label.BackgroundTransparency = 0.15
label.TextColor3 = Color3.fromRGB(100, 255, 150)
label.TextSize = 17
label.Font = Enum.Font.GothamBold
label.Text = "TEA POT FPS\nStarting..."
label.Parent = gui
gui.Parent = player:WaitForChild("PlayerGui")

local frames = 0
local lastTime = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1

    local now = os.clock()
    if now - lastTime >= 1 then
        label.Text = "TEA POT FPS: " .. frames
            .. "\n" .. capStatus

        frames = 0
        lastTime = now
    end
end)

print("TEA POT FPS BOOSTER v2.0 Loaded")-- TEA POT FPS BOOSTER v1.0
-- TEA: 120 FPS
-- Preserve Graphics

local RunService = game:GetService("RunService")

local frames = 0
local lastTime = os.clock()

RunService.RenderStepped:Connect(function()
    frames += 1

    if os.clock() - lastTime >= 1 then
        print("FPS:", frames, "/ 120")
        frames = 0
        lastTime = os.clock()
    end
end)

print("TEA POT FPS BOOSTER Loaded")
