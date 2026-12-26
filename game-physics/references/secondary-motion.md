# Secondary motion

## Hair and accessories
Choose a method that fits the rig and frame budget. Small accessories may use damped spring bones. Long hair may use guide strands or chains with bending and length constraints and body collision.

- Anchor roots to the head or attachment transform. Preserve rest lengths and constrain bending.
- Drive motion from attachment acceleration, gravity, and optional wind. Tune stiffness and damping to the material and hairstyle.
- Include collision proxies for the head, shoulders, and torso. Test fast turns and landings for clipping.
- Use fixed substeps as needed. Reset or reinitialize after teleports, rig changes, and large time discontinuities.
- For distant characters, reduce strand count or use a cheaper animation layer. Blend levels of detail to avoid visible pops.

## Spring response
For a simple translational spring, acceleration can be modeled as -k*(x - target)/m - c*(v - target_velocity)/m plus external acceleration. Use positive mass and stiffness. Choose an integrator and timestep appropriate for the stiffness. Angular chains need rotational equivalents or an engine solver.

## Validation
Test idle, starts, stops, head turns, jumps, landings, and wind. Look for excessive lag, persistent oscillation, stretching, clipping, and unstable energy growth. Compare equal simulated time across rendering rates.
