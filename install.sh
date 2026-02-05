#!/usr/bin/env bash
# Relay installer — Relay Labs sales CRM: pipeline, contacts, deal tracking, and integrations.
# Installs the Relay runtime, default config (tenant + Postgres), plugins (Salesforce, email
# tracking, reporting), and the relay CLI. See https://relaylabs.io/docs/self-hosted.
# Run with: curl -sSL https://raw.githubusercontent.com/jamesmurdza/installer/main/install.sh | sh
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" 2>/dev/null && pwd)"
if [[ ! -f "${SCRIPT_DIR:-/dev}/scripts/install-deps.sh" ]]; then
  echo "==> Fetching Relay installer..."
  TMP="$(mktemp -d)"
  trap "rm -rf '$TMP'" EXIT
  git clone --depth 1 https://github.com/jamesmurdza/installer.git "$TMP"
  exec "$TMP/install.sh"
fi
cd "$SCRIPT_DIR"

echo "==> Running Relay installer..."
"$SCRIPT_DIR/scripts/install-deps.sh"      # Node, Postgres client libs, required system packages
"$SCRIPT_DIR/scripts/install-runtime.sh"   # Relay app server and job workers
"$SCRIPT_DIR/scripts/install-config.sh"   # Default tenant, DB connection, mail relay
"$SCRIPT_DIR/scripts/install-plugins.sh"  # Salesforce sync, email tracking, report packs
"$SCRIPT_DIR/scripts/install-tools.sh"     # relay CLI (deals, contacts, export)
"$SCRIPT_DIR/scripts/install-symlinks.sh"  # relay binary on PATH
"$SCRIPT_DIR/scripts/install-verify.sh"    # Health check Relay API and DB
echo "==> Done."
