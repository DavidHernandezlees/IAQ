#include "InteriorRoom.h"
#include "InteriorView.h"
#include "InteriorShop.h"
#include "RoomCapture.h"
#include "HouseShell.h"
#include "Interface.h"
#include "RewardStore.h"
#include <algorithm>
#include <cmath>

USING_NS_CC;
namespace {
using gameUI::tr;
const char *themes[]={"roomChalet","roomAurora","roomSakura","roomCoast","roomManor"};
constexpr int shelfSize=8;
const char *styleKeys[] = {"roomPine","roomGlacier","roomEmber","roomLuxe"};
const Color4F navy(.124f,.195f,.176f,1), teal(.197f,.355f,.30f,1);
const Color4F paper(.965f,.949f,.910f,1), seafoam(.856f,.87f,.812f,1), white(1,.995f,.976f,1);
const Color3B ink(41,57,51), muted(70,86,75);
std::string clearLabel(int id) {
    return tr("roomClear")+" "+std::to_string(ice::roomSpecs[id].clearLevel);
}
// Draw at a fixed size inside the scaled globe so the lock and its level
// remain legible on neighboring rooms as well as on the selected room.
void padlock(Node *parent) {
    auto arch=DrawNode::create();
    parent->addChild(arch);
    const Color4F shadow(.44f,.21f,.10f,1), gold(1,.74f,.09f,1);
    for(int pass=0;pass<2;++pass) {
        Vec2 last(20,9);
        for(int i=0;i<=20;++i) {
            float angle=i*3.14159265f/20;
            Vec2 next(20*std::cos(angle),25+20*std::sin(angle));
            arch->drawSegment(last,next,pass?5:8,pass?white:shadow);
            last=next;
        }
        arch->drawSegment(last,{-20,9},pass?5:8,pass?white:shadow);
    }
    gameUI::panel(parent,-36,-28,72,49,shadow,11);
    gameUI::panel(parent,-33,-24,66,42,gold,9);
    gameUI::panel(parent,-30,6,60,10,Color4F(1,.91f,.45f,1),5);
    auto key=DrawNode::create();
    key->drawDot({0,0},7,shadow);
    key->drawSegment({0,0},{0,-13},4,shadow);
    parent->addChild(key);
}
Label *caption(Node *parent, const std::string &s,float size,float x,float y,float maxWidth,
               Color3B color = Color3B::WHITE) {
    auto text = gameUI::label(parent,s,size,x,y,color);
    text->setScale(std::min(1.f,maxWidth/std::max(1.f,text->getContentSize().width)));
    return text;
}
ui::Layout *hit(const Size &size,const std::function<void()> &action) {
    auto area = ui::Layout::create();
    area->setContentSize(size);
    area->setTouchEnabled(true);
    area->addClickEventListener([action](Ref *) { action(); });
    return area;
}
void ellipse(Node *parent,float x,float y,float rx,float ry,Color4F color) {
    auto dot = DrawNode::create();
    dot->drawSolidCircle(Vec2(x,y),1,0,56,rx,ry,color);
    parent->addChild(dot);
}
void coin(Node *parent,float x,float y,float r) {
    ellipse(parent,x,y-1,r,r,Color4F(.78f,.44f,.09f,1));
    ellipse(parent,x,y+1,r-1,r-1,Color4F(1,.81f,.28f,1));
    ellipse(parent,x,y+1,r*.72f,r*.72f,Color4F(.91f,.58f,.09f,1));
    auto star = DrawNode::create();
    Vec2 pts[]={{x,y+r*.59f},{x+r*.34f,y+1},{x,y-r*.47f},{x-r*.34f,y+1}};
    star->drawSolidPoly(pts,4,Color4F(1,.9f,.47f,1));parent->addChild(star);
}
}

ui::Widget *InteriorRoom::mapButton(const std::function<void()> &open) {
    auto item=hit({126,126},open);
    item->setAnchorPoint({.5f,.5f});
    ellipse(item,63,64,53,53,Color4F(.08f,.30f,.42f,1));
    ellipse(item,63,67,53,53,Color4F(1,.78f,.27f,1));
    ellipse(item,63,68,48,48,Color4F(.11f,.55f,.62f,1));
    ellipse(item,62,73,42,39,Color4F(.45f,.83f,.84f,1));
    interior::thumbnail(item,ice::Cloud,2,{19,48,88,59});
    const auto title=tr("roomMap");
    const auto split=title.find(' ');
    const Color4B edge(22,61,78,255);
    if(split!=std::string::npos) {
        caption(item,title.substr(0,split),25,63,38,119)->enableOutline(edge,3);
        caption(item,title.substr(split+1),25,63,14,119)->enableOutline(edge,3);
    } else caption(item,title,26,63,26,125)->enableOutline(edge,3);
    return item;
}

namespace {
void card(Node *node,Rect box,bool active) {
    gameUI::panel(node,box.origin.x,box.origin.y,box.size.width,box.size.height,
                  active?teal:seafoam,18);
    gameUI::panel(node,box.origin.x+4,box.origin.y+4,box.size.width-8,box.size.height-8,white,15);
}
}

