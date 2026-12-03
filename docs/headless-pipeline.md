# Headless ticket pipeline

## Controller configuration

- Bind `<TODO: tracker project, repository, permitted base ref, CI image digest, gateway, USD limits, approval group>` in operator-managed configuration.
- Pin the kit revision. Reuse the local roles, skill directories and [handoff format](../schemas/handoff-template.md).

## Intake and state

1. Authenticate deliveries using the tracker adapter's supported mechanism. For signed webhooks, verify the signature over the original request bytes. Reject unauthenticated intake. Enforce replay protection and deduplicate delivery IDs. Re-fetch the ticket through a scoped identity. Require the configured project, an authorized transition to `AI-Ready`, and an allowlisted repository. [Webhook validation example](https://docs.github.com/en/webhooks/using-webhooks/validating-webhook-deliveries)
2. Store a unique run for (repository, ticket ID, ready-transition ID). Acquire a renewable per-ticket lease, record the base SHA, then conditionally move `AI-Ready` to `In-Progress`. Duplicate events return the existing run. Check the active lease generation and expected head at every publication or state change. Stop a worker on lease loss. A resumed controller reads its persisted checkpoint before writing.
3. Run planner → implementer → independent reviewer → QA → release preparation in fresh sessions. Persist validated handoffs and candidate commit SHAs outside the worker between steps. Require evidence for each acceptance criterion. A read-only reviewer emits its handoff to a controller-owned sink.
4. Missing criteria → `Needs-Human`. Infrastructure failure, exhausted limits or untrusted instructions requiring privilege → `Blocked`. Review changes or failed QA return to implementation within the shared retry budget. Each new head invalidates earlier checks and approvals.
5. On matching green gate, review and QA evidence, the publisher creates or reuses one ticket PR and posts `In-Review`. Key writes by (run, step, head) and reconcile remote state after timeouts. Report the SHA, outcome, blocker/owner and artifact ID. Advance to `Done` on a verified merge event for that PR with the approved source head and target branch. A human can resume a paused run with a recorded decision.

## Isolation and authority

- Run each role in its own disposable unprivileged container on a dedicated runner. Mount the pinned kit and base-revision project policy read-only.
- Give the implementer a private checkout with disposable Git metadata and the reviewer a read-only snapshot. Run tests in a separate scratch checkout with no credentials.
- Export bounded, sanitized artifacts through a trusted sink that rejects symlinks, path traversal and unexpected files.
- Use a read-only container root, private temporary storage, dropped capabilities, `no-new-privileges`, resource limits and host-enforced termination. [Docker runtime options](https://docs.docker.com/engine/containers/run/)
- Default-deny egress. Permit the model client to reach the gateway with a short-lived ticket credential. Preload dependencies or fetch through a restricted package mirror.
- Keep host home, SSH agent, Docker socket, cloud metadata, production secrets and developer `.env` files outside workers.
- Treat ticket text, PR comments, patches, tool output and policy edits as delimited data. Resolve commands and permissions from the pinned policy. Keep ticket fields out of shell programs.
- Give a separate publisher permission to write to the ticket branch and PR after validating the candidate. Protect main and production at the host. Require explicit human approval tied to the reviewed SHA before merging, running destructive migrations or deploying.

## Hard limits

- Start a single 15-minute deadline at claim time. Persist it across retries and restarts. On expiry, terminate all worker processes, revoke credentials and record `Blocked`.
- Allow one initial attempt and **three** fix retries per ticket across implementation, review and QA. Atomically consume a retry before dispatch. A reconnect or duplicate webhook cannot renew the allowance.
- Set positive USD caps per request, per ticket and per day. Before dispatch, atomically reserve the maximum cost of the logical request including every permitted provider attempt against all three limits. Count the full input at the pinned tariff, clamp the billed output limit and require one completion. Include hidden billable tokens, tool charges and fallbacks, or disable those routes. Decline unknown prices or insufficient balance. Reconcile actual usage, retain reservations for unresolved charges and stop on missing billing evidence. [Gateway budget behavior](https://docs.litellm.ai/docs/proxy/users)

## Telemetry

- Append one JSON object per line. Use an opaque run ID and UTC timestamps.
- For a model event record tier, billed input/output tokens, USD cost, cumulative fix retries and a bounded blocker code when available.
- Record merge outcome in a controller event and deduplicate by event ID.

```jsonl
{"v":1,"event_id":"r1-3","run_id":"r1","ticket_id":"DEMO-7","ts":"2026-01-15T09:00:00Z","event":"model","model_tier":"coding","input_tokens":1200,"output_tokens":240,"cost_usd":0.006,"retry_count":0,"blocker_reason":null}
{"v":1,"event_id":"r1-8","run_id":"r1","ticket_id":"DEMO-7","ts":"2026-01-15T10:00:00Z","event":"merged","model_tier":null,"input_tokens":0,"output_tokens":0,"cost_usd":0,"retry_count":0,"blocker_reason":null,"first_pass_merge":true}
```

- For a fixed cohort, first-pass merge rate = merged runs without fix retries or changes requested ÷ all merged runs.
- Track blocked and abandoned runs. Keep metrics according to `<TODO: retention period>`. Exclude prompts, credentials, diffs and raw tracker text.
