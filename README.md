# Ice Adventure Quest

Ice Adventure Quest is a C++ match-three game built on Cocos2d-x 3.10. Clear levels to earn coins and unlock seven rooms to decorate. The campaign and Interior Design run in landscape on Android and Windows.

[Windows setup](#build-on-windows) · [Android setup](#build-for-android) · [Interior Design](#interior-design) · [Tests](#tests)

![Level 2 in landscape, with moves and goals on the left and boosters on the right](docs/IAQ-landscape.png)

This source port is based on [IceAdventureQuest 1.11.0](https://github.com/DavidHernandezlees/IceAdventureQuest/commit/411f20da522e88ac579816bfaf8071ea7df2ab79). It includes the engine source, native dependencies, runtime assets, 259 editable Cocos Studio documents, and the Gradle wrapper. The campaign index enables 951 of the 3,380 level definitions. See the [gameplay and level guide](docs/GAMEPLAY.md) for the supported mechanics, room unlocks, and remaining level work.

## Landscape gameplay

The board sits between the goals and move counter on the left and the boosters on the right. A gold border follows the playable tiles, including openings in irregular boards. [GameScene.cpp](Classes/GameScene.cpp) positions the controls at runtime, so the layout in Cocos Studio can look different.

When a line firework hits another rocket, the second rocket fires along its own row or column. [Puzzle.cpp](Classes/Puzzle.cpp) triggers each rocket once per wave and counts a shared tile only once where the lines cross.

The hammer clears a tile when the hammer head makes contact. During the end-of-level bonus, tiles convert without the bright flash or sparkling trail. The final star rating keeps its celebration.

![A red horizontal firework triggers a gold vertical firework](docs/IAQ-fireworks.png)

## Interior Design

Open **Interior Design** on the map and enter the Lounge. You start with one wooden chair. Six more rooms unlock as you clear levels 10 through 60. **Next up** suggests what to buy for each room, but you can furnish it in any order.

The **Furniture shop** has 50 pieces. Find **Chandelier** and **Wall TV** on the first page of **Recommended** or **All furniture**. Tap a design to preview it in your room before spending coins.

| Item | Classic | Mint | Atelier (level 5) | Placement |
| --- | ---: | ---: | ---: | --- |
| Chandelier | 120 coins | 240 coins | 340 coins | Slide one light along the ceiling. Storing or selling it restores the original lights. |
| Wall TV | 150 coins | 300 coins | 440 coins | Mount it on a free section of the back or side wall. A TV console is optional. |

**My items** lets you sell a purchased design for half the price you paid. The confirmation shows the refund and how many copies will be removed across all rooms. **Photo** saves a PNG of the room without the controls. See the [room guide](docs/GAMEPLAY.md#interior-design) for save locations, room unlocks and placement controls.

![In-game photo of the Lounge with sage wallpaper, the Classic chandelier and a wall-mounted TV](docs/IAQ-interior.png)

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

1. In Cocos 3.10, choose **Import Project** and select the **IAQ310** folder containing [IAQ310.ccs](IAQ310.ccs) and [IAQ310.cfg](IAQ310.cfg). You can also double-click `IAQ310.ccs` directly.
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

**Android Studio** includes the game resources in the debug APK by default. Sync Gradle, select **app** and your device, then click **Run**. No OBB copy is needed.

**Command Prompt** produces a split build by default. Connect one compatible device with USB debugging enabled and run `run-android.cmd` to build, install both files, and launch the game. For a manual install, use the APK and OBB from the same build.

| File | Path from the project root |
| --- | --- |
| APK | `proj.android\app\build\outputs\apk\debug\app-debug.apk` |
| OBB | `proj.android\app\build\outputs\obb\debug\main.27.com.iceadventurequest.frosttrail.obb` |

If a split build reports **Game files unavailable**, copy the matching OBB to the following path on the device's shared storage, then tap **Retry**.

```text
Android/obb/com.iceadventurequest.frosttrail/main.27.com.iceadventurequest.frosttrail.obb
```

For a single APK, run `build-android.cmd -PembedGameAssets`. For a 32-bit x86 emulator, use `build-android.cmd -PgameAbi=x86`. A 64-bit-only device cannot run these builds. See the [Android guide](docs/ANDROID-3.10.md) for offline setup and verification.

## Disk space after building

The first build compiles the bundled engine. Visual Studio object files and Android native build caches can add several gigabytes. Git excludes these files and the generated APK, OBB and Windows executable. Keep the matching APK and OBB together outside the build directory before cleaning.

Use **Build > Clean Solution** in Visual Studio and `gradlew.bat :app:clean` at the project root for Android. Rebuild before using `play-windows.cmd` again if you cleaned Release. Keep `engine/`, `Resources/` and `cocosstudio/` in the checkout.

## Project guide

| Directory | What to edit |
| --- | --- |
| [Classes](Classes/) | C++ gameplay, scenes, rewards, and Interior Design |
| [Resources](Resources/) | Runtime scenes, artwork, music, and [campaign order](Resources/original-index.txt) |
| [cocosstudio](cocosstudio/) | Editable scenes and preview textures |
| [engine](engine/) | Cocos2d-x 3.10, native libraries, and the matching Spine 3.7 runtime |
| [content](content/) and [house tools](tools/house/README.md) | Room layouts, furniture, finishes, and catalog generation |
| [backend](backend/README.md) | Optional Node.js and MySQL service. The game saves locally by default. |

Run `edit-house.cmd` with Python and Tk to open the catalog editor. If you edit the catalog JSON manually, run `python tools\house\generate_header.py` before rebuilding.

## Tests

The VS 2015 gameplay tests covered 53,506 simulated turns across 951 campaign levels, plus 18 custom levels. Windows room tests covered placement in all seven rooms, buying and selling furniture, and restoring saved designs. The Android Studio debug build launched on an x86 emulator, where both new shop items were previewed with an existing save.

Run these checks from the repository root with Python 3.9 or later.

```bat
python tools\studio\audit.py
python tests\house_layout_test.py
```

After building for Android, verify the packaged resources against the checkout. For a split build, keep the matching OBB in the Gradle output folder.

```bat
python tests\check_resource_apk.py proj.android\app\build\outputs\apk\debug\app-debug.apk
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
