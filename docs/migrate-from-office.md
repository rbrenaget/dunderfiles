# Migrate a desk from a 0.2.0 office

Set up a separate Agent Home checkout. Keep the 0.2.0 office working in its
existing checkout. Its desks still use the office scripts, configuration and
shared files. If the office installed the library's pre-commit hook, it needs
the old library script in that checkout. This side-by-side setup is the
migration path for 1.0.0.

## Choose a desk

Start from its `AGENTS.md`, `desk.md` and stage contracts. Record the desk's
entry points, inputs, outputs and external dependencies. Note references to
`office.md`, `staff.md`, the office rules and templates, library shelves,
memos and shared tools. Resolve any custom paths, including library or memo
folders stored outside the checkout. The registry needs only the new
workspace's routing details.

## Build the standalone workspace

1. Use `icm-architect` in restructure mode. Show the proposed layout and
   dependencies, and get approval before copying.
2. Copy the contracts, templates and reference files required for future
   runs. Turn inherited rules into local instructions where the desk uses
   them. Put persona and deliverable language in the workspace if relevant.
   Put gates and provenance alongside the stages that use them. Replace
   office-wide handoffs with an explicit destination and format where the
   workflow requires a handoff.
3. Replace calls to office-specific status, stamp, memo and library tools
   with the local process described in the contracts. Name any external
   project or tool that a stage still needs and how to proceed if it is
   unavailable. Check that copied ignore rules keep private working data
   out of Git.
4. Keep the source desk, library notes, memos, previous outputs and their
   stamps in the original office. If a new run needs a particular reference
   or working input from there, decide how to carry it forward as part of
   the approved migration for that desk.

## Verify and register

Check copied files against their source and review any intentional edits.
Open the destination as a fresh session. Walk a representative request from
its `AGENTS.md` through the relevant stage, check that its inputs and checks
resolve, and confirm the workspace can run without the old office being
loaded. Then [register the workspace](../README.md#register-an-agent).
