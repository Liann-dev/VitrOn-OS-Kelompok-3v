#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS - Skrip Pembersihan Sebelum Build ISO di Cubic
# Jalankan sebagai langkah terakhir di terminal chroot Cubic.
# ==============================================================================
set -euo pipefail

echo "[VitrOn] Memeriksa konsistensi paket (dpkg --audit)..."
dpkg --audit

echo "[VitrOn] Membersihkan paket tidak terpakai dan cache APT..."
apt-get autoremove -y
apt-get autoclean -y
apt-get clean -y

echo "[VitrOn] Membersihkan file sementara..."
rm -rf /tmp/* /var/tmp/*
rm -rf /var/lib/apt/lists/*

echo "[VitrOn] Pembersihan selesai. Silakan lanjut klik Next di Cubic untuk Generate ISO."
