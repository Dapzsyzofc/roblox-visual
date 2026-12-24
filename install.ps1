# Pakai: .\install.ps1   atau   .\install.ps1 -Project C:\path\proyek
param([string]$Project)
$ErrorActionPreference = "Stop"
$name = "roblox-realistic-studio"
$src = Join-Path $PSScriptRoot "skills\$name"
if ($Project) {
    if (-not (Test-Path $Project -PathType Container)) { throw "Folder proyek tidak ditemukan: $Project" }
    $base = Join-Path $Project ".claude"
} else {
    $base = Join-Path $HOME ".claude"
}
if (-not (Test-Path (Join-Path $src "SKILL.md"))) { throw "SKILL.md tidak ditemukan di $src" }
$skills = Join-Path $base "skills"
$dest = Join-Path $skills $name
New-Item -ItemType Directory -Force $skills | Out-Null
if (Test-Path $dest) {
    $backups = Join-Path $base "skill-backups"
    New-Item -ItemType Directory -Force $backups | Out-Null
    $bak = Join-Path $backups ("$name-" + (Get-Date -Format "yyyyMMdd-HHmmss-fff"))
    Move-Item $dest $bak
    Write-Host "Versi lama dicadangkan ke $bak"
}
Copy-Item -Recurse $src $dest
Write-Host "Terpasang di $dest"
