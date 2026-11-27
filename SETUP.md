# 在本机接入 AI-Mine

AI-Mine 中的 [个人规则](rules/personal.md)和 `.agents/skills/` 下的个人 Skill 是唯一维护源。本机通过软链接读取真实文件，家里和公司通过 Git 同步同一份内容。系统内置、插件及 OpenSpec 等外部仓库维护的 Skill 保留各自来源。

MCP 清单在 [mcp/README.md](mcp/README.md)，安装脚本不会修改 MCP 连接、凭据或其他 Codex 配置。

## 安装

1. 在这台电脑上克隆 AI-Mine，放到稳定路径。两台电脑不要求用户名或克隆目录相同。
2. 在本仓库执行 `sh scripts/install-codex-links.sh --check`，核对路径。脚本检查个人规则，以及 `.agents/skills/*/SKILL.md` 对应的全部个人 Skill；此步骤不写文件。
3. 执行 `sh scripts/install-codex-links.sh --install`。个人规则默认链接到 `${CODEX_HOME:-$HOME/.codex}/AGENTS.md`，Skill 默认逐个链接到 `$HOME/.agents/skills/`；需要自定义安装位置时使用 `CODEX_HOME` 和 `AGENTS_SKILLS_DIR`。脚本根据自身真实目录定位 AI-Mine。
4. 首次安装会从 [配置示例](config/paths.example.json) 创建 `local/paths.json`，按下表填写本机实际绝对路径。已有配置原样保留。`local/` 已被 Git 忽略，不随仓库同步。
5. 新开一个 Codex 会话，从 AI-Mine 和另一个项目分别核对个人规则来源和可用 Skill。显式调用 `$codex-config-maintenance` 或 `$mitrade-review` 核对加载；调用 Review 会创建并运行真实审查，仅在准备审查时使用，不作为无操作的安装检查。不要根据旧会话的表现判断新 Skill 是否已加载。

所有入口先检查再安装。遇到非空个人规则、同名普通文件／目录、不同来源链接，或旧 `~/.codex/skills/` 中的同名入口时，脚本停止且不覆盖冲突内容；已有无关 Skill 和外部链接不变。个人级 `AGENTS.md` 的空白普通文件可改名备份后替换为链接。

移动仓库后原有绝对路径链接会失效。先核对并移除确实指向旧仓库的链接，再重新安装；脚本不自动替换不同来源的链接，也不移动或删除旧文件。

## 本机目录配置

| 字段 | 用途 |
| --- | --- |
| `mitrade.main` | review1 和每日个人提交审查的默认代码仓库 |
| `mitrade.worktree2` | review2 的实际 Git 仓库根目录 |
| `mitrade.worktreeOther` | review3 的实际 Git 仓库根目录 |
| `reviewProject.name` | 本机应用中 Review 项目的名称，默认 `Review` |
| `reviewProject.path` | 该项目在本机的实际目录 |
| `obsidianVault` | 笔记整理 Skill 默认写入的 Vault 根目录 |

只需填写本次使用的 Skill 所需字段。未配置的目录不能用当前窗口目录猜测替代。应用里的项目、代码仓库、外部工具和登录状态仍需在各电脑上单独准备，安装 Skill 不会自动创建或同步它们。

## 日常同步与新建 Skill

普通 Codex 编码和 Mitrade Android OpenSpec 共用 [Android 实施约定索引](rules/android/README.md) 指向的正文。迁移时同步 AI-Mine 和已接入的项目 Store 配置，并在新电脑运行上述安装步骤。本机安装链接负责定位 AI-Mine。

- 在任一电脑修改 AI-Mine 中的真实文件，按用户授权提交和推送；另一台电脑先拉取更新。未跟踪、未提交或未推送的内容不会同步。
- 已有 Skill 的内容更新不需要重建链接；新增 Skill 拉取后，在本机重新执行 `--check` 和 `--install`。
- 创建个人 Skill 时，先通过已安装 `codex-config-maintenance` 的真实位置定位 AI-Mine，在 `.agents/skills/<skill-name>/` 创建完整文件，遵循技能创建流程完成校验，再检查并安装链接。不在 `~/.codex/skills/` 或其他知识库里另建一份维护源。
- 目录等机器差异只修改 `local/paths.json`，共享行为仍维护在 Skill 中。不要将凭据、真实机器配置或运行结果加入共享仓库；不整体同步 `~/.codex`。
- 双端同时修改时按实际 Git 差异合并，保留各自未提交工作；不自动提交、推送或覆盖文件来消除冲突。

## 恢复

安装输出会显示空白旧 `AGENTS.md` 的备份路径。需要撤销时，先核对 `readlink` 输出确实指向本仓库，再移除对应**链接**，不删除 AI-Mine 原文件或外部来源链接；如需恢复旧空白文件，将对应备份移回个人级 `AGENTS.md`。已有本机路径配置保留，脚本不自动删除其他目录、MCP 配置或凭据。

## 维护时的核对项

| 来源与要求 | 适用位置 | 验证方式 |
| --- | --- | --- |
| 个人规则：AI-Mine 为唯一原文件来源 | `.agents/skills/` 和用户安装入口 | 核对真实路径、同名入口和链接目标 |
| 用户确认：迁移保留行为，快捷 Review 不另设标准 | 迁移的 Skill、引用文件和界面配置 | 与迁移前完整文件逐项比较，仅调整存放来源和本机路径读取 |
| 个人规则：保留已有修改、冲突不覆盖 | 安装脚本、个人规则和仓库既有改动 | 对照迁移前快照，验证检查模式不写入、重复安装不改已有内容、冲突时停止 |
| 双机复用：机器配置不随 Git 同步 | `local/paths.json`、示例和 `.gitignore` | 检查 JSON 字段、目录有效性及 Git 忽略结果 |

机制依据：[OpenAI Docs: AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md)、[Build skills](https://learn.chatgpt.com/docs/build-skills)、[MCP](https://learn.chatgpt.com/docs/extend/mcp)。
