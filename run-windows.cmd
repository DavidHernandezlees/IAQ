@echo off
setlocal
cd /d "%~dp0"
set "MSBUILD=%ProgramFiles(x86)%\MSBuild\14.0\Bin\MSBuild.exe"
if not exist "%MSBUILD%" set "MSBUILD=%ProgramFiles%\MSBuild\14.0\Bin\MSBuild.exe"
if not exist "%MSBUILD%" (
  echo Install Visual Studio 2015 Update 3 with Common Tools for Visual C++ and Windows 8.1 SDK.
  exit /b 1
)
set "CFG=Release"
if /I "%~1"=="Debug" set "CFG=Debug"
set "CL=/MP4 %CL%"
"%MSBUILD%" "proj.win32\IAQ310.sln" /m:1 /nr:false /p:Configuration=%CFG% /p:Platform=Win32 /p:VisualStudioVersion=14.0 /v:minimal
if errorlevel 1 exit /b 1
if /I "%~1"=="--build-only" exit /b 0
if /I "%~2"=="--build-only" exit /b 0
start "" /D "%CD%\proj.win32\%CFG%.win32" "%CD%\proj.win32\%CFG%.win32\IAQ.exe"
