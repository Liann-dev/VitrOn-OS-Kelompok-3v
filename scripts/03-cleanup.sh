#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS - Skrip Pembersihan Aman Sebelum Build ISO di Cubic
# Jalankan sebagai langkah terakhir di terminal chroot Cubic.
# ==============================================================================
set -euo pipefail

echo "[VitrOn] Memeriksa konsistensi paket (dpkg --audit)..."
dpkg --audit

echo "[VitrOn] Membersihkan cache APT (tanpa apt autoremove)..."
apt-get autoclean -y
apt-get clean -y

echo "[VitrOn] Membersihkan file sementara aman (tidak menyentuh /tmp sesi Cubic)..."
rm -rf /var/tmp/* /root/.cache/* /root/.bash_history 2>/dev/null || true

echo "[VitrOn] Pembersihan selesai. Silakan lanjut klik Next di Cubic untuk Generate ISO."
