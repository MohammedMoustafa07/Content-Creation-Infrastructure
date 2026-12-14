#!/usr/bin/env bash
# من صوت أو فيديو لملف ترجمة بتوقيت دقيق
# المتطلبات: faster-whisper و stable-ts

set -e

IN="${1:-voice-clean.wav}"
OUT="subs.srt"

# كلام لنص بتوقيت كل كلمة
stable-ts "$IN" --model medium --language ar --output "$OUT"

echo "خلص: $OUT"
echo "تحرق الترجمة على الفيديو:"
echo "ffmpeg -i video.mp4 -vf \"subtitles=$OUT:force_style='FontName=Arial'\" final.mp4"
