# Start from the OSRF image that bundles ROS Noetic and Gazebo 11
FROM osrf/ros:noetic-desktop-full

# The base image already contains Gazebo, so manual installation is not needed.

# Install extra packages
RUN apt-get update && apt-get install -y \
    tmux \
    vim \
    tree \
    git \
    curl \
    python3-pip \
    feh \
    xdg-utils \
    tf2-tools \
    ros-noetic-gazebo-ros-pkgs \ 
    ros-noetic-gazebo-ros-control \
    ros-noetic-ros-tutorials \
    ros-noetic-geometry-tutorials \
    ros-noetic-rviz \
    ros-noetic-rosbash \
    ros-noetic-rqt-tf-tree \
    && rm -rf /var/lib/apt/lists/*

# Automatically source ROS setup for every shell
RUN echo "source /opt/ros/noetic/setup.bash" >> /root/.bashrc

# Copy workspace setup if it exists
COPY setup.sh /workspace/setup.sh
RUN chmod +x /workspace/setup.sh

# Copy workspace tmux.conf into root home directory
COPY tmux.conf /root/.tmux.conf

# Set working directory
WORKDIR /workspace

# Entry point: start tmux with roscore in one pane
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
