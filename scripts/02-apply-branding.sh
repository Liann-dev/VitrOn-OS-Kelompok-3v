#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS - Skrip Penerapan Konfigurasi & Branding Sistem
# Penggunaan: ./02-apply-branding.sh /path/to/vitron-repo
# Jalankan di dalam terminal chroot Cubic sebagai root.
# ==============================================================================
set -euo pipefail

REPO_DIR="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"

echo "[VitrOn] Menggunakan direktori repo: ${REPO_DIR}"

# 1. Identitas OS (/etc/os-release & /etc/lsb-release)
echo "[VitrOn 1/6] Mengatur identitas VitrOn OS..."
cat << 'EOF' > /etc/os-release
PRETTY_NAME="VitrOn OS 24.04 LTS"
NAME="VitrOn OS"
VERSION_ID="24.04"
VERSION="24.04 LTS (Studio-Art)"
VERSION_CODENAME=noble
ID=vitron
ID_LIKE=ubuntu
HOME_URL="https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v"
SUPPORT_URL="https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v"
BUG_REPORT_URL="https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v/issues"
EOF

cat << 'EOF' > /etc/lsb-release
DISTRIB_ID=VitrOnOS
DISTRIB_RELEASE=24.04
DISTRIB_CODENAME=noble
DISTRIB_DESCRIPTION="VitrOn OS 24.04 LTS"
EOF

# 2. Konfigurasi sysctl (Sub-Role 1B)
echo "[VitrOn 2/6] Menyalin konfigurasi sysctl..."
mkdir -p /etc/sysctl.d
cp -v "${REPO_DIR}"/configs/sysctl/*.conf /etc/sysctl.d/ 2>/dev/null || true

# 3. Konfigurasi limits.conf / rtprio audio (Sub-Role 1B)
echo "[VitrOn 3/6] Menyalin konfigurasi limits.d (rtprio audio)..."
mkdir -p /etc/security/limits.d
cp -v "${REPO_DIR}"/configs/limits/*.conf /etc/security/limits.d/ 2>/dev/null || true

# 4. Aturan udev Hardware Kreatif (Sub-Role 1C)
echo "[VitrOn 4/6] Menyalin aturan udev..."
mkdir -p /etc/udev/rules.d
cp -v "${REPO_DIR}"/configs/udev/*.rules /etc/udev/rules.d/ 2>/dev/null || true

# 5. Konfigurasi Default User /etc/skel (Sub-Role 2A)
echo "[VitrOn 5/6] Menyalin konfigurasi KDE Plasma ke /etc/skel/..."
if [ -d "${REPO_DIR}/configs/skel/.config" ]; then
  mkdir -p /etc/skel/.config
  cp -rv "${REPO_DIR}/configs/skel/.config/." /etc/skel/.config/
fi
if [ -d "${REPO_DIR}/configs/skel/.local" ]; then
  mkdir -p /etc/skel/.local
  cp -rv "${REPO_DIR}/configs/skel/.local/." /etc/skel/.local/
fi

# 6. Tema Plymouth (Sub-Role 1C & 2A)
echo "[VitrOn 6/6] Memeriksa aset Plymouth..."
if [ -d "${REPO_DIR}/assets/plymouth/vitron" ]; then
  mkdir -p /usr/share/plymouth/themes/vitron
  cp -rv "${REPO_DIR}/assets/plymouth/vitron/." /usr/share/plymouth/themes/vitron/
  update-alternatives --install     /usr/share/plymouth/themes/default.plymouth default.plymouth     /usr/share/plymouth/themes/vitron/vitron.plymouth 200
  update-alternatives --set default.plymouth     /usr/share/plymouth/themes/vitron/vitron.plymouth
  update-initramfs -u
fi

echo "[VitrOn] Konfigurasi & branding selesai diterapkan."
