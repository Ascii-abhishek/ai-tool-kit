#!/usr/bin/env bash
set -eu
unset CDPATH
kit=$(cd -- "$(dirname -- "$0")/.." && pwd -P)
exec python3 - "$kit" "$@" <<'PY'
import re
import shutil
import subprocess
import sys
import unicodedata
from functools import lru_cache
from pathlib import Path
from urllib.parse import unquote, urlsplit

try:
    import yaml
    from markdown_it import MarkdownIt
except ImportError:
    sys.exit("Run with the kit environment: uv run --locked bash scripts/validate-kit.sh")

kit = Path(sys.argv[1])
errors = []
markdown = MarkdownIt("commonmark")
name_rule = re.compile(r"[a-z0-9]+(?:-[a-z0-9]+)*")
resource = re.compile(r"(?<![\w./:-])(?:\./)?(?:scripts|assets|references)/[\w.-]+(?:/[\w.-]+)*")
specific = re.compile(
    r"\b(?:gpt(?:[- ]?\d\w*)?|claude|gemini|llama\d*|deepseek|qwen\d*|o[134](?:-mini)?|"
    r"sonnet|opus|haiku|mistral|mixtral|gemma\d*|grok|react(?:js)?|next\.js|spring(?:boot)?|django|flask|"
    r"fastapi|rails|laravel|vue(?:js)?|angular|pytest|junit|typescript|javascript|"
    r"python\d*|kotlin|java|golang|rust|swift|dotnet|csharp|expo|node\.js)\b", re.I)

def fail(path, message):
    errors.append(f"{path}: {message}")

@lru_cache(None)
def anchors(path):
    body = path.read_text(encoding="utf-8")
    ids = set()
    tokens = markdown.parse(body)
    for i, token in enumerate(tokens):
        if token.type == "heading_open":
            words = "".join(t.content for t in tokens[i + 1].children or []
                            if t.type in ("text", "code_inline", "image"))
            slug = "".join(c for c in words.lower() if c in "-_ " or
                           unicodedata.category(c)[0] in "LMN").replace(" ", "-")
            name, n = slug, 0
            while name in ids:
                n += 1
                name = f"{slug}-{n}"
            ids.add(name)
        for item in [token, *(token.children or [])]:
            if item.type in ("html_inline", "html_block"):
                ids.update(re.findall(r"""\s(?:id|name)=["']([^"']+)["']""", item.content, re.I))
    return ids

def check_links(path, body):
    for token in markdown.parse(body):
        for item in [token, *(token.children or [])]:
            if item.type in ("link_open", "image"):
                uri = urlsplit(item.attrGet("href") or item.attrGet("src") or "")
                if uri.scheme or uri.netloc:
                    continue
                local = Path(unquote(uri.path))
                target = path.parent / local if uri.path else path
                if local.is_absolute() or not target.exists():
                    fail(path, f"missing or nonportable link: {uri.path}")
                elif uri.fragment and target.suffix.lower() in (".md", ".markdown") and target.is_file():
                    if unquote(uri.fragment) not in anchors(target):
                        fail(path, f"missing heading or anchor: {uri.path}#{uri.fragment}")
            elif item.type in ("text", "code_inline", "fence", "code_block"):
                for match in resource.finditer(item.content):
                    target = match.group().rstrip(".")
                    if not (path.parent / target).exists():
                        fail(path, f"missing referenced resource: {target}")

def check_skill(path):
    if not path.is_file():
        fail(path, "missing SKILL.md")
        return
    lines = path.read_text(encoding="utf-8").splitlines()
    if len(lines) >= 500:
        fail(path, "SKILL.md must have fewer than 500 lines")
    if lines[:1] != ["---"] or "---" not in lines[1:]:
        fail(path, "expected YAML between opening and closing --- lines")
        return
    end = lines.index("---", 1)
    try:
        fields = yaml.safe_load("\n".join(lines[1:end]))
    except yaml.YAMLError as exc:
        fail(path, f"invalid YAML: {exc}")
        return
    if not isinstance(fields, dict):
        fail(path, "frontmatter must be a YAML mapping")
        return
    name, description = fields.get("name"), fields.get("description")
    if (not isinstance(name, str) or len(name) > 64 or not name_rule.fullmatch(name)
            or name != path.parent.name):
        fail(path, "name must match its folder and use 1–64 lowercase letters/digits with single hyphens")
    if not isinstance(description, str) or not description.strip() or len(description) > 1024:
        fail(path, "description must be a nonempty string of at most 1024 characters")
    check_links(path, "\n".join(lines[end + 1:]))
    if shutil.which("skills-ref") and subprocess.run(["skills-ref", "validate", str(path.parent)]).returncode:
        fail(path, "skills-ref validate failed")

args = sys.argv[2:]
if args == ["--help"]:
    print("Usage: validate-kit.sh [SKILL_DIRECTORY|SKILL.md ...]")
    sys.exit(0)
if args:
    skills = set()
    for arg in map(Path, args):
        path = arg.resolve()
        if path.is_dir():
            path /= "SKILL.md"
        if path.name != "SKILL.md":
            fail(arg, "expected a skill directory or a SKILL.md file")
        else:
            skills.add(path)
    templates = {p for s in skills if s.is_file() for p in s.parent.rglob("AGENTS*.md")}
else:
    root = kit / "skills"
    names = (
        "project-design", "project-bootstrapper", "git-worktree-flow", "verify-gate",
        "ticket-sync", "skill-authoring", "template-stack-skill", "python-service", "expo-app",
    )
    skills = set(root.rglob("SKILL.md")) | {root / n / "SKILL.md" for n in names}
    alias = root / "_template-stack-skill"
    skills.update(d / "SKILL.md" for d in root.glob("*") if d != alias and (d.is_dir() or d.is_symlink()))
    if not alias.is_symlink() or alias.resolve() != root / "template-stack-skill":
        fail(alias, "expected a symlink to template-stack-skill")
    roles = "triage-planner implementer reviewer qa-tester release-manager"
    agents = kit / "agents"
    for path in sorted(set(agents.glob("*.md")) | {agents / f"{n}.md" for n in roles.split()}):
        if not path.is_file():
            fail(path, "missing role")
        else:
            for i, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
                match = specific.search(line)
                if match:
                    fail(path, f"line {i}: stack/model-specific term {match.group()!r}")
    templates = set(root.rglob("AGENTS*.md")) | {
        kit / "AGENTS.md", root / "project-bootstrapper/assets/AGENTS.template.md",
    }

for path in sorted(skills):
    check_skill(path)
for path in sorted(templates):
    if not path.is_file() or len(path.read_text(encoding="utf-8").splitlines()) >= 150:
        fail(path, "expected an AGENTS file of fewer than 150 lines")
if errors:
    sys.exit("\n".join(errors))
print(f"Validation passed ({len(skills)} skills).")
PY
