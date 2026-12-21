#!/usr/bin/env bash
set -euo pipefail
[[ $# -eq 1 && -f "$1" ]] || { echo 'Usage: restore-db.sh /path/to/verified.dump' >&2; exit 1; }
echo 'DESTRUCTIVE RESTORE: existing database objects may be replaced.'
read -r -p 'Type RESTORE to proceed: ' response
[[ "$response" == RESTORE ]] || exit 1
cd "$(dirname "$0")/../deploy"
cat "$1" | docker compose exec -T postgres sh -c 'export PGPASSWORD="$(cat /run/secrets/postgres_password)"; exec pg_restore -h 127.0.0.1 -U portfolio_admin -d portfolio --clean --if-exists --no-owner --no-privileges'
