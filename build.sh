#!/usr/bin/env bash
# Build the Princess Maker 2 port.
#
#   bash build.sh            native PSP target (default)             -> EBOOT.PBP in the project root
#   bash build.sh all        every target (win and web with the Tab fast-forward debug aid), package PRINCESS_MAKER_2_YYYYMMDD/, then run the PSP build through PSPLINK
#   bash build.sh release    every target without the debug aid, package PRINCESS_MAKER_2_YYYYMMDD/ (no PSPLINK)
#   bash build.sh win        generic target for Windows 10  -> pm2.exe + SDL2.dll in the project root
#   bash build.sh psp        native PSP target              -> EBOOT.PBP in the project root
#   bash build.sh web        browser target (WebAssembly)   -> pm2_web/ (index.html, pm2.js, pm2.wasm): any static web server, e.g. GitHub Pages
#   bash build.sh psplink    PSP only: PRX + EBOOT into PM2_PSP/ for PSPLINK (build and stage, no launch; see tools/psplink/)
#   bash build.sh clean      remove build output
#
# Both results land next to data/, where the game looks for the original files.
#
# win needs cmake, make or ninja, and SDL2 development files:
#   * on Windows, in an MSYS2 "MINGW64" shell (build.bat starts one for you):
#       pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-ninja mingw-w64-x86_64-SDL2
#   * on Linux / macOS, cross-compiling: x86_64-w64-mingw32-gcc plus the SDL2 "mingw" development package from
#     libsdl.org; point SDL2_MINGW_DIR at its x86_64-w64-mingw32 folder.
# psp needs the PSPDEV toolchain (psp-config on PATH).
# web needs cmake, make or ninja, plus a clang that targets WebAssembly (with wasm-ld), a WASI sysroot and wasm-opt. Those are used from
# the system when present; missing ones are installed with the system package manager (apt, dnf, pacman, brew), only those packages.
# No wasi-sdk download, no private folders. No Emscripten, no SDL, no Node.

ROOT="$(cd "$(dirname "$0")" && pwd)"
JOBS="${JOBS:-$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo "${NUMBER_OF_PROCESSORS:-4}")}"
WHAT="${1:-psp}"
STAMP="$(date +%Y%m%d)"
RELEASE="$ROOT/PRINCESS_MAKER_2_$STAMP"       # 26 characters; every release folder name stays under 31
FASTFWD=OFF          # ON for bash build.sh all
built_psp=0; built_win=0; built_web=0

build_psp() {
    echo "== PSP =="
    if ! command -v psp-config >/dev/null 2>&1; then
        echo "psp-config not found: install the PSPDEV toolchain and put it on PATH." >&2
        return 1
    fi
    [ -f "$ROOT/assets/ICON0.png" ] || { echo "assets/ICON0.png missing (XMB icon, packed into EBOOT.PBP)." >&2; return 1; }
    make -C "$ROOT/psp" -j"$JOBS" || return 1
    echo "PSP: $ROOT/EBOOT.PBP"
}

build_win() {
    echo "== Windows (generic SDL2) =="
    command -v cmake >/dev/null 2>&1 || { echo "cmake not found." >&2; return 1; }
    [ -f "$ROOT/assets/pm2port.ico" ] || { echo "assets/pm2port.ico missing (embedded as the exe icon)." >&2; return 1; }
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

    cmake -S "$ROOT" -B "$B" "${gen[@]}" "${extra[@]}" -DPM2_FASTFWD="$FASTFWD" -DCMAKE_BUILD_TYPE=Release || return 1
    cmake --build "$B" -j "$JOBS" || return 1
    cp -f "$B/pm2.exe" "$ROOT/pm2.exe" || return 1
    if [ -f "$dll" ]; then cp -f "$dll" "$ROOT/SDL2.dll"; else echo "note: SDL2.dll not found at $dll; copy it next to pm2.exe." >&2; fi
    echo "Windows: $ROOT/pm2.exe (run it from this folder, next to data/)"
}

# Web toolchain. Only what the build strictly needs: a clang that targets WebAssembly (with wasm-ld), a WASI sysroot (wasi-libc) and
# binaryen's wasm-opt (Asyncify). Each is looked for on the system first (PATH, WASI_SDK, WASI_CC + WASI_SYSROOT, WASM_OPT,
# /usr/share/wasi-sysroot, /opt/wasi-sdk, Homebrew). Whatever is missing is installed with the system package manager (apt, dnf,
# pacman, brew), only those packages, never the whole wasi-sdk, and nothing is put in the project folder or a private cache.

