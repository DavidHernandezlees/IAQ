#include "AppDelegate.h"
#include "MainMenuScene.h"
#include "GameScene.h"
#include "InteriorRoom.h"
#include <windows.h>
#include <cstdio>
#include <cstring>

namespace {
bool passed = false;
void report(const char *msg) {
    auto f = std::fopen("IAQ-smoke.log", "a");
    if (f) { std::fprintf(f,"%s\n",msg); std::fclose(f); }
}
class TestApp final : public AppDelegate {
public:
    bool applicationDidFinishLaunching() override {
        using namespace cocos2d;
        CreateDirectoryA("IAQ-test-save", nullptr);
        FileUtils::getInstance()->setWritablePath("IAQ-test-save/");
        report(cocos2dVersion());
        if (!AppDelegate::applicationDidFinishLaunching()) return false;
        auto director = Director::getInstance();
        report("View created");
        director->getScheduler()->schedule([this,director](float) {
            auto scene = director->getRunningScene();
            if (++ticks > 80) { report("Timed out"); director->end(); return; }
            if (!scene) return;
            switch (step) {
            case 0:
                if (!dynamic_cast<MainMenuScene*>(scene)) return;
                report("Title reached");
                break;
            case 1:
                director->replaceScene(GameScene::createStage(1));
                break;
            case 2:
                if (!dynamic_cast<GameScene*>(scene)) return;
                report("Level 1 reached");
                director->replaceScene(MainMenuScene::world(1));
                break;
            case 3:
                if (!dynamic_cast<MainMenuScene*>(scene)) return;
                report("Map reached");
                scene->addChild(InteriorRoom::create(1, []{}),100);
                break;
            case 4:
                report("Pet Home reached");
                passed = true;
                director->end();
                break;
            }
            ++step;
        }, this, .4f, false, "iaq310-smoke");
        return true;
    }
private:
    int ticks = 0, step = 0;
};
}

int WINAPI WinMain(HINSTANCE, HINSTANCE, LPSTR args, int) {
    if (args && std::strcmp(args, "--smoke-test")==0) {
        SetErrorMode(SEM_FAILCRITICALERRORS | SEM_NOGPFAULTERRORBOX);
        _putenv_s("IAQ_AUTOTEST","1");
        if (auto f = std::fopen("IAQ-smoke.log", "w")) std::fclose(f);
        TestApp app;
        int result = cocos2d::Application::getInstance()->run();
        report(passed && !result ? "PASS" : "FAIL");
        return result ? result : (passed ? 0 : 2);
    }
    AppDelegate application;
    return cocos2d::Application::getInstance()->run();
}
