# Sub-Role 2A — UI/UX KDE Plasma & Graphic Designer (Naufal)

## 1. Identitas Visual VitrOn OS
- **Nama OS:** VitrOn OS 24.04 LTS
- **Tema Visual:** Deep Ocean / Abyssal Glass
- **Palet Warna:**
  - Deep Void / Background Utama: `#01091E` / `#020B1C`
  - Sidebar, Dock, Konsole, & Control Center: `#03112B`
  - Window / Surface Utama: `#051532`
  - Border Halus / Rim Kaca: `#1D4E89` / `#5CEBFF`
  - Aksen Utama (Electric Cyan): `#00D4FF` / `#00A8FF`
  - Highlight Text / Glow Halus: `#7CF5FF`
- **Tipografi:** Inter (UI Desktop) & Hack (Konsole / Monospace)

## 2. Kustomisasi Desktop Environment & Boot Experience
- **Desktop Environment:** KDE Plasma 5.27 (`VitrOnAbyssalGlass` v2.2 + `VitrOnAbyssalOcean`)
- **Top Bar:** Transparan penuh (menyatu dengan wallpaper), VitrOn System Menu (`org.vitron.systemmenu`), jam tengah (`Fri 25 Dec 12:30`), tray minimal, & VitrOn Control Center (`org.vitron.controlcenter`)
- **Dock Bawah:** Full-Pill Floating Dock (radius 28px) dengan Launchpad transparan (`org.kde.plasma.kickerdash`)
- **Aplikasi & Utilitas:** Dolphin (Kvantum `VitrOnDeepOcean` + thumbnail), Konsole Clean + `vitron-fetch` (exact pixel-traced TrueColor ASCII logo) & `vitron-ctl`
- **Layar Login (SDDM):** `vitron-ocean` statis ringan + Zero-Black-Flash (`Xsetup` + `feh`)
- **Post-Login Splash:** `org.vitron.deepocean` (0% logo KDE Plasma)
- **Bootloader & Boot Splash:** GRUB2 `VitrOn OS 24.04 LTS` + Plymouth v5 (staggered wave + eye morph + liquid-glass progress bar)
- **Installer:** Calamares (`branding.desc` + `stylesheet.qss` + `show.qml` + 4 slides Deep Ocean)
- **Lokasi Ekspor:** `configs/skel/` (teruji aman tanpa path pribadi `/home/zero`)

## 3. Daftar Aset Grafis & Modul yang Diserahkan
- [x] Logo utama VitrOn (SVG editable, mono white/dark, PNG 512/128) → `assets/branding/` & `assets/icons/vitron/`
- [x] Wallpaper Abyssal Glass (desktop & clean lock/SDDM) → `assets/wallpapers/VitrOn/`
- [x] Custom icon pack (`VitrOn-DeepOcean`) + minimal Launchpad outline + installer `WhiteSur-dark` → `assets/icons/` & `assets/tools/`
- [x] Aset Plymouth v5 → `assets/plymouth/vitron/`
- [x] Aset GRUB2 (`background.png`, `theme.txt`) → `assets/grub/`
- [x] Aset Calamares (`branding.desc`, `logo.png`, `stylesheet.qss`, `show.qml`, `slides/`) → `assets/calamares/`
- [x] Tema SDDM `vitron-ocean` → `assets/sddm/`
- [x] Ekspor KDE Plasma `/etc/skel/` + plasmoids → `configs/skel/`
- [x] Update skrip build ISO → `scripts/02-apply-branding.sh`
- [ ] Poster Produk & Tim (9:16) → koordinasi Sub-Role 2B (Iky Survei)
