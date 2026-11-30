#!/usr/bin/env bash
set -euo pipefail
cd /opt/kanlo/kanlo-website
git pull --ff-only
nixpacks build . --name kanlo-website
docker compose up -d --force-recreate
docker image prune -f