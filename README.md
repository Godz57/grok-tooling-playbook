# Grok Tooling Playbook

> **When to use what** across the Godz57 Grok kit stack.  
> **Start here** for new users: decision map + one-shot stack installer.

Installs a durable rule + `AGENTS.md` pointer so Grok routes work to the right kit instead of inventing parallel workflows. Optionally clones and installs the whole companion stack in order.

## Why it helps others

Without a playbook, agents (and humans) tend to:

- reinvent process when Superpowers already covers design → TDD → verify
- load 817 cyber skills always-on instead of the router
- jump to Strix when a white-box pass is enough
- forget that Grok needs `/memory-handoff` (Pi auto-handoffs)

This repo is the short map + install glue for the whole stack.

## Quick start (full stack)

```powershell
git clone https://github.com/Godz57/grok-tooling-playbook.git
cd grok-tooling-playbook
.\scripts\install-stack.ps1
```

```bash
git clone https://github.com/Godz57/grok-tooling-playbook.git
cd grok-tooling-playbook
chmod +x scripts/*.sh
./scripts/install-stack.sh
```

Then open a **new** Grok session.

### Profiles

| Profile | Kits |
|---------|------|
| **Full** (default) | playbook → superpowers → craftsman → loops → pentest → strix → cyber → ai-memory |
| **Core** | playbook + superpowers + craftsman |
| **Dev** | Core + loops + ai-memory |
| **Security** | Core + pentest + strix + cyber-skills |

```powershell
.\scripts\install-stack.ps1 -Profile Core
.\scripts\install-stack.ps1 -Profile Dev
.\scripts\install-stack.ps1 -Profile Security
.\scripts\install-stack.ps1 -Profile Full -Project   # install into ./.grok of cwd
```

```bash
./scripts/install-stack.sh core
./scripts/install-stack.sh dev
./scripts/install-stack.sh security
./scripts/install-stack.sh full project
```

### How install-stack resolves sources

1. Uses this checkout for `grok-tooling-playbook`
2. If sibling folders exist (e.g. `../grok-superpowers` from a monorepo / Desktop layout) → install from local
3. Else clones into `~/.grok/src/<kit>` (override with `$env:…` / `SOURCE_ROOT` / `-SourceRoot`)
4. Runs each kit’s `scripts/install.ps1` / `install.sh` in order
5. Optional `git pull --ff-only` on existing clones (`-NoPull` / `NO_PULL=1` to skip)

**Does not** install Docker, Strix binary, ai-memory server, or Playwright — only Grok rules/skills/commands wrappers. Upstream tools stay manual.

## Playbook-only install

```powershell
.\scripts\install.ps1
# .\scripts\install.ps1 -Project
```

```bash
./scripts/install.sh
./scripts/install.sh project
```

| Piece | Destination |
|-------|-------------|
| Rule `tooling-playbook.md` | `~/.grok/rules/tooling-playbook.md` |
| AGENTS pointer block | `~/.grok/AGENTS.md` (marked, re-run safe) |

## After install

1. Open a **new** Grok session (global `AGENTS.md` + rules load).
2. Ask: *“qual kit uso pra X?”* or start with `/superpowers`.
3. Optional upstream:

   - Docker + [Strix](https://github.com/usestrix/strix) CLI + LLM key → `/strix-scan`
   - [ai-memory](https://github.com/akitaonrails/ai-memory) server on `:49374` → `/memory-handoff`
   - `npm i -g @playwright/cli` → cheap browser smoke

Optional Grok experimental memory in `~/.grok/config.toml`:

```toml
[memory]
enabled = true
```

## Companion kits (Godz57)

Every companion README links back here under **Start here**.

| Kit | Role |
|-----|------|
| **This repo** | When-to-use map + `install-stack` |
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

## Suggested order (manual)

1. **This playbook** (routing)
2. **Superpowers** + **Craftsman** (build quality)
3. **Loops** when you need overnight / drain-until-green
4. **Pentest** before deploy; **Strix** only for deep authorized scans
5. **Cyber-skills** if you do SOC/DFIR work
6. **ai-memory** if you switch Grok ↔ Pi or multi-day projects
7. **playwright-cli** for UI smoke without MCP token tax

Or just run `install-stack` with the profile you need.

## Auth / legal

Security kits refuse unauthorized third-party targets. Own localhost/staging only unless you have written authorization.

## License

MIT
