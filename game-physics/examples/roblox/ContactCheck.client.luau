-- Optional LocalScript in StarterCharacterScripts. Approximate standing contact diagnostic.
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
if humanoid.RigType ~= Enum.HumanoidRigType.R15 then return end
local feet = { character:WaitForChild("LeftFoot"), character:WaitForChild("RightFoot") }
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { character }
params.RespectCanCollide = true
local previous = {}
local elapsed, samples, maxSlip = 0, 0, 0
local connection
connection = RunService.Heartbeat:Connect(function(dt)
    if not character.Parent then connection:Disconnect(); return end
    elapsed += dt
    local v = root.AssemblyLinearVelocity
    local standing = Vector3.new(v.X, 0, v.Z).Magnitude < 0.75
        and humanoid.FloorMaterial ~= Enum.Material.Air
    for _, foot in ipairs(feet) do
        local hit = Workspace:Raycast(foot.Position, -Vector3.yAxis * (foot.Size.Y / 2 + 0.25), params)
        local support = hit and hit.Instance
        if standing and support and support:IsA("BasePart") then
            local localPoint = support.CFrame:PointToObjectSpace(foot.Position)
            local last = previous[foot]
            if last and last.support == support and dt > 0 then
                local slip = (localPoint - last.point).Magnitude / dt
                maxSlip = math.max(maxSlip, slip)
                samples += 1
            end
            previous[foot] = { support = support, point = localPoint }
        else
            previous[foot] = nil
        end
    end
    if elapsed >= 5 then
        print(string.format("[ContactCheck] standing samples %d, max relative foot speed %.2f studs/s",
            samples, maxSlip))
        elapsed, samples, maxSlip = 0, 0, 0
    end
end)
script.Destroying:Connect(function() connection:Disconnect() end)
