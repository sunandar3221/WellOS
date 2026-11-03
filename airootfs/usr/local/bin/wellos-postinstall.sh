#!/bin/bash
# WellOS Calamares Post-Install Script
# Runs inside target system during installation
set -e

echo "==> Configuring WellOS target system..."

# Enable essential system services
systemctl enable audio-guardian.service || true
systemctl enable cpupower.service || true
systemctl enable NetworkManager.service || true
systemctl enable sddm.service || true
systemctl enable bluetooth.service || true

# Apply sysctl tweaks
sysctl --system || true

echo "==> WellOS post-install setup finished successfully."
