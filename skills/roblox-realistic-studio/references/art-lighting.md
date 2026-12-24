# Art direction dan lighting

## Aturan warna
- Satu warna dasar, satu aksen, warna kontras disimpan untuk klimaks.
- Map: saturasi rendah-sedang. VFX boleh jenuh hanya pada area kecil dan durasi pendek.
- Lampu kota realistis: papan menyala kecil, punya fungsi, dikelilingi permukaan gelap. Bukan cyber city.
- Hindari palet ungu-magenta-biru jenuh pada map.

## Pengaturan dasar
- `Lighting.LightingStyle = Realistic` dan `PrioritizeLightingQuality` aktif. Atur di Properties (pengganti `Technology` yang usang); jangan bergantung pada script.
- `GlobalShadows` aktif. `EnvironmentDiffuseScale` dan `EnvironmentSpecularScale` mendekati 1.
- Arah matahari di skybox harus cocok dengan bayangan.

## Preset (titik awal, wajib di-tuning)
| Suasana | ClockTime | Brightness | Atmosphere Density/Haze | Bloom Int/Size/Thr | CC Contrast/Sat |
|---|---|---|---|---|---|
| Golden hour | 17.3 | 2.5 | 0.32/1.8 | 0.35/24/1.6 | 0.08/-0.05 |
| Kota mendung | 13 | 1.5 | 0.35/2 | 0.2/20/1.8 | 0.05/-0.15 |
| Kota cerah sore | 16 | 2.8 | 0.28/1.2 | 0.25/20/1.7 | 0.12/-0.08 |
| Kota malam | 0 | 0.6 | 0.32/1 | 0.35/18/1.3 | 0.08/-0.1 |
| Malam ekspedisi | 0 | 0.3 | 0.3/1 | 0.3/20/1.5 | 0.1/-0.2 |
| Domain kosmik | 0 | 0.5 | 0.15/0 | 0.6/32/1.3 | 0.15/-0.05 |
| Domain mekanikal | 0 | 0.8 | 0.3/1.5 | 0.5/24/1.4 | 0.18/-0.05 |

TintColor: golden (255,244,230), kosmik (235,238,255), mekanikal (255,232,205), ekspedisi (220,230,255).
SunRays hanya siang/sore (0.06, spread 0.6). DepthOfField halus (Far 0.08) untuk golden hour, mati saat gameplay cepat.
