
-- TEA POT FPS BOOSTER v4.0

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

makeLabel("TEA POT FPS v0.4", 5, 25)
local stats = makeLabel("FPS: --", 32, 45)
local status = makeLabel("FPS Cap: Not set", 78, 25)
makeLabel("SELECT FPS CAP:", 105, 22)

local values = {30, 45, 60, 90, 120}

for i, fps in ipairs(values) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(43, 32)
    button.Position = UDim2.fromOffset(8 + (i-1)*47, 135)
    button.BackgroundColor3 = Color3.fromRGB(45, 65, 85)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = tostring(fps)
    button.Parent = panel

    button.MouseButton1Click:Connect(function()
        if type(setfpscap) ~= "function" then
            status.Text = "FPS Cap: Unsupported"
            return
        end

        local success = pcall(function()
            setfpscap(fps)
        end)

        status.Text = success and
            ("FPS Cap: " .. fps) or "FPS Cap: Failed"
    end)
end

local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt

    if elapsed >= 1 then
        stats.Text = string.format("FPS: %.0f", frames / elapsed)
        frames = 0
        elapsed = 0
    end
end)

print("TEA POT FPS BOOSTER v0.4 Loaded")