const ice::RoomDesign &InteriorRoom::saved() const { return market::wallet().room(roomId); }
void InteriorRoom::togglePlan() {
    overview=!overview;focusRoom=roomId;
    home();
}
InteriorRoom *InteriorRoom::create(int level,const std::function<void()> &back) {
    auto room=new (std::nothrow) InteriorRoom;
    if (!room || !room->init()) { CC_SAFE_DELETE(room); return nullptr; }
    room->autorelease();
    room->mapLevel=level;
    room->back=back;
    // The map uses SHOW_ALL. Expand only this modal to the physical display.
    auto view=Director::getInstance()->getOpenGLView();
    room->previousSize=view->getDesignResolutionSize();
    room->previousPolicy=view->getResolutionPolicy();
    room->setAnchorPoint(Vec2::ZERO);
    room->draft=room->saved();
    room->resize();
    room->listen();
    auto resize=EventListenerCustom::create(interior::surfaceChanged,[room](EventCustom *event) {
        event->stopPropagation();
        room->resize();
    });
    room->getEventDispatcher()->addEventListenerWithSceneGraphPriority(resize,room);
    return room;
}
void InteriorRoom::resize() {
    // Touch coordinates from a previous surface cannot complete a placement.
    // Preserve the active room, selection and unpurchased preview.
    if (dragging) {
        if (fromCatalog) {draft=saved();selected=-1;page=Catalog;}
        else draft.pieces[grabbed]=originalPiece;
    }
    finger=second=pressed=grabbed=touchedRoom=-1;
    gesture=dragging=fromCatalog=swiping=false;
    auto view=Director::getInstance()->getOpenGLView();
    const auto frame=view->getFrameSize();
    if (frame.width>frame.height)
        view->setDesignResolutionSize(1280,800,ResolutionPolicy::FIXED_HEIGHT);
    else
        view->setDesignResolutionSize(720,1280,frame.width*1280>frame.height*720?
                                      ResolutionPolicy::FIXED_HEIGHT:ResolutionPolicy::FIXED_WIDTH);
    const auto size=view->getDesignResolutionSize();
    // Cocos 3.10 exposes the drawable viewport through the director.
    safe=Rect(Director::getInstance()->getVisibleOrigin(), Director::getInstance()->getVisibleSize());
    setPosition(Vec2::ZERO);
    setContentSize(size);
    display={0,0,size.width,size.height};
    planImage=nullptr;
    render();
}
void InteriorRoom::onExit() {
    planImage=nullptr;
    releaseFrontRoom();
    interior::releaseFurniturePages(true);
    ui::Layout::onExit();
    auto view=Director::getInstance()->getOpenGLView();
    view->setDesignResolutionSize(previousSize.width,previousSize.height,previousPolicy);
}
void InteriorRoom::home() {
    draft=saved();
    selected=-1;
    page=Room;
    render();
}
bool InteriorRoom::goBack() {
    if (gesture) {finger=second=-1;gesture=false;return true;}
    if (finger!=-1) {
        end(start,true);
        finger=-1;
        return true;
    }
    if (page!=Room) { home();return true; }
    if (overview) return false;
    togglePlan();
    return true;
}
bool InteriorRoom::save(int approvedCoins) {
    if (draft==saved()) return true;
    const auto previous=saved();
    if (!market::change([&](ice::Rewards &r){return r.applyRoom(draft,mapLevel,approvedCoins,roomId);})) {
        notice=tr("roomSaveError");
        return false;
    }
    auto &history=histories[roomId];
    if (history.size()==16) history.erase(history.begin());
    history.push_back(previous);
    return true;
}
void InteriorRoom::undo() {
    if (!(draft==saved())) { home(); return; }
    auto &history=histories[roomId];
    if (history.empty()) return;
    if (market::change([&](ice::Rewards &r){return r.applyRoom(history.back(),mapLevel,0,roomId);}))
        history.pop_back();
    else notice=tr("roomSaveError");
    home();
}
bool InteriorRoom::pendingStyle() const {
    return selected>=int(saved().pieces.size()) ||
           draft.pieces[selected].style!=saved().pieces[selected].style;
}
void InteriorRoom::select(int index) {
    if (page!=Editor || selected!=index) { draft=saved();arranging=false; }
    page=Editor;
    selected=index;
    render();
}
bool InteriorRoom::add(ice::PlacedItem p,bool findSpace) {
    // Reuse the ceiling mount when changing lights, even in a full room.
    if(p.kind==ice::Chandelier) {
        for(int i=0;i<int(saved().pieces.size());++i) {
            if(saved().pieces[i].kind!=ice::Chandelier) continue;
            if(!findSpace) {notice=tr("roomCeilingInUse");home();return false;}
            draft=saved();
            selected=i;
            draft.pieces[i].style=p.style;
            page=Editor;
            arranging=false;
            render();
            return true;
        }
    }
    if (saved().pieces.size()>=ice::roomCapacity) {
        notice=tr("roomFull"); home(); return false;
    }
    draft=saved();
    p.constrain();
    selected=int(draft.pieces.size());
    draft.pieces.push_back(p);
    if (findSpace && (!ice::canPlace(draft,selected,roomId) || !interior::inFront(p,roomId))) {
        auto &piece=draft.pieces.back();
        const auto &r=ice::roomSpecs[roomId];
        auto fitsHere=[&]{return interior::inFront(piece,roomId) && ice::canPlace(draft,selected,roomId);};
        bool fits=false;
        if (piece.onWall()) {
            for (auto wall:{ice::North,ice::West,ice::East}) {
                for (int col=0;col<=10 && !fits;++col) {
                    const float t=(col-5)*.1f;
                    ice::mount(piece,{t*r.width,t*r.depth,1.f+(col%4)*.25f},wall,roomId);
                    fits=fitsHere();
                }
                if (fits) break;
            }
        } else {
            // Stay near the intended position, rather than dropping every
            // obstructed purchase in the corner nearest the camera.
            const auto target=ice::roomPosition(p,roomId);
            auto nearest=p;
            float best=1e9f;
            for (int row=0;row<=22;++row) for (int col=0;col<=22;++col) {
                ice::setRoomPosition(piece,{(col-11)*r.width/22,(row-11)*r.depth/22,0},false,roomId);
                const auto at=ice::roomPosition(piece,roomId);
                const float dx=at.x-target.x,dy=at.y-target.y;
                const float cost=dx*dx+dy*dy;
                if(cost<best && fitsHere()) {best=cost;nearest=piece;fits=true;}
            }
            piece=nearest;
        }
        if (!fits) { notice=tr("roomBlocked"); home();return false; }
    }
    arranging=false;
    page=Editor;
    render();
    return true;
}
void InteriorRoom::adjust(int delta) {
    auto &p=draft.pieces[selected];
    const auto before=p;
    auto position=ice::roomPosition(p,roomId);
    if (delta) p.scale+=delta;
    else p.flipped=!p.flipped;
    p.constrain();
    if (p.onWall()) ice::mount(p,position,ice::wallSide(before),roomId);
    else ice::setRoomPosition(p,position,false,roomId);
    if (!ice::canPlace(draft,selected,roomId)) { p=before;notice=tr("roomBlocked"); }
    else if (!pendingStyle() && !save()) draft=saved();
    render();
}
void InteriorRoom::rotateSelected() {
    auto &p=draft.pieces[selected];
    ice::rotateItem(p,roomId);
    if (p.onWall() && ice::wallSide(p)==ice::South) ice::rotateItem(p,roomId);
    if (!ice::canPlace(draft,selected,roomId)) notice=tr("roomBlocked");
    else if (!pendingStyle() && !save()) draft=saved();
    render();
}
void InteriorRoom::previewRoom(int theme,bool furnished) {
    preset=furnished;
    page=Rooms;
    selected=-1;
    draft=preset?ice::furnished(theme,roomId):saved();
    draft.theme=theme;
    draft.wallpaper=saved().wallpaper;
    if (preset) for (auto &p:draft.pieces) p.style=collection;
    render();
}
void InteriorRoom::button(Rect box,const std::string &text,bool active,std::function<void()> action) {
    gameUI::panel(controls,box.origin.x,box.origin.y,box.size.width,box.size.height,
                  active?teal:seafoam,21);
    caption(controls,text,27,box.getMidX(),box.getMidY(),box.size.width-16,
            active?Color3B::WHITE:action?ink:muted);
    if (action) targets.push_back({box,action,-1});
}
Vec2 InteriorRoom::scenePoint(Vec2 p) const {
    return (p-viewportRect.origin-scene->getPosition())/scene->getScale();
}
void InteriorRoom::releaseFrontRoom() {
    if (frontBackground<0) return;
    Director::getInstance()->getTextureCache()->removeTextureForKey(
        "interior/front/room"+std::to_string(frontBackground)+".webp");
    frontBackground=-1;
}
void InteriorRoom::drawFront(int id,const ice::RoomDesign &design) {
    const float unit=scene->getScale()*interior::frontWidth/720;
    const Rect visible(-scene->getPositionX()/unit,-scene->getPositionY()/unit,
                       viewportRect.size.width/unit,viewportRect.size.height/unit);
    const bool chandelier=std::any_of(design.pieces.begin(),design.pieces.end(),
        [](const ice::PlacedItem &p){return p.kind==ice::Chandelier;});
    interior::frontRoom(scene,id,design.theme,design.wallpaper,visible,chandelier);
    frontBackground=interior::backdropId(id);
    if (!overview && selected>=0) {
        // A rug remains below other furniture. Dim just the shell in that case.
        const bool rug=ice::furnishings[design.pieces[selected].kind].placement=='r';
        auto shade=DrawNode::create();
        scene->addChild(shade,rug?0:9000);
        shade->drawSolidRect(scenePoint(viewportRect.origin),
                             scenePoint({viewportRect.getMaxX(),viewportRect.getMaxY()}),
                             Color4F(.035f,.09f,.085f,.32f));
    }
    for (int i=0;i<int(design.pieces.size());++i) {
        bool active=!overview && i==selected;
        auto node=interior::frontPiece(scene,design.pieces[i],id,active,
                         !active || ice::canPlace(design,i,id));
        if (!overview) pieces.push_back(node);
    }
}
namespace {
std::array<int,ice::houseRoomCount> planOrder() {
    std::array<int,ice::houseRoomCount> order;
    for(int i=0;i<ice::houseRoomCount;++i) order[i]=i;
    std::stable_sort(order.begin(),order.end(),[](int a,int b) {
        return ice::roomSpecs[a].clearLevel<ice::roomSpecs[b].clearLevel;
    });
    return order;
}
int planNeighbor(int id,int step) {
    static const auto order=planOrder();
    int index=int(std::find(order.begin(),order.end(),id)-order.begin());
    return order[(index+ice::houseRoomCount*2+step)%ice::houseRoomCount];
}
const Color4B blueEdge(20,70,138,255);
void globeFrame(Node *item,float radius,bool active) {
    auto frame=DrawNode::create();
    item->addChild(frame);
    auto ring=[&](float y,float size,Color4F color) {
        frame->drawSolidCircle({0,y*radius},radius*size,0,112,color);
    };
    ring(-.055f,1.015f,{.035f,.13f,.35f,.23f});
    ring(-.022f,1,{.08f,.32f,.63f,1});
    ring(0,1,white);
    ring(-.009f,.976f,active?Color4F(.90f,.40f,.035f,1):Color4F(.10f,.57f,.89f,1));
    ring(.009f,.968f,active?Color4F(1,.79f,.13f,1):Color4F(.42f,.89f,1,1));
    ring(.028f,.945f,active?Color4F(1,.95f,.59f,1):Color4F(.83f,.99f,1,1));
    ring(0,.922f,{.11f,.30f,.51f,1});
    // Glass highlights on the lip, outside the furniture stencil.
    auto glints=DrawNode::create();
    item->addChild(glints,2);
    glints->setScale(radius);
    for(float a:{2.36f,.68f}) {
        Vec2 p(.956f*std::cos(a),.956f*std::sin(a));
        const float r=a>1?.086f:.056f;
        for(int i=0;i<4;++i) {
            Vec2 u(i%2?0:r,i%2?r:0),v(-u.y,u.x);
            if(i>=2) {u=-u;v=-v;}
            const Vec2 inner=p+(u+v)*.21f;
            glints->drawTriangle(p,p+u,inner,white);
            glints->drawTriangle(p,inner,p+v,white);
        }
    }
}
void chevron(Node *parent,float x,float y,int direction) {
    ellipse(parent,x,y-3,36,36,Color4F(.04f,.24f,.56f,.83f));
    ellipse(parent,x,y,36,36,white);
    ellipse(parent,x,y,32,32,Color4F(.04f,.49f,.86f,1));
    ellipse(parent,x,y+6,28,25,Color4F(.13f,.74f,.98f,1));
    auto icon=DrawNode::create();
    parent->addChild(icon,4);
    for(float dy:{-12.f,12.f})
        icon->drawSegment({x-6*direction,y+dy},{x+6*direction,y},4,white);
}
}

