# Greenfield project workflow

## Start

- In your harness, ask it to follow this file from the kit and provide the project brief, stable ticket ID and intended destination.
- Keep initial handoffs in a caller-owned scratch directory outside the scaffold target. Use `.ai/handoffs/` in the project after it exists and the ignore rule is active.
- Dispatch each role below in a fresh session with its role file, the current project policy, relevant handoff files and selected skills.
- For a single runner, start each session from the CLI or IDE. A multi-role harness can dispatch the same sequence when authorized.

## 1. Design

- Run [triage planner](../agents/triage-planner.md) with [project design](../skills/project-design/SKILL.md).
- Load [Python service](../skills/python-service/SKILL.md) for a Python backend, CLI or worker. Load [Expo app](../skills/expo-app/SKILL.md) for a cross-platform client. Load both for combined projects.
- Require a `PLANNED` handoff before scaffolding. Resolve `NEEDS_HUMAN` decisions with the operator. Record the first runnable slice and platform acceptance matrix.

## 2. Scaffold

- Run [implementer](../agents/implementer.md) with [project bootstrapper](../skills/project-bootstrapper/SKILL.md) and the selected stack skills.
- Scaffold the approved destination and create the verified local baseline commit. Use its SHA as the base for the first feature. Start a fresh implementation session on a topic branch for that feature.
- Carry the bootstrap evidence into the implementation handoff. Provide the baseline SHA separately for review of scaffold and configuration choices.

## 3. Verify and prepare

- Resume [change delivery](change-delivery.md) at the reviewer. Review scaffold choices against the approved design as well as the feature diff.
- Require matching implementation, review and QA evidence for the candidate. Use the release handoff to capture the staging plan and human approval owner.
