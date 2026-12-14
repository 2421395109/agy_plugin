# AGY Plugin Rules

- Keep `plugin.json` top-level fields limited to the supported Antigravity plugin manifest schema (`name`, `displayName`, `version`, `description`, `logo`, `author`, `homepage`, `repository`, `suggestedPrompts`, `disabled`).
- Prefix any MCP server names declared in `mcp_config.json` with `agy-plugin-` to avoid global name collisions.
- Run `agy plugin validate . --strict` after modifying `plugin.json`, `hooks.json`, `skills/`, or `rules/`.
