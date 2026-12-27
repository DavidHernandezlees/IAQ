@echo off
setlocal
if not defined COCOS310_ROOT set "COCOS310_ROOT=C:\Cocos\Cocos2d-x\cocos2d-x-3.10"
if not defined VS140COMNTOOLS set "VS140COMNTOOLS=%ProgramFiles(x86)%\Microsoft Visual Studio 14.0\Common7\Tools\"
call "%VS140COMNTOOLS%..\..\VC\vcvarsall.bat" x86
if errorlevel 1 exit /b 1
set "E=%COCOS310_ROOT%"
cl /nologo /EHsc /O2 /MD /DWIN32 /DNDEBUG /D_WINDOWS /D_USE_MATH_DEFINES /DGL_GLEXT_PROTOTYPES /D_CRT_SECURE_NO_WARNINGS /D_SCL_SECURE_NO_WARNINGS /I"%E%" /I"%E%\cocos" /I"%E%\cocos\base" /I"%E%\cocos\platform" /I"%E%\cocos\platform\win32" /I"%E%\cocos\editor-support" /I"%E%\cocos\audio\include" /I"%E%\extensions" /I"%E%\external" /I"%E%\external\chipmunk\include\chipmunk" /I"%E%\external\Box2D\include" /I"%E%\external\win32-specific\gles\include\OGLES" /I"%E%\external\glfw3\include\win32" "%~dp0compiler.cpp" "%E%\prebuilt\win32\libcocos2d_2015.lib" /Fe:compiler.exe /link /LIBPATH:"%E%\prebuilt\win32"
exit /b %errorlevel%

