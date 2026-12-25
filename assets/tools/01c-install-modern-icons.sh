#!/usr/bin/env bash
# ==============================================================================
# VitrOn OS (Sub-Role 2A) — Installer Icon Modern + Kvantum Deep Ocean Frosted Glass
# Memasang:
#   1. WhiteSur-icon-theme (squircle modern icons & rounded blue folders, 0% logo KDE)
#   2. Monochrome minimal top-bar tray icons -> VitrOnAbyssalGlass/icons/
#   3. Kvantum (qt5-style-kvantum) + tema 100% DARK Deep Ocean Glass 'VitrOnDeepOcean'
#      (Dolphin & jendela KDE jadi Deep Ocean #03112B frosted blur, pill sidebar, 0% putih!)
# ==============================================================================
set -euo pipefail

export DISPLAY="${DISPLAY:-:0}"
if [ -z "${DBUS_SESSION_BUS_ADDRESS:-}" ]; then
  export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus"
fi

TMP_DIR="/tmp/vitron-modern-icons"
echo "=== [VitrOn 2A] Memasang Ikon Modern + Kvantum Deep Ocean Frosted Glass ==="

sudo apt-get update -qq || true
sudo apt-get install -y git qt5-style-kvantum qt5-style-kvantum-themes 2>/dev/null || \
  sudo apt-get install -y git qt5-style-kvantum || true

rm -rf "${TMP_DIR}"
mkdir -p "${TMP_DIR}"

# 1. WhiteSur-icon-theme (tanpa -p supaya 0% logo KDE Plasma!)
if [ ! -d /usr/share/icons/WhiteSur-dark ]; then
  echo "[1/4] Mengunduh WhiteSur-icon-theme (squircle app icons & rounded blue folders)..."
  git clone --depth=1 https://github.com/vinceliuice/WhiteSur-icon-theme.git "${TMP_DIR}/WhiteSur-icon-theme"
  sudo mkdir -p /usr/share/icons
  sudo "${TMP_DIR}/WhiteSur-icon-theme/install.sh" -a -b -t default -d /usr/share/icons
  for sz in 16 22 24 32 48 64 128; do
    for sub in places apps; do
      DIR="/usr/share/icons/WhiteSur-dark/${sub}/${sz}"
      if [ -d "${DIR}" ]; then
        for nm in start-here start-here-kde start-here-kde-plasma distributor-logo distributor-logo-ubuntu distributor-logo-kubuntu; do
          sudo rm -f "${DIR}/${nm}.svg" "${DIR}/${nm}.png" 2>/dev/null || true
        done
      fi
    done
  done
  sudo gtk-update-icon-cache -f /usr/share/icons/WhiteSur-dark 2>/dev/null || true
else
  echo "[1/4] WhiteSur-dark sudah terpasang, lanjut ke tray icons & Kvantum..."
fi

# 2. Download WhiteSur-kde -> ambil monochrome top-bar tray icons & basis Kvantum Dark
echo "[2/4] Mengunduh WhiteSur-kde (monochrome tray icons + basis Kvantum Dark)..."
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-kde.git "${TMP_DIR}/WhiteSur-kde" || true

TRAY_SRC=""
for cand in \
  "${TMP_DIR}/WhiteSur-kde/plasma/desktoptheme/icons" \
  "${TMP_DIR}/WhiteSur-kde/plasma/desktoptheme/WhiteSur-dark/icons" \
  "${TMP_DIR}/WhiteSur-kde/plasma/desktoptheme/WhiteSur/icons"; do
  if [ -d "${cand}" ]; then
    TRAY_SRC="${cand}"
    break
  fi
done
if [ -z "${TRAY_SRC}" ] && [ -d "${TMP_DIR}/WhiteSur-kde" ]; then
  TRAY_SRC="$(find "${TMP_DIR}/WhiteSur-kde" -maxdepth 5 -type d -name "icons" | grep -i "desktoptheme" | head -n1 || true)"
fi

if [ -n "${TRAY_SRC}" ]; then
  sudo mkdir -p /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass/icons
  sudo cp -rf "${TRAY_SRC}/." /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass/icons/
  sudo chmod -R a+rX /usr/share/plasma/desktoptheme/VitrOnAbyssalGlass/icons
  mkdir -p "${HOME}/.local/share/plasma/desktoptheme/VitrOnAbyssalGlass/icons"
  cp -rf "${TRAY_SRC}/." "${HOME}/.local/share/plasma/desktoptheme/VitrOnAbyssalGlass/icons/"
  echo "  -> Monochrome top-bar tray icons terpasang!"
fi

