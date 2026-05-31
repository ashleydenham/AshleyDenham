# Runbook — Backup & Restore (Hermes / Mac Studio)

**When:** before any `hermes update`, config migration, or gateway surgery. The items
below are **irreplaceable and not in git.**

> Run on the Mac Studio (or over `ssh macstudio`). Paths assume the default
> `~/.hermes` install — confirm with `hermes doctor` / `hermes config path`.

## What to back up

| Item | Path | Why |
|---|---|---|
| Config | `~/.hermes/config.yaml` | All wiring, secrets, `_config_version` |
| Profiles | `~/.hermes/profiles/` | Gateway/agent profiles |
| State DB | `~/.hermes/state.db` | Cross-session memory / Honcho |
| Kanban DB | `~/.hermes/kanban.db` | Canonical task store (D2) |
| launchd plists | `~/Library/LaunchAgents/ai.hermes.*.plist` | Service definitions |
| Tone model | `~/.hermes/tone-merged/` + `tone-lora/` | Parked fine-tune (D4), **not in git** |

## Backup

```bash
TS=$(date +%Y%m%d-%H%M%S)
DEST=~/hermes-backups/$TS
mkdir -p "$DEST"
cp ~/.hermes/config.yaml "$DEST/"
cp -R ~/.hermes/profiles "$DEST/"
cp ~/.hermes/state.db ~/.hermes/kanban.db "$DEST/" 2>/dev/null || true
cp ~/Library/LaunchAgents/ai.hermes.*.plist "$DEST/" 2>/dev/null || true
cp -R ~/.hermes/tone-merged ~/.hermes/tone-lora "$DEST/" 2>/dev/null || true

# Also enable Hermes' own pre-update backup:
#   updates.pre_update_backup: true   (in config.yaml)
```

## Copy off-box (critical)

A failed update must not be able to destroy the only copy. Push the backup to another
tailnet host:

```bash
rsync -av "$DEST" macbook:~/hermes-backups/        # or any other Tailscale peer
```

## Restore

```bash
launchctl bootout gui/$(id -u)/ai.hermes.gateway 2>/dev/null || true   # stop services first
cp $DEST/config.yaml ~/.hermes/config.yaml
cp -R $DEST/profiles/. ~/.hermes/profiles/
cp $DEST/state.db $DEST/kanban.db ~/.hermes/ 2>/dev/null || true
cp $DEST/ai.hermes.*.plist ~/Library/LaunchAgents/ 2>/dev/null || true
# reinstall the prior Hermes version if the update itself was the problem (see hermes-update.md)
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/ai.hermes.gateway.plist
hermes doctor
```

**Verify restore:** `hermes doctor` clean; Telegram round-trip; Kanban + memory intact.
