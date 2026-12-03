# ai-tool-kit project instructions

## Commands

- Setup: `uv sync --locked`
- Verify: `make verify`
- Verify one skill: `uv run --locked bash scripts/validate-kit.sh skills/<skill-name>`

## Repository map

- `workflows/` contains portable dispatch instructions for complete tasks.
- `agents/` contains stack-neutral roles and role permissions.
- `skills/` contains skill entry points and task-specific references.
- `schemas/` contains the shared handoff format.
- `scripts/`, `mcp/`, `router/` and `docs/` contain kit setup and optional integrations.

## Boundaries

- Keep model provider IDs in the router. Keep stack choices and tools in skills. Keep project-specific overrides in the consuming project.
- Keep skill instructions in headings and bullets. Link supporting files where they apply.
- Collect read-only role output through the caller. Keep handoffs, credentials and environment files outside version control.
