#!/bin/bash

# Generate self-signed SSL certificate for webpack dev server
# This creates a certificate valid for localhost development

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CERT_FILE="$SCRIPT_DIR/dev-server.local.pem"
KEY_FILE="$SCRIPT_DIR/dev-server.local.key"

echo "Generating self-signed SSL certificate for development..."

# Generate private key and certificate in one command
openssl req -x509 -newkey rsa:4096 \
  -keyout "$KEY_FILE" \
  -out "$CERT_FILE" \
  -days 365 \
  -nodes \
  -subj "/C=US/ST=CA/L=San Francisco/O=PassPlus Dev/CN=localhost" \
  -addext "subjectAltName=DNS:localhost,DNS:*.localhost,IP:127.0.0.1,IP:::1"

# Combine key and cert into a single PEM file (as webpack expects)
cat "$KEY_FILE" "$CERT_FILE" > "$CERT_FILE.tmp"
mv "$CERT_FILE.tmp" "$CERT_FILE"
rm "$KEY_FILE"

echo "✓ Certificate generated: $CERT_FILE"
echo ""
echo "This certificate is valid for:"
echo "  - localhost"
echo "  - *.localhost"
echo "  - 127.0.0.1"
echo "  - ::1"
echo ""
echo "You may need to accept this certificate in your browser when first accessing https://localhost:3000"

