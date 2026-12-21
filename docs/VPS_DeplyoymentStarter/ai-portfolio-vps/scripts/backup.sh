#!/usr/bin/env bash
set -euo pipefail
# Requires restic configured with an encrypted OFF-SERVER repository.
: "${RESTIC_REPOSITORY:?}"
: "${RESTIC_PASSWORD_FILE:?}"
: "${AWS_ACCESS_KEY_ID:?}"
: "${AWS_SECRET_ACCESS_KEY:?}"
cd "$(dirname "$0")/../deploy"
mkdir -p /var/backups/ai-portfolio
umask 077
OUT="/var/backups/ai-portfolio/portfolio-$(date -u +%Y%m%dT%H%M%SZ).dump"
trap 'rm -f "$OUT"' EXIT
# pg_dump is executed as the PostgreSQL container OS user, authenticating locally.
docker compose exec -T postgres sh -c 'export PGPASSWORD="$(cat /run/secrets/postgres_password)"; exec pg_dump -h 127.0.0.1 -U portfolio_admin -d portfolio -Fc' > "$OUT"
restic backup "$OUT" --tag postgres
restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 3 --prune
