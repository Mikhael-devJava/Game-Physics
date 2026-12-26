# Profiling and visual validation

## Roblox Studio
Use Test and Server & Clients to compare the local view with other clients. Test respawn, moving platforms, slopes, and different avatar sizes. The example course and monitors are described in examples/roblox/README.md.

Use MicroProfiler to inspect animation, physics, and script time. Mark expensive sections with debug.profilebegin() and debug.profileend(), keeping the calls balanced. Compare captures with and without the procedural layer under the same conditions. Profile on target devices as well as in Studio.

## Repeatable visual review
1. Record the rig, engine version, scene, camera, frame rate, and motion settings.
2. Run the same sequence of idle, walk, run, stop, jump, land, turn, and platform movement.
3. Review normal speed and slow motion. Check contacts, joint limits, gaze, hair clipping, and transition continuity.
4. Use the optional ContactCheck example as a standing-only diagnostic. Its relative foot speed is an estimate, and contact detection may produce false positives. It does not replace visual review.
5. Record frame time and animation cost. Set project-specific budgets and compare the same scene after changes.

## References
- [Studio testing modes](https://create.roblox.com/docs/studio/testing-modes)
- [MicroProfiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
- [Testing on hardware](https://create.roblox.com/docs/performance-optimization/test-on-hardware)