web_probe() {      # web_probe CLANG SYSROOT: can this pair compile and link a WASI program? sets WASI_TARGET (and WASI_LD when wasm-ld is only found versioned)
    local t tmp ok=1 ld="" m
    [ -d "$2" ] || return 1
    tmp="$(mktemp -d)" || return 1
    printf 'int main(void){return 0;}\n' > "$tmp/t.c"
    m="$("$1" -dumpversion 2>/dev/null | cut -d. -f1)"
    command -v wasm-ld >/dev/null 2>&1 || ld="$(command -v "wasm-ld-$m" 2>/dev/null)"      # Debian / Ubuntu: lld installs wasm-ld-<N>
    for t in wasm32-wasip1 wasm32-wasi; do
        if "$1" --target=$t --sysroot="$2" ${ld:+--ld-path="$ld"} -o "$tmp/t.wasm" "$tmp/t.c" >"$tmp/log" 2>&1; then
            WASI_TARGET=$t; WASI_LD="$ld"; ok=0; break
        fi
        cp "$tmp/log" "${WEB_PROBE_LOG:-/dev/null}" 2>/dev/null
    done
    rm -rf "$tmp"
    return $ok
}

web_native_path() { cygpath -m "$1" 2>/dev/null || echo "$1"; }

web_find_compiler() {   # sets WASI_CC WASI_SYSROOT WASI_TARGET from the system; returns 1 when nothing usable is installed
    local sdk sr cc brewp
    brewp="$(brew --prefix 2>/dev/null)"
    for sdk in "$WASI_SDK" "$WASI_SDK_PATH" /opt/wasi-sdk; do      # complete SDK folders: their own clang
        [ -n "$sdk" ] && [ -d "$sdk/share/wasi-sysroot" ] || continue
        for cc in "$sdk/bin/clang" "$sdk/bin/clang.exe"; do
            if [ -x "$cc" ] && web_probe "$cc" "$sdk/share/wasi-sysroot"; then
                WASI_CC="$cc"; WASI_SYSROOT="$sdk/share/wasi-sysroot"; return 0; fi
        done
    done
    for sr in "$WASI_SYSROOT" /usr/share/wasi-sysroot /usr/local/share/wasi-sysroot "$brewp/share/wasi-sysroot" /usr ; do   # /usr: Debian / Ubuntu wasi-libc (/usr/include/wasm32-wasi, /usr/lib/wasm32-wasi)
   # system clang + wasi-libc package
        [ -n "$sr" ] && [ -d "$sr" ] || continue
        for cc in "$WASI_CC" clang "$brewp/opt/llvm/bin/clang"; do
            [ -n "$cc" ] && command -v "$cc" >/dev/null 2>&1 || [ -x "$cc" ] || continue
            if web_probe "$cc" "$sr"; then WASI_CC="$(command -v "$cc" || echo "$cc")"; WASI_SYSROOT="$sr"; return 0; fi
        done
    done
    return 1
}

web_find_wasm_opt() {   # sets WASM_OPT from the system, then from $TOOLS
    local c
    if [ -n "$WASM_OPT" ] && [ -x "$WASM_OPT" ]; then return 0; fi
    c="$(command -v wasm-opt 2>/dev/null)" && [ -n "$c" ] && { WASM_OPT="$c"; return 0; }
    return 1
}

web_pkg_install() {   # web_pkg_install "what" PKG...  runs the package manager itself, interactive: its own output and its own prompt, nothing else
    local sudo=""
    shift
    [ "$(id -u 2>/dev/null)" = 0 ] || { command -v sudo >/dev/null 2>&1 && sudo=sudo; }
    if   command -v apt-get >/dev/null 2>&1; then $sudo apt-get install --no-install-recommends "$@"
    elif command -v dnf     >/dev/null 2>&1; then $sudo dnf install --setopt=install_weak_deps=False "$@"
    elif command -v pacman  >/dev/null 2>&1; then
        case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) pacman -S --needed "$@" ;; *) $sudo pacman -S --needed "$@" ;; esac
    elif command -v brew    >/dev/null 2>&1; then brew install "$@"
    else echo "no supported package manager (apt, dnf, pacman, brew): $*" >&2; return 1; fi
}

web_pkgs_for() {      # web_pkgs_for compiler|binaryen -> package names for this system's package manager
    local pm=""
    for pm in apt-get dnf pacman brew; do command -v $pm >/dev/null 2>&1 && break; pm=""; done
    case "$1:$pm" in
    compiler:apt-get) echo "clang lld wasi-libc" ;;
    compiler:dnf)     echo "clang lld wasi-libc compiler-rt" ;;
    compiler:pacman)  case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) echo "" ;; *) echo "clang lld wasi-libc wasi-compiler-rt" ;; esac ;;
    compiler:brew)    echo "llvm lld wasi-libc wasi-runtimes" ;;
    binaryen:pacman)  case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) echo "mingw-w64-x86_64-binaryen" ;; *) echo "binaryen" ;; esac ;;
    binaryen:*)       echo "binaryen" ;;
    esac
}

