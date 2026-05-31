# Decision Log — Ashley Agent v1

Append-only. Newest at top. Each entry: decision, rationale, date, status.

---

## D1 — Model economics: $0 runtime (local + free Grok); paid Claude is build-only
**Date:** 2026-05-31 · **Status:** Locked

The **agent runtime must cost $0**. Allowed runtime models:
- **Grok 4.3 — FREE** under the Grok Heavy plan. The **analyst workhorse**: market &
  news reasoning, **X/Twitter scanning** ("anything wild going on" — market *and*
  general life), sector digest, and the daily-brief narrative. `x_search` uses Grok.
- **Local models on the Mac Studio (128 GB) — FREE, private, fast, no rate limits.**
  The **always-on tier**: high-frequency polling, classification, email bucketing, the
  "is this worth a ping?" gate, digest dedupe/ranking. Used aggressively; escalates to
  Grok only when something is genuinely interesting.

**The paid Claude API is NEVER wired into Hermes.** Claude (Claude Code / **Claude Max
x20**), **ChatGPT Pro (Codex)**, and **Google Pro** are for *building/researching* the
system, not for the running agent.

**Guardrail:** escalation target is Grok (free). If Grok is unreachable, **fail safe to
a raw local-generated alert — never silently upgrade to a paid model.** Phase
verification asserts "zero paid-model calls in logs."

*Rationale:* Grok Heavy already includes Grok 4.3 at no marginal cost; the Studio's
128 GB makes a large local model practical; Claude credits are scarce and best spent on
engineering, not on a 24/7 poll loop.

---

## D2 — Tasks: Hermes Kanban is canonical; Apple Reminders mirrors out; Todoist dropped
**Date:** 2026-05-31 · **Status:** Locked

**Kanban** (`kanban.db`, native, visible in the `:8787` dashboard) is the single source
of truth for tasks. **Apple Reminders** receives a **one-way sync out** for phone
surfacing. **Todoist is dropped**, and its **Claude Code MCP is removed** in Part A.

*Rationale:* Kanban is native, already wired into the dashboard, and needs no extra
auth; Reminders gives phone/watch surfacing for free. Todoist would add a third system
and an auth dependency for no gain.

---

## D3 — Control/ops repo is a NEW private repo `Ashley-Agent-V1`
**Date:** 2026-05-31 · **Status:** Locked

The control/ops repo is a **new private GitHub repo `Ashley-Agent-V1`**, created locally
and pushed. It is **not** this portfolio repo and **not** a copy of Hermes source.

*Note:* The initial scaffold was authored in a remote web session that could only write
to `ashleydenham/ashleydenham`, so it lives temporarily under `ashley-agent-v1/` there.
[`BOOTSTRAP.md`](BOOTSTRAP.md) / [`scripts/bootstrap-repo.sh`](scripts/bootstrap-repo.sh)
transplant it into the real private repo.

---

## D4 — Tone LoRA fine-tune parked
**Date:** 2026-05-31 · **Status:** Parked

Keep `tone-merged/` + `tone-lora/` backed up; do **not** build on them now. Revisit as a
stylistic layer once the agent itself is solid.

---

## D5 — Sequencing: value first (Grok), then local offload, then expand
**Date:** 2026-05-31 · **Status:** Locked

Because local + Grok are both free, the full product can run on free tiers from day one.
Order: **Phase 2** ships the user-visible product (brief + alerts + X) on free Grok →
**Phase 3** offloads the always-on work onto the local model (cheaper/faster/private) →
**Phase 4** expands surface (email + tasks + ops). No phase ever introduces a paid
runtime model.

---

## D6 — Telegram: consolidate to one gateway, one token
**Date:** 2026-05-31 · **Status:** Locked (target; confirm in `/gsd:plan-phase`)

Keep **`ai.hermes.gateway`** as the single canonical primary; fold the market-checker's
monitoring into it as a skill/cron; `launchctl bootout` + remove
`ai.hermes.gateway-market-checker`. Confirm against live config before executing.

*Rationale:* two gateways sharing one bot token cause a `getUpdates` polling conflict.
