#!/usr/bin/env bash
set -euo pipefail

IMAGE="pyiron_workflow"
REV="$(git rev-parse --short=12 HEAD)"
DATE="$(date -u +%Y-%m-%d_%H:%M:%S)"
SRC="https://github.com/mbruns91/pyiron_docker_deployment"

docker build \
  --build-arg BUILD_DATE="$DATE" \
  --build-arg VCS_REF="$REV" \
  --build-arg IMAGE_SOURCE="$SRC" \
  -t "${IMAGE}:${REV}" \
  . 
