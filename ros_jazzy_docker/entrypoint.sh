#!/bin/bash
set -e

# Dev home inside workspace
DEV_HOME=/workspace/dev_home
mkdir -p $DEV_HOME

# Source ROS 2 Jazzy
source /opt/ros/jazzy/setup.bash

# Set environment variables
export HOME=$DEV_HOME
export GAZEBO_MODEL_PATH=/usr/share/gazebo/models:$DEV_HOME/models
export GAZEBO_SCREENSHOT_PATH=$DEV_HOME/screenshots

# Ensure directories exist
mkdir -p $DEV_HOME/models
mkdir -p $DEV_HOME/screenshots

# Optional workspace setup
if [ -f /workspace/setup.sh ]; then
    /workspace/setup.sh
fi

# Copy tmux.conf if available
if [ -f /workspace/tmux.conf ]; then
    cp /workspace/tmux.conf $DEV_HOME/.tmux.conf
fi

# Start tmux with ROS 2 daemon in one pane, second for user
tmux new-session -d -s ros2_session "ros2 daemon start && bash"
tmux split-window -h
tmux attach -t ros2_session
