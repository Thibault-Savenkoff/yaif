# YAIF thumbnails in the Finder (macOS)

`install.sh` offers this on macOS. `build.sh` builds a small host app and a Quick Look thumbnail extension
(`swiftc` and `clang` only, no Xcode project, ad-hoc signed) into `~/Applications` and registers it;
`build.sh --uninstall` removes it. Tested on a real Mac (Apple Silicon): Finder shows the thumbnails.

If no thumbnail appears: System Settings > General > Login Items & Extensions > Quick Look.

Check the decoding without Quick Look (`selftest.swift`, from this folder):

```sh
clang -c ../../libyaif/yaifdec.c -o /tmp/y.o
swiftc -parse-as-library -import-objc-header bridge.h Thumb.swift selftest.swift /tmp/y.o \
  -framework QuickLookThumbnailing -framework CoreImage -framework AppKit -o /tmp/selftest
/tmp/selftest a.yaif out.png
```
