---
name: project-design
description: Turn a new software brief into a scoped architecture and testable first release. Use for greenfield design, planning a project from scratch, choosing boundaries, or revisiting cross-platform and backend contracts.
---

# Project design

## Plan

1. Identify the users, primary journeys, measurable release outcome, support owner and exclusions.
2. Confirm stack, targets, integration constraints, data retention, trust boundaries, environment and rollout ownership. Distinguish reversible defaults from decisions that need the operator.
3. Define the smallest deployable vertical slice and [review the design checklist](references/architecture-decisions.md). Load only the matching stack skills for layout and verification.
4. Give each acceptance criterion an ID, expected outcome, negative case where relevant and evidence method.
5. Capture the approved layout, external interfaces, operational limits and rejected decisions with consequences. Keep durable decisions in a project design doc when warranted and keep the project instructions thin.

## Output

- Produce a scoped plan with affected modules, test matrix, risks, deferred work and the skills and references needed for implementation.
- For a blocker that changes product behavior, architecture or release scope, return numbered questions in the planner handoff.
