-- ModuleScript named MotionConfig in ReplicatedStorage.
return {
    -- Starter values, measured in studs, seconds, or radians as indicated.
    FootProbeUp = 2,
    FootProbeDown = 5,
    FootIKWeight = 0.65,
    StandingSpeed = 0.75, -- studs/second; terrain IK example is standing-only
    IKBlendRate = 10, -- exponential response rate, 1/second
    GazeDistance = 12,
    GazeWeight = 0.35,
    -- Optional published animations owned by or shared with the experience.
    -- Leave nil to keep the existing Animate controller unchanged.
    IdleAnimationId = nil,
    WalkAnimationId = nil,
    RunAnimationId = nil,
    JumpAnimationId = nil,
    LandAnimationId = nil,
    ReferenceWalkSpeed = 16, -- studs/second; tune to the authored clip
    ReferenceRunSpeed = 24,
}
