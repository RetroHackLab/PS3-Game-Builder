#!/usr/bin/env bash
set -e

CYAN="\033[1;36m"
GREEN="\033[1;32m"
YELLOW="\033[1;33m"
RED="\033[1;31m"
RESET="\033[0m"

INPUT_MP4="$1"
OUT_DIR="${2:-./PKG}"

if [ -z "$INPUT_MP4" ] || [ ! -f "$INPUT_MP4" ]; then
    echo -e "${RED}Usage: ./MP4.sh <video.mp4> [output_pkg_dir]${RESET}"
    exit 1
fi

mkdir -p "$OUT_DIR"
TMP_WAV="${OUT_DIR}/temp_snd0.wav"
OUT_AT3="${OUT_DIR}/SND0.AT3"

echo -e "${CYAN}[*] Extracting 48kHz stereo audio from ${INPUT_MP4}...${RESET}"
ffmpeg -y -i "$INPUT_MP4" -vn -acodec pcm_s16le -ar 48000 -ac 2 -t 60 "$TMP_WAV" >/dev/null 2>&1

if command -v at3tool >/dev/null 2>&1; then
    at3tool -e -br 132 "$TMP_WAV" "$OUT_AT3"
    rm -f "$TMP_WAV"
    echo -e "${GREEN}[+] Created ${OUT_AT3} successfully!${RESET}"
else
    echo -e "${YELLOW}[!] 'at3tool' not found in PATH.${RESET}"
    echo -e "    Prepared 48kHz WAV at: ${TMP_WAV}"
    echo -e "    Install an ATRAC3 encoder tool to finalize ${OUT_AT3}."
fi
