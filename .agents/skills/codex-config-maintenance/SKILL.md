---
name: codex-config-maintenance
description: Maintain AI-Mine personal rules, reusable workflows, and MCP documentation, or connect a development tool or workflow to shared AI-Mine rules when the user asks. Ordinary app development uses its own workflow. MCP connections require a separate request.
---

# Maintain Personal Codex Configuration

Use the AI-Mine repository containing this skill as the source of truth. Locate it through the skill's actual filesystem path; do not assume that the current project is AI-Mine. Check the worktree before editing and preserve existing changes and intentional deletions.

- For a durable personal preference, update `rules/personal.md` only when the user has confirmed it should apply across projects. Keep session-specific limits and project-specific decisions out of global guidance.
- When connecting a tool or development workflow to existing AI-Mine rules, follow [Connect a tool to shared rules](references/shared-rules-integration.md). Verify the rule entry points that the tool actually supports and reuse the rule text under `rules/`.
- For a personal reusable task workflow, create or update the actual skill under this AI-Mine repository's `.agents/skills/<skill-name>/`, even when invoked from another project. This user-selected location overrides a generic creator's default `~/.codex/skills` location. Follow the installed skill-creation procedure and validate the result, then run `sh scripts/install-codex-links.sh --check` and `--install` from AI-Mine to install the user-level links. Preserve existing files and stop on conflicting entries rather than overwriting them. Keep system, plugin, and externally maintained skills such as OpenSpec at their existing sources. Creating or installing a skill does not authorize a commit or push. Do not invent domain requirements that the user has not supplied.
- Read machine-specific paths from this repository's ignored `local/paths.json`, using `config/paths.example.json` as the schema. Resolve AI-Mine through the skill's real path; do not copy one machine's paths into shared skill instructions or silently substitute the current project when a setting is missing.
- For an MCP entry, follow `mcp/TEMPLATE.md` and reconcile `mcp/README.md` with a redacted, current inventory. Document setup and verification, but do not change live connections merely because documentation is requested.
- Never put credentials, token values, private URLs, or host-specific generated command arguments in tracked files. Before finishing, review the diff for accidental disclosure and report what was and was not verified.

If AI-Mine is outside the active writable workspace, use the current environment's approval mechanism before writing. Do not bypass a denial through another tool.
