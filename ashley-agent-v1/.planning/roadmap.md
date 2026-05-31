# Roadmap — Ashley Agent v1

Execution sequence. Each Hermes phase gets a `/gsd:plan-phase` pass with **live config
reads** before execution.

```
Part A ─▶ Part B ─▶ Part C (Phase 1) ─▶ Phase 2 ─▶ Phase 3 ─▶ Phase 4 ─▶ Part F
harden    repo       stabilize           brief+X    local      email+      UI
CC        (this)     Hermes              (Grok)     offload    tasks+ops   polish
```

| Part | Runs on | Web-session-doable? |
|---|---|---|
| A — Harden Claude Code | MacBook `~/.claude/` | No (local config) |
| B — Control/ops repo | new private `Ashley-Agent-V1` | **Yes** (this scaffold) |
| C — Stabilize Hermes | Mac Studio `~/.hermes/` via SSH | No |
| D — Capability spec | this repo (`docs/`) | **Yes** (done) |
| E — Build-out (Ph 2–4) | Mac Studio | No |
| F — UI | Mac Studio | No |

---

## Part A — Harden Claude Code on the MacBook  *(first; local)*

Via the `update-config` skill on `~/.claude/settings.json` + `settings.local.json`:

- [ ] Default model `claude-opus-4-7` → **`claude-opus-4-8`** (supports fast mode).
- [ ] Add permissions: read-only git (`git status/log/diff/fetch/branch`) +
      `ssh macstudio*` / `ssh ai-server*` (stop remote-mgmt prompts).
- [ ] Trim MCPs: remove `CoCounsel Legal`, `Lawve AI` (stale legal auth) **and the
      `Todoist` MCP** (D2). Keep `Hugging Face`, `claude-in-chrome`, `Spotify`, `Uber`.
- [ ] Clean plugin blocklist test artifacts: `code-review@claude-plugins-official`
      ("just-a-test"), `fizz@testmkt-marketplace`; re-enable real `code-review` if wanted.
- [ ] Add user `~/.claude/CLAUDE.md`: machine role (control station), SSH targets,
      conventions ("Ashley Agent v1 = Hermes on macstudio"; control repo
      `Ashley-Agent-V1`), and the **model-economics rule** (D1).
- [ ] Keep unchanged: superpowers, GSD (+18 agents), frontend-design, claude-hud
      statusline, the 5 GSD hooks, memory system.
- **Verify:** re-read both settings (model = `claude-opus-4-8`, perms present, 3 MCPs
  gone); fresh session loads statusline + hooks.

## Part B — Bootstrap `Ashley-Agent-V1`  *(this scaffold)*

- [x] Author scaffold (this folder).
- [ ] Run [`../scripts/bootstrap-repo.sh`](../scripts/bootstrap-repo.sh) locally → create
      private repo, transplant, push.
- [ ] Run `/gsd:new-project` in the new repo (generates `.planning/` machinery, links).
- [ ] Add memory files (`memory/hermes_server.md` + `MEMORY.md` pointer) into the GSD
      memory system; cross-link `[[mac_studio]]`, `[[hammy_project]]`.

## Part C — Stabilize Hermes  *(GSD Phase 1; Studio)*

First milestone: a stable, single-gateway, up-to-date Hermes before any new features.

- [ ] **Back up first** (see [`../runbooks/backup-restore.md`](../runbooks/backup-restore.md)):
      `config.yaml`, `profiles/`, `state.db`, `kanban.db`, launchd plists, **`tone-merged/`
      + `tone-lora/`**; set `updates.pre_update_backup: true`; copy off-box.
- [ ] **Fix Telegram** → one gateway/one token (D6;
      [`../runbooks/telegram-consolidation.md`](../runbooks/telegram-consolidation.md)).
- [ ] **Update** with rollback path
      ([`../runbooks/hermes-update.md`](../runbooks/hermes-update.md)): read CHANGELOG
      current→target, `hermes update`, `hermes doctor`.
- [ ] **Tighten safety:** `approvals: yolo` → confirm external/irreversible (email send,
      file deletes). Email stays read-only until Phase 4.
