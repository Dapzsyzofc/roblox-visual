# VFX, animasi, kamera

## Struktur fase
| Fase | Durasi awal | Easing |
|---|---|---|
| Anticipation | 0.6-1.2 s | Quad Out |
| Domain shift | 0.8-1.5 s | Quint Out, radial dari karakter |
| Build-up | 3-6 s | Back Out untuk rakitan, stagger |
| Hening | 0.1 s hit-stop atau 1-1.5 s blackout | tahan, audio diturunkan |
| Kompresi lalu impact | 0.3-0.6 s | Exponential In lalu Out |
| Aftermath | 2-3 s | Quart Out |
| Recovery | 0.6-1 s | Sine InOut |

Skill gameplay yang sering dipakai harus jauh lebih pendek daripada cutscene ultimate.

## Resep
- Domain shift: kubah mesh terbalik di-fade, atau tukar Sky saat gelap/flash. Sky tidak bisa di-crossfade.
- Singularitas: bola hitam, ring billboard, cakram mesh berputar, streak searah orbit, Beam/Trail.
- Mekanisme: gigi, busur, jarum dari MeshPart; datang bergiliran, putaran berbeda kecepatan.
- Shatter: retakan menyala sekitar 0.6 s, baru shard (dipecah di Blender) lepas lewat CFrame.
- Ledakan: flare singkat, streak `VelocityParallel`, ring shockwave, awan lembut, debris. Layar putih maksimal sekitar 0.2 s.
- Impact frame: ColorCorrection kontras ekstrem dan Highlight selama 2-4 frame.
- Callback: satu prop bertema jatuh, menancap, lalu larut.

## Animasi dan kamera
Pose kunci jelas: ancang-ancang berlawanan arah, overshoot, settle. Pakai KeyframeMarker untuk memicu VFX dan SFX.
Kamera: wide untuk skala, dekat untuk charge, FOV punch, shake meluruh (tidak terus-menerus).

## Pola Luau (LocalScript; belum diuji di Studio)
```lua
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera

local function tween(obj, t, style, dir, goal)
	local tw = TweenService:Create(obj, TweenInfo.new(t, style, dir), goal)
	tw:Play()
	return tw
end

local function shake(amplitude, duration)
	local start = os.clock()
	local name = "Shake" .. start
	RunService:BindToRenderStep(name, Enum.RenderPriority.Camera.Value + 1, function()
		local k = 1 - (os.clock() - start) / duration
		if k <= 0 then
			RunService:UnbindFromRenderStep(name)
			return
		end
		local a = amplitude * k * k
		local n = os.clock() * 25
		camera.CFrame *= CFrame.Angles(math.noise(n, 0) * a, math.noise(0, n) * a, 0)
	end)
end
```
Kamera default menulis ulang CFrame tiap frame, jadi offset tidak menumpuk. Pada kamera Scriptable, set CFrame dasar setiap frame sebelum shake.

Selalu simpan nilai awal Lighting, FOV, dan CameraType, lalu pulihkan saat selesai, batal, atau karakter mati.
