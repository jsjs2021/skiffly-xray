#!/bin/sh
set -eu
: "${UUID:?UUID required}"
PORT="${PORT:-8080}"
cat > /tmp/config.json <<EOF
{"log":{"loglevel":"warning"},"inbounds":[{"port":$PORT,"listen":"0.0.0.0","protocol":"vless","settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"/vless"}}}],"outbounds":[{"protocol":"freedom","tag":"direct"}]}
EOF
XRAY_BIN="$(command -v xray || echo /usr/local/bin/xray)"
exec "$XRAY_BIN" run -c /tmp/config.json
