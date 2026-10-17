# 01_interview — job description and casting

One job: turn work the human describes into an approved job description and a casting shortlist, or a clear "no desk needed".

## Inputs
- Working: the human's description of the work (chat), or a memo the human hands over (`../_shared/memos.md`); `personnel/<job-slug>/01_job-description.md` once stamped
- Reference: `../staff.md` (who is hired, what each desk covers)
- Reference: `../office.md` (`theme:`), then `../themes/<theme>/cast.md` § cast sheet
- Reference: `../_shared/casting.md` § Casting rules
- Reference: skill `icm-architect`, when installed: § Build mode steps 1–2, and `references/forms.md` § Selection (then only the section of the form you pick)
- Reference: `_shared/toolbox.md` (finding installed skills)

Do NOT load: other desks' stages and products, `../_templates/desk/`, `../_shared/icm-rules.md`.

## Process
1. Check the staff table. A desk that already covers the work → stop and name it; a new stage in that desk may be the answer.
2. Check the ladder: work done rarely, or that fits one saved prompt or skill, gets that recommendation instead of a desk. Stop there.
3. Pick a `<job-slug>` (kebab-case, named after the job) and copy `_templates/hire/01_job-description.md` into `personnel/<job-slug>/`. A memo gets `status: taken` and the personnel file's path in its `## Reply`.
4. Interview a few questions at a time until every section of the job description is filled: the unit of work; one run start to finish; where the human stops to check (each stop is a gate); what stays the same every run (factory) and what is new (product); what leaves the office; what the agent can run and what the human runs; what the desk needs from outside the office (repos, CLIs, connectors, a vault); skills to reuse; whether the product holds customer data.
5. Draft the stages: one job and one gate each, five at most. Name the desk folder after the job (`casting.md` rule 4) and write `casts_for` as the closest "Casts well for" archetype.
6. Cast: shortlist up to three characters by job fit, taken ones excluded. No convincing fit → `character: ask`, at most two stretch candidates, and ask the human to name the desk.
7. Stamp the page: `../scripts/stamp.sh personnel/<job-slug>/01_job-description.md --model <your model id>`.

## Outputs
- `personnel/<job-slug>/01_job-description.md` (`status: draft`, stamped)

## Human check — Gate A
Read the job description as the new hire on day one: could you run stage 01 from it? Edit in place, set `character:` (your pick, or the name you chose) and `status: approved`, then ask for 02.
