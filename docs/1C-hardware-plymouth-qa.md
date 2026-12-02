# Sub-Role 1C — Hardware/Driver, Boot Logo (Plymouth) & QA Blackbox Lead (Arfa)

## 1. Dukungan Hardware, Driver & Welcome Screen
- Aturan `udev` (`configs/udev/99-vitron-creative-hw.rules`) untuk pen tablet & USB audio/MIDI
- Animasi Boot Logo Plymouth (`assets/plymouth/vitron/`)
- Aplikasi ringan *Welcome Screen* VitrOn OS saat *first boot*

## 2. Rubrik Penilaian Blackbox Testing (Skala 1–4)
- **4 (Sangat Baik):** Fitur berjalan 100% sesuai spesifikasi, responsif, tanpa error/warning.
- **3 (Baik):** Fitur berjalan sesuai fungsi utama, terdapat kendala minor non-kritikal.
- **2 (Cukup):** Fitur berjalan sebagian namun memerlukan penyesuaian manual/workaround.
- **1 (Kurang):** Fitur gagal berjalan, crash, atau tidak terpasang.

## 3. Tabel Skenario & Hasil Pengujian
| ID | Fitur / Skenario Uji | Ekspektasi | Hasil Aktual | Skor (1–4) | Penguji |
| :--- | :--- | :--- | :--- | :---: | :--- |
| BB-01 | Booting Live ISO & Animasi Plymouth VitrOn | Logo VitrOn tampil mulus hingga SDDM/Desktop | - | - | - |
| BB-02 | Instalasi OS via Calamares di VM | Instalasi selesai & OS baru dapat booting | - | - | - |
| BB-03 | Verifikasi Kernel Low-Latency & PipeWire-JACK | `uname -r` lowlatency, audio aktif tanpa xrun | - | - | - |
| BB-04 | Pengujian Paket Multimedia (Krita, Blender, Kdenlive, Ardour, OBS) | Semua aplikasi terbuka & bisa ekspor proyek | - | - | - |
| BB-05 | Tampilan Default KDE Plasma (`/etc/skel`) | User baru otomatis mendapat tema & wallpaper VitrOn | - | - | - |
