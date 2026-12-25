# VitrOn OS Plymouth Boot Theme (`vitron`)

Tema animasi boot logo **VitrOn OS** untuk Kubuntu 24.04 LTS berbasis Plymouth `script` module (Sub-Role 1C — Arfa).

## Alur Animasi (Adaptif Boot Cepat + Finale Normal)
- **Fase Booting (0%–100%):** Intro cepat (~0,35 detik), latar belakang *midnight navy* (`#000820`), logo VitrOn tampil dengan **mata tertutup**, aura bernapas halus, dan *progress bar* mengikuti progres boot secara responsif.
- **Fase Selesai Boot (100%):** *Progress bar* memudar, logo bergeser halus ke tengah, **mata logo terbuka** lalu **berkedip beberapa kali**, sementara dua gelombang biru muncul berlawanan arah pada tempo normal (~3,5 detik):
  - Gelombang **atas** menjalar dari **kiri ke kanan** (`bg_wave_top.png`)
  - Gelombang **bawah** menjalar dari **kanan ke kiri** (`bg_wave_bot.png`)

---

## Panduan Pengaplikasian untuk Anggota Tim (1A, 1C, 2A)

### 1. Penempatan File di Repo Utama (`VitrOn-OS-Kelompok-3v`)
1. Salin folder tema `vitron/` ke:
   `VitrOn-OS-Kelompok-3v/assets/plymouth/vitron/`
2. Salin konfigurasi penahan transisi SDDM `plymouth/systemd/plymouth-quit.service.d/wait-animation.conf` ke:
   `VitrOn-OS-Kelompok-3v/configs/systemd/plymouth-quit.service.d/wait-animation.conf`
   *(Catatan untuk 1A — Lian: tambahkan copy `configs/systemd/plymouth-quit.service.d/*.conf` ke `/etc/systemd/system/plymouth-quit.service.d/` di `scripts/02-apply-branding.sh` agar saat boot cepat di SSD 3–4 detik, animasi setelah 100% tetap selesai tampil sebelum SDDM mengambil alih layar.)*

### 2. Syarat Wajib di Build Cubic (Sub-Role 1A — Lian)
Agar animasi berjalan mulus baik di **Live ISO** maupun setelah **instalasi Calamares**:
1. Jalankan `scripts/02-apply-branding.sh` di terminal *chroot* Cubic **sebelum** klik **Next** (karena skrip ini menjalankan `update-initramfs -u`, dan Cubic mengambil `initrd` dari `/boot/` saat keluar dari terminal *chroot*).
2. Pastikan parameter kernel di **GRUB** (`/etc/default/grub` dan `grub.cfg` Live ISO di Cubic) **tetap menyertakan `quiet splash`**:
   ```text
   GRUB_CMDLINE_LINUX_DEFAULT="quiet splash preempt=full threadirqs"
   ```
   *(Jangan menghapus kata `splash`, karena tanpa `splash` Plymouth tidak akan tampil saat booting.)*
3. Pastikan file systemd drop-in ikut terpasang di `/etc/systemd/system/plymouth-quit.service.d/wait-animation.conf` (dan jalankan `systemctl daemon-reload` di chroot jika perlu).

### 3. Rekomendasi Sinkronisasi Layar Login SDDM (Sub-Role 2A — Naufal)
Supaya transisi dari akhir Plymouth ke layar login **SDDM** terlihat menyatu sempurna (tidak kedip hitam/putih):
- Gunakan gambar `assets/bg_wave.png` (atau warna dasar `#000820`) sebagai **background SDDM** dan **wallpaper awal**.

### 4. Uji Coba Manual di VM Kubuntu (Sub-Role 1C / 2C)
```bash
# 1. Pasang tema & drop-in systemd
sudo cp -r vitron /usr/share/plymouth/themes/vitron
sudo update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/vitron/vitron.plymouth 200
sudo update-alternatives --set default.plymouth /usr/share/plymouth/themes/vitron/vitron.plymouth
sudo update-initramfs -u

sudo mkdir -p /etc/systemd/system/plymouth-quit.service.d
sudo cp ../systemd/plymouth-quit.service.d/wait-animation.conf /etc/systemd/system/plymouth-quit.service.d/
sudo systemctl daemon-reload

# 2. Simulasi cepat tanpa reboot (uji tampilan & warna)
sudo plymouthd
sudo plymouth --show-splash
for i in $(seq 0 20 100); do
  sudo plymouth system-update --progress=$i
  sleep 0.4
done
sleep 5
sudo plymouth --quit

# 3. Uji boot nyata
sudo reboot
```

### Troubleshooting Singkat
- **Hanya muncul teks boot (tanpa animasi):** Cek `cat /proc/cmdline` apakah ada `quiet splash`.
- **Animasi masih memakai logo Kubuntu lama:** Jalankan `sudo update-alternatives --query default.plymouth` lalu pastikan mengarah ke `vitron.plymouth`, dan jalankan ulang `sudo update-initramfs -u`.
- **Animasi penutup terpotong saat SSD boot sangat cepat:** Pastikan `/etc/systemd/system/plymouth-quit.service.d/wait-animation.conf` terpasang dan cek `systemctl status plymouth-quit.service`.
