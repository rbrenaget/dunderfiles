# Toolbox — what the librarian can reach, and what not

## The agent runs itself
| Source | How | Use for |
|---|---|---|
| The library engine | `../scripts/library.sh ingest`, `file`, `heal`, `index`, `find`, `lint`, `move`, `rename`, `reuse` | every stage; `heal`, `index`, `find` any time (automatic tier) |
| Staged files | `head -60 ../library/sources/<id>/<file>` | classification (01) |
| A small model | Claude Code: Agent with `model: haiku`; another harness: its smallest model | the `?` rows (01) |
| Converters | `docling`, `defuddle`, `pandoc`, `markitdown`, whichever is installed (`desk.md` § Needs) | called by `library.sh ingest` |
| Stamps | `../scripts/stamp.sh <output> --model <id>` | every stage output |

## The human runs, the agent writes the command
Installing a converter: `pipx install docling` (PDF, Office, e-mail, images; downloads models on first use), or `brew install pandoc`. Result → meaning: the command prints the version → rerun ingest on the files the inventory listed as waiting.
Installing the self-healing hook: `scripts/library.sh hook` at the office root (once per clone).

## Waits for explicit approval
Deleting anything (a note, a staged file, a batch), changing a validated note outside an approved batch or lot, setting `access: shareable`, ingesting a folder the human did not name.
