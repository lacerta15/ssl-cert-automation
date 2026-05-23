#!/bin/bash
# Generate wildcard cert via DNS challenge
DOMAIN="${1:?Usage: $0 example.com}"
certbot certonly     --manual     --preferred-challenges dns     -d "*.${DOMAIN}"     -d "${DOMAIN}"     --agree-tos     --email ops@"$DOMAIN"
echo "Wildcard cert for *.$DOMAIN saved in /etc/letsencrypt/live/$DOMAIN/"
