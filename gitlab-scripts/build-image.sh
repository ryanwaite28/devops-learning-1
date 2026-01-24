#!/bin/sh

# Exit immediately if a command fails
set -e

echo "Building & Pushing Docker Image..."

echo "Environment Variables:"
printenv

# Use stdin for a more secure and reliable login
echo "$CI_REGISTRY_PASSWORD" | docker login -u "$CI_REGISTRY_USER" --password-stdin "$CI_REGISTRY"

docker build -t "$CI_REGISTRY_IMAGE:latest" .
docker push "$CI_REGISTRY_IMAGE:latest"

echo "Docker Image build and push completed."