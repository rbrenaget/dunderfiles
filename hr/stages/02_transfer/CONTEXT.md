# 02_transfer — receive a desk from another office

One job: unpack a desk package from another office, recast it in this office's theme, and check what it needs here.

## Inputs
- Working: the package the human names (`<desk>.desk.tgz` from `desk-export.sh`, or a desk folder); once unpacked, `../<desk>/desk.md` and `../<desk>/_shared/toolbox.md`
- Reference: `../office.md` (`theme:`, `interface:`), then `../themes/<theme>/cast.md` § cast sheet
- Reference: `../_shared/casting.md` § Casting rules
- Reference: `../_shared/icm-rules.md` § Portability
- Reference: `../staff.md` (taken characters, overlapping desks)
- Reference: `../VERSION`, `../CHANGELOG.md` § Desk migration (only the versions between the desk's `template:` and this office's)

Do NOT load: the arriving desk's stages and templates (03 reads those), other desks.

## Process
1. Check the staff table: a desk here that already covers the same job → stop and ask the human (merge, rename with `--as`, or drop the package).
2. `../scripts/desk-import.sh <package> [--as <desk>]`. It refuses a folder clash and compares versions. Another interface → compare with `../_shared/icm-rules.md` § Portability and list what the desk must change. An older `template:` → the § Desk migration entries it missed go to 03. A newer one → stop: this office updates first (skill `office-update`).
3. Pick a `<job-slug>` for the job in `desk.md` and copy `_templates/hire/02_transfer.md` into `personnel/<job-slug>/`.
4. Recast: `cast_from` is this office's theme and the character is not taken → keep it. Otherwise shortlist up to three characters for its `casts_for`, per `casting.md`; no convincing fit → `character: ask`.
5. Walk `desk.md` § Needs and `_shared/toolbox.md`: for each need, does it exist on this machine and office (repo path, CLI, connector, skill, vault)? Record present, missing (with the row's fallback), or to adapt.
6. `../scripts/desk-export.sh --check <desk>`: references outside the interface that § Needs does not cover go into the transfer page as findings.
7. Fill the transfer page and stamp it (`../scripts/stamp.sh <page> --model <your model id>`). The cast fields in `desk.md` and the staff table change at the gate, not before.

## Outputs
- `../<desk>/` (unpacked, unchanged)
- `personnel/<job-slug>/02_transfer.md` (`status: draft`, stamped)

## Human check — Gate B
Pick the character and settle each missing need (provide it, accept the fallback, or note the adaptation). Set `status: approved`; HR then writes the cast fields into `desk.md` (`cast_from` = this theme; a recast is not a factory change, `version` stays), runs `../scripts/staff.sh`, and asks for 03.
