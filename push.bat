@echo off
echo ============================================
echo  Azyad - Website Push Tool
echo ============================================
echo.

:: Konfigurasi
set BRANCH=main
set COMMIT_MSG=%1

if "%COMMIT_MSG%"=="" (
    set /p COMMIT_MSG="Masukkan pesan commit: "
)

echo.
echo Menambahkan semua file...
git add .

echo.
echo Melakukan commit: %COMMIT_MSG%
git commit -m "%COMMIT_MSG%"

echo.
echo Push ke origin/%BRANCH%...
git push origin %BRANCH%

echo.
echo ============================================
if %errorlevel% equ 0 (
    echo  Berhasil! Website telah diupdate.
) else (
    echo  Gagal! Cek error di atas.
)
echo ============================================
pause
