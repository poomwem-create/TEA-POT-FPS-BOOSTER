
-- TEA POT FPS BOOSTER v5.1
-- Native Southerner Map
-- Visual optimization without deleting map objects or textures

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("TeaPotFPS")
if old then old:Destroy() end

local original = {}
local running = false
local selectedFPS = 60

local function save(obj, prop)
    original[obj] = original[obj] or {}
    if original[obj][prop] == nil then
        original[obj][prop] = obj[prop]
    end
end

local function change(obj, prop, value)
    pcall(function()
        save(obj, prop)
        obj[prop] = value
    end)
end

local function restore()
    for obj, props in pairs(original) do
        if obj and obj.Parent then
            for prop, value in pairs(props) do
                pcall(function()
                    obj[prop] = value
                end)
            end
        end
    end
end

local function optimize()
    change(Lighting, "GlobalShadows", false)
    change(Lighting, "FogEnd", 100000)

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ParticleEmitter") then
            change(obj, "Rate", obj.Rate * 0.5)
        elseif obj:IsA("PointLight")
            or obj:IsA("SpotLight")
            or obj:IsA("SurfaceLight") then
            change(obj, "Brightness", obj.Brightness * 0.5)
        elseif obj:IsA("Fire") or obj:IsA("Smoke")
            or obj:IsA("Sparkles") then
            change(obj, "Enabled", false)
        end
    end
end

local gui = Instance.new("ScreenGui")
gui.Name = "TeaPotFPS"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(260, 300)
panel.Position = UDim2.fromOffset(15, 70)
panel.BackgroundColor3 = Color3.fromRGB(22, 25, 35)
panel.Parent = gui

Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

local function makeButton(text, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 35)
    b.Position = UDim2.fromOffset(10, y)
    b.BackgroundColor3 = Color3.fromRGB(45, 70, 90)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.Text = text
    b.Parent = panel
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
    return b
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 30)
title.Position = UDim2.fromOffset(10, 5)
title.BackgroundTransparency = 1
title.Text = "TEA POT FPS v5.1"
title.TextColor3 = Color3.fromRGB(100, 255, 150)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = panel

local stats = Instance.new("TextLabel")
stats.Size = UDim2.new(1, -20, 0, 25)
stats.Position = UDim2.fromOffset(10, 35)
stats.BackgroundTransparency = 1
stats.Text = "FPS: --"
stats.TextColor3 = Color3.new(1, 1, 1)
stats.Font = Enum.Font.GothamBold
stats.TextSize = 15
stats.Parent = panel

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 25)
status.Position = UDim2.fromOffset(10, 60)
status.BackgroundTransparency = 1
status.Text = "Script: OFF"
status.TextColor3 = Color3.fromRGB(255, 210, 100)
status.Font = Enum.Font.Gotham
status.TextSize = 14
status.Parent = panel

makeButton("เปิด Script", 90, function()
    if not running then
        running = true
        optimize()
        status.Text = "Script: ON"
    end
end)

makeButton("ปิด Script / คืนค่ากราฟิก", 130, function()
    running = false
    restore()
    status.Text = "Script: OFF"
end)

makeButton("ล็อก FPS 60", 170, function()
    selectedFPS = 60
    if type(setfpscap) == "function" then
        local ok = pcall(setfpscap, 60)
        status.Text = ok and "FPS Cap: 60" or "FPS Cap: Failed"
    else
        status.Text = "FPS Cap: Unsupported"
    end
end)

makeButton("ล็อก FPS 90", 210, function()
    selectedFPS = 90
    if type(setfpscap) == "function" then
        local ok = pcall(setfpscap, 90)
        status.Text = ok and "FPS Cap: 90" or "FPS Cap: Failed"
    else
        status.Text = "FPS Cap: Unsupported"
    end
end)

local showButton = Instance.new("TextButton")
showButton.Size = UDim2.fromOffset(90, 35)
showButton.Position = UDim2.fromOffset(15, 70)
showButton.BackgroundColor3 = Color3.fromRGB(30, 120, 80)
showButton.TextColor3 = Color3.new(1, 1, 1)
showButton.Text = "เปิดเมนู"
showButton.Visible = false
showButton.Parent = gui

makeButton("ซ่อน GUI", 250, function()
    panel.Visible = false
    showButton.Visible = true
end)

showButton.MouseButton1Click:Connect(function()
    panel.Visible = true
    showButton.Visible = false
end)

local frames = 0
local elapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt
    if elapsed >= 1 then
        stats.Text = "FPS: " .. math.floor(frames / elapsed)
        frames = 0
        elapsed = 0
    end
end)

print("TEA POT FPS BOOSTER v5.1 Loaded")
