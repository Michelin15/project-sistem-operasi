#!/usr/bin/env bash
set -euo pipefail

echo "[3/3] Menerapkan network isolation dan security hardening..."
DB_CONF="/etc/mysql/mariadb.conf.d/50-server.cnf"
[ -f "/etc/my.cnf.d/mariadb-server.cnf" ] && DB_CONF="/etc/my.cnf.d/mariadb-server.cnf"

if [ -f "$DB_CONF" ]; then
    sed -i 's/^bind-address.*/bind-address = 127.0.0.1/' "$DB_CONF"
    grep -q "^bind-address" "$DB_CONF" || echo -e "\n[mysqld]\nbind-address = 127.0.0.1" >> "$DB_CONF"
    systemctl restart mariadb
fi

firewall-cmd --zone=public --add-service=ssh --permanent >/dev/null
firewall-cmd --zone=public --add-service=http --permanent >/dev/null
firewall-cmd --zone=public --remove-port=3306/tcp --permanent >/dev/null 2>&1 || true
firewall-cmd --zone=public --remove-port=8000/tcp --permanent >/dev/null 2>&1 || true
firewall-cmd --reload >/dev/null

chmod 0600 /etc/shadow
chmod 0644 /etc/passwd
for svc in telnet.socket rsh.socket tftp.socket avahi-daemon; do
    if systemctl is-active --quiet "$svc" 2>/dev/null; then
        systemctl stop "$svc" && systemctl disable "$svc"
    fi
done

sha256sum /etc/passwd /etc/shadow /etc/ssh/sshd_config /etc/nginx/nginx.conf > /var/log/sys_baseline.sha256
chmod 0600 /var/log/sys_baseline.sha256

cat << 'INNER' > /usr/local/bin/check_integrity.sh
#!/usr/bin/env bash
if ! sha256sum --status -c /var/log/sys_baseline.sha256; then
    logger -p auth.alert "[SECURITY ALERT] Perubahan file konfigurasi ilegal terdeteksi!"
fi
INNER
chmod 0700 /usr/local/bin/check_integrity.sh

(crontab -l 2>/dev/null | grep -v "check_integrity.sh"; echo "0 * * * * /usr/local/bin/check_integrity.sh") | crontab -
echo "[PASS] Security hardening & isolasi jaringan selesai."
