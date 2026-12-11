Twentieth beta: **Windows fixes found while testing beta.19**.

Still a **beta**: `.yaif` files written by this build are not guaranteed to be readable by v2.0.0
final, and **v1 and v2 files are not compatible** either way.

## What changed

- **Windows: lossless HEIC works** (`-m lossless` to `.heic` said "libyaif-heif: no such HEVC encoder"):
  the Windows build of libyaif-heif came out without x265. It is in now, and the build fails if it ever
  goes missing again.
- **Windows setup: a YAIF already installed is replaced**, whether it came from the setup (for all
  users or for one account), the `.zip`/`install.ps1` or the `.msi`. The setup says so first (OK /
  Cancel), uninstalls it, then installs: one YAIF at a time, one PATH entry.
- **`install.bat` / `install.ps1`: the last two lines** ("installed in…", "Uninstall: …") are now in
  your language too.
- Everything in [beta.19](https://github.com/Thibault-Savenkoff/yaif/releases/tag/v2.0.0-beta.19)
  (lossless HEIC everywhere, JPEG accuracy, GPL 3 Windows package) still applies.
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
