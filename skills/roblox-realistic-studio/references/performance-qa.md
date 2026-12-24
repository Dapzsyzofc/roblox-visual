# Performa dan QA

## Performa
- Server: validasi dan damage. Client: VFX, kamera, lighting.
- Object pooling; `Emit()` untuk burst; `workspace:BulkMoveTo` untuk banyak Part.
- StreamingEnabled, instancing mesh dan SurfaceAppearance, RenderFidelity Automatic.
- Interior detail hanya untuk mobil yang dikendarai; mobil parkir di-anchor.
- Sediakan tier kualitas dan opsi mengurangi flash/shake.

## Checklist sebelum menyerahkan
- [ ] Satu titik fokus per fase; ada jeda sebelum klimaks
- [ ] Foreground, midground, background
- [ ] Tidak ada Neon di bidang besar
- [ ] Tidak ada tween linear untuk ledakan, kamera, rakitan
- [ ] Partikel bervariasi ukuran, lifetime, kecepatan
- [ ] Karakter tetap terbaca
- [ ] Ada aftermath dan recovery
- [ ] State dipulihkan, koneksi dan instance dibersihkan
- [ ] Layak di grafis rendah dan HP
- [ ] Merek fiktif, asset ID tidak dikarang
- [ ] Bagian yang belum diuji disebutkan
