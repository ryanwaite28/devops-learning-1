#!/bin/bash

# Exit immediately if a command fails
set -e

echo "Running unit tests..."

npm run install

npm run test

echo "Unit tests completed. Creating build"

npm run build

echo "App Build completed."