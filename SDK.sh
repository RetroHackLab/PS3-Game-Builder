#!/usr/bin/env bash
set -e

CYAN="\033[1;36m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RESET="\033[0m"

SDK_ROOT="${PWD}/ps3dev-src"
mkdir -p "$SDK_ROOT"
cd "$SDK_ROOT"

echo -e "${CYAN}[*] Fetching official open-source PS3 SDK repositories...${RESET}"

if [ ! -d "ps3toolchain" ]; then
    git clone https://github.com/ps3dev/ps3toolchain.git
else
    echo -e "${YELLOW}[*] ps3toolchain already exists, pulling latest...${RESET}"
    (cd ps3toolchain && git pull)
fi

if [ ! -d "PSL1GHT" ]; then
    git clone https://github.com/ps3dev/PSL1GHT.git
else
    echo -e "${YELLOW}[*] PSL1GHT already exists, pulling latest...${RESET}"
    (cd PSL1GHT && git pull)
fi

echo -e "${GREEN}[+] SDK source code ready inside ${SDK_ROOT}${RESET}"
echo -e "    To compile the toolchain, set \$PS3DEV and run ./toolchain.sh inside ps3toolchain."