- **Verify:** one gateway in `launchctl list | grep hermes`; Telegram round-trip;
  `hermes doctor` clean; install at upstream tip; restorable off-box backup.

## Phase 2 — Market + X tooling + daily brief + alerts  ⭐  *(free Grok)*

- [ ] Generalise `market-monitor` MU → **watchlist** with per-ticker sensitivity (extend
      `scripts/mu_real_poll.py`); add std-dev `UnusualVolumeDetector`.
- [ ] Data: **Finnhub** primary (free, 60/min, bundled news); **Alpha Vantage** for
      options/historical; **yfinance** fragile fallback only. Keys → Hermes config
      secrets (redacted template in [`../snapshots/`](../snapshots/)).
- [ ] News + X: wire `blogwatcher` RSS (OpenAI/Anthropic/HF/MarkTechPost/arXiv cs.AI/
      Verge/TechCrunch) + **`x_search` (Grok)** "anything wild" scan; Grok dedupes +
      impact-ranks.
- [ ] Crons: **daily brief** (timezone-correct, idempotent) + **gated 5-min heartbeat**
      (cooldown, `HEARTBEAT_OK` when quiet) + **urgent interrupt** path. Narrative by Grok.
- **Verify:** watchlist alert fires with a reason; brief once/on time/no dupes; RSS + X
  digest arrives; synthetic spike → interrupt; **zero paid-model calls in logs**.

## Phase 3 — Local-model offload  *(128 GB Studio; cheaper/faster/private)*

- [ ] Stand up local tier: LM Studio `:1234`, large quant sized to 128 GB (70B-class or
      strong 32B high-quant), **32K+ context** for reliable tool-calling. Pick model in
      `/gsd:plan-phase` against live throughput.
- [ ] Move always-on work onto it: polling, classification, email bucketing, "worth a
      ping?" gate, digest dedupe/ranking. Grok stays the escalation target.
- [ ] Wire `auxiliary.*` → local model; set `fallback_model`; market-monitor escalation
      triggers (std-dev volume, % move, options anomaly, explicit question, low
      local-confidence).
- [ ] Guardrails: per-tier daily caps + escalation logging (trigger/model/outcome);
      **fail-safe to raw local alert if Grok unreachable — never escalate to paid Claude.**
- [ ] Synergy check: evaluate **Hammy** (Qwen3.5-35B, RunPod) as extra analyst tier *only
      if* free/owned.
- **Verify:** routine polls on local model (Grok call count drops, still $0); synthetic
  spike escalates to Grok + logged; local-down falls back; Grok-down → raw local alert.

## Phase 4 — Email + tasks + reliability/ops

- [ ] Email: configure **Himalaya** (IMAP read-first; app-password/OAuth least-privilege).
      Triage cron (local buckets, Grok summarizes) → ranked summary in brief; drafts held
      for one-tap ✅ approval. Untrusted-body guardrail.
- [ ] Tasks: Kanban capture (canonical) + Apple Reminders one-way sync out + follow-up
      chasing. No Todoist.
- [ ] Reliability: launchd keepalive on gateway + dashboard + local model server;
      health-check (ping Telegram + `:1234`/`:1235`) into Beszel/Healthchecks;
      alert-on-silence; idempotent crons.
- **Verify:** ranked email summary; draft awaits ✅; action-email → Kanban card; gateway
  kill → health alert.

## Part F — UI polish

- [ ] Telegram: BotFather slash commands (`/brief`, `/market`, `/x`, `/todo`, `/skills`);
      inline-keyboard confirmations; scheduled pushes; later voice in/out (faster-whisper).
- [ ] Web: native dashboard (`:8787`, `/api/*`, SSE) as launchd daemon, localhost-bound,
      via `tailscale serve` (auto-HTTPS, tailnet-only). Bespoke Next.js dashboard is an
      optional later phase only if native proves limiting. No Open WebUI.
- **Verify:** dashboard only over Tailscale (`https://<host>.ts.net`); slash commands work.

---

## Parked
- **Tone LoRA** (D4) — keep backed up, don't build on now.
