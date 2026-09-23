---
name: codex-config-maintenance
description: Maintain the AI-Mine personal Codex rules, reusable workflows, or MCP connection documentation when the user explicitly asks to record or update them. Do not invoke for ordinary app development or to connect an MCP server without a request.
---

# Maintain Personal Codex Configuration

Use the AI-Mine repository containing this skill as the source of truth. Locate it through the skill's actual filesystem path; do not assume that the current project is AI-Mine. Check the worktree before editing and preserve existing changes and intentional deletions.

- For a durable personal preference, update `rules/personal.md` only when the user has confirmed it should apply across projects. Keep session-specific limits and project-specific decisions out of global guidance.
- For a reusable task workflow, create a focused skill under `.agents/skills/` with a discriminating `name` and `description`, clear inputs, actions, stopping conditions, and output. Follow the installed skill-creation procedure if available. Do not invent domain requirements that the user has not supplied.
- For an MCP entry, follow `mcp/TEMPLATE.md` and reconcile `mcp/README.md` with a redacted, current inventory. Document setup and verification, but do not change live connections merely because documentation is requested.
- Never put credentials, token values, private URLs, or host-specific generated command arguments in tracked files. Before finishing, review the diff for accidental disclosure and report what was and was not verified.

If AI-Mine is outside the active writable workspace, use the current environment's approval mechanism before writing. Do not bypass a denial through another tool.
