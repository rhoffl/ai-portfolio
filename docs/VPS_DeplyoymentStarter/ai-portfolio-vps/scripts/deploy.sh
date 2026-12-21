#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/deploy"
[[ -f .env ]] || { echo 'Missing deploy/.env' >&2; exit 1; }
[[ -s secrets/postgres_password && -s secrets/grafana_password ]] || { echo 'Run scripts/init-secrets.sh' >&2; exit 1; }
docker compose config --quiet
docker compose pull
docker compose up -d --remove-orphans
docker compose ps
