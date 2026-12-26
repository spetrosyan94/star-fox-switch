# What changed on a 4 GB Switch

26 December 2026 · Star Fox v131072 · My Ounce2NX 0.1.7 and 0.1.7.1 builds · Handheld

For the P340 runs below, I used an overclock of **1785 MHz CPU, 921 MHz GPU and 2400 MHz RAM**. These are my test conditions. I haven’t benchmarked stock clocks.

## Where the extra frames come from

| P340 run | Game timing | Generated frames | What I saw |
| --- | --- | --- | --- |
| Meteo Normal, boot 4, frames 4801–5400 | 30.0 FPS average, slowest 30-frame stretch 29.99 FPS | 600 shown for 600 game frames | Roughly 60 output frames per second over 20 seconds. FSR averaged 5.13 ms per call. |
| Corneria Challenge Normal, boot 6, frames 5401–6000 | 33.3 ms per game frame on average | 0 | The memory check skipped generation at 36 MiB free. It needs at least 48 MiB. FSR still ran on all 600 frames. |

**Fichina after resuming (P340, boot 8).** Across frames 30001–31200 I logged 1,200 game frames at 33.3 ms each on average and 1,200 extra frames shown. That’s about 60 output FPS over 40 seconds. The slowest 30-frame stretches in the two windows were 29.94 and 29.99 game FPS. Generation stayed off during the pause. The earlier window included a transition and only 544 extra frames per 600 game frames. I haven’t synchronized the camera footage to the log.

I counted additional frames in the runtime log. The game still updates at about 30 FPS. The Meteo and Corneria runs used different scenes, settings and revisions of the flight detector, so they don’t measure the cost of turning generation on.

## Fixes and dead ends

- **Training, P114.** A 32 MiB allocation failed as the arena appeared. I cut the initial render target reservation from 960×540 to 768×432, keeping the scene at 720×405. I could finally steer in training.
- **FSR, P226.** Trimming a buffer saved 13.9 MiB. Upscaling still took 4.92 ms per call. The saving was in memory.
- **Shadows, P227.** An early attempt to enlarge the atlas failed on a 34 MiB request with 21 MiB left. I later verified a 1536×768 local shadow atlas in P337.
- **Resume, P337.** After changing the streaming allocator selection, I could resume to the map and fly in Meteo. A detector that looked for Corneria’s scenery missed Meteo. I switched to checking for flight activity across scenes in P340. Transitions can still trigger it briefly.

- **Corneria, P340.** Two runs failed to load under memory pressure. At 928×522 with 1536×768 shadows I still hit that limit. The successful boot 6 sample used 896×504 and 1024×512 shadows.

## Changing settings on the console

In my custom Ounce2NX build, open **Star Fox → Graphics**, save the changes and relaunch the game. I verified that the runtime read back all six settings in P324. I used this quality profile in P337.

| Control | Tested setting | Other options |
| --- | --- | --- |
| Resolution ceiling | 928×522 | 896×504 or 832×468 |
| Dynamic resolution floor | 93.75% | 87.5% or Off (100%) |
| Local shadows | 1536×768 | 1024×512 |
| Texture size limit | 512 | 256 tested separately |
| FSR 1 with RCAS sharpening | On | Off |
| Frame generation | On | Off |

To return to the default resolution and shadow sizes, select 896×504 and 1024×512. The 522p ceiling can drop to about 489p with dynamic resolution. The upscaled target is separate from the scene resolution.

## Full frame generation (experimental)

P341 added Off, Gameplay and Full. Gameplay is the default and limits generation to flight. Full also tries to generate frames in cutscenes. I checked 108 settings combinations on my Mac, then tested Full on Switch. I moved to Ounce2NX 0.1.7.1 in P342.

- **Corneria, P342.** FSR ran on all 1,200 frames I sampled in the intro. No extra frames appeared in that stretch. In flight, I logged 600 extra frames for 600 game frames.
- **Fichina, P343.** I fixed an issue that triggered frame generation in the menus before Fichina. The intro and the start of flight shared one 600-frame sample. I counted 569 extra frames, at least 132 of them before flight.
- **Corneria, P344.** Two attempts to load Corneria in Challenge mode failed before frame generation started. The game requested 58 MiB with only 39 MiB and 26 MiB free, respectively.

## Corneria loading in 1.0.0 (P352)

I traced the extra 112 MiB allocation to a camera input texture in P351. In P352, all three Challenge runs on Normal reached the intro. The first two logs showed no attempt to initialize the Navi input texture. In the third run, the patch skipped that step. All three runs completed the 58 MiB request that failed in P344.

I flew into the city in the first run and stopped the other two at the intro. [Release notes and limitations](RELEASE-1.0.0.md)

[Back to mission results](README.md)

## Menu resolution and frame generation in 1.0.2 (P361)

I tested Star Fox v131072 in handheld mode on a 4 GB Switch with the 928×522 preset, a 93.75% dynamic resolution floor, FSR, 1536×768 shadows and a texture limit of 512. I didn’t record clock speeds.

| 3D scene | 1.0.1 control (Corneria) | 1.0.2 (Corneria and Fichina) |
| --- | --- | --- |
| Main menu | 870×489 | 928×522 |
| Pause | 464×261–262 | 696×392 |
| Flight samples | 870×489 | 870×489 |

These are internal scene sizes. The capture stayed at 1280×720. The pause adjustment matches the configured scene dimensions and a half-scale pass. Other scenes with the same pattern could also be affected.

- **Corneria, Challenge, Normal, Full.** In one intro sample I counted 510 extra frames over 600 game frames. On pause I counted zero over 600. After Continue, the game averaged 33.5 ms per frame, with 11 of 600 intervals over 40 ms. FSR ran 600 times and the display showed 600 extra frames.
- **Fichina, Campaign, Easy.** I resumed twice, once with Gameplay and once with Full. With Gameplay I counted 375 FSR passes and 367 extra frames across two sampling windows that included flight. With Full, the engine requested generation for 269 of 292 detected cutscene frames. The gap matches the 24-frame startup threshold. Requests alone don’t confirm display. The flight samples differed in length, so I can’t rank the modes by performance.

Full now checks for 112 MiB free before startup. After initialization it credits up to 16 MiB based on the change in process memory use. I haven’t isolated the effect on input latency or GPU cost.
