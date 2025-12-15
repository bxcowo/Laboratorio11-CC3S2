#!/bin/bash
set -e

SERVICE=$1
IMAGE=$2
SBOM_FORMAT=$3
ARTIFACTS_DIR=$4

echo "[i] Generating SBOM for $SERVICE"
echo "[i] Image: $IMAGE"
echo "[i] SBOM Format: $SBOM_FORMAT"
echo "[i] Artifacts Dir: $ARTIFACTS_DIR"

# Ensure we are in the minikube docker env
eval $(minikube docker-env)

# Save the image
echo "[i] Saving image $IMAGE to $ARTIFACTS_DIR/$SERVICE.tar"
docker image save $IMAGE -o "$ARTIFACTS_DIR/$SERVICE.tar"

# Generate SBOM
echo "[i] Generating SBOM using syft"
docker run --rm -v "$(pwd)/$ARTIFACTS_DIR":/in anchore/syft:latest \
  "docker-archive:/in/$SERVICE.tar" -o $SBOM_FORMAT > "$ARTIFACTS_DIR/$SERVICE-sbom.json"

echo "[i] SBOM generated at $ARTIFACTS_DIR/$SERVICE-sbom.json"
