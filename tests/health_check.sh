#!/usr/bin/env bash
set -euo pipefail

echo "=== MEMULAI HEALTH CHECK OTOMATIS ==="
systemctl is-active --quiet nginx && echo "[PASS] Nginx aktif"
systemctl is-active --quiet webapp.service && echo "[PASS] Backend webapp.service aktif"
systemctl is-active --quiet mariadb && echo "[PASS] MariaDB aktif"

sleep 2
curl -sSf http://127.0.0.1/health >/dev/null && echo "[PASS] Endpoint /health merespons 200 OK"

if ss -tulpn | grep 3306 | grep -q "0.0.0.0"; then
    echo "[FAIL] Port 3306 masih terbuka untuk publik!" >&2
    exit 1
else
    echo "[PASS] Port 3306 terisolasi di loopback"
fi
