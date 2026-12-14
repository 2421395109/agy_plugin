---
name: getting-started
description: >-
  Starter workflow skill for the agy-plugin bundle. Use when testing plugin
  discovery or scaffolding new skills, rules, and hooks in this plugin.
---

# Getting Started with AGY Plugin

Use this skill as a starting template when adding capabilities to `agy-plugin`.

## Checklist for Adding New Capabilities

1. **Skills**: Add `skills/<skill-name>/SKILL.md` with lowercase kebab-case `name` and a clear third-person `description`.
2. **Rules**: Update `rules/AGENTS.md` (plain Markdown, no YAML frontmatter) for always-on behavioral rules while the plugin is enabled.
3. **Hooks**: Configure lifecycle hooks in `hooks.json` at the plugin root (`SessionStart`, `PreToolUse`, `PostToolUse`, `PreInvocation`, `PostInvocation`, `Stop`).
4. **MCP Servers**: Add `mcp_config.json` at the plugin root if exposing external tools, prefixing server names with `agy-plugin-` to avoid global collisions.

## Validation

Run strict validation from the repository root before committing or publishing:

```bash
agy plugin validate . --strict
```
