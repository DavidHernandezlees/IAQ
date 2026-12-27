@echo off
setlocal
cd /d "%~dp0"
if not exist "proj.win32\Release.win32\IAQ.exe" (
  echo The prebuilt player was not found. Run run-windows.cmd to build it.
  exit /b 1
)
start "" /D "%CD%\proj.win32\Release.win32" "%CD%\proj.win32\Release.win32\IAQ.exe"
