Nineteenth beta: **lossless HEIC works everywhere, and JPEG output is as accurate as libjpeg's**.

Still a **beta**: `.yaif` files written by this build are not guaranteed to be readable by v2.0.0
final, and **v1 and v2 files are not compatible** either way.

## What changed

- **Lossless HEIC (`-m lossless`) is now really lossless on every system.** Where the system's HEVC
  encoder is kvazaar (Debian, Ubuntu, and the Windows build), which has no 4:4:4 mode, the file came
  out with wrong colours. libyaif-heif, the libheif copy `install.sh` builds, now includes the x265
  encoder and writes these files in 4:4:4, read back pixel for pixel; iPhone Photos and Windows Photos
  open them. Lossy HEIC and HDR gain maps keep using kvazaar (3x faster at the same quality).
- **HEIC can be written without any system libheif encoder**: libyaif-heif writes it alone (a Mac
  without Homebrew's libheif, an Ubuntu libheif without its encoder plugin).
- **JPEG output**: colours were rounded after the colour transform instead of before, so flat areas
  came back 1-2 levels off (a pure blue 241 became 243). JPEGs now match libjpeg's accuracy.
- An error message from libheif could be printed after its memory was freed (garbled text).
- **First install of this version rebuilds libyaif-heif** (a few minutes, x265 added).
- **Licence: the Windows package as a whole is now GPL 3**, because x265 (GPL 2 or later) is linked
  with libheif (LGPL 3). yaif's own code stays MIT; the licence texts are in the package.
- Built with the Lisaac 0.7 compiler republished on 2026-12-10 (same output, checked byte for byte).
- The web page's screenshot example now shows the current page.
- Files from earlier betas, and this one, open as before.

## Install

Linux (x86_64 and arm64) and macOS (universal):

```sh
curl -fsSL https://raw.githubusercontent.com/Thibault-Savenkoff/yaif/v2/install.sh | bash
```

`--system` installs into `/usr/local`, `--no-plugins` skips the viewers, `-y` skips every prompt.
From a downloaded archive, no network: unpack it and run `./install.sh` inside, or
`install.sh --from yaif-<version>-<os>-<arch>.tar.gz`. To remove everything it installed, and
nothing else:

```sh
bash ~/.local/share/yaif/install.sh --uninstall     # add --system or --prefix DIR if you installed with it
```

Windows (64-bit): the `-setup.exe`, or the `.msi` for deployment tools, or the `.zip` for no
installer at all, or `install.ps1` for your account only.

**Verify a download** against `SHA256SUMS` (attached, and listed below):

```sh
sha256sum -c SHA256SUMS --ignore-missing
```

Browser: [the web page](https://thibault-savenkoff.github.io/yaif/) still runs v1 until v2 reaches
`main`.

## Known limits

- The Windows installers are **not code-signed**, so SmartScreen shows "unknown publisher", and
  Defender may report `Trojan:Win32/Wacatac.C!ml` — a machine-learning false positive on unsigned
  NSIS installers. Each new build is judged afresh.
- **Windows Photos** and the **iOS Photos** app accept no third-party codec: `.yaif` opens in
  Windows Photo Viewer instead, and shows blank in Photos.
- **macOS Preview** has no `.yaif` support (no ImageIO plugin); Finder shows thumbnails.
- No Windows on ARM build yet.

## Reporting

Please open an issue with the file, the command, and `yaif info file.yaif`.
