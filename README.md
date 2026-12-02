Perubahan utama pada pembagian tugas terbaru berada pada **perpindahan tanggung jawab Poster (dari 2A ke 2B)** dan **perpindahan Lead Blackbox Testing (dari 1C ke 2C)**, serta penambahan **Timeline Target (2–13 Desember 2026)**.

Salin seluruh isi di bawah ini untuk menggantikan file **`README.md`** di folder repository `VitrOn-OS-Kelompok-3v` milikmu:

```markdown
# VitrOn OS — Kelompok 3

Repository resmi pengembangan dan remastering **VitrOn OS**, sistem operasi multimedia *open-source* berbasis **Kubuntu 24.04 LTS**, dipadukan dengan *low-latency audio/video engine* **Ubuntu Studio** serta kurasi aplikasi kreatif ekosistem **Artcraft**.

- **Deadline Proyek:** 13 Desember 2026
- **Board Trello:** https://trello.com/b/33cu1bHp/remastering-os-multimedia-tim-6-orang
- **Base OS:** Kubuntu 24.04 LTS (KDE Plasma + Calamares)
- **Engine & Paket:** Ubuntu Studio (`linux-lowlatency`, PipeWire + JACK) + Kurasi Paket Artcraft
- **Build Tool:** Cubic (Custom Ubuntu ISO Creator)

---

## Struktur Repository

```text
VitrOn-OS-Kelompok-3v/
├── scripts/                  # Skrip instalasi paket, branding, & post-install (1A & 1B)
│   ├── 01-install-packages.sh
│   ├── 02-apply-branding.sh
│   └── 03-cleanup.sh
├── configs/
│   ├── sysctl/               # Tuning memori & kernel low-latency (1B)
│   ├── limits/               # Konfigurasi rtprio audio real-time (1B)
│   ├── udev/                 # Aturan pen tablet, MIDI controller, & USB audio (1C)
│   └── skel/                 # Ekspor kustomisasi KDE Plasma, tema, & autostart ke /etc/skel/ (2A & 1C)
├── assets/
│   ├── plymouth/             # Animasi boot logo VitrOn (1C & 2A)
│   ├── calamares/            # Slide & logo installer VitrOn (1A & 2A)
│   └── grub/                 # Tema & background bootloader GRUB (1A & 2A)
├── docs/                     # Draf panduan fitur, rubrik pengujian, & outline Manual Book
├── .gitignore
├── LICENSE
└── README.md

