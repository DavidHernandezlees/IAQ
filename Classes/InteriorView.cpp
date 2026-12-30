#include "InteriorView.h"
#include "InteriorWallpaper.h"
#include "HouseShell.h"
#include "renderer/ccShaders.h"
#include <algorithm>
#include <cmath>
#include <cstring>
#include <string>
#include <vector>

USING_NS_CC;
namespace interior {
namespace {
#include "InteriorSprites.inc"
#include "PortraitModels.inc"
struct FrontTile {
    int page,x,y,width,height,dx,dy,pixelsPerMetre;
};
#include "LuxeSprites.inc"
static_assert(sizeof(luxeTiles)/sizeof(*luxeTiles)==8,"Incomplete Luxe artwork");
Sprite *luxeSprite(const FrontTile &tile) {
    return Sprite::create("interior/front/luxe"+std::to_string(tile.page)+".webp",
                          Rect(tile.x,tile.y,tile.width,tile.height));
}
constexpr float tileMetres=3.36f;
bool builtInModel(int kind) {
    const auto &f=ice::furnishings[kind];
    return kind>=ice::Cloud && kind<=ice::Hearth && f.art<0 &&
           std::strcmp(f.image,modelSources[kind-ice::Cloud])==0;
}
Sprite *model(int kind,int style,Vec2 &offset,float &pixels) {
    const auto &f=ice::furnishings[kind];
    if(style==ice::luxeStyle) {
        const auto &tile=luxeTiles[ice::luxeIndex(kind)][4];
        pixels=tile.pixelsPerMetre*tileMetres;
        offset={float(tile.dx),float(tile.dy)};
        return luxeSprite(tile);
    }
    if(builtInModel(kind)) {
        pixels=512;
        int n=kind-ice::Cloud;
        float x=std::ceil(f.shape.width*pixels/(2*tileMetres))+3;
        float y=std::ceil(f.shape.depth*pixels/(2*tileMetres))+3;
        return Sprite::create(n<12?"interior/portrait/furniture0.webp":"interior/portrait/furniture1.webp",
            Rect((n%4+.5f)*pixels-x,((n%12)/4+.5f)*pixels-y,2*x,2*y));
    }
    pixels=320;
    auto r=f.art<0?f.crop[1]:spriteRects[1][style][f.art];
    offset={r[0]+r[2]*.5f-pixels*.5f,pixels*.5f-r[1]-r[3]*.5f};
    if(f.art<0) return Sprite::create(std::string("interior/custom/")+f.image+"-top.png",Rect(r[0],r[1],r[2],r[3]));
    return Sprite::create("interior/iso/top"+std::to_string(style)+".webp",
        Rect((f.art%4)*pixels+r[0],(f.art/4)*pixels+r[1],r[2],r[3]));
}
Color3B finishColor(int kind,int style) {
    if(ice::furnishings[kind].art>=0 || style==0 || style==ice::luxeStyle) return Color3B::WHITE;
    return style==1?Color3B(189,245,226):Color3B(251,203,232);
}
int depth(const ice::PlacedItem &p) {
    if(ice::furnishings[p.kind].placement=='r') return 10;
    return p.onWall()?30:20;
}
Vec2 position(const ice::PlacedItem &p,int id) {
    auto q=ice::roomPosition(p,id);
    return planPoint(q.x,q.y,id);
}
}
namespace {
#include "FrontSprites.inc"
static_assert(sizeof(frontTiles)/sizeof(*frontTiles)==ice::Hearth+1,"Incomplete front camera artwork");
int frontModel(int kind) {
    return builtInModel(kind)?kind:ice::furnishings[kind].art;
}
Sprite *frontSprite(int id,const FrontTile &tile) {
    const std::string sheet=id<ice::Cloud?"toys":"home";
    return Sprite::create("interior/front/"+sheet+std::to_string(tile.page)+".webp",
                          Rect(tile.x,tile.y,tile.width,tile.height));
}
Color3B frontColor(int kind,int style) {
    if (ice::furnishings[kind].art>=0 && style)
        return style==1?Color3B(164,255,227):Color3B(231,186,255);
    return finishColor(kind,style);
}
// Each view is photographed separately. Tight atlas bounds keep the feet
// on the same physical contact plane when a piece turns or changes scale.
struct Cutout { int x,y,w,h; };
struct CollectionItem {
    int kind,style;
    ice::Footprint metres;
    Cutout front,side,back;
};
const char *const fixturePage="interior/front/fixtures.png";
const char *const collectionPages[]={"interior/front/collection.png",
    "interior/front/profile.png","interior/front/reverse.png",fixturePage};
const CollectionItem *collectionItem(int kind,int style) {
    using namespace ice;
    static const CollectionItem items[]={
        {Chair,0,{.57f,.58f,1.02f},{78,8,163,301},{83,4,148,309},{72,3,170,307}},
        {Sofa,0,{2.05f,.88f,1.f},{312,76,317,207},{364,58,214,248},{306,78,327,212}},
        {Wardrobe,0,{1.36f,.64f,1.99f},{682,1,205,309},{726,1,119,312},{675,3,219,310}},
        {Bed,0,{1.46f,2.13f,1.03f},{956,27,286,272},{950,37,271,264},{951,44,295,254}},
        {Dresser,0,{1.32f,.62f,1.03f},{14,357,284,245},{81,347,181,272},{12,352,292,255}},
        {Table,0,{1.29f,.68f,.65f},{321,390,299,193},{363,374,221,221},{320,380,300,204}},
        {Desk,0,{1.49f,.73f,.92f},{632,367,303,230},{689,360,197,251},{634,367,301,237}},
        {Lamp,0,{.63f,.62f,1.8f},{1034,317,125,313},{1035,314,126,314},{1029,313,137,317}},
        {Reading,2,{1.07f,1.f,.99f},{12,651,288,276},{52,657,221,271},{12,662,291,265}},
        {Cloud,2,{2.55f,1.04f,.98f},{311,715,318,143},{370,685,214,220},{309,701,321,170}},
        {Closet,2,{1.63f,.65f,2.1f},{682,631,206,303},{718,627,137,313},{672,627,226,308}},
        {Linen,2,{2.06f,2.18f,1.24f},{937,665,316,243},{938,654,291,258},{933,675,320,230}},
        {Nightstand,2,{.65f,.49f,1.09f},{62,949,189,304},{96,942,138,311},{58,944,197,309}},
        {Olive,2,{1.16f,.94f,1.78f},{351,941,236,312},{356,941,215,312},{351,940,243,313}},
        {Media,2,{2.32f,.53f,1.7f},{627,989,311,252},{709,975,151,276},{625,986,315,261}},
        {OakTable,2,{2.17f,1.07f,1.44f},{940,958,313,269},{944,948,283,292},{946,947,303,292}}
    };
    if(frontModel(kind)!=kind) return nullptr;
    for(const auto &item:items)
        if(kind==item.kind && (style==item.style || (item.style==0 && style<ice::luxeStyle)))
            return &item;
    return nullptr;
}
// A soft alpha cutoff suppresses the faint matte around fine fabric and wood.
const char *cutoutFragment=
    "#ifdef GL_ES\nprecision mediump float;\nvarying lowp vec4 v_fragmentColor;\n"
    "#else\nvarying vec4 v_fragmentColor;\n#endif\n"
    "varying vec2 v_texCoord;\n"
    "void main(){vec4 tex=texture2D(CC_Texture0,v_texCoord);"
    // Keep grain, stitching and highlights when a classic item is refinished.
    // White and red (blocked) vertices retain the original texture colours.
    "if(v_fragmentColor.g>v_fragmentColor.r){"
    "float light=dot(tex.rgb,vec3(0.299,0.587,0.114));"
    "tex.rgb=mix(tex.rgb,vec3(min(tex.a,1.13*light)),0.84);}"
    "gl_FragColor=tex*v_fragmentColor*smoothstep(0.16,0.43,tex.a);}";
const char *outlineFragment=
    "#ifdef GL_ES\nprecision mediump float;\nvarying lowp vec4 v_fragmentColor;\n"
    "#else\nvarying vec4 v_fragmentColor;\n#endif\n"
    "varying vec2 v_texCoord;\n"
    "void main(){float a=texture2D(CC_Texture0,v_texCoord).a;"
    "gl_FragColor=vec4(v_fragmentColor.rgb,v_fragmentColor.a*a*smoothstep(0.16,0.43,a));}";
// Cocos batches sprite vertices in world space. Pair its projection-only
// vertex shader with the alpha-mask fragment shader to avoid a second transform.
GLProgramState *furnitureShader(bool cutout) {
    const char *key=cutout?"ice.interior.cutout":"ice.interior.outline";
    const char *fragment=cutout?cutoutFragment:outlineFragment;
    auto cache=GLProgramCache::getInstance();
    auto program=cache->getGLProgram(key);
    if (!program) {
        program=GLProgram::createWithByteArrays(ccPositionTextureColor_noMVP_vert,fragment);
        if (!program) return nullptr;
        cache->addGLProgram(program,key);
#if CC_ENABLE_CACHE_TEXTURE_DATA
        Director::getInstance()->getEventDispatcher()->addCustomEventListener(EVENT_RENDERER_RECREATED,
            [key,fragment](EventCustom *) {
                auto p=GLProgramCache::getInstance()->getGLProgram(key);
                if (!p) return;
                p->reset();
                p->initWithByteArrays(ccPositionTextureColor_noMVP_vert,fragment);
                p->link();
                p->updateUniforms();
            });
#endif
    }
    return GLProgramState::getOrCreateWithGLProgram(program);
}
Sprite *collectionSprite(const CollectionItem &item,int turn,int style) {
    const int page=turn==0?0:turn==2?2:1;
    const auto &r=page==0?item.front:page==1?item.side:item.back;
    auto sprite=Sprite::create(collectionPages[page],Rect(r.x,r.y,r.w,r.h));
    if (!sprite) return nullptr;
    if(auto shader=furnitureShader(true)) sprite->setGLProgramState(shader);
    if(style!=item.style)
        sprite->setColor(style==1?Color3B(144,243,211):Color3B(147,171,236));
    return sprite;
}
Sprite *fixture(int kind,int style) {
    static const Cutout lights[]={{64,71,380,422},{36,546,421,378},{28,981,462,392}};
    static const Cutout screens[]={{574,128,512,286},{565,585,529,295},{554,1016,551,315}};
    if (style<0 || style>=3) return nullptr;
    const auto &r=kind==ice::Chandelier?lights[style]:screens[style];
    auto sprite=Sprite::create(fixturePage,Rect(r.x,r.y,r.w,r.h));
    if (sprite) if(auto shader=furnitureShader(true)) sprite->setGLProgramState(shader);
    return sprite;
}
void selection(Node *node,Sprite *sprite,bool valid) {
    // Trace the actual alpha silhouette, including cutouts and mirrored
    // edges. Reuse the existing atlas and keep the stroke in screen units.
    auto shader=furnitureShader(false);
    if (!shader) return;
    const float radius=4.5f/node->getParent()->getScale();
    for (int i=0;i<8;++i) {
        auto rim=Sprite::createWithTexture(sprite->getTexture(),sprite->getTextureRect());
        rim->setGLProgramState(shader);
        rim->setBlendFunc(BlendFunc::ALPHA_NON_PREMULTIPLIED);
        rim->setOpacityModifyRGB(false);
        if (sprite->getPolygonInfo().getVertCount()>4) {
            rim->setContentSize(sprite->getContentSize());
            rim->setPolygonInfo(sprite->getPolygonInfo());
        } else rim->setFlippedX(sprite->isFlippedX());
        rim->setScale(sprite->getScaleX(),sprite->getScaleY());
        rim->setRotation(sprite->getRotation());
        rim->setPosition(sprite->getPosition()+Vec2::forAngle(i*.78539816f)*radius);
        rim->setColor(valid?Color3B(255,248,199):Color3B(255,83,60));
        node->addChild(rim,1);
    }
}
}

void releaseFurniturePages(bool all) {
    // A page can be shared by many pieces. Keep live orientations cached
    // and trim unused pages once the previous frame's sprites are released.
    auto cache=Director::getInstance()->getTextureCache();
    for(const auto &path:collectionPages) {
        auto texture=cache->getTextureForKey(path);
        if(texture && (all || texture->getReferenceCount()==1)) cache->removeTextureForKey(path);
    }
    auto trim=[&](const std::string &prefix,int pages) {
        for(int i=0;i<pages;++i) {
            const auto path="interior/"+prefix+std::to_string(i)+".webp";
            auto texture=cache->getTextureForKey(path);
            if (texture && (all || texture->getReferenceCount()==1)) cache->removeTextureForKey(path);
        }
    };
    for(int set=0;set<2;++set) {
        int pages=0;
        for(int k=set?int(ice::Cloud):0;k<=(set?int(ice::Hearth):ice::Cloud-1);++k)
            for(const auto &tile:frontTiles[k]) pages=std::max(pages,tile.page+1);
        trim(set?"front/home":"front/toys",pages);
    }
    int pages=0;
    for(const auto &model:luxeTiles)
        for(const auto &tile:model) pages=std::max(pages,tile.page+1);
    trim("front/luxe",pages);
    // Rugs use the overhead artwork for an undistorted source texture.
    trim("portrait/furniture",2);
    trim("iso/top",ice::luxeStyle);
}
int backdropId(int id) {
    // Playhouse Studio also supports rooms without a dedicated backdrop.
    return id>ice::Dining?int(ice::Lounge):id;
}
namespace {
// Original pendants are baked into the panorama. Reuse matching strips of
// plaster, ceiling, cornice and joinery from the same shell while a new light
// is installed. Rectangles use the 960 x 540 reference camera, before zoom.
void clearBuiltInLights(Sprite *shell,int id) {
    const Size size=shell->getContentSize();
    const float sx=size.width*frontHeight/(540*shellWidth);
    const float sy=size.height*frontHeight/(540*shellHeight);
    const float left=size.width*.5f-480*sx;
    const float top=size.height*(.5f+(shellCenterY-frontHeight)/shellHeight);
    auto fill=[&](float x,float y,float w,float h,float srcX,float srcY,float sw,float sh) {
        auto strip=Sprite::createWithTexture(shell->getTexture(),
            {left+srcX*sx,top+srcY*sy,sw*sx,sh*sy});
        if(!strip) return strip;
        strip->setAnchorPoint({0,1});
        strip->setPosition(left+x*sx,size.height-top-y*sy);
        strip->setScaleX(w/sw);strip->setScaleY(h/sh);
        strip->setColor(shell->getColor());
        shell->addChild(strip);
        return strip;
    };
    auto across=[&](float x,float y,float w,float h,float src,float sw) {
        fill(x,y,w,h,src,y,sw,h);
    };
    // The door frame is symmetrical at the top. Mirror the exposed corner,
    // then continue the vertical grain from below the original pendant.
    auto door=[&](float x,float w,float src,float bottom) {
        auto corner=fill(x,129,w,8,src,129,w,8);
        if(corner) corner->setFlippedX(true);
        fill(x,137,w,bottom-137,x,bottom+2,w,bottom-137);
    };
    auto cord=[&](float x,float y,float h) {across(x-3,y,6,h,x-11,6);};
    switch(id) {
        case ice::Lounge:
            for(float x:{428.f,472.f,504.f}) cord(x,40,64);
            across(497,66,24,35,520,24);
            across(463,81,34,21,432,26);
            across(398,101,122,56,360,38);
            break;
        case ice::RightLounge:
            for(float x:{453.f,497.f,529.f}) cord(x,40,64);
            across(522,66,24,35,546,24);
            across(488,81,34,21,455,32);
            across(423,101,123,28,355,66);
            door(423,64,528,157);
            across(423,101,35,56,385,35);
            across(487,129,33,8,514,33);
            break;
        case ice::Bedroom:
            cord(566,45,60);
            across(529,100,73,34,454,73);
            break;
        case ice::Dining:
            cord(475,22,75);
            across(431,90,89,42,524,89);
            break;
        case ice::Kitchen:
            // Three hanging shades cross the cupboard, range and door.
            for(float x:{398.f,480.f,561.f}) cord(x,36,75);
            fill(371,108,137,41,371,151,137,20);
            across(534,108,54,21,590,54);
            door(534,54,631,149);
            break;
        default: break;
    }
}
}
void frontRoom(Node *parent,int id,int theme,int wallpaper,const cocos2d::Rect &visible,
               bool chandelier) {
    const auto path="interior/front/room"+std::to_string(backdropId(id))+".webp";
    auto shell=Sprite::create(path);
    if (!shell) return;
    shell->setScaleX(shellWidth/shell->getContentSize().width);
    shell->setScaleY(shellHeight/shell->getContentSize().height);
    shell->setPosition(frontWidth/2,shellCenterY);
    if (ice::roomSpecs[id].theme!=theme) {
        const Color3B finishes[]={{255,241,219},{255,253,244},{182,151,132},{240,241,237},{220,237,216}};
        shell->setColor(finishes[theme]);
    }
    if(chandelier) clearBuiltInLights(shell,backdropId(id));
    parent->addChild(shell,-1);
    paper::install(parent,backdropId(id),wallpaper,visible,chandelier);
}
Node *planBackground(Node *lounge,Size size) {
    // Use a low-resolution Gaussian blur. Extra pixels around the viewport keep
    // the two blur passes from sampling a dark border at the screen edges.
    constexpr int pad=4, step=8;
    const int w=int(std::ceil(size.width/step))+2*pad;
    const int h=int(std::ceil(size.height/step))+2*pad;
    auto room=RenderTexture::create(w,h,Texture2D::PixelFormat::RGBA8888,GL_DEPTH24_STENCIL8);
    auto horizontal=RenderTexture::create(w,h);
    auto result=RenderTexture::create(w,h);
    if (!room || !horizontal || !result) return LayerColor::create(Color4B(96,96,96,255));

    auto source=Node::create();
    source->addChild(lounge);
    source->setScale(1.f/step);
    source->setPosition(pad,pad);
    // The room uses stencil masks around the wallpaper and fixtures.
    room->beginWithClear(.5f,.5f,.5f,1,1,0);
    source->visit();
    room->end();

    // Separable Gaussian using the built-in sprite shaders. The weights
    // sum to 255. Convert to grey and soften contrast in the last pass.
    auto blur=[&](RenderTexture *input,RenderTexture *output,bool vertical) {
        const GLubyte weights[]={6,16,31,47,55,47,31,16,6};
        const float base=vertical?.08f:0.f;
        output->beginWithClear(base,base,base,1);
        for(int i=-pad;i<=pad;++i) {
            auto sample=Sprite::createWithTexture(input->getSprite()->getTexture());
            sample->setFlippedY(true);
            sample->setPosition(w*.5f+(vertical?0:i),h*.5f+(vertical?i:0));
            sample->setBlendFunc({GL_ONE,GL_ONE});
            sample->setOpacityModifyRGB(true);
            sample->setOpacity(weights[i+pad]);
            if (vertical) sample->setColor(Color3B(156,161,159));
            sample->visit();
        }
        output->end();
    };
    blur(room,horizontal,false);
    blur(horizontal,result,true);
    // The Cocos 3.10 grayscale shader ignores vertex opacity, so only
    // apply it after the weighted samples have been accumulated.
    result->getSprite()->setGLProgramState(GLProgramState::getOrCreateWithGLProgramName(
        GLProgram::SHADER_NAME_POSITION_GRAYSCALE));
    result->getSprite()->getTexture()->setAntiAliasTexParameters();
    result->getSprite()->setScale(step);
    result->setPosition(size.width*.5f,size.height*.5f);
    return result;
}

void wallpaperSample(Node *parent,int pattern,Rect box) {
    auto drawing=DrawNode::create();
    drawing->setPosition(box.origin);
    paper::pattern(drawing,pattern,box.size.width,box.size.height);
    parent->addChild(drawing);
}

namespace {
// Cocos interpolates atlas UVs affinely. Subdivide textured surfaces to
// follow the perspective across their depth, keeping the original anchor
// for dragging and the projected bounding box for the editor popup.
template<class Surface>
void projectSprite(Sprite *sprite,FrontPoint anchor,int id,int cols,int rows,Surface surfacePoint) {
    const auto quad=sprite->getQuad();
    const int stride=cols+1;
    std::vector<V3F_C4B_T2F> vertices(stride*(rows+1));
    std::vector<unsigned short> indices;
    indices.reserve(6*cols*rows);
    Vec2 lo(1e6f,1e6f),hi(-1e6f,-1e6f);
    for(int j=0;j<=rows;++j) for(int i=0;i<=cols;++i) {
        const float u=float(i)/cols,v=float(j)/rows;
        const auto q=frontProject(surfacePoint(u,v),id);
        const float x=q.x-anchor.x,y=q.y-anchor.y;
        lo.x=std::min(lo.x,x);lo.y=std::min(lo.y,y);
        hi.x=std::max(hi.x,x);hi.y=std::max(hi.y,y);
        const int k=j*stride+i;
        auto &vert=vertices[k];
        vert.vertices=Vec3(x,y,0);
        vert.colors=Color4B::WHITE;
        vert.texCoords.u=quad.bl.texCoords.u+u*(quad.br.texCoords.u-quad.bl.texCoords.u);
        vert.texCoords.v=quad.bl.texCoords.v+v*(quad.tl.texCoords.v-quad.bl.texCoords.v);
        if (i<cols && j<rows) {
            for (int index:{k,k+1,k+stride,k+stride,k+1,k+stride+1})
                indices.push_back(static_cast<unsigned short>(index));
        }
    }
    for (auto &v:vertices) {v.vertices.x-=lo.x;v.vertices.y-=lo.y;}
    PolygonInfo info;
    info.setTriangles({vertices.data(),indices.data(),int(vertices.size()),int(indices.size())});
    sprite->setContentSize({hi.x-lo.x,hi.y-lo.y});
    sprite->setPosition((hi+lo)*.5f);
    sprite->setPolygonInfo(info); // Copies both buffers into the sprite.
}

Sprite *floorCover(const ice::PlacedItem &p,int id,ice::RoomPoint origin,FrontPoint anchor) {
    // Use the unforeshortened weave, including fringe and any mirrored trim.
    Vec2 center;
    float pixels;
    auto carpet=model(p.kind,p.style,center,pixels);
    if (!carpet) return nullptr;
    const auto size=carpet->getContentSize();
    const auto facing=pose(p);
    const float scale=tileMetres*p.scale/(100*pixels);
    const float elevation=ice::footprint(p).height;
    projectSprite(carpet,anchor,id,12,12,[=](float u,float v){
        const float x=(center.x+(u-.5f)*size.width)*scale;
        const float y=(center.y+(v-.5f)*size.height)*scale;
        return floorPoint(origin,facing,x,y,elevation);
    });
    return carpet;
}

// The main horizontal plane of each mesh, in metres, from the Blender
// sources. The full catalog height includes cushions, lamps and ornaments.
float topHeight(int kind,bool luxe,int turn) {
    switch(kind) {
        case ice::Cloud:case ice::Reading:
            return turn==2?.97f:turn==0?.52f:.70f;
        case ice::Travertine:return luxe?.43f:.46f;
        case ice::Linen:return turn==2?1.35f:.80f;
        case ice::Nightstand:return .57f;
        case ice::Closet:case ice::Library:return 2.04f;
        case ice::Sideboard:return .78f;
        case ice::Media:return .53f;
        case ice::Island:case ice::RangeHood:case ice::Sink:case ice::Vanity:return .966f;
        case ice::Fridge:return 2.f;
        case ice::Bath:return .63f;
        case ice::Toilet:return .445f;
        case ice::OakTable:return .816f;
        case ice::OakChair:return turn==2?.86f:.51f;
        case ice::Work:return .798f;
        case ice::Hearth:return luxe?1.29f:1.21f;
        default:return 0;
    }
}

void projectFurniture(Sprite *sprite,const FrontTile &tile,const ice::PlacedItem &p,
                      int id,ice::RoomPoint origin,FrontPoint anchor,float height) {
    const auto facing=pose(p);
    const auto bounds=ice::footprint(p);
    const float scale=p.scale*.01f;
    auto surface=furnitureSurface(bounds,facing.rotation(),height*scale);
    const float metrePerPixel=scale/tile.pixelsPerMetre;
    // Only the baked side facing the camera is available. Near the centre
    // line blend out its correction before that face would turn inside out.
    const float side=surface.sine>0?origin.x:-origin.x;
    const float view=surface.sine==0?1.f/std::max(1.f,std::abs(origin.x)/1.25f):
        std::max(0.f,std::min(1.f,(side-bounds.width*.5f)/1.3f));
    // Keep the relief of the upholstery and props that sit proud of their
    // plane. Only hard-edged cabinet faces and the bed use its full depth.
    const float relief=p.kind==ice::Cloud || p.kind==ice::Reading || p.kind==ice::OakChair?.42f:
        p.kind==ice::Hearth || p.kind==ice::Sideboard || p.kind==ice::OakTable ||
        p.kind==ice::Island || p.kind==ice::Travertine || p.kind==ice::Work?.63f:1.f;
    const float blend=view*relief;
    // The upholstered base is rounded below the visible fabric. Seat it
    // on the floor at the bottom of the frame (brass plinth on Luxe).
    if (p.kind==ice::Cloud || p.kind==ice::Reading)
        origin.z-=(p.style==ice::luxeStyle?.026f:.06f)*scale;
    const int steps=p.kind==ice::Media?36:24;
    projectSprite(sprite,anchor,id,steps,steps,[=](float u,float v){
        const float x=((u-.5f)*tile.width+tile.dx)*metrePerPixel*(facing.mirrored?-1:1);
        const float y=((v-.5f)*tile.height+tile.dy)*metrePerPixel;
        auto q=surface.local(x,y);
        if (p.kind==ice::Media && surface.sine!=0) {
            // The TV is a thin vertical screen set into a wider console.
            // Blend onto its plane above the stand, keeping the bezel straight.
            auto screen=surface;
            screen.halfWidth=.041f*scale;
            screen.halfDepth=.985f*scale;
            // Extend the vertical plane past the antialiased top trim.
            screen.top=1.64f*scale;
            const auto glass=screen.local(x,y);
            const float mix=std::max(0.f,std::min(1.f,(glass.z/scale-.42f)/.26f));
            q={q.x+(glass.x-q.x)*mix,q.y+(glass.y-q.y)*mix,q.z+(glass.z-q.z)*mix};
        }
        return ice::RoomPoint{origin.x+x+(q.x-x)*blend,origin.y+q.y*blend,
                              origin.z+y+(q.z-y)*blend};
    });
}
void floorShadow(Node *node,const ice::PlacedItem &p,int id,ice::RoomPoint origin,FrontPoint anchor) {
    const bool rug=ice::furnishings[p.kind].placement=='r';
    const bool round=p.kind==ice::Chair || p.kind==ice::Brass || p.kind==ice::Lamp || p.kind==ice::Olive ||
        p.kind==ice::Travertine || p.kind==ice::OakTable || p.kind==ice::OakChair ||
        p.kind==ice::Toilet || p.kind==ice::Bath;
    auto shadow=Sprite::create(round?"interior/portrait/round.png":"interior/portrait/contact.png");
    if (!shadow) return;
    auto f=ice::footprint(p);
    const auto product=collectionItem(p.kind,p.style);
    if (product) {
        f=product->metres;
        if(pose(p).rotation()%2) std::swap(f.width,f.depth);
        f.width*=p.scale*.01f;
        f.depth*=p.scale*.01f;
    }
    const float spread=rug?1.36f:round?1.66f:product?1.40f:1.60f;
    projectSprite(shadow,anchor,id,6,6,[=](float u,float v){
        return ice::RoomPoint{origin.x+(u-.5f)*f.width*spread,
                              origin.y+(v-.5f)*f.depth*spread,0.f};
    });
    shadow->setOpacity(rug?118:round?109:product?125:167);
    node->addChild(shadow);
}
}

bool frontHit(Node *node,Vec2 world,float pad) {
    auto sprite=static_cast<Sprite *>(node->getChildByName("model"));
    if (!sprite) return false;
    auto box=sprite->getBoundingBox();
    box.origin-=Vec2(pad,pad);
    box.size.width+=2*pad;
    box.size.height+=2*pad;
    if (!box.containsPoint(node->convertToNodeSpace(world))) return false;
    // Empty corners of a foreshortened rug or print are bare floor/wall.
    // Use the actual drawn mesh so drag, mirror and preview transforms agree.
    const auto &mesh=sprite->getPolygonInfo().triangles;
    if (mesh.vertCount<=4) return true;
    const auto q=sprite->convertToNodeSpace(world);
    for(int i=0;i<mesh.indexCount;i+=3) {
        bool positive=false,negative=false;
        for (int k=0;k<3;++k) {
            const auto &a=mesh.verts[mesh.indices[i+k]].vertices;
            const auto &b=mesh.verts[mesh.indices[i+(k+1)%3]].vertices;
            Vec2 edge(b.x-a.x,b.y-a.y),delta(q.x-a.x,q.y-a.y);
            const float cross=edge.cross(delta);
            positive|=cross>0;
            negative|=cross<0;
            const float len=edge.lengthSquared();
            if (len>0 && cross*cross<=pad*pad*len) {
                const float t=std::max(0.f,std::min(1.f,delta.dot(edge)/len));
                if ((delta-edge*t).lengthSquared()<=pad*pad) return true;
            }
        }
        if (positive!=negative) return true;
    }
    return false;
}

Node *frontPiece(Node *parent,const ice::PlacedItem &p,int id,bool selected,bool valid) {
    const auto &asset=ice::furnishings[p.kind];
    const bool rug=asset.placement=='r';
    const auto world=ice::roomPosition(p,id);
    const auto point=frontProject(world,id);
    auto node=Node::create();
    const int depth=p.kind==ice::Chandelier?2000:rug?1:1000-int(std::round(100*world.y));
    // Keep rugs on the floor even during a shop preview or drag.
    parent->addChild(node,selected && !rug?10000:depth);
    node->setPosition(point.x,point.y);
    // Keep pieces from old saves reachable with the popup's Next control,
    // even when their anchors lie behind the cutaway or outside the frame.
    if (!selected && (!point.visible || (p.onWall() && ice::wallSide(p)==ice::South))) return node;
    auto facing=pose(p);
    const int modelId=frontModel(p.kind);
    Sprite *sprite=nullptr;
    const float unit=point.unit*p.scale/100.f;
    const auto product=collectionItem(p.kind,p.style);
    if(p.kind==ice::Chandelier || p.kind==ice::TV) {
        sprite=fixture(p.kind,p.style);
        if(!sprite) return node;
        const auto f=ice::footprint(p);
        if(p.kind==ice::Chandelier) {
            // The upper rim stays on the ceiling at every size.
            const float height=f.height*point.unit;
            sprite->setScale(height/sprite->getContentSize().height);
            sprite->setPosition(0,height*.5f);
            sprite->setFlippedX(p.flipped);
        } else {
            const auto side=ice::wallSide(p);
            auto surfacePoint=[=](float u,float v) {
                return wallPoint(world,side,(u-.5f)*f.width*(p.flipped?-1:1),v*f.height);
            };
            projectSprite(sprite,point,id,16,1,surfacePoint);
            // Tight contact shadow between the frame and its mounting wall.
            if(auto shade=fixture(p.kind,p.style)) {
                projectSprite(shade,point,id,16,1,surfacePoint);
                shade->setPosition(shade->getPosition()+Vec2(.012f,-.027f)*point.unit);
                shade->setColor(Color3B::BLACK);
                shade->setOpacity(67);
                node->addChild(shade);
            }
        }
    } else if(product) {
        const int turn=facing.rotation();
        sprite=collectionSprite(*product,turn,p.style);
        if(!sprite) return node;
        const bool side=(turn%2)!=0;
        const float scale=p.scale*.01f;
        const auto &m=product->metres;
        const float width=(side?m.depth:m.width)*scale;
        const float length=(side?m.width:m.depth)*scale;
        const float hi=m.height*scale;
        // Use the same camera as the room. The lower edge rests on the near
        // legs, while the headboard and the top of tall cases sit farther back.
        const bool bed=p.kind==ice::Bed || p.kind==ice::Linen;
        const float top=bed && !side?(turn==0?.45f:-.39f):.04f;
        const auto foot=frontProject({world.x,world.y-.42f*length,0},id);
        const auto crown=frontProject({world.x,world.y+top*length,hi},id);
        const float w=width*point.unit+(side?length*point.unit*.115f:0.f);
        const auto size=sprite->getContentSize();
        sprite->setScale(w/size.width,(crown.y-foot.y)/size.height);
        sprite->setFlippedX((turn==3)!=facing.mirrored);
        sprite->setPosition(0,(crown.y+foot.y)*.5f-point.y);
    } else if (rug) {
        sprite=floorCover(p,id,world,point);
        if (!sprite) return node;
    } else if (modelId>=0 && modelId<=ice::Hearth) {
        const int turn=facing.mirrored?(4-facing.rotation())%4:facing.rotation();
        const int facingIndex=p.onWall()?0:turn;
        const bool luxe=p.style==ice::luxeStyle;
        const auto &tile=luxe?luxeTiles[ice::luxeIndex(p.kind)][facingIndex]:frontTiles[modelId][facingIndex];
        sprite=luxe?luxeSprite(tile):frontSprite(modelId,tile);
        if (!sprite) return node;
        const float height=topHeight(modelId,luxe,turn);
        if (p.onWall()) {
            const auto f=ice::footprint(p);
            const auto wall=ice::wallSide(p);
            projectSprite(sprite,point,id,12,1,[=](float u,float v){
                return wallPoint(world,wall,(u-.5f)*f.width*(p.flipped?-1:1),v*f.height);
            });
        } else if (height>0) {
            projectFurniture(sprite,tile,p,id,world,point,height);
        } else {
            const float sx=unit/tile.pixelsPerMetre;
            sprite->setScale(sx);
            sprite->setPosition((facing.mirrored?-tile.dx:tile.dx)*sx,tile.dy*sx);
            sprite->setFlippedX(facing.mirrored);
        }
    } else {
        // Imported catalogs have no frontal render. Preserve their custom image.
        Vec2 offset;float pixels;
        sprite=model(p.kind,p.style,offset,pixels);
        if (!sprite) return node;
        sprite->setScale(unit*tileMetres/pixels);
        sprite->setRotation(facing.rotation()*90.f);
        sprite->setPosition(0,sprite->getBoundingBox().size.height*.5f);
        sprite->setFlippedX(facing.mirrored);
    }
    sprite->setName("model");
    if(!valid) sprite->setColor(Color3B(255,150,137));
    else if(!product && p.kind!=ice::TV && p.kind!=ice::Chandelier)
        sprite->setColor(rug?finishColor(p.kind,p.style):frontColor(p.kind,p.style));
    if (selected && !inFront(p,id)) {
        const auto box=sprite->getBoundingBox();
        const float mx=std::min(frontWidth/2,box.size.width/2+10);
        const float my=std::min(frontHeight/2,box.size.height/2+10);
        node->setPosition(std::max(mx,std::min(frontWidth-mx,point.x+box.getMidX()))-box.getMidX(),
                          std::max(my,std::min(frontHeight-my,point.y+box.getMidY()))-box.getMidY());
        sprite->setOpacity(180);
    }
    if (!p.onWall()) {
        auto f=ice::footprint(p);
        floorShadow(node,p,id,world,point);
        if(p.kind==ice::Brass || p.kind==ice::Nightstand || p.kind==ice::Lamp)
            surface(node,"glow.png",{-unit*.67f,(f.height*.87f)*point.unit-unit*.67f,
                                      unit*1.34f,unit*1.34f},1);
    }
    if (selected) selection(node,sprite,valid);
    node->addChild(sprite,2);
    return node;
}

int roomAt(Vec2 point,int foreground) {
    auto inside=[point](int id) {
        auto q=(point-planPoint(0,0,id))/metre;
        return ice::insideFloor(ice::roomSpecs[id],q.x,q.y);
    };
    if (inside(foreground)) return foreground;
    for(int i=ice::houseRoomCount-1;i>=0;--i) if(inside(i)) return i;
    return -1;
}
void thumbnail(Node *parent,int kind,int style,Rect box) {
    if(kind<0 || kind>=ice::decorSlots) return;
    const auto item=collectionItem(kind,style);
    if(item || kind==ice::Chandelier || kind==ice::TV) {
        if(auto sprite=item?collectionSprite(*item,0,style):fixture(kind,style)) {
            auto size=sprite->getContentSize();
            sprite->setScale(std::min(box.size.width/size.width,box.size.height/size.height));
            sprite->setPosition(box.getMidX(),box.getMidY());
            parent->addChild(sprite);
            return;
        }
    }
    float pixels;Vec2 offset;
    const int id=frontModel(kind);
    const bool catalog=style!=ice::luxeStyle && id>=0 && id<=ice::Hearth;
    auto sprite=style==ice::luxeStyle?luxeSprite(luxeTiles[ice::luxeIndex(kind)][0]):catalog?
        Sprite::create("interior/front/catalog.webp",Rect((id%8)*192,(id/8)*160,192,160)):
        model(kind,style,offset,pixels);
    if (!sprite) return;
    sprite->setColor(frontColor(kind,style));
    auto size=sprite->getContentSize();
    if(catalog) {
        const auto &tile=frontTiles[id][0];
        const float factor=std::min(184.f/tile.width,152.f/tile.height);
        size=Size(tile.width*factor,tile.height*factor);
    }
    sprite->setScale(std::min(box.size.width/size.width,box.size.height/size.height));
    sprite->setPosition(box.getMidX(),box.getMidY());
    parent->addChild(sprite);
}
void planPiece(Node *parent,const ice::PlacedItem &p,int id) {
    auto node=Node::create();
    parent->addChild(node,depth(p));
    node->setPosition(position(p,id));
    if(p.kind==ice::Chandelier || p.kind==ice::TV) {
        const auto f=ice::footprint(p);
        if(p.kind==ice::Chandelier) {
            // A small symbol leaves the furniture directly below it visible.
            thumbnail(node,p.kind,p.style,{-32,-32,64,64});
        } else {
            node->setRotation(90.f*ice::wallSide(p));
            thumbnail(node,p.kind,p.style,{-f.width*metre/2,-38,f.width*metre,48});
        }
        return;
    }
    auto facing=pose(p);
    Vec2 center;
    float pixels;
    // The old overhead icon is an upholstered armchair. Use the wooden
    // dining chair outline for the spindle chair on built-in plans.
    const bool wood=p.kind==ice::Chair && collectionItem(p.kind,p.style) &&
                    ice::OakChair<ice::decorSlots && builtInModel(ice::OakChair);
    auto sprite=model(wood?int(ice::OakChair):p.kind,p.style,center,pixels);
    if (!sprite) return;
    sprite->setColor(wood && p.style==0?Color3B(183,125,76):
                     finishColor(wood?int(ice::OakChair):p.kind,p.style));
    const float scale=metre*tileMetres/pixels*p.scale/100.f;
    if (facing.mirrored) center.x=-center.x;
    for (int i=0;i<facing.rotation();++i) center={center.y,-center.x};
    sprite->setFlippedX(facing.mirrored);
    sprite->setRotation(90.f*facing.rotation());
    sprite->setName("model");sprite->setPosition(center*scale);sprite->setScale(scale);
    node->addChild(sprite,2);
    auto f=ice::footprint(p);
    if (!p.onWall()) {
        if(wood) f.width=f.depth=.58f*p.scale*.01f;
        const float size=ice::furnishings[p.kind].placement=='r'?1.39f:1.59f;
        float w=f.width*metre*size,h=f.depth*metre*size;
        bool round=wood || p.kind==ice::Bath || p.kind==ice::OakTable || p.kind==ice::OakChair ||
                   p.kind==ice::Travertine || p.kind==ice::Brass || p.kind==ice::Olive || p.kind==ice::Toilet;
        auto shadow=surface(node,round?"round.png":"contact.png",{-w/2+4,-h/2-6,w,h});
        if(shadow) shadow->setOpacity(wood?110:size<1.4f?88:180);
        if(p.kind==ice::Brass || p.kind==ice::Nightstand || p.kind==ice::Lamp)
            surface(node,"glow.png",{-110,-110,220,220},1);
    }
}
}
