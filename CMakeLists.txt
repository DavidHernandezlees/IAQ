cmake_minimum_required(VERSION 3.10.2)
project(IceAdventureQuest LANGUAGES C CXX)
set(COCOS2DX_ROOT_PATH "${CMAKE_CURRENT_SOURCE_DIR}/engine")
include(cmake/HouseCatalog.cmake)
set(GAME_SOURCES
    Classes/AppDelegate.cpp Classes/Campaign.cpp Classes/Puzzle.cpp
    Classes/OriginalBoard.cpp Classes/OriginalLevel.cpp Classes/LevelRules.cpp
    Classes/Rewards.cpp Classes/RewardStore.cpp Classes/MapFeatures.cpp
    Classes/InteriorRoom.cpp Classes/InteriorView.cpp Classes/HouseShell.cpp
    Classes/RoomDesign.cpp Classes/GameScene.cpp Classes/MainMenuScene.cpp
    Classes/LoadingScene.cpp Classes/Interface.cpp)
if(ANDROID)
    include(cmake/Android310.cmake)
elseif(WIN32 AND MSVC)
    if(NOT CMAKE_SIZEOF_VOID_P EQUAL 4)
        message(FATAL_ERROR "Use the Win32 platform with Visual Studio 14 2015.")
    endif()
    # The supplied 3.10 solution builds the complete Win32 engine from source.
    # Delegate to its project references so VS and CMake use the same libraries.
    set(IAQ_NATIVE_SOLUTION "${CMAKE_CURRENT_SOURCE_DIR}/proj.win32/IAQ310.sln")
    find_program(IAQ_MSBUILD MSBuild.exe
        HINTS "C:/Program Files (x86)/MSBuild/14.0/Bin" "C:/Program Files/MSBuild/14.0/Bin")
    if(NOT IAQ_MSBUILD)
        message(FATAL_ERROR "Install VS 2015 with the Visual C++ tools or set IAQ_MSBUILD.")
    endif()
    add_custom_target(IceAdventureQuest ALL
        COMMAND "${IAQ_MSBUILD}" "${IAQ_NATIVE_SOLUTION}"
                /m:1 /nr:false /p:Configuration=$<IF:$<CONFIG:Debug>,Debug,Release>
                /p:Platform=Win32 /p:VisualStudioVersion=14.0
        SOURCES ${GAME_SOURCES} proj.win32/main.cpp
        VERBATIM)
    set_property(DIRECTORY PROPERTY VS_STARTUP_PROJECT IceAdventureQuest)
    set_property(TARGET IceAdventureQuest PROPERTY VS_DEBUGGER_COMMAND
        "${CMAKE_CURRENT_SOURCE_DIR}/proj.win32/$<IF:$<CONFIG:Debug>,Debug,Release>.win32/IAQ.exe")
else()
    message(FATAL_ERROR "Use Android NDK r19 or Visual Studio 2015 Win32. Standalone rules tests are in tests/.")
endif()
