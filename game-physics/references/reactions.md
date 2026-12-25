# Reactions

## Balance
The capture point approximation is `x_c = x + v*sqrt(h/g)`, where h is center-of-mass height. It assumes a simplified inverted pendulum model. If the point lies within the support area, the character may recover in place. Otherwise, check whether a recovery step is reachable.

## Active ragdolls
- Use joint motors with bounded torque and damping.
- For a simplified rotational controller, `torque = kp*error - kd*angular_velocity`. Critical damping depends on effective inertia.
- Respect joint limits and ensure segment masses sum to the character mass.
- Blend from the physical pose into a compatible recovery animation.
