# Fish Lack 3D - نسخة Visual Studio

هذه نسخة مستقلة للبناء باستخدام Visual Studio 2022 وMSVC بنظام x64. تحتوي نفس اللعبة والموارد والصور الموجودة في المشروع الأصلي، مع إعدادات بناء Visual Studio.

## تشغيل اللعبة مباشرة

نزّل إصدار Windows من صفحة Releases وفك الضغط كاملًا، ثم شغّل `LakeFishing3D.exe`.

يوجد أيضًا ملف تشغيل جاهز في المجلد الرئيسي للمستودع. أبقِ مجلد `assets` وملف `freeglut.dll` ومكتبات تشغيل MSVC المرفقة بجانب الملف التنفيذي. لا تحتاج مترجمًا لتشغيل الإصدار الجاهز.

## فتح المشروع وبناؤه

1. ثبّت Visual Studio 2022 مع حزمة **Desktop development with C++** وأدوات CMake وWindows SDK. ملف `.vsconfig` يحدد المكونات.
2. نزّل أو استنسخ المستودع إلى مجلد قابل للكتابة.
3. شغّل `Open Visual Studio.cmd`؛ سيولّد `FishLack3D.sln` بمسارات جهازك ويفتحه.
4. اختر `Release | x64` أو `Debug | x64`، ثم ابنِ مشروع `LakeFishing3D`.
5. اضغط F5، أو شغّل اللعبة من `x64/Release` أو `x64/Debug`.

للبناء من PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -Config Release
powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -Config Debug
powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1 -Config Release -Run
```

## تقسيم المجلدات

- `src`: كود اللعبة، مقسّم إلى app وcore وgame وrender وui وaudio.
- `assets`: الأصوات وبيانات الخطوط ورسومات الواجهة والأيقونة.
- `third_party/freeglut`: مصدر مكتبة FreeGLUT المعدّلة، ويتضمن دعم المفاتيح الفعلية مع تخطيط لوحة مفاتيح عربي أو إنجليزي.
- `docs/images`: صور توثيق المشروع المستخدمة في README.
- `x64/Release` و`x64/Debug`: نواتج البناء المحلية.
- `intermediate` والمجلدات المنتهية بـ`.dir`: نواتج ترجمة وسيطة يولّدها البناء.

ملفات `.sln` و`.vcxproj` يولّدها CMake ولا تُرفع لأنها تحتوي مسارات خاصة بالجهاز. بعد نقل مجلد المشروع شغّل `Open Visual Studio.cmd` مجددًا. لا تعدّل ملفات المشروع المولّدة مباشرة؛ تعديلات البناء توضع في `CMakeLists.txt`.

## المكتبات والحفظ

نسخة Release تستخدم `freeglut.dll` ونسخة Debug تستخدم `freeglutd.dll`. هذه النسخة لا تستخدم `libwinpthread-1.dll`.

تقدم اللاعب محفوظ في `progress.save` بجانب الملف التنفيذي، ولا يُرفع إلى GitHub ولا يُضمّن في إصدار التحميل. لإعادة البداية احذف ملف الحفظ واللعبة مغلقة.

الملف التنفيذي في المجلد الرئيسي نسخة جاهزة للتشغيل. البناء الجديد يحدّث ملفات `x64`، ولا يستبدل نسخة المجلد الرئيسي تلقائيًا.
