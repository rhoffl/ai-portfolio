# Operations runbook

## Provision
1. Create a Hetzner Cloud account and API token; confirm region and server size pricing in its live calculator. This template uses a configurable server type; no cost guarantee is implied.
2. Generate a dedicated SSH key: `ssh-keygen -t ed25519 -f ~/.ssh/ai-portfolio-vps`.
3. Set `TF_VAR_hcloud_token` in your local environment (never commit it).
4. Copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars`; set public key and your actual `/32` administrative IP.
5. `cd terraform && terraform init && terraform plan && terraform apply`.
6. Wait for cloud-init completion: `ssh -i ~/.ssh/ai-portfolio-vps deploy@SERVER_IP 'sudo cloud-init status --wait'`.
7. Set DNS A records for `portfolio.example.com` and `api.example.com` to the returned IP; replace example domains with your own.
8. Upload `deploy/` and `scripts/` to `/opt/ai-portfolio/` using rsync.
9. SSH to server; run `cd /opt/ai-portfolio && ./scripts/init-secrets.sh` and edit `deploy/.env` with actual domains.
10. `sudo ./scripts/deploy.sh`. Verify `curl -fsS https://YOUR_DOMAIN/healthz`.

## Security hardening still required
- Hetzner firewall allows SSH only from admin CIDRs. GitHub-hosted runners have dynamic IPs; the sample CI SSH deploy therefore cannot reach SSH unless a secure private runner, VPN overlay, or controlled ingress mechanism is added. Do NOT open port 22 to the world merely to make CI work.
- Configure an SSH-accessible self-hosted runner or private network deployment relay before enabling production CI. The provided workflow is a template, not a working unattended deployment in the default firewall configuration.
- Restrict Docker privileges: the sample deploy user has passwordless sudo for bootstrap convenience. Replace this with narrow commands and review sudoers before production. Docker daemon access is root-equivalent.
- Pin container images to reviewed digests, update packages and scan images. Avoid auto-upgrading breaking app versions.
- Add SSO/OIDC at the edge or application layer. GitHub OIDC does not automatically authenticate users to a VPS. The CI sample uses SSH keys, not OIDC. OIDC requires an additional identity-aware deployment broker or cloud-specific trust integration.
- Provision distinct per-app DB users/databases, separate credentials, and encrypted secrets; never reuse the admin database password.
- The Redis password is an environment variable in this baseline and may be visible to users with Docker access. Move it to a file-based secret or ACL configuration before sensitive production workloads.
- Do not enable public API routes without per-app auth and rate limiting. Implement upload size limits, egress controls, prompt-injection defenses and LLM budgets.

## Monitoring
Prometheus, node-exporter, and Grafana are internal-only. Use a local SSH port-forward bound to loopback via a reviewed compose override to access Grafana, or add a protected VPN. Configure alertmanager and external uptime checks before claiming 24/7 monitoring.

## Backup and restore
- Install restic, configure an encrypted off-server S3-compatible repository, `RESTIC_PASSWORD_FILE`, and storage credentials.
- Initialize with `restic init`; schedule `scripts/backup.sh` with systemd timer or cron. This backs up PostgreSQL logical data only, not uploads, Redis, Caddy certificates, or model artifacts. Add volume/object-store backups separately.
- Periodically test `restic restore latest --target /tmp/restore-test` on an isolated machine, then verify database restore into a disposable database.
- `scripts/restore-db.sh` is destructive; never run against live traffic without a maintenance window and verified snapshot.

## Rollback
Deploy images by immutable SHA256 digest, record prior digest in a release manifest, and roll back the compose image reference after approval. Restore the database only if schema compatibility requires it. The included rollback script intentionally refuses to change services without an application-specific verified compose mapping.

## Budget
A single VPS, offsite storage, domain, and occasional model API calls may fit under $100/month. Confirm real-time VPS pricing, bandwidth, storage, backup charges, and API spend. GPU inference and six continuously active services may exceed the budget. Use scheduled workers and resource limits after measurement.
