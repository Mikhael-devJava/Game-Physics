# Configuration and compatibility

## Parameters
The Roblox example includes MotionConfig.luau with probe distances, standing speed threshold, IK weight, response rate, gaze settings, and optional animation IDs. Values are starting points in studs and seconds. Tune them to the rig scale and test one parameter at a time.

For other engines, keep a project profile with character height and mass, gravity, speed range, acceleration, contact tolerances, joint limits, and animation source. State units and distinguish authored values from measured ones.

## Installation
Copy the game-physics directory to the agent's supported skills directory. Keep SKILL.md, references, scripts, and examples together. For Roblox example placement, follow examples/roblox/README.md.

## Compatibility record
| Target | Guidance available | Runtime validation |
| --- | --- | --- |
| Roblox R6 | General movement and rig notes | Not tested |
| Roblox R15 | IK, gaze, and test-course examples | Not tested in Studio |
| Unity | General integration notes | Not tested |
| Godot 4 | General integration notes | Not tested |
| Unreal | General integration notes | Not tested |
| Custom engine | Fixed-step and motion guidance | Project dependent |

Update this record with engine version, rig, device, test date, results, and known limitations after actual validation. Documentation alone does not establish runtime compatibility.
