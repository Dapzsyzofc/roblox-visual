---
name: roblox-realistic-studio
description: Panduan membuat map realistis, kendaraan 3D dunia nyata, dan VFX/animasi skill sinematik di Roblox Studio (Luau) dengan gaya grounded anti-neon. Gunakan setiap kali pengguna meminta map, kota, alam, lighting, mobil/bus/truk, domain expansion, ultimate, ledakan, shatter, impact frame, camera cutscene, atau ingin hasil Roblox yang tidak terlihat murahan, walau tidak menyebut kata "realistis".
---

# Roblox Realistic Studio

## Prinsip inti
1. Grounded: warna nyaman di mata, kontras dari cahaya dan bayangan, bukan dari saturasi.
2. Bentuk dulu, efek belakangan. Bloom tidak bisa menyelamatkan siluet lemah.
3. Satu titik fokus per momen.
4. Hanya janjikan yang bisa dibuat di Roblox. Roblox tidak punya shader kustom.
5. Jujur soal aset: Luau bisa menyusun Part, lighting, partikel, dan logika, tetapi mesh mobil atau gedung detail harus dibuat di Blender (atau aset berlisensi). Jangan menyamarkan kotak Part sebagai mobil realistis.

## Alur kerja
1. Tentukan jenis tugas, lalu baca referensi yang cocok:

| Tugas | Baca |
|---|---|
| Warna, lighting, atmosfer | references/art-lighting.md |
| Map alam, interior, kota | references/environment.md |
| Sedan, coupe, SUV, van, bus, truk | references/vehicles.md |
| Skill, domain, cutscene, animasi, kamera | references/vfx-cinematic.md |
| Performa dan pemeriksaan akhir (selalu) | references/performance-qa.md |
| Asal aturan (video referensi) | references/video-findings.md |

2. Tanyakan hanya yang benar-benar menentukan: target perangkat (HP/PC), suasana, dan aset yang sudah dimiliki. Jika tidak disebut, asumsikan HP ikut didukung dan nyatakan asumsinya.
3. Sebelum menulis kode, beri rencana singkat: hierarki Explorer, daftar aset (dibuat script vs diimpor), dan timeline untuk VFX.
4. Tulis Luau modular. VFX, kamera, dan lighting di client; damage dan validasi di server.
5. Jalankan checklist di performance-qa.md, lalu sebutkan apa yang belum diuji di Studio.

## Format jawaban
- Sebut lokasi tiap script (mis. StarterPlayerScripts, ReplicatedStorage, ServerScriptService) dan jenisnya.
- Parameter berupa angka konkret, ditandai sebagai titik awal untuk tuning.
- Aset ID tidak boleh dikarang. Pakai placeholder yang jelas, mis. `rbxassetid://0 -- ISI`.
