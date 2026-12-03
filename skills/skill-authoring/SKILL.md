---
name: skill-authoring
description: Extract a reusable practice into a portable Agent Skill with focused triggers and lazy references. Use when asked to turn a fix or convention into a skill, add a technology baseline, or split up skill instructions.
---

# Skill authoring

## Workflow

1. Identify the repeated decision or operation, the trigger, and which projects need it.
2. Create a global skill when broadly reusable. Use a project-prefixed directory under the project’s `.agents/skills/` for local conventions.
3. Use [the stack skill starter](../template-stack-skill/SKILL.md) where helpful. Match the YAML name to the directory using lowercase letters, digits and single hyphens, up to 64 characters. Describe the task and when to trigger it in at most 1,024 characters.
4. Keep role prompts and project policy separate. Put decision rules in the entry point, conditional details in named reference files and deterministic operations in tested helpers. Link references where they apply.
5. Validate the complete kit or the explicit project skill with [validate-kit.sh](../../scripts/validate-kit.sh). Use the kit’s uv environment for its validation dependencies.
6. Try one realistic task that should trigger the skill and one adjacent task that should use a different skill. Check that the outputs and permissions fit the request.
