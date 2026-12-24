#!/usr/bin/env bash
# Pakai: ./install.sh            -> ~/.claude/skills (semua proyek)
#        ./install.sh --project DIR -> DIR/.claude/skills (satu proyek)
set -euo pipefail
NAME="roblox-realistic-studio"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills/$NAME"
BASE="$HOME/.claude"
if [ "${1:-}" = "--project" ]; then
  [ -d "${2:-}" ] || { echo "Folder proyek tidak ditemukan: ${2:-(kosong)}" >&2; exit 1; }
  BASE="$2/.claude"
elif [ -n "${1:-}" ]; then
  echo "Opsi tidak dikenal: $1" >&2; exit 1
fi
[ -f "$SRC/SKILL.md" ] || { echo "SKILL.md tidak ditemukan di $SRC" >&2; exit 1; }
DEST="$BASE/skills/$NAME"
mkdir -p "$BASE/skills"
if [ -e "$DEST" ]; then
  # cadangan di luar folder skills agar tidak terbaca sebagai skill ganda
  BAK="$BASE/skill-backups/$NAME-$(date +%Y%m%d-%H%M%S)-$$"
  mkdir -p "$BASE/skill-backups"
  mv "$DEST" "$BAK"
  echo "Versi lama dicadangkan ke $BAK"
fi
cp -R "$SRC" "$DEST"
echo "Terpasang di $DEST"