```

---

## Pembagian Tim & Jobdesk (6 Orang)

### Role Besar 1: Divisi Pengembang (3 Orang)

*Fokus: Membangun sistem OS, performa, hardware, & pengujian.*

| Sub-Role | Anggota | Rincian Tugas |
| --- | --- | --- |
| **1A. Base System, Build & Installer Engineer** | **Lian** *(Co-Lead)* | • Menentukan base OS (Kubuntu 24.04 LTS + Ubuntu Studio + Artcraft)<br>

<br>• Setup repo Git, skrip build Cubic, bootloader GRUB, & installer Calamares<br>

<br>• Kompilasi file `.iso` rilis<br>

<br>• **Co-Lead Manual Book:** bab arsitektur, alur build, instalasi, serta kompilasi bukti diskusi, pembagian tugas, & log Git |
| **1B. Kernel Low-Latency & Package Curator** | **Jilan** | • Tuning kernel `linux-lowlatency` & konfigurasi PipeWire + JACK<br>

<br>• Pengaturan `sysctl`, `limits.conf` (`rtprio`), & akselerasi GPU<br>

<br>• Kurasi & uji kompatibilitas paket multimedia (Video, Audio, Grafis, & Artcraft) |
| **1C. Hardware, Driver & Boot Experience Engineer** | **Arfa** | • Mengintegrasikan paket driver GPU (NVIDIA/AMD/Intel) & firmware multimedia (VA-API/VDPAU)<br>

<br>• Mengonfigurasi aturan `udev` untuk pen tablet, MIDI controller, & dukungan USB audio interface (*plug-and-play*)<br>

<br>• Membuat animasi boot logo OS (Plymouth) & mengembangkan skrip/aplikasi ringan **Welcome Screen** (panduan pertama kali boot) |

### Role Besar 2: Divisi Kreatif & Dokumentasi (3 Orang)

*Fokus: Tampilan desktop, branding, poster, video, & Manual Book.*

| Sub-Role | Anggota | Rincian Tugas |
| --- | --- | --- |
| **2A. UI/UX OS** | **Naufal** | • Kustomisasi Desktop Environment (KDE Plasma)<br>

<br>• Menyusun dan membuat tema GTK/Qt, ikon, wallpaper, layar login (SDDM), & `/etc/skel/`<br>

<br>• Menyuplai aset logo/grafis untuk Animasi Plymouth (serta branding GRUB & Calamares) |
| **2B. Video Editor dan Design** | **Iky Survei** | • Desain **Poster Produk (9:16)** & **Poster Tim Pengembang (9:16)**<br>

<br>• Editing **Video Promosi Reels (90 detik)**<br>

<br>• Editing **Video Penjelasan Produk (maks. 5 menit)** |
| **2C. Technical Writer, Scriptwriter & Layout Manual Book** | **Vito** | • Menulis naskah narasi / *voice-over* untuk kedua video<br>

<br>• Menyusun struktur & layout akhir Manual Book<br>

<br>• **Lead Blackbox Testing:** membuat rubrik penilaian sendiri, skenario uji, eksekusi tes bersama tim, & menulis Bab Pengujian di Manual Book |

### Tugas Bersama (Wajib Semua Anggota)

* Dokumentasi & Manual Book dikerjakan bersama: setiap anggota wajib menyetor *screenshot* diskusi, bukti proses pengerjaan/*commit* bagian masing-masing, serta draf panduan singkat fiturnya ke folder `docs/` dan Google Drive bukti tim.

---

## Timeline Target (2 – 13 Desember 2026)

| Tanggal | Target & Deliverable |
| --- | --- |
| **2–3 Des** | Tentukan nama/logo OS (**VitrOn OS**), setup repo Git & template Manual Book |
| **4–7 Des** | Sprint Remastering OS (ISO Alpha/Beta, kernel/audio, paket, tema, Plymouth, Welcome Screen) + cicil Poster Tim & naskah video |
| **8–10 Des** | Blackbox Testing + Rubrik (2C), perbaikan bug, rekam demo OS, produksi Reels 90 dtk & Video 5 mnt, finalisasi Poster Produk |
| **11–12 Des** | Finalisasi `.iso` rilis + kompilasi seluruh bukti & hasil uji ke Manual Book |
| **13 Des** | Cek akhir seluruh deliverable (`.iso`, 2 Poster 9:16, Reels 90 dtk, Video 5 mnt, Manual Book) & pengumpulan |

---

## Alur Kerja Git (Bukti Kontribusi Tim)

1. Clone repository:
```bash
git clone [https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v.git](https://github.com/Liann-dev/VitrOn-OS-Kelompok-3v.git)
cd VitrOn-OS-Kelompok-3v

```


2. Buat branch sesuai sub-role sebelum mengedit:
```bash
git checkout -b feat/1b-audio-tuning

```


3. Gunakan awalan sub-role pada pesan commit:
* `[1A] feat: update skrip branding os-release dan calamares`
* `[1B] config: update limits.conf rtprio 95 untuk PipeWire+JACK`
* `[1C] feat: tambah aturan udev pen tablet, plymouth, dan welcome screen`
* `[2A] ui: tambah konfigurasi tema KDE Plasma di configs/skel`
* `[2B] media: tambah catatan rekaman demo dan aset poster`
* `[2C] docs: tambah rubrik blackbox testing dan naskah voice-over`


4. Push branch lalu buat **Pull Request** ke `main`.

---

## Panduan Singkat Build di Cubic (Sub-Role 1A)

1. Buka file ISO resmi **Kubuntu 24.04.1 LTS** di aplikasi **Cubic**.
2. Salin isi repository ini ke dalam direktori kerja chroot Cubic (misal `/tmp/vitron-repo`).
3. Jalankan skrip otomasi secara berurutan di terminal chroot Cubic:
```bash
chmod +x /tmp/vitron-repo/scripts/*.sh
/tmp/vitron-repo/scripts/01-install-packages.sh
/tmp/vitron-repo/scripts/02-apply-branding.sh /tmp/vitron-repo
/tmp/vitron-repo/scripts/03-cleanup.sh

```


4. Klik **Next** di GUI Cubic, pilih kompresi **`zstd`** (untuk tahap Alpha/Beta) atau **`xz`** (untuk `.iso` rilis final), lalu klik **Generate**.

```

### Catatan Kecil Sinkronisasi Folder `docs/`
Karena **Lead Blackbox Testing** sekarang dipegang **Vito (2C)** dan **Desain Poster** dipegang **Iky Survei (2B)**, sampaikan di grup tim agar:
* **Vito (2C)** memindahkan tabel *Rubrik & Skenario Blackbox Testing* dari `docs/1C-hardware-plymouth-qa.md` ke `docs/2C-manual-book-outline.md`.
* **Arfa (1C)** menggunakan `docs/1C-hardware-plymouth-qa.md` khusus untuk dokumentasi driver, aturan `udev`, animasi Plymouth, dan *Welcome Screen*.
* **Iky Survei (2B)** mencatat progres desain **Poster Produk & Poster Tim (9:16)** bersama catatan editing video di `docs/2B-video-demo-notes.md`.

Setelah `README.md` disimpan, jalankan `git add README.md && git commit -m "[1A] docs: perbarui pembagian jobdesk dan timeline di README" && git push origin main` dari dalam folder `VitrOn-OS-Kelompok-3v`.

```