# 3. Bangun tema Kvantum 100% DARK Deep Ocean Frosted Glass (#03112B / #051532 / #00D4FF)
echo "[3/4] Membangun tema Kvantum 'VitrOnDeepOcean' (100% Dark Deep Ocean Frosted Glass)..."
KV_CFG_SRC=""
KV_SVG_SRC=""

# Prioritas 1: WhiteSurDark dari repo WhiteSur-kde
if [ -d "${TMP_DIR}/WhiteSur-kde/Kvantum" ]; then
  KV_CFG_SRC="$(find "${TMP_DIR}/WhiteSur-kde/Kvantum" -type f -iname '*dark*.kvconfig' | head -n1 || true)"
  if [ -n "${KV_CFG_SRC}" ]; then
    KV_SVG_SRC="${KV_CFG_SRC%.kvconfig}.svg"
    [ ! -f "${KV_SVG_SRC}" ] && KV_SVG_SRC="$(find "$(dirname "${KV_CFG_SRC}")" -maxdepth 1 -name '*.svg' | head -n1 || true)"
  fi
fi

# Prioritas 2 (dijamin ada dari paket apt qt5-style-kvantum-themes): KvGnomeDark / KvArcDark / KvFlat
if [ -z "${KV_CFG_SRC}" ] || [ ! -f "${KV_SVG_SRC:-}" ]; then
  for base_dir in /usr/share/Kvantum/KvGnomeDark /usr/share/Kvantum/KvArcDark /usr/share/Kvantum/KvAdaptaDark /usr/share/Kvantum/KvGlass; do
    if [ -d "${base_dir}" ]; then
      c="$(find "${base_dir}" -maxdepth 1 -name '*.kvconfig' | head -n1 || true)"
      s="$(find "${base_dir}" -maxdepth 1 -name '*.svg' | head -n1 || true)"
      if [ -n "${c}" ] && [ -n "${s}" ]; then
        KV_CFG_SRC="${c}"
        KV_SVG_SRC="${s}"
        break
      fi
    fi
  done
fi

if [ -n "${KV_CFG_SRC}" ] && [ -f "${KV_SVG_SRC:-}" ]; then
  echo "  -> Sumber Kvantum Dark: ${KV_CFG_SRC}"
  KV_DST="/usr/share/Kvantum/VitrOnDeepOcean"
  sudo rm -rf "${KV_DST}"
  sudo mkdir -p "${KV_DST}"
  sudo cp "${KV_CFG_SRC}" "${KV_DST}/VitrOnDeepOcean.kvconfig"
  sudo cp "${KV_SVG_SRC}" "${KV_DST}/VitrOnDeepOcean.svg"

  # Shift SEMUA permukaan gelap netral -> Deep Ocean Navy (#03112B..#0F2D5E) + Cyan (#00B8FF)
  # DAN paksa seluruh [GeneralColors] ke palet Deep Ocean agar 0% elemen putih!
  sudo python3 - "${KV_DST}/VitrOnDeepOcean.kvconfig" "${KV_DST}/VitrOnDeepOcean.svg" <<'PYEOF'
import sys, re

cfg_path, svg_path = sys.argv[1], sys.argv[2]

def recolor_hex(m):
    h = m.group(0)
    r = int(h[1:3], 16)
    g = int(h[3:5], 16)
    b = int(h[5:7], 16)
    spread = max(r, g, b) - min(r, g, b)
    lum = (r + g + b) / 3.0
    # Dark / mid neutral greys -> Deep Ocean Navy gradient (#020B1C .. #123670)
    if spread <= 26 and lum < 118:
        t = min(1.0, max(0.0, lum / 118.0))
        nr = int(round(2 + t * 14))
        ng = int(round(12 + t * 38))
        nb = int(round(32 + t * 76))
        return f"#{nr:02x}{ng:02x}{nb:02x}"
    # Blue accents -> Electric Deep Ocean Cyan (#00A8FF)
    if b > r + 40 and b > 140 and r < 110:
        return "#00a8ff"
    return h

svg = open(svg_path, "r", encoding="utf-8", errors="ignore").read()
svg = re.sub(r"#[0-9a-fA-F]{6}\b", recolor_hex, svg)
open(svg_path, "w", encoding="utf-8").write(svg)

cfg = open(cfg_path, "r", encoding="utf-8", errors="ignore").read()
cfg = re.sub(r"#[0-9a-fA-F]{6}\b", recolor_hex, cfg)

