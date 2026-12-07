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
