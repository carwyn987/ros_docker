#!/bin/bash

IMAGE_NAME="ros_noetic_image"
CONTAINER_NAME="ros_noetic_container"

# Allow X11 GUI
xhost +si:localuser:$(whoami)
xhost +local:root
xhost +local:docker

# Check if a container with this name exists (running or stopped)
EXISTING_CONTAINER=$(docker ps -a --filter "name=$CONTAINER_NAME" --format "{{.ID}}")

if [ -n "$EXISTING_CONTAINER" ]; then
    # Check if it's running
    RUNNING_CONTAINER=$(docker ps --filter "name=$CONTAINER_NAME" --format "{{.ID}}")
    
    if [ -n "$RUNNING_CONTAINER" ]; then
        echo "Attaching to running container $CONTAINER_NAME..."
        docker exec -it $RUNNING_CONTAINER tmux attach || docker exec -it $RUNNING_CONTAINER /bin/bash
        exit 0
    else
        echo "Container $CONTAINER_NAME exists but is stopped. Removing..."
        docker rm $EXISTING_CONTAINER
    fi
fi

# Start a new container
echo "Starting new container $CONTAINER_NAME..."

# IMPORTANT: Change this host path to your actual ROS Noetic workspace directory
docker run -it \
    --name $CONTAINER_NAME \
    -e DISPLAY=$DISPLAY \
    -e QT_X11_NO_MITSHM=1 \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    -v /home/carwyn/dev/phd/pure_ros/ros_noetic_workspace:/workspace:rw \
    --device /dev/dri:/dev/dri \
    -e LIBGL_ALWAYS_SOFTWARE=1 \
    $IMAGE_NAME
