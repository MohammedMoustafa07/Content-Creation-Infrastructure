# Audio، الصوت

## التعليق الصوتي

**Piper** (MIT): https://github.com/rhasspy/piper
أوفلاين، سريع، وفيه أصوات عربية:

- `ar_JO-kareem-medium`، صوت واضح للشرح.
- `ar_JO-kareem-low`، أخف وأسرع.
- `ar_JO-clartts-medium`، جودة أعلى في النطق.

```
echo "النص هنا" | piper --model ar_JO-kareem-medium --output_file out.wav
```

**Kokoro** (Apache-2.0): https://github.com/hexgrad/kokoro
جودة عالية للإنجليزي. مش للعربي.

## التفريغ والترجمة

**faster-whisper** (MIT): https://github.com/SYSTRAN/faster-whisper
كلام لنص بسرعة، وبيشتغل مع العربي.

**Whisper** (MIT): https://github.com/openai/whisper
النسخة الأصلية، أدق وأبطأ.

**stable-ts** (MIT): https://github.com/jianfch/stable-ts
بيطلع توقيت كل كلمة، وده اللي بيخلي الترجمة تظهر في نفس لحظة النطق.

## تنقية الصوت

**Demucs** (MIT): https://github.com/facebookresearch/demucs
بيفصل الكلام عن الموسيقى، مفيد لو عندك مقطع فيه الاتنين.

**FFmpeg** (LGPL/GPL): https://github.com/FFmpeg/FFmpeg
إزالة ضوضاء وضبط مستوى الصوت:

```
ffmpeg -i in.wav -af "afftdn,loudnorm" out.wav
```

## ملاحظة

الصوت العربي المجاني مفهوم، مش طبيعي زي الخدمات المدفوعة. للفيديو التعليمي مناسب. للإعلان لأ.