void InteriorRoom::movePlan(float offset) {
    for(int i=-2;i<=2;++i) {
        auto item=circles[i+2];
        float dx=i*carousel.spacing+offset;
        item->setPosition(carousel.x+dx,carousel.y);
        // Taper the outer previews away as the next neighbor slides in.
        const float distance=std::abs(dx)/carousel.spacing;
        item->setVisible(distance<2);
        const float edge=interior::neighborScale;
        const float scale=distance<=1 ? 1-(1-edge)*distance : edge*(2-distance);
        item->setScale(std::max(.001f,scale));
    }
}
void InteriorRoom::stepPlan(int step) {
    // Slide from the current drag position. Keep the layout in sync
    // with the focused room even if rotation interrupts the transition.
    const float offset=circles[2]->getPositionX()-carousel.x;
    if (step!=0) {
        focusRoom=planNeighbor(focusRoom,step);
        render();
    } else if (offset==0) {
        return;
    }
    const float from=offset+step*carousel.spacing;
    movePlan(from);
    controls->runAction(EaseSineOut::create(ActionFloat::create(.18f,from,0,
        [this](float x){movePlan(x);})));
}
void InteriorRoom::enterPlan(bool openShop) {
    if (!ice::roomUnlocked(focusRoom,mapLevel)) {
        // Don't let an unfinished slide move the circle during its shake.
        controls->stopAllActions();
        auto c=circles[2];
        c->stopAllActions();
        movePlan(0);
        c->runAction(Sequence::create(MoveBy::create(.055f,{7,0}),MoveBy::create(.11f,{-14,0}),
                                      MoveBy::create(.055f,{7,0}),nullptr));
        return;
    }
    roomId=focusRoom;
    overview=false;
    if (openShop) {related.clear();shop(true);}
    else home();
}
void InteriorRoom::drawPlan() {
    const auto size=safe.size;
    carousel=interior::planLayout(display.size.width,display.size.height,
        {safe.getMinX(),safe.getMinY(),safe.getMaxX(),safe.getMaxY()});
    const float scale=carousel.scale, radius=carousel.radius, r=radius/scale;
    controls->setScale(scale);
    controls->setPosition(safe.getMidX()-360*scale,safe.getMinY());
    top=size.height/scale-96;
    viewportRect=safe;
    const bool compact=top<1100;
    const Vec2 mid=controlPoint({carousel.x,carousel.y});

    auto order=planOrder();
    header(compact);
    for(int i=-2;i<=2;++i) {
        int id=planNeighbor(focusRoom,i);
        auto item=Node::create();circles[i+2]=item;
        addChild(item,1);
        const bool open=ice::roomUnlocked(id,mapLevel);
        globeFrame(item,radius,i==0);
        auto mask=DrawNode::create();
        mask->drawSolidCircle(Vec2::ZERO,radius*.904f,0,112,white);
        auto disc=ClippingNode::create(mask);item->addChild(disc);
        ellipse(disc,0,0,radius,radius,Color4F(.80f,.91f,.98f,1));
        auto layer=Node::create();disc->addChild(layer,1);
        auto rect=interior::planRoom(id);
        // Cover the circular window without stretching the room or its contents.
        const float k=1.85f*radius/std::min(rect.size.width,rect.size.height);
        layer->setPosition(-rect.getMidX()*k,-rect.getMidY()*k);
        layer->setScale(k);
        const auto &design=market::wallet().room(id);
        interior::floorPlan(layer,id,design.theme);
        for(const auto &p:design.pieces) interior::planPiece(layer,p,id);
        if (!open) {
            auto tint=Node::create();disc->addChild(tint,3);
            ellipse(tint,0,0,radius,radius,Color4F(.045f,.13f,.30f,.49f));
            auto lock=Node::create();tint->addChild(lock);
            lock->setScale(radius/162.f);
            padlock(lock);
            // Portrait leaves just the edge of each adjacent preview visible.
            const float available=i<0?carousel.x-safe.getMinX():safe.getMaxX()-carousel.x;
            if (i==0 || carousel.spacing+.46f*radius<=available)
                caption(lock,tr("level")+" "+std::to_string(ice::roomSpecs[id].clearLevel),
                        31,0,-55,209)->enableOutline(blueEdge,3);
        }
    }
    movePlan(0);
    const float dots=mid.y-r-(compact?46:66);
    gameUI::panel(controls,mid.x-133,dots-19,266,38,Color4F(.04f,.22f,.50f,.60f),19);
    for(int j=0;j<ice::houseRoomCount;++j) {
        const bool active=order[j]==focusRoom;
        float x=mid.x+(j-(ice::houseRoomCount-1)*.5f)*35;
        if(active) gameUI::panel(controls,x-13,dots-7,26,14,Color4F(1,.84f,.19f,1),7);
        else ellipse(controls,x,dots,6,6,white);
    }
    const float title=mid.y+r+(compact?50:68);
    caption(controls,tr(ice::roomSpecs[focusRoom].name),compact?44:55,mid.x,title,552)
        ->enableOutline(blueEdge,4);
    if (!compact) caption(controls,tr("roomSwipe"),28,mid.x,dots-68,630)->enableOutline(blueEdge,3);
    for(int sign:{-1,1}) {
        const float x=mid.x+sign*(r+49);
        chevron(controls,x,mid.y,sign);
        targets.push_back({{x-43,mid.y-46,86,92},[this,sign]{stepPlan(sign);},-1});
    }
    const float y=compact?68:std::max(78.f,(dots-70)*.46f);
    if (ice::roomUnlocked(focusRoom,mapLevel)) {
        for(bool shop:{false,true}) {
            const float x=shop?530:190;
            gameUI::picture(controls,shop?"btn_6.png":"btn_8.png",x,y,354,113);
            caption(controls,tr(shop?"roomShop":"roomEnter"),34,x,y+5,280)
                ->enableOutline(shop?blueEdge:Color4B(28,112,5,255),3);
            targets.push_back({{x-162,y-49,324,98},[this,shop]{enterPlan(shop);},-1});
        }
    } else {
        gameUI::picture(controls,"btn_8_gray.png",360,y,402,113);
        caption(controls,clearLabel(focusRoom),34,360,y+5,322)->enableOutline(Color4B(46,68,93,255),3);
    }
}
void InteriorRoom::header(bool compact) {
    const float inset=std::max(0.f,safe.size.width/(2*controls->getScale())-376);
    if (overview) {
        auto cache=SpriteFrameCache::getInstance();
        cache->addSpriteFramesWithFile("images/img_new.plist");
        auto ribbon=Sprite::createWithSpriteFrameName("images/new/daily_Text.png");
        ribbon->setScale(compact?.51f:.76f);
        const float y=compact?top+38:top-60;
        ribbon->setPosition(360,y);
        controls->addChild(ribbon);
        caption(controls,tr("roomMap"),compact?38:52,360,y+(compact?10:16),compact?268:360)
            ->enableOutline(Color4B(196,25,47,255),3);
        chevron(controls,52-inset,top+44,-1);
        targets.push_back({{10-inset,top+3,84,83},back,-1});
    } else {
        const float panelWidth=std::min(365.f,239+2*inset);
        const float labelX=(panelWidth+81)/2-inset;
        gameUI::panel(controls,-inset,top+3,panelWidth,90,navy,30);
        button({14-inset,top+13,70,70},"",true,back);
        auto arrow=DrawNode::create();
        arrow->setPositionX(-inset);
        arrow->drawSegment({55,top+61},{42,top+48},4,white);
        arrow->drawSegment({42,top+48},{55,top+35},4,white);controls->addChild(arrow);
        caption(controls,tr(ice::roomSpecs[roomId].name),32,labelX,top+63,panelWidth-90);
        caption(controls,tr(themes[draft.theme]),21,labelX,top+27,panelWidth-90,Color3B(232,212,174));
    }
    if (!overview) {
        button({251+inset,top+18,126,60},tr("roomPhoto"),true,[this] {
            notice=interior::saveRoomPhoto(scene,display.size);
            showNotice();
        });
    }
    if (!overview && !histories[roomId].empty())
        button({389+inset,top+18,100,60},tr("roomUndo"),true,[this]{undo();});
    gameUI::panel(controls,510+inset,top+21,189,54,
                  overview?Color4F(.035f,.19f,.45f,.84f):Color4F(.064f,.117f,.109f,1),25);
    coin(controls,541+inset,top+48,17);
    caption(controls,std::to_string(market::wallet().gold),27,638+inset,top+48,110,Color3B(255,220,110));
}
void InteriorRoom::roomControls() {
    const float scale=std::min(.95f,std::min(safe.size.width/752,safe.size.height/900));
    controls->setScale(scale);
    controls->setPosition(safe.getMidX()-360*scale,safe.getMinY()+16*scale);
    top=safe.size.height/scale-128;
    header();
    gameUI::panel(controls,0,-5,720,94,Color4F(.08f,.14f,.12f,.21f),32);
    gameUI::panel(controls,0,0,720,94,paper,32);
    button({14,14,211,66},tr("roomPlan"),false,[this]{togglePlan();});
    button({237,14,245,66},tr("roomShop"),true,[this]{related.clear();shop(true);});
    button({494,14,212,66},tr("roomSettings"),false,[this]{collection=0;previewRoom(draft.theme,false);});
    nextStep();
}
void InteriorRoom::nextStep() {
    const int next=interior::nextUpgrade(roomId,saved());
    if(next==interior::decorated) return;
    const bool wallpaper=next==interior::paperStep;
    const auto what=tr(wallpaper?"roomWallpaper":ice::furnishings[next].name);
    const float x=-std::max(0.f,safe.size.width/(2*controls->getScale())-376),y=top-64;
    gameUI::panel(controls,x,y,365,56,Color4F(.97f,.96f,.91f,.95f),22);
    caption(controls,tr("roomNextStep")+"   "+what,24,x+167,y+28,301,ink);
    caption(controls,">",25,x+337,y+28,22,ink);
    targets.push_back({{x,y,365,56},[this,wallpaper]{
        if(wallpaper) openPaper(1);
        else {related.clear();shop(true);}
    },-1});
}
void InteriorRoom::popup(float w,float h) {
    interior::Focus focus{};
    auto model=selected<0?nullptr:pieces[selected]->getChildByName("model");
    if (model) {
        const auto box=model->getBoundingBox();
        const float scale=scene->getScale();
        const auto pos=viewportRect.origin+scene->getPosition()-safe.origin+
                       (pieces[selected]->getPosition()+box.origin)*scale;
        focus={pos.x,pos.y,pos.x+box.size.width*scale,pos.y+box.size.height*scale};
    }
    const auto card=interior::popup(safe.size.width,safe.size.height,w,h,model?&focus:nullptr);
    popupRect={safe.getMinX()+card.x,safe.getMinY()+card.y,w*card.scale,h*card.scale};
    controls->setPosition(popupRect.origin);
    controls->setScale(card.scale);
    for (int n=3;n>=1;--n)
        gameUI::panel(controls,-n*2.f,-n*5.f,w+4*n,h+4*n,Color4F(.05f,.10f,.09f,.085f),30+2*n);
    gameUI::panel(controls,0,0,w,h,paper,30);
    using interior::Side;
    if (card.side!=Side::None) {
        const auto mid=controlPoint(safe.origin+Vec2(focus.left+focus.right,focus.bottom+focus.top)*.5f);
        const bool vertical=card.side==Side::Above || card.side==Side::Below;
        const float x=vertical?std::min(w-44,std::max(44.f,mid.x)):(card.side==Side::Left?w:0);
        const float y=vertical?(card.side==Side::Below?h:0):std::min(h-44,std::max(44.f,mid.y));
        const Vec2 base(x,y),along=vertical?Vec2(16,0):Vec2(0,16);
        const Vec2 normal=vertical?Vec2(0,y?1:-1):Vec2(x?1:-1,0);
        auto tip=DrawNode::create();
        tip->drawTriangle(base-along-normal,base+along-normal,base+normal*14,paper);
        controls->addChild(tip);
    }
    // Keep the balance visible for purchases, away from the editor.
    const float x=safe.getMaxX()-186,y=safe.getMaxY()-70;
    if (page!=Paper && notice.empty() && !popupRect.intersectsRect({x-16,y-16,205,88})) {
        auto balance=Node::create();
        addChild(balance,2);
        gameUI::panel(balance,x,y,170,54,navy,27);
        coin(balance,x+28,y+27,16);
        caption(balance,std::to_string(market::wallet().gold),26,x+107,y+27,105,Color3B(255,220,110));
    }
}
void InteriorRoom::closeButton(float x,float y) {
    ellipse(controls,x,y,23,23,seafoam);
    auto cross=DrawNode::create();
    for (int d:{-1,1}) cross->drawSegment({x-8,y-8*d},{x+8,y+8*d},2.7f,navy);
    controls->addChild(cross);
    targets.push_back({{x-33,y-33,66,66},[this]{home();},-1});
}
void InteriorRoom::showNotice() {
    if (notice.empty()) return;
    auto toast=Node::create();
    addChild(toast,10);
    const float scale=std::min(1.f,safe.size.width/720);
    toast->setScale(scale);
    const bool below=page!=Room && popupRect.getMaxY()>safe.getMaxY()-100;
    toast->setPosition(safe.getMidX(),below?safe.getMinY()+60:safe.getMaxY()-(page==Room?160:62));
    gameUI::panel(toast,-338,-32,676,64,navy,20);
    caption(toast,notice,25,0,0,644);
    toast->runAction(Sequence::create(DelayTime::create(2.4f),RemoveSelf::create(),nullptr));
    notice.clear();
}
void InteriorRoom::render() {
    pieces.clear();targets.clear();scene=nullptr;removeAllChildren();
    scheduleOnce([](float){interior::releaseFurniturePages(false);},.18f,"trimFurniturePages");
    if (frontBackground!=interior::backdropId(overview?int(ice::Lounge):roomId)) releaseFrontRoom();
    popupRect=Rect::ZERO;
    controls=Node::create();
    addChild(controls,3);

    // The room always fills the same viewport. The safe area constrains
    // controls only, so opening an editor never moves a piece under a finger.
    viewportRect=display;
    if (!overview) planImage=nullptr;
    if (planImage) {
        scene=planImage.get();
        addChild(scene);
        drawPlan();
        return;
    }
    // Use the same framing as the front-view Lounge preview in both orientations.
    const auto frame=interior::frontFrame(display.size.width,display.size.height);
    scene=Node::create();
    scene->setScale(frame.scale);
    scene->setPosition(frame.left(display.size.width),frame.bottom(display.size.height));
    if (overview) {
        drawFront(ice::Lounge,ice::planBackdrop());
        scene=interior::planBackground(scene,display.size);
        planImage=scene;
        addChild(scene);
        drawPlan();
        return;
    }
    drawFront(roomId,draft);
    if(page==Catalog || page==Inventory || page==Sale || page==Ideas) {
        // Keep placement, wallpaper previews and saved photos sharp.
        auto background=interior::planBackground(scene,display.size);
        scene->removeFromParent();
        scene->setVisible(false);
        addChild(background);
    }
    addChild(scene);
    switch (page) {
        case Room: roomControls(); break;
        case Catalog: popup(720,558); showCatalog(); break;
        case Inventory: popup(720,542); showInventory(); break;
        case Sale: popup(576,340); showSale(); break;
        case Ideas: popup(720,470); showIdeas(); break;
        case Paper: popup(620,276); showPaper(); break;
        case Editor: popup(interior::itemWidth,interior::itemHeight); showEditor(); break;
        case Rooms: popup(620,preset?316:252); showRooms(); break;
    }
    showNotice();
}
Vec2 InteriorRoom::controlPoint(Vec2 p) const {
    return (p-controls->getPosition())/controls->getScale();
}
bool InteriorRoom::overControls(Vec2 point) const {
    if (page!=Room) return popupRect.containsPoint(point);
    const auto at=controlPoint(point);
    return Rect(0,0,720,94).containsPoint(at) || at.y>top;
}
void InteriorRoom::shop(bool picks) {
    if (!picks) {related.clear();relatedPiece=-1;}
    if (picks && related.empty()) related=interior::roomPicks(roomId,saved());
    recommended=picks;
    finish=0;shelf=0;page=Catalog;selected=-1;
    draft=saved();
    render();
}
void InteriorRoom::suggest(Vec2 point,int hit) {
    draft=saved();
    page=Ideas;selected=-1;
    relatedPiece=hit;
    suggestionPoint=scenePoint(point);
    wall=interior::wallTap(suggestionPoint.x,suggestionPoint.y,roomId);
    int kind=hit<0?-1:draft.pieces[hit].kind;
    related=hit<0 && !wall ? interior::roomPicks(roomId,saved()) :
                            interior::suggestions(roomId,kind,wall);
    finish=0;
    render();
}
void InteriorRoom::choose(int kind,int style) {
    ice::PlacedItem p(kind,360,112,100,style);
    const auto &room=ice::roomSpecs[roomId];
    const auto bounds=ice::footprint(p);
    const float back=(room.depth-bounds.depth)*.5f-.15f;
    const float right=(room.width-bounds.width)*.5f-.19f;
    float x=0,y=.3f;
    // Give each type a useful first position. Dragging and taps on the
    // actual room are still free to override these suggestions.
    switch(kind) {
    case ice::Closet:case ice::Wardrobe:case ice::Fridge: x=right;y=back;break;
    case ice::Bed:case ice::Linen: x=-.49f;y=back;break;
    case ice::Nightstand:x=-1.95f;y=back;break;
    case ice::Dresser:case ice::Sideboard:case ice::Library:case ice::Books:
        x=-right;y=back;break;
    case ice::Sofa:case ice::Cloud:x=roomId==ice::Lounge?-.13f:-.57f;y=back-.25f;break;
    case ice::Desk:case ice::Work:case ice::Media:case ice::Sink:
    case ice::Bath:case ice::Vanity:case ice::Hearth:case ice::RangeHood:
        y=back;break;
    case ice::Olive:case ice::Plant:case ice::Brass:case ice::Lamp:
        x=-right;y=back-.35f;break;
    case ice::Reading:case ice::Chair:case ice::OakChair:case ice::Stool:
        x=1.48f;y=.73f;break;
    case ice::Travertine:case ice::Table:
        if(roomId==ice::Lounge){x=-.13f;y=1.f;}break;
    }
    if(kind==ice::TV) {
        // Leave the door clear and mount above a low console. Rooms with
        // cabinetry or a picture window use an unobstructed side wall.
        x=roomId==ice::Lounge?-.68f:roomId==ice::RightLounge?-1.07f:0.f;
        const auto side=roomId==ice::Kitchen?ice::East:roomId==ice::Study?ice::West:
                        roomId==ice::Bathroom?ice::East:ice::North;
        ice::mount(p,{x,1.34f,roomId==ice::Bedroom?1.26f:1.04f},side,roomId);
    }
    else if(p.onWall()) ice::mount(p,{0,0,1.36f},ice::North,roomId);
    else ice::setRoomPosition(p,{x,y,0},false,roomId);
    if (page==Ideas) {
        // Start at the tapped spot where possible. add() handles collisions.
        if (kind!=ice::Chandelier && p.onWall()==wall)
            interior::placeFront(p,suggestionPoint.x,suggestionPoint.y,roomId);
    }
    add(p);
}
void InteriorRoom::shopCard(int kind,int style,Rect box) {
    const auto &wallet=market::wallet();
    const bool owned=wallet.ownsDecor(kind,style);
    const bool locked=!owned && mapLevel<ice::decorUnlocks[style];
    card(controls,box,false);
    const float x=box.getMinX(),y=box.getMinY(),w=box.size.width;
    interior::thumbnail(controls,kind,style,{x+12,y+57,w-24,box.size.height-67});
    caption(controls,tr(ice::furnishings[kind].name),22,box.getMidX(),y+40,w-12,ink);
    auto price=owned?tr("owned"):locked?tr("level")+" "+std::to_string(ice::decorUnlocks[style]):
               std::to_string(ice::decorPrice(kind,style))+" "+tr("coins");
    caption(controls,price,19,box.getMidX(),y+18,w-14,owned?muted:Color3B(148,84,30));
    targets.push_back({box,[this,kind,style]{choose(kind,style);},kind});
}
void InteriorRoom::showCatalog() {
    std::vector<int> items;
    if (recommended) items=related;
    else items.assign(ice::shelfOrder,ice::shelfOrder+ice::decorSlots);
    if (finish==ice::luxeStyle)
        items.erase(std::remove_if(items.begin(),items.end(),[](int k){return ice::luxeIndex(k)<0;}),items.end());
    const int total=int(items.size());
    const int pages=std::max(1,(total+shelfSize-1)/shelfSize);
    caption(controls,tr("roomShop"),30,126,513,224,ink);
    button({249,482,152,60},tr("roomOwned"),false,[this]{inventoryPage=0;page=Inventory;render();});
    if (!pieces.empty())
        button({411,482,165,60},tr("roomPlaced")+" ("+std::to_string(pieces.size())+")",false,[this]{select(0);});
    button({586,482,120,60},tr("roomDone"),false,[this]{home();});
    button({14,409,213,59},tr("roomBrowse"),!recommended,[this]{shop(false);});
    button({239,409,226,59},tr("roomPicks"),recommended,[this]{shop(true);});
    button({477,409,229,59},tr("roomWallpaper"),false,[this]{openPaper(saved().wallpaper);});
    for (int i=0;i<shelfSize && shelf*shelfSize+i<total;++i) {
        const int n=shelf*shelfSize+i;
        shopCard(items[n],finish,{14.f+(i%4)*175,257.f-(i/4)*144,166,137});
    }
    button({14,22,67,68},"<",false,pages>1?std::function<void()>([this,pages]{shelf=(shelf+pages-1)%pages;render();}):nullptr);
    const int finishes=std::any_of(items.begin(),items.end(),[](int k){return ice::luxeIndex(k)>=0;})?
        ice::decorStyles:ice::luxeStyle;
    for (int style=0;style<finishes;++style)
        button({94.f+style*106,22,100,68},tr(styleKeys[style]),style==finish,[this,style] {
            if (style==ice::luxeStyle || finish==ice::luxeStyle) shelf=0;
            finish=style;render();
        });
    caption(controls,std::to_string(shelf+1)+" / "+std::to_string(pages),24,569,56,109,ink);
    button({639,22,67,68},">",false,pages>1?std::function<void()>([this,pages]{shelf=(shelf+1)%pages;render();}):nullptr);
}
void InteriorRoom::showInventory() {
    const auto &wallet=market::wallet();
    std::vector<std::pair<int,int>> owned;
    for(int k=0;k<ice::decorSlots;++k)
        for(int s=0;s<ice::finishCount(k);++s)
            if(wallet.ownsDecor(k,s)) owned.emplace_back(k,s);
    const int pages=std::max(1,(int(owned.size())+7)/8);
    inventoryPage=std::min(inventoryPage,pages-1);
    caption(controls,tr("roomOwned"),32,148,500,250,ink);
    button({306,470,224,59},tr("roomShop"),false,[this]{page=Catalog;render();});
    button({543,470,161,59},tr("roomDone"),true,[this]{home();});
    for(int i=0;i<8 && 8*inventoryPage+i<int(owned.size());++i) {
        auto entry=owned[8*inventoryPage+i];
        const int k=entry.first,s=entry.second;
        const float x=14.f+175*(i%4),y=277.f-190*(i/4);
        card(controls,{x,y,166,181},false);
        interior::thumbnail(controls,k,s,{x+10,y+100,146,72});
        caption(controls,tr(ice::furnishings[k].name),21,x+83,y+85,148,ink);
        caption(controls,tr(styleKeys[s]),18,x+83,y+63,148,muted);
        targets.push_back({{x,y+53,166,128},[this,k,s]{choose(k,s);},-1});
        const int price=wallet.resalePrice(k,s);
        if(price) button({x+7,y+7,152,45},tr("roomSell")+"  +"+std::to_string(price),false,
                         [this,k,s]{offerSale(k,s);});
        else button({x+7,y+7,152,45},tr("roomPlace"),true,[this,k,s]{choose(k,s);});
    }
    if(pages>1) {
        button({16,14,75,57},"<",false,[this,pages]{inventoryPage=(inventoryPage+pages-1)%pages;render();});
        button({629,14,75,57},">",false,[this,pages]{inventoryPage=(inventoryPage+1)%pages;render();});
    }
    caption(controls,std::to_string(inventoryPage+1)+" / "+std::to_string(pages),25,360,42,260,ink);
}
void InteriorRoom::offerSale(int kind,int style) {
    if(!market::wallet().resalePrice(kind,style)) return;
    saleKind=kind;saleStyle=style;
    selected=-1;draft=saved();page=Sale;render();
}
void InteriorRoom::showSale() {
    const auto &wallet=market::wallet();
    const int kind=saleKind,style=saleStyle,refund=wallet.resalePrice(kind,style);
    int count=0;
    for(int room=0;room<ice::houseRoomCount;++room)
        for(const auto &item:wallet.room(room).pieces)
            if(item.kind==kind && item.style==style) ++count;
    caption(controls,tr("roomSaleTitle"),34,288,303,515,ink);
    interior::thumbnail(controls,kind,style,{28,153,164,112});
    caption(controls,tr(ice::furnishings[kind].name)+" / "+tr(styleKeys[style]),26,373,244,337,ink);
    caption(controls,tr("roomCopies")+"  "+std::to_string(count),23,373,201,337,muted);
    caption(controls,tr("roomHalf")+"   +"+std::to_string(refund)+" "+tr("coins"),26,373,162,337,ink);
    caption(controls,tr("roomSaleWarning"),22,288,114,534,ink);
    button({19,19,242,65},tr("roomCancel"),false,[this]{home();});
    button({273,19,284,65},tr("roomSell")+"  +"+std::to_string(refund),true,[this,kind,style,refund]{
        if(market::change([=](ice::Rewards &r){return r.sellDecor(kind,style,refund);})) {
            // Undo must never recreate a sold finish, even in a different room.
            for(auto &history:histories) history.clear();
            notice=tr("roomSold")+"  +"+std::to_string(refund)+" "+tr("coins");
        } else notice=tr("roomSaveError");
        home();
    });
}
void InteriorRoom::showIdeas() {
    if (relatedPiece>=0) {
        const auto &p=draft.pieces[relatedPiece];
        button({14,389,333,65},tr("roomEdit")+" "+tr(ice::furnishings[p.kind].name),true,[this]{select(relatedPiece);});
    } else caption(controls,tr(wall?"roomWallIdeas":"roomFloorIdeas"),29,178,422,328,ink);
    button({360,389,214,65},tr("roomShop"),false,[this]{shop(true);});
    button({585,389,121,65},tr("roomDone"),false,[this]{home();});
    for (int i=0;i<4 && i<int(related.size());++i)
        shopCard(related[i],0,{14.f+i*175,226,166,148});
    caption(controls,tr("roomWallpaper"),28,360,195,645,ink);
    paperRow(12);
}
void InteriorRoom::openPaper(int pattern) {
    page=Paper;selected=-1;
    draft=saved();
    draft.wallpaper=pattern;
    render();
}
void InteriorRoom::paperRow(float y) {
    const char *names[]={"paperOriginal","paperSage","paperDune","paperBlue","paperRose","paperSilk"};
    const bool compact=page==Paper;
    for(int i=0;i<ice::wallpaperCount;++i) {
        const float x=compact?20+98*i:14+116*i;
        const float w=compact?90:110,h=compact?112:150;
        Rect box(x,y,w,h);
        card(controls,box,draft.wallpaper==i);
        interior::wallpaperSample(controls,i,{x+9,y+55,w-18,h-64});
        caption(controls,tr(names[i]),21,x+w*.5f,y+39,w-12,ink);
        const bool own=market::wallet().ownsWallpaper(i);
        caption(controls,own?tr("owned"):std::to_string(ice::wallpaperPrice(i))+" "+tr("coins"),
                17,x+w*.5f,y+17,w-12,own?muted:Color3B(148,84,30));
        targets.push_back({box,[this,i]{openPaper(i);},-1});
    }
}
void InteriorRoom::showPaper() {
    caption(controls,tr("roomWallpaper"),29,310,239,442,ink);
    closeButton(580,239);
    paperRow(92);
    confirm({20,16,580,61},tr("roomApply"));
}
void InteriorRoom::showRooms() {
    const float row=preset?64:0;
    button({20,row+178,247,58},tr("roomKeep"),!preset,[this]{previewRoom(draft.theme,false);});
    button({279,row+178,262,58},tr("roomPreset"),preset,[this]{previewRoom(draft.theme,true);});
    closeButton(580,row+207);
    for (int i=0;i<ice::themeCount;++i) {
        const float x=20+118*i;
        const Rect box(x,row+88,108,78);
        card(controls,box,i==draft.theme);
        interior::swatch(controls,i,{x+9,row+96,90,62});
        targets.push_back({box,[this,i]{previewRoom(i,preset);},-1});
    }
    if (preset) {
        for (int i=0;i<ice::luxeStyle;++i) {
            button({20.f+i*197,88,186,53},tr(styleKeys[i]),collection==i,[this,i] {
                collection=i;
                previewRoom(draft.theme,true);
            });
        }
    }
    caption(controls,tr(themes[draft.theme]),26,121,47,201,ink);
    confirm({230,16,370,61},tr(preset?"roomReplace":"roomApply"));
}
void InteriorRoom::showEditor() {
    const auto &p=draft.pieces[selected];
    const auto &wallet=market::wallet();
    const bool fresh=selected>=int(saved().pieces.size());
    const bool pending=!(draft==saved());
    auto title=caption(controls,tr(ice::furnishings[p.kind].name),31,24,254,279,ink);
    title->setAnchorPoint({0,.5f});
    if (!pending && pieces.size()>1) {
        button({312,229,104,50},tr("roomNext"),false,[this]{select((selected+1)%pieces.size());});
    } else if (pending) caption(controls,tr("roomPreview"),21,363,254,110,muted);
    closeButton(460,254);
    if (arranging) {
        button({18,160,62,57},"-",false,[this]{adjust(-10);});
        caption(controls,std::to_string(p.scale)+"%",24,123,188,79,ink);
        button({165,160,62,57},"+",false,[this]{adjust(10);});
        const bool ceiling=p.kind==ice::Chandelier;
        button({238,160,ceiling?244.f:89.f,57},tr("roomFlip"),p.flipped,[this]{adjust(0);});
        if (!ceiling)
            button({338,160,144,57},tr("roomRotate")+" "+std::to_string(p.turns*90)+"\xC2\xB0",
                   false,[this]{rotateSelected();});
        if (!pending) {
            if(!ceiling) button({18,90,105,58},tr("roomCopy"),false,[this] {
                auto copy=draft.pieces[selected];
                copy.x+=copy.x>360?-78:78;
                copy.y-=30;
                add(copy);
            });
            button({ceiling?18.f:134.f,90,ceiling?255.f:139.f,58},tr("roomStore"),false,[this] {
                draft.pieces.erase(draft.pieces.begin()+selected);
                save();home();
            });
            button({284,90,198,58},tr("roomPicks"),false,[this] {
                suggest(viewportRect.origin+scene->getPosition()+
                        pieces[selected]->getPosition()*scene->getScale(),selected);
            });
        } else caption(controls,tr("roomDrag"),23,250,119,453,muted);
    } else {
        const int count=ice::finishCount(p.kind);
        const float step=474.f/count;
        for (int i=0;i<count;++i) {
            const float x=18+step*i;
            const Rect box(x,90,step-10,128);
            card(controls,box,p.style==i);
            interior::thumbnail(controls,p.kind,i,{x+9,143,step-28,66});
            caption(controls,tr(styleKeys[i]),23,box.getMidX(),131,step-22,ink);
            std::string status;
            if (!fresh && saved().pieces[selected].style==i) status=tr("roomInUse");
            else if (wallet.ownsDecor(p.kind,i)) status=tr("owned");
            else if (mapLevel<ice::decorUnlocks[i]) status=tr("level")+" "+std::to_string(ice::decorUnlocks[i]);
            else status=std::to_string(ice::decorPrice(p.kind,i))+" "+tr("coins");
            caption(controls,status,19,box.getMidX(),108,step-22,muted);
            targets.push_back({box,[this,i]{draft.pieces[selected].style=i;render();},-1});
        }
    }
    button({18,17,170,60},tr(arranging?"roomFinishes":"roomArrange"),false,[this] {
        arranging=!arranging;render();
    });
    if(!pending && wallet.resalePrice(p.kind,p.style)>0) {
        const int kind=p.kind,style=p.style;
        button({200,17,130,60},tr("roomSell"),false,[this,kind,style]{offerSale(kind,style);});
        button({342,17,140,60},tr("roomDone"),true,[this]{home();});
    } else confirm({200,17,282,60},tr(fresh?"roomPlace":"roomUse"));
}

