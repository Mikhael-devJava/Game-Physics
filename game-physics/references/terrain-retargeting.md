# Terrain adaptation and retargeting

## Terrain
1. Probe beneath each intended foot contact using the engine's ground query. Exclude the character and reject surfaces beyond the configured slope and reach limits.
2. During stance, store the contact in the supporting object's local coordinates. Reconstruct it as the platform moves. Release it during swing.
3. Adjust pelvis height within leg reach before solving leg IK. Keep a stable knee pole and blend weights at contact transitions.
4. Align the sole cautiously to the surface normal. Handle stairs with separate contact points and avoid snapping across edges.
5. Fall back to the base animation when no valid contact exists. Test steep slopes, narrow steps, moving platforms, and missing ground.

## Retargeting
- Map the source and target skeletons by anatomical role. Compare rest poses, joint axes, limb lengths, and root conventions.
- Transfer rotations in compatible local spaces. Scale root displacement deliberately and preserve the target's bone lengths.
- Recompute contact targets for the target proportions. Use IK to correct feet after retargeting where supported.
- Test short and tall avatars, different proportions, and extreme poses. Check joint limits, clipping, and foot sliding.
- Record rig mapping and animation asset ownership or permissions. A clip that looks correct on one rig may need new authoring on another.
