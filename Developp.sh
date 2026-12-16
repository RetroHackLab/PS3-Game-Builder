#!/usr/bin/env bash
set -e

GREEN="\033[1;32m"
CYAN="\033[1;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

echo -e "${CYAN}=========================================${RESET}"
echo -e "${CYAN}   PS3 Game Builder - Project Setup      ${RESET}"
echo -e "${CYAN}=========================================${RESET}"

read -rp "Enter Project Name (e.g. MyPS3Game): " PROJECT_NAME
PROJECT_NAME=${PROJECT_NAME:-"UntitledPS3Game"}
SAFE_DIR=$(echo "$PROJECT_NAME" | tr ' ' '_' | tr -cd '[:alnum:]_-')

read -rp "Enter Title ID (9 chars, e.g. HOME00001): " TITLE_ID
TITLE_ID=${TITLE_ID:-"HOME00001"}

read -rp "Enter Short Project Description: " PROJECT_DESC
PROJECT_DESC=${PROJECT_DESC:-"Open-source PS3 Homebrew Game"}

echo -e "\n${YELLOW}[*] Creating PKG directory structure for '${SAFE_DIR}'...${RESET}"

mkdir -p "${SAFE_DIR}/PKG/USRDIR/models"
mkdir -p "${SAFE_DIR}/PKG/USRDIR/textures"
mkdir -p "${SAFE_DIR}/PKG/USRDIR/audio"
mkdir -p "${SAFE_DIR}/PKG/USRDIR/cutscenes"
mkdir -p "${SAFE_DIR}/PKG/TROPDIR"
mkdir -p "${SAFE_DIR}/src/anim"
mkdir -p "${SAFE_DIR}/src/player"
mkdir -p "${SAFE_DIR}/src/physics"
mkdir -p "${SAFE_DIR}/src/models"

cat > "${SAFE_DIR}/project.conf" <<EOF
PROJECT_NAME="${PROJECT_NAME}"
TITLE_ID="${TITLE_ID}"
PROJECT_DESC="${PROJECT_DESC}"
VERSION="01.00"
EOF

echo -e "${GREEN}[+] Done! Project created in ./${SAFE_DIR}/${RESET}"
echo -e "    Place your 3D models (*.obj) inside: ${SAFE_DIR}/PKG/USRDIR/models/"
