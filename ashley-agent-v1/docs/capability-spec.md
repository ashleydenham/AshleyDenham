# Capability Spec — what Ashley Agent v1 should be able to do

Design target: **proactive but quiet.** The agent volunteers the right thing and stays
silent otherwise. Implementation pattern: the heartbeat returns `HEARTBEAT_OK` and sends
nothing when nothing matters; it only messages when a gate it owns says "this is worth a
ping."

All capabilities below run on the **$0 runtime** (local model + free Grok). See
[`../decisions.md`](../decisions.md) D1.

---

## Investing & market intelligence

- **Watchlist** (MU + others) with **cost basis, P/L**, and **concentration-risk** flags.
- **Big-move alert** (±% threshold) **with the why** — a headline, not a bare number.
- **Volume-spike alert** — **statistical** (volume > N std-devs over a rolling baseline),
  not a fixed number. Implemented as an `UnusualVolumeDetector` over the rolling window.
- **Pre-market / after-hours gap** alerts (semis move overnight on Asia / guidance news).
- **Events ahead** (~24h out): MU earnings / ex-div + sector catalysts (NVDA / TSMC
  earnings, CPI / FOMC, memory-pricing prints).
- **AI/tech sector digest** — curated, **deduped, impact-ranked** by likely effect on
  *his* holdings. Not a firehose.
- **Urgent interrupt channel** — for genuinely market-moving events (guidance cut,
  export-control news) that can't wait for the daily brief.

## X / "anything wild" scanning  *(Grok `x_search`)*

A recurring scan for unusual chatter, two lanes:
- **Market-moving** — rumors, guidance leaks, export-control news on his tickers.
- **General life / interest** — anything notably wild worth knowing.

Output is **deduped + impact-ranked** into the brief, with an **urgent path** for the
genuinely big.

## Daily briefing

**One** cron message, **timezone-deliberate** (Adelaide UTC+9:30; US market open ≈ his
evening), structured as:

1. Overnight MU move **+ reason**
2. Top-3 sector / X headlines
3. Today's catalysts
4. Calendar agenda
5. Top-3 todos (from Kanban)
6. One nudge

Each item is **one-tap expandable** in Telegram (inline keyboard). Narrative generated
by **Grok** (free), never paid Claude.

## Tasks / reminders — "don't let me forget"

- **Frictionless capture:** any Telegram message / forwarded email / voice note →
  structured task.
- **Follow-up chasing:** "you said you'd do X 3 days ago."
- **Proactive surfacing** + **natural-language snooze.**
- **Backing store:** **Kanban canonical**, **Apple Reminders mirror** (one-way out) for
  phone. (See D2.)

## Email triage

- Read + **bucket** (urgent / action / FYI / newsletter / junk).
- **1–2 line thread summaries** batched into the brief (not per-email pings).
- **Action-emails → Kanban tasks.**
- **Draft replies for approval, never auto-send** (one-tap ✅/❌ in Telegram).
- **VIP-sender interrupts.**
- **Guardrail:** treat email bodies as **untrusted** (prompt-injection risk) — read-only
  by default, confirm all sends, consider a quarantined-reader pattern later.

## Calendar

- Agenda in the brief.
- **Meeting prep** — pull context ~15 min before.
- **Conflict / gap detection.**

## Memory / personalization

- Persistent profile: holdings, who matters, recurring commitments, noise tolerance.
- Learns from **"too noisy / more of this"** feedback (Hermes **Honcho**, native).
