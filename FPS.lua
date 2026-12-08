
-- TEA POT FPS BOOSTER v5.0
-- 99 Nights in the Forest
-- Client-side visual settings
-- Preserves textures and map objects

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("TeaPotFPS")
if old then old:Destroy() end

local original = {}
local settings = {
    particles = false,
    lights = false,
    shadows = false,
    fog = false,
    fire = false
}

local function save(obj, property)
    original[obj] = original[obj] or {}
    if original[obj][property] == nil then
        original[obj][property] = obj[property]
    end
end

local function setProperty(obj, property, value)
    pcall(function()
        save(obj, property)
        obj[property] = value
    end)
end

local function restoreAll()
    for obj, properties in pairs(original) do
        if obj and obj.Parent then
            for property, value in pairs(properties) do
                pcall(function()
                    obj[property] = value
                end)
            end
        end
    end
end

local function optimize(mode)
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") then
            setProperty(obj, "Enabled", mode == "normal")
        elseif obj:IsA("Trail") or obj:IsA("Beam") then
            setProperty(obj, "Enabled", mode == "normal")
        elseif obj:IsA("PointLight") or obj:IsA("SpotLight")
            or obj:IsA("SurfaceLight") then
            if mode == "low" then
                setProperty(obj, "Brightness",
                    math.min(obj.Brightness, 0.5))
            end
        elseif obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") then
            setProperty(obj, "Enabled", mode == "normal")
        end
    end

    if mode == "low" then
        setProperty(Lighting, "GlobalShadows", false)
    end
end

local gui = Instance.new("ScreenGui")
gui.Name = "TeaPotFPS"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(270, 390)
panel.Position = UDim2.fromOffset(12, 50)
panel.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundTransparency = 1
title.Text = "TEA POT FPS BOOSTER v5.0"
title.TextColor3 = Color3.fromRGB(100, 255, 150)
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.Parent = panel

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(1, -20, 0, 30)
fpsLabel.Position = UDim2.fromOffset(10, 35)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: --"
fpsLabel.TextColor3 = Color3.new(1, 1, 1)
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextSize = 16
fpsLabel.Parent = panel

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -16, 1, -75)
scroll.Position = UDim2.fromOffset(8, 70)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.fromOffset(0, 520)
scroll.Parent = panel

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.Parent = scroll

local function makeButton(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -8, 0, 36)
    button.BackgroundColor3 = Color3.fromRGB(45, 65, 85)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Text = name
    button.Parent = scroll
    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 7)
    button.MouseButton1Click:Connect(callback)
    return button
end

local function toggle(name, callback)
    local enabled = false
    local button = makeButton(name .. ": OFF", function()
        enabled = not enabled
        button.Text = name .. (enabled and ": ON" or ": OFF")
        callback(enabled)
    end)
end

toggle("Particle Control", function(on)
    settings.particles = on
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail")
            or obj:IsA("Beam") then
            setProperty(obj, "Enabled", not on)
        end
    end
end)

toggle("Light Optimizer", function(on)
    settings.lights = on
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("PointLight") or obj:IsA("SpotLight")
            or obj:IsA("SurfaceLight") then
            setProperty(obj, "Brightness",
                on and math.min(obj.Brightness, 0.5)
                or original[obj] and original[obj].Brightness
                or obj.Brightness)
        end
    end
end)

toggle("Shadow Control", function(on)
    settings.shadows = on
    setProperty(Lighting, "GlobalShadows", not on)
end)

toggle("Fog Control", function(on)
    settings.fog = on
    setProperty(Lighting, "FogEnd",
        on and 100000 or
        original[Lighting] and original[Lighting].FogEnd
        or Lighting.FogEnd)
end)

toggle("Fire Effect", function(on)
    settings.fire = on
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") then
            setProperty(obj, "Enabled", not on)
        end
    end
end)

makeButton("Performance Preset: LOW", function()
    optimize("low")
end)

makeButton("Restore Default", function()
    restoreAll()
    for key in pairs(settings) do
        settings[key] = false
    end
end)

for _, cap in ipairs({30, 45, 60, 90, 120}) do
    makeButton("FPS Cap: " .. cap, function()
        if type(setfpscap) == "function" then
            pcall(setfpscap, cap)
        end
    end)
end

local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt
    if elapsed >= 1 then
        fpsLabel.Text = "FPS: " .. math.floor(frames / elapsed)
        frames = 0
        elapsed = 0
    end
end)

print("TEA POT FPS BOOSTER v5.0 Loaded")
