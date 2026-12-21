#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../deploy"
umask 077
mkdir -p secrets
for name in postgres_password grafana_password; do
  if [[ ! -f "secrets/$name" ]]; then openssl rand -hex 32 > "secrets/$name"; fi
done
if [[ ! -f .env ]]; then
  cp .env.example .env
  sed -i "s/REPLACE_WITH_RANDOM_SECRET/$(openssl rand -hex 32)/" .env
fi
echo 'Set actual domains in deploy/.env before starting. Never commit secrets.'
