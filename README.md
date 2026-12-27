# حارس بطارية Samsung Galaxy Note20 Ultra — نسخة Release موقّعة

تطبيق أندرويد خفيف بواجهة عربية سوداء بالكامل (**AMOLED Black**) مصمم للحفاظ على بطارية **Samsung Galaxy Note20 Ultra** أثناء قفل الشاشة وعدم الاستخدام، ومُعدّ لبناء نسخة **Release موقّعة** ومضغوطة بـ **R8** (أصغر حجماً وأسرع أداءً وأقل استهلاكاً للبطارية من نسخة Debug).

---

## طريقتان لبناء نسخة الـ Release الموقّعة على GitHub

### الطريقة الأولى: السريعة والفورية (بدون أي إعدادات إضافية)
1. أنشئ مستودعاً جديداً (Repository) على **GitHub** (يفضل أن يكون Private).
2. فك ضغط الملف وارفع جميع الملفات والمجلدات (مع التأكد من وجود `.github/workflows/build-apk.yml`).
3. ادخل إلى تبويب **Actions** وانتظر حوالي دقيقتين حتى تنتهي عملية البناء.
4. من قسم **Artifacts** حمّل الملف **Note20Ultra-BatteryGuard-Signed-Release-APK**، وبداخله ستجد `Note20Ultra-BatteryGuard-v1.0-Signed-Release.apk` موقّعاً وجاهزاً للتثبيت مباشرة على هاتفك.

> **ملاحظة:** في هذه الطريقة يقوم GitHub بتوليد مفتاح توقيع Release تلقائياً، ولذلك إذا أصدرت تحديثاً مستقبلاً ستحتاج لحذف النسخة القديمة قبل تثبيت الجديدة (ما لم تستخدم الطريقة الثانية).

---

### الطريقة الثانية: التوقيع بمفتاحك الدائم (للتحديث المباشر مستقبلاً دون فقدان الإعدادات)
1. شغّل الملف المرفق `create_keystore_windows.bat` على جهاز الويندوز (يتطلب JDK 17) لإنشاء `release.jks` وملف `KEYSTORE_BASE64.txt` تلقائياً.
   *(أو استخدم أي ملف `.jks` قديم لديك وحوّله إلى Base64 عبر PowerShell بالأمر: `[Convert]::ToBase64String([IO.File]::ReadAllBytes('release.jks')) | Set-Clipboard`)*.
2. في مستودع GitHub ادخل إلى:
   **Settings ← Secrets and variables ← Actions ← New repository secret**
   وأضف الـ 4 أسرار التالية:
   - `KEYSTORE_BASE64`: النص المشفّر بـ Base64 من ملف `KEYSTORE_BASE64.txt`
   - `KEYSTORE_PASSWORD`: كلمة مرور ملف الـ Keystore
   - `KEY_ALIAS`: اسم المفتاح (مثلاً `note20guard`)
   - `KEY_PASSWORD`: كلمة مرور المفتاح
3. شغّل البناء من تبويب **Actions ← Run workflow**، وسيتم توقيع نسخة الـ Release بمفتاحك الدائم تلقائياً والتحقق من التوقيع بـ `apksigner` (توقيع v1 + v2 + v3).

---

## تفعيل الوضع الاحترافي (اختياري — بدون روت — مرة واحدة فقط)
بعد تثبيت الـ APK على هاتفك، يعمل الوضع القياسي فوراً. ولتفعيل الوضع الاحترافي (توفير الطاقة التلقائي + 60Hz أثناء القفل + إيقاف مسح الواي فاي والبلوتوث في الخلفية)، نفّذ هذا الأمر مرة واحدة عبر ADB:

```bash
adb shell pm grant com.note20.batteryguard android.permission.WRITE_SECURE_SETTINGS
```
