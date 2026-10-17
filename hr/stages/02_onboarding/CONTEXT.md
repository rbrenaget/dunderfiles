# 02_onboarding — build the new desk

One job: stamp the new-hire kit into a desk folder and write its contracts from the approved job description. Runs only when `01_job-description.md` has `status: approved` and a `character:` other than `ask`.

## Inputs
- Working: `personnel/<job-slug>/01_job-description.md` (approved, with the human's edits)
- Reference: `../_templates/desk/` (the kit, every file)
- Reference: `../_shared/icm-rules.md` § Anatomy of a desk, § The stage contract, § Portability, § Naming
- Reference: `../_shared/casting.md` § Casting rules (folder name, cast fields)
- Reference: `../themes/<theme>/cast.md`, the chosen character's row (role, voice)
- Example: one hired desk's `AGENTS.md`, `CONTEXT.md` and a stage contract, never its product folders

Do NOT load: other desks' products, other personnel files.

## Process
1. Take the desk folder name from the job description (`../<desk>/`). Check that it does not exist, case-insensitively; a clash → a more specific job name, per `casting.md` rule 4.
2. `cp -R ../_templates/desk ../<desk>`. Rename `units/` to the unit's plural (`tickets/`, `reviews/`…) and turn `stages/NN_stage-name/` into one folder per stage.
3. Fill every kit placeholder (`{{…}}`) from the job description and delete the kit comment: `desk.md` (job, `transfer_when`, `casts_for`, `units`, `version: 1`, `template:` = `../VERSION`, the cast fields from the cast sheet with `cast_from` = the office's theme, § Needs), `AGENTS.md` (≤ 60 lines, never naming the character), `CONTEXT.md`, each stage `CONTEXT.md` (≤ 80 lines), `_shared/toolbox.md`, the unit header and one output template per stage in `_templates/`, `.gitignore`, `units_dir` in `scripts/status.sh`. Write `CLAUDE.md` with the two lines `@desk.md` and `@AGENTS.md`. Add the `_shared/` files the job description names, each naming its source of truth.
4. Remove what the job does not use; keep `.gitkeep` in the empty product folder.
5. Done when `grep -rnE '\{\{[A-Z][^}]*\}\}' ../<desk>` prints nothing, `../<desk>/scripts/status.sh` runs, and `../scripts/desk-export.sh --check <desk>` lists no reference outside the interface that § Needs does not cover.
6. Register the desk: `../scripts/staff.sh` rewrites `../staff.md` from every `desk.md`.
7. Copy `_templates/hire/02_onboarding.md` into the personnel file, fill it, and stamp it (`../scripts/stamp.sh <page> --model <your model id>`).

## Outputs
- `../<desk>/`, and its row in the staff table
- `personnel/<job-slug>/02_onboarding.md` (`status: draft`, stamped)

## Human check — Gate B
Open `../<desk>/AGENTS.md` and `CONTEXT.md` cold: can you tell what the desk does, where a unit starts, and where it stops for you? Edit in place, set `status: approved`, then ask for 03.
