#!/usr/bin/env bash
set -euo pipefail

IMAGE="$1"

if [ -z "$IMAGE" ]; then
  echo "Usage: $0 <image>"
  exit 1
fi

echo "Running Trivy scan on image: $IMAGE"
trivy image --severity HIGH,CRITICAL --exit-code 1 "$IMAGE"
