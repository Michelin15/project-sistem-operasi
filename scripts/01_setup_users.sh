#!/usr/bin/env bash
set -euo pipefail

echo "[1/3] Menyiapkan user dan direktori aplikasi..."
getent group webapp >/dev/null || groupadd -r webapp
if ! id -u webapp >/dev/null 2>&1; then
    useradd -r -g webapp -s /sbin/nologin -d /var/www/webapp -m -c "Web Application Daemon" webapp
fi
mkdir -p /var/www/webapp/data /var/log/webapp
chown -R webapp:webapp /var/www/webapp /var/log/webapp
chmod 0750 /var/www/webapp /var/log/webapp
echo "[PASS] Setup user & direktori selesai."
