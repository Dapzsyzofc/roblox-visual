# Kendaraan

## Dimensi awal (stud, P x L x T; perkiraan pada 3 stud/m)
| Jenis | Ukuran |
|---|---|
| Sedan | 14 x 5.5 x 4.4 |
| Coupe sport | 13.5 x 5.7 x 4.1 |
| SUV | 14.5 x 6 x 5.4 |
| Van | 15 x 6 x 6 |
| Bus kota | 36 x 7.6 x 9.5 |
| Truk boks | 24 x 7.5 x 10 |

Bus dan truk belum punya video referensi; minta foto sebelum mengejar detail.

## Pipeline mesh
1. Blockout dari tampak samping, depan, atas. Kunci siluet, wheelbase, overhang.
2. Pisahkan bodi, pintu, kaca, roda, ban, rem, lampu, interior.
3. Maksimal 20.000 triangle per mesh; target awal 30-60 ribu total per mobil.
4. Origin roda tepat di poros.

## Material
| Bagian | Pendekatan |
|---|---|
| Cat | SurfaceAppearance, Roughness rendah, normal halus (tidak ada clearcoat sejati) |
| Krom | Metalness 1, Roughness sangat rendah |
| Ban | Roughness tinggi, tapak di NormalMap |
| Kaca | Mesh terpisah, transparansi dan tint ringan |
| Lampu | Reflektor, housing gelap, lensa; Neon hanya strip tipis |

## Detail wajib
Panel gap, spion, gagang, wiper, pelat fiktif, velg dengan cakram dan kaliper, lengkung roda terisi, bayangan kontak. Kokpit: setir, gauge (SurfaceGui), layar, pilar. Kendaraan tua: karat dan cat kusam.

## Fisika
VehicleSeat, SpringConstraint (suspensi), CylindricalConstraint (roda). Mesh visual Massless, CanCollide mati; tabrakan memakai Part sederhana. Atur network owner ke pengemudi, validasi kecepatan di server.

## Kamera berkendara
Chase cam belakang-atas, horizon sekitar sepertiga atas, FOV naik halus mengikuti kecepatan (mis. 70 ke 82), HUD kecil di bawah. Spion lewat ViewportFrame hanya pendekatan dan mahal.

## Merek
Desain atau logo asli tanpa lisensi berisiko dimoderasi. Buat desain realistis bermerek fiktif.
