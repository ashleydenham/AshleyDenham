# Runbook — Telegram Gateway Consolidation (fix the polling conflict)

**Problem:** two launchd gateways — `ai.hermes.gateway` and
`ai.hermes.gateway-market-checker` — share **one Telegram bot token**. Both call
`getUpdates`, so Telegram kills one with `Conflict: terminated by other getUpdates` in a
loop.

**Target (D6):** **one gateway, one token.** Keep `ai.hermes.gateway` as the single
canonical primary; fold the market-checker's monitoring into it as a **skill/cron**.

> Confirm the live layout in `/gsd:plan-phase` before executing — verify which plist owns
> the token and what the market-checker profile actually runs.

## Steps

1. **Inspect** both services and profiles:
   ```bash
   launchctl list | grep hermes
   ls ~/Library/LaunchAgents/ai.hermes.*.plist
   # diff the two profiles in ~/.hermes/profiles/ to see what market-checker adds
   ```
2. **Migrate** the market-checker's monitoring into the primary as a cron/skill
   (the Phase 2 market-monitor watchlist supersedes most of it anyway).
3. **Disable + remove** the duplicate:
   ```bash
   launchctl bootout gui/$(id -u)/ai.hermes.gateway-market-checker 2>/dev/null || true
   rm ~/Library/LaunchAgents/ai.hermes.gateway-market-checker.plist
   ```
4. **Restart** the single primary:
   ```bash
   launchctl bootout   gui/$(id -u)/ai.hermes.gateway 2>/dev/null || true
   launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/ai.hermes.gateway.plist
   ```

## Verify

- `launchctl list | grep hermes` → **exactly one** gateway.
- Tail the gateway log → **no** `Conflict: terminated by other getUpdates`, clean
  long-poll.
- Send a message to the bot → it round-trips.
