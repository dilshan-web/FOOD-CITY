@echo off
title DSK POS - Desktop App Shortcut Installer
echo.
echo ===================================================
echo   FreshMart DSK POS - Desktop App Installer
echo   Powered by DSK POS - 0785705966
echo ===================================================
echo.

set "HTML_PATH=%~dp0index.html"
set "ICON_PATH=%~dp0pos_icon.ico"
if not exist "%HTML_PATH%" (
    echo [ERROR] index.html was not found in this folder!
    pause
    exit /b 1
)

set "BROWSER="
if exist "C:\Program Files\Google\Chrome\Application\chrome.exe" set "BROWSER=C:\Program Files\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" set "BROWSER=C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
if not defined BROWSER if exist "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" set "BROWSER=C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
if not defined BROWSER if exist "C:\Program Files\Microsoft\Edge\Application\msedge.exe" set "BROWSER=C:\Program Files\Microsoft\Edge\Application\msedge.exe"

if not defined BROWSER (
    echo [ERROR] Google Chrome or Microsoft Edge was not found!
    echo Please install Chrome or Edge first.
    pause
    exit /b 1
)

echo Creating Desktop shortcut with custom POS icon...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ws = New-Object -ComObject WScript.Shell; $desk = [Environment]::GetFolderPath('Desktop'); $lnkPath = $desk + '\FreshMart DSK POS.lnk'; $lnk = $ws.CreateShortcut($lnkPath); $lnk.TargetPath = '%BROWSER%'; $lnk.Arguments = '--app=file:///' + ('%HTML_PATH%'.Replace('\','/').Replace(' ','%%20')); $lnk.WorkingDirectory = '%~dp0'; if (Test-Path '%ICON_PATH%') { $lnk.IconLocation = '%ICON_PATH%,0' }; $lnk.Description = 'FreshMart Food City - Powered by DSK POS - 0785705966'; $lnk.Save(); Write-Host '[OK] Shortcut created with custom POS icon: ' $lnkPath"

echo.
echo Launch FreshMart DSK POS now? (Y/N)
choice /c YN /n /m "Press Y to open now, or N to exit: "
if errorlevel 2 exit /b 0
start "" "%BROWSER%" --app="file:///%HTML_PATH:\=/%"
exit /b 0
