# PROJECT — Ashley Agent v1

## Mission

Evolve the **Hermes Agent** on the Mac Studio from a single-stock (MU) monitor into a
**personal chief-of-staff**: investing + AI/tech-sector + X intelligence, life
management ("don't let me forget crap"), and email triage — driven through **Telegram**
(the spine) and a **native web dashboard** (`:8787`, behind Tailscale).

The agent is **proactive but quiet**: it volunteers the right thing and stays silent
otherwise (heartbeat pattern — returns `HEARTBEAT_OK` and sends nothing when nothing
matters).

## System topology

```
MacBook Pro ── control station (Claude Code) ──ssh──▶ Mac Studio ── "Ashley Agent v1"
  ~/.claude (settings, GSD, hooks)                      ~/.hermes (Hermes install)
  this control repo lives here too                      gateway · dashboard :8787
                                                        local models (LM Studio :1234)
        │                                                       │
        └──────────────── Tailscale tailnet ───────────────────┘
                                                        ▲
                              Telegram (long-poll) ─────┘   Grok 4.3 (free, x_search)
```

- **MacBook Pro** — control station. Strongest Claude Code setup (multi-agent, hooks,
  SSH, git-tracked lifecycle). Hardened in Part A of the roadmap.
- **Mac Studio** — runs Hermes ("Ashley Agent v1"), the local model server, and the
  dashboard. 128 GB RAM → can host a large local model for always-on work.
- **Ai-Server** — existing monitoring stack (Beszel / Healthchecks) the agent's health
  checks hook into.

## Current state (live findings, to be fixed in Phase 1)

- **Two launchd gateways** (`ai.hermes.gateway`, `ai.hermes.gateway-market-checker`)
  share **one Telegram token** → `Conflict: terminated by other getUpdates` polling loop.
- Install is **~107 commits behind `main`** (`_config_version: 24`).
- `approvals: yolo` — unsafe once email is connected.
- Native capabilities already present but **unwired**: cron scheduler, Kanban,
  memory + Honcho, Himalaya email, Apple Reminders, blogwatcher (RSS), Grok web/X
  search, `market-monitor`, MCP, dashboard `:8787` + `/api/*`. Model routing slots
  (`providers`, `fallback_providers`, `auxiliary.*`) are all `auto`/empty.

## How to use this repo

Each Hermes phase gets a `/gsd:plan-phase` pass with **live config reads** before
execution (gateway-consolidation target, local-model pick, approval modes are
confirmed there against the real config — not assumed here). Update
[`snapshots/`](snapshots/) with redacted reality as you go, and append to
[`decisions.md`](decisions.md) when a call is made.

See [`.planning/roadmap.md`](.planning/roadmap.md) for the phased plan and
[`docs/capability-spec.md`](docs/capability-spec.md) for the target behavior.
