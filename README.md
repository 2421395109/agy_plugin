# AGY Plugin

Antigravity 插件开发项目仓库（单插件结构，仓库根目录即插件包根目录）。

## 目录结构

```text
.
├── plugin.json                  # 插件清单（必填）
├── assets/
│   └── logo.svg                 # 插件图标（建议 >=128x128 方形，含约 10% 边距）
├── skills/
│   └── getting-started/
│       └── SKILL.md             # 示例 Skill 模板
├── rules/
│   └── AGENTS.md                # 插件启用时生效的全局规则（纯 Markdown，无 frontmatter）
├── hooks.json                   # 生命周期钩子配置（默认示例钩子为 disabled）
├── scripts/
│   └── session-start.sh         # 示例 Hook 脚本
├── README.md
└── .gitignore
```

## 本地开发与校验

### 1. 严格校验插件结构

```bash
agy plugin validate . --strict
```

### 2. 本地挂载测试

开发阶段可通过软链接将当前仓库挂载到 Antigravity 全局插件目录进行实时调试：

```bash
ln -s /Users/chenyang/agy_plugin ~/.gemini/config/plugins/agy-plugin
```

完成后可通过 `agy plugin list` 查看加载状态，或卸载软链接 `rm ~/.gemini/config/plugins/agy-plugin`。

## 扩展能力

- **新增 Skill**：创建 `skills/<skill-name>/SKILL.md`
- **新增 Agent**：创建 `agents/<agent-name>.md`
- **新增 MCP Server**：在根目录新增 `mcp_config.json`（建议 server 名称带插件前缀以避免全局冲突）
- **启用 Hook**：将 `hooks.json` 中对应条目的 `"enabled"` 改为 `true`
