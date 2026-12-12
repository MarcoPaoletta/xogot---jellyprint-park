# Recorded performance

Xogot 4.8 on the project Mac. Mobile renderer, 2× MSAA, 1920 × 1080 viewport, fixed aspect and a 60 fps cap. A ScreenCaptureKit stream recorded only the Jellyprint Park editor window with the embedded game. The output file was 1920 × 1080 H.264. Window capture includes the editor chrome and scales the embedded preview. The game itself rendered at 1920 × 1080 as verified by viewport readback. The capture requested 60 Hz. Delivered video samples and game frames have separate cadences.

The runtime probe collects monotonic microseconds between successive process frames. Percentiles index sorted samples at floor(p × n). FPS is total frames divided by total elapsed time. Timings include input, camera movement and reward writes. The longer run also includes the menus, four park changes and all five reveals. No screenshot readback during timed runs. A player cannot rotate the camera freely in this game.

|Recording|Frames|FPS|Median ms|p95 ms|p99 ms|Max ms|Over 20 ms|Over 50 ms|
|---|---|---|---|---|---|---|---|---|
|Fox before|901.0|59.783|16.676|17.047|18.532|30.331|6.0|0.0|
|Fox after|898.0|59.586|16.679|17.178|21.829|36.402|12.0|0.0|
|Whole route after|7922.0|58.971|16.675|17.309|23.852|969.067|125.0|2.0|
|Whole route repeat|7482.0|55.753|16.702|29.224|34.166|55.634|837.0|8.0|
|Final shadow pass|7504.0|55.954|16.813|29.542|35.434|58.607|1909.0|8.0|

The two Fox checks use the same first 42 actions on the 10 × 10 board. Grouping static props by mesh and material and lowering the tessellation of small foliage reduced the end sample from 2,835 to 1,025 draws and from 1,229,790 to 585,018 primitives. The second short sample had a higher p99. Draw submission improved, but the short samples do not establish better frame pacing. The goal of an uninterrupted 16.67 ms cadence was not met.

[Probe output](evidence/checks.md) includes the measurement windows in UTC. The screen recordings are local QA material excluded from Git.

## Screen capture log
~~~
Start 2026-12-12 00:18:06 +0000
End 2026-12-12 00:18:34 +0000 samples 811
Start 2026-12-12 00:19:46 +0000
End 2026-12-12 00:20:14 +0000 samples 805
Start 2026-12-12 00:22:33 +0000
End 2026-12-12 00:25:12 +0000 samples 4350
Start 2026-12-12 00:25:50 +0000
End 2026-12-12 00:28:28 +0000 samples 4622
Start 2026-12-12 00:29:30 +0000
End 2026-12-12 00:32:05 +0000 samples 4539
Start 2026-12-12 00:32:26 +0000
End 2026-12-12 00:33:20 +0000 samples 1571
[STREAM]
codec_name=h264
width=1920
height=1080
duration=157.705000
nb_frames=4350
[/STREAM]
[STREAM]
codec_name=h264
width=1920
height=1080
duration=157.355000
nb_frames=4622
[/STREAM]
[STREAM]
codec_name=h264
width=1920
height=1080
duration=153.848333
nb_frames=4540
[/STREAM]
~~~

## Interpretation

The Mac reported Apple A18 Pro and battery power. The 969 ms outlier did not recur on the two timed replays. Its cause remains unknown. The repeat showed slower intervals during Heart and Fox. A single directional shadow map and fewer shadow casters cut the sampled title frame to 470 calls and 349,590 primitives. The final recorded route still had eight intervals over 50 ms. Its average was 55.95 fps and the p99 was 35.43 ms. The final full window recording contained 4,540 frames over 153.85 seconds, about 29.5 captured frames per second. This is distinct from the game's measured process rate.

Four additional 23-action Fox samples compared 2× MSAA, FXAA, FXAA without shadows and no AA, in that order. They averaged 58.07, 58.56, 57.63 and 58.19 fps. No sample held a flat cadence. Restored 2× MSAA and shadows. The last capture in the log is that comparison. The three stream metadata blocks are the full controller recordings in chronological order.
