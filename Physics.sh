#!/usr/bin/env bash
set -e
TARGET_DIR="${1:-.}"
mkdir -p "${TARGET_DIR}/src/physics"

cat > "${TARGET_DIR}/src/physics/camera_physics.hpp" <<EOF
#pragma once
struct Camera3D {
    float posX, posY, posZ;
    float targetX, targetY, targetZ;
    float fov;
};
struct AABB { float minX, minY, minZ, maxX, maxY, maxZ; };
bool CheckAABBCollision(const AABB& a, const AABB& b);
EOF

cat > "${TARGET_DIR}/src/physics/camera_physics.cpp" <<EOF
#include "camera_physics.hpp"
bool CheckAABBCollision(const AABB& a, const AABB& b) {
    return (a.minX <= b.maxX && a.maxX >= b.minX) &&
           (a.minY <= b.maxY && a.maxY >= b.minY) &&
           (a.minZ <= b.maxZ && a.maxZ >= b.minZ);
}
EOF
echo "[+] Camera & Physics C++ files generated in ${TARGET_DIR}/src/physics/"
