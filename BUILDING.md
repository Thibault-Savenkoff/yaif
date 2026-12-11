# Building and testing

You need the [Lisaac Ω](https://lisaac.org) compiler (0.7) and GCC.

```sh
./build.sh          # compiles, then runs install.sh on the result (same options: --no-plugins, --system...)
lisaac yaif.li -boost      # or, just the binary: writes ./yaif (and yaif.c)
```

HEIC/AVIF, WebP and RAW support load their libraries at run time, so `yaif` builds without them and uses them when they are installed:
[libheif](https://github.com/strukturag/libheif), [libavif](https://github.com/AOMediaCodec/libavif) 1.2+ (AVIF with a gain map; without it, the AVIF has no HDR), [libwebp](https://chromium.googlesource.com/webm/libwebp) and [LibRaw](https://www.libraw.org) 0.22.

`release/pack.sh` builds the archive a release publishes (and what `install.sh --from archive.tar.gz` installs
from, for testing one without downloading it); `.github/workflows/release.yml` runs it on a `v2.*` tag.

Windows:
- `build.bat` does what `build.sh` does, on Windows itself, with Lisaac and its gcc (w64devkit) on the `PATH`:
  it compiles `yaif.exe` and the Explorer codec, then installs them with `install.ps1`, which takes the other DLLs
  from the latest release's zip.
- From Linux, `win/build.sh` cross-compiles `yaif.c` to `yaif.exe` with MinGW-w64 (4 cores by default,
  `YAIF_THREADS=n` for more), and `win/dist.sh` packs the setup, the `.msi` and the `.zip`.

The web version is built with [Emscripten](https://emscripten.org): `docs/build.sh` compiles `yaif.c` and LibRaw to `docs/yaif_enc.wasm`.

## Tests

Each test compares YAIF with a reference, byte for byte or pixel for pixel:

```sh
test/all.sh            # every script below and a few more, one OK/FAIL line each (~30 min)
test/check.sh          # lossless round trip of every image, with the size table
test/libyaif.sh        # the C decoder of the plugins against the program
test/js.sh             # the JavaScript decoder against the program
test/replicas.sh       # the multi-core WebAssembly build against the program
test/raw.sh            # RAW: sensor frame, DNG and developed images against LibRaw
test/hdr.sh            # HDR: gain map in JavaScript = program, Ultra HDR JPEG read back by libuhdr, AVIF gain map, clli
test/unit.sh           # unit tests of the Lisaac modules, then corrupt files through `yaif decode`
test/libyaif_unit.sh   # unit tests and fuzzing of libyaifdec, the decoder inside the plugins
test/update.sh         # the update check, against a fake curl and release list (no network)
```

`test/corpus/` holds small synthetic images. The photo tests read your own photos (`test/photos/`, not published).
The tests need `uv` (Pillow, numpy, tifffile), `zlib-devel`, and use `valgrind` and `libasan` when they are installed.

`test/install.sh` and `test/build.sh` cover the installer and the from-source build the same way, entirely
under a throwaway `$HOME` and a local fake release server: not part of `test/all.sh` (they need `curl` and
`python3`, and `test/build.sh` needs Lisaac itself), run them directly.

