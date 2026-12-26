# Star Fox on Switch 1 · 1.0.2

I raised the resolution of the 3D scene behind the main menu and pause screen. With the 928×522 preset, the main menu went from 870×489 to 928×522. Pausing now renders the scene at 696×392 instead of about 464×261. Some distant scenery still looks soft.

I also changed how Full frame generation accounts for memory it already uses. Full still leaves gaps in frame generation during cutscenes, so I recommend keeping **Gameplay** enabled.

On my 4 GB Switch, I tested Corneria and resumed Fichina. After I unpaused in Corneria, the game averaged 29.9 game FPS and displayed 600 extra frames over 600 game frames. [Test details](https://github.com/spetrosyan94/star-fox-switch/blob/1.0.2/TESTS.md)

To try these changes, download **Star-Fox-1.0.2-source.zip** and rebuild the runtime using the [README](https://github.com/spetrosyan94/star-fox-switch/blob/1.0.2/README.md). Keep your existing title ID and settings. The archive contains source patches and tests. You need your own game data and matching shader packs.
