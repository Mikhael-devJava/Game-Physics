-- Optional LocalScript in StarterCharacterScripts. Diagnostic observations only.
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
local count, duration, peakSpeed = 0, 0, 0
local connection
connection = RunService.RenderStepped:Connect(function(dt)
    if not character.Parent then connection:Disconnect(); return end
    count += 1
    duration += dt
    peakSpeed = math.max(peakSpeed, root.AssemblyLinearVelocity.Magnitude)
    if duration >= 5 then
        print(string.format("[MotionMonitor] %.1f FPS, peak root speed %.2f studs/s, state %s",
            count / duration, peakSpeed, humanoid:GetState().Name))
        count, duration, peakSpeed = 0, 0, 0
    end
end)
script.Destroying:Connect(function() connection:Disconnect() end)
