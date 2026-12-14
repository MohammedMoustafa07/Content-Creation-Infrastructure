#!/usr/bin/env bash
# من صوت + صور لفيديو نهائي بترجمة
# المتطلبات: ffmpeg و stable-ts

set -e

AUDIO="voice-clean.wav"
IMAGES="images"          # مجلد فيه img1.png و img2.png ...
OUT="final.mp4"

# 1) الترجمة
stable-ts "$AUDIO" --model medium --language ar --output subs.srt

# 2) مدة كل صورة = مدة الصوت ÷ عدد الصور
N=$(ls "$IMAGES"/*.png | wc -l)
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$AUDIO")
PER=$(awk -v d="$DUR" -v n="$N" 'BEGIN{printf "%.3f", d/n}')

# 3) تجميع الصور في فيديو
ffmpeg -y -framerate 1/"$PER" -pattern_type glob -i "$IMAGES/*.png" \
  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920" \
  -c:v libx264 -pix_fmt yuv420p -r 30 silent.mp4

# 4) الصوت + حرق الترجمة
ffmpeg -y -i silent.mp4 -i "$AUDIO" \
  -vf "subtitles=subs.srt:force_style='FontName=Arial,FontSize=18'" \
  -c:v libx264 -c:a aac -shortest "$OUT"

echo "خلص: $OUT"
