@echo off
setlocal DisableDelayedExpansion
cd /d "%~dp0"
if not defined ANDROID_HOME if defined ANDROID_SDK_ROOT set "ANDROID_HOME=%ANDROID_SDK_ROOT%"
if not defined ANDROID_HOME set "ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk"
echo Android SDK: "%ANDROID_HOME%"
if /I "%~1"=="--install" goto install
if /I "%~1"=="--check" goto check
echo Running a read-only tool check. Use setup-android.cmd --install to request missing SDK components.
goto check

:install
set "SDKMANAGER=%ANDROID_HOME%\cmdline-tools\latest\bin\sdkmanager.bat"
if not exist "%SDKMANAGER%" for /d %%D in ("%ANDROID_HOME%\cmdline-tools\*") do if exist "%%~fD\bin\sdkmanager.bat" set "SDKMANAGER=%%~fD\bin\sdkmanager.bat"
if not exist "%SDKMANAGER%" if exist "%ANDROID_HOME%\tools\bin\sdkmanager.bat" set "SDKMANAGER=%ANDROID_HOME%\tools\bin\sdkmanager.bat"
if not exist "%SDKMANAGER%" (
  echo Android SDK command-line tools were not found. Use Android Studio's SDK Manager.
  echo Select API 30, Build Tools 30.0.3, NDK 19.0.5232133 and CMake 3.10.2.
  exit /b 1
)
rem A recent sdkmanager might need its own JVM. Do not change the build JDK.
setlocal
if defined IAQ_SDKMANAGER_JAVA_HOME set "JAVA_HOME=%IAQ_SDKMANAGER_JAVA_HOME%"
call "%SDKMANAGER%" "--sdk_root=%ANDROID_HOME%" "platform-tools" "platforms;android-30" "build-tools;30.0.3" "ndk;19.0.5232133" "cmake;3.10.2.4988404"
if errorlevel 1 exit /b 1
endlocal

:check
set "MISSING="
if not defined JAVA_HOME goto nojava
if not exist "%JAVA_HOME%\bin\javac.exe" goto nojava
"%JAVA_HOME%\bin\javac.exe" -version 2>&1 | findstr /B /C:"javac 1.8." >nul
if errorlevel 1 goto nojava
goto sdk
:nojava
echo Set JAVA_HOME to a JDK 8 directory containing bin\javac.exe.
set "MISSING=1"
:sdk
for %%F in ("platforms\android-30\android.jar" "platforms\android-30\optional\org.apache.http.legacy.jar" "build-tools\30.0.3\aapt2.exe" "ndk\19.0.5232133\build\cmake\android.toolchain.cmake" "ndk\19.0.5232133\toolchains\llvm\prebuilt\windows-x86_64\bin\clang.exe" "cmake\3.10.2.4988404\bin\cmake.exe" "cmake\3.10.2.4988404\bin\ninja.exe") do (
  if not exist "%ANDROID_HOME%\%%~F" (
    echo Missing SDK component: %%~F
    set "MISSING=1"
  )
)
if not exist "%ANDROID_HOME%\platform-tools\adb.exe" echo ADB is missing. Building is possible but device installation needs platform-tools.
if defined MISSING exit /b 1
echo JDK 8 and the Android SDK build components are present.
exit /b 0
