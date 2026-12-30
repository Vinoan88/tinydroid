@echo off
title TinyDroid Launcher
cd /d "%~dp0"

if not exist "tinydroid.exe" (
    echo [ERROR] tinydroid.exe was not found in this folder.
    echo Place start.bat in the same folder as tinydroid.exe.
    echo If your executable includes a version number, rename it to tinydroid.exe.
    pause
    exit /b 1
)

:menu
cls
echo =========================================
echo   TinyDroid Launcher
echo =========================================
echo   1. Full HD (1080x1920) - Recommended
echo   2. HD      (720x1280)  - Lightest
echo   3. 2K QHD  (1440x2560)
echo   4. 4K UHD  (2160x3840)
echo   5. Game Mode FHD Landscape (No RAM Limit)
echo   6. Browser Mode
echo   0. Exit
echo =========================================
set /p choice=Select mode [1-6, default 1]: 

if "%choice%"=="" set choice=1
if "%choice%"=="1" (
    start "" "tinydroid.exe" --size 1080x1920 --dpi 480 --budget 1024
    exit /b
)
if "%choice%"=="2" (
    start "" "tinydroid.exe" --size 720x1280 --dpi 320 --budget 512
    exit /b
)
if "%choice%"=="3" (
    start "" "tinydroid.exe" --size 1440x2560 --dpi 640 --budget 2048
    exit /b
)
if "%choice%"=="4" (
    start "" "tinydroid.exe" --size 2160x3840 --dpi 960 --budget 2048
    exit /b
)
if "%choice%"=="5" (
    start "" "tinydroid.exe" --size 1920x1080 --dpi 320 --game
    exit /b
)
if "%choice%"=="6" (
    start "" "http://localhost:8080"
    "tinydroid.exe" --serve 8080 --net --budget 1024
    pause
    exit /b
)
if "%choice%"=="0" exit /b

echo Invalid choice.
timeout /t 2 >nul
goto menu