void InteriorRoom::confirm(Rect box,const std::string &label) {
    if (draft==saved()) {
        button(box,tr("roomDone"),true,[this]{home();});
        return;
    }
    if (page==Editor && (!ice::canPlace(draft,selected,roomId) ||
                        (selected>=int(saved().pieces.size()) && !interior::inFront(draft.pieces[selected],roomId)))) {
        button(box,tr("roomBlocked"),false,nullptr);
        return;
    }
    const auto &wallet=market::wallet();
    int price=wallet.roomPrice(draft,mapLevel);
    if (price<0) {
        int needed=0;
        for(const auto &p:draft.pieces) if(!wallet.ownsDecor(p.kind,p.style))
            needed=std::max(needed,ice::decorUnlocks[p.style]);
        button(box,needed>mapLevel?tr("unlockAt")+" "+std::to_string(needed):tr("roomBlocked"),false,nullptr);
        return;
    }
    const auto amount="  ·  "+std::to_string(price)+" "+tr("coins");
    if (wallet.gold<price) {
        button(box,tr("lowGold")+amount,false,nullptr);
        return;
    }
    const auto text=price==0 ? label : tr(page==Rooms?"roomBuySet":"roomBuy")+amount;
    button(box,text,true,[this,price] {
        if (save(price) && previewing()) home();
        else render();
    });
}

