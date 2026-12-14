# التثبيت من الصفر

الخطوات دي مكتوبة لجهاز ويندوز، وممكن تتنفذ زي ما هي على لينكس وماك بفروق صغيرة.

## 1. Python

نزّل Python 3.11 أو أحدث من python.org. في أول شاشة تثبيت، علّم على **Add python.exe to PATH** قبل ما تدوس Install.

اتأكد إنه اشتغل، افتح Command Prompt واكتب:

```
python --version
```

## 2. FFmpeg

نزّل نسخة جاهزة من ffmpeg.org، وفك الضغط في مكان ثابت مثل `C:\ffmpeg`، وضيف مسار `C:\ffmpeg\bin` في متغير PATH.

اتأكد:

```
ffmpeg -version
```

## 3. Ollama

نزّل من ollama.com وثبّت. بعد التثبيت، جرّب موديل صغير:

```
ollama run llama3.2
```

أول تشغيل بينزّل الموديل مرة واحدة، وبعدها بيشتغل أوفلاين.

## 4. أدوات الصوت

```
pip install faster-whisper stable-ts
```

Piper بيتنزّل كنسخة جاهزة من صفحة الإصدارات في المستودع، وفيه أوامر تشغيل جاهزة في `Workflows/02-voiceover.sh`.

## 5. MoviePy

```
pip install moviepy
```

## 6. الصور

ComfyUI بيتنزّل من صفحة الإصدارات، وبيشتغل بأمر `python main.py`. محتاج كارت رسومات.
rembg بيتثبت بأمر:

```
pip install rembg
```

## 7. التأكد إن كل حاجة شغالة

```
ffmpeg -version
python -c "import moviepy; print('moviepy ok')"
python -c "import faster_whisper; print('whisper ok')"
ollama list
```

لو الأربعة طلعوا نتيجة، البنية التحتية جاهزة.

## ملاحظة

الأوامر دي بتتكتب في Command Prompt أو PowerShell. لو ظهرت رسالة `command not found` أو `not recognized`، يبقى البرنامج مش متضاف في PATH، وده أشهر سبب للعطل.
