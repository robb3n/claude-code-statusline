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

## 多机器同步配置

当 `config.json` 有变更时，从 GitHub 同步到本机：

```bash
curl -o ~/.claude/plugins/claude-hud/config.json \
  https://raw.githubusercontent.com/robb3n/claude-code-statusline/main/config.json
```

当本机修改了 `config.json` 需要同步到 GitHub，在此仓库更新 `config.json` 文件即可，另一台机器再执行上面的命令拉取。

## 多机器 Rate Limit 修复

同一账号在多台机器上同时使用 claude-hud 时，usage API 可能触发限流，状态栏持续显示 `usage: ▲ (syncing...)`。

**修复方法**：将 usage 缓存 TTL 从 5 分钟延长到 15 分钟，减少 API 调用频率。

每台机器执行：

```bash
sed -i '' 's/const CACHE_TTL_MS = 5 \* 60_000/const CACHE_TTL_MS = 15 * 60_000/' \
  ~/.claude/plugins/cache/claude-hud/claude-hud/$(ls ~/.claude/plugins/cache/claude-hud/claude-hud/ | tail -1)/dist/usage-api.js
```

> 注意：claude-hud 插件升级后需重新执行此命令。

如已触发限流，清除缓存立即恢复：

```bash
rm -f ~/.claude/plugins/claude-hud/.usage-cache.json
```

## 注意事项

- `settings.json` 中的 `env` 部分已移除敏感 token，如需使用 GitHub 插件等，请自行添加
- `claude-hud-run.sh` 已改为自动检测 `node` 路径，无需手动修改
- 插件缓存（`plugins/cache/`）会在首次启动时自动下载，无需手动复制
- 如需自定义显示，编辑 `~/.claude/plugins/claude-hud/config.json`

## 原始配置来源

- claude-hud: [jarrodwatts/claude-hud](https://github.com/jarrodwatts/claude-hud)
