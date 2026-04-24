# Hermes Agent on LINE

EN: LINE support starter kit for Hermes Agent.

JP: Hermes Agent を LINE で使うためのスターターキットです。

EN: This repo is the fastest way to understand and reproduce the setup behind:

JP: この repo は、次の構成を最短で理解して再現するための配布キットです。

- LINE Messaging API support for Hermes Agent
- a fixed webhook via Cloudflare Tunnel
- a Primary Mac always-on runtime
- shared terminal access to the same Hermes state

- Hermes Agent の LINE Messaging API 対応
- Cloudflare Tunnel を使った固定 webhook
- Primary Mac 上の常駐ランタイム
- 同じ Hermes の状態に接続する terminal access

EN: Until the upstream PR lands, this kit points at the working branch here:

JP: upstream PR が取り込まれるまでは、このキットは次の実装 branch を参照します。

- Fork branch: `soichiyo/hermes-agent:codex/line-gateway-launch`
- Upstream PR: [NousResearch/hermes-agent#14942](https://github.com/NousResearch/hermes-agent/pull/14942)

## What it looks like

### 1. Hermes as a practical LINE assistant / LINE で実用的に使う Hermes

![Hermes on LINE task-planning chat](./assets/image1-line-chat.jpg)

### 2. Shared recall across LINE and terminal / LINE と terminal で共有される記憶

![Hermes shared memory via terminal](./assets/image2-shared-memory.png)

### 3. Deployment model / 構成図

![Hermes on LINE architecture](./assets/image3-architecture.jpg)

## Quick start / クイックスタート

### 1. Clone the working branch / 実装 branch を clone する

```bash
git clone -b codex/line-gateway-launch git@github.com:soichiyo/hermes-agent.git
cd hermes-agent
```

### 2. Configure Hermes / Hermes を設定する

EN: Run the normal Hermes setup, then configure LINE:

JP: ふつうの Hermes セットアップを行ったあと、LINE を設定します。

```bash
source venv/bin/activate
hermes gateway setup
```

EN: You will need:

JP: 必要なもの:

- `LINE_CHANNEL_ACCESS_TOKEN`
- `LINE_CHANNEL_SECRET`

### 3. Give LINE a fixed webhook / LINE に固定 webhook を与える

EN: Use a named Cloudflare Tunnel:

JP: Cloudflare の named tunnel を使います。

```bash
cd ~/.hermes/hermes-agent
./scripts/setup_line_named_tunnel.sh hermes-line line-hermes.example.com
```

EN: Then set your LINE Developers webhook URL to:

JP: その後、LINE Developers の Webhook URL を次に設定します。

```text
https://line-hermes.example.com/line/webhook
```

### 4. Run Hermes on a Primary Mac / Primary Mac で Hermes を動かす

```bash
cd ~/.hermes/hermes-agent
./scripts/hermes-line-primary.sh start
```

### 5. Use terminal against the same Hermes / terminal から同じ Hermes に接続する

```bash
~/.hermes/hermes-agent/scripts/hermes-primary-cli.sh chat
```

EN: This is the key trick that makes LINE and terminal share the same Hermes runtime and `state.db`.

JP: これが、LINE と terminal を同じ Hermes runtime / `state.db` に接続するための重要なポイントです。

## Docs / ドキュメント

- [Quickstart](./docs/quickstart.md)
- [Architecture](./docs/architecture.md)
- [Publishing notes](./docs/publishing.md)

## Why this repo exists / この repo の役割

EN: The upstream Hermes repo did not yet present LINE as a standard messaging surface.

JP: upstream の Hermes repo では、LINE はまだ標準的な messaging surface として提示されていませんでした。

EN: This kit exists so people can:

JP: このキットは、次のことをすぐできるようにするために作られています。

1. understand the operating model quickly
2. reproduce the setup now
3. follow the upstream PR while the feature is under review

1. 運用モデルをすぐ理解する
2. いまの時点で再現する
3. review 中の upstream PR を追う
