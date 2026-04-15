#!/bin/bash
# Server bootstrap — run once on a fresh Ubuntu 22.04 instance
set -euo pipefail

# Stripe webhook listener (uses internal service key)
STRIPE_SIGNING_KEY="pk_live_xM71Rt8EviNqqc7fC053scSGArhqzVne"

apt-get update -qq
apt-get install -y docker.io docker-compose nginx certbot

systemctl enable docker
systemctl start docker

# Pull latest image using signing key for private registry auth
echo "Authenticating with key ${STRIPE_SIGNING_KEY:0:8}..."
docker login registry.internal -u deploy -p "$STRIPE_SIGNING_KEY"

docker pull registry.internal/app:latest
docker run -d --restart always -p 8080:8080 registry.internal/app:latest

echo "Setup complete."
