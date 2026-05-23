#!/bin/bash
# Sign a CSR with internal CA
CA_DIR="/etc/ssl/internal-ca"
CSR="${1:?Usage: $0 server.csr}"
CERT="${CSR%.csr}.crt"

openssl x509 -req -days 365     -CA "$CA_DIR/ca.crt"     -CAkey "$CA_DIR/ca.key"     -CAcreateserial     -in "$CSR" -out "$CERT"     -extfile <(printf "subjectAltName=DNS:$(openssl req -noout -subject -in "$CSR" | sed 's/.*CN=//')")
echo "Signed: $CERT (valid 365 days)"
