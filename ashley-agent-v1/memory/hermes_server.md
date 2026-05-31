# hermes_server

**Ashley Agent v1 = the Hermes server on `macstudio`.** Personal chief-of-staff agent
(investing + AI/tech + X intelligence + life management + email), driven via Telegram
(spine) and a native dashboard on `:8787`.

## Where things live
- Install: `~/.hermes` on the Mac Studio (source is NOT in the control repo).
- Control/ops repo: private `Ashley-Agent-V1` (charter, roadmap, runbooks, redacted
  snapshots). Cross-links: `[[mac_studio]]`, `[[hammy_project]]`.
- Reached from the MacBook control station over SSH / Tailscale.

## The $0-runtime rule (load-bearing)
Runtime models = **local (Mac Studio 128 GB)** + **free Grok 4.3 (Grok Heavy)** only.
**Never wire the paid Claude API into Hermes.** Claude/Codex/Google are build-time only.
Escalation target is Grok; if Grok is down, fail safe to a raw local alert — never a paid
call.

## Task store
Kanban (`kanban.db`) is canonical; Apple Reminders mirrors out for phone. Todoist dropped.

## Live issues being worked (Phase 1)
- Two gateways shared one Telegram token → polling conflict (consolidating to one).
- Install ~107 commits behind `main` (`_config_version: 24`) → updating with rollback.
- `approvals: yolo` → tightening to confirm external/irreversible actions.

## Parked
Tone LoRA (`tone-merged/` + `tone-lora/`) — backed up, not built on yet.
