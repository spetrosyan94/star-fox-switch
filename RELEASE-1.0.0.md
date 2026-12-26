# Star Fox on Switch 1 · 1.0.0

This is my Star Fox source patch for [Ounce2NX v0.1.7.1](https://github.com/traumzip/Ounce2NX/releases/tag/v0.1.7.1). It targets game update v131072 on a 4 GB Switch. The download includes the patch, a game profile, build instructions and licenses. You need your own game data.

## Changes

- Choose a scene resolution, dynamic resolution floor, local shadow quality, texture size, FSR and frame generation in the settings app.
- Gameplay frame generation follows the flight HUD across missions. I tested the detector in Corneria, Meteo and Fichina during development.
- I fixed one cause of error `0x10801` while loading Corneria. The game could allocate 112 MiB for a camera input texture even with the camera disabled. The patch skips that allocation.

## What I tested

I ran P352 three times on my 4 GB Switch in Challenge mode on Normal, with a 928×522 ceiling and a 1536×768 local shadow map. Corneria reached the intro all three times. The third log confirmed the camera callback ran and the patch skipped the allocation. All three runs allocated the required 58 MiB. I stopped two runs at the intro.

In the flight test, I scored two hits, paused and resumed, and flew into the city. Over 600 game frames, the average frame time was 33.3 ms, with four frames over 40 ms. FSR ran on all 600 frames and the display showed 600 additional generated frames. The game itself ran at about 30 FPS in that sample.

Other missions may have different memory requirements.

## Installation and updates

Apply the patch to a separate checkout of Ounce2NX v0.1.7.1. Follow the included README to build the runtime and settings app. Back up your previous build. Keep the same title ID when updating. Restore the previous runtime, settings app and profile together to roll back.

## Settings and limitations

The defaults are 896×504, a 93.75% dynamic resolution floor, a 1024×512 local shadow map, texture size 512, FSR on and Gameplay frame generation. Full is experimental. Some cutscenes run without extra frames. Camera input is disabled.

I tested with existing shader packs and two local shader fixes. The packs are not included. I haven't checked every route or a fresh shader build.

## What I want to improve next

- Make the main menu and pause screen backgrounds sharper.
- Match water colors more closely to the Switch 2 version.
- Improve frame pacing in cutscenes with Full frame generation enabled.

Thanks to traumzip and the Ounce2NX and limitlessNX contributors.
