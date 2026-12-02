# 火山方舟官方 Skills 分发包

本包收录火山方舟官方发布的 6 个 Agent Skill，整理为可直接分发、可离线安装的独立包。

- 来源目录：`https://arkdocs.tos-cn-beijing.volces.com/skills/`
- 官方说明：`https://console.volcengine.com/ark/region:cn-beijing/docs/ark/ark-document-skills`
- 打包日期：2026-12-02

## 包含内容

| Skill | 用途 | 文件数 |
|---|---|---|
| `ark-docs-reader` | 检索并核对火山方舟 / BytePlus ModelArk 最新官方文档，保留可核验来源 | 3 |
| `ark-docs-assistant` | 模型选型、升级迁移分析、代码项目模型引用盘点与替换风险评估 | 4 |
| `ark-model-benchmark` | 评测方舟模型延迟、吞吐与缓存命中率，生成 Markdown 报告与 PNG 图表 | 18 |
| `sd2-pe` | Seedance 2.0 多模态视频生成提示词优化 | 1 |
| `sd25-pe` | Seedance 2.5 文生视频 / 多参考 / 关键帧 / 分镜 / 视频编辑提示词优化 | 1 |
| `seed-audio-1-5-pe` | SeedAudio 音频提示词优化（声音描述、台词、音效时序、配音配乐） | 4 |

## 环境要求

- **Node.js >= 22.20.0 与 npm**：仅当使用 `skills` CLI 安装，或触发 `seed-audio-1-5-pe` 的自升级逻辑时需要。直接复制文件的方式不需要。
- `ark-model-benchmark` 运行时需要本机已安装并登录 Ark CLI（使用 `platform` profile），依赖见其 `requirements.txt`。
- `ark-docs-reader` 优先使用方舟文档 MCP；未接入时会按 SKILL.md 中的流程降级到 `llms.txt` 等公开入口。

## 安装方法

### 方法一：直接复制（最简单，离线可用）

把 `skills/` 下的 6 个子目录整个复制到目标 Agent 的 skills 目录，例如：

- WorkBuddy：`~/.workbuddy/skills/`
- Claude Code：`~/.claude/skills/`
- Codex：`~/.codex/skills/`
- Cursor：`~/.cursor/skills/`

复制完成后重新打开 AI Agent 会话即可生效。

### 方法二：一键脚本

Unix / macOS / Git Bash：

```bash
bash install.sh                      # 自动检测本机已有的 Agent skills 目录并安装
bash install.sh /path/to/skills      # 安装到指定目录
```

Windows PowerShell：

```powershell
.\install.ps1                        # 自动检测
.\install.ps1 -TargetSkillsDir "C:\Users\<你>\.workbuddy\skills"
```

脚本会覆盖同名的旧 Skill 目录，然后提示重启会话。

### 方法三：使用 skills CLI 从本地安装

```bash
npx --yes skills@latest add ./skills --skill '*' --agent '*' -y
```

`--agent` 指定目标 Agent（如 `claude-code`、`codex`、`cursor`、`codebuddy`）；用 `*` 表示全部。

## 注意事项

- `seed-audio-1-5-pe` 的 `SKILL.md` 内含自升级逻辑：每个会话首次触发时会执行 `npx --yes skills@latest update seed-audio-1-5-pe -y`，把本地副本刷新到官方最新版。失败时会提示并继续使用当前本地版本。如需固定版本不再升级，可删除该段逻辑。
- 本包为官方 Skill 的原样打包，未修改任何 `SKILL.md` 内容。火山官方可能随时更新 Skill，建议定期从来源目录重新拉取。
- `ark-model-benchmark/llm_bench/data/sharegpt_pool.txt` 是压测用的公开语料数据集，其中包含第三方代码片段与路径文本，属于数据内容而非本机敏感信息。

## 来源与许可

Skill 内容版权归火山引擎所有。本分发包仅做整理与再分发，不主张任何权利。使用前请遵守火山引擎相关服务条款。
