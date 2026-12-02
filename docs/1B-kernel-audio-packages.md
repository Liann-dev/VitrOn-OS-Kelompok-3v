# Sub-Role 1B — Kernel Low-Latency, Audio & Package Curator (Jilan)

## 1. Konfigurasi Kernel & Audio Real-Time
- Kernel: `linux-lowlatency` (parameter boot `preempt=full threadirqs`)
- Audio Server: PipeWire + `pipewire-jack` + `ubuntustudio-controls`
- Batas prioritas: `configs/limits/95-vitron-audio.conf` (`rtprio 95`)
- Tuning memori: `configs/sysctl/99-vitron-multimedia.conf` (`vm.swappiness=10`)

## 2. Daftar Paket Kurasi Multimedia & Artcraft
| Kategori | Aplikasi | Sumber | Status Uji |
| :--- | :--- | :--- | :--- |
| Grafis & Ilustrasi | Krita, GIMP, Inkscape, Darktable, RawTherapee, Scribus | APT | Belum diuji |
| 3D & Animasi | Blender | APT | Belum diuji |
| Audio & Musik | Ardour, Audacity, LMMS, MuseScore | APT | Belum diuji |
| Video & Streaming | Kdenlive, OBS Studio, HandBrake | APT | Belum diuji |

## 3. Hasil Uji Audio (No-Xrun) & Akselerasi GPU (VA-API/NVENC)
*(Tempelkan output terminal `uname -r`, `pw-top`, `vainfo`, dan screenshot pengujian)*
