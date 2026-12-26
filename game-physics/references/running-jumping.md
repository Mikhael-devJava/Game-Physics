# Running and jumping

## Running
Treat the body as a coordinated system. Adapt the motion to speed, acceleration, slope, character proportions, and the intended style.

- Distinguish stance, toe-off, flight, and swing. Track contact separately for each foot. Running can include a flight interval with neither foot grounded.
- During stance, allow the ankle, knee, and hip to absorb and return motion. Avoid locking the knee or prescribing one foot-strike pattern for every runner.
- Move the swing thigh forward from the hip, allow the knee to flex for clearance, then extend toward the next contact without snapping straight.
- Coordinate arm swing with the opposite leg. Allow modest pelvis and torso rotation and shoulder movement with speed-dependent amplitude. Avoid rigidly rotating the entire torso as one piece.
- Derive stride timing from actual travel speed and available animation data. Check that planted feet remain stable relative to the supporting surface, including moving platforms.
- For starts, stops, and turns, adjust lean, step placement, and timing together. Limit changes to what the current pose and contacts can support.

## Jumping and landing
1. Prepare with a weight shift and joint flexion suited to the requested jump.
2. Extend through the supporting leg during takeoff. Start the airborne trajectory from the actual takeoff state.
3. In flight, preserve center-of-mass motion under the chosen forces. Allow arms and legs to change pose and redistribute rotation. Do not use limb animation to arbitrarily move the center of mass.
4. Prepare the feet for the predicted landing surface. Check reachability and clearance.
5. On contact, distribute deceleration through ankles, knees, and hips. Recover from the resulting pose and velocity.

For a simplified vertical jump, launch speed is sqrt(2*g*h) for height h under constant gravity without drag. Use the engine's actual gravity and distinguish center-of-mass rise from foot clearance. Validate against the simulated trajectory.

## Review
Inspect slow motion and normal speed. Look for foot sliding, knee snapping, hovering, abrupt velocity changes, and exaggerated upper-body oscillation. Compare several speeds and character proportions.
