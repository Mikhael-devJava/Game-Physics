# Roblox examples

Use a separate Studio test place first. These examples have not been run in Roblox Studio.

## Installation
1. Create a ModuleScript named MotionConfig in ReplicatedStorage and paste MotionConfig.luau.
2. Optionally create a LocalScript in StarterCharacterScripts from TerrainGaze.client.luau. It adds local, standing-only R15 foot IK and a subtle camera-directed gaze.
3. Optionally create a Script in ServerScriptService from TestCourse.server.luau. Change its origin to a clear area. The course is generated at runtime; inspect it and move the spawn nearby in your test place.
4. Optionally add MotionMonitor.client.luau as a LocalScript in StarterCharacterScripts. Read the client Output for frame rate and root speed.
5. LocomotionTracks.luau is an optional ModuleScript for a custom controller. Supply published animation IDs in MotionConfig, create it with an Animator, call Play with Walk, Run, Jump, or Land, and call Destroy on cleanup. No animation assets are included. The module does not replace the default Animate script automatically. Integrate it only when your controller owns playback.

## Exercise the course
Walk, run, stop, jump, climb the steps, and stand on the moving platform. Inspect the feet and head in slow playback. The standing IK example is intentionally disabled at speed; production gait IK needs explicit contact phases.

Use Studio's Server & Clients mode to compare views. Test respawn and multiple avatar sizes. The gaze and IK example is local; other clients do not automatically see these procedural offsets.

## Limitations
The monitor reports frame rate and root speed. It does not automatically certify visual quality or detect every foot slide. Moving anchored platforms are visual test fixtures; check character transport behavior in the target experience. Tune probe distances and offsets for the avatar scale.

## Optional custom locomotion controller
Publish compatible idle, walk, run, jump, and landing clips and set their IDs in MotionConfig as rbxassetid strings. Copy LocomotionTracks into ReplicatedStorage as a ModuleScript. Add CustomLocomotion.client.luau as a LocalScript in StarterCharacterScripts. Once all assets are ready, disable the default Animate controller for this custom setup so tracks do not compete. Check that the experience has access to each animation.

This is a minimal example. It uses a short landing window and a single airborne clip. Production controllers should handle swimming, climbing, seated states, falling poses, interruptions, and platform-relative speed separately. The example does not change movement forces or automatically create animation assets.
