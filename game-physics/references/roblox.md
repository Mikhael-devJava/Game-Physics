# Roblox Studio

## Inspect the rig
Use Luau and check the actual character hierarchy. Inspect Humanoid.RigType for R6 or R15. R15 offers more joints for limb articulation. Custom rigs can differ in names, proportions, and joint types.

Check whether the rig uses Motor6D, Bones, or AnimationConstraint. Roblox documents AnimationConstraint as the replacement for Motor6D on R15 avatars when AvatarJointUpgrade is enabled. Confirm the experience's settings and the actual instances before choosing an implementation.

## Animation
- Use Animator:LoadAnimation() with an Animator under a Humanoid or AnimationController. The controller's legacy LoadAnimation method is deprecated.
- Inspect the default Animate script and existing tracks before adding locomotion tracks. Blend weights and speeds smoothly and avoid competing controllers.
- For procedural offsets, layer small transforms onto the evaluated animation pose. Check Roblox's current procedural animation documentation for the appropriate simulation callback for the joint type and experience configuration. Avoid accumulating offsets across frames.
- Do not move rig attachments every frame to animate joints. Preserve the rig's rest configuration.

## Feet and gaze
IKControl requires Type, ChainRoot, EndEffector, and Target, and must be parented to a Humanoid or AnimationController with an Animator. Use a reachable target, a stable pole where appropriate, and blend Weight gradually.

For foot placement, raycast against the ground, exclude the character, and validate the surface normal and leg reach. Release the foot constraint during swing. On moving surfaces, track contact relative to the surface. Use a fallback when no valid ground is found.

For gaze, use the rig's available head, neck, and eye controls. Clamp rotations, smooth target changes, and return to a neutral pose when the target disappears. Avoid assuming every avatar has animated eyes.

## Movement and secondary motion
- Observe Humanoid state and actual velocity when selecting walk, run, jump, and landing poses. Distinguish intended movement from motion on a platform.
- Check Humanoid settings and existing movement controllers before adjusting jump behavior. Account for whether the experience uses JumpHeight or JumpPower.
- Animate hair only when the asset has suitable bones or a custom rig. A rigid accessory will not deform from a joint offset alone. Use restrained spring motion and collision proxies where supported.
- Keep visual offsets separate from the physical root. Check replication behavior with multiple Studio clients; local procedural poses may require separate visual state synchronization.

## Validation
Test R6 and R15 separately if both are supported. Check respawn, slopes, stairs, moving platforms, different avatar sizes, low rendering FPS, and animation interruptions. Inspect foot sliding, joint limits, clipping, and animation conflicts. Profile on target devices.

## Official documentation
- [Rig Generator](https://create.roblox.com/docs/studio/rig-builder)
- [Humanoid](https://create.roblox.com/docs/reference/engine/classes/Humanoid)
- [AnimationController](https://create.roblox.com/docs/reference/engine/classes/AnimationController)
- [Procedural animation](https://create.roblox.com/docs/animation/procedural-animation)
- [AnimationConstraint](https://create.roblox.com/docs/reference/engine/classes/AnimationConstraint)
- [IKControl](https://create.roblox.com/docs/reference/engine/classes/IKControl)
- [Inverse kinematics](https://create.roblox.com/docs/animation/inverse-kinematics)

These are integration guidelines. Validate behavior in the target Roblox Studio experience.
