#!/bin/bash
set -e

DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$1" = "--rebuild" ]; then
  docker build --pull --no-cache -t claudebox "$DIR"
elif ! docker image inspect claudebox >/dev/null 2>&1; then
  docker build --pull -t claudebox "$DIR"
fi

docker run -it --rm \
  --name claudebox \
  -v "$PWD":/workspace \
  -v claudebox-config:/home/node/.claude \
  claudebox