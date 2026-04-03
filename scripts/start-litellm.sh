#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ ! -f "$ROOT_DIR/.env" ]]; then
  echo "Missing $ROOT_DIR/.env. Copy .env.example to .env and fill in credentials." >&2
  exit 1
fi

set -a
source "$ROOT_DIR/.env"
set +a

docker compose -f "$ROOT_DIR/docker-compose.yml" up -d
docker compose -f "$ROOT_DIR/docker-compose.yml" ps