web_explain_failure() {    # shows the compiler's own error for the first sysroot found
    local sr cc tmp
    for sr in "$WASI_SYSROOT" /usr/share/wasi-sysroot /usr/local/share/wasi-sysroot /usr; do [ -d "$sr" ] && break; sr=""; done
    cc="$(command -v "${WASI_CC:-clang}" 2>/dev/null)"
    echo "web: no working WebAssembly compiler after the install. What clang says:" >&2
    if [ -z "$sr" ]; then echo "  no WASI sysroot found (looked in /usr/share/wasi-sysroot, /usr/local/share/wasi-sysroot)" >&2; return; fi
    if [ -z "$cc" ]; then echo "  clang not found" >&2; return; fi
    tmp="$(mktemp -d)"; printf 'int main(void){return 0;}\n' > "$tmp/t.c"
    "$cc" --target=wasm32-wasi --sysroot="$sr" -o "$tmp/t.wasm" "$tmp/t.c" 2>&1 | sed 's/^/  /' >&2
    rm -rf "$tmp"
}

web_deps() {       # finds or installs what the web build needs; exports the WASI_* variables read by cmake/wasi.cmake, and WASM_OPT
    local p m
    if ! web_find_compiler; then
        p="$(web_pkgs_for compiler)"
        [ -n "$p" ] || { echo "web: no package for a WebAssembly C compiler on this system; install clang, lld and a wasi sysroot yourself (or set WASI_SDK)." >&2; return 1; }
        web_pkg_install "a WebAssembly C compiler and WASI library" $p || return 1
        hash -r
        if ! web_find_compiler && command -v apt-get >/dev/null 2>&1 && command -v clang >/dev/null 2>&1; then
            # Debian / Ubuntu: the wasm32 runtime must match clang's major version (the unversioned libclang-rt-dev-wasm32 can be an older one)
            m="$(clang -dumpversion | cut -d. -f1)"
            web_pkg_install "the wasm32 compiler runtime for clang $m" "libclang-rt-$m-dev-wasm32" || return 1
            hash -r
        fi
        web_find_compiler || { web_explain_failure; return 1; }
    fi
    if ! web_find_wasm_opt; then
        p="$(web_pkgs_for binaryen)"
        [ -n "$p" ] || { echo "web: install binaryen (wasm-opt) yourself or set WASM_OPT." >&2; return 1; }
        web_pkg_install "wasm-opt" $p || return 1
        hash -r; web_find_wasm_opt || { echo "web: wasm-opt still not found after the install." >&2; return 1; }
    fi
    local ar rl
    ar="$(dirname "$WASI_CC")/llvm-ar"; [ -x "$ar" ] || ar="$(command -v llvm-ar 2>/dev/null || command -v ar)"
    rl="$(dirname "$WASI_CC")/llvm-ranlib"; [ -x "$rl" ] || rl="$(command -v llvm-ranlib 2>/dev/null || command -v ranlib)"
    export WASI_CC="$(web_native_path "$WASI_CC")" WASI_SYSROOT="$(web_native_path "$WASI_SYSROOT")" WASI_TARGET WASI_LD
    export WASI_AR="$(web_native_path "$ar")" WASI_RANLIB="$(web_native_path "$rl")" WASM_OPT
    echo "web: compiler $WASI_CC ($WASI_TARGET), sysroot $WASI_SYSROOT, wasm-opt $WASM_OPT"
}

build_web() {
    echo "== Web (WebAssembly) =="
    command -v cmake >/dev/null 2>&1 || { echo "cmake not found." >&2; return 1; }
    web_deps || return 1
    local B="$ROOT/build/web" O="$ROOT/pm2_web" gen=()
    if command -v ninja >/dev/null 2>&1; then gen=(-G Ninja)
    else case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) gen=(-G "MinGW Makefiles") ;; esac; fi
    cmake -S "$ROOT" -B "$B" "${gen[@]}" -DCMAKE_TOOLCHAIN_FILE="$ROOT/cmake/wasi.cmake" -DPM2_WEB=ON -DPM2_FASTFWD="$FASTFWD" -DCMAKE_BUILD_TYPE=Release || return 1
    cmake --build "$B" -j "$JOBS" || return 1
    mkdir -p "$O" || return 1
    # the game's loops block; wasm-opt --asyncify makes them suspendable at js_yield() (web/pm2.js resumes them)
    "$WASM_OPT" "$B/pm2.wasm" -all -O2 --asyncify --pass-arg=asyncify-imports@env.js_yield -O2 -o "$O/pm2.wasm" || return 1
    cp -f "$ROOT/web/index.html" "$ROOT/web/pm2.js" "$ROOT/web/favicon.png" "$ROOT/web/apple-touch-icon.png" "$O/" || return 1
    mkdir -p "$O/data" && cp -f "$ROOT"/assets/PM2GM.PHD "$ROOT"/assets/PM2GM.PBD "$ROOT"/assets/PM2GM2.PHD "$ROOT"/assets/PM2GM2.PBD "$O/data/" || return 1   # sound banks: the page fetches them, the user only supplies the DOS files
    echo "Web: $O (serve it from any static web server; the page asks for the game files once)"
}

