Twenty-first beta: **a sharper preview for camera RAW, build.bat, French reviewed**.

Still a **beta**: `.yaif` files written by this build are not guaranteed to be readable by v2.0.0
final, and **v1 and v2 files are not compatible** either way.

## What changed

- **Camera RAW: viewers now show a 1536 px picture** instead of a blurry 512 px thumbnail (Windows
  Photo Viewer, Qt and GTK apps cannot develop a RAW, so the embedded preview is all they have). It
  costs about 0.4 % of the file (+93 KB on a 27 MB CR3); other images are unchanged. RAW thumbnails in
  Explorer and Dolphin take about 1 s instead of 0.2 s. Older files keep their 512 px preview.
- **`build.bat` (Windows)**: builds YAIF from source with Lisaac and its gcc, then installs it (the
  Windows counterpart of `build.sh`); the other DLLs come from the latest release.
- **Install scripts**: compile jobs follow the cores and the free memory (libyaif-heif built with
  only 2 jobs before); the French texts were proofread.
- **Windows Photos app**: it does not display lossless HEIC (4:4:4), while Photo Viewer and the iPhone
  do; documented in the manual (`-m lossy` for such a viewer).
- Everything in [beta.20](https://github.com/Thibault-Savenkoff/yaif/releases/tag/v2.0.0-beta.20)
  still applies. Files from earlier betas, and this one, open as before.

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
