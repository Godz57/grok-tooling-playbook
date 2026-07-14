# Tooling playbook — human reference

Readable copy of the "when to use what" guide for the Godz57 Grok kit stack.

**Canonical for the agent after install:** `~/.grok/rules/tooling-playbook.md`  
**Also pointed from:** `~/.grok/AGENTS.md` (snippet)

## When to use what

| Situation | Use |
|-----------|-----|
| Feature with process (design → TDD → done) | Superpowers |
| Code quality always-on | Craftsman (ON) |
| Bug / root cause | systematic-debug + tdd |
| Loop until tests/goals | Loops / zero-errors-to-goals |
| App vibe security | Pentest white-box → URL if own staging |
| Deep pentest with PoC | Strix (Docker + API) |
| SOC / DFIR / cloud playbooks | Cyber-find / cyber-run |
| Continue between Grok and Pi | ai-memory + memory-handoff on Grok |
| Browser in the agent (cheap) | playwright-cli |
| Browser via MCP | Playwright MCP (optional) |

## Install

```powershell
.\scripts\install.ps1
```

```bash
./scripts/install.sh
```

## Repos

See README companions table or `rules/tooling-playbook.md`.
