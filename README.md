# phoeinx-drover

كان الفويس يشتغل عندي في فينكس بس أول ما أحوّل للديس العادي وأرجع ما أسمعهم ولا يسمعوني، عدّلت Drover وجرّبت أحوّل مرة ثانية والحين أسمعهم ويسمعوني حتى بعد الريستارت

**التعديل يشتغل على فينكس بس، إذا حوّلت للديس العادي التعديل ما يشتغل عليه**

[تحميل آخر إصدار](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest) | [English](#install)

## كيف أركّبه؟

- حمّل ملف `phoeinx-drover-v1.0.3.zip` من **Assets**
- تأكد إن Phoenix مفعّل وبعدها اقفل الديس من الأيقونة اللي جنب الساعة واختر **Quit Discord**
- من التنزيلات اضغط كلك يمين على الملف واختر **استخراج الكل** أو **Extract All**
- افتح المجلد اللي طلع لك وشغّل `Install-Integrated.cmd` وبعدها افتح الديس من اختصارك المعتاد

إذا رجعت لفينكس أو سويت ريستارت من داخل الديس عطه حوالي 10 ثواني قبل تدخل الفويس

## على أي ويندوز جرّبته؟

جرّبت الفويس على ويندوز 10 x64 مع Phoenix 2.0.101321 بوضع Direct، واشتغل معي الفويس في فينكس على جهاز ويندوز 11 بعد التثبيت

الملفات مبنية لـ x64 وأجهزة ARM للحين ما جرّبتها

## وش يتغيّر عندي؟

التثبيت يحفظ اختصارات الديس ويخلّيها تفتح Drover ويضيف مراقب يشتغل إذا دخلت حسابك في ويندوز، وإذا فتحت فينكس يحمّل المراقب `drover.dll` داخل Discord عشان يعدّل طريقة إرسال حزم الصوت

إذا بغيت تشيل التعديل اقفل الديس وشغّل `Uninstall-Integrated.cmd` من نفس المجلد وبترجع اختصاراتك مثل أول وينشال المراقب

## لو الفويس للحين يقطع

[افتح بلاغ هنا](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/issues) وقل لي متى يقطع معك وهل تسمعهم أو هم يسمعونك، وحط رقم نسخة Phoenix ونسخة ويندوز ونوع النظام اللي عندك من **الإعدادات ← النظام ← حول**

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
