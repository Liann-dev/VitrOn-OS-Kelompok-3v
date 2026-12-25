#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS 26.04 LTS — Skrip Penerapan Konfigurasi & Branding Sistem Lengkap
# Penggunaan: ./02-apply-branding.sh /path/to/vitron-repo
# Jalankan di dalam terminal chroot Cubic sebagai root.
# ==============================================================================
set -euo pipefail

REPO_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"

echo "[VitrOn] Menggunakan direktori repo: ${REPO_DIR}"

# 1. Identitas OS (/etc/os-release & /etc/lsb-release)
echo "[VitrOn 1/10] Mengatur identitas VitrOn OS..."
cat << 'EOF' > /etc/os-release
PRETTY_NAME="VitrOn OS 26.04 LTS"
NAME="VitrOn OS"
VERSION_ID="26.04"
VERSION="26.04 LTS (Deep Ocean)"
VERSION_CODENAME=resolute
UBUNTU_CODENAME=resolute
ID=vitron
ID_LIKE=ubuntu
HOME_URL="https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v"
SUPPORT_URL="https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v"
BUG_REPORT_URL="https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v/issues"
EOF

cat << 'EOF' > /etc/lsb-release
DISTRIB_ID=VitrOnOS
DISTRIB_RELEASE=26.04
DISTRIB_CODENAME=resolute
DISTRIB_DESCRIPTION="VitrOn OS 26.04 LTS"
EOF

