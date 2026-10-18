# The library — the office's second brain

One shared shelf of plain markdown notes that every desk reads and no desk writes directly. The desk `librarian/` files what comes in, keeps it healthy and reorganises it; `../scripts/library.sh` does everything mechanical, at no token cost. Its location is `library:` in `../office.md` (default `library/`); notes are written in `language`.

## Layout
| Path | Holds | Written by |
|---|---|---|
| `sources/<batch>/` | files of a batch being ingested, converted to markdown, and `_inventory.md` (what came in, from where, with which hash). Staging only: a filed file leaves it | `library.sh ingest` |
| `inbox/` | proposals: a note a desk wants in the library, a reorganisation waiting for its gate | any desk |
| `reference/`, `how-to/`, `explanations/`, `decisions/`, `known-issues/`, `journal/`, `people/`, `maps/` | the shelves: one note per fact | the librarian, after a gate |
| `index.md`, `<shelf>/index.md` | the catalogue: shelves and counts; one line per note | `library.sh index` (generated) |
| `log.md` | one line per operation, append-only | `library.sh` |
| `redirects.md` | every note's id, path and former paths | `library.sh heal` (generated) |
| `_reports/` | health reports | `library.sh lint` (generated) |

Originals are never touched: ingesting reads a file where it is and stages a converted copy.

## A note
The file name is the note's `id` (kebab-case, unique in the library), so moving a note between shelves never breaks a `[[id]]` link.

```yaml
---
id: rotation-cles-intake
title: "Rotation des clés d'intake"
type: how-to          # reference | how-to | explanation | decision | known-issue | journal | person | map
state: validated      # draft | proposed | validated | stale | superseded | archived
summary: "Une phrase : ce que la note apporte, pour l'index"
owner: human          # a desk folder, or human
source: "~/Downloads/runbook.pdf"   # where it came from: a path, a URL, or the desk unit that produced it
access: office        # local (never leaves this machine) | office | shareable
created: 2026-10-18
review_by: 2027-01-18 # optional: past it, the note turns stale
aliases: [Runbook intake]           # former names and titles: links to them still resolve
moved_from: []        # former paths, filled by library.sh
desk_version: 1       # provenance: who filed it, with what (stamp fields)
office_version: 0.2.0
model: rule           # rule, or the model that classified it
---
```
Type → shelf: reference → `reference/`, how-to → `how-to/`, explanation → `explanations/`, decision → `decisions/`, known-issue → `known-issues/`, journal → `journal/`, person → `people/`, map → `maps/`. A shelf may hold sub-folders once it grows (below).

## Lifecycle
`draft` → `proposed` (in `inbox/` or a batch manifest) → **the human's gate** → `validated` → `stale` (set by `heal` once `review_by` has passed) → `superseded` (a newer note names it in `supersedes`) or `archived`. Decisions are never edited, only superseded. Only the human moves a note to `validated`, by approving the batch that files it.

## Reading it (every desk)
1. `index.md`, then the one shelf index the step needs, then the note. Never a whole shelf.
2. Or search: `../scripts/library.sh find <words> [--type T] [--shelf S] [--state S]` (no model, any size).
3. A note that helped: `../scripts/library.sh reuse <id> --desk <desk>`. Reuse counts as a review (KCS).
`state: stale` → use it with care and say so; `superseded` → follow `superseded_by`.

## Proposing to it (every desk)
A desk never writes on a shelf. It writes `inbox/<YYYYMMDD>-<desk>-<slug>.md` with the full frontmatter, `state: proposed` and `owner:` itself, then says so in its stage output. The librarian files it with its next batch, after the human's gate. A good answer worth keeping goes the same way.

## What fixes itself, and what waits
| Tier | What | How |
|---|---|---|
| **Automatic** | broken links (found again by id, alias or former path), moved notes (former path recorded, links rewritten, `redirects.md`), indexes, `stale` after `review_by`, missing `id`/`state` | `library.sh heal`, after every filing and, with the hook, before every commit; logged in `log.md`, undone with git |
| **Batch** | reclassify, merge near-duplicates, split a long note, add a sub-folder when a shelf passes about 150 notes, add a map | proposed in a reorganisation lot; one approval applies it, struck lines are skipped |
| **Gate** | delete anything, change a validated note's content, set `access: shareable`, touch an original | an explicit yes, every time |

## Privacy
No customer names, emails, IPs or raw events, ever (house rule); `library.sh lint` flags emails and IP addresses. `people/` holds professional facts only. `access: local` notes stay out of any sync or publication.

## Sync and publication (optional)
Chosen in `office-setup`, recorded in `../office.md`; off by default. Git stays the source of truth in every option.
| `sync:` | What |
|---|---|
| `none` | the office lives on this machine only |
| `git` | a private git remote; the human approves every push |

| `publish:` | What | Needs |
|---|---|---|
| `none` | no HTML site | |
| `quartz-tailscale` | Quartz builds the library to HTML, `tailscale serve` shows it to your tailnet only | the machine switched on |
| `quartz-cloudflare` | Quartz built from the git remote, hosted on Cloudflare behind Cloudflare Access | `sync: git`; a Cloudflare account |

Publication honours `access`: only `office` and `shareable` notes are built, never `local`. Setting it up is manual for now (Quartz, Tailscale and Cloudflare docs); this file is where a later version will describe it step by step.
