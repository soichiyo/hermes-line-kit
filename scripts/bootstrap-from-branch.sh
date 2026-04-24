#!/usr/bin/env bash
set -euo pipefail

TARGET_DIR="${1:-$HOME/Develop/hermes-agent-line}"
BRANCH="${BRANCH:-codex/line-gateway-launch}"
REPO="${REPO:-git@github.com:soichiyo/hermes-agent.git}"

if [[ -e "$TARGET_DIR" ]]; then
  echo "Target already exists: $TARGET_DIR" >&2
  exit 1
fi

git clone -b "$BRANCH" "$REPO" "$TARGET_DIR"
echo
echo "Cloned Hermes LINE branch into: $TARGET_DIR"
echo "Next:"
echo "  cd $TARGET_DIR"
echo "  source venv/bin/activate"
echo "  hermes gateway setup"
