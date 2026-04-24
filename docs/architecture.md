# Architecture

```text
LINE user
  -> LINE Messaging API
  -> fixed HTTPS webhook
  -> Cloudflare Tunnel
  -> Primary Mac
  -> Hermes Agent Gateway
  -> model API

another Mac terminal
  -> SSH / Tailscale
  -> Primary Mac
```

## Why this shape

LINE requires a public webhook, so Tailscale alone is not enough.

The split is:

- Cloudflare Tunnel = public webhook ingress
- Tailscale / SSH = operator access
- Primary Mac = always-on Hermes runtime

## Shared-state behavior

LINE and terminal only share memory/session history when both reach the same Hermes runtime and the same `state.db`.

That is why this kit treats the Primary Mac as the source of truth.

