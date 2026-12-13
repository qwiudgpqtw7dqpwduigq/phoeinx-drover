phoeinx-drover — إصلاح إعادة التشغيل

عدّلت Phoenix Drover عشان يشتغل مع الفويس بعد ريستارت Discord، أو إذا رجعت Phoenix من الوضع العادي.

التحميل والتثبيت
1. حمّل phoeinx-drover-v1.0.3.zip من قسم Assets في صفحة الإصدار.
   https://github.com/qwiudgpqtw7dqpwduigq/phoeinx-drover/releases/tag/v1.0.3
2. تأكد إن Phoenix مفعّل. بعدها اقفل Discord من الأيقونة اللي جنب الساعة باختيار Quit Discord.
3. فك ضغط الملف باختيار استخراج الكل (Extract All). افتح المجلد وشغّل Install-Integrated.cmd.
4. إذا خلص التثبيت، افتح Discord من اختصارك المعتاد.

خلّ خانة proxy فارغة في drover.ini لاستخدام وضع Direct. بعد الريستارت أو الرجوع إلى Phoenix، عطه حوالي 10 ثواني قبل دخول الفويس.
المراقبة تشتغل تلقائيًا مع ويندوز. إذا بغيت تشيل التعديل، اقفل Discord وشغّل Uninstall-Integrated.cmd من نفس المجلد.

اختبرنا الفويس في الاتجاهين بعد إعادة التشغيل من داخل Discord على Phoenix 2.0.101321 وWindows 10 x64 في وضع Direct.

تعديلات هذي النسخة من Saeed. المشروع الأصلي من omaiirr، ومبني على Discord Drover من hdrover. راجع LICENSE.
