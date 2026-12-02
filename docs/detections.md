# Detections

Alert rules live in `loki/rules/security-alerts.yml` and are evaluated by the Loki ruler. Each rule carries an `attack` label with the MITRE ATT&CK technique it covers.

| Alert | Severity | ATT&CK | Logic |
|---|---|---|---|
| SSHBruteForce | high | T1110 Brute Force | More than 5 `Failed password` lines from one source IP in 5 minutes |
| SSHRootLoginSuccess | critical | T1078 Valid Accounts | Any `Accepted ... for root` in 5 minutes |
| SudoAuthFailures | medium | T1548.003 Sudo | More than 3 sudo authentication failures in 10 minutes |
| LocalUserCreated | high | T1136.001 Local Account | A `useradd` "new user" event in 10 minutes |
| AuthLogsStopped | medium | n/a | No `job="auth"` logs for 30 minutes (pipeline health) |

## Tuning

- Raise or lower the thresholds per environment. A public SSH host sees constant noise, an internal jump host should see almost none.
- Allow-list known scanners or admin IPs by adding `!= "x.x.x.x"` to the log selector.
- Test any change with `make simulate`, then check the Alertmanager UI on port 9093.

## Ideas to extend

- Windows event logs through Grafana Alloy.
- Web server logs (nginx 4xx/5xx and path scanning).
- fail2ban ban events as a log source.
