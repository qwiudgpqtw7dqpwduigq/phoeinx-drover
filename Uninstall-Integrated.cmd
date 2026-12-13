@echo off
if not exist "%~dp0Install-Integrated.ps1" (
    echo Extract the entire ZIP to a folder first. Then open this file from that folder.
    pause
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-Integrated.ps1" -Uninstall
set "drover_install_result=%errorlevel%"
pause
exit /b %drover_install_result%
