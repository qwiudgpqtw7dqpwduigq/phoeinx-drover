# phoeinx-drover v1.0.3

عدلت Drover عشان يرجع الفويس يشتغل إذا رجعت لفينكس من الديس العادي، وخليت اختصار الديس في قائمة ابدأ يحتفظ بشعاره

**هالنسخة تشتغل مع فينكس بس، إذا حولت للديس العادي ما يشتغل التعديل**

## التحميل

- حمل ملف [phoeinx-drover-v1.0.3.zip](https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/download/v1.0.3/phoeinx-drover-v1.0.3.zip) من **Assets**
- تأكد إن فينكس شغال، بعدها اقفل الديس من الأيقونة اللي جنب الساعة واختر **Quit Discord**
- اضغط كلك يمين على الملف واختر **استخراج الكل (Extract All)**
- افتح المجلد اللي طلع لك وشغل `Install-Integrated.cmd`، بعدها افتح الديس من اختصارك المعتاد

إذا رجعت لفينكس أو سويت ريستارت من داخل الديس عطه حوالي 10 ثواني قبل تدخل الفويس

جربت الفويس على ويندوز 10 x64 مع Phoenix 2.0.101321 بوضع Direct، والفويس اشتغل معي على جهاز ويندوز 11 بعد التثبيت

الملفات مبنية لـ x64 وأجهزة ARM للحين ما جربتها

التثبيت يحفظ اختصارات الديس ويخليها تفتح Drover، وفيه مراقب يشتغل مع تسجيل الدخول لويندوز ويحمل `drover.dll` داخل فينكس عشان يعدل طريقة إرسال حزم الصوت

إذا بغيت تشيل التعديل اقفل الديس وشغل `Uninstall-Integrated.cmd` من نفس المجلد وبترجع اختصاراتك مثل أول وينشال المراقب

إذا تبي تتأكد من الملف بتحصل بصمة التحميل في `SHA256SUMS.txt` تحت **Assets**

The voice fix applies to Discord Phoenix only. I tested voice in Phoenix on Windows 10 x64 and got it working on a Windows 11 PC after installation.

تعديلي مبني على [Phoenix Drover من omaiirr](https://github.com/omaiirr/phoenix-drover/releases/tag/v1.0.0) وأصل المشروع [Discord Drover من hdrover](https://github.com/hdrover/discord-drover)

Saeed
