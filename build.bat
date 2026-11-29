@echo off
rem Windows front end for build.sh: runs it inside MSYS2's MINGW64 shell.
rem   build.bat          build.bat win          build.bat web          build.bat clean
rem One-time setup: install MSYS2 (https://www.msys2.org), then in a MSYS2 MINGW64 shell run
rem   pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-ninja mingw-w64-x86_64-SDL2
rem The PSP target needs the PSPDEV toolchain, which is not available this way; build it from WSL or Linux.
setlocal
if "%MSYS2_ROOT%"=="" set MSYS2_ROOT=C:\msys64
if not exist "%MSYS2_ROOT%\usr\bin\bash.exe" (
    echo MSYS2 not found at %MSYS2_ROOT%. Install it or set MSYS2_ROOT.
    exit /b 1
)
set MSYSTEM=MINGW64
set CHERE_INVOKING=1
set TARGET=%1
if "%TARGET%"=="" set TARGET=win
"%MSYS2_ROOT%\usr\bin\bash.exe" -lc "cd \"$(cygpath -u '%~dp0')\" && ./build.sh %TARGET%"
exit /b %ERRORLEVEL%