void InteriorRoom::listen() {
    auto touches=EventListenerTouchOneByOne::create();
    touches->setSwallowTouches(true);
    touches->onTouchBegan=[this](Touch *t,Event *) {
        auto point=convertToNodeSpace(t->getLocation());
        if (!gesture && finger<0) {
            finger=t->getID();primaryPoint=point;begin(point);
        } else if (!gesture && second<0 &&
                   viewportRect.containsPoint(primaryPoint) &&
                   viewportRect.containsPoint(point)) {
            if (dragging || swiping) end(primaryPoint,true);
            pressed=grabbed=touchedRoom=-1;dragging=false;
            // A second finger cancels the drag. Neither touch may place an
            // item or trigger a tap when the fingers lift.
            second=t->getID();gesture=true;
        }
        return true;
    };
    touches->onTouchMoved=[this](Touch *t,Event *) {
        if (gesture || t->getID()!=finger) return;
        primaryPoint=convertToNodeSpace(t->getLocation());
        move(primaryPoint);
    };
    touches->onTouchEnded=[this](Touch *t,Event *) {lift(t,false);};
    touches->onTouchCancelled=[this](Touch *t,Event *) {lift(t,true);};
    _eventDispatcher->addEventListenerWithSceneGraphPriority(touches,this);
}
void InteriorRoom::lift(Touch *t,bool cancelled) {
    int id=t->getID();
    if (id!=finger && id!=second) return;
    if (gesture) {
        if (id==second) second=-1;else finger=-1;
        if (finger<0 && second<0) gesture=false;
        return;
    }
    finger=-1;
    end(convertToNodeSpace(t->getLocation()),cancelled);
}
void InteriorRoom::begin(Vec2 point) {
    start=point;
    pressed=grabbed=touchedRoom=-1;
    dragging=fromCatalog=false;
    for (int i=0;i<int(targets.size());++i) {
        if (targets[i].box.containsPoint(controlPoint(point))) {pressed=i;return;}
    }
    if (previewing() || !viewportRect.containsPoint(point)) return;
    if (!overview && overControls(point)) return;
    if (overview) {
        controls->stopAllActions();
        for(auto item:circles) item->stopAllActions();
        movePlan(0);
        swiping=true;
        const float dx=point.x-carousel.x,dy=point.y-carousel.y;
        if (dx*dx+dy*dy<=carousel.radius*carousel.radius) touchedRoom=focusRoom;
        return;
    }
    const auto world=scene->convertToWorldSpace(scenePoint(point));
    const float pad=8/scene->getScale();
    int best=-1;
    for (int i=0;i<int(pieces.size());++i) {
        auto node=pieces[i];
        // Use visible depth so a rug never steals a tap on furniture above it.
        const int z=node->getLocalZOrder();
        if (z>=best && interior::frontHit(node,world,pad)) {
            best=z;grabbed=i;
        }
    }
}
void InteriorRoom::move(Vec2 point) {
    if (overview) {
        if (swiping && std::abs(point.x-start.x)>std::abs(point.y-start.y))
            movePlan(std::max(-carousel.spacing,std::min(carousel.spacing,point.x-start.x)));
        return;
    }
    if (previewing()) return;
    if (!dragging) {
        if (point.distance(start)<12) return;
        if (pressed>=0 && targets[pressed].kind>=0 &&
            viewportRect.containsPoint(point) && !popupRect.containsPoint(point)) {
            const int kind=targets[pressed].kind;
            pressed=-1;
            if (!add(ice::PlacedItem(kind,360,112,100,finish),false)) return;
            grabbed=selected;fromCatalog=true;
        } else if (grabbed>=0 && (page==Room || page==Editor)) {
            if (grabbed!=selected && !(draft==saved())) return;
            select(grabbed);
            origin=pieces[grabbed]->getPosition();
        } else return;
        controls->setVisible(false);
        originalPiece=draft.pieces[grabbed];
        dragging=true;
    }
    auto &p=draft.pieces[grabbed];
    const auto local=scenePoint(point);
    const auto anchor=fromCatalog?local:origin+local-scenePoint(start);
    interior::placeFront(p,anchor.x,anchor.y,roomId);
    if(!p.onWall()) {
        // A small magnetic tolerance lines up neighbouring edges. Do not
        // snap if that would push a piece through a wall or another item.
        const auto free=p;
        auto spot=ice::roomPosition(p,roomId);
        const auto shape=ice::footprint(p);
        float nearX=.085f, nearY=.085f;
        const auto anchorPoint=spot;
        const auto align=[](float initial,float &value,float &limit,float guide) {
            const float distance=std::abs(initial-guide);
            if(distance<limit){value=guide;limit=distance;}
        };
        align(anchorPoint.x,spot.x,nearX,0);
        align(anchorPoint.y,spot.y,nearY,(ice::roomSpecs[roomId].depth-shape.depth)*.5f-.15f);
        for(const auto &other:draft.pieces) {
            if(&other==&p || other.onWall()) continue;
            const auto at=ice::roomPosition(other,roomId);
            const auto extent=ice::footprint(other);
            align(anchorPoint.x,spot.x,nearX,at.x);
            align(anchorPoint.y,spot.y,nearY,at.y);
            for(float side:{-.5f,.5f}) {
                align(anchorPoint.x,spot.x,nearX,at.x+side*(extent.width-shape.width));
                align(anchorPoint.y,spot.y,nearY,at.y+side*(extent.depth-shape.depth));
            }
        }
        ice::setRoomPosition(p,spot,false,roomId);
        if(!ice::canPlace(draft,grabbed,roomId) || !interior::inFront(p,roomId)) p=free;
    }
    const bool valid=viewportRect.containsPoint(point) && interior::inFront(p,roomId)
                     && ice::canPlace(draft,grabbed,roomId);
    // Size, depth order and even the facing of wall art can change as we drag.
    auto &node=pieces[grabbed];
    node->removeFromParent();
    node=interior::frontPiece(scene,p,roomId,true,valid);
}
void InteriorRoom::end(Vec2 point,bool cancelled) {
    if (overview && swiping) {
        swiping=false;
        const auto delta=point-start;
        int step=cancelled?0:interior::swipeStep(delta.x,delta.y,carousel.spacing);
        if (!cancelled && delta.length()<22) {
            if (touchedRoom>=0) {enterPlan(false);return;}
            for(int sign:{-1,1}) {
                const auto side=circles[2+sign];
                if (start.distance(side->getPosition())<=carousel.radius*side->getScale()) step=sign;
            }
        }
        stepPlan(step);
        return;
    }
    if (!cancelled) move(point);
    if (dragging) {
        dragging=false;
        auto &p=draft.pieces[grabbed];
        const bool inside=viewportRect.containsPoint(point);
        const bool blocked=!interior::inFront(p,roomId) || !ice::canPlace(draft,grabbed,roomId);
        if (cancelled || !inside || blocked) {
            if (!cancelled && blocked && inside) notice=tr("roomBlocked");
            if (fromCatalog) { home();return; }
            p=originalPiece;
        } else if ((fromCatalog && market::wallet().ownsDecor(p.kind,p.style)) ||
                   (!fromCatalog && !pendingStyle())) {
            if (!save()) {home();return;}
            gameUI::effect("Click-Button");
        }
        render();
        return;
    }
    if (cancelled || point.distance(start)>22) return;
    if (pressed>=0) {
        if (targets[pressed].box.containsPoint(controlPoint(point))) {
            auto tap=targets[pressed].tap;
            gameUI::effect("Click-Button");tap();
        }
        return;
    }
    if (overview || !viewportRect.containsPoint(point) || !viewportRect.containsPoint(start)) return;
    // Taps on a gap between controls must not pass through to furniture.
    if (overControls(start) || overControls(point)) return;
    if (grabbed>=0) {
        if (selected!=grabbed) select(grabbed);
    } else if (page!=Room) home();
    else suggest(point,-1);
}
