@echo off
chcp 65001 >nul
echo ============================================================
echo   انشاء مفتاح توقيع دائم (Keystore) لتطبيق حارس بطارية Note20
echo ============================================================
echo.
set /p STORE_PASS=اكتب كلمة سر المفتاح (6 احرف على الاقل): 
if "%STORE_PASS%"=="" (
    echo لم يتم ادخال كلمة سر.
    pause
    exit /b 1
)

keytool -genkeypair -v -keystore release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias note20guard -storepass "%STORE_PASS%" -keypass "%STORE_PASS%" -dname "CN=Note20BatteryGuard, OU=Mobile, O=Personal, L=Egypt, C=EG"

if errorlevel 1 (
    echo.
    echo [خطأ] لم يتم العثور على keytool. تأكد من تثبيت JDK 17 على الويندوز.
    pause
    exit /b 1
)

powershell -NoProfile -Command "[Convert]::ToBase64String([IO.File]::ReadAllBytes('release.jks')) | Out-File -Encoding ascii 'KEYSTORE_BASE64.txt'"

echo.
echo ============================================================
echo تم انشاء الملفات بنجاح:
echo   1) release.jks  (احتفظ به في مكان آمن ولا ترفعه لـ GitHub)
echo   2) KEYSTORE_BASE64.txt (انسخ محتواه في GitHub Secret باسم KEYSTORE_BASE64)
echo.
echo بيانات GitHub Secrets المطلوبة:
echo   KEYSTORE_BASE64   = محتوى ملف KEYSTORE_BASE64.txt
echo   KEYSTORE_PASSWORD = %STORE_PASS%
echo   KEY_ALIAS         = note20guard
echo   KEY_PASSWORD      = %STORE_PASS%
echo ============================================================
pause
