# w16-engine

An 8 litre W16 with four turbos, written in Arc. Every moving part of the crank and valve train follows one number, the crank angle.

We build the agents that build the machines that build the world, so that more people get to build and more places get the pump. Its part: show that a machine with hundreds of parts can be text that a person or an agent reads, changes and checks.

## Where things are

| Path | Holds |
| --- | --- |
| `design/w16.arcl` | the whole engine |
| `design/w16.arql` | the rules it must obey |
| `design/plan.arcl` | the main numbers, once |
| `design/pose.arcl` | where a piston and rod stand at a crank angle |
| `design/valve.arcl` | where a valve stands, and its parts |
| `docs/numbers.md` | where the numbers come from |
| `docs/clashes.md` | the result at each crank angle |
| `docs/limits.md` | what is not checked, and what is missing |
| `.github/assets` | the pictures and the film in the README |

## Around it

| Repository | How it connects |
| --- | --- |
| [arc](https://github.com/Archee-Studio/arc) | the language it is written in, and the command that checks and draws it |
| [gearbox](https://github.com/Archee-Studio/gearbox) | a smaller machine in Arc, with its strength worked out |

## Rules

- `just verify` must pass with 0 clashes at every step. Fix the geometry, not the check.
- A number is `given` with its source or `assumed` with its reason.
- Say what is not checked. This is a worked example, not an approved design.
- No comments in code. No car brands in the design.
- Commits and pull request titles read `type(scope): what changed`, for example `fix(piston): narrow the top land`.
- Commits, pull requests and issues credit people only.

## Check

`just verify` needs [just](https://just.systems) and Arc 0.1.1. Set `ARC` to its path if it is not on yours. It takes a few minutes.
