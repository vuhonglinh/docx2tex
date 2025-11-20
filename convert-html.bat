@echo off
setlocal enabledelayedexpansion

REM Input filename
set filename=%1

if "%filename%"=="" (
    echo Usage: convert.bat yourfile.docx
    exit /b
)

REM Output directory
set outdir=uploads\%filename%

REM Create output dir
if not exist "%outdir%" (
    mkdir "%outdir%"
)

REM Clean temp folder
if exist "%filename%.tmp" (
    rmdir /s /q "%filename%.tmp"
)

REM Run docx2tex
.\d2t.bat %filename%

REM Move output files into uploads/<filename>/
move "uploads\%filename%.tex" "%outdir%" >nul 2>&1
move "uploads\%filename%.hub.xml" "%outdir%" >nul 2>&1
move "uploads\%filename%.xml" "%outdir%" >nul 2>&1
move "uploads\%filename%.log" "%outdir%" >nul 2>&1

echo ========================================
echo Done! Output saved in: %outdir%
echo ========================================
pause
