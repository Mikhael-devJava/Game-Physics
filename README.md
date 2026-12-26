# Game Physics

> **Experimental:** This skill has not yet been validated in real agent workflows or game engines. Some calculation unit tests exist, but end-to-end behavior remains untested.

An open-source skill for AI agents working on physically plausible character movement in 2D and 3D games.

## Coverage
- Locomotion, friction, turning, jumping, drag, and landing
- Balance, impact animation, and active ragdolls
- Acrobatics, parkour, and fictional abilities
- Unity, Godot, Unreal,Roblox Studio and custom engines

## Installation
Copy the `game-physics/` directory into your agent's skills directory (for Claude Code, `.claude/skills/`).

## Example requests
- "My character stops running instantly. Give the movement more weight."
- "Create a landing animation that responds to fall height."
- "Add a fictional levitation ability with a smooth transition."

## Tests
    python -m unittest discover -s tests

## Limitations
Biomechanical values are starting points, not measurements. The tests cover calculations, not engine integration.

## License
[MIT](LICENSE)

See [Third-party notices](THIRD_PARTY_NOTICES.md) for attribution status.
