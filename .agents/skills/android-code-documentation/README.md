# android-code-documentation

个人代码注释 Skill，提供通用约定和 Android 专项规则，覆盖 Java、Kotlin、XML 和 Jetpack Compose。

## 安装

原文件由 AI-Mine 的 `.agents/skills/android-code-documentation/` 维护，目录结构如下。

```text
.agents/skills/
└── android-code-documentation/
    ├── SKILL.md
    └── references/
        ├── android-comment-examples.md
        ├── comment-review-checklist.md
        └── comment-examples.md
```

在 AI-Mine 仓库根目录执行 `sh scripts/install-codex-links.sh --check`，检查通过后执行 `sh scripts/install-codex-links.sh --install`。安装脚本会将本机入口 `~/.agents/skills/android-code-documentation` 链接到仓库原文件。

## 使用示例

处理代码注释时，Codex 根据个人全局约定默认读取本 Skill。

- “使用 $android-code-documentation，为本次新增的 Kotlin 代码补充必要注释，不要改业务逻辑。”
- “使用 $android-code-documentation，审查这个模块的注释质量，只输出问题，不要修改文件。”
- “检查本次 diff 中是否有过时注释，并同步更新。”
- “按项目现有风格，为这个 Compose 页面补充必要的状态和副作用说明。”

## 设计原则

少而准确；解释原因和约束；不猜测；不改变业务行为。
