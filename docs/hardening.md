# Hardening notes

What this stack already does:

- All ports are bound to `127.0.0.1`. Put a reverse proxy with TLS in front for remote access.
- Grafana has no anonymous access, no sign-up, and refuses to start without `GRAFANA_ADMIN_PASSWORD`.
- Containers use `no-new-privileges` and memory limits. Config files are mounted read-only.
- Images are version-pinned through `.env`.
- Loki keeps 7 days of logs (`retention_period: 168h`).
- No Docker socket is mounted anywhere.

What it does not do:

- No TLS and no authentication on Loki or Alertmanager. They are only reachable from the host.
- The Alertmanager receivers are placeholders. Set real webhook, email or chat receivers.
- Single node, no backups of the Loki volume.
