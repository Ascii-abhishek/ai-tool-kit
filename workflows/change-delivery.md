# Change delivery workflow

## Dispatch

- Open the target checkout and read its root project instructions. Run `git status --short --branch`.
- Give each role a fresh session, the prior handoff, the trusted base and candidate SHAs when available, and only its needed skills.
- Repeat separately for each target project. Use one [ticket worktree](../skills/git-worktree-flow/SKILL.md) per parallel ticket.

| Role | Skills by task | Gate to advance |
| --- | --- | --- |
| [Triage planner](../agents/triage-planner.md) | [Project design](../skills/project-design/SKILL.md) for design changes. [Ticket sync](../skills/ticket-sync/SKILL.md) for tracker reads. | `PLANNED` |
| [Implementer](../agents/implementer.md) | [Verify gate](../skills/verify-gate/SKILL.md) and matching stack skills | `IMPLEMENTED`, passing gate and candidate SHA |
| [Reviewer](../agents/reviewer.md) | Matching stack architecture and security references | `APPROVED` for that SHA |
| [QA tester](../agents/qa-tester.md) | [Verify gate](../skills/verify-gate/SKILL.md) and matching test and platform references | `PASSED` for that SHA |
| [Release manager](../agents/release-manager.md) | Matching release references. [Ticket sync](../skills/ticket-sync/SKILL.md) for authorized controller writes. | `READY_FOR_APPROVAL` |

## Handle outcomes

- Save or collect structured artifacts with [the handoff contract](../schemas/handoff-template.md).
- Route review changes and QA failures back to implementation. Share the three-fix allowance and rerun the gate, review and QA on the replacement candidate.
- Route `NEEDS_HUMAN` and `BLOCKED` to the named owner.
- Publish a PR only with explicit permission. Keep main merge, destructive migrations and production deployment behind the human approval tied to the candidate.
