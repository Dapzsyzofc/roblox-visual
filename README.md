# roblox-realistic-studio

Skill untuk Claude Code: map realistis, kendaraan 3D, dan VFX sinematik di Roblox Studio, dengan gaya grounded anti-neon.

## Install

Butuh Git dan Claude Code. Ganti `USERNAME` dengan username GitHub pemilik repo.

macOS / Linux / Git Bash:

```bash
git clone https://github.com/USERNAME/roblox-realistic-studio.git
cd roblox-realistic-studio
bash install.sh
```

Windows PowerShell:

```powershell
git clone https://github.com/USERNAME/roblox-realistic-studio.git
cd roblox-realistic-studio
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Untuk satu proyek saja: `bash install.sh --project /path/proyek` atau tambahkan `-Project C:\path\proyek` pada PowerShell.

## Pakai

Jalankan `claude`, lalu ketik `/roblox-realistic-studio` atau langsung minta, misalnya: "Buat ultimate skill domain jam kuno, 8 detik, aman untuk HP." Jika skill belum muncul, mulai ulang Claude Code.

## Update

```bash
git pull
bash install.sh
```

## Uninstall

Hapus folder `~/.claude/skills/roblox-realistic-studio`.

## Status

Kode dan angka preset di dalam skill belum diuji di Roblox Studio.
