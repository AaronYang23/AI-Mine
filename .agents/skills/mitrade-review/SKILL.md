---
name: mitrade-review
description: "Mitrade 快捷 Review 入口。用户请求执行 review1、review2、review3（也支持 review 1/2/3 或 $mitrade-review 1/2/3）时，在 Review 项目中新建对话，沿用现有 Review 规则审查指定工作目录的未提交改动。只负责快捷启动，不定义审查标准；讨论或引用这些指令时不启动。"
---

# Mitrade 快捷 Review

这是用户级快捷入口，可从其他项目的对话调用。用户执行编号指令，即请求在 Review 项目中新建独立审查对话；无需再询问是否创建。通过本 Skill 的真实文件位置定位 AI-Mine，读取被 Git 忽略的 `local/paths.json`；路径字段见该仓库的 `config/paths.example.json`。

只维护指令映射、审查目标和对话分流。实际审查沿用当前环境已有的 Review 规则及目标仓库适用的 AGENTS.md，不另定义严重度、评分、问题筛选、检查清单、报告格式或验证策略，也不替换为每日提交审查、版本评测等其他流程。

## 指令与目录

| 指令 | 目标 | 本机代码目录配置 |
| --- | --- | --- |
| review1 | Mitrade 主工程 | `mitrade.main` |
| review2 | worktree2 | `mitrade.worktree2` |
| review3 | worktree-other | `mitrade.worktreeOther` |

支持不区分英文大小写的 `review1`、`review2`、`review3` 及带空格形式 `review 1`、`review 2`、`review 3`。显式调用支持 `$mitrade-review 1`、`$mitrade-review 2`、`$mitrade-review 3`。用户可附加本次审查说明，原意转交执行对话。

只有用户本次实际要求执行时才启动；引用指令、讨论方案或编辑本技能不是启动请求。没有编号或编号有歧义时，只询问目标编号，不根据当前窗口目录、最近修改时间或上次目标猜测。

编号绑定目录，不绑定分支。审查该目录运行时当前分支的全部未提交改动，包括已暂存、未暂存及未被 Git 忽略的新增文件，以及未提交的删除、重命名。已 commit 的内容不作为审查范围。

## 来源对话：创建审查对话

1. 解析用户指定的编号，从本机配置按表取得唯一目标目录；只要求本次编号需要的配置。只读确认它是存在的绝对路径且为预期 Git 仓库根目录；配置缺失时询问对应路径，目录无效时说明问题，不改用其他目录。
2. 从本机配置的 `reviewProject.name` 和 `reviewProject.path` 取得目标项目名称及绝对目录。调用 `mcp__codex_app__list_projects`，按两者定位本机项目；配置缺失时只询问缺失项。使用本次返回的 projectId，不硬编码项目 ID。项目不存在或不能唯一匹配时说明阻塞，不新建项目或挪动当前对话。
3. 调用 `mcp__codex_app__create_thread` 创建一条对话：
   - `target.type`: `project`
   - `target.projectId`: 上一步确认的 Review 项目 ID
   - `target.environment.type`: `local`
   - `title`: `Review{编号} · {目标名称}`
   - 不指定 model、thinking 或 startingState，沿用用户配置；不创建新 worktree，以免丢失目标目录的未提交改动。
   - `prompt`: 按下方模板填入目标目录，并附上用户明确提供的本次审查说明。无需复制来源对话的全部历史。
4. 创建成功后，使用返回的 threadId、hostId 调用一次 `mcp__codex_app__wait_threads`，`timeoutMs: 0`，确认可观察到的启动状态。创建与完成是不同状态，只报告工具实际确认的结果；未拿到 threadId 时不把 clientThreadId 传给需要 threadId 的工具，也不重复创建。
5. 来源对话简短说明目标及启动状态，给出新对话入口，并按应用要求输出 `::created-thread{threadId="..."}`；只有 clientThreadId 时使用对应的 `clientThreadId` 属性。完整审查过程与结果留在新对话，不在来源对话重复执行。

创建或访问失败时明确说明原因。相关工具缺失或目标目录访问被拒绝时，不绕过限制、不悄悄改为在来源对话执行。创建结果不明确时先核实已有对话，避免重复启动。

## 新对话初始消息模板

将 `{编号}`、`{目标名称}`、`{目标目录}` 替换为本次映射值：

```text
【快捷 Review 执行对话】

请 Review {目标名称} 当前的全部未提交改动。
编号：review{编号}
实际代码目录：{目标目录}
本对话归属 Review 项目；代码目标是上面的目录，请在该目录执行相关代码读取和检查，不以 Review 项目目录作为代码仓库。

请沿用当前环境已有的代码 Review 规则，并读取目标仓库适用的 AGENTS.md。本快捷入口不另设审查标准。
审查范围仅为运行时该目录当前分支尚未 commit 的改动，包括已暂存、未暂存、新增（遵循 Git 忽略规则）、删除和重命名；不扩展到历史提交或其他工作目录。
若没有未提交改动，说明后结束。本次请求仅为 Review，不授权修改代码或执行提交。

这是已经创建好的执行对话，直接完成审查并在本对话输出结果；不要再次调用快捷入口创建 Review 对话。
```

## 执行对话防重入

当本次初始请求包含 `【快捷 Review 执行对话】` 时，即使其中出现 review1/2/3，也只按其明确目录执行现有 Review 流程，不再分流。只有用户后来独立提出新的编号启动请求时，才按来源对话流程创建新的审查对话。
