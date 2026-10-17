# Toolbox — what HR can reach, and what not

## The agent runs itself
| Source | How | Use for |
|---|---|---|
| The office tree | `ls`, `grep -rn`, `wc -l`, reading files | interviews, reviews, the walk test |
| The new-hire kit | `cp -R ../_templates/desk ../<desk>` | stamping a new desk (02_onboarding) |
| The staff table | `../scripts/staff.sh` (rewrites `../staff.md`), `--check` (stale?) | registering a desk after a hire, a transfer or a recast |
| Stamps | `../scripts/stamp.sh <page> --model <id>`; `--check [desk]` | every personnel page; a review lists the desk's unstamped or outdated drafts |
| Desk packages | `../scripts/desk-import.sh <package> [--as <desk>]`, `../scripts/desk-export.sh <desk>` (`--check`: warnings only) | transfers in (02_transfer) and out |
| Desk status | `../<desk>/scripts/status.sh` | the status check (03) |
| Skill `icm-architect` (optional) | Build mode, forms, the walk test, Restructure mode | interview (01), review (03), restructures |
| Installed skills | `ls ~/.agents/skills ~/.claude/skills ../.agents/skills` | skills a new desk can reuse (01) |
| Memos | `../scripts/memos.sh [desk]` (`../_shared/memos.md`) | a memo handed to HR (01); what waits on a desk under review (03) |

## The human runs, the agent writes the command
The new desk's first real unit (Gate C): HR names the request to give the new desk, in a session opened in its folder, and what a clean first gate looks like.
Sending a desk package to another office: HR gives the path of the `.desk.tgz`; the human moves it.

## Waits for explicit approval
Any edit to an existing desk (only from an approved review or migration map), renames and moves, deleting anything, and a package leaving the office.
