#!/usr/bin/env bash
set -e

source "$(dirname "$0")/env.sh"

if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  echo "Stopping container: $CONTAINER_NAME"
  docker stop "$CONTAINER_NAME"
else
  echo "No container to stop"
fi
