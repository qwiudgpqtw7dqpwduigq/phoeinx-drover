# phoeinx-drover v1.0.3

لو حوّلت Discord للوضع العادي ورجعت Phoenix، كان الفويس يرجع يقطع لأن Drover ما ينحمّل بعد التحويل. هالإصدار يراقب رجوع Phoenix ويحمّل Drover تلقائيًا. ويحافظ بعد على شعار Discord في اختصار قائمة ابدأ بعد التثبيت.

## التحميل والتركيب

1. حمّل [phoeinx-drover-v1.0.3.zip](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/download/v1.0.3/phoeinx-drover-v1.0.3.zip). الملف موجود في قسم **Assets** تحت.
2. تأكد إن **Phoenix** مفعّل، وبعدها اقفل Discord من الأيقونة اللي جنب الساعة باختيار **Quit Discord**.
3. اختر **استخراج الكل (Extract All)** لملف الـZIP. افتح المجلد وشغّل `Install-Integrated.cmd`. إذا خلص، افتح Discord من اختصارك المعتاد وجرّب الفويس.

بعد الريستارت أو الرجوع إلى Phoenix من داخل Discord، عطه حوالي 10 ثواني قبل ما تدخل الفويس. المراقبة تشتغل تلقائيًا مع ويندوز؛ وإذا بغيت تشيل التعديل، اقفل Discord وشغّل `Uninstall-Integrated.cmd` من نفس المجلد.

جرّبت الصوت في الاتجاهين على **Windows 10 x64** و**Phoenix 2.0.101321** في وضع **Direct**. الحزمة مبنية لـ x64 فقط. التوافق مع Windows 11 x64 وWindows on ARM غير مختبر.

ملف `SHA256SUMS.txt` المرفق فيه بصمة حزمة ZIP. التثبيت يضيف مراقبًا يعمل عند تسجيل الدخول ويحمّل `drover.dll` داخل عملية Phoenix. لإزالة المراقب واستعادة الاختصارات، استخدم ملف الإزالة الموجود في المجلد المستخرج.

**Saeed**

This release keeps Drover active when switching back to Phoenix and preserves the Discord icon on Start menu shortcuts. Enable Phoenix, quit Discord, extract the ZIP, and run `Install-Integrated.cmd`. Open Discord from your usual shortcut.

Based on [Phoenix Drover v1.0.0 by omaiirr](https://github.com/omaiirr/phoenix-drover/releases/tag/v1.0.0) and [Discord Drover by hdrover](https://github.com/hdrover/discord-drover).
