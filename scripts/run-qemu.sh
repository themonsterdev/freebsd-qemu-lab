#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORK_DIR="$ROOT_DIR/images/work"
LOG_DIR="$ROOT_DIR/logs"

mkdir -p "$LOG_DIR"

exec qemu-system-x86_64                                         \
  -cpu EPYC                                                     \
  -m 2G                                                         \
  -smp 16                                                       \
  -drive "file=$WORK_DIR/freebsd.qcow2,format=qcow2,if=virtio"  \
  -netdev user,id=net0,hostfwd=tcp::2225-:22                    \
  -device virtio-net-pci,netdev=net0                            \
  -nographic                                                    \
  -no-reboot                                                    \
  -cdrom "$WORK_DIR/seed.iso"                                   \
  -chardev "file,id=dbg,path=$LOG_DIR/serial.log"               \
  -device "isa-debugcon,iobase=0x402,chardev=dbg"               \
  -virtfs local,path=./shared,mount_tag=hostshare,security_model=none
