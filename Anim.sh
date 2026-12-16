#!/usr/bin/env bash
set -e
TARGET_DIR="${1:-.}"
mkdir -p "${TARGET_DIR}/src/anim"

cat > "${TARGET_DIR}/src/anim/animator.hpp" <<EOF
#pragma once
#include <string>

struct AnimationClip {
    std::string name;
    int startFrame;
    int endFrame;
    float fps;
    bool loop;
};

void UpdateAnimation(AnimationClip& clip, float deltaTime);
EOF

cat > "${TARGET_DIR}/src/anim/animator.cpp" <<EOF
#include "animator.hpp"

void UpdateAnimation(AnimationClip& clip, float deltaTime) {
    // Advance keyframe timer for PS3 RSX mesh state
    (void)clip;
    (void)deltaTime;
}
EOF
echo "[+] Animation C++ sources generated in ${TARGET_DIR}/src/anim/"Anim
