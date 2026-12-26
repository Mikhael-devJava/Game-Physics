-- Script in ServerScriptService. Creates an isolated visual test course.
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
if Workspace:FindFirstChild("GamePhysicsTestCourse") then
    warn("Test course already exists; not replacing it")
    return
end
local course = Instance.new("Folder")
course.Name = "GamePhysicsTestCourse"
course.Parent = Workspace
-- Change origin to a clear area of your test place.
local origin = Vector3.new(0, 30, 0)
local function block(name, size, offset, rotation)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.Anchored = true
    part.CFrame = CFrame.new(origin + offset) * (rotation or CFrame.identity)
    part.Parent = course
    return part
end
block("Flat", Vector3.new(24, 1, 48), Vector3.new(0, 0, 0))
for i = 1, 6 do
    block("Step" .. i, Vector3.new(10, i, 3), Vector3.new(0, i / 2, 25 + i * 3))
end
block("Slope", Vector3.new(12, 1, 20), Vector3.new(20, 3, 0),
    CFrame.Angles(math.rad(15), 0, 0))
block("PlatformBase", Vector3.new(24, 1, 20), Vector3.new(42, -3, 0))
local moving = block("MovingPlatform", Vector3.new(7, 1, 7), Vector3.new(42, 1, 0))
local start = moving.CFrame
local elapsed = 0
local connection
connection = RunService.Heartbeat:Connect(function(dt)
    if not course.Parent then connection:Disconnect(); return end
    elapsed += dt
    moving.CFrame = start + Vector3.new(5 * math.sin(elapsed), 0, 0)
end)
