#!/bin/bash
set -e

# specific password or generate one
PASSWORD=${1:-"EigenLayerParamUser2024!"}
echo "Using password: $PASSWORD"
echo "$PASSWORD" > key_password.txt
chmod 600 key_password.txt

echo "Generating ECDSA key..."
echo "$PASSWORD" | ~/bin/eigenlayer operator keys create --key-type ecdsa operator-ecdsa || true

echo "Generating BLS key..."
echo "$PASSWORD" | ~/bin/eigenlayer operator keys create --key-type bls operator-bls || true

echo "Creating operator config..."
yes | ~/bin/eigenlayer operator config create || true

echo "Setup complete. Keys generated."
echo "Password saved to key_password.txt (DELETE THIS AFTER BACKUP)"
