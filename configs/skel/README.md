# Folder `configs/skel/` (Sub-Role 2A — Naufal)

Folder ini menyimpan konfigurasi default desktop **KDE Plasma** yang akan disalin ke `/etc/skel/` sehingga setiap user baru otomatis mendapatkan tampilan khas **VitrOn OS**.

## Cara Ekspor Kustomisasi dari VM KDE Plasma
Setelah selesai menata panel, dock, tema, ikon, warna, dan wallpaper pada VM Kubuntu/VitrOn:

1. Salin file konfigurasi penting saja (jangan seluruh `~/.config` agar tidak membawa data cache/login pribadi):
   - `.config/kdeglobals` (skema warna, font, ikon)
   - `.config/plasmarc` (tema Plasma)
   - `.config/plasma-org.kde.plasma.desktop-appletsrc` (layout panel, widget, wallpaper)
   - `.config/kwinrc` (efek jendela & dekorasi)
   - `.config/kscreenlockerrc` (layar kunci)
   - `.config/autostart/` (pemicu *Welcome Screen* dari Sub-Role 1C)
2. Letakkan ke dalam struktur `configs/skel/.config/` dan `configs/skel/.local/share/` (untuk tema/ikon kustom).
