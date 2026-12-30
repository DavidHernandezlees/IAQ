# Android Studio 4.2.2 build

Open the **IAQ310 root** in Android Studio. The settings file there includes both the game and the Cocos Java library. Use a short path such as `C:\IAQ310` to avoid Windows path-length failures when CMake creates native objects. Keep the included engine and Gradle wrapper together with the project.

## Opening from Cocos 3.10

The green **Open** button for a C++ project opens `proj.android-studio/`. Its [settings file](../proj.android-studio/settings.gradle) keeps that directory as Android Studio's Gradle root. Both entry points load the same [build script](../build.gradle), `:app` and `:cocos-android` modules. Choose **app** to run IAQ.

If sync reports that the parent directory “is not included in this build,” check that the nested settings file keeps its own project directory and sets `rootProject.buildFileName = '../build.gradle'`. Then select **File > Sync Project with Gradle Files**. Keep the command-line build in the IAQ310 root.

If Cocos reports that it cannot open the folder, restore the complete `proj.android-studio/` directory beside `proj.android/`. Keep the app sources in `proj.android/app/`. If you update Gradle, keep the wrapper files and `gradle.properties` in the two entry points in sync.

If the SDK is only configured inside Android Studio, make sure the project root has a `local.properties` file with the same `sdk.dir` as `proj.android-studio/local.properties`. Both files are local to your computer and excluded from Git.

## Tools

| Setting | Value |
| --- | --- |
| Gradle distribution | 7.2 via the included wrapper |
| Android Gradle plugin | 4.2.2 |
| Build JDK | JDK 8 (1.8), 64-bit |
| Compile SDK / target SDK / minimum SDK | 30 / 27 / 23 |
| Android SDK Build Tools | 30.0.3 |
| NDK | r19, side-by-side package 19.0.5232133 |
| CMake | 3.10.2, SDK package 3.10.2.4988404 |
| Native library | libiaqgame.so with static libc++ |
| CPU support | armeabi-v7a and x86 |

Set `JAVA_HOME` to the JDK 8 folder and `ANDROID_HOME` to the Android SDK. In Android Studio, select the same JDK as the Gradle JDK and keep the project wrapper selected. The IDE can run on its bundled JVM. On SDK Manager's SDK Tools tab, select **Show Package Details** to choose exact versions. If local.properties exists, check that its sdk.dir matches ANDROID_HOME. An old ndk.dir pointing to a different NDK will interfere with the selected side-by-side package.

## Windows commands

Run these from the project root in Command Prompt.

| Command | Purpose |
| --- | --- |
| `setup-android.cmd` | Checks local files without installing anything. |
| `setup-android.cmd --install` | Uses an installed Android SDK command-line tools package to request the listed Android SDK components. Requires connectivity and may prompt for Android licenses. |
| `build-android.cmd` | Builds a debug APK and its matching OBB for both ABIs. |
| `build-android.cmd -PgameAbi=armeabi-v7a` | Builds only the ARMv7 client. Use `x86` for a 32-bit Intel emulator. |
| `build-android.cmd -PembedGameAssets` | Includes the game files directly in the APK. Useful for running from Android Studio without installing an OBB. |
| `build-android.cmd --offline` | Builds from cached dependencies after a successful connected build. |
| `run-android.cmd` | Selects a supported ABI, builds, verifies the APK and OBB together, installs them on the connected device, and launches the game. |

The installer requires sdkmanager to be present. If that tool requires a newer Java version, set `IAQ_SDKMANAGER_JAVA_HOME` for the installer only. Gradle keeps using JDK 8. The first wrapper run downloads Gradle 7.2 and the first sync retrieves the Android plugin and dependencies. For an offline machine, transfer the installed SDK, JDK, and the populated Gradle user home, including **wrapper/dists** and **caches**, after a successful build. Open the root project and select offline mode.

## Installation and verification

For **Android Studio 4.2.2**, sync Gradle, select **app** and a device, then click **Run**. Studio debug builds include the game resources inside the APK. An existing split installation with the same signing key can be updated in place. Leave the app installed to keep saved progress.

The default **command-line** build produces two files under `proj.android\app\build\outputs`.

- `apk\debug\app-debug.apk`
- `obb\debug\main.27.com.iceadventurequest.frosttrail.obb`

For a manual installation, install the APK and copy the matching OBB to `Android/obb/com.iceadventurequest.frosttrail/main.27.com.iceadventurequest.frosttrail.obb` on shared storage. An OBB from another build can have the same filename and a different checksum. If **Game files unavailable** appears, check the path and available storage, replace the OBB with the one from the same build, then tap **Retry**.

Release builds default to split delivery. To override packaging, use `-PembedGameAssets` or `-PembedGameAssets=true` for a standalone APK and `-PembedGameAssets=false` for an APK plus OBB. The same property in Gradle properties overrides the Studio default. The `run-android.cmd` installer always requests a split build and checks the pair before installation. Both modes write to the same APK path, so an OBB remaining from a previous build may be stale.

The APK records the expansion's name, size, and SHA-256. At launch, the game verifies the OBB in the application's Android/obb folder. Cocos 3.10 reads ordinary files, so the first launch expands the verified archive under the application's private no-backup directory. Reserve about 125 MB of extra space plus filesystem overhead. A changed archive needs space for both the old and new copies until the new one is ready. The game preserves saves separately. Embedded builds use APK assets directly.

Verify the full archive contents with Python 3 after building.

```cmd
python tests\check_resource_apk.py proj.android\app\build\outputs\apk\debug\app-debug.apk
```

The project keeps the original package ID and version code 27. A device with a newer release or a different signing key may reject installation. Use a separate test device or a preview ID such as `build-android.cmd -PresourcePreview -PembedGameAssets` and install that APK manually to keep existing saves intact. The installation script targets the standard package.

Cocos 3.10's supplied native libraries support 32-bit ARM and x86. A 64-bit device needs a compatible 32-bit runtime. The optional AdMob 24 source remains separate because it requires a newer compile SDK. The SDK 30 configuration uses the existing no-ads implementation. The Play Billing dependency and its public-key setting remain available.

## Validation

On Windows, Android Studio 4.2.2 synced `proj.android-studio/` with Gradle 7.2. The **Run** action updated an existing installation on an Android 9 x86 emulator without an OBB prompt. Both the chandelier and wall TV appeared in the shop and could be previewed in the saved Lounge. The standalone APK passed the resource check for 4,491 files and 951 indexed stages.

Before the four new furniture textures were added, the separate APK and OBB build completed for both `armeabi-v7a` and `x86`. Package checks confirmed version code 27, landscape orientation and 4,487 resource files in that expansion.

The Gradle ZIP and checksum tasks also ran independently on a host with Gradle 8.9. The Java expansion reader compiled against the Java 8 API, unpacked all 4,487 source resources byte-for-byte, reused a verified expansion and rejected a changed checksum, an unsafe archive path and an unsupported compression method.