def set_section_kv(text, section, pairs):
    hdr = f"[{section}]"
    pat = re.compile(r"(\[" + re.escape(section) + r"\]\n)(.*?)(?=\n\[|\Z)", re.S)
    if pat.search(text):
        def repl(m):
            lines = m.group(2).splitlines()
            keys = set(pairs.keys())
            kept = [l for l in lines if l.split("=", 1)[0].strip() not in keys]
            for k, v in pairs.items():
                kept.append(f"{k}={v}")
            return m.group(1) + "\n".join(kept) + "\n"
        return pat.sub(repl, text, count=1)
    block = "\n" + hdr + "\n" + "\n".join(f"{k}={v}" for k, v in pairs.items()) + "\n"
    return text + block

cfg = set_section_kv(cfg, "%General", {
    "translucent_windows": "true",
    "blurring": "true",
    "popup_blurring": "true",
    "composite": "true",
    "reduce_window_opacity": "14",
    "reduce_menu_opacity": "14",
    "transparent_dolphin_view": "true",
    "opaque": "kaffeine,kmplayer,subtitlecomposer,kdenlive,vlc,smplayer,smplayer2,kamoso,QtCreator,VirtualBox,dragon,digikam"
})

cfg = set_section_kv(cfg, "GeneralColors", {
    "window.color": "#051532",
    "base.color": "#03112B",
    "alt.base.color": "#06193B",
    "button.color": "#0B2552",
    "light.color": "#163D7A",
    "mid.light.color": "#0F2E61",
    "dark.color": "#020B1C",
    "mid.color": "#081E44",
    "highlight.color": "#00A8FF",
    "inactive.highlight.color": "#0D356E",
    "text.color": "#EAF4FF",
    "window.text.color": "#EAF4FF",
    "button.text.color": "#EAF4FF",
    "disabled.text.color": "#6B8AB3",
    "tooltip.text.color": "#EAF4FF",
    "highlight.text.color": "#FFFFFF",
    "link.color": "#7CF5FF",
    "link.visited.color": "#38BDF8",
    "progress.indicator.text.color": "#FFFFFF"
})
open(cfg_path, "w", encoding="utf-8").write(cfg)
PYEOF
  sudo chmod -R a+rX "${KV_DST}"

  # Pasang juga ke ~/.config/Kvantum dan pakai widgetStyle=kvantum (agar langsung muat VitrOnDeepOcean, bukan fallback putih!)
  mkdir -p "${HOME}/.config/Kvantum"
  printf '[General]\ntheme=VitrOnDeepOcean\n' > "${HOME}/.config/Kvantum/kvantum.kvconfig"
  if command -v kvantummanager >/dev/null 2>&1; then
    kvantummanager --set VitrOnDeepOcean 2>/dev/null || true
  fi

  if command -v kwriteconfig5 >/dev/null 2>&1; then
    kwriteconfig5 --file kdeglobals --group KDE --key widgetStyle "kvantum"
  fi
  echo "  -> Tema Kvantum 'VitrOnDeepOcean' 100% Dark Deep Ocean Glass aktif!"
else
  echo "  -> Sumber Kvantum Dark tidak ditemukan; tetap pakai Breeze Dark (#03112B) agar tidak pernah putih."
  if command -v kwriteconfig5 >/dev/null 2>&1; then
    kwriteconfig5 --file kdeglobals --group KDE --key widgetStyle "Breeze"
  fi
fi

# 4. Aktifkan WhiteSur-dark sebagai Icon Theme & bersihkan cache
echo "[4/4] Mengaktifkan Icon Theme 'WhiteSur-dark' & membersihkan cache..."
if command -v kwriteconfig5 >/dev/null 2>&1; then
  kwriteconfig5 --file kdeglobals --group Icons --key Theme "WhiteSur-dark"
  kwriteconfig5 --file kwinrc --group Effect-blur --key BlurStrength "14"
  kwriteconfig5 --file kwinrc --group Effect-blur --key NoiseStrength "0"
fi
mkdir -p "${HOME}/.config/gtk-3.0" "${HOME}/.config/gtk-4.0"
for gcfg in "${HOME}/.config/gtk-3.0/settings.ini" "${HOME}/.config/gtk-4.0/settings.ini"; do
  if [ -f "${gcfg}" ]; then
    sed -i 's/^gtk-icon-theme-name=.*/gtk-icon-theme-name=WhiteSur-dark/' "${gcfg}" || true
  fi
done

rm -rf "${TMP_DIR}"
rm -rf "${HOME}/.cache/icon-cache.kcache" "${HOME}/.cache/plasma_theme_"* "${HOME}/.cache/plasma-svgelements-"* 2>/dev/null || true

echo ""
echo "Selesai! Top Bar transparan + WhiteSur-dark + Kvantum Deep Ocean Frosted Glass (0% putih) siap!"
