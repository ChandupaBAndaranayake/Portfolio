#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

npm run build

STANDALONE_DIR="$ROOT_DIR/.next/standalone"
DEPLOY_DIR="$ROOT_DIR/deployment"

if [[ ! -f "$STANDALONE_DIR/server.js" ]]; then
  echo "Next.js standalone server was not created at $STANDALONE_DIR/server.js" >&2
  exit 1
fi

rm -rf -- "$DEPLOY_DIR"
mkdir -p "$DEPLOY_DIR"
cp -a "$STANDALONE_DIR/." "$DEPLOY_DIR/"

mkdir -p "$DEPLOY_DIR/.next/static"
cp -a "$ROOT_DIR/.next/static/." "$DEPLOY_DIR/.next/static/"

if [[ -d "$ROOT_DIR/public" ]]; then
  mkdir -p "$DEPLOY_DIR/public"
  cp -a "$ROOT_DIR/public/." "$DEPLOY_DIR/public/"
fi

echo "Deployment bundle created at $DEPLOY_DIR"
