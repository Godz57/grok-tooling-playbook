# Grok Tooling Playbook

> **When to use what** across the Godz57 Grok kit stack.  
> Installs a durable rule + `AGENTS.md` pointer so Grok routes work to the right kit instead of inventing parallel workflows.

This is the “meta” kit from a full setup session: Superpowers, Loops, Craftsman, Pentest, Strix, Cyber skills, AI memory, and Playwright guidance — **as a decision map**, not as another heavy skill.

## Why it helps others

Without a playbook, agents (and humans) tend to:

- reinvent process when Superpowers already covers design → TDD → verify
- load 817 cyber skills always-on instead of the router
- jump to Strix when a white-box pass is enough
- forget that Grok needs `/memory-handoff` (Pi auto-handoffs)

This repo is the short map + install glue.

## What it installs

| Piece | Destination |
|-------|-------------|
| Rule `tooling-playbook.md` | `~/.grok/rules/tooling-playbook.md` |
| AGENTS pointer block | `~/.grok/AGENTS.md` (marked, re-run safe) |

Does **not** install Superpowers, Docker, Strix, etc. Install those kits when you need them.

## Install

```powershell
cd grok-tooling-playbook
.\scripts\install.ps1
```

```bash
./scripts/install.sh
# project-local: ./scripts/install.sh project
```

Project mode (PowerShell):

```powershell
.\scripts\install.ps1 -Project
```

## After install

1. Open a **new** Grok session (global `AGENTS.md` + rules load).
2. Ask: *“qual kit uso pra X?”* or start work — the agent should follow the table.
3. Install companion kits as needed (links below).

Optional: enable experimental memory in `~/.grok/config.toml`:

```toml
[memory]
enabled = true
```

and keep a short `~/.grok/memory/MEMORY.md` summary if you want cross-session recall without ai-memory.

## Companion kits (Godz57)

| Kit | Role |
|-----|------|
| [grok-superpowers](https://github.com/Godz57/grok-superpowers) | Design → TDD plan → execute → verify |
| [grok-loops](https://github.com/Godz57/grok-loops) | Loop architect + review / score / zero-errors |
| [grok-craftsman](https://github.com/Godz57/grok-craftsman) | Always-on quality (TDD, Clean Code, flat-first) |
| [grok-pentest](https://github.com/Godz57/grok-pentest) | OWASP / vibe-code security |
| [grok-strix](https://github.com/Godz57/grok-strix) | Deep AI pentest with PoC (Docker + API) |
| [grok-cyber-skills](https://github.com/Godz57/grok-cyber-skills) | On-demand router for 817 cyber playbooks |
| [grok-ai-memory](https://github.com/Godz57/grok-ai-memory) | Long-term memory + Grok↔Pi handoff |

### Quick routing

| Situation | Action |
|-----------|--------|
| Build feature properly | `/superpowers` |
| Code quality police | Craftsman ON |
| Debug bug | `systematic-debug` + `tdd` |
| Loop until green | `/loop-zero-errors` |
| App security | `/pentest-whitebox` |
| Deep PoC pentest | `/strix-scan` (authorized only) |
| SOC/DFIR/cloud | `/cyber-find` → `/cyber-run` |
| Resume Grok/Pi | `/memory-handoff` |
| Browser UI | `playwright-cli` (MCP optional) |

Full tables and anti-patterns: [`rules/tooling-playbook.md`](./rules/tooling-playbook.md) · human copy: [`TOOLING-PLAYBOOK.md`](./TOOLING-PLAYBOOK.md)

## Suggested stack order for new users

1. **This playbook** (routing)
2. **Superpowers** + **Craftsman** (build quality)
3. **Loops** when you need overnight / drain-until-green
4. **Pentest** before deploy; **Strix** only for deep authorized scans
5. **Cyber-skills** if you do SOC/DFIR work
6. **ai-memory** if you switch Grok ↔ Pi or multi-day projects
7. **playwright-cli** for UI smoke without MCP token tax

## Auth / legal

Security kits refuse unauthorized third-party targets. Own localhost/staging only unless you have written authorization.

## License

MIT
