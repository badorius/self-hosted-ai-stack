#!/bin/bash
# Setup script for Arch Linux + NVIDIA Docker

echo "Installing dependencies..."
sudo pacman -S --needed nvidia-utils nvidia-container-toolkit docker-compose ufw

echo "Configuring NVIDIA Container Runtime..."
sudo nvidia-ctk runtime configure --runtime=docker

echo "Restarting Docker service..."
sudo systemctl restart docker

#echo "Enabling UFW Firewall for local AI access (Port 3000)..."
#sudo ufw allow 3000/tcp
#sudo ufw allow ssh
#sudo ufw enable

echo "Done! You can now run: docker-compose up -d"
