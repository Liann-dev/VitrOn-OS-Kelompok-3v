#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS - Skrip Instalasi Paket Inti (Kubuntu + Ubuntu Studio + ArtCraft)
# Jalankan di dalam terminal chroot Cubic sebagai root.
# ==============================================================================
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

# Amankan sementara cdrom.sources di environment chroot Cubic agar apt update tidak gagal
if [ -f /etc/apt/sources.list.d/cdrom.sources ]; then
    mv /etc/apt/sources.list.d/cdrom.sources /tmp/cdrom.sources.bak
fi

echo "[VitrOn 1/5] Mengaktifkan repositori universe dan multiverse..."
apt-get update
apt-get install -y software-properties-common curl ca-certificates
add-apt-repository -y universe
add-apt-repository -y multiverse
apt-get update

echo "[VitrOn 2/5] Memasang Kernel Low-Latency & Audio Engine Ubuntu Studio..."
apt-get install -y ubuntustudio-lowlatency-settings ubuntustudio-pipewire-config pipewire-jack qpwgraph rtirq-init
if apt-cache show linux-lowlatency >/dev/null 2>&1; then
    apt-get install -y linux-lowlatency
fi

echo "[VitrOn 3/5] Memasang Paket Kreatif & Kurasi..."
# Grafis, Ilustrasi 2D/3D, Fotografi, & Publishing
apt-get install -y krita blender inkscape gimp darktable rawtherapee scribus

# Produksi Audio & Musik
apt-get install -y ardour audacity lmms musescore3 calf-plugins lsp-plugins-lv2

# Video Editing, Recording, & Transcoding
apt-get install -y kdenlive obs-studio handbrake vlc

echo "[VitrOn 4/5] Menambahkan Repositori & Menginstal ArtCraft Launcher..."
install -d -m 755 /etc/apt/keyrings
curl -fsSL https://getartcraft.com/keys/artcraft.gpg -o /etc/apt/keyrings/artcraft.gpg
chmod 644 /etc/apt/keyrings/artcraft.gpg

curl -fsSL https://getartcraft.com/apt/artcraft.sources -o /etc/apt/sources.list.d/artcraft.sources

apt-get update
apt-get install -y artcraft-launcher pdfcraft

echo "[VitrOn 5/5] Memasang Codec, Akselerasi Hardware (VA-API), & Utilitas..."
apt-get install -y ubuntu-restricted-extras mesa-va-drivers vainfo vdpauinfo flatpak plasma-discover-backend-flatpak fastfetch htop git

# Aktifkan Flathub secara default
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true

# Kembalikan cdrom.sources jika sebelumnya dipindahkan
if [ -f /tmp/cdrom.sources.bak ]; then
    mv /tmp/cdrom.sources.bak /etc/apt/sources.list.d/cdrom.sources
fi

echo "[VitrOn] Menerapkan konfigurasi limits dan sysctl..."
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p /etc/security/limits.d /etc/sysctl.d
cp -f "$REPO_DIR"/configs/limits/95-vitron-audio.conf /etc/security/limits.d/
cp -f "$REPO_DIR"/configs/sysctl/99-vitron-multimedia.conf /etc/sysctl.d/

echo "[VitrOn] Instalasi paket selesai."
