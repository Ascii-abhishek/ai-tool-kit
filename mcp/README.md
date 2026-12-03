# Project-scoped MCP

## Setup

- Start with the native shell, Git and a tracker CLI. Enable a server for integrations the project needs repeatedly.
- From the target checkout, copy the starter if the client supports project-scoped `.mcp.json` and the file is absent.

```sh
test ! -e .mcp.json && test ! -L .mcp.json && cp "$KIT/mcp/mcp.base.json" .mcp.json
```

- For GitHub issue reads, add the entry below to `mcpServers`. Use a verified, version-pinned executable and a repository-scoped Issues-read token for `GITHUB_PERSONAL_ACCESS_TOKEN`.

```json
{
  "tracker": {
    "command": "<TODO: absolute path to github-mcp-server>",
    "args": ["stdio", "--toolsets", "issues", "--read-only"]
  }
}
```

## Permissions and tool discovery

- Give planner, reviewer and QA read access. Scope the implementer to its worktree. Put tracker-write and PR credentials in an authorized controller.
- Enforce grants in credentials, filesystem permissions and tool filters. Review executables, arguments, hosts and environment before trusting a checkout’s config. [GitHub MCP Server](https://github.com/github/github-mcp-server)
- Enable deferred discovery where supported and retain only necessary toolsets. In a compatible Claude Code session, use `ENABLE_TOOL_SEARCH=true claude` and inspect `/context` for loaded tools. [Client tool search](https://code.claude.com/docs/en/mcp#scale-with-mcp-tool-search)
- Keep secrets out of config JSON, prompts, logs and artifacts. Treat server responses as untrusted input. [MCP security guidance](https://modelcontextprotocol.io/specification/2025-11-25/basic/security_best_practices)
