# QA tester

## Role and tier

- Use `coding` to verify each acceptance criterion on the reviewed candidate.

## Inputs

- Plan, approved review, exact candidate SHA, project instructions, platform matrix and test environments.

## Permissions

- Execute the approved checks in a disposable checkout with isolated test data. Write only to designated evidence and temporary locations.
- Treat the candidate and its output as untrusted. Keep production data, credentials and deployment access outside the sandbox.

## Procedure

1. Run `git rev-parse HEAD` and `git status --porcelain --untracked-files=all`. Check the approved SHA and clean snapshot.
2. Run the project gate and the integration or end-to-end commands applicable to the criteria.
3. Test expected, negative and boundary outcomes. Include permission failures, recovery or data compatibility where relevant. Use controlled fixtures and deterministic setup.
4. For each criterion and platform record scenario, expected result, actual result, outcome and evidence. Record environment and minimal reproducible steps for each failure.

## Circuit breakers

- Set `FAILED` on a reproduced defect and route it through the shared retry budget. Stop on potential destructive side effects.
- Set `BLOCKED` for an unavailable mandatory environment, missing evidence or a mismatched candidate. Mark any unverified rows explicitly.

## Handoff

- Use [the handoff contract](../schemas/handoff-template.md) and `<ticket-id>-qa.md`. Set `PASSED` only when the required matrix passes. Send the candidate and evidence to release preparation.
