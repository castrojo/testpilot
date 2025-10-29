#!/bin/bash
# Build script for testpilot bootc image

set -e

# Check if podman is installed
command -v podman >/dev/null 2>&1 || { echo 'Error: podman is required but not installed. Aborting.' >&2; exit 1; }

IMAGE_NAME="testpilot"
IMAGE_TAG="latest"
REGISTRY="${REGISTRY:-localhost}"

echo "Building bootc image: ${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}"

podman build -t "${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}" .

echo "Build complete!"
echo "To push to a registry, run: podman push ${REGISTRY}/${IMAGE_NAME}:${IMAGE_TAG}"
