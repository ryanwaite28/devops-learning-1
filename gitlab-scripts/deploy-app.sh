#!/bin/bash
set -e

echo "Starting Deployment Process..."
echo "Target Environment: ${TARGET_ENV}"
echo "Bucket Name: ${BUCKET_NAME}"

# 1. Wait for LocalStack
echo "Waiting for LocalStack to be ready..."
until aws --endpoint-url=http://aws-local:4566 s3 ls > /dev/null 2>&1; do
  echo "Waiting..."
  sleep 2
done

# 2. Create the Bucket
echo "Creating S3 bucket..."
aws --endpoint-url=http://aws-local:4566 s3 mb s3://${BUCKET_NAME}

# 3. Upload the Build (Artifacts from run_unit_tests)
echo "Uploading files from ./dist to S3..."
aws --endpoint-url=http://aws-local:4566 s3 cp ./dist s3://${BUCKET_NAME}/app --recursive

# 4. Final Verification (The "Internal Test")
echo "Verifying deployment..."
aws --endpoint-url=http://aws-local:4566 s3 ls s3://${BUCKET_NAME}/app/

echo "Deployment to ${TARGET_ENV} completed successfully!"