# dunderfiles

**Limitless agents in a paperless world.** A themeable multi-agent office in plain markdown.

You are the Regional Manager; every agent is an assistant to the regional manager. Each **desk** is one agent: a self-contained folder with numbered stages, plain-markdown outputs and a human gate at the end of every stage, built on [ICM](https://arxiv.org/abs/2603.16021) (the folder structure is the agent architecture). Desks are cast from the theme you pick, The Office or any universe you name, or none at all. It works with any coding agent that reads `AGENTS.md` (Claude Code, Codex, Cursor…).

## Quickstart
```bash
git clone https://github.com/<you>/dunderfiles my-office && cd my-office
```
Open your agent there (`claude`, `codex`…) and ask: "set up the office". The skill `office-setup` asks for a theme, your title, languages and where memos go, writes `office.md`, and casts reception and HR. Next, open a session in `hr/` and describe some recurring work: HR interviews you, casts a character, and builds the desk.

## How it is laid out
| Path | What it is |
|---|---|
| `AGENTS.md` | reception: routes a request to the right desk; house rules |
| `staff.md` | the staff table, generated from each `desk.md` by `scripts/staff.sh` |
| `VERSION`, `CHANGELOG.md` | the template version, and what each version asks of desks |
| `office.md` | **your** settings: theme, your name and title, languages, memos folder, notes vault |
| `themes/` | cast sheets: `the-office`, `neutral`, `_template` for new universes |
| `_shared/` | the office's rules: ICM digest, casting, persona, memos |
| `_templates/desk/` | the new-hire kit every desk starts from |
| `hr/` | hires, reviews and transfers desks |
| `librarian/`, `library/` | the office library and the desk that keeps it: any files in, classified, indexed, filed, self-healing |
| `scripts/` | `status.sh`, `memos.sh`, `staff.sh`, `stamp.sh`, `library.sh`, `desk-export.sh`, `desk-import.sh` |
| `.agents/skills/` | `office-setup` (setup, re-theming), `office-update` (new template version), `icm-sync` (template maintainers); `.claude/skills` is a symlink to it for Claude Code |

Only `office.md`, your desks (and the cast fields of `hr/desk.md`) and `staff.md` are specific to your office; everything else is the same in every copy.

## The library
A second brain shared by every desk, in plain markdown (`_shared/library.md`):
- **Any files in**: point the librarian at a folder; `scripts/library.sh ingest` converts what it can (docling, defuddle, pandoc or markitdown, whichever is installed), rules place known patterns for free, a small model classifies the rest, and you approve the batch before anything is filed. Originals are never touched.
- **Self-healing**: `scripts/library.sh heal` finds broken links again (by id, alias or former path), records moves, marks stale notes and rebuilds the indexes; `scripts/library.sh hook` runs it before every commit. Reorganisations (merges, splits, sub-folders) come as one lot to approve; deletions always need their own yes.
- **At any size**: a root index of shelves, one index per shelf, and `scripts/library.sh find` for search, so no step loads the whole library.
- **Optional**: sync to a private git remote and an HTML site (Quartz, behind Tailscale or Cloudflare Access), chosen in `office-setup`.

## Moving a desk to another office
A desk is portable by design:
- its folder is named after its **job** (`support/`, `decks/`), never after its character;
- its character lives only in `desk.md`, so another office recasts it in its own theme without touching any other file;
- it reaches the rest of the office only through a small interface (`_shared/icm-rules.md` § Portability); anything else it needs is listed in `desk.md` § Needs.

```bash
scripts/desk-export.sh support          # exports/support.desk.tgz: factory only; product, gitignored files and secrets stay home
scripts/desk-import.sh support.desk.tgz # in the other office; then open hr/ to recast it and check its needs
```

## Versions and updates
- `VERSION` is the template version the office runs; `CHANGELOG.md` says, for each version, what changed and what desks must do (§ Desk migration).
- Each `desk.md` carries the desk's own revision (`version`) and the template version it conforms to (`template`).
- Every stage output is stamped (`scripts/stamp.sh`) with `desk_version`, `office_version` and `model`: any result can be traced to the contracts and the model that produced it. `scripts/stamp.sh --check` lists unstamped outputs and drafts made by an older version.
- **Update an office**: skill `office-update`. It merges the new template version (generic files only), then HR reviews each desk against the § Desk migration items it missed.
- **Follow the method**: skill `icm-sync`, in the template repo. It compares `_shared/icm-rules.md` with upstream ICM `_core/CONVENTIONS.md` (the commit it follows is in the digest's frontmatter) and cuts a new version.

Keep generic files untouched in an office (`_shared/`, `_templates/`, `scripts/`, `hr/` factory, skills): office-specific rules go in a desk or in `office.md`, so updates merge without conflicts.

## Principles
- **Gates**: nothing moves to the next stage until you have read the last output; nothing is posted, pushed or sent without your approval.
- **Files are the state**: status is derived from files (`scripts/status.sh`), never tracked by hand.
- **In character in chat, plain in deliverables**: commits, PRs, docs and messages never carry the persona.
- **Private data stays local**: each desk gitignores its product folders when they may hold customer data.

## Harness compatibility
- Entry points: `AGENTS.md` everywhere; `CLAUDE.md` (and each desk's) only imports `AGENTS.md`, `office.md`, `staff.md` or `desk.md` for Claude Code.
- Skills follow the Agent Skills format (`SKILL.md` with `name` and `description`) in `.agents/skills/`; `.claude/skills` points there. A harness without skill support reads the `SKILL.md` that `AGENTS.md` names for the task.
- On Windows, enable symlinks in git (`git config core.symlinks true`, Developer Mode) or copy `.agents/skills` to `.claude/skills`.

## Credits
dunderfiles is released under the MIT License (`LICENSE`). The Office is a trademark of NBCUniversal; this project is an unofficial fan reference and is not affiliated with it.

ICM: Van Clief & McDermott, *Interpretable Context Methodology: Folder Structure as Agent Architecture* (arXiv:2603.16021, MIT). The optional skill `icm-architect` goes deeper into the method.
