---
icm_conventions: 2af74c5d65d2   # upstream _core/CONVENTIONS.md commit this digest follows (2026-03-04)
icm_compared: never            # date of the last line-by-line comparison by the skill icm-sync
---

# ICM rules — how every desk is built

The office's working digest of the Interpretable Context Methodology (Van Clief & McDermott, arXiv:2603.16021, MIT). The canonical rules live in `_core/CONVENTIONS.md` of github.com/RinDig/Interpretable-Context-Methodology; this digest defers to them. HR builds desks from it (`02_onboarding`) and reviews desks against it (`03_performance-review`). Method in depth: skill `icm-architect`, when installed.

## The idea
The folder structure is the agent architecture. One agent reading the right files at the right moment does the work of a multi-agent framework: stage numbering is the sequence, folder hierarchy scopes the context, files on disk are the state, and one stage's output is the next stage's input. Anyone can open a folder and see where the work stands. ICM fits sequential, human-reviewed, repeatable work; real-time agent-to-agent loops and automated mid-run branching need a framework instead.

## Five layers
Load top-down; stop as soon as the step has what it needs.

| Layer | File | Answers | Budget |
|---|---|---|---|
| L0 | `desk.md` + `AGENTS.md` (`CLAUDE.md` imports both) | Who am I, where am I? | `AGENTS.md` ≤ 60 lines, routing only |
| L1 | desk `CONTEXT.md` | Where do I go? | one screen: the pipeline |
| L2 | `stages/NN_name/CONTEXT.md` | What do I do? | ≤ 80 lines: the contract |
| L3 | `_shared/`, shelves such as `knowledge/` | What rules apply? | ≤ 200 lines per file: the factory |
| L4 | `<units>/<id>/` | What am I working with? | per unit: the product |

A stage's full load, from L0 down to its inputs, lands around 2k–8k tokens. More means the stage does two jobs or its Inputs are loose.

## Anatomy of a desk
```
<desk>/                    named after the job, never the character (casting.md rule 4)
├── desk.md                identity and passport: job, cast fields, version, product folder, needs from outside
├── AGENTS.md              where things live, route by what just happened, rules that never bend
├── CLAUDE.md              two lines: @desk.md and @AGENTS.md (never a second copy)
├── CONTEXT.md             the pipeline in one screen: stages, gates, a unit on disk, the status rule
├── stages/NN_name/        CONTEXT.md only: the contract; outputs go to the unit folder
├── _shared/               factory: toolbox.md, style guide, rules digests
├── _templates/            the unit header + one template per stage output
├── scripts/status.sh      status from files on disk (+ scripts for repeated chores)
├── .gitignore             private data stays local: customer data, proprietary assets, secrets
└── <units>/<id>-<slug>/   product: the unit header + one NN_<artifact>.md per stage
```
A desk may add one level inside a unit when the unit is worked in passes (`tickets/<id>/rN/`).

## The stage contract
Every `stages/NN_name/CONTEXT.md`, in this order:
- `# NN_name — the job in five words`, then `One job: …`
- **Inputs**: exact paths, Working (this unit) and Reference (every run), the section named when a file is long, then one `Do NOT load:` line for what an eager agent would wrongly pull in.
- **Process**: numbered and short, ending with "copy the output template and fill it". Constraints live in L3 files; the contract points at them.
- **Outputs**: the file path and its starting `status: draft`.
- **Human check — Gate X**: one concrete act the human performs, then `status: approved`.
- Optional: **Checkpoints** (a creative stage pauses mid-way for steering), **Audit** (check → pass condition, run before saving).

## Rules
1. **One job** per stage and per folder; the folder's `CONTEXT.md` says which.
2. **Gates**: each stage ends at one human check. Outputs move `draft` → `approved` (a desk may add a final state, such as `posted`). This is the one deliberate repeat: every desk restates it in its own never-bend list, so a tool that loads only the desk's `AGENTS.md` still stops at gates.
3. **Edit surface**: outputs are plain markdown; the next stage reads whatever the human saved.
4. **Factory vs product**: stable rules in `_shared/` and shelves, per-unit work in `<units>/`. Contracts point at the factory; the factory never points at a stage; no desk points into another desk.
5. **One home per fact**: link instead of copying. Desk facts live in the desk, office facts in `../office.md` and `../_shared/`, knowledge shared across desks in `../library/`, team process in its own source (Notion…), mirrored as a digest that names the source and defers to it.
6. **Status is derived** from files by `scripts/status.sh`, never tracked by hand.
7. **Generated files** (`INDEX.md`, the staff table) say they are generated and are rebuilt by their script.
8. **Copy, don't start blank**: a new unit is a copy of `_templates/`; a new desk is a copy of `../_templates/desk/`.
9. **Docs over outputs**: agents learn how to work from contracts and `_shared/`, never from past outputs.
10. **Real stages only**: three real stages beat seven imagined ones; a stage appears once the work has repeated.
11. **Versions and provenance**: `../VERSION` is the template version the office runs; `desk.md` says the desk's own factory revision (`version`, +1 on every factory change) and the template version it conforms to (`template`). Every stage output is stamped by `../scripts/stamp.sh` with `desk_version`, `office_version` and `model`, so any result can be traced to the contracts and model that produced it. A desk behind the office catches up through an HR review of `../CHANGELOG.md` § Desk migration.
12. **Gated moves**: renaming or moving anything another file, script or tool points at needs a migration map the human approves; then rename (or copy), verify file count and hashes, and only then remove.

