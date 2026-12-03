# Package layout and dependency direction

## Layout

- Use the layout below as the project grows. Add the runtime entry points and packages used by the approved slice.
- Make the application package installable and put test fixtures and suites outside it. [Python Packaging User Guide on src layout](https://packaging.python.org/en/latest/discussions/src-layout-vs-flat-layout/)

```text
project-root/
├── pyproject.toml
├── uv.lock
├── .python-version
├── migrations/                        # when a database needs schema migrations
├── src/
│   └── project_name/
│       ├── main.py                    # composition and entry point
│       ├── core/
│       │   ├── settings.py
│       │   └── logging.py
│       ├── clients/
│       │   ├── database.py
│       │   ├── redis.py
│       │   └── elasticsearch.py
│       ├── models/                    # shared Pydantic models and data classes
│       ├── repositories/
│       │   └── projects/
│       │       ├── tables.py          # ORM mappings
│       │       └── repository.py      # persistence operations
│       ├── services/
│       │   ├── llm/
│       │   ├── prompts/
│       │   └── projects/
│       ├── utils/
│       │   ├── strings.py
│       │   └── time.py
│       ├── api/
│       │   └── v1/
│       └── web/
│           ├── templates/
│           └── static/
│               ├── css/
│               └── js/
└── tests/
    ├── unit/
    └── integration/
```

## Ownership

- **Core** houses Pydantic settings, observability and shared runtime primitives. Build settings explicitly at startup and fail on invalid required config. Wire concrete dependencies in the composition root. [Pydantic settings](https://pydantic.dev/docs/validation/latest/concepts/pydantic_settings/)
- **Clients** open, configure and close connections or provider sessions. Set timeouts and pool limits at the integration boundary. Keep business policy in services.
- **Services** own use cases. Split a capability into named files when it clarifies responsibilities. Keep prompt rendering and version selection in the prompt capability and LLM workflow policy in the LLM capability.
- **Repositories** own query and persistence details and the mapping between stored rows and data shapes. Persister-specific types stop at this boundary. Share a transaction where a use case needs atomic writes.
- **Models** hold shared data shapes, including domain values, Pydantic models and dataclasses. Keep transport-only and database-only shapes with their boundary.
- **Utils** contains functions for reusable string formatting, time conversion and similar generic operations. Keep classes, external I/O and business rules in their owning layer. Prefer explicit parameters for time, locale and other variable inputs.

## Dependency direction

- Compose entry points and adapters at startup. Route handlers call services. Services depend on narrow persistence or provider contracts when useful. Repositories and clients avoid importing the API or use-case implementations.
- Reuse concrete code locally where a boundary or test double would add little value. Break cycles by moving ownership or injecting a dependency at the composition root.
