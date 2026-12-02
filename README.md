# security-log-stack

[![ci](https://github.com/zakaria-bzioui/security-log-stack/actions/workflows/ci.yml/badge.svg)](https://github.com/zakaria-bzioui/security-log-stack/actions/workflows/ci.yml)

A small security monitoring and log management stack on Docker Compose. It collects authentication and syslog data, stores it in Loki, raises alerts on suspicious activity mapped to MITRE ATT&CK, and shows it in a provisioned Grafana dashboard. Everything is configured as code.

```mermaid
flowchart LR
  A[auth.log file] --> P[Promtail]
  S[Remote hosts via rsyslog] -->|TCP 1514| P
  P --> L[Loki]
  L -->|ruler: detection rules| AM[Alertmanager]
  L --> G[Grafana]
  AM --> G
```

## What you get

- Loki 3 with 7 day retention and the ruler enabled
- Promtail reading a local `auth.log` and a syslog listener
- 5 detection rules: SSH brute force, root login, sudo failures, new local user, log pipeline stopped (see [docs/detections.md](docs/detections.md))
- Alertmanager with severity routing (critical goes to a separate receiver)
- Grafana with Loki and Alertmanager datasources and a "Security: Authentication Overview" dashboard
- Hardened defaults, see [docs/hardening.md](docs/hardening.md)
- CI: yamllint, dashboard JSON check, shellcheck, `docker compose config`

## Quick start

```bash
git clone https://github.com/zakaria-bzioui/security-log-stack.git
cd security-log-stack
cp .env.example .env     # then set GRAFANA_ADMIN_PASSWORD
make up
make simulate            # writes fake attack events to logs/auth.log
make smoke
```

- Grafana: http://127.0.0.1:3000 (dashboard folder "Security")
- Alertmanager: http://127.0.0.1:9093 (alerts appear a few minutes after `make simulate`)
- Loki: http://127.0.0.1:3100

## Layout

| Path | Purpose |
|---|---|
| `loki/` | Loki config and alert rules |
| `promtail/` | Log collection config |
| `alertmanager/` | Routing and receivers |
| `grafana/` | Provisioned datasources and dashboard |
| `scripts/` | Attack simulation and smoke test |
| `docs/` | Detections, log sources, hardening |

## Limits

- Lab and portfolio scale, single node.
- Alertmanager receivers are placeholders.
- Not tested against a real production host. Run `make simulate` first and tune thresholds for your environment.

## Related

- [zabbix-templates](https://github.com/zakaria-bzioui/zabbix-templates)
- [noc-observability-stack](https://github.com/zakaria-bzioui/noc-observability-stack)

MIT license.
