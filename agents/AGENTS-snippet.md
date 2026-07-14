# Tooling playbook (install snippet)

When choosing tools, workflows, or security/browser/memory kits, **follow** the durable playbook:

- `~/.grok/rules/tooling-playbook.md`

### Quick routing (do not invent alternatives if a kit exists)

| Situation | Action |
|-----------|--------|
| Build feature properly | `/superpowers` or brainstorm → write-plan → execute-tasks → verify-done |
| Code quality police | `code-craftsman` if ON |
| Debug bug | `systematic-debug` + `tdd` |
| Loop until green/goals | `/loop-zero-errors` or loop-architect |
| App security review | `/pentest-whitebox` (owned targets only for URL) |
| Deep PoC pentest | `/strix-scan` only if authorized + Docker/LLM ready |
| SOC/DFIR/cloud procedure | `/cyber-find` then `/cyber-run` (on-demand, max ~3 skills) |
| Resume across agents/sessions | `/memory-handoff` (Grok); Pi uses ai-memory hooks |
| Browser UI automation | `playwright-cli` preferred; Playwright MCP optional |

Prefer the lightest fit. Respect legal/auth gates for all offensive security work.
