#!/bin/bash
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Alejandro Arbelaez

# Exit on error
set -e

# Define color for output
GREEN='\033[1;32m'
NC='\033[0m' # No Color

echo -e "${GREEN}Starting system update...${NC}"

# APT Updates
echo -e "\n${GREEN}Updating APT packages...${NC}"
sudo apt update
sudo apt full-upgrade -y

# Clean up APT
echo -e "\n${GREEN}Cleaning up APT...${NC}"
sudo apt autoremove -y
sudo apt clean

# Snap Updates (if snap is installed)
if command -v snap &> /dev/null; then
    echo -e "\n${GREEN}Updating Snap packages...${NC}"
    sudo snap refresh
fi

# Flatpak Updates (if flatpak is installed)
if command -v flatpak &> /dev/null; then
    echo -e "\n${GREEN}Updating Flatpak packages...${NC}"
    flatpak update -y
    echo -e "\n${GREEN}Cleaning up Flatpak...${NC}"
    flatpak uninstall --unused -y
fi

# Firmware Updates (fwupd) (if installed)
if command -v fwupdmgr &> /dev/null; then
    echo -e "\n${GREEN}Checking for Firmware updates...${NC}"
    sudo fwupdmgr refresh || true
    sudo fwupdmgr update -y || true
fi

# Ensure unattended-upgrades is installed
echo -e "\n${GREEN}Ensuring unattended-upgrades is installed...${NC}"
sudo apt install unattended-upgrades -y

echo -e "\n${GREEN}System update completed successfully!${NC}"