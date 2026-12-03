---
name: verify-gate
description: Find and run a repository’s deterministic verification command and report actionable failures. Use before implementation handoff, when checking a change, when troubleshooting CI parity, or when creating a verify target.
---

# Verify gate

## Select the gate

1. Read the target project’s `AGENTS.md` and approved CI definitions. Use the real aggregate command when documented.
2. Otherwise inspect the configured targets and scripts in the manifests. Check `Makefile`, `package.json`, `pyproject.toml`, `build.gradle*`, `Cargo.toml` and `go.mod` as relevant. A manifest alone does not prove a check is configured.
3. Run the established stages in this order: locked setup if needed, lint and formatting check, typecheck, unit tests and build. Add relevant integration or platform checks from project policy.
4. If a required stage has no command, report it as missing. Record genuinely inapplicable stages with a reason. A bootstrap should install a single deterministic entry point for local and CI use.

## Run and report

- Execute trusted commands in the target worktree. For an untrusted candidate, execute tests in a disposable sandbox with no production credentials. Keep logs private and capture exact exit codes.
- Stop the main gate at the first failure. Record stage, command, exit code, failing tests and the shortest relevant stack excerpt.
- Use `PASS` for a complete passing gate, `FAIL` for a failed check and `PARTIAL` for an incomplete run. Keep skipped platform checks visible.
- Preserve the original exit status when capturing logs. Avoid log commands that mask a pipeline failure.
