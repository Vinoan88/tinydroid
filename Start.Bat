@echo off
title TinyDroid Launcher
cd /d "%~dp0"

if not exist "tinydroid.exe" (
    echo [ERROR] tinydroid.exe tidak ditemukan di folder ini.
    echo Letakkan start.bat di folder yang sama dengan tinydroid.exe.
    pause
    exit /b 1
)

:menu
cls
echo =========================================
echo   TinyDroid Launcher (Android 16 Theme)
echo =========================================
echo   1. Full HD (1080x1920) - Rekomendasi
echo   2. HD      (720x1280)  - Paling Ringan
echo   3. 2K QHD  (1440x2560)
echo   4. 4K UHD  (2160x3840)
echo   5. Game Mode FHD Landscape (Tanpa Batas RAM)
echo   6. Mode Browser (Frame HP Android 16)
echo   0. Keluar
echo =========================================
set /p pilih=Pilih mode [1-6, default 1]: 

if "%pilih%"=="" set pilih=1
if "%pilih%"=="1" (
    start "" "tinydroid.exe" --size 1080x1920 --dpi 480 --budget 1024
    exit /b
)
if "%pilih%"=="2" (
    start "" "tinydroid.exe" --size 720x1280 --dpi 320 --budget 512
    exit /b
)
if "%pilih%"=="3" (
    start "" "tinydroid.exe" --size 1440x2560 --dpi 640 --budget 2048
    exit /b
)
if "%pilih%"=="4" (
    start "" "tinydroid.exe" --size 2160x3840 --dpi 960 --budget 2048
    exit /b
)
if "%pilih%"=="5" (
    start "" "tinydroid.exe" --size 1920x1080 --dpi 320 --game
    exit /b
)
if "%pilih%"=="6" (
    start "" "http://localhost:8080"
    "tinydroid.exe" --serve 8080 --net --budget 1024
    pause
    exit /b
)
if "%pilih%"=="0" exit /b

echo Pilihan tidak valid.
timeout /t 2 >nul
goto menu
