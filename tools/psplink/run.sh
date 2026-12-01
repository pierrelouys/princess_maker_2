#!/usr/bin/env bash
# Build the PSP target of Princess Maker 2 as a PSPLINK-loadable PRX (and a plain-link EBOOT from the same
# objects), stage everything in PM2_PSP/ (host0:/), launch it through PSPLINK and follow pm2_log.txt.
#
#   tools/psplink/run.sh               build, stage, launch, follow log
#   tools/psplink/run.sh --build-only  build and stage only
#   PSPDEV=/path/to/pspdev JOBS=4 PSPLINK_PORT=10000 USBHOSTFS_SUDO=auto
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
ROOT="$(cd -- "$SCRIPT_DIR/../.." && pwd -P)"
MODE="${1:---push}"
PORT="${PSPLINK_PORT:-10000}"
JOBS="${JOBS:-$(nproc 2>/dev/null || getconf _NPROCESSORS_ONLN 2>/dev/null || echo 1)}"
HOST_DIR="${PSPLINK_HOST_DIR:-$ROOT/PM2_PSP}"
DATA_SRC="$ROOT/data"
APP_PRX="PM2PORT.prx"
APP_ELF="PM2PORT.elf"
APP_LOG="$HOST_DIR/pm2_log.txt"

say()  { printf '\033[1;34m[psplink]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[warn]\033[0m %s\n' "$*" >&2; }
die()  { printf '\033[1;31m[error]\033[0m %s\n' "$*" >&2; exit 1; }

# WSL2 USB/IP helper. Keep attach-psp-wsl.ps1 alongside this script.
# shellcheck source=tools/psplink/wsl-usb.sh
source "$SCRIPT_DIR/wsl-usb.sh"

case "$MODE" in
  --run|--push|--build-only) ;;
  *) die "Usage: $0 [--run|--push|--build-only]" ;;
esac
[[ "$PORT" =~ ^[0-9]{1,5}$ ]] && (( PORT >= 1 && PORT <= 65535 )) || die "Invalid PSPLINK_PORT: $PORT"
[[ "$JOBS" =~ ^[1-9][0-9]*$ ]] || die "Invalid JOBS: $JOBS"

# Resolve PSPDEV without requiring a shell profile edit.
if [[ -z "${PSPDEV:-}" ]]; then
  for candidate in "${HOME:-}/pspdev" "/home/${USER:-}/pspdev" "/usr/local/pspdev" "/opt/pspdev"; do
    if [[ -n "$candidate" && -x "$candidate/bin/psp-gcc" ]]; then
      PSPDEV="$candidate"
      break
    fi
  done
fi
if [[ -z "${PSPDEV:-}" ]]; then
  PSP_TOOL="$(command -v psp-gcc || command -v psp-config || true)"
  if [[ -n "$PSP_TOOL" ]]; then
    PSPDEV="$(cd -- "$(dirname -- "$PSP_TOOL")/.." && pwd -P)"
  fi
fi
if [[ -n "${PSPDEV:-}" && -d "$PSPDEV" ]]; then
  PSPDEV="$(cd -- "$PSPDEV" && pwd -P)"
  export PSPDEV
  export PATH="$PSPDEV/bin:$PATH"
else
  die "Could not find PSPDEV. Set PSPDEV or install it under ~/pspdev, /usr/local/pspdev, or /opt/pspdev."
fi

for tool in make psp-gcc psp-config psp-prxgen psp-fixup-imports; do
  command -v "$tool" >/dev/null 2>&1 || die "$tool not found. Check PSPDEV=$PSPDEV and PATH."
done

[[ -d "$DATA_SRC" ]] || die "Game files not found: $DATA_SRC (the original DOS files go in data/)"

