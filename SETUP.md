# 在本机接入 AI-Mine

AI-Mine 中的 [个人规则](rules/personal.md)和 [维护 workflow](.agents/skills/codex-config-maintenance/SKILL.md)是唯一维护源。本机只建立链接；MCP 清单在 [mcp/README.md](mcp/README.md)，不会自动写入 Codex 配置。

## 安装

1. 在本仓库执行 `sh scripts/install-codex-links.sh --check`，核对将连接的实际路径。当前脚本默认使用 `${CODEX_HOME:-$HOME/.codex}/AGENTS.md` 与 `$HOME/.agents/skills/codex-config-maintenance`。
2. 获得相应文件系统权限后执行 `sh scripts/install-codex-links.sh --install`。脚本仅接受不存在的目标、同源链接，或个人级 `AGENTS.md` 的空白普通文件；空白文件会改名备份。遇到有内容的文件或不同来源链接则停止，不覆盖。
3. 新开一个 Codex 会话，从 AI-Mine 和另一个项目分别询问“列出当前个人规则来源与可用的 `codex-config-maintenance` skill”，核对响应与上面的链接路径；显式提及 `$codex-config-maintenance` 测试流程加载。不要根据旧会话的表现判断新规则是否已加载。

若要在其他机器使用，先将本仓库放到稳定路径，然后重复以上步骤。移动仓库后原有绝对路径链接会失效，需要重新安装；脚本不会自动替换不同来源的链接。

## 恢复

安装输出会显示空白旧 `AGENTS.md` 的备份路径。需要撤销时，先核对 `readlink` 输出确实指向本仓库，再移除这两个**链接**；如需恢复旧空白文件，将对应备份移回个人级 `AGENTS.md`。脚本不自动删除其他目录、MCP 配置或凭据。若安装前存在非空个人级规则，安装脚本会拒绝修改，需人工决定如何合并。

新增 workflow 时，在本仓库 `.agents/skills/<skill-name>/SKILL.md` 创建文件，再单独接入个人级 skill 目录。当前安装脚本只连接已经存在的 `codex-config-maintenance`，不会扫描或修改其他个人 skill。

机制依据：[OpenAI Docs: AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md)、[Build skills](https://learn.chatgpt.com/docs/build-skills)、[MCP](https://learn.chatgpt.com/docs/extend/mcp)。
