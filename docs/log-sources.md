# Log sources

## Local file

Copy or mount an `auth.log` into `./logs/auth.log`. Promtail tails it with the label `job="auth"`. On Debian or Ubuntu:

```bash
sudo cp /var/log/auth.log logs/auth.log
```

For a live feed, bind-mount the real file in `docker-compose.yml` instead of copying.

## Remote hosts through rsyslog

On each Linux host, create `/etc/rsyslog.d/90-forward.conf`:

```
*.* action(type="omfwd" target="LOKI_HOST" port="1514" protocol="tcp" template="RSYSLOG_SyslogProtocol23Format")
```

Then `sudo systemctl restart rsyslog`. Logs show up in Loki with `job="syslog"` and a `host` label.

Promtail expects RFC 5424 messages, which is what the template above produces. The syslog port is bound to localhost by default. Put TLS or a VPN in front of it before exposing it to a network.
