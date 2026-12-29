# w16-engine

An 8 litre W16 with four turbos, written in canonical Arc 0.1.0 (`arcl 0.1.0`). Every moving part of the crank and valve train follows one number, the crank angle `turn`.

We build the agents that build the machines that build the world, so that more people get to build and more places get the pump. Its part: show that a machine with hundreds of parts can be text that a person or an agent reads, changes and checks.

## Where things are

| Path | Holds |
| --- | --- |
| `package.arcl` | package manifest (`deps: ["std"]`, `grants: []`) |
| `common.arcl` | shared refined types, `polar`, `tube_wall`, row/pair offset helpers, and piston ring clearance math |
| `choices.arcl` | typed designer choice bundles (`EngineDuty`, `CylinderChoices`, `CrankChoices`, `ValvetrainChoices`, `PackagingChoices`, `TurboChoices`, `MaterialChoices`, `EngineChoices`) |
| `calc/layout.arcl` | `EngineLayout`: single source of truth for TDC, travel, 8.05 L capacity, 9.0:1 compression, bore wall, pin angles, cam ramp/nose, and seat widths |
| `calc/pose.arcl` | `CylinderPose` and `ValvePose` kinematics |
| `bottom/` | `block.arcl`, `crank.arcl`, `piston.arcl`, `rod.arcl`, `wheel.arcl` |
| `top/` | `valve.arcl`, `plug.arcl`, `cam.arcl`, `head.arcl`, `bank.arcl` |
| `induction/` | `turbo.arcl`, `pipes.arcl` |
| `assembly.arcl` | `SealPlate` and `W16Engine` |
| `golden.arcl` | `W16Spec` (with `rod_l = 148 mm` in one obvious place) and defaultable `Golden(turn: 0 deg, spin: 0 deg)` |
| `second_duty.arcl` | `ShortStrokeSpec` and `ShortStrokeW16` (6.5 L variant proving parametric design) |
| `verify_laws.arcl` | dual-track `prop` and `test` checks covering all migrated rules and the 148 mm vs 152 mm rod interference |
| `docs/numbers.md` | where the numbers come from |
| `docs/clashes.md` | the result at each crank angle |
| `docs/limits.md` | what is not checked, and what is missing |
| `.github/assets` | the pictures and the film in the README |

## Around it

| Repository | How it connects |
| --- | --- |
| [arc](https://github.com/Archee-Studio/arc) | the language it is written in, and the command that checks and builds it |
| [gearbox](https://github.com/Archee-Studio/gearbox) | a smaller machine in Arc, with its strength worked out |

## Rules

- `just check`, `just test`, and `just gate` must pass. Fix the geometry, not the check.
- A number is `given` with its source, `measured` from a model/test, or `assumed` with its reason.
- Say what is not checked. This is a worked example, not an approved design.
- No comments (`//` or `#`) in `.arcl` code. Use `///` docstrings on `pub` items only. No car brands in the design.
- Keep every `.arcl` file under 18 KB / 5,000 tokens.
- Commits and pull request titles read `type(scope): what changed`, for example `fix(piston): narrow the top land`.
- Commits, pull requests and issues credit people only.

## Check

`just verify` needs [just](https://just.systems) and Arc 0.1.0. Set `ARC` to its path if it is not on yours.
