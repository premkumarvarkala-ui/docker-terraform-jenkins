
#!/bin/bash

set -e

echo "=================================="
echo "Starting Docker Installation"
echo "=================================="

# Check operating system

if ! grep -q "Amazon Linux" /etc/os-release; then
    echo "This script is intended for Amazon Linux."
    exit 1
fi

echo "Operating System:"
cat /etc/os-release

# Check available disk space (minimum 2 GB)

AVAILABLE_KB=$(df -Pk / | awk 'NR==2 {print $4}')

if [ "$AVAILABLE_KB" -lt 2097152 ]; then
    echo "ERROR: Minimum 2 GB free disk space required."
    echo "Please increase EBS volume or free disk space."
    exit 1
fi

# Update package metadata

echo "Updating package metadata..."
sudo dnf makecache

# Install Docker

echo "Installing Docker..."
sudo dnf install -y docker

# Start Docker service

echo "Starting Docker service..."
sudo systemctl enable --now docker

# Add ec2-user to Docker group

sudo usermod -aG docker ec2-user

# Add Jenkins user if it exists

if id jenkins >/dev/null 2>&1; then
    sudo usermod -aG docker jenkins
    echo "Jenkins user added to Docker group."
fi

# Verify Docker service

echo "Checking Docker service..."

sudo systemctl is-active docker

# Verify Docker version

echo "Docker version:"
sudo docker --version

# Verify Docker Engine

echo "Docker information:"
sudo docker info

echo "=================================="
echo "Docker Installation Completed"
echo "=================================="
