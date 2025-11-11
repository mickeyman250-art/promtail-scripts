#!/bin/bash
# install_promtail_apt.sh
# This script installs Promtail via the Grafana APT repository

set -e

echo "Step 1: Installing prerequisites..."
sudo apt-get update -y
sudo apt-get install -y software-properties-common wget gnupg2 curl

echo "Step 2: Adding Grafana APT repository..."
echo "deb https://packages.grafana.com/oss/deb stable main" | sudo tee /etc/apt/sources.list.d/grafana.list

echo "Step 3: Adding Grafana GPG key..."
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 963FA27710458545 || {
    echo "Failed to fetch GPG key via apt-key, trying curl method..."
    curl -fsSL https://packages.grafana.com/gpg.key | sudo gpg --dearmor -o /etc/apt/trusted.gpg.d/grafana.gpg
}

echo "Step 4: Updating package lists..."
sudo apt-get update -y

echo "Step 5: Installing Promtail..."
sudo apt-get install -y promtail

echo "Promtail installation complete!"
