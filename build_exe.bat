@echo off
chcp 65001 >nul
echo ============================================
echo   بناء ملف SmartExamJS.exe
echo ============================================
echo.
if not exist node_modules (
  echo [1/2] جاري تثبيت الحزم المطلوبة (مرة واحدة فقط)...
  call npm install
)
echo.
echo [2/2] جاري تجميع ملف SmartExamJS.exe...
call npm run build
echo.
echo ============================================
echo   تم! ستجد الملف داخل مجلد: dist\SmartExamJS.exe
echo ============================================
pause
