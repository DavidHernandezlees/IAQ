#pragma once
#include "RoomProjection.h"
#include <vector>

namespace interior {
constexpr int paperStep=-1, decorated=-2;

// Each group is a need, with alternatives from simple to premium. These
// guide the shop without making a particular look or order compulsory.
inline std::vector<std::vector<int>> essentials(int room) {
    using namespace ice;
    switch (room) {
    case Bedroom: return {{Wardrobe,Closet},{Bed,Linen},{Dresser,Nightstand},{Lamp,Brass}};
    case RightLounge: return {{Media,TV},{Reading,Sofa,Cloud},{Table,Travertine},{Lamp,Brass,Chandelier}};
    case Kitchen: return {{Sink},{Fridge},{RangeHood},{Table,Island,OakTable},{Stool,OakChair}};
    case Bathroom: return {{Vanity},{Bath},{Toilet},{Mirror},{Rug,Wool}};
    case Dining: return {{Table,OakTable},{Chair,OakChair,Stool},{Dresser,Sideboard},{Lamp,Brass}};
    case Study: return {{Desk,Work},{Chair,Reading,OakChair},{Books,Library},{Lamp,Brass}};
    default: return {{Sofa,Cloud},{Table,Travertine},{Lamp,Brass,Chandelier},{Rug,Wool},{Reading,OakChair}};
    }
}
inline bool furnishedWith(const ice::RoomDesign &room,const std::vector<int> &choices) {
    for (const auto &p:room.pieces)
        if (std::find(choices.begin(),choices.end(),p.kind)!=choices.end()) return true;
    return false;
}
inline int nextUpgrade(int room,const ice::RoomDesign &design) {
    if (!design.wallpaper) return paperStep;
    for (const auto &choices:essentials(room)) {
        if (furnishedWith(design,choices)) continue;
        for (int kind:choices) if (kind<ice::decorSlots) return kind;
    }
    return decorated;
}

// Save IDs stay in catalog order. The order here only affects suggestions.
inline std::vector<int> suggestions(int room,int kind,bool wall) {
    using namespace ice;
    std::vector<int> result;
    auto include=[&](std::initializer_list<int> items) {
        for (int item:items) {
            if (item==kind || item<0 || item>=decorSlots) continue;
            if (std::find(result.begin(),result.end(),item)==result.end()) result.push_back(item);
        }
    };
    if (kind<0 && wall) include({Print,Chandelier,TV,Mirror,Clock,Art});
    switch(kind) {
    case Chandelier: include({TV,Cloud,OakTable,Travertine});break;
    case TV: include({Chandelier,Sideboard,Cloud,Reading});break;
    case Cloud: case Reading: case Chair: case Sofa: case SledBench:
        include({Travertine,Brass,Wool,Reading,Cloud,Olive}); break;
    case Bed: case Linen: case Nightstand: case Wardrobe: case Closet: case Dresser:
        include({Nightstand,Brass,Linen,Wool,Closet,Mirror}); break;
    case Island: case RangeHood: case Fridge: case Sink: case CocoaCart:
        include({OakChair,Island,Fridge,Sink,RangeHood,Sideboard}); break;
    case Toilet: case Vanity: case Bath:
        include({Mirror,Vanity,Bath,Olive,Wool,Toilet}); break;
    case OakTable: case OakChair: case Stool: case Table:
        include({OakTable,OakChair,Sideboard,Brass,Olive}); break;
    case Books: case Desk: case Work: case Library:
        include({Work,OakChair,Library,Brass,Reading,Print}); break;
    case Print: case Clock: case Mirror: case Art:
        include({Mirror,Print,Clock,Art,Sideboard}); break;
    case Rug: case Wool: case Travertine: case Hearth: case Media: case Fire:
        include({Cloud,Reading,Wool,Travertine,Media,Brass}); break;
    case SnowFir: case PenguinPlush: case GiftChest: case CanvasTent:
        include({PenguinPlush,CanvasTent,GiftChest,SnowFir,CrystalLamp}); break;
    case Lamp: case CrystalLamp: case Brass: case Plant: case Olive:
        include({Reading,Sideboard,Olive,Brass,Print}); break;
    default: break;
    }
    switch(room) {
    case Bedroom: include({Linen,Nightstand,Closet,Brass,Mirror,Wool,Reading,Print});break;
    case RightLounge: include({Media,Reading,Cloud,Travertine,Library,Olive,Brass,Wool}); break;
    case Kitchen: include({Island,OakChair,Sink,Fridge,RangeHood,Sideboard,Clock,Olive});break;
    case Bathroom: include({Bath,Vanity,Toilet,Mirror,Olive,Wool,Sideboard,Print});break;
    case Dining: include({OakTable,OakChair,Sideboard,Brass,Wool,Olive,Print,Clock}); break;
    case Study: include({Work,OakChair,Library,Brass,Reading,Wool,Print,Olive}); break;
    default: include({Cloud,Reading,Travertine,Wool,Hearth,Olive,Brass,Print});break;
    }
    include({Chair,Table,Rug,Art,Lamp,Plant,Books,Sofa});
    return result;
}

inline std::vector<int> roomPicks(int room,const ice::RoomDesign &design) {
    std::vector<int> picks;
    for (const auto &choices:essentials(room)) {
        if (furnishedWith(design,choices)) continue;
        for (int kind:choices) if (kind<ice::decorSlots) picks.push_back(kind);
    }
    // Keep the next suggested purchase first and both fixtures on page one.
    for(int kind:{int(ice::Chandelier),int(ice::TV)}) {
        if(kind>=ice::decorSlots) continue;
        auto it=std::find(picks.begin(),picks.end(),kind);
        if(it!=picks.end() && it-picks.begin()<6) continue;
        if(it!=picks.end()) picks.erase(it);
        picks.insert(picks.begin()+std::min<size_t>(picks.size(),6),kind);
    }
    // Once a room has the essentials, keep offering decor and upgrades.
    for (int kind:suggestions(room,-1,false))
        if (std::find(picks.begin(),picks.end(),kind)==picks.end()) picks.push_back(kind);
    return picks;
}

inline bool wallTap(float x,float y,int room) {
    // The floor meets the back wall at the same height in each panorama.
    const float wallWidth=ice::roomSpecs[room].width*.5f;
    const float unit=std::max(.143f*frontHeight,std::abs(x-frontWidth/2)/wallWidth);
    return y>=horizon-eyeHeight*unit;
}
}
