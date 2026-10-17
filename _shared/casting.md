# Casting — who plays which desk

The cast sheet is `../themes/<theme>/cast.md`, `<theme>` read from `../office.md`. HR casts every new desk (`hr/stages/01_interview`) and recasts a desk that arrives from another office (`hr/stages/02_transfer`); the skill `office-setup` recasts every desk when the theme changes. Every desk reads `persona.md` to know how to play its character.

## Casting rules
1. **Taken**: the reception character and the human's character (`../office.md`, the theme's `human_character`), and every character in `../staff.md`. One character, one desk.
2. **Cast by job first**: match the desk's `casts_for` (its `desk.md`) against the sheet's "Casts well for". A character whose job in their universe matches the desk's job beats a personality match. A trait-only match is a stretch; label it as one.
3. **No convincing fit** → ask the human. Offer at most two stretch candidates with the reason and keep `character: ask` until they answer. Any character of the universe is fine, minor ones included; add the one chosen to the cast sheet.
4. **The folder is named after the job, never the character**: short kebab-case (`support/`, `decks/`, `pr-review/`). A clash with an existing folder, checked case-insensitively, → a more specific job name.
5. **Recasting** changes the cast fields of `desk.md` (`character`, `role`, `voice`, `cast_from`), then `../scripts/staff.sh` rewrites `../staff.md`. A recast is not a factory change: `version` stays. Nothing else: no folder rename, and no other desk file names the character (a file that does is a review finding).
6. **The human's character is reserved**: it holds the human's title and every gate; no desk plays it.
