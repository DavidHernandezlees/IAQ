# Native layer for the supplied Cocos2d-x 3.10 distribution.
# This file is included from the IAQ root after GAME_SOURCES is defined.
# The engine's original CMake target builds a desktop sample. Import only its
# Android source lists here and compile the C++ sources against NDK r19 libc++.
if(NOT ANDROID_ABI MATCHES "^(armeabi-v7a|x86)$")
    message(FATAL_ERROR "Cocos2d-x 3.10 ships 32-bit Android libraries. Choose armeabi-v7a or x86.")
endif()
if(NOT COCOS2DX_ROOT_PATH)
    set(COCOS2DX_ROOT_PATH "${CMAKE_CURRENT_SOURCE_DIR}/engine")
endif()
if(NOT ANDROID_NDK)
    set(ANDROID_NDK "${CMAKE_ANDROID_NDK}")
endif()
# AGP's CMake 3.10 server uses this field when collecting native libraries.
# r19 Clang normally infers it from the compiler path.
if(NOT CMAKE_SYSROOT)
    get_filename_component(_bin "${CMAKE_C_COMPILER}" DIRECTORY)
    get_filename_component(_llvm "${_bin}" DIRECTORY)
    if(IS_DIRECTORY "${_llvm}/sysroot")
        set(CMAKE_SYSROOT "${_llvm}/sysroot")
    endif()
endif()
set(_cpu "${ANDROID_NDK}/sources/android/cpufeatures")
if(NOT EXISTS "${_cpu}/cpu-features.c")
    message(FATAL_ERROR "Missing NDK cpufeatures. Set the Android NDK to 19.0.5232133.")
endif()
set(_cc "${COCOS2DX_ROOT_PATH}/cocos")
set(_ext "${COCOS2DX_ROOT_PATH}/external")
set(_extensions "${COCOS2DX_ROOT_PATH}/extensions")

# Read only the literal LOCAL_SRC_FILES lists in the original Android.mk files.
# There is one conditional file, MathUtil.cpp. Use its portable implementation
# so the game also runs on ARMv7 hardware without NEON.
function(iaq310_android_files directory result)
    set(_mk "${directory}/Android.mk")
    set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS "${_mk}")
    file(READ "${_mk}" _text)
    string(REPLACE "\\\n" " " _text "${_text}")
    string(REPLACE [[$(MATHNEONFILE)]] "math/MathUtil.cpp" _text "${_text}")
    string(REGEX MATCHALL "LOCAL_SRC_FILES[ \t]*:=[^\n\r]*" _lists "${_text}")
    if(NOT _lists)
        message(FATAL_ERROR "No Android sources found in ${_mk}")
    endif()
    set(_files "")
    foreach(_row IN LISTS _lists)
        string(REGEX REPLACE "^LOCAL_SRC_FILES[ \t]*:=" "" _row "${_row}")
        separate_arguments(_names UNIX_COMMAND "${_row}")
        foreach(_name IN LISTS _names)
            get_filename_component(_file "${directory}/${_name}" ABSOLUTE)
            if(NOT EXISTS "${_file}" OR NOT _name MATCHES "[.](c|cc|cpp)$")
                message(FATAL_ERROR "Invalid Android source '${_name}' in ${_mk}")
            endif()
            list(APPEND _files "${_file}")
        endforeach()
    endforeach()
    set(${result} "${_files}" PARENT_SCOPE)
endfunction()

set(_engine_sources "")
foreach(_module cocos cocos/3d cocos/audio/android cocos/editor-support/cocostudio
                cocos/platform/android cocos/ui cocos/network extensions
                external/recast external/Box2D external/bullet)
    iaq310_android_files("${COCOS2DX_ROOT_PATH}/${_module}" _module_sources)
    list(APPEND _engine_sources ${_module_sources})
endforeach()

