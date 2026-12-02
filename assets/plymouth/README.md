# Folder `assets/plymouth/` (Sub-Role 1C & 2A)

Letakkan folder tema Plymouth dengan nama **`vitron/`** di dalam direktori ini agar otomatis terpasang oleh `scripts/02-apply-branding.sh`:

```text
assets/plymouth/
└── vitron/
    ├── vitron.plymouth
    ├── vitron.script
    └── logo.png
```

## Uji Coba Tema Plymouth di VM
```bash
sudo plymouthd
sudo plymouth --show-splash
sleep 5
sudo plymouth --quit
```
