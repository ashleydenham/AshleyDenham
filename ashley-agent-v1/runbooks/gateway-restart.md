# Runbook — Gateway / Dashboard / Model-Server Restart

Quick reference for the three long-running services on the Mac Studio.

> Use `gui/$(id -u)/<label>` for `launchctl` in modern macOS. `bootout` then `bootstrap`
> (the modern equivalent of unload/load).

## Telegram gateway

```bash
launchctl bootout   gui/$(id -u)/ai.hermes.gateway 2>/dev/null || true
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/ai.hermes.gateway.plist
launchctl list | grep hermes        # expect exactly one
```

## Dashboard (`:8787`)

```bash
launchctl bootout   gui/$(id -u)/ai.hermes.dashboard 2>/dev/null || true
launchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/ai.hermes.dashboard.plist
curl -sf http://127.0.0.1:8787/api/gateway >/dev/null && echo "dashboard OK"
# exposed tailnet-only via:  tailscale serve --bg 8787
```

## Local model server (LM Studio, `:1234`)

```bash
curl -sf http://127.0.0.1:1234/v1/models | head        # health check
# restart LM Studio's server from its UI/CLI; keep it under launchd keepalive (Phase 4)
```

## Health snapshot

```bash
launchctl list | grep hermes
curl -sf http://127.0.0.1:8787/api/gateway >/dev/null && echo "dash OK"  || echo "dash DOWN"
curl -sf http://127.0.0.1:1234/v1/models  >/dev/null && echo "local OK" || echo "local DOWN"
hermes doctor
```
