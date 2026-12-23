@echo off
rem Uninstall TactriFree.cmd - removes TactriFree on Windows 7 / 8 / 8.1: starts TactriFree-Run.cmd as Administrator.
rem Every step is noted in %TEMP%\tactrifree-setup.log; TactriFree-Run.cmd and the setup continue that log.
set "LOG=%TEMP%\tactrifree-setup.log"
>>"%LOG%" echo %date% %time% ==== Uninstall TactriFree.cmd started in "%~dp0"
if not exist "%~dp0TactriFree-Setup.ps1" goto nosetup
if not exist "%~dp0TactriFree-Run.cmd" goto nosetup
>>"%LOG%" echo %date% %time% TactriFree-Setup.ps1 and TactriFree-Run.cmd found
>>"%LOG%" echo %date% %time% asking for administrator permission
rem the path is handed over in a variable: characters like ' and & in the folder name are then only text
set "TF_RUN=%~dp0TactriFree-Run.cmd"
set "TF_CMD=%SystemRoot%\System32\cmd.exe"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command "$q=[string][char]34; Start-Process -Verb RunAs -FilePath $env:TF_CMD -ArgumentList ('/c ' + $q + $q + $env:TF_RUN + $q + ' uninstall' + $q)"
if errorlevel 1 goto noadmin
>>"%LOG%" echo %date% %time% administrator uninstall window started
exit /b 0

:nosetup
>>"%LOG%" echo %date% %time% TactriFree-Setup.ps1 or TactriFree-Run.cmd NOT found - zip not extracted?
echo.
echo TactriFree-Setup.ps1 / TactriFree-Run.cmd are not next to this file.
echo Extract the whole zip first (right-click the zip, Extract All), or
echo uninstall from Control Panel, Programs and Features, TactriFree.
echo.
pause
exit /b 1

:noadmin
>>"%LOG%" echo %date% %time% administrator permission declined or PowerShell could not start the uninstall
echo.
echo Could not start the uninstaller as Administrator (permission declined?).
echo Log: %LOG%
echo.
pause
exit /b 1
