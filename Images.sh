#!/usr/bin/env bash
set -e

GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
CYAN="\033[1;36m"
RESET="\033[0m"

TARGET_DIR="${1:-.}"

echo -e "${CYAN}[*] Checking PNG image dimensions in ${TARGET_DIR}...${RESET}"

get_png_size() {
    python3 -c "
import struct, sys
with open(sys.argv[1], 'rb') as f:
    data = f.read(24)
    if data[:8] != b'\x89PNG\r\n\x1a\n':
        sys.exit(1)
    w, h = struct.unpack('>LL', data[16:24])
    print(f'{w}x{h}')
" "$1" 2>/dev/null
}

find "$TARGET_DIR" -type f -iname "*.png" | while IFS= read -r img; do
    SIZE=$(get_png_size "$img" || echo "INVALID")
    BASE=$(basename "$img")
    if [ "$SIZE" = "INVALID" ]; then
        echo -e "${RED}  [!] Invalid PNG header:${RESET} $img"
    elif [[ "$BASE" == "ICON0.PNG" && "$SIZE" != "320x176" ]]; then
        echo -e "${YELLOW}  [!] Warning: ${BASE} is ${SIZE} (PS3 standard is 320x176)${RESET}"
    elif [[ "$BASE" == "PIC1.PNG" && "$SIZE" != "1920x1080" ]]; then
        echo -e "${YELLOW}  [!] Warning: ${BASE} is ${SIZE} (PS3 standard is 1920x1080)${RESET}"
    else
        echo -e "${GREEN}  [+] Valid PNG:${RESET} $BASE (${SIZE})"
    fi
done
