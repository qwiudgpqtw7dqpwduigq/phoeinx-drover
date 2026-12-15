# phoeinx-drover

كنت إذا رجعت لفينكس من الديس العادي ما أسمعهم ولا يسمعوني، فعدلت Drover وضبط معي الفويس حتى بعد الريستارت

**هالنسخة تشتغل مع فينكس بس، إذا حولت للديس العادي ما يشتغل التعديل**

[تحميل آخر إصدار](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest) | [English](#install)

## كيف أركبه؟

- حمل ملف `phoeinx-drover-v1.0.4.zip` من **Assets**
- تأكد إن فينكس شغال، بعدها اقفل الديس من الأيقونة اللي جنب الساعة واختر **Quit Discord**
- اضغط كلك يمين على الملف واختر **استخراج الكل (Extract All)**
- افتح المجلد اللي طلع لك وشغل `Install-Integrated.cmd`، بعدها افتح الديس من اختصارك المعتاد

إذا رجعت لفينكس أو سويت ريستارت من داخل الديس عطه حوالي 10 ثواني قبل تدخل الفويس

## على أي ويندوز جربته؟

جربت الفويس على ويندوز 10 x64 مع Phoenix 2.0.101321 بوضع Direct، والفويس اشتغل معي على جهاز ويندوز 11 بعد التثبيت

الملفات مبنية لـ x64 وأجهزة ARM للحين ما جربتها

## وش يتغير عندي؟

التثبيت يحفظ اختصارات الديس ويخليها تفتح Drover، وفيه مراقب يشتغل مع تسجيل الدخول لويندوز ويحمل `drover.dll` داخل فينكس عشان يعدل طريقة إرسال حزم الصوت

إذا بغيت تشيل التعديل اقفل الديس وشغل `Uninstall-Integrated.cmd` من نفس المجلد وبترجع اختصاراتك مثل أول وينشال المراقب

## لو الفويس للحين يقطع

إذا للحين يقطع، قل لي متى تصير المشكلة وهل تسمع اللي معك وهل هو يسمعك، وحط نسخة فينكس وويندوز ونوع النظام من **الإعدادات ← النظام ← حول** [افتح بلاغ هنا](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/issues)

## Install

This release supports Discord Phoenix only. The voice fix does not apply to regular Discord.

I tested voice on Windows 10 x64 with Phoenix 2.0.101321 in Direct mode after a restart and after switching back from regular Discord

- Enable Phoenix and quit Discord from the system tray
- Extract the ZIP from the [release page](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest) and run `Install-Integrated.cmd`
- Open Discord from your usual shortcut and give it about 10 seconds before joining voice
- Leave `proxy` blank in `drover.ini` for Direct mode

The installer redirects your Discord shortcuts and starts a watcher at sign-in to load `drover.dll` into Phoenix for voice packets

To remove it and restore your shortcuts, quit Discord and run `Uninstall-Integrated.cmd`

I also got voice working in Phoenix on a Windows 11 PC after installing this release. The download includes x64 binaries and Windows on ARM is untested.

[Arabic instructions](README-AR.txt) | [Release notes](RELEASE.md)

## Build

From the repository root, run these PowerShell commands with Free Pascal 3.2.2 for Windows x64

```powershell
New-Item -ItemType Directory -Path build -Force | Out-Null
fpc -Px86_64 -Twin64 -Mdelphi -O2 -Xs -FEbuild -FUbuild drover.dpr
fpc -Px86_64 -Twin64 -Mdelphi -O2 -Xs -FEbuild -FUbuild drover-launcher.dpr
```

The ZIP includes the launcher, DLL, both files from `dist/` and the installation scripts

## حقوق المشروع

تعديلي مبني على [Phoenix Drover من omaiirr](https://github.com/omaiirr/phoenix-drover/releases/tag/v1.0.0) وأصل المشروع [Discord Drover من hdrover](https://github.com/hdrover/discord-drover) | [MIT License](LICENSE)

Saeed
