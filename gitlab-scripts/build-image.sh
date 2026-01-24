#!/bin/sh

# Exit immediately if a command fails
set -e

echo "Building & Pushing Docker Image..."

echo "Environment Variables:"
printenv


echo "Logging into Registry: $CI_REGISTRY"
echo "$CI_REGISTRY_PASSWORD" | docker login $CI_REGISTRY -u $CI_REGISTRY_USER --password-stdin

echo "Building Image: $CI_REGISTRY_IMAGE:$CI_COMMIT_SHORT_SHA"
docker build -t $CI_REGISTRY_IMAGE:$CI_COMMIT_SHORT_SHA .
docker push $CI_REGISTRY_IMAGE:$CI_COMMIT_SHORT_SHA