#!/bin/bash

set -euo pipefail

# ============================================================
# Constants / Configuration
# ============================================================

AWS_PROFILE="cloud_user"
AWS_REGION="us-east-1"

IMAGE_TAG="latest"

# Docker images to push to ECR
DOCKER_IMAGES=(
  "wordpress:latest"
  "corentinth/it-tools:latest"
)

# ============================================================
# AWS Configuration
# ============================================================

export AWS_PROFILE
export AWS_DEFAULT_REGION="$AWS_REGION"

echo "🔍 Getting AWS identity..."
aws sts get-caller-identity --region "$AWS_REGION"

# ============================================================
# ECR Login
# ============================================================

echo "🔐 Logging in to ECR..."

AWS_ACCOUNT_ID=$(aws sts get-caller-identity \
  --region "$AWS_REGION" \
  --query 'Account' \
  --output text)

REGISTRY_URI="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

aws ecr get-login-password --region "$AWS_REGION" |
  docker login --username AWS --password-stdin "$REGISTRY_URI"

# ============================================================
# Process Docker Images
# ============================================================

for IMAGE in "${DOCKER_IMAGES[@]}"; do

  # Extract image name (remove tag)
  IMAGE_NAME="${IMAGE%%:*}"

  # Use image name as ECR repository name
  REPO_NAME="${IMAGE_NAME##*/}"

  REPOSITORY_URI="${REGISTRY_URI}/${REPO_NAME}"

  echo
  echo "============================================================"
  echo "📦 Processing image: $IMAGE"
  echo "📦 ECR Repository: $REPO_NAME"
  echo "============================================================"

  # ----------------------------------------------------------
  # Create or fetch ECR repository
  # ----------------------------------------------------------

  echo "📦 Ensuring ECR repository exists..."

  REPOSITORY_URI=$(aws ecr create-repository \
    --region "$AWS_REGION" \
    --repository-name "$REPO_NAME" \
    --image-tag-mutability MUTABLE \
    --image-scanning-configuration scanOnPush=true \
    --encryption-configuration encryptionType=AES256 \
    --output text \
    --query 'repository.repositoryUri' 2>/dev/null || \
    aws ecr describe-repositories \
      --region "$AWS_REGION" \
      --repository-names "$REPO_NAME" \
      --output text \
      --query 'repositories[0].repositoryUri')

  echo "✅ Repository URI: $REPOSITORY_URI"

  # ----------------------------------------------------------
  # Pull image
  # ----------------------------------------------------------

  echo "⬇️ Pulling image..."
  docker pull "$IMAGE"

  # ----------------------------------------------------------
  # Tag image for ECR
  # ----------------------------------------------------------

  echo "🏷️ Tagging image..."
  docker tag "$IMAGE" "$REPOSITORY_URI:$IMAGE_TAG"

  # ----------------------------------------------------------
  # Push image
  # ----------------------------------------------------------

  echo "🚀 Pushing image..."
  docker push "$REPOSITORY_URI:$IMAGE_TAG"

  echo "✅ Successfully pushed: $REPOSITORY_URI:$IMAGE_TAG"

done

echo
echo "🎉 All images pushed successfully!"
