FROM quay.io/fedora/fedora-bootc:40

# Install additional packages for testpilot custom OS
RUN dnf install -y \
    vim \
    git \
    htop \
    tmux \
    && dnf clean all

# Add custom configuration
COPY config/ /etc/testpilot/

# Set up system customizations
RUN systemctl enable sshd

# Add a custom message of the day
RUN echo "Welcome to testpilot - Your Custom Operating System" > /etc/motd
