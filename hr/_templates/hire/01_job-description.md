---
stage: 01_interview
status: draft          # draft | approved
desk_version: {stamped}  # scripts/stamp.sh fills these three
office_version: {stamped}
model: {stamped}
job: {job-slug}
character: ask         # first name of the cast character, set at Gate A; "ask" until the human names one
desk: {desk}           # the folder, named after the job (_shared/casting.md rule 4)
casts_for: "{archetype}" # the closest "Casts well for" row of the cast sheet
form: pipeline         # pipeline | record library | knowledge bundle (icm-architect forms)
---

# Job description — {job title}

## The job in one sentence
{What comes in, what leaves the office, and for whom.}

## Why a desk
- Recurs: {how often}
- The human stops to check: {where}
- Closest existing desk, and why the work is not theirs: {none | desk + reason}

## Unit of work
- Unit: {ticket, PR, incident, report…}, one folder each: `{units}/<id>-<slug>/`
- Customer or sensitive data in the product: {yes → stays local, gitignored | no}

## Stages
| Stage | Job (five words) | Reads | Writes | Gate: the human… |
|---|---|---|---|---|
| `01_{name}` | | | `01_{artifact}.md` | **A**: |

## Factory (stable, every run)
| File | Holds | Source of truth |
|---|---|---|
| `_shared/toolbox.md` | what the agent runs, what the human runs | this interview |

## Toolbox
- Agent runs: {…}
- Human runs, agent writes the command: {…}
- Waits for approval: {…}

## Needs from outside the office
| Need | Used for | Missing → |
|---|---|---|
| {repo, CLI, connector, vault} | | |

## Skills to reuse
- {skill}: {stage, what for}

## Casting
| Character | In their universe | Fit |
|---|---|---|
| {name} | {role} | {job fit, or "stretch: trait only"} |

## Open questions
- {…}
