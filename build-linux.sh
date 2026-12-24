#!/usr/bin/env bash
set -e

echo "========================================================"
echo "  Mandeep Glass & Ply POS — Building Linux .DEB & .RPM"
echo "========================================================"

if ! command -v node >/dev/null 2>&1; then
  echo "[ERROR] Node.js is not installed. Please install Node.js 20 LTS first."
  exit 1
fi

if ! command -v rpmbuild >/dev/null 2>&1; then
  echo "[INFO] 'rpmbuild' not found. Installing 'rpm' package (may ask for sudo password)..."
  if command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y rpm
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y rpm-build
  fi
fi

echo "[1/2] Installing dependencies..."
npm install

echo "[2/2] Building .deb and .rpm packages..."
npm run dist:linux

echo "========================================================"
echo "  DONE! Installers are inside the ./dist folder:"
ls -lh dist/*.deb dist/*.rpm 2>/dev/null || true
echo "========================================================"
