# phoeinx-drover

My Windows fork of Phoenix Drover. Voice worked the first time I opened Phoenix, but stopped after I restarted from inside Discord. This fork makes Drover load again after a restart and fixes a crash when joining voice.

— Saeed

## التحميل والتثبيت

1. حمّل ملف `phoeinx-drover-v1.0.1.zip` من قسم **Assets** في [صفحة الإصدار](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/tag/v1.0.1).
2. فعّل **Phoenix** من إعدادات Discord، ثم أغلق Discord باختيار **Quit Discord** من أيقونته قرب الساعة.
3. اضغط بالزر اليمين على الـZIP واختر **استخراج الكل (Extract All)**. من المجلد الناتج شغّل `Install-Integrated.cmd`، وبعد ما يخلص افتح Discord من اختصاره المعتاد.

بعد إعادة التشغيل من داخل Discord، انتظر حوالي 10 ثوانٍ قبل دخول الفويس. للإزالة، اقفل Discord بالكامل وشغّل `Uninstall-Integrated.cmd`.

## Install

1. Enable Phoenix in Discord settings, then quit Discord from the system tray.
2. Download `phoeinx-drover-v1.0.1.zip` from the [latest release](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/latest) and extract the whole ZIP.
3. Run `Install-Integrated.cmd` from the extracted folder and open your usual Discord shortcut.

Keep `proxy` empty in `drover.ini` for Direct mode. If you restart from inside Discord, give it a few seconds before joining voice. To roll back, quit Discord and run `Uninstall-Integrated.cmd`. It restores the shortcuts and startup entry saved by the installer.

Tested on Windows 10 x64 with Discord Phoenix 2.0.101321 in Direct mode. Both sides could hear each other after restarting from inside Discord.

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
