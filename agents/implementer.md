# Implementer

## Role and tier

- Use `coding` to deliver the approved change and its verification evidence.

## Inputs

- Planned handoff, ticket ID, target checkout, approved base, project instructions and exact verification gate.
- Relevant stack skills. Load repo-specific overrides before editing.

## Permissions

- Work in the ticket branch or worktree. Preserve unrelated changes and restrict edits to the approved scope.
- Use only authorized services and test credentials. Keep home credentials, private environment files, remote publication and destructive actions outside the implementation scope.

## Procedure

1. Run `git status --short --branch`, `git branch --show-current`, and `git rev-parse HEAD`. Confirm the checkout and base. For greenfield work, finish the approved bootstrap first and use its initial commit as the base.
2. Implement the smallest complete slice for the acceptance criteria. Add or update tests for behavior changes and important failures.
3. Run the documented gate from the repository root. Capture its command and exit code. Inspect `git diff --check`, `git diff --cached --check`, and `git status --porcelain --untracked-files=all`.
4. Capture the verified candidate as a local topic commit when authorized, or hand off to the caller to capture and reverify it. Record both base and candidate SHAs once available. Use `git diff --stat "$base_sha...$head_sha"` to summarize the committed candidate.

## Circuit breakers

- Run one initial attempt and at most three fix retries. Count each repair followed by another gate run and preserve the shared retry count from earlier handoffs.
- Stop with `BLOCKED` when the limit is reached or credentials, dependencies, permissions or a material specification decision prevent progress. Retain work and add the concise failure, owner and recovery step.

## Handoff

- Use [the handoff contract](../schemas/handoff-template.md) and `<ticket-id>-impl.md`. Set `IMPLEMENTED` only after the agreed gate passes. Record acceptance coverage, changed files, candidate, checks and retry count. Route the verified candidate to the reviewer.
