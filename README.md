# Ice Adventure Quest

Ice Adventure Quest is a C++ match-three game built on Cocos2d-x 3.10. Swap gems, clear level goals, and unlock seven rooms to furnish in Pet Home. The campaign uses a portrait layout. Pet Home also supports landscape.

![Title screen, Snowy Village trail map, and first puzzle in Ice Adventure Quest](docs/gameplay.jpg)

This source port is based on [IceAdventureQuest 1.11.0](https://github.com/DavidHernandezlees/IceAdventureQuest/commit/411f20da522e88ac579816bfaf8071ea7df2ab79). It includes the engine source, native dependencies, runtime assets, 259 editable Cocos Studio documents, and the Gradle wrapper. The campaign index enables 951 of the 3,380 level definitions. See the [gameplay and level guide](docs/GAMEPLAY.md) for the supported mechanics, room unlocks, and remaining level work.

## Build on Windows

Install **Visual Studio 2015 Update 3** with **Common Tools for Visual C++ 2015** (v140) and the **Windows 8.1 SDK**. The Windows game targets **Win32**, including on 64-bit Windows. Use a short, writable path and keep the checkout folder named `IAQ310` so Cocos can import it.

From Command Prompt, choose a location where the destination folder does not already exist.

```bat
git clone https://github.com/DavidHernandezlees/IAQ.git IAQ310
cd IAQ310
run-windows.cmd
```

The first run compiles the engine and game, copies the assets, and starts the Release build. To work in Visual Studio, open [proj.win32/IAQ310.sln](proj.win32/IAQ310.sln), set **IAQ** as the startup project, choose **Release | Win32**, and press **F5**. The solution builds all six projects without a separate CMake installation.

| Task | Command from the project root |
| --- | --- |
| Build without launching | `run-windows.cmd --build-only` |
| Build and run Debug | `run-windows.cmd Debug` |
| Launch an existing Release build | `play-windows.cmd` |
| Check startup using a separate test save | `test-windows.cmd` |

The smoke test writes `proj.win32\Release.win32\IAQ-smoke.log`. Rebuild after changing game code or runtime resources. If Windows reports a missing Visual C++ runtime DLL, install the Visual C++ 2015 **x86** redistributable.

If the Release build stops with `LNK1101: incorrect MSPDB140.DLL version`, open a new Command Prompt in the checkout and run the following commands. This skips linker debug symbols for this session. Close the prompt afterward to restore the default settings. For a build with debug symbols, repair the Visual C++ 2015 toolset.

```bat
set "_LINK_=/DEBUG:NONE"
run-windows.cmd --build-only && test-windows.cmd
```

## Edit a scene in Cocos Studio 3.10

1. In **Cocos → Import Project**, select the **IAQ310** folder containing [IAQ310.ccs](IAQ310.ccs) and [IAQ310.cfg](IAQ310.cfg). You can also double-click `IAQ310.ccs` directly.
2. In **Resources**, expand **dialog** and open **GameScene.csd**. Keep widget names and parent paths intact. C++ uses them to find the controls.
3. Save and publish in **CSB binary** format to `studio-publish/`. Use Python 3.9 or later to preview the import, then apply it and rebuild.

```bat
python tools\studio\import_scene.py dialog/GameScene.csb
python tools\studio\import_scene.py dialog/GameScene.csb --apply
run-windows.cmd
```

**If Cocos reports “Invalid file format,”** check the folder name. The importer looks for matching project and configuration filenames. If you downloaded a ZIP, rename the extracted `IAQ-main` folder to `IAQ310`. Select the project root, one level above `cocosstudio/`. The older `IAQ.ccs` and `IAQ.cfg` remain for compatibility. Use the `IAQ310` pair consistently for new edits.

The editor reads `cocosstudio/`, while the game loads `Resources/`. The importer backs up the previous runtime file before replacing it. Two optional pet puzzles lack original atlas entries and retain their existing runtime binaries. See the [Studio guide](tools/studio/README.md) for the details.

## Build for Android

In Cocos 3.10, click the green **Open** button next to IAQ310. Cocos looks for [proj.android-studio](proj.android-studio/). Keep that folder beside `proj.android`. Both entry points use the same game files. Select **app** in Android Studio to run the game.

You can also open the repository root directly in **Android Studio 4.2.2**. Set `JAVA_HOME` to JDK 8 and `ANDROID_HOME` to the Android SDK. The wrapper uses Gradle 7.2 and Android Gradle Plugin 4.2.2.

| Component | Required version |
| --- | --- |
| Compile / target / minimum SDK | 30 / 27 / 23 |
| SDK Build Tools | 30.0.3 |
| Android NDK | r19 (19.0.5232133) |
| CMake | 3.10.2 (3.10.2.4988404) |
| Supported ABIs | armeabi-v7a and x86 (32-bit) |

```bat
setup-android.cmd --check
build-android.cmd
```

The default debug build produces an APK and its matching OBB. Use `build-android.cmd -PembedGameAssets` for a single APK. A 64-bit-only device cannot run these builds. See [Android setup and installation](docs/ANDROID-3.10.md) for offline preparation, output paths, and device checks. The full Android build and device launch still need verification.

## Project guide

| Directory | What to edit |
| --- | --- |
| [Classes](Classes/) | C++ gameplay, scenes, rewards, and Pet Home |
| [Resources](Resources/) | Runtime scenes, artwork, music, and [campaign order](Resources/original-index.txt) |
| [cocosstudio](cocosstudio/) | Editable scenes and preview textures |
| [engine](engine/) | Cocos2d-x 3.10, native libraries, and the matching Spine 3.7 runtime |
| [content](content/) and [house tools](tools/house/README.md) | Room layouts, furniture, finishes, and catalog generation |
| [backend](backend/README.md) | Optional Node.js and MySQL service. The game saves locally by default. |

Run `edit-house.cmd` with Python and Tk to open the catalog editor. If you edit the catalog JSON manually, run `python tools\house\generate_header.py` before rebuilding.

## Tests

Run these checks from the repository root with Python 3.9 or later.

```bat
python tools\studio\audit.py
python tests\house_layout_test.py
```

For campaign, puzzle, and reward tests, use a VS 2015 Developer Command Prompt with CMake 3.10.2 on the path.

```bat
mkdir build-rules
cd build-rules
cmake -G "Visual Studio 14 2015" -A Win32 ../tests
cmake --build . --config Release
ctest -C Release --output-on-failure
```

## Third-party notices

See [engine/licenses](engine/licenses/), including the [Cocos2d-x license](engine/licenses/LICENSE_cocos2d-x.txt) and the [Spine runtime notices](engine/licenses/LICENSE_spine.txt). Keep credentials, signing keys, local SDK paths, and backend environment files outside version control.
