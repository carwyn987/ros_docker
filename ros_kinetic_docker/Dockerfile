# Start from the official ROS Kinetic desktop-full image
FROM osrf/ros:kinetic-desktop-full

# Add OSRF repository for Gazebo
RUN sh -c 'echo "deb http://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -sc) main" > /etc/apt/sources.list.d/gazebo-stable.list' \
    && curl -sSL http://packages.osrfoundation.org/gazebo.key | apt-key add - \
    && apt-get update \
    && apt-get install -y gazebo7 \
    && rm -rf /var/lib/apt/lists/*

# Install extra packages
RUN apt-get update && apt-get install -y \
    tmux \
    vim \
    tree \
    git \
    curl \
    python-pip \
    feh \
    xdg-utils \
    gazebo7 \
    tf2-tools \
    ros-kinetic-gazebo-ros \
    ros-kinetic-gazebo-ros-pkgs \
    ros-kinetic-gazebo-ros-control \
    gazebo7-common \
    ros-kinetic-ros-tutorials \
    ros-kinetic-geometry-tutorials \
    ros-kinetic-rviz \
    ros-kinetic-rosbash \
    ros-kinetic-rqt-tf-tree \
    && rm -rf /var/lib/apt/lists/*

#    evince \ # pdf viewer # doesn't seem to work in container - just use
#    xdg-open

# Automatically source ROS setup for every shell
RUN echo "source /opt/ros/kinetic/setup.bash" >> /root/.bashrc

# Copy workspace setup if exists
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
