#!/usr/bin/env bash
set -euo pipefail

error_handler() {
    echo "[CRITICAL ERROR] Gagal di baris $1 pada perintah: $2" >&2
    exit 1
}
trap 'error_handler $LINENO "$BASH_COMMAND"' ERR

if [ "$EUID" -ne 0 ]; then
    echo "[ERROR] Jalankan dengan sudo: sudo ./deploy.sh" >&2
    exit 1
fi

if [ ! -f .env ]; then
    cp env.example .env
fi

set -a
source .env
set +a

bash scripts/01_setup_users.sh
bash scripts/02_install_deps.sh
bash scripts/03_configure_sec.sh

cp -f .env /var/www/webapp/.env
chown webapp:webapp /var/www/webapp/.env
chmod 0600 /var/www/webapp/.env

cp -f systemd/webapp.service /etc/systemd/system/webapp.service
systemctl daemon-reload
systemctl enable --now webapp.service
systemctl restart webapp.service

rm -f /etc/nginx/sites-enabled/default
envsubst '${APP_PORT}' < configs/nginx.conf.template > /etc/nginx/conf.d/webapp.conf
nginx -t
systemctl restart nginx

bash tests/health_check.sh
echo "=== DEPLOYMENT SELESAI 100% SUKSES ==="