# 2. Konfigurasi sysctl, limits.d, & udev (Sub-Role 1B & 1C)
echo "[VitrOn 2/10] Menyalin konfigurasi sysctl, limits.d, & udev..."
mkdir -p /etc/sysctl.d /etc/security/limits.d /etc/udev/rules.d
cp -v "${REPO_DIR}"/configs/sysctl/*.conf /etc/sysctl.d/ 2>/dev/null || true
cp -v "${REPO_DIR}"/configs/limits/*.conf /etc/security/limits.d/ 2>/dev/null || true
cp -v "${REPO_DIR}"/configs/udev/*.rules /etc/udev/rules.d/ 2>/dev/null || true

# 3. Paket pendukung UI (Launchpad, Kvantum, Zero-Black-Flash Xsetup, Font, Ikon)
echo "[VitrOn 3/10] Memasang paket pendukung UI (feh, Kvantum, Launchpad, Inter)..."
export DEBIAN_FRONTEND=noninteractive
apt-get install -y --no-install-recommends \
  feh x11-xserver-utils plasma-widgets-addons qt5-style-kvantum qt-style-kvantum-themes \
  fonts-inter plymouth plymouth-themes git

# 4. Wallpaper, Ikon VitrOn, & Utilitas Sistem (vitron-fetch & vitron-ctl)
echo "[VitrOn 4/10] Menyalin wallpaper, ikon VitrOn, & utilitas sistem..."
if [ -d "${REPO_DIR}/assets/wallpapers/VitrOn" ]; then
  mkdir -p /usr/share/wallpapers/VitrOn
  cp -rv "${REPO_DIR}/assets/wallpapers/VitrOn/." /usr/share/wallpapers/VitrOn/
fi
if [ -d "${REPO_DIR}/assets/icons/vitron" ]; then
  mkdir -p /usr/share/icons/vitron /usr/share/pixmaps
  cp -rv "${REPO_DIR}/assets/icons/vitron/." /usr/share/icons/vitron/
  [ -f "${REPO_DIR}/assets/icons/vitron/vitron-logo.png" ] && \
    cp -vf "${REPO_DIR}/assets/icons/vitron/vitron-logo.png" /usr/share/pixmaps/vitron.png
fi
if [ -d "${REPO_DIR}/assets/icons/VitrOn-DeepOcean" ]; then
  rm -rf /usr/share/icons/VitrOn-DeepOcean
  cp -r "${REPO_DIR}/assets/icons/VitrOn-DeepOcean" /usr/share/icons/VitrOn-DeepOcean
  chmod -R a+rX /usr/share/icons/VitrOn-DeepOcean
  gtk-update-icon-cache -f /usr/share/icons/VitrOn-DeepOcean 2>/dev/null || true
fi
for bin in vitron-fetch vitron-ctl; do
  if [ -f "${REPO_DIR}/assets/tools/${bin}" ]; then
    cp -vf "${REPO_DIR}/assets/tools/${bin}" "/usr/local/bin/${bin}"
    chmod +x "/usr/local/bin/${bin}"
  fi
done

# 5. Tema Plasma Global, Color Scheme, Post-Login Splash, Plasmoids, & About System
echo "[VitrOn 5/10] Memasang tema global KDE Plasma VitrOn Deep Ocean..."
SKEL_LOCAL="${REPO_DIR}/configs/skel/.local/share"
if [ -d "${SKEL_LOCAL}/color-schemes" ]; then
  mkdir -p /usr/share/color-schemes
  cp -rv "${SKEL_LOCAL}/color-schemes/." /usr/share/color-schemes/
fi
if [ -d "${SKEL_LOCAL}/plasma/desktoptheme/VitrOnAbyssalGlass" ]; then
  rm -rf /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass
  mkdir -p /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass
  cp -rv "${SKEL_LOCAL}/plasma/desktoptheme/VitrOnAbyssalGlass/." /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass/
  chmod -R a+rX /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass
fi
if [ -d "${SKEL_LOCAL}/plasma/look-and-feel/org.vitron.deepocean" ]; then
  rm -rf /usr/share/plasma/look-and-feel/org.vitron.deepocean
  mkdir -p /usr/share/plasma/look-and-feel/org.vitron.deepocean
  cp -rv "${SKEL_LOCAL}/plasma/look-and-feel/org.vitron.deepocean/." /usr/share/plasma/look-and-feel/org.vitron.deepocean/
  chmod -R a+rX /usr/share/plasma/look-and-feel/org.vitron.deepocean
fi
for p in org.vitron.controlcenter org.vitron.systemmenu; do
  if [ -d "${SKEL_LOCAL}/plasma/plasmoids/${p}" ]; then
    rm -rf "/usr/share/plasma/plasmoids/${p}"
    mkdir -p /usr/share/plasma/plasmoids
    cp -r "${SKEL_LOCAL}/plasma/plasmoids/${p}" "/usr/share/plasma/plasmoids/${p}"
    chmod -R a+rX "/usr/share/plasma/plasmoids/${p}"
  fi
done
if [ -f "${REPO_DIR}/configs/skel/.config/kcm-about-distrorc" ]; then
  mkdir -p /etc/xdg
  cp -vf "${REPO_DIR}/configs/skel/.config/kcm-about-distrorc" /etc/xdg/kcm-about-distrorc
fi

# 6. Pasang WhiteSur-dark & Kvantum VitrOnDeepOcean (jika build online)
echo "[VitrOn 6/10] Memasang ikon WhiteSur-dark & Kvantum VitrOnDeepOcean..."
if [ -x "${REPO_DIR}/assets/tools/01c-install-modern-icons.sh" ]; then
  bash "${REPO_DIR}/assets/tools/01c-install-modern-icons.sh" || \
    echo "[VitrOn] Peringatan: WhiteSur/Kvantum dilewati (build offline / error ringan)."
fi

# 7. Konfigurasi Default User /etc/skel (Sub-Role 2A)
echo "[VitrOn 7/10] Menyalin konfigurasi KDE Plasma ke /etc/skel/..."
if [ -d "${REPO_DIR}/configs/skel/.config" ]; then
  mkdir -p /etc/skel/.config
  cp -rv "${REPO_DIR}/configs/skel/.config/." /etc/skel/.config/
fi
if [ -d "${REPO_DIR}/configs/skel/.local" ]; then
  mkdir -p /etc/skel/.local
  cp -rv "${REPO_DIR}/configs/skel/.local/." /etc/skel/.local/
fi

# 8. Tema SDDM vitron-ocean + Zero-Black-Flash Xsetup (Sub-Role 2A)
echo "[VitrOn 8/10] Memasang tema SDDM vitron-ocean..."
if [ -d "${REPO_DIR}/assets/sddm/vitron-ocean" ]; then
  rm -rf /usr/share/sddm/themes/vitron-ocean
  mkdir -p /usr/share/sddm/themes/vitron-ocean /etc/sddm.conf.d /usr/share/sddm/scripts
  cp -rv "${REPO_DIR}/assets/sddm/vitron-ocean/." /usr/share/sddm/themes/vitron-ocean/
  cat << 'EOF' > /usr/share/sddm/scripts/Xsetup
#!/bin/sh
if [ -f /usr/share/plymouth/themes/vitron/bg.png ] && command -v feh >/dev/null 2>&1; then
  feh --no-fehbg --bg-fill /usr/share/plymouth/themes/vitron/bg.png
elif command -v xsetroot >/dev/null 2>&1; then
  xsetroot -solid "#01091E"
fi
EOF
  chmod +x /usr/share/sddm/scripts/Xsetup
  cat << 'EOF' > /etc/sddm.conf.d/kde_settings.conf
[General]
InputMethod=

[Theme]
Current=vitron-ocean
CursorTheme=breeze_cursors

[X11]
ServerArguments=-nolisten tcp -background none
DisplayCommand=/usr/share/sddm/scripts/Xsetup
EOF
fi

# 9. Tema GRUB2 & Branding Installer Calamares (Sub-Role 1A & 2A)
echo "[VitrOn 9/10] Memasang tema GRUB2 & branding Calamares..."
if [ -d "${REPO_DIR}/assets/grub" ] && [ -f "${REPO_DIR}/assets/grub/theme.txt" ]; then
  mkdir -p /boot/grub/themes/vitron /etc/default/grub.d
  cp -vf "${REPO_DIR}/assets/grub/background.png" /boot/grub/themes/vitron/
  cp -vf "${REPO_DIR}/assets/grub/theme.txt" /boot/grub/themes/vitron/
  cat << 'EOF' > /etc/default/grub.d/99-vitron-theme.cfg
GRUB_DISTRIBUTOR="VitrOn OS 26.04 LTS"
GRUB_TIMEOUT_STYLE=menu
GRUB_TIMEOUT=5
GRUB_GFXMODE=1920x1080,auto
GRUB_GFXPAYLOAD_LINUX=keep
GRUB_THEME="/boot/grub/themes/vitron/theme.txt"
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash loglevel=3 rd.udev.log_level=3 plymouth.ignore-serial-consoles vt.global_cursor_default=0"
EOF
  command -v update-grub >/dev/null 2>&1 && update-grub || true
fi
if [ -d "${REPO_DIR}/assets/calamares" ] && [ -f "${REPO_DIR}/assets/calamares/branding.desc" ]; then
  rm -rf /etc/calamares/branding/vitron
  mkdir -p /etc/calamares/branding/vitron
  cp -rv "${REPO_DIR}/assets/calamares/." /etc/calamares/branding/vitron/
  chmod -R a+rX /etc/calamares/branding/vitron
  if [ -f /etc/calamares/settings.conf ]; then
    sed -i 's/^branding:[[:space:]].*/branding: vitron/' /etc/calamares/settings.conf
  fi
