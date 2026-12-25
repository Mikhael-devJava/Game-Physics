# Movement

## Ground
- On level ground, horizontal acceleration due to static friction satisfies `|a| <= mu*g` when no other horizontal forces act. On slopes, calculate the normal force and gravity along the slope separately.
- Stopping distance is `d = v² / (2*mu*g)` for constant deceleration on level ground. With zero friction, friction cannot stop the body.
- Minimum turning radius under the same assumptions is `r = v² / (mu*g)`. Lean angle is `atan(v²/(r*g))`.
- Static equilibrium on a slope requires `tan(angle) <= mu`.
- Braking and turning share the friction limit: `sqrt(a_t² + a_n²) <= mu*g` on level ground.

## Air
- Jump launch speed is `v0 = sqrt(2*g*h)`, with ascent time `v0/g` under constant gravity and negligible drag.
- Quadratic drag acceleration is `a = -(rho*Cd*A / (2m)) * |v| * v` relative to the air.
- Terminal speed in vertical fall is `sqrt(2*m*g / (rho*Cd*A))` under this drag model.
- Without external horizontal forces, horizontal center-of-mass velocity remains constant.

## Landing
- Average ground force is approximately `F = m*g*(1 + h/d)` for a vertical fall from rest over height h, followed by stopping over downward distance d.
- Smaller stopping distances increase force. Use the estimate to inform animation and validate it against simulation.

## Animation weight
Anticipate acceleration, lean in proportion to acceleration, and synchronize strides with distance traveled. Use foot IK where available to reduce sliding.