# PSP target only. One set of objects, two links: the PRX for PSPLINK (PSPSDK PRX linker script) and a plain-link
# ELF packed into EBOOT.PBP. Only the link step differs (BUILD_PRX); compiler flags are the same.
say "Compiling PSP objects (-j$JOBS)"
make -C "$ROOT/psp" -j"$JOBS" objs
say "Linking PRX"
make -C "$ROOT/psp" -j"$JOBS" BUILD_PRX=1 TARGET=PM2PORT EXTRA_TARGETS= PM2PORT.prx
say "Linking plain ELF and packing EBOOT.PBP"
make -C "$ROOT/psp" -j"$JOBS" BUILD_PRX=0 TARGET=PM2PORT_PLAIN EXTRA_TARGETS= PSP_EBOOT=EBOOT_PLAIN.PBP EBOOT_PLAIN.PBP
BUILT_ELF="$ROOT/psp/PM2PORT.elf"
BUILT_PRX="$ROOT/psp/PM2PORT.prx"
BUILT_EBOOT="$ROOT/psp/EBOOT_PLAIN.PBP"
for f in "$BUILT_ELF" "$BUILT_PRX" "$BUILT_EBOOT"; do [[ -s "$f" ]] || die "Not produced: $f"; done

# host0:/ is the usbhostfs working directory. The game looks for data/ next to the module (cwd), so the layout is
#   PM2_PSP/PM2PORT.prx  PM2PORT.elf  EBOOT.PBP  README.md  data/  (pm2_log.txt appears here when it runs)
mkdir -p "$HOST_DIR/data"
for f in "$DATA_SRC"/*; do
  case "$(basename "$f")" in   # installers, VB runtime and icons are not read by the port
    DOSINST.EXE|PM2WINST.EXE|README.EXE|VBRUN300.DLL|*.ICO|PM2.PIF|ICON0.png|pm2port.ico|icon_original.png) continue ;;
  esac
  cp -f "$f" "$HOST_DIR/data/"
done
cp -f "$BUILT_PRX" "$HOST_DIR/$APP_PRX"
cp -f "$BUILT_ELF" "$HOST_DIR/$APP_ELF"   # unstripped, for PSPLink/GDB symbols
cp -f "$BUILT_EBOOT" "$HOST_DIR/EBOOT.PBP"
cp -f "$SCRIPT_DIR/PM2_PSP_README.md" "$HOST_DIR/README.md"

say "Staged host0:/ files in $HOST_DIR"
ls -lh "$HOST_DIR/$APP_PRX" "$HOST_DIR/$APP_ELF" "$HOST_DIR/EBOOT.PBP"
if [[ "$MODE" == "--build-only" ]]; then
  say "Build-only requested; staged output is $HOST_DIR"
  exit 0
fi

USBHOSTFS="$(command -v usbhostfs_pc || true)"
PSPSH="$(command -v pspsh || true)"
[[ -n "$USBHOSTFS" ]] || die "usbhostfs_pc not found in PSPDEV/bin or PATH."
[[ -n "$PSPSH" ]] || die "pspsh not found in PSPDEV/bin or PATH."
command -v timeout >/dev/null 2>&1 || die "timeout command not found."
command -v tail >/dev/null 2>&1 || die "tail command not found."

if is_wsl; then ensure_wsl_psp_attached; fi

# Resolve the PSP's USBFS node so sudo is requested only when the current
# user cannot open that exact device. This also works for usbipd's WSL device.
psp_usb_device_node() {
  local sysfs_root="${PSP_USB_SYSFS_ROOT:-/sys/bus/usb/devices}"
  local device_root="${PSP_USB_DEVICE_ROOT:-/dev/bus/usb}"
  local dev vendor product busnum devnum node
  [[ -d "$sysfs_root" ]] || return 1
  for dev in "$sysfs_root"/*; do
    [[ -r "$dev/idVendor" && -r "$dev/idProduct" ]] || continue
    vendor="$(tr '[:upper:]' '[:lower:]' < "$dev/idVendor" | tr -d '[:space:]')"
    product="$(tr '[:upper:]' '[:lower:]' < "$dev/idProduct" | tr -d '[:space:]')"
    [[ "$vendor:$product" == "054c:01c9" ]] || continue
    busnum="$(cat "$dev/busnum" 2>/dev/null || true)"
    devnum="$(cat "$dev/devnum" 2>/dev/null || true)"
    [[ "$busnum" =~ ^[0-9]+$ && "$devnum" =~ ^[0-9]+$ ]] || continue
    node="$(printf '%s/%03d/%03d' "$device_root" "$((10#$busnum))" "$((10#$devnum))")"
    [[ -e "$node" ]] && { printf '%s\n' "$node"; return 0; }
  done
  return 1
}

choose_usbhostfs_privilege() {
  local node=""
  USBHOSTFS_SUDO_ARGS=()

  if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
    say "Already running as root; usbhostfs_pc does not need sudo."
    return 0
  fi

  case "${USBHOSTFS_SUDO:-auto}" in
    auto)
      node="$(psp_usb_device_node || true)"
      [[ -n "$node" ]] || die "PSP USB device 054c:01c9 is not visible in Linux USBFS; cannot start usbhostfs_pc."
      if [[ -r "$node" && -w "$node" ]]; then
        say "PSP USB node $node is accessible; no sudo needed."
        return 0
      fi
      say "PSP USB node $node is not accessible to this user; requesting sudo for usbhostfs_pc."
      ;;
    1|yes|true)
      say "USBHOSTFS_SUDO forces sudo for usbhostfs_pc."
      ;;
    0|no|false)
      say "USBHOSTFS_SUDO disables sudo; using current USB permissions."
      return 0
      ;;
    *)
      die "USBHOSTFS_SUDO must be auto, 0, or 1."
      ;;
  esac

  command -v sudo >/dev/null 2>&1 || die "sudo is required for USB access. Install the udev rule with $SCRIPT_DIR/install-udev-rule.sh or run as root."
  sudo -v
  USBHOSTFS_SUDO_ARGS=(sudo)
}

psp_usb_device_node >/dev/null || die "PSP Type-B USB interface 054c:01c9 is not visible to Linux. On WSL, check usbipd attach; otherwise reconnect the PSP in PSPLINK USB mode."
choose_usbhostfs_privilege

HOSTFS_LOG="$HOST_DIR/usbhostfs.log"
touch "$APP_LOG"
: > "$APP_LOG"

say "Starting usbhostfs_pc on port $PORT (host0:/ = $HOST_DIR)"
( cd "$HOST_DIR" && exec "${USBHOSTFS_SUDO_ARGS[@]}" "$USBHOSTFS" -v -b "$PORT" ) >"$HOSTFS_LOG" 2>&1 &
HOSTFS_PID=$!
LOG_TAIL_PID=""
cleanup() {
  if [[ -n "$LOG_TAIL_PID" ]]; then
    kill "$LOG_TAIL_PID" 2>/dev/null || true
    wait "$LOG_TAIL_PID" 2>/dev/null || true
  fi
  kill "$HOSTFS_PID" 2>/dev/null || true
  wait "$HOSTFS_PID" 2>/dev/null || true
}
trap cleanup EXIT INT TERM

say "Waiting for PSPLINK; start PSPLINK on the PSP and connect USB."
CONNECTED=0
for _ in $(seq 1 60); do
  if ! kill -0 "$HOSTFS_PID" 2>/dev/null; then
    cat "$HOSTFS_LOG" >&2 || true
    die "usbhostfs_pc exited before PSPLINK connected."
  fi
  if timeout 3 "$PSPSH" -p "$PORT" -e "modlist" >/dev/null 2>&1; then
    CONNECTED=1
    break
  fi
  sleep 1
done
[[ "$CONNECTED" == 1 ]] || {
  cat "$HOSTFS_LOG" >&2 || true
  die "PSPLINK did not answer on port $PORT. Check USB passthrough and the PSPLINK app."
}

say "Loading PM2 through PSPLINK: host0:/$APP_PRX"
"$PSPSH" -p "$PORT" -e "cd host0:/" >/dev/null 2>&1 || true   # the game finds data/ relative to cwd
LOAD_OUTPUT="$("$PSPSH" -p "$PORT" -e "ldstart host0:/$APP_PRX" 2>&1 || true)"
printf '%s\n' "$LOAD_OUTPUT"
if grep -qiE '(^|[^[:alpha:]])(error|fail(ed|ure)?)([^[:alpha:]]|$)' <<<"$LOAD_OUTPUT"; then
  "$PSPSH" -p "$PORT" -e "modlist" 2>&1 || true
  die "PSPLINK reported a module load failure. See the output above."
fi

say "PM2 launch requested. Its diagnostics are host0:/pm2_log.txt."
say "Game files are at host0:/data/; the unstripped ELF is beside the PRX."
say "Following pm2_log.txt. Keep this terminal open while PM2 uses host0:/"
tail -n +1 -F "$APP_LOG" &
LOG_TAIL_PID=$!
while kill -0 "$HOSTFS_PID" 2>/dev/null; do sleep 1; done
