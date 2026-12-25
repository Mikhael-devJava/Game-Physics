# Acrobatics and parkour

## Planning
Identify the starting pose, support surface, center-of-mass trajectory, and exit pose. Divide actions into preparation, takeoff, flight, contact, and recovery. Sweep character volumes along the path and cancel if support disappears. Choose a variant compatible with current speed.

## Jumps and rotations
Under constant gravity without drag, `y(t) = y0 + vy*t - g*t²/2`. Preserve horizontal velocity during flight when no external force acts. Plan rotation separately, limit angular speed, and blend into a landing pose.

## Traversal and rolls
Measure obstacle dimensions and exit space. Use reachable hand and foot targets with IK where available. Check the collision capsule each step and provide a fallback if geometry changes.

## Validation
Test varied approach speeds, low ceilings, edges, and moving surfaces. Watch for foot sliding, penetration, and discontinuous velocity.
