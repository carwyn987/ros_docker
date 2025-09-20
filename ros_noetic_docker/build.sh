#!/bin/bash

IMAGE_NAME="ros_noetic_image"

docker build -t $IMAGE_NAME .
echo "Docker image '$IMAGE_NAME' built successfully."
