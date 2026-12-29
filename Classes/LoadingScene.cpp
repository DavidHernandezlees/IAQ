#include "LoadingScene.h"
#include "Interface.h"
#include "MainMenuScene.h"
#include "editor-support/cocostudio/ActionTimeline/CSLoader.h"
#include <algorithm>

using namespace cocos2d;

namespace {
constexpr float fillPerSecond = 100.0f;
}

bool LoadingScene::init() {
    if (!Scene::init()) return false;

    const auto data = FileUtils::getInstance()->getDataFromFile("dialog/SplashScene.csb");
    auto layout = data.isNull() ? nullptr : CSLoader::createNode(data);
    if (layout) {
        bar = dynamic_cast<ui::LoadingBar*>(layout->getChildByName("loadingbar"));
    }
    if (!bar) {
        CCLOG("LoadingScene: missing SplashScene.csb or its loadingbar widget");
        return false;
    }

    // Keep the original progress widget, but compose the splash on the
    // same wide snowfield used by the title instead of cropping the mascots.
    layout->getChildByName("loadingScene_1")->setVisible(false);
    auto field = Sprite::create(gameUI::boardBackground(1));
    if (!field) return false;
    gameUI::fitBackdrop(field);
    addChild(field);
    const float middle = gameUI::designWidth / 2;
    gameUI::picture(this, "title-logo.png", middle, 436, 660);
    auto track = layout->getChildByName("Image_2");
    track->setPosition(middle, 168);
    track->setScale(.85f, .62f);
    bar->setPosition(track->getPosition());
    bar->setScale(track->getScaleX(), track->getScaleY());
    addChild(layout);
    bar->setPercent(0.0f);

    textures = {
        "spine/fengmian_logo.webp", "images/plist/img_candy.webp", "images/plist/img_target.webp",
        "images/plist/img_atlas2.webp", "images/plist/map.webp", gameUI::boardBackground(1)
    };
    scheduleUpdate();
    return true;
}

void LoadingScene::update(float dt) {
    // Reaching here on the following frame lets the full bar be drawn once.
    if (displayedPercent >= 100.0f) {
        unscheduleUpdate();
        Director::getInstance()->replaceScene(MainMenuScene::create());
        return;
    }

    if (!waiting && !failed && completed < textures.size()) {
        loadNextTexture();
    }
    const float actualPercent = textures.empty() ? 100.0f : 100.0f * completed / textures.size();
    displayedPercent = std::min(actualPercent, displayedPercent + fillPerSecond * dt);
    bar->setPercent(displayedPercent);
}

void LoadingScene::loadNextTexture() {
    // A cached image can call back immediately, so set waiting before requesting it.
    waiting = true;
    auto cache = Director::getInstance()->getTextureCache();
    cache->addImageAsync(textures[completed], [this](Texture2D* texture) {
        waiting = false;
        if (texture) {
            ++completed;
        } else {
            CCLOG("LoadingScene: could not load %s", textures[completed].c_str());
            failed = true;
            showRetry();
        }
    });
}

void LoadingScene::showRetry() {
    auto button = MenuItemLabel::create(
        Label::createWithSystemFont("Load failed - tap to retry", "sans-serif", 29),
        [this](Ref* sender) {
            static_cast<MenuItem*>(sender)->setEnabled(false);
            getChildByName("retryMenu")->removeFromParent();
            failed = false; // Next update retries the same texture.
        });
    auto menu = Menu::create(button, nullptr);
    menu->setName("retryMenu");
    menu->setPosition(gameUI::designWidth / 2, 88.f);
    addChild(menu, 1);
}

void LoadingScene::onExit() {
    // Cocos2d-x 3.10 identifies pending requests by filename.
    if (waiting && completed < textures.size())
        Director::getInstance()->getTextureCache()->unbindImageAsync(textures[completed]);
    Scene::onExit();
}
