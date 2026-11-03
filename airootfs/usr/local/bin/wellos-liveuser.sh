#!/bin/bash
# WellOS Live User Creator & Session Prep
set -e

if ! id -u liveuser >/dev/null 2>&1; then
    useradd -m -G wheel,audio,video,storage,optical,network,input,power -s /bin/zsh liveuser
    passwd -d liveuser || true
    echo "liveuser ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/liveuser
    chmod 440 /etc/sudoers.d/liveuser
    
    # Copy desktop configs from /etc/skel to liveuser
    cp -rT /etc/skel /home/liveuser/
    chown -R liveuser:liveuser /home/liveuser
fi

# Enable necessary desktop services
systemctl start sddm.service || true
