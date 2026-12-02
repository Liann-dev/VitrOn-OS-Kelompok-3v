# Folder `scripts/` (Sub-Role 1A & 1B)

Berisi skrip otomasi yang dijalankan di dalam terminal `chroot` Cubic saat membangun **VitrOn OS**:

1. `01-install-packages.sh` — Mengaktifkan repo `universe`/`multiverse`, memasang kernel `linux-lowlatency`, paket inti Ubuntu Studio (PipeWire + JACK), serta paket multimedia kurasi Artcraft.
2. `02-apply-branding.sh` — Mengatur `/etc/os-release`, `/etc/lsb-release`, serta menyalin seluruh konfigurasi (`sysctl`, `limits`, `udev`, `skel`) dan aset (`plymouth`, `calamares`, `grub`) ke sistem target.
3. `03-cleanup.sh` — Memeriksa integritas paket (`dpkg --audit`) dan membersihkan cache APT sebelum proses generasi `.iso`.
