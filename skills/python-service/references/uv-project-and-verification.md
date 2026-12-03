# uv project and verification

## Initialize and maintain

- Confirm the supported Python version, distribution name, valid import name and deployment target. A hyphenated distribution name typically maps to an underscore import name.
- Use the approved Python minor and a pinned uv release in CI. From the parent directory, scaffold with `uv init --package --vcs none --python "$python_version" "$project_dir"`. Review generated files and author metadata before committing. Enter the project directory. [uv project initialization](https://docs.astral.sh/uv/concepts/projects/init/)
- Use `uv add <runtime-dependency>` and `uv add --dev ruff mypy pytest` for the baseline tooling. Add settings, framework and integrations only when the project uses them. For an HTTP app, add `fastapi pydantic-settings uvicorn` and add `httpx` to the test tooling where needed.
- Commit `pyproject.toml`, `uv.lock` and the agreed `.python-version`. Match `requires-python` to supported runtimes. Keep `.venv/` and local credentials untracked. Authenticate the package index through the environment or credential store.
- Run `uv sync --locked` in automation. Use `uv sync --locked --no-dev` for a production runtime when appropriate. Use `uv run --locked ...` to run environment tools. Review lockfile diffs after deliberate dependency changes. [uv locking and syncing](https://docs.astral.sh/uv/concepts/projects/sync/)

## Verification order

1. `uv sync --locked`
2. `uv run --locked ruff check .` and `uv run --locked ruff format --check .`
3. `uv run --locked mypy src tests` after creating the test suite and configuring any required dependency stubs.
4. `uv run --locked pytest`
5. `uv build` when packaging. For release evidence, install the wheel in a fresh environment and exercise the entry point and any packaged assets. For an image release, also build the image and run its smoke probe.

- Put this order in the project’s `make verify` or equivalent. Target `tests/` from pytest configuration and prefer `--import-mode=importlib` for a new suite. Exercise the package installed by uv by keeping ad hoc `PYTHONPATH` mutations out of the test gate.
- Unit-test business rules using narrow substitutes. Integration-test real transactions, migrations, and serialization against disposable dependencies when applicable. Match production engine and version for storage behaviors that depend on them.
