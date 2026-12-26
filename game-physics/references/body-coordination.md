# Whole-body coordination

## Animation layers
Start with a stable root trajectory and a primary pose from authored animation or motion capture. Add constrained procedural adjustments in a defined order. Avoid applying the same motion twice.

1. Evaluate the primary animation and root movement.
2. Resolve ground contacts and pelvis placement within leg reach.
3. Solve leg IK with a stable knee pole direction. Blend contact constraints in and out.
4. Coordinate spine, clavicles, shoulders, and arms with the primary action.
5. Apply gaze and head coordination within joint limits.
6. Evaluate secondary motion from the resulting transforms.

Check the engine's evaluation order and ensure later layers do not invalidate earlier contacts. Use local joint limits and consistent coordinate spaces.

## Joints and transitions
- Pelvis and spine distribute rotation across multiple joints. Keep root travel separate from local body sway.
- Shoulder motion includes the clavicle and scapular region where the rig supports it. Avoid rotating only the upper arm for large reaches.
- Knees bend along the rig's intended plane. Maintain a stable pole target near full extension.
- Feet roll through contact when appropriate. Lock the active contact region in the support object's local space, then release it smoothly.
- For expressive gestures and action animations, preserve whole-body continuity through preparation, the main pose, and recovery. Let connected joints respond with bounded timing offsets. Check silhouettes and avoid intersecting limbs.

## Gaze
- Choose an attention target and transition policy. Eyes can shift before the head, with the head following for larger changes. Timing varies with context.
- Clamp eye and neck rotation to rig limits. Distribute larger turns across head and torso when appropriate.
- During head motion, compensate gaze to keep a tracked target stable when appropriate. Handle targets behind the character and targets that disappear.
- Use subtle, context-dependent blinks and gaze changes. Avoid synchronized random motion on every joint.
