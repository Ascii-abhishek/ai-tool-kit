---
name: python-service
description: Design, scaffold, implement or review a uv-managed Python app with a packaged src layout and clear service, persistence and integration boundaries. Use for new Python backends, FastAPI web apps, workers, CLIs or changes to their structure and tooling.
---

# Python service

## Defaults

- Use `uv` for project initialization, Python versions, dependencies, environments, lockfiles and tool execution.
- Put importable code under `src/<package_name>/` and tests under repository-level `tests/`.
- Keep settings and runtime primitives in `core/`. Put business capabilities in `services/<capability>/`, connection lifecycle in `clients/`, and persistence operations plus ORM mappings in `repositories/`.
- Keep reusable functions in `utils/`. Keep shared data shapes in `models/` and endpoint-specific schemas close to their API version.
- Create modules as a real feature needs them. Preserve existing approved conventions when working in an established repository.

## Load by work

- Scaffolding, dependencies or verification → [uv project and verification](references/uv-project-and-verification.md).
- Designing, changing or reviewing import boundaries → [package layout and dependency direction](references/package-layout-and-dependency-direction.md).
- API, framework lifecycle or server-rendered UI → [FastAPI and web boundaries](references/fastapi-and-web-boundaries.md).
- Database, cache, search or providers → [persistence and external clients](references/persistence-and-external-clients.md).

## Done

- Verify the locked project, record each relevant check and run the installable artifact check when the release ships one.
- Prove the acceptance criteria with unit tests plus relevant API, storage or UI integration evidence.
