#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="wellos"
iso_label="WELLOS_$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y%m)"
iso_publisher="WellOS Linux <https://github.com/wellkops/WellOS>"
iso_application="WellOS Linux Live & Installation Media"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%Y.%m.%d)"
install_dir="wellos"
bootmodes=('bios.syslinux'
           'uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="squashfs"
airootfs_image_tool_options=('-comp' 'zstd' '-Xcompression-level' '15' '-b' '1M')
bootstrap_tarball_compression=('zstd' '-c' '-T0' '--auto-threads=logical' '--long' '-19')
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/etc/gshadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/usr/local/bin/audio-guardian"]="0:0:755"
  ["/usr/local/bin/wellos-init"]="0:0:755"
  ["/usr/local/bin/wellos-postinstall.sh"]="0:0:755"
  ["/usr/local/bin/wellos-liveuser.sh"]="0:0:755"
  ["/etc/skel/Desktop/install-wellos.desktop"]="0:0:755"
)
