@echo off
rem Builds the Windows installer. Requires Node.js 22, Rust and Visual Studio C++ Build Tools.
cd /d "%~dp0"
call npm ci || goto :fail
call npm run tauri build || goto :fail
echo.
echo Installer: target\release\bundle\nsis
pause
exit /b 0
:fail
echo Build failed.
pause
exit /b 1
