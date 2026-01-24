#!/bin/sh

# Exit immediately if a command fails
set -e

echo "Building & Pushing Docker Image..."

echo "Environment Variables:"
printenv


echo "Logging into Registry: $CI_REGISTRY"
docker login gitlab:5050 -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD

echo "Building Image: $CI_REGISTRY_IMAGE:$CI_COMMIT_SHORT_SHA"
docker build -t $CI_REGISTRY_IMAGE:$CI_COMMIT_SHORT_SHA .
docker push $CI_REGISTRY_IMAGE:$CI_COMMIT_SHORT_SHA