@echo off
setlocal enabledelayedexpansion

set FILE=%1
if "%FILE%"=="" (
    echo Usage: convert-bin.bat path\to\oleObject1.bin
    pause
    exit /b
)

echo === INPUT: %FILE% ===

REM Convert current dir to URI
set CD_URI=%CD:\=/%

REM Check calabash exists
if not exist calabash\calabash.bat (
    echo ERROR: calabash\calabash.bat not found!
    pause
    exit /b
)

echo.
echo ===== RUNNING CALABASH =====
echo Pipeline: docx2hub/xpl/mathtype2mml.xpl
echo.

REM FORCE show all errors
call calabash\calabash.bat ^
   docx2hub/xpl/mathtype2mml.xpl ^
   file=file:///%CD_URI%/%FILE:\=/%
   
echo.
echo ========== DONE ==========
pause
