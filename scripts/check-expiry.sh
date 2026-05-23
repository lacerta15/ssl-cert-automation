#!/bin/bash
# Check SSL certificate expiry for a list of domains
DOMAINS="${1:-domains.txt}"
WARN_DAYS=30
[ -f "$DOMAINS" ] || { echo "Usage: $0 domains.txt"; exit 1; }

echo "=== SSL Expiry Check (warn at <${WARN_DAYS} days) ==="
while read -r domain; do
    [ -z "$domain" ] && continue
    expiry=$(echo | openssl s_client -servername "$domain" -connect "$domain:443" 2>/dev/null              | openssl x509 -noout -enddate 2>/dev/null | cut -d= -f2)
    if [ -z "$expiry" ]; then
        echo "[ERR] $domain — Could not connect"
        continue
    fi
    exp_epoch=$(date -d "$expiry" +%s)
    now_epoch=$(date +%s)
    days_left=$(( (exp_epoch - now_epoch) / 86400 ))
    if [ "$days_left" -lt "$WARN_DAYS" ]; then
        echo "[WARN] $domain — $days_left days (expires $expiry)"
    else
        echo "[OK]  $domain — $days_left days"
    fi
done < "$DOMAINS"
