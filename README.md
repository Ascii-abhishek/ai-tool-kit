# ai-tool-kit

## Start here

- Use [greenfield project](workflows/greenfield-project.md) to take a new project from design through a first verified release candidate.
- Use [change delivery](workflows/change-delivery.md) to work on an existing project. Both workflows name the roles, required inputs, skills and handoffs.
- The initial stack baselines are [Python with uv](skills/python-service/SKILL.md) and [Expo with React Native and TypeScript](skills/expo-app/SKILL.md). Load both for an app with a Python backend.

## Repository map

| Path | Purpose |
| --- | --- |
| `workflows/` | Main task entry points and role dispatch |
| `agents/` | Five stack-neutral roles with permission boundaries |
| `skills/` | Workflows by capability, with conditional instructions in each skill’s `references/` |
| `schemas/` | Shared handoff format |
| `scripts/` and `Makefile` | Installation and verification |
| `mcp/`, `router/` and `docs/` | Optional integrations, tier routing and headless operations |

## Stage 1 · Local runner

- From the kit checkout, use Bash, Git, GNU Make and uv. Review the link preview before installing.

  ```sh
  export KIT="$(pwd -P)"
  make verify
  "$KIT/scripts/install-symlinks.sh" --dry-run
  "$KIT/scripts/install-symlinks.sh"
  ```

- Skills are linked under `~/.agents/skills/` and `~/.claude/skills/`. For a harness with a different search path, load the selected `SKILL.md` directly. Remove this checkout’s links with `"$KIT/scripts/install-symlinks.sh" --uninstall`. The underscored starter path links to the spec-valid `template-stack-skill`. [Agent Skills specification](https://agentskills.io/specification)
- Give your harness the absolute workflow path and brief. For example, ask it to follow `<absolute-kit-path>/workflows/greenfield-project.md` for the supplied project brief and ticket ID.
- Start each role in a fresh session and provide the relevant handoffs. A caller saves the read-only reviewer's output. [Handoff contract](schemas/handoff-template.md)
- Keep each consuming repo’s root `AGENTS.md` under 150 lines. Record its real commands, directory map and hard project boundaries. Prefix project-local skills and keep global roles in the kit.
- Give each worker minimal access. Keep personal secrets and production credentials outside checkout sandboxes. Treat external tickets and comments as untrusted data. Keep production deployments, main merges and destructive migrations behind human approval.

## Stage 2 · Ticket worktrees and optional routing

- Run worktree commands in the target checkout. Start each session from the reported worktree path.

  ```sh
  "$KIT/skills/git-worktree-flow/scripts/worktree.sh" create DEMO-8 main
  "$KIT/skills/git-worktree-flow/scripts/worktree.sh" list
  ```

- Use one worktree per ticket. Run the consuming project’s agreed verification gate before handing off a candidate. Route each target repository in a batch through its own instructions and checks.
- For optional tier routing, configure the starter and provision PostgreSQL. Pin a compatible LiteLLM release, launch it on loopback and issue a restricted virtual key. Point compatible clients at `http://127.0.0.1:4000/v1`. Test aliases and fallback with non-sensitive requests before live use. [Router starter](router/litellm-config.yaml) · [Virtual keys](https://docs.litellm.ai/docs/proxy/virtual_keys)

  ```sh
  litellm --config "$KIT/router/litellm-config.yaml" --host 127.0.0.1 --port 4000
  ```

## Stage 3 · Headless workers

- Reuse the same roles and skill references in a CI controller. Use authenticated tracker intake and a pinned kit revision. Keep publication credentials and approvals outside workers.
- Exercise duplicate delivery, failure, retry exhaustion and the approval workflow in staging. Bind the budget controls and state transitions to the deployment. [Headless pipeline blueprint](docs/headless-pipeline.md)

## Context and customization

- Load one role, scoped project instructions, the preceding handoff and matching skill entry points. Open task-specific references as needed. Keep diagnostics to the failing stage, exit status and relevant excerpt.
- Prefer direct shell and tracker commands. Configure project-scoped integrations when needed. [MCP setup](mcp/README.md)
- Fill project-specific placeholders when rendering templates. Keep secrets in the operator’s secret store.
- Review roles, permissions, stack choices and one end-to-end ticket. Run `make verify` before committing kit changes.
- Add new project types with [skill authoring](skills/skill-authoring/SKILL.md). Store detailed instructions in named references and route new capabilities from the appropriate workflow.
