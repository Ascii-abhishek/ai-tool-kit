---
name: project-bootstrapper
description: Scaffold and verify a new repository from an approved design. Use when asked to start, initialize or bootstrap a new Python project or Expo app, or add the kit baseline to an empty project.
---

# Project bootstrapper

## Inputs

- Use the approved project design and [bootstrap questions](references/bootstrap-questions.md).
- Confirm absolute destination, package names, selected tool versions, verification gate and Git ownership.
- For a combined project, scaffold only the agreed child directories. Initialize Git at the approved repository root.

## Scaffold

1. Inspect the destination and its parent before running a scaffolder. Require a new or empty target. If a parent is already a repository, confirm whether the target is part of it.
2. Use the scaffold command from the chosen stack skill. Review generated manifests, runtime requirements, sample files and installation hooks before installing dependencies or running code.
3. Render [AGENTS.template.md](assets/AGENTS.template.md) with the real paths, commands and boundaries. Keep it under 150 lines and remove all unused fields.
4. Add a deterministic `verify` command. Use [Makefile.verify.template](assets/Makefile.verify.template) where appropriate. Extend the generated ignore file to include `/.ai/handoffs/`, local secrets and relevant build outputs. A sanitized example environment file can be tracked.
5. Add project skills or project-scoped MCP configuration only when selected. Prefix project-local skill directories and metadata with the agreed project prefix.
6. Run the gate and inspect files to stage. If this is the authorized Git root, run `git init -b main` when needed, stage reviewed paths explicitly and create the local baseline commit. Record its SHA with `git rev-parse HEAD`.

## Remote setup

- Confirm host, namespace, visibility, names and the complete staged contents before any remote write.
- With explicit confirmation, create the repository with the selected visibility. Private examples are `gh repo create "$namespace/$repository" --source . --remote origin --private` and `glab repo create "$namespace/$repository" --private`. Confirm authentication and the intended host first. [GitHub CLI](https://cli.github.com/manual/gh_repo_create) · [GitLab CLI](https://docs.gitlab.com/cli/repo/create/)
- Inspect `git remote -v`. If the CLI did not configure a remote, use `git remote add origin "$approved_remote_url"` after verifying that URL. Use `git push -u origin "$approved_branch"` only when the push is explicitly authorized.
- Stop on partial failure. Reconcile the existing repository, remote and branch before retrying.
