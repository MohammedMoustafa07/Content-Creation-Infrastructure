# Video_Automation، الفيديو

## المحرك

**FFmpeg** (LGPL-2.1+ أو GPL-2.0+ حسب نسخة البناء): https://github.com/FFmpeg/FFmpeg
كل حاجة بتمر من هنا في الآخر: قص، دمج، ضغط، حرق ترجمة، استخراج صوت.

## المونتاج بالكود

**MoviePy** (MIT): https://github.com/Zulko/moviepy
تجميع صور ومقاطع وصوت في فيديو واحد بسطر أوامر.

```
from moviepy.editor import *
clips = [ImageClip(f"img{i}.png").set_duration(3) for i in range(1, 6)]
concat_videoclips(clips).write_videofile("out.mp4", fps=30)
```

## الترجمة

**stable-ts** (MIT): https://github.com/jianfch/stable-ts
توقيت كل كلمة. بعدها FFmpeg بيحرق الترجمة على الفيديو:

```
ffmpeg -i out.mp4 -vf "subtitles=subs.srt:force_style='FontName=Arial'" final.mp4
```

## التايم لاين

**OpenTimelineIO** (Apache-2.0): https://github.com/AcademySoftwareFoundation/OpenTimelineIO
صيغة موحدة لنقل التايم لاين بين البرامج من غير ما تفقد الترتيب.

## القوالب

في `../Workflows`، وأهمها `04-full-video.sh` اللي بيمشي من الصوت للفيديو النهائي.
