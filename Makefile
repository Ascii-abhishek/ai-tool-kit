.PHONY: verify
verify:
	bash -n scripts/install-symlinks.sh
	bash -n scripts/validate-kit.sh
	bash -n skills/git-worktree-flow/scripts/worktree.sh
	uv run --locked bash scripts/validate-kit.sh
