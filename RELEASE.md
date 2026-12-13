# phoeinx-drover v1.0.1

## طريقة التحميل والتثبيت على ويندوز

1. حمّل [phoeinx-drover-v1.0.1.zip](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/download/v1.0.1/phoeinx-drover-v1.0.1.zip). وتلقاه تحت **Assets** في هذي الصفحة.
2. في Discord، تأكد أن **Phoenix** مفعّل من الإعدادات. بعدها اضغط بالزر اليمين على أيقونة Discord قرب الساعة واختر **Quit Discord**.
3. اضغط بالزر اليمين على ملف الـZIP واختر **استخراج الكل (Extract All)**. افتح المجلد اللي طلع بعد فك الضغط.
4. شغّل `Install-Integrated.cmd` من المجلد، وانتظر لين يخلص التثبيت. بعدها افتح Discord من اختصاره المعتاد وجرّب الفويس.

إذا أعدت تشغيل Discord من داخل التطبيق، انتظر حوالي 10 ثوانٍ قبل دخول الفويس. للإزالة، اقفل Discord بالكامل وشغّل `Uninstall-Integrated.cmd` من نفس المجلد.

## What's changed

I could hear everyone on the first launch, but voice stopped working when I restarted from inside Discord. In this build, Drover loads again when Phoenix restarts.

- Fixed a crash we hit when joining a voice channel.
- Added install and uninstall scripts for the integrated Discord shortcuts and startup entry.
- Added an instruction to extract the full ZIP if the installer is opened from inside the archive.

Enable Phoenix and quit Discord. Extract `phoeinx-drover-v1.0.1.zip`, run `Install-Integrated.cmd`, then open your usual Discord shortcut. To roll back, quit Discord and run `Uninstall-Integrated.cmd`.

Tested on Windows 10 x64 with Phoenix 2.0.101321 in Direct mode. Both sides could hear each other after an in-app restart.

— Saeed

Based on [Phoenix Drover v1.0.0 by omaiirr](https://github.com/omaiirr/phoenix-drover/releases/tag/v1.0.0) and [Discord Drover by hdrover](https://github.com/hdrover/discord-drover).
