---
name: office-setup
description: Set up or re-theme this agent office. Picks the theme the desks are cast from (The Office, neutral, or any universe the user names: a series, film, book, game, historical period), writes office.md, casts reception, HR and the librarian, recasts every desk, and sets the optional library sync and publication. Use when office.md says theme none, on a fresh clone of agent-office, or when the user wants to change the theme, the office name, their title, the languages or where memos go.
---

# office-setup

Turns a fresh copy of agent-office into the user's office, or re-themes an existing one. It writes `office.md`, at most one new `themes/<slug>/cast.md`, the cast fields of each desk's `desk.md` (`character`, `role`, `voice`, `cast_from`), and the staff table through `scripts/staff.sh`. Nothing else: no desk folder is renamed, no other desk file is touched (`_shared/casting.md` rule 5).

Paths below start at the office root. Chat with the user in their language from the first message; files stay in English unless they choose otherwise.

## 1. Read where things stand
- `office.md`: `theme: none` → first setup; anything else → a change (re-theme, or settings only).
- `ls themes/` (skip `_template`), each theme's frontmatter: the themes on offer.
- `scripts/staff.sh --check`, then every `*/desk.md` frontmatter: the desks to cast, their `casts_for`.

## 2. Interview (a few questions at a time; use AskUserQuestion when available)
1. **Theme**: one of `themes/*`, any universe the user names, or `neutral` (no characters: `persona: off`). In a change, say what a new theme means: every desk is recast, its files stay as they are.
2. **Office name** (default: the theme's `office:`), **what to call the user** (`human`), **their title** (default: the theme's `human_title`).
3. **Languages**: chat (`language`), deliverables (`deliverables_language`).
4. **Memos**: in the office (`memos`, the default) or in a notes vault (an absolute path, e.g. `~/brain/Office/Memos`); **brain**: a notes vault desks may read, or `none` (`_shared/memos.md`).
5. **Library** (`_shared/library.md`): where it lives (`library`, the default, inside the office; or an absolute path). Then, both optional and off by default: **sync** (`none`, or `git`: a private remote, every push approved) and **publish** (`none`, `quartz-tailscale` when the machine stays on, `quartz-cloudflare` when it does not; the latter needs `sync: git`). Say plainly what each needs; company content may not be allowed on a personal cloud account, so `none` is a fine answer.
Settings only (no theme change) → skip to step 5 with the cast unchanged.

## 3. A new universe → write its cast sheet
Copy `themes/_template/cast.md` to `themes/<slug>/cast.md` (`<slug>`: kebab-case of the universe) and fill it:
- One real character of the work per archetype row; minor characters welcome, no invented ones. A row without a convincing fit stays empty. Keep the "Casts well for" wording exactly.
- Frontmatter: the workplace (`office:`), the boss's title (`human_title`) and the boss (`human_character`, reserved for the user), `reception:` and `hr:` taken from their rows.
- Voice: 3–6 words a reader of the work would recognise. Flavour: places and running jokes a desk may mention, and what stays off limits (real people, cruel jokes, spoilers the user wants to avoid).
- Fill every `{{…}}`; `grep -nE '\{\{[A-Z][^}]*\}\}' themes/<slug>/cast.md` prints nothing.

**Gate 1**: show the sheet; the user edits or approves it. Nothing is cast before.

## 4. Cast
- Reception: the theme's `reception:` and its voice. HR: the theme's `hr:`. The librarian is cast like any other desk.
- Every other desk: per `_shared/casting.md` (match `casts_for` with "Casts well for", job first, one character per desk, the human's character reserved). Same theme as `cast_from` and the character still free → keep it.
- Show one table: desk, current character, proposed character (role, voice), fit (job / stretch: trait only / ask).

**Gate 2**: the user approves or changes the picks. A desk they leave open keeps `character: ask`.

## 5. Write
1. `office.md`: every field of its frontmatter (`theme`, `persona`: `off` for neutral and `on` otherwise unless the user says so, `office`, `human`, `human_title`, `reception`, `reception_voice`, `language`, `deliverables_language`, `memos`, `brain`, `library`, `sync`, `publish`); keep `interface`. A library path outside the office → move the empty `library/` skeleton there (ask first).
2. Each `desk.md`: `character`, `role`, `voice`, `cast_from` (= the theme slug). Nothing else in the desk.
3. A memos path outside the office → create the folder if it is missing (ask first when it is inside a vault).
4. `scripts/staff.sh`, then `scripts/library.sh heal` (indexes). In a git repository, offer `scripts/library.sh hook` so every commit heals the library first.
5. `publish` other than `none` → point to `_shared/library.md` § Sync and publication; setting it up is manual for now, so list the steps the user will run and do not claim it is live.

## 6. Verify
- `grep -n '^theme: none' office.md` prints nothing; `scripts/staff.sh --check` is up to date; `scripts/status.sh` runs.
- `grep -rnE '\{\{[A-Z][^}]*\}\}' office.md themes/<theme>/` prints nothing.
- Answer as the receptionist, in character (or plain with `persona: off`): one line greeting the user by name and title, naming the desks on duty.

## 7. Hand over
Tell the user, in a few lines: what was written, how to hire a first desk (open a session in `hr/`, describe the recurring work), how to bring a desk from another office (`scripts/desk-import.sh <package>`, then HR). Offer `git add -A && git commit` and wait for their yes; never push. If `origin` is the agent-office template, offer `git remote rename origin template` so the skill `office-update` can fetch new versions later, and let the user add their own `origin`.
