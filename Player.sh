#!/usr/bin/env bash
set -e
TARGET_DIR="${1:-.}"
mkdir -p "${TARGET_DIR}/src/player" "${TARGET_DIR}/PKG/USRDIR/models"

cat > "${TARGET_DIR}/src/player/player.hpp" <<EOF
#pragma once
struct PlayerState {
    float x, y, z;
    float yaw;
    float speed;
};
void InitPlayer(PlayerState& p);
void UpdatePlayerInput(PlayerState& p, float dt);
EOF

cat > "${TARGET_DIR}/src/player/player.cpp" <<EOF
#include "player.hpp"
void InitPlayer(PlayerState& p) { p = {0.0f, 0.0f, 0.0f, 0.0f, 5.0f}; }
void UpdatePlayerInput(PlayerState& p, float dt) { (void)p; (void)dt; }
EOF

echo "[*] Downloading starter CC0/MIT player 3D mesh..."
curl -fsSL "https://raw.githubusercontent.com/alecjacobson/common-3d-test-models/master/data/cube.obj" \
     -o "${TARGET_DIR}/PKG/USRDIR/models/player_starter.obj" || echo "[!] Offline mode: skipped model download."

echo "[+] Player scripts and starter 3D model ready!"
