#!/bin/sh

# Exit immediately if a command fails
set -e

echo "Building & Pushing Docker Image..."

echo "Environment Variables:"
printenv

# Fallback values if GitLab Registry isn't fully configured yet
REGISTRY=${CI_REGISTRY:-"gitlab:5050"}
IMAGE_NAME=${CI_REGISTRY_IMAGE:-"$REGISTRY/$CI_PROJECT_PATH"}

echo "Building & Pushing Docker Image to $IMAGE_NAME..."

# Login using the CI Job Token
echo "$CI_JOB_TOKEN" | docker login -u "$CI_REGISTRY_USER" --password-stdin "$REGISTRY"

docker build -t "$IMAGE_NAME:latest" .
docker push "$IMAGE_NAME:latest"

echo "Docker image built & pushed to registry success!"