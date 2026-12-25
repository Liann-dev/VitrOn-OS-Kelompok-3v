#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS - Skrip Instalasi Paket Inti (Kubuntu + Ubuntu Studio + ArtCraft)
# Jalankan di dalam terminal chroot Cubic sebagai root.
# ==============================================================================
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

CDROM_SOURCES="/etc/apt/sources.list.d/cdrom.sources"
CDROM_BAK="/tmp/cdrom.sources.bak"

restore_cdrom() {
    if [ -f "$CDROM_BAK" ]; then
        mv "$CDROM_BAK" "$CDROM_SOURCES"
    fi
}
trap restore_cdrom EXIT

if [ -f "$CDROM_SOURCES" ]; then
    mv "$CDROM_SOURCES" "$CDROM_BAK"
fi

echo "[VitrOn 1/6] Mengaktifkan repositori universe dan multiverse..."
apt-get update
apt-get install -y software-properties-common curl ca-certificates
add-apt-repository -y -n universe
add-apt-repository -y -n multiverse
apt-get update

echo "[VitrOn 2/6] Memasang Kernel Low-Latency & Audio Engine Ubuntu Studio..."
apt-get install -y ubuntustudio-lowlatency-settings ubuntustudio-pipewire-config pipewire-jack qpwgraph rtirq-init
if apt-cache show linux-lowlatency >/dev/null 2>&1; then
    apt-get install -y linux-lowlatency
fi

echo "[VitrOn 3/6] Memasang Paket Kreatif & Kurasi..."
# Grafis, Ilustrasi 2D/3D, Fotografi, & Publishing
apt-get install -y krita blender inkscape gimp darktable rawtherapee scribus

# Produksi Audio & Musik
apt-get install -y ardour audacity lmms musescore3 calf-plugins lsp-plugins-lv2

# Video Editing, Recording, & Transcoding
apt-get install -y kdenlive obs-studio handbrake vlc

echo "[VitrOn 4/6] Menambahkan Repositori & Menginstal ArtCraft Launcher..."
install -d -m 755 /etc/apt/keyrings
curl -fsSL https://getartcraft.com/keys/artcraft.gpg -o /etc/apt/keyrings/artcraft.gpg
chmod 644 /etc/apt/keyrings/artcraft.gpg

curl -fsSL https://getartcraft.com/apt/artcraft.sources -o /etc/apt/sources.list.d/artcraft.sources

apt-get update
apt-get install -y artcraft-launcher pdfcraft

echo "[VitrOn 5/6] Memasang Codec, Akselerasi Hardware (VA-API), & Utilitas..."
echo "ttf-mscorefonts-installer msttcorefonts/accepted-mscorefonts-eula select true" | debconf-set-selections
apt-get install -y ubuntu-restricted-extras mesa-va-drivers vainfo vdpauinfo flatpak plasma-discover-backend-flatpak fastfetch btop git

echo "[VitrOn 6/6] Mengaktifkan Flathub & memasang Zen Browser..."
flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo || true

ZEN_FLATPAK_ID="app.zen_browser.zen"
if ! flatpak install -y --noninteractive --system flathub "$ZEN_FLATPAK_ID"; then
    echo "[VitrOn] PERINGATAN: Gagal memasang Zen Browser ($ZEN_FLATPAK_ID) via Flatpak."
    echo "         Cek ID terbarunya dengan 'flatpak search zen' atau pasang manual di Cubic."
fi

echo "[VitrOn] Menerapkan konfigurasi limits dan sysctl..."
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LIMITS_CONF="$REPO_DIR/configs/limits/95-vitron-audio.conf"
SYSCTL_CONF="$REPO_DIR/configs/sysctl/99-vitron-multimedia.conf"

mkdir -p /etc/security/limits.d /etc/sysctl.d
if [ -f "$LIMITS_CONF" ]; then
    cp -f "$LIMITS_CONF" /etc/security/limits.d/
else
    echo "[VitrOn] PERINGATAN: $LIMITS_CONF tidak ditemukan — dilewati."
fi

if [ -f "$SYSCTL_CONF" ]; then
    cp -f "$SYSCTL_CONF" /etc/sysctl.d/
else
    echo "[VitrOn] PERINGATAN: $SYSCTL_CONF tidak ditemukan — dilewati."
fi

echo "[VitrOn] Membersihkan cache paket APT..."
apt-get clean

echo "[VitrOn] Instalasi paket selesai."
