# Motion quality and implementation checks

## Choose the approach
Use authored clips or motion capture for the primary motion when available. Consider motion matching when a suitable indexed animation database exists. Use procedural IK and contact correction for terrain adaptation. Full physical simulation requires a suitable controller and a performance budget.

## Debug views
Display root trajectory, center-of-mass estimate, foot contacts, joint limits, gaze target, and secondary chains. Record representative clips with timestamps. Check whether artifacts originate in source animation, retargeting, the controller, or post-processing.

## Test matrix
- Idle to walk to run and back at several speeds.
- Turns, slopes, stairs, uneven terrain, moving platforms, and blocked paths.
- Jumps with different takeoff and landing heights, including interrupted actions.
- Gaze targets moving, disappearing, or passing behind the character.
- Hair during sudden stops and turns, including teleport resets.
- Different body proportions, frame rates, physics steps, and animation LODs.

Measure planted-foot displacement relative to the support surface, joint-limit violations, penetration, transition discontinuities, and frame cost. Set tolerances for the project scale and style. Review both slow motion and normal playback. Report what was measured and what still needs engine testing.

## Performance
Profile animation evaluation, IK, collision queries, and secondary simulation separately. Allocate higher detail to nearby visible characters. Avoid claiming physically accurate results from visual inspection alone.
