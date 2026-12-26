-- LocalScript in StarterCharacterScripts. Optional R15 standing IK and gaze.
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local config = require(ReplicatedStorage:WaitForChild("MotionConfig"))
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
if humanoid.RigType ~= Enum.HumanoidRigType.R15 then
    warn("TerrainGaze requires an R15 rig")
    return
end
local animator = humanoid:WaitForChild("Animator", 10)
if not animator then
    warn("TerrainGaze requires a server-created Animator")
    return
end
local folder = Instance.new("Folder")
folder.Name = "LocalMotionTargets"
folder.Parent = Workspace
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { character, folder }
params.RespectCanCollide = true

local function target(name)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = Vector3.new(0.1, 0.1, 0.1)
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.Transparency = 1
    part.Parent = folder
    return part
end
local controls = {}
for _, side in ipairs({ "Left", "Right" }) do
    local upper = character:FindFirstChild(side .. "UpperLeg")
    local foot = character:FindFirstChild(side .. "Foot")
    if upper and foot then
        local goal = target(side .. "FootTarget")
        local ik = Instance.new("IKControl")
        ik.Name = "Terrain" .. side
        ik.Type = Enum.IKControlType.Position
        ik.ChainRoot = upper
        ik.EndEffector = foot
        ik.Target = goal
        ik.Weight = 0
        ik.Parent = humanoid
        table.insert(controls, { foot = foot, goal = goal, ik = ik })
    end
end
local gazeGoal = target("GazeTarget")
local head = character:FindFirstChild("Head")
local torso = character:FindFirstChild("UpperTorso")
local gaze
if head and torso then
    gaze = Instance.new("IKControl")
    gaze.Name = "LocalGaze"
    gaze.Type = Enum.IKControlType.LookAt
    gaze.ChainRoot = torso
    gaze.EndEffector = head
    gaze.Target = gazeGoal
    gaze.Weight = 0
    gaze.Parent = humanoid
end
local connection
connection = RunService.PreAnimation:Connect(function(dt)
    if not character.Parent or humanoid.Health <= 0 then
        connection:Disconnect()
        folder:Destroy()
        return
    end
    local alpha = 1 - math.exp(-config.IKBlendRate * dt)
    local velocity = root.AssemblyLinearVelocity
    local planarSpeed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
    local standing = humanoid.FloorMaterial ~= Enum.Material.Air
        and planarSpeed < config.StandingSpeed
    for _, item in ipairs(controls) do
        local origin = item.foot.Position + Vector3.yAxis * config.FootProbeUp
        local direction = -Vector3.yAxis * (config.FootProbeUp + config.FootProbeDown)
        local hit = Workspace:Raycast(origin, direction, params)
        local valid = standing and hit ~= nil and hit.Normal.Y > 0.55
        if valid then
            item.goal.Position = hit.Position + hit.Normal * (item.foot.Size.Y * 0.5)
        end
        local desired = valid and config.FootIKWeight or 0
        item.ik.Weight += (desired - item.ik.Weight) * alpha
    end
    local camera = Workspace.CurrentCamera
    if gaze then
        local desired = camera and config.GazeWeight or 0
        if camera then
            gazeGoal.Position = camera.CFrame.Position
                + camera.CFrame.LookVector * config.GazeDistance
        end
        gaze.Weight += (desired - gaze.Weight) * alpha
    end
end)
script.Destroying:Connect(function()
    connection:Disconnect()
    if folder.Parent then folder:Destroy() end
    for _, item in ipairs(controls) do item.ik:Destroy() end
    if gaze then gaze:Destroy() end
end)
