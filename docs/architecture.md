# Architecture / 構成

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

## Why this shape / なぜこの形か

LINE requires a public webhook, so Tailscale alone is not enough.

LINE は public webhook を要求するので、Tailscale だけでは足りません。

The split is:

役割分担はこうです。

- Cloudflare Tunnel = public webhook ingress
- Tailscale / SSH = operator access
- Primary Mac = always-on Hermes runtime

- Cloudflare Tunnel = public webhook の入口
- Tailscale / SSH = 管理用アクセス
- Primary Mac = 常時稼働する Hermes runtime

## Shared-state behavior / 共有状態の考え方

LINE and terminal only share memory/session history when both reach the same Hermes runtime and the same `state.db`.

LINE と terminal が memory / session history を共有できるのは、両方が同じ Hermes runtime と同じ `state.db` に到達している場合だけです。

That is why this kit treats the Primary Mac as the source of truth.

そのため、この kit では Primary Mac を source of truth として扱います。
