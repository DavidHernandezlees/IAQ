#pragma once
#include "Interface.h"
#include <cmath>
#include <memory>
#if CC_TARGET_PLATFORM == CC_PLATFORM_ANDROID
#include "platform/android/jni/JniHelper.h"
#elif CC_TARGET_PLATFORM == CC_PLATFORM_WIN32
#include "base/ccUTF8.h"
#include <ShlObj.h>
#pragma comment(lib, "shell32.lib")
#endif

namespace interior {

// Render only the room subtree. Toolbars, balances and notices are siblings.
// Finish the render before returning so a navigation tap cannot invalidate
// the draw commands, and report success only after the PNG was written.
inline std::string saveRoomPhoto(cocos2d::Node *room, cocos2d::Size size) {
    using namespace cocos2d;
    const std::string error = gameUI::tr("roomPhotoFailed");
    if (!room || size.width < 1 || size.height < 1) return error;
    auto target = RenderTexture::create(int(std::ceil(size.width)), int(std::ceil(size.height)),
                                        Texture2D::PixelFormat::RGBA8888, GL_DEPTH24_STENCIL8);
    if (!target) return error;
    target->beginWithClear(1, 1, 1, 1, 1, 0);
    room->visit();
    target->end();
    Director::getInstance()->getRenderer()->render();
    std::unique_ptr<Image> photo(target->newImage());
    if (!photo || !photo->getData()) return error;

    auto files = FileUtils::getInstance();
    std::string path, location;
#if CC_TARGET_PLATFORM == CC_PLATFORM_ANDROID
    const char *activity = "com.iceadventurequest.game.GameActivity";
    path = JniHelper::callStaticStringMethod(activity, "roomPhotoPath");
    if (path.empty()) return error;
#elif CC_TARGET_PLATFORM == CC_PLATFORM_WIN32
    wchar_t pictures[MAX_PATH] = {};
    std::string base;
    if (FAILED(SHGetFolderPathW(nullptr, CSIDL_MYPICTURES | CSIDL_FLAG_CREATE,
                                nullptr, SHGFP_TYPE_CURRENT, pictures)) ||
        !StringUtils::UTF16ToUTF8(std::u16string(pictures, pictures + wcslen(pictures)), base))
        return error;
    const std::string dir = base + "/IAQ/";
    if (!files->createDirectory(dir)) return error;
    SYSTEMTIME now;
    GetLocalTime(&now);
    char stamp[64];
    sprintf_s(stamp, "Room-%04u%02u%02u-%02u%02u%02u-%03u",
              now.wYear, now.wMonth, now.wDay, now.wHour, now.wMinute, now.wSecond, now.wMilliseconds);
    path = dir + stamp + ".png";
    for (int n = 2; files->isFileExist(path); ++n)
        path = dir + stamp + "-" + std::to_string(n) + ".png";
    location = "Pictures/IAQ";
#else
    return error;
#endif
    if (!photo->saveToFile(path, true) || files->getFileSize(path) <= 0) {
        files->removeFile(path);
        return error;
    }
#if CC_TARGET_PLATFORM == CC_PLATFORM_ANDROID
    location = JniHelper::callStaticStringMethod(activity, "publishRoomPhoto");
    files->removeFile(path);
    if (location.empty()) return error;
#endif
    return gameUI::tr("roomPhotoSaved") + " " + location;
}

} // namespace interior
