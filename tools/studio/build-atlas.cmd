@echo off
setlocal
if not defined COCOS310_ROOT set "COCOS310_ROOT=C:\Cocos\Cocos2d-x\cocos2d-x-3.10"
if not defined VS140COMNTOOLS set "VS140COMNTOOLS=%ProgramFiles(x86)%\Microsoft Visual Studio 14.0\Common7\Tools\"
call "%VS140COMNTOOLS%..\..\VC\vcvarsall.bat" x86
if errorlevel 1 exit /b 1
set "LIBS=%COCOS310_ROOT%\prebuilt\win32"
cl /nologo /EHsc /O2 /MD /I"%COCOS310_ROOT%\external\webp\include\win32" /I"%COCOS310_ROOT%\external\png\include\win32" /I"%COCOS310_ROOT%\external\zlib\include" "%~dp0atlas.cpp" "%LIBS%\libwebp.lib" "%LIBS%\libpng-2015.lib" "%LIBS%\libzlib.lib" /Fe:atlas.exe
exit /b %errorlevel%
