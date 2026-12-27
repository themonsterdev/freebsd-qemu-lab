#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASE_DIR="$ROOT_DIR/images/base"
WORK_DIR="$ROOT_DIR/images/work"
CLOUD_DIR="$ROOT_DIR/config"
DEFAULT_IMG_NAME="FreeBSD-14.4-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2"

ARG_IMG="${1:-}"

if [ -z "$ARG_IMG" ]; then
  SRC_IMG="$BASE_DIR/$DEFAULT_IMG_NAME"
elif [ -f "$ARG_IMG" ]; then
  SRC_IMG="$ARG_IMG"
elif [ -f "$BASE_DIR/$ARG_IMG" ]; then
  SRC_IMG="$BASE_DIR/$ARG_IMG"
else
  echo "Erreur : fichier image introuvable : '$ARG_IMG' (vérifié en chemin direct et dans $BASE_DIR/)."
  exit 1
fi

mkdir -p "$WORK_DIR"
cp "$SRC_IMG" "$WORK_DIR/freebsd.qcow2"

if [ -f "$CLOUD_DIR/user-data" ] && [ -f "$CLOUD_DIR/meta-data" ]; then
  mkisofs -output "$WORK_DIR/seed.iso" -volid cidata -joliet -rock "$CLOUD_DIR/user-data" "$CLOUD_DIR/meta-data"
fi

echo "VM réinitialisée proprement depuis $SRC_IMG -> $WORK_DIR/freebsd.qcow2"
