#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOOKS_DIR="$SCRIPT_DIR/.git/hooks"

mkdir -p "$HOOKS_DIR"
cp "$SCRIPT_DIR/pre-commit.example" "$HOOKS_DIR/pre-commit"
chmod +x "$HOOKS_DIR/pre-commit"

echo "pre-commit hook installed at $HOOKS_DIR/pre-commit"
