@echo off
setlocal enabledelayedexpansion

where ffmpeg >nul 2>nul
if errorlevel 1 (
    echo [ERROR] ffmpeg not found in PATH.
    echo Install it with: winget install Gyan.FFmpeg
    echo Or convert instantly in your browser at: https://riftrec.app/tools/webm-to-mp4/
    pause
    exit /b 1
)

if "%~1"=="" (
    echo Drag and drop one or more League .webm highlight files onto this script.
    echo Or use the instant browser converter: https://riftrec.app/tools/webm-to-mp4/
    pause
    exit /b 0
)

for %%F in (%*) do (
    set "IN=%%~fF"
    set "OUT=%%~dpnF.mp4"
    echo Converting: "%%~nxF" -^> "%%~nF.mp4"
    ffmpeg -hide_banner -loglevel warning -y -i "!IN!" -c:v libx264 -preset fast -crf 18 -pix_fmt yuv420p -c:a aac -b:a 192k -movflags +faststart "!OUT!"
    if errorlevel 1 (
        echo [FAILED] %%~nxF
    ) else (
        echo [OK] !OUT!
    )
)

echo.
echo Done! All files converted.
pause
