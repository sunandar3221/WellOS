#!/bin/bash
# WellOS Live User Creator & Session Prep
set -e

# Run WellOS initializer if present
if [ -x /usr/local/bin/wellos-init ]; then
    /usr/local/bin/wellos-init || true
fi

# Create liveuser if not already created
if ! id -u liveuser >/dev/null 2>&1; then
    useradd -m -G wheel,audio,video,storage,optical,network,input,power -s /bin/zsh liveuser
    passwd -d liveuser || true
    echo "liveuser ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/liveuser
    chmod 440 /etc/sudoers.d/liveuser
    
    # Copy desktop configs from /etc/skel to liveuser
    cp -rT /etc/skel /home/liveuser/
    chown -R liveuser:liveuser /home/liveuser
fi

# Ensure Calamares unpackfs source points to whichever path exists
AIROOTFS_SRC=""
for path in \
    /run/archiso/bootmnt/wellos/x86_64/airootfs.sfs \
    /run/archiso/copytoram/wellos/x86_64/airootfs.sfs \
    /run/archiso/bootmnt/arch/x86_64/airootfs.sfs \
    /run/archiso/copytoram/arch/x86_64/airootfs.sfs; do
    if [ -f "$path" ]; then
        AIROOTFS_SRC="$path"
        break
    fi
done

if [ -n "$AIROOTFS_SRC" ]; then
    mkdir -p /etc/calamares/modules
    cat << EOF > /etc/calamares/modules/unpackfs.conf
---
unpack:
    -   source: "$AIROOTFS_SRC"
        sourcefs: "squashfs"
        destination: ""
EOF
fi