fi

# 10. Tema Plymouth Boot Splash v5 + retain-splash (Sub-Role 1C & 2A)
echo "[VitrOn 10/10] Memasang tema Plymouth v5..."
if [ -d "${REPO_DIR}/assets/plymouth/vitron" ] && [ -f "${REPO_DIR}/assets/plymouth/vitron/vitron.plymouth" ]; then
  rm -rf /usr/share/plymouth/themes/vitron
  mkdir -p /usr/share/plymouth/themes/vitron /etc/plymouth /etc/systemd/system/plymouth-quit.service.d
  cp -rv "${REPO_DIR}/assets/plymouth/vitron/." /usr/share/plymouth/themes/vitron/
  cat << 'EOF' > /etc/plymouth/plymouthd.conf
[Daemon]
Theme=vitron
ShowDelay=0
DeviceTimeout=5
EOF
  cat << 'EOF' > /etc/systemd/system/plymouth-quit.service.d/retain-splash.conf
[Service]
ExecStart=
ExecStart=-/usr/bin/plymouth quit --retain-splash
EOF
  update-alternatives --install \
    /usr/share/plymouth/themes/default.plymouth default.plymouth \
    /usr/share/plymouth/themes/vitron/vitron.plymouth 200
  update-alternatives --set default.plymouth \
    /usr/share/plymouth/themes/vitron/vitron.plymouth
  command -v update-initramfs >/dev/null 2>&1 && update-initramfs -u || true
fi

echo "[VitrOn] Seluruh konfigurasi & branding VitrOn OS Deep Ocean selesai diterapkan!"
