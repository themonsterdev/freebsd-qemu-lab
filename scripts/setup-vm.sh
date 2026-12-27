#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASE_DIR="$ROOT_DIR/images/base"
WORK_DIR="$ROOT_DIR/images/work"
CLOUD_DIR="$ROOT_DIR/config"

DEFAULT_IMG_NAME="FreeBSD-14.4-RELEASE-amd64-BASIC-CLOUDINIT-ufs.qcow2"
ARG_INPUT="${1:-}"
CUSTOM_URL=""

mkdir -p "$BASE_DIR" "$WORK_DIR" "$CLOUD_DIR" "$ROOT_DIR/logs"

if [[ "$ARG_INPUT" =~ ^https?:// ]]; then
  CUSTOM_URL="$ARG_INPUT"
  BASENAME_FILE="$(basename "${ARG_INPUT%%\?*}")"
  if [[ "$BASENAME_FILE" == *.xz ]]; then
    IMG_XZ="$BASENAME_FILE"
    IMG_NAME="${BASENAME_FILE%.xz}"
  else
    IMG_NAME="$BASENAME_FILE"
    IMG_XZ="${IMG_NAME}.xz"
  fi
elif [ -n "$ARG_INPUT" ]; then
  if [[ "$ARG_INPUT" == *.xz ]]; then
    IMG_XZ="$(basename "$ARG_INPUT")"
    IMG_NAME="${IMG_XZ%.xz}"
  else
    IMG_NAME="$(basename "$ARG_INPUT")"
    IMG_XZ="${IMG_NAME}.xz"
  fi
else
  IMG_NAME="$DEFAULT_IMG_NAME"
  IMG_XZ="${IMG_NAME}.xz"
fi

# Tente d'extraire la release (ex. 14.4-RELEASE) depuis le nom du fichier
if [[ "$IMG_NAME" =~ FreeBSD-([0-9]+\.[0-9]+-[A-Z0-9]+)- ]]; then
  RELEASE_TAG="${BASH_REMATCH[1]}"
else
  RELEASE_TAG="14.4-RELEASE"
fi

PRIMARY_URL="${CUSTOM_URL:-https://download.freebsd.org/releases/VM-IMAGES/${RELEASE_TAG}/amd64/Latest/${IMG_XZ}}"
ARCHIVE_URL="${CUSTOM_URL:-http://ftp-archive.freebsd.org/pub/FreeBSD-Archive/old-releases/VM-IMAGES/${RELEASE_TAG}/amd64/Latest/${IMG_XZ}}"

# Si un fichier local existe déjà ailleurs, on peut le copier vers BASE_DIR
if [ ! -f "$BASE_DIR/$IMG_NAME" ] && [ -f "$ARG_INPUT" ] && [[ "$ARG_INPUT" != *.xz ]]; then
  cp "$ARG_INPUT" "$BASE_DIR/$IMG_NAME"
elif [ ! -f "$BASE_DIR/$IMG_NAME" ] && [ -f "$ARG_INPUT" ] && [[ "$ARG_INPUT" == *.xz ]]; then
  cp "$ARG_INPUT" "$BASE_DIR/$IMG_XZ"
fi

if [ ! -f "$BASE_DIR/$IMG_NAME" ]; then
  if [ ! -f "$BASE_DIR/$IMG_XZ" ]; then
    echo "Téléchargement de $IMG_XZ depuis ${CUSTOM_URL:-$PRIMARY_URL}..."
    if [ -n "$CUSTOM_URL" ]; then
      curl -fSL -o "$BASE_DIR/$IMG_XZ" "$CUSTOM_URL"
    else
      curl -fSL -o "$BASE_DIR/$IMG_XZ" "$PRIMARY_URL" || curl -fSL -o "$BASE_DIR/$IMG_XZ" "$ARCHIVE_URL"
    fi
  fi
  echo "Décompression de $IMG_XZ..."
  xz -d "$BASE_DIR/$IMG_XZ"
fi

if [ ! -f "$CLOUD_DIR/user-data" ] || [ ! -f "$CLOUD_DIR/meta-data" ]; then
  echo "Erreur : placez user-data et meta-data dans $CLOUD_DIR avant de lancer setup-vm.sh."
  exit 1
fi

mkisofs -output "$WORK_DIR/seed.iso" -volid cidata -joliet -rock "$CLOUD_DIR/user-data" "$CLOUD_DIR/meta-data"
cp "$BASE_DIR/$IMG_NAME" "$WORK_DIR/freebsd.qcow2"
echo "Environnement prêt dans $WORK_DIR avec $IMG_NAME"
