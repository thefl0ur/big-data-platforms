#!/usr/bin/env bash
set -e

source "$(dirname "$0")/env.sh"

if [ -z "$1" ]; then
  echo "Usage: $0 <folder/> [--follow]"
  exit 1
fi

WORK_DIR="$(pwd)/$1"

FOLLOW=false
if [ "$2" == "--follow" ]; then
  FOLLOW=true
  trap 'echo "Stopping container..."; docker stop $CID >/dev/null; exit 0' INT
fi

DOCKER_OPTS="-d --name $CONTAINER_NAME -p $PORT:8888 -v $WORK_DIR:/home/jovyan/work"
if $FOLLOW; then
  DOCKER_OPTS="$DOCKER_OPTS --rm"
fi


# Remove any old container with the same name
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
  echo "Removing existing container: $CONTAINER_NAME"
  docker rm -f "$CONTAINER_NAME" >/dev/null
fi

CID=$(docker run $DOCKER_OPTS "$IMAGE")

echo "Waiting for Jupyter to start..."
URL=""
while [ -z "$URL" ]; do
  sleep 1
  echo -n "."
  URL=$(docker logs "$CID" 2>&1 | grep -m 1 -o "http://127.0.0.1:[0-9]\+/[^ ]*token[^ ]*" || true)
done
echo ""

echo "Opening Jupyter at $URL"

# Try to open in browser
if command -v xdg-open >/dev/null; then
  xdg-open "$URL"
else
  echo "Please open manually: $URL"
fi

if $FOLLOW; then
  docker logs -f "$CID"
fi

