@echo off
setlocal DisableDelayedExpansion
cd /d "%~dp0"
if not defined ANDROID_HOME if defined ANDROID_SDK_ROOT set "ANDROID_HOME=%ANDROID_SDK_ROOT%"
if not defined ANDROID_HOME set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
call setup-android.cmd --check
if errorlevel 1 exit /b 1
set "PATH=%JAVA_HOME%\bin;%PATH%"
set "ANDROID_SDK_ROOT=%ANDROID_HOME%"
if defined ANDROID_NDK_HOME set "ANDROID_NDK_HOME=%ANDROID_HOME%\ndk\19.0.5232133"
call gradlew.bat "-Dorg.gradle.java.home=%JAVA_HOME%" :app:assembleDebug %*
if errorlevel 1 exit /b 1
echo Debug output: "%CD%\proj.android\app\build\outputs"
exit /b 0
