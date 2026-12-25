# Engine integration

Check the project version before using these APIs.

## Unity
Run physics logic in `FixedUpdate`. Unity 6 uses `Rigidbody.linearVelocity`; earlier versions use `velocity`. Use `AddForce` with `ForceMode.Impulse` for an impulse. Enable interpolation when appropriate. Consider continuous collision detection for fast bodies.

## Godot 4
Run physics logic in `_physics_process(delta)`. Set `CharacterBody2D/3D.velocity` and call `move_and_slide()` without multiplying velocity by delta. Gravity acceleration is integrated with delta. Rigid bodies support `apply_central_impulse()`.

## Unreal
Use `CharacterMovementComponent` for character movement. Check `JumpZVelocity` and `GravityScale`. Physics-simulating components support `AddImpulse` and `AddForce`. Unreal commonly uses centimeters.

## Custom code
Use a fixed-step accumulator, retain the previous state, and interpolate the rendered state using the remaining accumulator divided by the step size. Bound catch-up work after long frames.
