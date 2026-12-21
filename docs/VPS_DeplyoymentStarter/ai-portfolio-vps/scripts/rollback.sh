#!/usr/bin/env bash
set -euo pipefail
[[ $# -eq 2 ]] || { echo 'Usage: rollback.sh service immutable-image-reference' >&2; exit 1; }
SERVICE="$1"; IMAGE="$2"
[[ "$IMAGE" == *@sha256:* ]] || { echo 'Require digest-pinned image' >&2; exit 1; }
echo 'Rollback requires application override with IMAGE_* environment variables; update and redeploy manually after review.'
echo "Service: $SERVICE / Image: $IMAGE"
exit 2
