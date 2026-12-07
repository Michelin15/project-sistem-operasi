#!/usr/bin/env bash
set -euo pipefail

echo "[2/3] Menginstal dependensi dan menyiapkan database..."
if [ -f /etc/os-release ]; then
    . /etc/os-release
    OS_ID=$ID
else
    echo "[ERROR] OS tidak dikenali!" >&2 && exit 1
fi

case "$OS_ID" in
    ubuntu|debian)
        export DEBIAN_FRONTEND=noninteractive
        apt-get update -y
        apt-get install -y nginx mariadb-server python3 python3-flask python3-pymysql gunicorn firewalld gettext-base
        ;;
    rhel|rocky|almalinux)
        dnf install -y nginx mariadb-server python3 python3-pip firewalld gettext
        pip3 install --quiet flask pymysql gunicorn
        ;;
    *)
        echo "[ERROR] Distro $OS_ID belum didukung!" >&2 && exit 1
        ;;
esac

systemctl enable --now mariadb
systemctl enable --now nginx
systemctl enable --now firewalld

cp -f app/app.py /var/www/webapp/app.py
chown webapp:webapp /var/www/webapp/app.py
chmod 0640 /var/www/webapp/app.py

mysql -e "CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;"
mysql -e "CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';"
mysql -e "GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'127.0.0.1';"
mysql -e "FLUSH PRIVILEGES;"
echo "[PASS] Instalasi paket & setup database selesai."
