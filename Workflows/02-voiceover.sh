#!/usr/bin/env bash
# من نص لتعليق صوتي عربي
# المتطلبات: piper مثبت، وملف الصوت للموديل متحمّل

set -e

MODEL="ar_JO-kareem-medium.onnx"   # غيّر المسار لو الموديل في مكان تاني
IN="script.txt"
OUT="voice.wav"

# 1) النص لصوت
piper --model "$MODEL" --output_file "$OUT" < "$IN"

# 2) تنقية وضبط المستوى
ffmpeg -y -i "$OUT" -af "afftdn,loudnorm=I=-16:TP=-1.5:LRA=11" -ar 44100 "${OUT%.wav}-clean.wav"

echo "خلص: ${OUT%.wav}-clean.wav"
