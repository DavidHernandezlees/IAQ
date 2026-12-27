@echo off
setlocal
cd /d "%~dp0"
if exist "proj.win32\Release.win32\IAQ.exe" goto test
call run-windows.cmd --build-only
if errorlevel 1 exit /b 1
:test
cd /d "proj.win32\Release.win32"
start "" /wait "IAQ.exe" --smoke-test
set "TEST_EXIT=%errorlevel%"
if exist IAQ-smoke.log type IAQ-smoke.log
exit /b %TEST_EXIT%
