#!/bin/bash
set -euo pipefail

FOLDER="musicshop"
DOCKER_USER="vinaikumarp"
LOCAL_TAG="1.0.0"
TAG="v1.0.0"

IMAGES=(
    "frontend"
    "api-gateway"
    "catalog-service"
    "inventory-service"
    "cart-service"
    "order-service"
    "payment-service"
    "shipping-service"
    "load-generator"
)

for IMAGE in "$FOLDER/${IMAGES[@]}"; do
    echo "Processing: $FOLDER/$IMAGE"

    # Build Docker image
    echo "Building image: $IMAGE:$LOCAL_TAG"
    docker build -t "$IMAGE:$LOCAL_TAG" "./$IMAGE"

    
    if ! docker image inspect "$FOLDER/$IMAGE:$LOCAL_TAG" >/dev/null 2>&1; then
            echo "ERROR: Local image $FOLDER/$IMAGE:$LOCAL_TAG not found. Skipping."
        continue
    fi

    docker tag "$FOLDER/$IMAGE:$LOCAL_TAG" "$DOCKER_USER/$IMAGE:$TAG"
    docker push "$DOCKER_USER/$IMAGE:$TAG"

    echo "Successfully pushed: $DOCKER_USER/$IMAGE:$TAG"
    echo "-----------------------------------"
done

echo "Docker image push process completed!"
