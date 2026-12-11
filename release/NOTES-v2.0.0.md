# YAIF v2.0.0

**First stable release.** YAIF ("Yet Another Image Format") is an image format and a toolbox around it:
lossless and lossy codecs written from scratch in [Lisaac Ω](https://lisaac.org), camera RAW, HDR and
all the metadata kept in one `.yaif` file, plus `yaif convert` to and from the usual formats.

It is **not** a JPEG XL or AVIF replacement: browsers and phones do not read it natively. On 24 Kodak
images, lossless beats JPEG XL (`-e 7`) by 3–12 % and WebP by 10–25 %; lossy is about 15–20 % larger
than AVIF at equal quality.

**v1 (NOVA) files are not compatible**; v1 stays on the `v1` branch. Files written by v2.0.0-beta.7
and later open in this release.

## Highlights

- Lossless and wavelet lossy codecs, adaptive mode, animation, alpha, 16-bit, palettes.
- Camera RAW (LibRaw): sensor data kept losslessly, DNG output, a 1536 px preview for viewers.
- HDR: Ultra HDR JPEG, AVIF and HEIC gain maps (HEIC through a patched libheif), lossless 4:4:4 HEIC.
- `yaif convert` to PNG, JPEG, WebP, AVIF, HEIC, TIFF; EXIF, ICC and XMP carried across.
- Viewers: Windows Explorer and Photo Viewer, KDE (Dolphin), GNOME (Nautilus), Qt and gdk-pixbuf apps,
  macOS Finder thumbnails.
- The CLI and the install scripts in 19 languages (Arabic is left out for now), the Windows setup in 20.
- A web page that converts in the browser and installs as an offline app.

## Install

Linux (x86_64 and arm64) and macOS (universal):

```sh
curl -fsSL https://raw.githubusercontent.com/Thibault-Savenkoff/yaif/main/install.sh | bash
```

Windows (64-bit), your account only, no administrator:

```powershell
irm https://raw.githubusercontent.com/Thibault-Savenkoff/yaif/main/install.ps1 | iex
```

or the `-setup.exe`, the `.msi` for deployment tools, or the `.zip`. Details in the
[README](https://github.com/Thibault-Savenkoff/yaif#install) and the
[manual](https://github.com/Thibault-Savenkoff/yaif/blob/main/MANUAL.md).

**Verify a download** against `SHA256SUMS`: `sha256sum -c SHA256SUMS --ignore-missing`.

## Known limits

- The Windows installers are **not code-signed**: SmartScreen shows "unknown publisher", and Defender
  may report `Trojan:Win32/Wacatac.C!ml`, a machine-learning false positive on unsigned NSIS installers.
  `install.ps1` avoids both.
- **Windows Photos** and the **iOS Photos** app accept no third-party codec: use Windows Photo Viewer.
  Photos also does not show lossless 4:4:4 HEIC (`-m lossy` for it).
- **macOS Preview** has no `.yaif` support; Finder shows thumbnails.
- A RAW's viewer preview comes from LibRaw's half-size development: a little softer than a full one.
- Lossy at low quality can leave soft halos near edges; the default quality is unaffected.
- No Windows on ARM build (the x64 one runs emulated, without Explorer thumbnails).

## Reporting

Please open an issue with the file, the command, and `yaif info file.yaif`.
