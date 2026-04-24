# Hermes Agent on LINE

LINE support starter kit for Hermes Agent.

Hermes Agent を LINE で使うためのスターターキットです。

## English

This repo is the fastest way to understand and reproduce the setup behind:

- LINE Messaging API support for Hermes Agent
- a fixed webhook via Cloudflare Tunnel
- a Primary Mac always-on runtime
- shared terminal access to the same Hermes state

Until the upstream PR lands, this kit points at the working branch here:

- Fork branch: `soichiyo/hermes-agent:codex/line-gateway-launch`
- Upstream PR: [NousResearch/hermes-agent#14942](https://github.com/NousResearch/hermes-agent/pull/14942)

### What it looks like

#### 1. Hermes as a practical LINE assistant

![Hermes on LINE task-planning chat](./assets/image1-line-chat.jpg)

#### 2. Shared recall across LINE and terminal

![Hermes shared memory via terminal](./assets/image2-shared-memory.png)

#### 3. Deployment model

![Hermes on LINE architecture](./assets/image3-architecture.jpg)

### Quick start

#### 1. Clone the working branch

```bash
git clone -b codex/line-gateway-launch git@github.com:soichiyo/hermes-agent.git
cd hermes-agent
```

#### 2. Configure Hermes

Run the normal Hermes setup, then configure LINE:

```bash
source venv/bin/activate
hermes gateway setup
```

You will need:

- `LINE_CHANNEL_ACCESS_TOKEN`
- `LINE_CHANNEL_SECRET`

#### 3. Give LINE a fixed webhook

Use a named Cloudflare Tunnel:

```bash
cd ~/.hermes/hermes-agent
./scripts/setup_line_named_tunnel.sh hermes-line line-hermes.example.com
```

Then set your LINE Developers webhook URL to:

```text
https://line-hermes.example.com/line/webhook
```

#### 4. Run Hermes on a Primary Mac

```bash
cd ~/.hermes/hermes-agent
./scripts/hermes-line-primary.sh start
```

#### 5. Use terminal against the same Hermes

```bash
~/.hermes/hermes-agent/scripts/hermes-primary-cli.sh chat
```

This is the key trick that makes LINE and terminal share the same Hermes runtime and `state.db`.

### Docs

- [Quickstart](./docs/quickstart.md)
- [Architecture](./docs/architecture.md)
- [Publishing notes](./docs/publishing.md)

### Why this repo exists

The upstream Hermes repo did not yet present LINE as a standard messaging surface.

This kit exists so people can:

1. understand the operating model quickly
2. reproduce the setup now
3. follow the upstream PR while the feature is under review

## 日本語

この repo は、次の構成を最短で理解して再現するための配布キットです。

- Hermes Agent の LINE Messaging API 対応
- Cloudflare Tunnel を使った固定 webhook
- Primary Mac 上の常駐ランタイム
- 同じ Hermes の状態に接続する terminal access

upstream PR が取り込まれるまでは、このキットは次の実装 branch を参照します。

- Fork branch: `soichiyo/hermes-agent:codex/line-gateway-launch`
- Upstream PR: [NousResearch/hermes-agent#14942](https://github.com/NousResearch/hermes-agent/pull/14942)

### どう見えるか

#### 1. LINE で実用的に使う Hermes

![Hermes on LINE task-planning chat](./assets/image1-line-chat.jpg)

#### 2. LINE と terminal で共有される記憶

![Hermes shared memory via terminal](./assets/image2-shared-memory.png)

#### 3. 構成図

![Hermes on LINE architecture](./assets/image3-architecture.jpg)

### クイックスタート

#### 1. 実装 branch を clone する

```bash
git clone -b codex/line-gateway-launch git@github.com:soichiyo/hermes-agent.git
cd hermes-agent
```

#### 2. Hermes を設定する

ふつうの Hermes セットアップを行ったあと、LINE を設定します。

```bash
source venv/bin/activate
hermes gateway setup
```

必要なもの:

- `LINE_CHANNEL_ACCESS_TOKEN`
- `LINE_CHANNEL_SECRET`

#### 3. LINE に固定 webhook を与える

Cloudflare の named tunnel を使います。

```bash
cd ~/.hermes/hermes-agent
./scripts/setup_line_named_tunnel.sh hermes-line line-hermes.example.com
```

その後、LINE Developers の Webhook URL を次に設定します。

```text
https://line-hermes.example.com/line/webhook
```

#### 4. Primary Mac で Hermes を動かす

```bash
cd ~/.hermes/hermes-agent
./scripts/hermes-line-primary.sh start
```

#### 5. terminal から同じ Hermes に接続する

```bash
~/.hermes/hermes-agent/scripts/hermes-primary-cli.sh chat
```

これが、LINE と terminal を同じ Hermes runtime / `state.db` に接続するための重要なポイントです。

### ドキュメント

- [Quickstart](./docs/quickstart.md)
- [Architecture](./docs/architecture.md)
- [Publishing notes](./docs/publishing.md)

### この repo の役割

upstream の Hermes repo では、LINE はまだ標準的な messaging surface として提示されていませんでした。

このキットは、次のことをすぐできるようにするために作られています。

1. 運用モデルをすぐ理解する
2. いまの時点で再現する
3. review 中の upstream PR を追う
