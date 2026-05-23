#!/bin/bash
# Certbot renewal with nginx reload
certbot renew --quiet --deploy-hook "systemctl reload nginx"
if [ $? -eq 0 ]; then
    echo "[$(date)] Certificates renewed or up to date"
else
    echo "[$(date)] ERROR: Certificate renewal failed" >&2
    exit 1
fi
