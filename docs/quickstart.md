# Quickstart / クイックスタート

## Requirements / 必要なもの

- a LINE Official Account with Messaging API enabled
- a macOS host that can stay on
- a Cloudflare-managed domain
- `cloudflared`
- Hermes Agent installed

- Messaging API を有効にした LINE Official Account
- 常時起動できる macOS ホスト
- Cloudflare で管理するドメイン
- `cloudflared`
- Hermes Agent

## Minimal flow / 最短の流れ

1. Set up a LINE Messaging API channel
2. get `LINE_CHANNEL_ACCESS_TOKEN`
3. get `LINE_CHANNEL_SECRET`
4. install Hermes from the working branch
5. configure a fixed webhook with Cloudflare Tunnel
6. point LINE Developers to `https://<hostname>/line/webhook`
7. run Hermes on the Primary Mac

1. LINE Messaging API チャネルを作る
2. `LINE_CHANNEL_ACCESS_TOKEN` を取る
3. `LINE_CHANNEL_SECRET` を取る
4. working branch から Hermes を入れる
5. Cloudflare Tunnel で固定 webhook を作る
6. LINE Developers で `https://<hostname>/line/webhook` を指定する
7. Primary Mac で Hermes を動かす

## Recommended runtime model / 推奨ランタイム構成

- Primary Mac = owner runtime
- phone / other laptops = clients
- terminal access uses SSH/Tailscale to reach the same Primary-host Hermes

- Primary Mac = 正本の runtime
- phone / 他の laptop = client
- terminal access は SSH / Tailscale 経由で同じ Primary-host Hermes に接続

## Important note / 重要な注意点

If you run Hermes locally on a different machine, it will usually have a different `~/.hermes/state.db`.

別のマシンで Hermes をローカル起動すると、通常は別の `~/.hermes/state.db` を見ることになります。

If you want LINE and terminal to feel like the same Hermes, the terminal should target the same Primary host:

LINE と terminal を「同じ Hermes」として使いたいなら、terminal も同じ Primary host に向ける必要があります。

```bash
~/.hermes/hermes-agent/scripts/hermes-primary-cli.sh chat
```
