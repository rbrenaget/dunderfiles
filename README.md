# dunderfiles

**Agent Home** is a Git repository you open to find and work with your
Interpretable Context Methodology (ICM) agents. Each agent has its own
workspace, with an `AGENTS.md` that explains how to work there. The workspace
can be a folder inside this repository or a Git repository of its own.

From Agent Home, ask for a task in plain language. The session finds the right
workspace in the [agent registry](agents/README.md) and follows its local
instructions. You can also open a session directly in that workspace.

## Set up with your agent

Clone or fork dunderfiles, open an agent session at its root, and paste this
prompt. If you want to create workspaces, install the `icm-architect` skill in
your harness first.

```text
Set up this Agent Home with me. I want a single place to find my ICM agents.
Each agent should also work when I open its own folder directly.

1. Inventory the workspaces
   Read this repository's AGENTS.md and agents/README.md. Look for candidate
   workspaces under agents/, at the roots of neighboring Git repositories,
   and in any other locations I give you. Use the filesystem and Git to
   resolve facts. Look for each workspace's AGENTS.md and the contracts it
   points to. Record its name, what it handles, its local path, and the
   clone URL if the workspace is itself a Git repository.
   Skip dependency folders and leave .env and other secret files unread.
   Use clone URLs that contain no embedded credentials.

2. Bring me the decisions
   Work in rounds. Number each question, give your recommended answer, and
   phrase it so "yes" accepts the recommendation. Ask dependent questions in
   a later round. First settle which workspaces to include and whether any
   new ones are needed. For each new agent, settle its job and whether it
   belongs under agents/ or in a Git repository of its own.

3. Show me the plan
   Show the proposed registry rows and the exact destination of each
   workspace to be created or cloned. Call out any workspace that still
   relies on an old office or on our Agent Home to run. If it needs
   restructuring, show how you would make it usable from its own root.
   Keep the work read-only until I approve the plan.

4. Apply the approved plan
   Use icm-architect for approved new workspaces and restructures. Verify
   each workspace can start from its own AGENTS.md. Then update the
   registry. For each entry, verify that the path resolves from Agent Home
   and that its routing description matches the workspace. Report each
   entry added, each workspace created, and any item still blocked.
   Commit or push only if I ask.
```

## Register an agent

1. For a new agent, use `icm-architect` to create the workspace. Use
   `agents/<name>/` for a folder versioned here, or choose a destination
   for a separate Git repository. An existing workspace can be registered
   at its current path.
2. Open the agent's `AGENTS.md` directly and walk a representative request
   through to the right contract. Keep its required workflows, templates
   and checks in the workspace.
3. Add a row to the [agent registry](agents/README.md). Write paths relative
   to the Agent Home root where practical. For example, `agents/reports`
   identifies a workspace inside Agent Home, and `../reports` identifies a
   neighboring directory. Supply a clone URL when the workspace is the root
   of a separate repository. A registry entry with a clone URL can be
   restored at its listed path when the workspace is missing.

## Share a resource

When several agents can use the same optional reference, store it under
`docs/`. Shared skills can live under `.agents/skills/` when supported by
your harness. For Claude Code, you can expose that folder via
`.claude/skills`. Each workspace owns the contracts and files required to
run it.

## Migrate from an office

If you use dunderfiles 0.2.0, [set up Agent Home alongside the
office](docs/migrate-from-office.md), then migrate the desks you choose.

Dunderfiles is released under the [MIT License](LICENSE).
