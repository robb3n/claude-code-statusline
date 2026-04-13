# Claude Code Statusline Migration

将 Claude Code 底部状态栏配置迁移到新机器。

## 依赖

- [Node.js](https://nodejs.org/)（claude-hud 插件运行需要）
- [Claude Code CLI](https://claude.ai/code)

## 迁移步骤

```bash
# 1. 确保新机器已安装 Node.js
node --version

# 2. 复制配置文件
cp settings.json ~/.claude/settings.json
cp claude-hud-run.sh ~/.claude/claude-hud-run.sh
chmod +x ~/.claude/claude-hud-run.sh

# 3. 创建插件配置目录
mkdir -p ~/.claude/plugins/claude-hud
cp config.json ~/.claude/plugins/claude-hud/config.json

# 4. 安装 claude-hud 插件（会自动下载到 plugins/cache/）
claude

# 首次启动时 Claude Code 会根据 settings.json 中的 marketplace 配置
# 自动拉取 claude-hud 插件到 plugins/cache/claude-hud/
```

## 文件说明

| 文件 | 目标路径 | 说明 |
|------|---------|------|
| `settings.json` | `~/.claude/settings.json` | 主配置（statusLine 定义、插件启用、marketplace） |
| `claude-hud-run.sh` | `~/.claude/claude-hud-run.sh` | 状态栏执行脚本（自动检测 node 路径） |
| `config.json` | `~/.claude/plugins/claude-hud/config.json` | claude-hud 显示配置（布局、开关） |

## 注意事项

- `settings.json` 中的 `env` 部分已移除敏感 token，如需使用 GitHub 插件等，请自行添加
- `claude-hud-run.sh` 已改为自动检测 `node` 路径，无需手动修改
- 插件缓存（`plugins/cache/`）会在首次启动时自动下载，无需手动复制
- 如需自定义显示，编辑 `~/.claude/plugins/claude-hud/config.json`

## 原始配置来源

- claude-hud: [jarrodwatts/claude-hud](https://github.com/jarrodwatts/claude-hud)
