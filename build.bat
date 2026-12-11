@echo off
rem Builds YAIF from source on Windows and installs it (the build.sh of Windows): see win\build.ps1.
rem Needs Lisaac 0.7 and its gcc on the PATH; the other DLLs come from the latest release.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0win\build.ps1" %*
rem Started by a double-click, the window would close before its output can be read.
pause
