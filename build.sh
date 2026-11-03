#!/usr/bin/env bash
# Local build script for WellOS ISO
set -e

if [[ $EUID -ne 0 ]]; then
   echo "❌ Script ini harus dijalankan dengan sudo / root:"
   echo "   sudo ./build.sh"
   exit 1
fi

echo "=========================================="
echo "         WELLOS ISO BUILDER               "
echo "=========================================="

WORK_DIR="/tmp/wellos-work"
OUT_DIR="./out"

mkdir -p "$WORK_DIR" "$OUT_DIR"

echo "==> Membersihkan direktori kerja lama..."
rm -rf "$WORK_DIR"/*

echo "==> Memulai pembuatan ISO WellOS..."
mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" .

echo "==> Menghitung Checksum SHA256..."
cd "$OUT_DIR"
sha256sum *.iso > sha256sum.txt

echo "=========================================="
echo "✔ Pembuatan ISO WellOS Selesai!"
echo "  Lokasi ISO: $OUT_DIR/"
echo "=========================================="
