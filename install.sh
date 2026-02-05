#!/usr/bin/env bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "==> Running installer..."
"$SCRIPT_DIR/scripts/install-deps.sh"
"$SCRIPT_DIR/scripts/install-runtime.sh"
"$SCRIPT_DIR/scripts/install-config.sh"
"$SCRIPT_DIR/scripts/install-plugins.sh"
"$SCRIPT_DIR/scripts/install-tools.sh"
"$SCRIPT_DIR/scripts/install-symlinks.sh"
"$SCRIPT_DIR/scripts/install-verify.sh"
echo "==> Done."
