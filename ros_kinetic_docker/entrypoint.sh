#!/bin/bash

# Set a "dev home" inside the mounted workspace
DEV_HOME=/workspace/dev_home
mkdir -p $DEV_HOME

# Source ROS
source /opt/ros/kinetic/setup.bash

# Set environment variables to point to dev_home
export HOME=$DEV_HOME
export GAZEBO_MODEL_PATH=/usr/share/gazebo-7/models:$DEV_HOME/models
export GAZEBO_SCREENSHOT_PATH=$DEV_HOME/screenshots

# Ensure directories exist
mkdir -p $DEV_HOME/models
mkdir -p $DEV_HOME/screenshots

# Optional: run workspace setup
if [ -f /workspace/setup.sh ]; then
    /workspace/setup.sh
fi

# Start tmux with roscore in one pane, second pane for Gazebo/RViz
TMUX_CONF=$DEV_HOME/.tmux.conf

# Copy tmux.conf into HOME so tmux reads it automatically
if [ -f /workspace/tmux.conf ]; then
    cp /workspace/tmux.conf $DEV_HOME/.tmux.conf
fi

# Start tmux
tmux new-session -d -s ros_session "roscore"
tmux split-window -h
tmux attach -t ros_session
