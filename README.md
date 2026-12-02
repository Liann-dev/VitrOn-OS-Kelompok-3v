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
