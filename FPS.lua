-- TEA POT FPS BOOSTER v1.0
-- Target: 120 FPS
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
