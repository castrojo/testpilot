# testpilot - Custom Bootable Container Operating System

Welcome to **testpilot**, your custom bootable container-based operating system built with bootc!

## What is bootc?

bootc (bootable container) is a technology that allows you to create custom operating systems from OCI container images. Your OS is defined as a container image that can be versioned, tested, and deployed like any other container.

## Getting Started

This repository contains the template for your custom operating system. Below are the tasks you need to accomplish to finish customizing your OS.

## Required Tasks Checklist

### 1. Environment Setup
- [ ] Install Podman or Docker on your development machine
- [ ] Ensure you have access to pull from `quay.io/fedora/fedora-bootc:40`
- [ ] Install `bootc` CLI tools (optional but recommended for testing)

### 2. Customize the Base Image
- [ ] Review the `Containerfile` and adjust the base image version if needed
- [ ] Add or remove packages in the `RUN dnf install` section based on your requirements
- [ ] Consider adding development tools, monitoring tools, or specific applications

### 3. Add System Configuration
- [ ] Place custom configuration files in the `config/` directory
- [ ] Update the `COPY config/` line in the Containerfile to include your configs
- [ ] Add any systemd unit files you want to enable
- [ ] Configure SSH keys, users, or other system settings

### 4. Customize System Behavior
- [ ] Modify the `/etc/motd` message to reflect your organization or purpose
- [ ] Add any custom scripts that should run at boot time
- [ ] Configure firewall rules or network settings if needed
- [ ] Set up any required environment variables

### 5. Build and Test
- [ ] Run `./build.sh` to build your bootc image
- [ ] Test the image in a VM or container environment
- [ ] Verify all installed packages work as expected
- [ ] Check that custom configurations are applied correctly

### 6. Distribution Setup
- [ ] Push your image to a container registry (Docker Hub, Quay.io, GitHub Container Registry, etc.)
- [ ] Document the registry location for deployment
- [ ] Set up automated builds (optional - GitHub Actions, GitLab CI, etc.)

### 7. Deployment
- [ ] Create installation media or prepare for network-based deployment
- [ ] Document the deployment process for your target infrastructure
- [ ] Test deployment on target hardware or VMs
- [ ] Create rollback procedures if needed

### 8. Documentation
- [ ] Document any custom configurations you've added
- [ ] Create user guides for common tasks
- [ ] Document troubleshooting steps
- [ ] Add contact information for support

## Quick Start Commands

```bash
# Build the image
./build.sh

# Build with custom registry
REGISTRY=ghcr.io/yourusername ./build.sh

# Test locally (requires bootc tools)
sudo bootc switch ghcr.io/yourusername/testpilot:latest

# Push to registry
podman push localhost/testpilot:latest ghcr.io/yourusername/testpilot:latest
```

## Directory Structure

```
testpilot/
├── Containerfile        # Main image definition
├── build.sh            # Build automation script
├── config/             # Custom configuration files
│   └── README.md       # Config directory documentation
└── README.md           # This file
```

## Additional Resources

- [bootc Documentation](https://containers.github.io/bootc/)
- [Fedora bootc Documentation](https://docs.fedoraproject.org/en-US/bootc/)
- [Container Best Practices](https://docs.docker.com/develop/dev-best-practices/)

## Support

For issues or questions about this custom OS, please open an issue in this repository.

---

**Note**: This is a template. Customize it according to your specific needs and infrastructure requirements.
