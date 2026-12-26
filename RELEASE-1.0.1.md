# Star Fox on Switch 1 · 1.0.1

I moved Star Fox into a separate build. The setup script reads a fixed Ounce2NX v0.1.7.1 commit and applies the patch in a new directory. Your regular checkout and its game profiles stay untouched.

- The packer rejects the wrong game folder, title ID or update.
- Before rewriting code, the runtime checks the Star Fox v131072 update and all seven module IDs.

If 1.0.0 works for you, you can keep playing. To use the new checks, download **Star-Fox-1.0.1-source.zip** and follow the README. Keep your existing Star Fox title ID.

I built the runtime and settings app with devkitA64 using cached shaders. Host tests covered invalid profiles, module IDs, 108 settings combinations and flight detection. My [Switch tests](https://github.com/spetrosyan94/star-fox-switch/blob/1.0.0/TESTS.md) predate this change. I haven’t run 1.0.1 on the console yet.

[Ounce2NX PR #224](https://github.com/traumzip/Ounce2NX/pull/224)
