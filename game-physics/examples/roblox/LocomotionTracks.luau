-- ModuleScript. Call from your own animation controller.
-- The caller must own locomotion playback and manage competing tracks.
local LocomotionTracks = {}
LocomotionTracks.__index = LocomotionTracks

function LocomotionTracks.new(animator, config)
    local self = setmetatable({ tracks = {}, assets = {}, current = nil }, LocomotionTracks)
    for key, id in pairs({
        Idle = config.IdleAnimationId, Walk = config.WalkAnimationId, Run = config.RunAnimationId,
        Jump = config.JumpAnimationId, Land = config.LandAnimationId,
    }) do
        if id then
            local asset = Instance.new("Animation")
            asset.AnimationId = id
            self.assets[key] = asset
            local track = animator:LoadAnimation(asset)
            track.Priority = Enum.AnimationPriority.Movement
            track.Looped = key == "Idle" or key == "Walk" or key == "Run"
            self.tracks[key] = track
        end
    end
    self.config = config
    return self
end

function LocomotionTracks:Play(name, speed)
    local track = self.tracks[name]
    if not track then return false end
    if self.current ~= track then
        if self.current then self.current:Stop(0.15) end
        track:Play(0.15)
        self.current = track
    end
    local reference = name == "Run" and self.config.ReferenceRunSpeed
        or self.config.ReferenceWalkSpeed
    if name == "Walk" or name == "Run" then
        track:AdjustSpeed(math.clamp(speed / math.max(reference, 0.01), 0.5, 2))
    end
    return true
end

function LocomotionTracks:Destroy()
    for _, track in pairs(self.tracks) do track:Stop(0); track:Destroy() end
    for _, asset in pairs(self.assets) do asset:Destroy() end
    self.current = nil
end
return LocomotionTracks
