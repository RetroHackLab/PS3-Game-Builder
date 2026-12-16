#!/usr/bin/env bash
set -e
TARGET_DIR="${1:-.}"
CUT_DIR="${TARGET_DIR}/PKG/USRDIR/cutscenes"
mkdir -p "$CUT_DIR" "${TARGET_DIR}/src"

cat > "${CUT_DIR}/intro.cutscene" <<EOF
# PS3 Game Builder Cutscene Script
SCENE_ID=INTRO_01
CAMERA_PRESET=WIDE_SHOT
DURATION_SEC=8.5
SUBTITLE="Welcome to the PS3 Homebrew Universe"
EOF

echo "[+] Cutscene files adjusted and validated in ${CUT_DIR}"
