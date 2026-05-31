# snapshots/ — redacted config pulled from the Studio

Sanitized reflections of the live Hermes config, kept in git so the control repo mirrors
reality. **Redacted templates only.**

## Hard rule: never commit secrets

No tokens, API keys, app-passwords, OAuth secrets, bot tokens, or raw DBs. Replace every
secret with a placeholder like `<REDACTED:telegram_bot_token>`. The repo `.gitignore`
blocks `*.db`, `*.key`, `*.pem`, `.env*`, and anything under `secrets/`, but **redaction
is your responsibility** — `.gitignore` is the backstop, not the filter.

## How to refresh a snapshot

```bash
# On the Studio: copy config, then strip secrets before it ever touches git.
ssh macstudio 'cat ~/.hermes/config.yaml' \
  | sed -E 's/(token|key|secret|password)[[:space:]]*:.*/\1: <REDACTED>/I' \
  > config.snapshot.yaml
# Then eyeball it — the sed is a backstop, not a guarantee.
```

## Files (add as you go)

- `config.snapshot.yaml` — redacted `config.yaml` (model routing, crons, channels,
  approvals, `_config_version`).
- `launchd.snapshot.md` — `launchctl list | grep hermes` + plist labels/paths.
- `models.snapshot.md` — local model on `:1234` (name/quant/context), Grok wiring,
  `auxiliary.*` / `fallback_*` settings.