# The game uses Android's HTTP/downloader implementation, not the legacy
# C++ patcher or socket clients. Their 2016 binaries import bsd_signal, which
# is missing from the NDK link stubs at the app's minimum API level (23).
list(FILTER _engine_sources EXCLUDE REGEX "/(extensions/assets-manager/|network/(WebSocket|SocketIO)[.]cpp$)")

# IAQ's Spine files require the matching runtime shipped with the game.
file(GLOB _spine "${_cc}/editor-support/spine/*.c" "${_cc}/editor-support/spine/*.cpp")
if(NOT _spine)
    message(FATAL_ERROR "IAQ Spine runtime missing")
endif()
# Compile JNI callbacks in the shared object itself. Static archives could drop
# functions that are reached only from Java (onResume, touch events, etc.).
set(GAME_TARGET iaqgame)
add_library(iaqgame SHARED
    ${GAME_SOURCES}
    proj.android/app/src/main/cpp/main.cpp
    ${_engine_sources} ${_spine} "${_cpu}/cpu-features.c")
set_target_properties(iaqgame PROPERTIES
    CXX_STANDARD 14 CXX_STANDARD_REQUIRED ON
    C_STANDARD 99 C_STANDARD_REQUIRED ON)
target_compile_definitions(iaqgame PRIVATE ANDROID USE_FILE32API __STDC_LIMIT_MACROS=1
    $<$<CONFIG:Debug>:COCOS2D_DEBUG=1>)
target_compile_options(iaqgame PRIVATE
    $<$<COMPILE_LANGUAGE:CXX>:-fexceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-frtti>
    $<$<COMPILE_LANGUAGE:CXX>:-Wno-extern-c-compat>
    -Wno-deprecated-declarations)
target_include_directories(iaqgame PRIVATE
    Classes "${HOUSE_INCLUDE_DIR}" "${_cpu}"
    "${COCOS2DX_ROOT_PATH}" "${_cc}" "${_cc}/base" "${_cc}/2d"
    "${_cc}/platform" "${_cc}/platform/android" "${_cc}/audio/include" "${_cc}/audio/android"
    "${_cc}/editor-support" "${_cc}/editor-support/cocostudio/WidgetReader"
    "${_extensions}" "${_extensions}/GUI/CCControlExtension" "${_extensions}/GUI/CCScrollView"
    "${_ext}" "${_ext}/tinyxml2" "${_ext}/unzip" "${_ext}/edtaa3func"
    "${_ext}/chipmunk/include" "${_ext}/chipmunk/include/chipmunk"
    "${_ext}/xxhash" "${_ext}/ConvertUTF" "${_ext}/clipper"
    "${_ext}/poly2tri" "${_ext}/poly2tri/common" "${_ext}/poly2tri/sweep"
    "${_ext}/zlib/include" "${_ext}/freetype2/include/android/freetype2")

# Only the engine's C dependencies use the original static archives. None of
# the C++ libraries compiled with the removed GNU STL are loaded into the app.
set(_c_libraries "")
foreach(_lib chipmunk freetype jpeg png tiff webp z)
    set(_dir "${_lib}")
    if(_lib STREQUAL "freetype")
        set(_dir freetype2)
    elseif(_lib STREQUAL "z")
        set(_dir zlib)
    endif()
    set(_archive "${_ext}/${_dir}/prebuilt/android/${ANDROID_ABI}/lib${_lib}.a")
    if(NOT EXISTS "${_archive}")
        message(FATAL_ERROR "Missing native library ${_archive}")
    endif()
    list(APPEND _c_libraries "${_archive}")
    if(IS_DIRECTORY "${_ext}/${_dir}/include/android")
        target_include_directories(iaqgame PRIVATE "${_ext}/${_dir}/include/android")
    endif()
endforeach()
target_link_libraries(iaqgame PRIVATE
    -Wl,--start-group ${_c_libraries} -Wl,--end-group
    GLESv1_CM GLESv2 EGL OpenSLES android log dl m atomic)
