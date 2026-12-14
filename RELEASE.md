# phoeinx-drover v1.0.3

في هالنسخة عدّلت Drover عشان إذا حوّلت للديس العادي ورجعت فينكس يرجع الفويس يشتغل من نفسه، وخلّيت اختصار الديس في قائمة ابدأ يحتفظ بشعاره

**التعديل يشتغل على فينكس بس، إذا حوّلت للديس العادي التعديل ما يشتغل عليه**

## التحميل

- حمّل ملف [phoeinx-drover-v1.0.3.zip](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/download/v1.0.3/phoeinx-drover-v1.0.3.zip) من **Assets**
- تأكد إن Phoenix مفعّل وبعدها اقفل الديس من الأيقونة اللي جنب الساعة واختر **Quit Discord**
- من التنزيلات اضغط كلك يمين على الملف واختر **استخراج الكل** أو **Extract All**
- افتح المجلد اللي طلع لك وشغّل `Install-Integrated.cmd` وبعدها افتح الديس من اختصارك المعتاد

إذا رجعت لفينكس أو سويت ريستارت من داخل الديس عطه حوالي 10 ثواني قبل تدخل الفويس

جرّبت الفويس على ويندوز 10 x64 مع Phoenix 2.0.101321 بوضع Direct، واشتغل معي الفويس في فينكس على جهاز ويندوز 11 بعد التثبيت

الملفات مبنية لـ x64 وأجهزة ARM للحين ما جرّبتها

التثبيت يحفظ اختصارات الديس ويخلّيها تفتح Drover ويضيف مراقب يشتغل إذا دخلت حسابك في ويندوز، وإذا فتحت فينكس يحمّل المراقب `drover.dll` داخل Discord عشان يعدّل طريقة إرسال حزم الصوت

إذا بغيت تشيل التعديل اقفل الديس وشغّل `Uninstall-Integrated.cmd` من نفس المجلد وبترجع اختصاراتك مثل أول وينشال المراقب

إذا تبي تتأكد من الملف بتحصل بصمة التحميل في `SHA256SUMS.txt` تحت **Assets**

The voice fix applies to Discord Phoenix only. I tested voice in Phoenix on Windows 10 x64 and got it working on a Windows 11 PC after installation.

تعديلي مبني على [Phoenix Drover من omaiirr](https://github.com/omaiirr/phoenix-drover/releases/tag/v1.0.0) وأصل المشروع [Discord Drover من hdrover](https://github.com/hdrover/discord-drover)

Saeed
