# Agent Home

This repository is the entry point for standalone ICM agents. Each agent has
its own workspace and `AGENTS.md`.

## Find an agent

1. Read the [agent registry](agents/README.md) and select the workspace that
   matches the request.
2. Resolve the listed path from the Agent Home root. If the workspace is
   missing and the registry lists a clone URL, clone it at that path.
   If no URL is listed, report the missing workspace.
3. Read the workspace's `AGENTS.md`. Run commands from that workspace and
   follow its local contracts and checks. You can also start a session there
   directly.

## Maintain Agent Home

- [Create or register an agent](README.md#register-an-agent).
- [Migrate a desk from a 0.2.0 office](docs/migrate-from-office.md).