## Portability — a desk travels between offices
A desk is a folder another office can import with `../scripts/desk-import.sh`. It touches its office only through this interface (version 1, the `interface:` field of `../office.md` and `desk.md`):

| From the desk | What the desk relies on |
|---|---|
| `../AGENTS.md` § House rules | gates, persona, languages, lanes, private data |
| `../office.md` | the human's name and title, languages, memos folder, brain |
| `../staff.md` | who else works here (reception routes, memos address desks) |
| `../VERSION`, `../CHANGELOG.md`, `../scripts/stamp.sh` | versions, desk migrations, output stamps |
| `../library/` (index, shelves, `inbox/`), `../scripts/library.sh find`, `reuse` | the shared library: read, search, propose (`library.md`) |
| `../_shared/` (`persona.md`, `casting.md`, `memos.md`, `icm-rules.md`) | how to play, cast, hand work on, be built |
| `../_templates/memo.md`, `../scripts/memos.sh`, `../scripts/status.sh` | writing and listing memos, office status |
| `../<desk>/`, `../_templates/desk/`, `../themes/`, `../scripts/staff.sh`, `../scripts/desk-*.sh` | HR only: it builds, reviews and moves the other desks |

Everything else outside the folder (another desk, a repo or vault on the human's machine, a CLI, a connector) is a **need**: a row in `desk.md` § Needs, with what to do when it is missing. A desk never names its character outside `desk.md` (casting.md rule 5), so another theme recasts it without touching its files.
`../scripts/desk-export.sh` packs the factory only: the product folder (`units:`), gitignored files and secrets stay home, and every reference outside the interface is listed for the human to check.

## Naming
- Stage folders `NN_kebab-name`; stage outputs `NN_<artifact>.md`; units `<id>-<slug>/`. Two stages may share a number when they are alternative routes to the same step (`02_onboarding`, `02_transfer`).
- Underscore folders (`_shared/`, `_templates/`) are about the desk, not the work.
- `{{PLACEHOLDER}}`: filled once, when HR hires the desk. `{field}`: filled per unit, by the desk.

## Review checklist
| Check | Pass condition |
|---|---|
| Walk test | from `AGENTS.md`, a realistic request reaches its stage contract in ≤ 2 more reads |
| Load | entry + contract + inputs ≈ 2k–8k tokens |
| Contracts | every stage has Inputs (exact paths, Working/Reference, `Do NOT load`), Process, Outputs, one Human check |
| Paths | every path in every contract exists, or is a `<unit>` pattern |
| Status | `scripts/status.sh` matches what the product folders hold |
| Sizes | `AGENTS.md` ≤ 60 lines, `CONTEXT.md` ≤ 80, `_shared/` files ≤ 200 |
| Lean routing | `AGENTS.md` and `CONTEXT.md` route; rules beyond the never-bend list live in `_shared/` |
| One home | no rule or fact stated as authoritative in two files (the gate rule excepted, see Rules §2) |
| Toolbox | `_shared/toolbox.md` says what the agent runs, what the human runs, what waits for approval |
| Persona | deliverable templates and style guides carry no character voice (`persona.md`) |
| Portable | the character appears only in `desk.md`; `../scripts/desk-export.sh --check <desk>` lists no reference outside the interface that § Needs does not cover |
| Data | folders with customer data are gitignored; shared shelves hold none |
| Versions | `desk.md` has `version` and `template`; `template` = `../VERSION`, or the review lists the § Desk migration items still open; every output template carries the three stamp fields, every stage contract ends by stamping; `../scripts/stamp.sh --check <desk>` lists nothing unexplained |
| Placeholders | `grep -rnE '\{\{[A-Z][^}]*\}\}' <desk>` finds nothing (a bare `{{` would also hit the escaped braces of Python format strings) |
