# VitrOn OS — Kelompok 3

Repository resmi pengembangan dan remastering **VitrOn OS**, sistem operasi multimedia *open-source* berbasis **Kubuntu 24.04 LTS**, dipadukan dengan *low-latency audio/video engine* **Ubuntu Studio** serta kurasi aplikasi kreatif ekosistem **Artcraft**.

- **Target Rilis & Deadline:** 13 Desember 2026
- **Board Trello:** https://trello.com/b/33cu1bHp/remastering-os-multimedia-tim-6-orang
- **Base OS:** Kubuntu 24.04 LTS (KDE Plasma + Calamares)
- **Engine & Paket:** Ubuntu Studio (`linux-lowlatency`, PipeWire + JACK) + Kurasi Paket Artcraft
- **Build Tool:** Cubic (Custom Ubuntu ISO Creator)

---

## Struktur Repository

```text
vitron-os-kelompok-3v/
├── scripts/                  # Skrip instalasi paket, branding, & post-install (1A & 1B)
│   ├── 01-install-packages.sh
│   ├── 02-apply-branding.sh
│   └── 03-cleanup.sh
├── configs/
│   ├── sysctl/               # Tuning memori & kernel low-latency (1B)
│   ├── limits/               # Konfigurasi rtprio audio real-time (1B)
│   ├── udev/                 # Aturan pen tablet & USB audio/MIDI (1C)
│   └── skel/                 # Ekspor kustomisasi KDE Plasma untuk /etc/skel/ (2A)
├── assets/
│   ├── plymouth/             # Animasi boot logo VitrOn (1C & 2A)
│   ├── calamares/            # Slide & logo installer VitrOn (1A & 2A)
│   └── grub/                 # Tema & background bootloader GRUB (1A & 2A)
├── docs/                     # Draf panduan fitur, catatan pengujian, & outline Manual Book
├── .gitignore
├── LICENSE
└── README.md
```

---

## Pembagian Tim & Sub-Role (6 Orang)

### Divisi Pengembang
| Sub-Role | Anggota | Fokus Utama |
| :--- | :--- | :--- |
| **1A** | **Lian** *(Co-Lead)* | Base System, Build & Installer (Cubic, GRUB, Calamares, `.iso` rilis) + Kompilasi Bukti Manual Book |
| **1B** | **Jilan** | Kernel Low-Latency (`linux-lowlatency`), PipeWire + JACK, `sysctl`/`limits.conf`, & Kurasi Paket Artcraft |
| **1C** | **Arfa** | Driver GPU/Pen Tablet (`udev`), Welcome Screen, Boot Animation (Plymouth), VM & Lead Blackbox Testing |

### Divisi Kreatif & Dokumentasi
| Sub-Role | Anggota | Fokus Utama |
| :--- | :--- | :--- |
| **2A** | **Naufal** | UI/UX KDE Plasma, SDDM, `/etc/skel/`, Aset Logo (Plymouth & Calamares), Poster Produk & Tim (9:16) |
| **2B** | **Iky Survei** | Storyboard, Screen Recording Demo OS (OBS), Editing Video Reels (90 dtk) & Video Produk (5 mnt) |
| **2C** | **Vito** | Scriptwriter Narasi/VO Video, Penulis Panduan OS & Troubleshooting, Layout Akhir PDF Manual Book |

---

## Alur Kerja Git (Wajib untuk Bukti Manual Book)

Setiap anggota wajib berkontribusi menggunakan akun GitHub masing-masing agar tercatat di log commit/PR:

1. Clone repository:
   ```bash
   git clone https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v.git
   cd VitrOn-OS-Kelompok-3v
   ```
2. Buat branch sesuai sub-role sebelum mengedit:
   ```bash
   git checkout -b feat/1b-audio-tuning
   ```
3. Gunakan format pesan commit yang jelas:
   - `[1A] feat: tambah skrip branding os-release dan calamares`
   - `[1B] config: update limits.conf rtprio 95 untuk PipeWire+JACK`
   - `[1C] feat: tambah aturan udev pen tablet dan tema plymouth`
   - `[2A] ui: tambah konfigurasi panel KDE Plasma di configs/skel`
   - `[2C] docs: update draf panduan instalasi manual book`
4. Push branch lalu buat **Pull Request** ke `main`.

---

## Panduan Singkat Build di Cubic (Sub-Role 1A)

1. Siapkan ISO resmi **Kubuntu 24.04.1 LTS** dan buka di aplikasi **Cubic**.
2. Salin isi repository ini ke dalam direktori kerja chroot Cubic (misal `/tmp/vitron-repo`).
3. Jalankan skrip secara berurutan di terminal chroot Cubic:
   ```bash
   chmod +x /tmp/vitron-repo/scripts/*.sh
   /tmp/vitron-repo/scripts/01-install-packages.sh
   /tmp/vitron-repo/scripts/02-apply-branding.sh /tmp/vitron-repo
   /tmp/vitron-repo/scripts/03-cleanup.sh
   ```
4. Lanjutkan di GUI Cubic (`Next` -> pilih kompresi `zstd` untuk Alpha/Beta atau `xz` untuk Final -> `Generate`).
