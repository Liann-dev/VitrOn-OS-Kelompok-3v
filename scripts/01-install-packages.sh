#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS - Skrip Instalasi Paket Inti (Kubuntu + Ubuntu Studio + Artcraft)
# Jalankan di dalam terminal chroot Cubic sebagai root.
# ==============================================================================
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "[VitrOn 1/4] Mengaktifkan repositori universe dan multiverse..."
apt-get update
apt-get install -y software-properties-common curl ca-certificates
add-apt-repository -y universe
add-apt-repository -y multiverse
apt-get update

echo "[VitrOn 2/4] Memasang Kernel Low-Latency & Audio Engine Ubuntu Studio..."
apt-get install -y   linux-lowlatency   ubuntustudio-lowlatency-settings   ubuntustudio-pipewire-config   ubuntustudio-controls   pipewire-jack   qpwgraph   rtirq-init

echo "[VitrOn 3/4] Memasang Paket Kreatif & Kurasi Artcraft..."
# Grafis, Ilustrasi 2D/3D, Fotografi, & Publishing
apt-get install -y   krita   blender   inkscape   gimp   darktable   rawtherapee   scribus

# Produksi Audio & Musik
apt-get install -y   ardour   audacity   lmms   musescore3   calf-plugins   lsp-plugins-lv2

# Video Editing, Recording, & Transcoding
apt-get install -y   kdenlive   obs-studio   handbrake   vlc

echo "[VitrOn 4/4] Memasang Codec, Akselerasi Hardware (VA-API), & Utilitas..."
apt-get install -y   ubuntu-restricted-extras   mesa-va-drivers   vainfo   vdpauinfo   flatpak   plasma-discover-backend-flatpak   neofetch   htop   git

# Aktifkan Flathub secara default
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true

echo "[VitrOn] Instalasi paket selesai."
