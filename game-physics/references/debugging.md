# Movement debugging

- Tunneling through walls: check speed relative to collider size and timestep. Consider continuous collision detection or sweeps.
- Visual jitter: check interpolation and camera update order.
- Frame-rate dependence: check whether simulation runs per render frame and how delta time is applied.
- Missed jumps: inspect input buffering and grounded state.
- Unstable stacks: check mass ratios, overlapping colliders, and solver settings.
- Floating movement: check scale and gravity.
- Sticking to walls: inspect friction and contact normals.

Reproduce the issue, visualize colliders and velocities, and change one variable at a time.
