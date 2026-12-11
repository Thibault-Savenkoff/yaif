# Builds yaif.exe and yaif_wic.dll from source on Windows, then installs them: the Windows build.sh.
# Needs Lisaac (https://lisaac.org, 0.7) and its gcc (w64devkit: gcc, g++, windres) on the PATH.
# The other DLLs (libheif, aom, LibRaw, x265...) come from the latest release's zip, which install.ps1
# downloads and checks as usual; only yaif.exe and yaif_wic.dll are swapped for the ones built here.
# Run through build.bat; its arguments go to install.ps1 (none: it asks M = me only / A = all users).
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
Set-Location $root
foreach ($c in 'lisaac', 'gcc', 'g++', 'windres') {
    if (-not (Get-Command $c -ErrorAction SilentlyContinue)) { throw "build.bat: '$c' not found. Install Lisaac 0.7 (https://lisaac.org) with its gcc and put both on the PATH." }
}
function Run { & $args[0] $args[1..($args.Count - 1)]; if ($LASTEXITCODE) { throw "build.bat: $($args[0]) failed (exit $LASTEXITCODE)" } }

$out = Join-Path $PSScriptRoot 'out'
New-Item -ItemType Directory "$out", "$PSScriptRoot\sys" -Force | Out-Null
# yaif.c's POSIX #includes resolve to these empty files; yaif_win.h supplies what they would have.
foreach ($h in 'sys\ioctl.h', 'sys\mman.h', 'sys\wait.h', 'dlfcn.h') { if (-not (Test-Path "$PSScriptRoot\$h")) { New-Item "$PSScriptRoot\$h" | Out-Null } }
# yaif.rc's version: "2.0.0-beta.5" and 2,0,0,5 (the pre-release number last, 0 for a final release).
$v = [regex]::Match((Get-Content yaif.li -Raw), '- version:String := "([^"]+)"').Groups[1].Value
$m = [regex]::Match($v, '^(\d+)\.(\d+)\.(\d+)(?:\D+(\d+))?')
$n = if ($m.Groups[4].Success) { $m.Groups[4].Value } else { '0' }
"#define YAIF_V `"$v`"`n#define YAIF_V4 $($m.Groups[1].Value),$($m.Groups[2].Value),$($m.Groups[3].Value),$n`n" | Set-Content "$PSScriptRoot\yaif_version.h" -Encoding Ascii

Write-Host "==> Compiling yaif $v (lisaac yaif.li -boost -partial, then gcc)"
Run lisaac yaif.li -boost -partial
Run windres win/yaif.rc -o "$out/yaif_rc.o"
Run gcc -Iwin -include yaif_win.h yaif.c "$out/yaif_rc.o" -O2 -flarge-source-files -w -static -s -lm -lpthread -o "$out/yaif.exe"

Write-Host "==> Compiling yaif_wic.dll (Explorer thumbnails)"
Run gcc -std=c99 -O2 -c libyaif/yaifdec.c -o "$out/yaifdec.o"
Run windres -DYAIF_DLL -Iwin win/yaif.rc -o "$out/wic_rc.o"
Run g++ -std=c++17 -O2 -shared -Ilibyaif plugins/wic/yaif_wic.cpp "$out/yaifdec.o" "$out/wic_rc.o" plugins/wic/yaif_wic.def -s `
    -o "$out/yaif_wic.dll" -static -static-libgcc -static-libstdc++ -lole32 -lwindowscodecs -lshell32 -luuid
Run "$out\yaif.exe" --version

Write-Host "==> Installing"
# Windows PowerShell 5.1 reads a script without a BOM as ANSI (accents garbled): run a copy that has one.
Set-Content "$out\install.ps1" (Get-Content "$root\install.ps1" -Raw -Encoding UTF8) -Encoding UTF8
$a = @(if ($args.Count) { $args } else { '-Ask' })   # @(): an if would hand back the string alone, splatted char by char
& "$out\install.ps1" @a -Built $out
