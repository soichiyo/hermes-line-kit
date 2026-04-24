# Quickstart

## Requirements

- a LINE Official Account with Messaging API enabled
- a macOS host that can stay on
- a Cloudflare-managed domain
- `cloudflared`
- Hermes Agent installed

## Minimal flow

1. Set up a LINE Messaging API channel
2. get `LINE_CHANNEL_ACCESS_TOKEN`
3. get `LINE_CHANNEL_SECRET`
4. install Hermes from the working branch
5. configure a fixed webhook with Cloudflare Tunnel
6. point LINE Developers to `https://<hostname>/line/webhook`
7. run Hermes on the Primary Mac

## Recommended runtime model

- Primary Mac = owner runtime
- phone / other laptops = clients
- terminal access uses SSH/Tailscale to reach the same Primary-host Hermes

## Important note

If you run Hermes locally on a different machine, it will usually have a different `~/.hermes/state.db`.

If you want LINE and terminal to feel like the same Hermes, the terminal should target the same Primary host:

```bash
~/.hermes/hermes-agent/scripts/hermes-primary-cli.sh chat
```

