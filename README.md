![Star Fox on Switch 1 — Corneria, Meteo and Fichina](assets/banner.png)

# Star Fox on the original Switch

I cleared **Corneria** and **Meteo** on a 4 GB Switch and took the Arwing into **Fichina**. I’m adapting [traumzip’s Ounce2NX](https://github.com/traumzip/Ounce2NX) for the Switch 2 version of Star Fox.

| Mission | What I tested |
| --- | --- |
| Corneria | Cleared the mission. In a separate Challenge run I measured about 30 FPS without generated frames. |
| Meteo | Cleared Easy with 124 hits. On Normal, I measured 30 game FPS plus 30 generated frames per second over 20 seconds. |
| Fichina | Flew and hit a target on Easy. After resuming, I logged 1,200 game frames and 1,200 extra frames in about 40 seconds. I haven’t confirmed a full clear. |

[**Read the test notes**](TESTS.md) · [Earlier Corneria footage](https://www.youtube.com/shorts/GLGyj8Ir8OU) · [NX Pilot](https://github.com/spetrosyan94/nx-pilot)

| Meteo · Mission report | Fichina · Handheld |
| --- | --- |
| ![Meteo, 124 hits on Easy](assets/meteo.jpg) | ![Playing Fichina with Joy-Con](assets/fichina.jpg) |

## What I changed

I added graphics controls to my Switch build of Ounce2NX. I can set a **928×522** ceiling, adjust local shadows and switch FSR and frame generation independently. The game reads the settings at launch.

**Full frame generation is experimental.** I saw extra frames in the Fichina intro, but parts of the Corneria intro ran without them. I recommend **Gameplay** for now.

## Version 1.0.0

[Download the source patch and checksums](https://github.com/spetrosyan94/star-fox-switch/releases/tag/1.0.0) · [Read the release notes and plans](RELEASE-1.0.0.md)

I fixed a Corneria loading failure by skipping an unused 112 MiB camera allocation. The patch targets Star Fox v131072 and Ounce2NX v0.1.7.1. You need your own game data and shader packs. The archive includes build instructions. This repository contains no game files or playable build.

[YouTube](https://www.youtube.com/channel/UCedwhebR-IMMd2aiYN-Iqrg) · [GBAtemp](https://gbatemp.net/members/solidhard1.829716/)

If you’d like to help cover the AI tools I use for development and testing, you can [support the port on Boosty](https://boosty.to/solidhard1).
