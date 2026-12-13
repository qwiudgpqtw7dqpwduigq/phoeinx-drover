# phoeinx-drover

هذي نسختي من Phoenix Drover لويندوز. عدّلتها عشان الفويس يشتغل بعد ريستارت Discord، وحتى لو حوّلت للوضع العادي ورجعت Phoenix من داخل التطبيق.

## التحميل والتثبيت

1. حمّل ملف `phoeinx-drover-v1.0.3.zip` من **Assets** في [صفحة الإصدار](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/tag/v1.0.3).
2. تأكد إن **Phoenix** مفعّل. بعدها اقفل Discord من الأيقونة اللي جنب الساعة باختيار **Quit Discord**.
3. فك ضغط الملف بـ**استخراج الكل (Extract All)**. افتح المجلد وشغّل `Install-Integrated.cmd`. إذا خلص، افتح Discord من اختصارك المعتاد.

بعد الريستارت أو التحويل إلى Phoenix من داخل Discord، عطه حوالي 10 ثواني قبل ما تدخل الفويس. المراقبة تشتغل تلقائيًا مع ويندوز؛ وإذا بغيت تشيل التعديل، اقفل Discord وشغّل `Uninstall-Integrated.cmd` من نفس المجلد.

## Install

Enable Phoenix, quit Discord from the system tray, and [download the ZIP](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest). Extract it, run `Install-Integrated.cmd`, and open Discord from your usual shortcut. After an in-app restart or switching back to Phoenix, wait about 10 seconds before joining voice.

Leave `proxy` blank in `drover.ini` for Direct mode. The watcher starts with Windows. To remove it and uninstall, quit Discord and run `Uninstall-Integrated.cmd`.

Tested with Discord Phoenix 2.0.101321 on Windows 10 x64 in Direct mode.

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
