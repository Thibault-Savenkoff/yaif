# Image viewers

`plugins/` makes `.yaif` files open in desktop viewers and show thumbnails. The plugins decode with
[`libyaif/`](../libyaif/yaifdec.h), a small C decoder without dependencies (same pixels as `yaif`, on every core).
`install.sh` builds and installs whichever of these your system has the tools for (see [Install](../README.md#install)).
The table is for building from source without it, or for troubleshooting one plugin. From the repository root, first install the file
type (all desktops):

```sh
cp plugins/mime/yaif.xml ~/.local/share/mime/packages/ && update-mime-database ~/.local/share/mime
```

| Viewers | Plugin | Install |
| --- | --- | --- |
| KDE: Gwenview, Okular, Krita, any Qt 6 app | `plugins/qt` | `cmake -S plugins/qt -B build-qt && cmake --build build-qt && sudo cmake --install build-qt` |
| KDE: Dolphin thumbnails (KDE's image thumbnailer has a fixed list of types, so `.yaif` needs its own) | `plugins/kde` | `plugins/qt` installed, then `cmake -S plugins/kde -B build-kde && cmake --build build-kde && sudo cmake --install build-kde` (needs `kf6-kio-devel`) |
| GNOME: Loupe, Nautilus thumbnails (glycin) | `plugins/glycin` | `cargo build --release --manifest-path plugins/glycin/Cargo.toml`, then the two lines below |
| GTK apps using gdk-pixbuf: Eye of GNOME, GIMP, older apps | `plugins/gdk-pixbuf` | `make -C plugins/gdk-pixbuf && sudo make -C plugins/gdk-pixbuf install` |
| Windows: Explorer thumbnails and preview, Paint, XnView MP (WIC) | `plugins/wic` | the `-setup.exe` from `win/dist.sh` (MinGW, NSIS), or `regsvr32 yaif_wic.dll` as administrator |

glycin loader, for your user:

```sh
mkdir -p ~/.local/share/glycin-loaders/2+/conf.d
printf '[loader:image/x-yaif]\nExec=%s\n' "$PWD/plugins/glycin/target/release/glycin-yaif" > ~/.local/share/glycin-loaders/2+/conf.d/glycin-yaif.conf
```

Animations play in Qt and glycin (gdk-pixbuf shows the first frame). RAW files show their embedded thumbnail.
Build needs: `qt6-qtbase-devel`, `kf6-kio-devel`, `gdk-pixbuf2-devel`, Rust 1.92 (Fedora package names).

What a codec cannot reach:

- **Windows Photos** and the **iOS Photos** app take no third-party codec, whatever the format: `.yaif` opens
  in Windows Photo Viewer instead (set by the installer), which is sharp only at 100 % scaling and shows the
  frames of an animation as pages rather than playing them. A YAIF viewer is the way out, and is not written yet.
- **IrfanView** has no public plugin API; whether it reads WIC codecs is untested. XnView MP does.
- KDE's own image thumbnailer carries a fixed list of MIME types, hence `plugins/kde`.