# Release folder PRINCESS_MAKER_2_YYYYMMDD: one subfolder per target built in this run (PM2_PSP_, PM2_WIN_, PM2_WEB_ + YYYYMMDD), each with
# its own README, LICENSE and notices. The PSP and Windows folders also get a data/ folder with the two General MIDI sound banks from assets/
# and a note on where the DOS files go (the web version asks the browser for them instead). Game data is never included, and neither is the PSPLink PRX (that lives in PM2_PSP/,
# which is a separate thing). Older dated release folders are deleted first.
package_release() {
    local t d name
    echo "== Package =="
    rm -rf "$ROOT/PRINCESS_MAKER_2" "$ROOT"/PRINCESS_MAKER_2_[0-9]*
    for t in psp windows web; do
        case "$t" in
            psp)     [ "$built_psp" = 1 ] || continue; name="PM2_PSP_$STAMP" ;;
            windows) [ "$built_win" = 1 ] || continue; name="PM2_WIN_$STAMP" ;;
            web)     [ "$built_web" = 1 ] || continue; name="PM2_WEB_$STAMP" ;;
        esac
        [ "${#name}" -le 31 ] || { echo "release folder name too long: $name" >&2; return 1; }
        d="$RELEASE/$name"; mkdir -p "$d" || return 1
        case "$t" in
            psp)     cp -f "$ROOT/EBOOT.PBP" "$d/" || return 1 ;;
            windows) cp -f "$ROOT/pm2.exe" "$d/" || return 1
                     [ -f "$ROOT/SDL2.dll" ] && cp -f "$ROOT/SDL2.dll" "$d/" ;;
            web)     cp -rf "$ROOT/pm2_web/"* "$d/" || return 1 ;;
        esac
        if [ "$t" != web ]; then
            mkdir -p "$d/data" && cp -f "$ROOT/tools/release/data.txt" "$d/data/DROP_DOS_DATA_HERE.txt" || return 1
            cp -f "$ROOT"/assets/PM2GM.PHD "$ROOT"/assets/PM2GM.PBD "$ROOT"/assets/PM2GM2.PHD "$ROOT"/assets/PM2GM2.PBD "$d/data/" || return 1
        fi
        cp -f "$ROOT/tools/release/$t.md" "$d/README.md" && cp -f "$ROOT/LICENSE" "$ROOT/THIRD_PARTY_NOTICES.md" "$d/" || return 1
    done
    echo "Release: $RELEASE"
}

do_clean() {
    rm -rf "$ROOT/PRINCESS_MAKER_2" "$ROOT"/PRINCESS_MAKER_2_[0-9]* "$ROOT/pm2_web" "$ROOT/build" "$ROOT/pm2.exe" "$ROOT/SDL2.dll" "$ROOT/EBOOT.PBP" "$ROOT/PM2_PSP"
    make -C "$ROOT/psp" clean >/dev/null 2>&1 || true
}

rc=0
case "$WHAT" in
    win)   build_win && built_win=1 || rc=1 ;;
    psp)   build_psp && built_psp=1 || rc=1 ;;
    web)   build_web && built_web=1 || rc=1 ;;
    psplink) "$ROOT/tools/psplink/run.sh" --build-only || rc=1 ;;
    all|release)
        [ "$WHAT" = all ] && FASTFWD=ON
        build_win && built_win=1 || rc=1
        build_psp && built_psp=1 || rc=1
        build_web && built_web=1 || rc=1
        package_release || rc=1
        if [ "$WHAT" = all ] && [ $rc -eq 0 ]; then "$ROOT/tools/psplink/run.sh" || rc=1; fi
        ;;
    clean) do_clean ;;
    *)     echo "usage: $0 [psp|win|web|all|release|psplink|clean]" >&2; rc=2 ;;
esac
exit $rc
