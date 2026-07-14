# Tooling playbook — when to use each Grok kit

Use this to **route** work across installed kits. Prefer the lightest tool that fits. Always respect authorization for security tools.

## Stack map (Godz57 kits + upstream)

| Need | Prefer first | Then / instead |
|------|--------------|----------------|
| Feature with design + TDD process | `/superpowers` or `brainstorm` → `write-plan` → `execute-tasks` → `verify-done` | Grok `/design` + `/execute-plan` if multi-PR heavy |
| Always-on code quality (naming, flat-first, anti-over-eng) | `code-craftsman` when flag ON (`/craftsman-status`) | Soft rules only if OFF |
| Bug / unexpected failure | `systematic-debug` then `tdd` | - |
| Autonomous loop until external check | `loop-architect` / ready loop `zero-errors-to-goals` (`/loop-zero-errors`) | Grok `/goal` for single stop condition |
| Multi-agent review / score loop | grok-loops: `/orchestrate`, `/review-loop`, `/iterate` | - |
| App vibe-code security (OWASP, white-box) | `/pentest-whitebox` | `/pentest-url` only on owned/auth localhost/staging |
| Secure prompt before generating app | `/pentest-secure-prompt` | - |
| Deep validated pentest with PoC | Strix via `/strix-scan` (Docker + LLM API + authorized target) | Not a substitute for white-box first pass |
| SOC / DFIR / cloud / hunt / broad cyber playbook | `/cyber-find` then `/cyber-run` (817 skills on-demand) | Never load all 817 always-on |
| Cross-session / Grok↔Pi continuity | ai-memory server + `/memory-handoff` on Grok | Pi gets auto handoff; Grok does not |
| Browser UI smoke / E2E exploration (token-efficient) | `playwright-cli` shell commands | Prefer over MCP when coding large repos |
| Browser as native MCP tools (headed, tool schemas) | Playwright MCP `@playwright/mcp` in config | Higher token cost than CLI |

## Kit repos

| Kit | Repo | Role |
|-----|------|------|
| Superpowers | https://github.com/Godz57/grok-superpowers | Design → TDD plan → execute → verify |
| Loops | https://github.com/Godz57/grok-loops | Loop architect + review/score/zero-errors loops |
| Craftsman | https://github.com/Godz57/grok-craftsman | Always-on quality enforcement |
| Pentest | https://github.com/Godz57/grok-pentest | OWASP / vibe-code security |
| Strix | https://github.com/Godz57/grok-strix | Deep AI pentest with PoC (Docker) |
| Cyber skills | https://github.com/Godz57/grok-cyber-skills | Router for 817 SOC/DFIR/cloud skills |
| AI memory | https://github.com/Godz57/grok-ai-memory | Handoff Grok↔Pi + long-term memory |
| **This playbook** | https://github.com/Godz57/grok-tooling-playbook | When to use what |

Upstream (not Godz57 wrappers):

- Strix: https://github.com/usestrix/strix
- ai-memory: https://github.com/akitaonrails/ai-memory
- Playwright CLI: `@playwright/cli` · MCP: `@playwright/mcp`

## Typical install locations

- Superpowers: `~/.grok/skills/{superpowers,brainstorm,write-plan,execute-tasks,tdd,systematic-debug,verify-done}`
- Loops: commands + `~/.grok/skills/loop-architect` + `~/.grok/loops/`
- Craftsman: `~/.grok/skills/code-craftsman`
- Pentest: `~/.grok/skills/pentest` + toolkit under `~/.grok/tools/`
- Strix wrapper: `~/.grok/skills/strix`
- Cyber router: `~/.grok/skills/cyber` + skills library under `~/.grok/tools/`
- AI memory wrapper: `~/.grok/skills/ai-memory`
- Playwright CLI: global `playwright-cli`
- Playwright MCP: optional entry in `~/.grok/config.toml`

## Decision heuristics

1. **Building product code** → superpowers (+ craftsman if ON).
2. **Something broken** → systematic-debug, not random patches.
3. **Security of our web app** → pentest white-box first; strix if PoC/depth and Docker/API ok.
4. **Security of enterprise/SOC/DFIR** → cyber-find/run, not only pentest.
5. **Browser check UI** → playwright-cli; MCP only if tools must be MCP-native.
6. **Switching Grok/Pi or multi-day task** → memory-handoff / memory-search.
7. **Never** offensive scan of third-party systems without written authorization.

## Auth / legal (security tools)

- localhost / own staging / user-owned → OK with confirmation
- public third-party → refuse
- Strix, pentest-url, cyber offensive playbooks, sqlmap → same gate

## Anti-patterns

- Don't install all 817 cyber skills as always-on Grok skills (use router).
- Don't reimplement Strix or ai-memory servers as skills.
- Don't use SessionStart for handoff on Grok (use MCP handoff / `/memory-handoff`).
- Don't use Strix when a cheap white-box pass answers the question.
