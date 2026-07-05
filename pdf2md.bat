@echo off
chcp 65001 >nul
set MINERU=%~dp0.venv\Scripts\mineru.exe

if "%~1"=="" (
    echo Usage: pdf2md.bat ^<PDF file or folder^> [output dir]
    exit /b 1
)

if "%~2"=="" (
    set OUTPUT=%~dp0output
) else (
    set OUTPUT=%~2
)

%MINERU% -p "%~1" -o "%OUTPUT%" -b pipeline -l ch

echo.
echo === Done, output: %OUTPUT% ===
