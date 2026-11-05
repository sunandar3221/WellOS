#!/bin/bash
# WellOS Calamares Post-Install Script
# Runs inside target system during installation
set -e

echo "==> Configuring WellOS target system..."

# Run WellOS initializer if present
if [ -x /usr/local/bin/wellos-init ]; then
    /usr/local/bin/wellos-init || true
fi

# Remove liveuser autologin config so target system uses installed user
rm -f /etc/sddm.conf.d/autologin.conf

# Clean up live-only services from target system
systemctl disable wellos-liveuser.service 2>/dev/null || true
rm -f /etc/systemd/system/multi-user.target.wants/wellos-liveuser.service
rm -f /etc/systemd/system/wellos-liveuser.service
rm -f /usr/local/bin/wellos-liveuser.sh

# Enable essential system services on installed OS
systemctl enable audio-guardian.service || true
systemctl enable cpupower.service || true
systemctl enable NetworkManager.service || true
systemctl enable sddm.service || true
systemctl enable bluetooth.service || true

# Apply sysctl tweaks
sysctl --system || true

echo "==> WellOS post-install setup finished successfully."
