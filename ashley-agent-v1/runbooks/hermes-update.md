# Runbook — Hermes Update (~107 commits behind, with rollback)

**Goal:** bring the install from `_config_version: 24` to upstream tip safely. ~107
commits may span several releases, so migrations and breaking changes are likely.

## Pre-flight

1. **Back up first** — [`backup-restore.md`](backup-restore.md), including the off-box copy.
2. Set `updates.pre_update_backup: true` in `config.yaml`.
3. Record current version + commit:
   ```bash
   git -C ~/.hermes/hermes-agent rev-parse HEAD
   hermes --version
   ```
4. **Read the CHANGELOG from current → target**, not just the latest release notes.
   `RELEASE_v0.15.0.md` is one hop; check every release between current and tip for
   breaking changes / required config edits.

## Update

```bash
hermes update          # runs config migrations from _config_version: 24
hermes doctor          # must come back clean
```

Restart the (single, post-consolidation) gateway:

```bash
launchctl bootout   gui/$(id -u)/ai.hermes.gateway 2>/dev/null || true
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/ai.hermes.gateway.plist
```

## If it fails — rollback

1. Restore the backup ([`backup-restore.md`](backup-restore.md) → Restore).
2. Reinstall the **prior** Hermes version (pin to the recorded commit / release tag).
3. `hermes doctor`; confirm Telegram round-trip.
4. Capture the failure (migration error, doctor output) in
   [`../decisions.md`](../decisions.md) before retrying.

## Verify (done)

- `git -C ~/.hermes/hermes-agent rev-parse HEAD` == upstream tip.
- `hermes doctor` clean.
- One gateway in `launchctl list | grep hermes`.
- Telegram round-trip works.
- Backups present and restorable.
