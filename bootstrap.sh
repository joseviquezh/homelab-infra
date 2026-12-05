#!/usr/bin/env sh
set -eu

IMAGE="ghcr.io/kimdre/doco-cd:0.125.1"
DATA_VOLUME="doco-cd_data"
REPO_URL="https://github.com/joseviquezh/homelab-infra.git"

docker volume create "$DATA_VOLUME" >/dev/null

docker run --rm \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v "$DATA_VOLUME":/data \
  -e TZ="America/Costa_Rica" \
  -e SELF_UPDATE_ENABLED=true \
  -e POLL_CONFIG="- url: $REPO_URL
  reference: main
  interval: 300" \
  "$IMAGE" apply-self --bootstrap
