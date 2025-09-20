#!/bin/bash

IMAGE_NAME="ros_kinetic_image"
# Find a running container with this image
CONTAINER_ID=$(docker ps --filter "ancestor=$IMAGE_NAME" --format "{{.ID}}" | head -n 1)

if [ -z "$CONTAINER_ID" ]; then
    echo "No running container found for image '$IMAGE_NAME'."
    exit 1
fi

echo "Attaching to container $CONTAINER_ID..."
docker exec -it $CONTAINER_ID tmux attach || docker exec -it $CONTAINER_ID /bin/bash
