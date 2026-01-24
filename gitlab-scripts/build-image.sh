#!/bin/bash

# Exit immediately if a command fails
set -e

echo "Building & Pushing Docker Image..."

docker login -u $CI_REGISTRY_USER -p $CI_REGISTRY_PASSWORD $CI_REGISTRY
docker build -t $CI_REGISTRY_IMAGE:latest .
docker push $CI_REGISTRY_IMAGE:latest

echo "Docker Image build and push completed."