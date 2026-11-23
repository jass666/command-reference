@echo off
setlocal
set "PS1=%~dp0Push.ps1"
if not exist "%PS1%" (
    echo Push.ps1 was not found next to this launcher.
    pause
    exit /b 1
)

rem Browsers may add Mark of the Web to the downloaded .ps1. Remove only that
rem zone mark, then run the script under the safer RemoteSigned policy.
powershell.exe -NoProfile -Command "Unblock-File -LiteralPath $env:PS1 -ErrorAction Stop" >nul 2>&1
if errorlevel 1 (
    echo Windows could not clear the download mark from Push.ps1.
    pause
    exit /b 1
)

powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%PS1%"
set "EXITCODE=%errorlevel%"
if not "%EXITCODE%"=="0" (
    echo.
    echo Push.ps1 exited with code %EXITCODE%.
    pause
)
exit /b %EXITCODE%
