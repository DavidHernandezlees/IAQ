#include "AppDelegate.h"
#include "cocos2d.h"
#include "platform/android/jni/JniHelper.h"
USING_NS_CC;

namespace {
class AndroidGame final : public AppDelegate {
public:
    bool applicationDidFinishLaunching() override {
        // JNI_OnLoad runs before Cocos2dxHelper installs the Java class loader.
        // Read the verified OBB's private extraction path on the GL thread.
        auto files = FileUtils::getInstance();
        const auto root = JniHelper::callStaticStringMethod(
            "com/iceadventurequest/game/GameActivity", "getGameAssetsPath");
        if (!root.empty()) files->addSearchPath(root, true);
        // The embedded APK keeps the standard assets/ search path.
        if (!files->isFileExist("original-index.txt") || !files->isFileExist("dialog/GameScene.csb")) {
            __android_log_print(ANDROID_LOG_ERROR, "IAQ", "Campaign or game scene missing");
            return false;
        }
        return AppDelegate::applicationDidFinishLaunching();
    }
};
}

void cocos_android_app_init(JNIEnv*) {
    new AndroidGame();
}

extern "C" JNIEXPORT void JNICALL Java_com_iceadventurequest_game_GameActivity_scrollWheel(
    JNIEnv *, jclass, jfloat x, jfloat y, jfloat ticks) {
    auto director = Director::getInstance();
    auto view = director->getOpenGLView();
    if (!view || view->getScaleX() <= 0 || view->getScaleY() <= 0) return;
    const auto frame = view->getFrameSize();
    const auto viewport = view->getViewPortRect();
    EventMouse event(EventMouse::MouseEventType::MOUSE_SCROLL);
    event.setCursorPosition((x * frame.width - viewport.origin.x) / view->getScaleX(),
                            (y * frame.height - viewport.origin.y) / view->getScaleY());
    event.setScrollData(0, -ticks);
    director->getEventDispatcher()->dispatchEvent(&event);
}
