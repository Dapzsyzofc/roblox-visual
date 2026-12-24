# Environment

## Komposisi
Selalu susun foreground, midground, background. Kabut atmosfer memisahkan jarak.

## Alam
- Terrain untuk bentuk besar; batu mesh PBR untuk titik dekat kamera.
- Vegetasi: beberapa varian, rotasi dan skala acak, rapat di dekat jalur, sederhana di kejauhan.
- Air dan permukaan basah: Roughness rendah, pantulan skybox. Jangan menjanjikan refleksi objek real-time.
- Tambahkan bukti kehidupan: tali, tangga, jejak, bendera, papan.

## Interior air
Ubin dengan nat, `MaterialVariant`, lampu plafon berirama, cahaya berwarna yang tumpah ke dinding. Harus tetap layak di grafis rendah.

## Kota
- Modul gedung: lantai dasar (toko, papan), lantai tengah (jendela), atap (tangki, unit AC).
- Variasikan tinggi, material (bata, batu, kaca), tipografi papan, dan jendela menyala.
- Jalan: marka kuning/putih, panah, zebra cross, kerb, trotoar, tiang, kabel, noda aspal.
- Tiap distrik punya identitas. Selingi area teduh dan terang (kolong jembatan).
- Keausan lewat tekstur, decal, variasi warna.
- Merek, poster, dan judul pertunjukan harus fiktif.
- Jendela jauh memakai tekstur/emissive, bukan PointLight per jendela.

## Skala
Mulai sekitar 3 stud per meter untuk jalan dan kendaraan. Uji dengan avatar R15 sebelum memperbanyak aset.
