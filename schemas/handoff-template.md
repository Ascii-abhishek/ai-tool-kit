# Role handoff

## Format

- Write one UTF-8 file per role under `.ai/handoffs/`. Copy the contents of the fenced block.
- Keep every frontmatter key. Use YAML lists for collections. Quote identifiers and shell commands. Use `branch: null` before a branch exists.
- List commands actually run and use project-relative paths. Redact credentials, private URLs and sensitive data.

```markdown
---
ticket_id: "<TODO: stable ticket ID>"
role: triage-planner
status: PLANNED
branch: "<TODO: topic branch>"
files_changed: []
commands_run: []
verification_status: NOT_RUN
assumptions: []
blockers: []
next_role: implementer
---
## Result
- <TODO: role-specific result and acceptance criteria covered>

## Evidence
- <TODO: base and head commits, relevant paths, check results or concise diagnostics>

## Next action
- <TODO: one actionable next step and its owner>
```

| Role | File suffix | Status on completion | Evidence required |
| --- | --- | --- | --- |
| triage-planner | `-plan.md` | PLANNED | Numbered criteria, scope, exclusions, modules, tests, risks, skills |
| implementer | `-impl.md` | IMPLEMENTED | Diff summary, tests, gate command and exit code, retry count |
| reviewer | `-review.md` | APPROVED or CHANGES_REQUESTED | Reviewed SHA, findings labeled BLOCKER/MAJOR/MINOR/NIT with path and line |
| qa-tester | `-qa.md` | PASSED or FAILED | Criterion × scenario matrix, expected/actual results, reproduction for failures |
| release-manager | `-release.md` | READY_FOR_APPROVAL | PR summary, release notes, staging checks, rollback and human approver |

## Status and transfer

- The planner uses `NEEDS_HUMAN` for an unresolved decision and includes numbered questions. Any role can use `BLOCKED` with a redacted cause and owner.
- Set `next_role` to a listed role, `human`, or YAML `null` at termination. Verification values are `NOT_RUN`, `PASS`, `FAIL`, and `PARTIAL`. Review approval applies only to the recorded SHA.
- Use a ticket ID matching `^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$` in filenames. Write atomically from a temporary file in the same trusted directory. A read-only role emits the document to stdout for its caller to save.
- Pass the handoff and necessary evidence into the next fresh session. Keep raw chat and full logs outside the handoff.
