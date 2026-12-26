---
name: game-physics
description: Creates, adjusts, and troubleshoots physically plausible character movement in 2D and 3D games, including locomotion, jumps, landings, balance, ragdolls, acrobatics, and fictional abilities in Roblox Studio, Unity, Godot, Unreal, or custom engines. Use for game character movement and physics integration tasks.
---

# Game Physics

> **Experimental:** This skill has not yet been validated in real agent workflows or game engines. Some calculation unit tests exist, but end-to-end behavior remains untested.

Prioritize movement physics while respecting the requested gameplay style.

## Workflow
1. Identify the engine and version, dimensionality, units, character mass and height, and intended style. Check the project first and state assumptions for missing values.
2. Work in SI units (m, kg, s). Convert at engine boundaries.
3. Read the relevant reference.
   - Walking, running, stopping, turning, jumping, falling: `references/movement.md`
   - Balance and ragdolls: `references/reactions.md`
   - Acrobatics and parkour: `references/acrobatics.md`
   - Fictional abilities: `references/fictional-powers.md`
   - Running and jumping: `references/running-jumping.md`
   - Eyes, shoulders, limbs, and whole-body coordination: `references/body-coordination.md`
   - Hair and secondary motion: `references/secondary-motion.md`
   - Quality checks and profiling: `references/motion-quality.md`
   - Research references: `references/research.md`
   - Roblox Studio and Luau: `references/roblox.md`
   - Terrain adaptation and retargeting: `references/terrain-retargeting.md`
   - Configuration and compatibility: `references/configuration.md`
   - Profiling and visual review: `references/profiling.md`
   - Roblox examples and test course: `examples/roblox/README.md`
   - Engine integration: `references/engines.md`
   - Troubleshooting movement: `references/debugging.md`
4. Use `scripts/physics.py` for reference calculations.
5. Verify results at 30, 60, and 144 rendering FPS where practical, keeping the physics step constant. Report untested behavior.

## Motion quality

For high-fidelity movement, coordinate the root, pelvis, spine, shoulders, limbs, feet, head, and eyes. Use secondary simulation only where it supports the primary motion. Check contact stability, joint limits, continuity, and performance on the target rig. Do not promise perfect realism without engine validation.

## Principles
- Model changes in velocity through forces or impulses.
- Account for ground friction and distinguish physical constraints from gameplay adjustments.
- Apply consistent physical rules to players and NPCs, with appropriate parameters.
- Use fixed simulation steps and interpolate visuals where appropriate.
- Distinguish physical laws, biomechanical estimates, and gameplay tuning.

## Movement validation
- Check whether APIs expect velocity, displacement, force, or impulse.
- Confirm axes, scale, and time units.
- Test rest, acceleration, stopping, direction changes, edges, and slopes when relevant.
- Compare position and velocity after equal simulated time at different rendering rates.
- Record assumptions, tolerances, and measured results.
- Preserve existing controls and style unless the task requires changes.
