# AI Portfolio — VPS Deployment Starter

This is a **reusable infrastructure implementation**, not a verified deployment of the six applications. The application repositories have not been inspected. The landing page is functional; API routes are deliberately disabled until integrations and security are reviewed.

## Included
- Hetzner Cloud Terraform VPS, firewall and cloud-init bootstrap
- Docker Compose with Caddy HTTPS, PostgreSQL/pgvector, Redis, Prometheus, Grafana, node-exporter
- Static portfolio landing page
- GitHub Actions infrastructure delivery template and app image CI template
- Local secrets initialization, deployment, smoke tests, logical DB backup and guarded restore
- Per-project integration matrix and operations guide

## Start here
Read `docs/OPERATIONS.md`, then `docs/INTEGRATION_MATRIX.md`.

## Known blockers to true production readiness
1. Real app code, Dockerfiles, migrations, endpoints and tests require inspection.
2. Default firewall limits SSH to your admin IP; hosted GitHub Actions cannot SSH until a secure deployment path is configured.
3. The CI workflow uses SSH, **not IAM/OIDC**. A VPS has no native AWS IAM. Implement a trusted OIDC deployment broker if federated authentication is required.
4. External backups, monitoring alerts, SSO, image scans, per-app DB isolation, secret rotation and tested rollback are not yet fully automated.
5. Database and Redis credentials need per-application hardening; do not treat the baseline as a finished compliance deployment.

This package intentionally fails closed on unknown application endpoints and cannot be honestly represented as all six apps deployed.
