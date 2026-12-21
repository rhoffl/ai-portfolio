#!/usr/bin/env bash
set -euo pipefail
: "${PORTFOLIO_DOMAIN:?export PORTFOLIO_DOMAIN}"
curl --fail --silent --show-error --retry 6 --retry-delay 5 "https://${PORTFOLIO_DOMAIN}/healthz" | grep -qx ok
curl --fail --silent --show-error "https://${PORTFOLIO_DOMAIN}/" | grep -q 'AI Engineering Portfolio'
echo 'Base stack smoke tests passed; application tests must be added separately.'
