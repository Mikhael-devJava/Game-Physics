-- Optional LocalScript in StarterCharacterScripts.
-- Requires MotionConfig and LocomotionTracks ModuleScripts in ReplicatedStorage.
-- Use only with a custom animation controller and published animation IDs.
local RunService = game:GetService("RunService")
local storage = game:GetService("ReplicatedStorage")
local config = require(storage:WaitForChild("MotionConfig"))
local tracksModule = require(storage:WaitForChild("LocomotionTracks"))
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local root = character:WaitForChild("HumanoidRootPart")
local animator = humanoid:WaitForChild("Animator", 10)
if not animator then return end
if not (config.IdleAnimationId and config.WalkAnimationId and config.RunAnimationId
    and config.JumpAnimationId and config.LandAnimationId) then
    warn("CustomLocomotion requires all five animation IDs. Keep the default controller enabled until configured.")
    return
end
local tracks = tracksModule.new(animator, config)
local landUntil = 0
local stateConnection = humanoid.StateChanged:Connect(function(_, state)
    if state == Enum.HumanoidStateType.Landed then
        landUntil = os.clock() + 0.18
    end
end)
local connection
connection = RunService.Heartbeat:Connect(function()
    if not character.Parent or humanoid.Health <= 0 then
        connection:Disconnect()
        stateConnection:Disconnect()
        tracks:Destroy()
        return
    end
    local state = humanoid:GetState()
    local velocity = root.AssemblyLinearVelocity
    local speed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
    if state == Enum.HumanoidStateType.Jumping or state == Enum.HumanoidStateType.Freefall then
        tracks:Play("Jump", speed)
    elseif os.clock() < landUntil then
        tracks:Play("Land", speed)
    elseif state == Enum.HumanoidStateType.Running or state == Enum.HumanoidStateType.RunningNoPhysics then
        if speed < 0.75 then
            tracks:Play("Idle", speed)
        elseif speed >= (config.ReferenceWalkSpeed + config.ReferenceRunSpeed) / 2 then
            tracks:Play("Run", speed)
        else
            tracks:Play("Walk", speed)
        end
    else
        tracks:Play("Idle", speed)
    end
end)
