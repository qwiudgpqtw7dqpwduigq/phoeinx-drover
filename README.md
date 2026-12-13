# phoeinx-drover

تعديل من Saeed على Phoenix Drover لمستخدمي Discord Phoenix على ويندوز. يعالج انقطاع الصوت بعد إعادة تشغيل Discord أو الرجوع من الوضع العادي إلى Phoenix.

[الإصدار الحالي وملفاته](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest) · [English](#install) · [الرخصة](LICENSE)

## هل يناسب جهازي؟

| النظام | حالة الإصدار 1.0.3 |
| --- | --- |
| Windows 10 x64 | جُرّب الصوت في الاتجاهين على Phoenix 2.0.101321 في وضع Direct، بعد إعادة التشغيل وبعد التبديل بين النسختين. |
| Windows 11 x64 | التوافق غير مؤكّد باختبار صوت على جهاز فعلي. |
| Windows on ARM | التوافق غير مختبر. |
| Windows 32-bit | الحزمة مبنية لـ x64 فقط. |

## ماذا يغيّر التثبيت؟

يوجّه المثبّت اختصارات Discord إلى مشغّل Drover ويضيف مراقبًا يبدأ عند تسجيل دخولك إلى ويندوز. عندما يفتح Phoenix، يحمّل المراقب ملف `drover.dll` داخل عملية Discord لتعديل طريقة إرسال حزم الصوت. يحتفظ المثبّت بنسخة من إعدادات الاختصارات حتى يستعيدها عند الإزالة.

## التحميل والتثبيت

1. حمّل ملف `phoeinx-drover-v1.0.3.zip` من **Assets** في [صفحة الإصدار](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/tag/v1.0.3).
2. تأكد إن **Phoenix** مفعّل. بعدها اقفل Discord من الأيقونة اللي جنب الساعة باختيار **Quit Discord**.
3. من مجلد التنزيلات، اضغط بزر الفأرة الأيمن على ملف ZIP واختر **استخراج الكل (Extract All)**. تقدر تسوي هالخطوة بدون ما تفتح الأرشيف. من المجلد المستخرج، شغّل `Install-Integrated.cmd`، ثم افتح Discord من اختصارك المعتاد.

بعد الريستارت أو التحويل إلى Phoenix من داخل Discord، عطه حوالي 10 ثواني قبل ما تدخل الفويس. المراقبة تشتغل تلقائيًا مع ويندوز؛ وإذا بغيت تشيل التعديل، اقفل Discord وشغّل `Uninstall-Integrated.cmd` من نفس المجلد.

## Install

Enable Phoenix, quit Discord from the system tray, and [download the ZIP](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest). Extract it, run `Install-Integrated.cmd`, and open Discord from your usual shortcut. After an in-app restart or switching back to Phoenix, wait about 10 seconds before joining voice.

Leave `proxy` blank in `drover.ini` for Direct mode. The watcher starts with Windows. To remove it and uninstall, quit Discord and run `Uninstall-Integrated.cmd`.

The installer redirects Discord shortcuts and adds a watcher that runs at sign-in. It loads `drover.dll` into the Phoenix process to change voice packet handling. Two-way audio was tested on Windows 10 x64 with Phoenix 2.0.101321 in Direct mode. Windows 11 x64 and Windows on ARM are unverified. The release contains x64 binaries only.

## الإبلاغ عن مشكلة

اذكر إصدار Windows ونوع النظام من **الإعدادات ← النظام ← حول**، ورقم إصدار Phoenix، ومتى ينقطع الصوت. حدّد إذا كنت تسمع الطرف الآخر وإذا كان يسمعك. [بلاغات المشروع على GitHub](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/issues)

[Arabic instructions](README-AR.txt) · [Release notes](RELEASE.md)

## Build

Run these commands from the repository root in PowerShell with Free Pascal 3.2.2 and a Windows x64 target.

```powershell
New-Item -ItemType Directory -Path build -Force | Out-Null
fpc -Px86_64 -Twin64 -Mdelphi -O2 -Xs -FEbuild -FUbuild drover.dpr
fpc -Px86_64 -Twin64 -Mdelphi -O2 -Xs -FEbuild -FUbuild drover-launcher.dpr
```

The ZIP ships the launcher and DLL, the two files in `dist/`, and the installation scripts.

## Credits

Fork maintained by Saeed. Based on [Phoenix Drover v1.0.0 by omaiirr](https://github.com/omaiirr/phoenix-drover/releases/tag/v1.0.0), which builds on [Discord Drover by hdrover](https://github.com/hdrover/discord-drover). [MIT License](LICENSE).
