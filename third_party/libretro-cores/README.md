# The game cores' source

The Apple TV build bundles these libretro cores (as frameworks in
`tvos/Frameworks/Cores/`), built from the upstream commits below by
`tvos/scripts/cores/build_cores.sh` (and, for iPhone and iPad,
`ios/game_host/build_cores.sh`, which pins the same commits). Each tarball
here is that commit's complete source tree, submodules included, unmodified.
The one change the build makes, a `-DHAVE_LOCALE` line added to mGBA's
`Makefile.libretro` for its tvOS target, is applied by the build script.

| Core | Licence | Upstream | Commit | Source |
|---|---|---|---|---|
| fceumm | GPL-2.0-or-later | https://github.com/libretro/libretro-fceumm.git | `0d610d9a6401697157f693a5407adf450a0e52fb` | `fceumm-0d610d9a6401.tar.gz` |
| mgba | MPL-2.0 | https://github.com/libretro/mgba.git | `6dce57eef127dc4cc292644f38196e0e7c58590c` | `mgba-6dce57eef127.tar.gz` |
| pcsx_rearmed | GPL-2.0-or-later | https://github.com/libretro/pcsx_rearmed.git | `050981b6eeb715f142854f57c68086f62921f027` | `pcsx_rearmed-050981b6eeb7.tar.gz` |

`SHA256SUMS` lists each tarball's SHA-256 (`shasum -a 256 -c SHA256SUMS`).
Each tarball is reproducible: run `build_cores.sh` to fetch the same commit,
or check it out with git and compare the files. Each core's licence text is
in its own tarball, and in `assets/licenses/cores/`.
