@echo off
setlocal
pushd "%~dp0" || exit /b 1
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File ".\Ramiq11.ps1" -Mode Apply
set "result=%errorlevel%"
popd
pause
exit /b %result%
