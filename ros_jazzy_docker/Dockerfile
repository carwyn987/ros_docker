FROM ubuntu:24.04

# Noninteractive
ENV DEBIAN_FRONTEND=noninteractive

# Set up locales
RUN apt-get update && apt-get install -y locales && \
    locale-gen en_US en_US.UTF-8 && \
    update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
ENV LANG=en_US.UTF-8

# Install base dependencies
RUN apt-get update && apt-get install -y \
    curl gnupg2 lsb-release git vim tmux

RUN apt-get update && apt-get install -y \
    build-essential

RUN apt-get update && apt-get install -y \
    python3-pip

RUN rm -rf /var/lib/apt/lists/*

# Setup ROS 2 sources
RUN curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key | apt-key add - && \
    echo "deb [arch=$(dpkg --print-architecture)] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" \
    > /etc/apt/sources.list.d/ros2-latest.list

# Install ROS 2 Jazzy + colcon + dependencies
RUN apt-get update && apt-get install -y \
    ros-jazzy-desktop \
    ros-jazzy-rmw-fastrtps-cpp \
    ros-jazzy-tf2* \
    python3-colcon-common-extensions \
    python3-vcstool \
    && rm -rf /var/lib/apt/lists/*

# Python-based ROS developer tools (pip, since not packaged in Ubuntu/ROS repos)
RUN apt install -y \
    python3-colcon-common-extensions \
    python3-vcstool


# Python-based ROS developer tools
RUN apt-get update && apt-get install -y python3-pip python3-yaml && \
    pip3 install --break-system-packages rosdep

# Initialize rosdep
RUN rosdep init || true && rosdep update

# Workspace directory
WORKDIR /workspace

# Entrypoint
COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
