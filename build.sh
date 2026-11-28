#!/usr/bin/env bash
# Build the Princess Maker 2 port.
#
#   ./build.sh            both targets (default)
#   ./build.sh win        generic target for Windows 10  -> pm2.exe + SDL2.dll in the project root
#   ./build.sh psp        native PSP target              -> EBOOT.PBP in the project root
#   ./build.sh psplink    PSP only: PRX + EBOOT into PM2_PSP/ for PSPLINK (build and stage, no launch; see tools/psplink/)
#   ./build.sh clean      remove build output
#
# Both results land next to data/, where the game looks for the original files.
#
# win needs cmake, make or ninja, and SDL2 development files:
#   * on Windows, in an MSYS2 "MINGW64" shell (build.bat starts one for you):
#       pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-ninja mingw-w64-x86_64-SDL2
#   * on Linux / macOS, cross-compiling: x86_64-w64-mingw32-gcc plus the SDL2 "mingw" development package from
#     libsdl.org; point SDL2_MINGW_DIR at its x86_64-w64-mingw32 folder.
# psp needs the PSPDEV toolchain (psp-config on PATH).

ROOT="$(cd "$(dirname "$0")" && pwd)"
JOBS="${JOBS:-$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo "${NUMBER_OF_PROCESSORS:-4}")}"
WHAT="${1:-all}"

build_psp() {
    echo "== PSP =="
    if ! command -v psp-config >/dev/null 2>&1; then
        echo "psp-config not found: install the PSPDEV toolchain and put it on PATH." >&2
        return 1
    fi
    make -C "$ROOT/psp" -j"$JOBS" || return 1
    echo "PSP: $ROOT/EBOOT.PBP"
}

build_win() {
    echo "== Windows (generic SDL2) =="
    command -v cmake >/dev/null 2>&1 || { echo "cmake not found." >&2; return 1; }
    local B="$ROOT/build/win" gen=() extra=() dll=""
    local sys; sys="$(uname -s)"
    if command -v ninja >/dev/null 2>&1; then gen=(-G Ninja); fi

    case "$sys" in
    MINGW*|MSYS*|CYGWIN*)
        if [ ${#gen[@]} -eq 0 ]; then gen=(-G "MinGW Makefiles"); fi
        dll="${MINGW_PREFIX:-/mingw64}/bin/SDL2.dll"
        ;;
    *)
        command -v x86_64-w64-mingw32-gcc >/dev/null 2>&1 || {
            echo "x86_64-w64-mingw32-gcc not found (install MinGW-w64)." >&2; return 1; }
        extra+=(-DCMAKE_TOOLCHAIN_FILE="$ROOT/cmake/mingw-w64-x86_64.cmake")
        SDL2_MINGW_DIR="${SDL2_MINGW_DIR:-/mnt/c/SDL2/x86_64-w64-mingw32}"     # fallback when not set
        extra+=(-DCMAKE_PREFIX_PATH="$SDL2_MINGW_DIR")
        dll="$SDL2_MINGW_DIR/bin/SDL2.dll"
        ;;
    esac

    cmake -S "$ROOT" -B "$B" "${gen[@]}" "${extra[@]}" -DCMAKE_BUILD_TYPE=Release || return 1
    cmake --build "$B" -j "$JOBS" || return 1
    cp -f "$B/pm2.exe" "$ROOT/pm2.exe" || return 1
    if [ -f "$dll" ]; then cp -f "$dll" "$ROOT/SDL2.dll"; else echo "note: SDL2.dll not found at $dll; copy it next to pm2.exe." >&2; fi
    echo "Windows: $ROOT/pm2.exe (run it from this folder, next to data/)"
}

do_clean() {
    rm -rf "$ROOT/build" "$ROOT/pm2.exe" "$ROOT/SDL2.dll" "$ROOT/EBOOT.PBP" "$ROOT/PM2_PSP"
    make -C "$ROOT/psp" clean >/dev/null 2>&1 || true
}

rc=0
case "$WHAT" in
    win)   build_win || rc=1 ;;
    psp)   build_psp || rc=1 ;;
    psplink) "$ROOT/tools/psplink/run.sh" --build-only || rc=1 ;;
    all)   build_win || rc=1; build_psp || rc=1 ;;
    clean) do_clean ;;
    *)     echo "usage: $0 [all|win|psp|psplink|clean]" >&2; rc=2 ;;
esac
exit $rc
