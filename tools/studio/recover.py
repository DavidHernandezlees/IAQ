"""Recover IAQ's supplied FlatBuffer scenes to a fresh Cocos Studio 3.10 workspace.
Works with Python 3.9+ and the local Cocos 3.10 libraries. No network access.
"""
import argparse
import collections
import hashlib
import math
from pathlib import Path
import plistlib
import re
import shutil
import subprocess
import uuid
import xml.etree.ElementTree as ET

from csb import CSB, nodes

ROOT = Path(__file__).resolve().parents[2]
VERSION = '3.10.0.0'
SKIP = {'pets/puzzle/puzzle_0.csb','pets/puzzle/puzzle_1.csb'}

def fmt(v):
    if isinstance(v,float):
        if not math.isfinite(v):raise ValueError('Non-finite coordinate')
        return ('%.7f'%v).rstrip('0').rstrip('.') or '0'
    return str(v)

def props(**kw):
    return {k:fmt(v) for k,v in kw.items() if v is not None}

def sub(parent,tag,**kw):
    return ET.SubElement(parent,tag,props(**kw))

def write(path,element):
    ET.indent(element,space='  ')
    path.parent.mkdir(exist_ok=True,parents=True)
    ET.ElementTree(element).write(path,encoding='utf-8',xml_declaration=False)
    ET.parse(path)

def colour(parent,tag,v):
    if v:sub(parent,tag,A=v[0],R=v[1],G=v[2],B=v[3])

def resource(parent,tag,ref):
    if ref and ref['path']:
        kind='PlistSubImage' if ref['resourceType'] else 'Default' if ref['path'].startswith('Default/') else 'Normal'
        sub(parent,tag,Type=kind,Path=ref['path'],Plist=ref['plistFile'])

def timelines(content,b):
    action=b['action']
    a=sub(content,'Animation',Duration=action['duration'],Speed=action['speed'],
          ActivedAnimationName=action['currentAnimationName'] or None)
    for t in action['timeLines']:
        tl=sub(a,'Timeline',ActionTag=t['actionTag'],Property=t['property'])
        for fr in t['frames']:
            entries=[(k,v) for k,v in fr.items() if v is not None]
            if len(entries)!=1:raise ValueError('Invalid frame')
            key,v=entries[0]
            tag='BlendFuncFrame' if key=='blendFrame' else key[0].upper()+key[1:]
            f=sub(tl,tag,FrameIndex=v['frameIndex'],Tween=bool(v['tween']))
            if 'postion' in v or 'scale' in v:
                xy=v.get('postion',v.get('scale'))
                f.attrib.update(props(X=xy[0],Y=xy[1]))
            if 'value' in v:f.set('Value',fmt(bool(v['value']) if key=='boolFrame' else v['value']))
            if key=='blendFrame':f.attrib.update(props(Src=v['blendFunc'][0],Dst=v['blendFunc'][1]))
            ease=v['easingData']
            # The 3.10 writer interprets each texture child as an asset.
            # Its default easing is already zero when TextureFile comes first.
            if ease and not (key=='textureFrame' and ease=={'type':0,'points':[]}):
                e=sub(f,'EasingData',Type=ease['type'])
                if ease['points']:
                    points=sub(e,'Points')
                    for x,y in ease['points']:sub(points,'PointF',X=x,Y=y)
            if key=='colorFrame':
                f.set('Alpha',fmt(v['color'][0]))
                colour(f,'Color',v['color'])
            if key=='textureFrame':resource(f,'TextureFile',v['textureFile'])
    if b['animationList']:
        anims=sub(content,'AnimationList')
        for an in b['animationList']:
            info=sub(anims,'AnimationInfo',Name=an['name'],StartIndex=an['startIndex'],EndIndex=an['endIndex'])
            colour(info,'RenderColor',(255,174,218,241))

def widget(n):
    options=n['options']['data']
    return options.get('nodeOptions',options.get('widgetOptions',options))

def emit_node(parent,n,root=False):
    w=widget(n)
    d=n['options']['data']
    c=n['classname']
    layout=w['layoutComponent'] or {}
    ctype=({'Node':'GameNode','Scene':'GameNode','Layer':'GameLayer'}[w['name']] if root else c)+'ObjectData'
    e=sub(parent,'ObjectData' if root else 'AbstractNodeData',Name=w['name'],
          ActionTag=w['actionTag'] if not root or w['actionTag'] else None,Tag=w['tag'],
          IconVisible=None if root else c in {'ProjectNode','SingleNode','Particle'},
          ZOrder=w['zOrder'] or None,Alpha=w['alpha'] if w['alpha']!=255 else None,
          VisibleForFrame=False if not w['visible'] else None,
          UserData=w['customProperty'] or None,FrameEvent=w['frameEvent'] or None,
          CustomClassName=n['customClassName'] or None,CallBackType=w['callBackType'] or None,
          CallBackName=w['callBackName'] or None,TouchEnable=True if w['touchEnabled'] else None,
          FlipX=True if w['flipX'] else None, FlipY=True if w['flipY'] else None)
    if w['rotationSkew'] and any(w['rotationSkew']):
        x,y=w['rotationSkew']
        e.attrib.update(props(RotationSkewX=x,RotationSkewY=y))
    if layout:
        for key in ['horizontalEdge','verticalEdge','leftMargin','rightMargin','topMargin','bottomMargin']:
            if layout[key]:e.set(key[0].upper()+key[1:],fmt(layout[key]))
        for src,dst in [('positionXPercentEnabled','PositionPercentXEnabled'),
                        ('positionYPercentEnabled','PositionPercentYEnabled'),
                        ('sizeXPercentEnable','PercentWidthEnable'),('sizeYPercentEnable','PercentHeightEnable'),
                        ('sizeXPercentEnable','PercentWidthEnabled'),('sizeYPercentEnable','PercentHeightEnabled'),
                        ('stretchHorizontalEnabled','StretchWidthEnable'),('stretchVerticalEnabled','StretchHeightEnable')]:
            if layout[src]:e.set(dst,'True')
    width,height=w['size']
    sub(e,'Size',X=width,Y=height)
    if n['children']:
        children=sub(e,'Children')
        for child in n['children']:emit_node(children,child)
    if not root:
        sub(e,'AnchorPoint',ScaleX=w['anchorPoint'][0],ScaleY=w['anchorPoint'][1])
        sub(e,'Position',X=w['position'][0],Y=w['position'][1])
        sub(e,'Scale',ScaleX=w['scale'][0],ScaleY=w['scale'][1])
        colour(e,'CColor',w['color'])
        if layout:
            sub(e,'PrePosition',X=layout['positionXPercent'],Y=layout['positionYPercent'])
            sub(e,'PreSize',X=layout['sizeXPercent'],Y=layout['sizeYPercent'])
    if 'capInsets' in d:
        x,y,cw,ch=d['capInsets']
        e.attrib.update(props(Scale9Enable=bool(d.get('scale9Enabled',d.get('backGroundScale9Enabled'))),
                              Scale9OriginX=round(x),Scale9OriginY=round(y),Scale9Width=round(cw),Scale9Height=round(ch),
                              LeftEage=round(x),RightEage=round(x),TopEage=round(y),BottomEage=round(y)))
    if 'displaystate' in d:e.set('DisplayState',fmt(bool(d['displaystate'])))
    if c in ('Button','Text'):
        e.attrib.update(props(FontName=d['fontName'] or None,FontSize=d['fontSize'],
                              OutlineEnabled=bool(d['outlineEnabled']),OutlineSize=d['outlineSize'],
                              ShadowEnabled=bool(d['shadowEnabled']),ShadowOffsetX=d['shadowOffsetX'],
                              ShadowOffsetY=d['shadowOffsetY'],ShadowBlurRadius=d['shadowBlurRadius']))
        for k in ['outlineColor','shadowColor','textColor']:
            if k in d:colour(e,k[0].upper()+k[1:],d[k])
        resource(e,'FontResource',d['fontResource'])
    if c=='Button':
        e.set('ButtonText',d['text'])
        for kind in ['Disabled','Pressed','Normal']:
            resource(e,kind+'FileData',d[kind.lower()+'Data'])
    if c=='Text':
        e.attrib.update(props(LabelText=d['text'],IsCustomSize=bool(d['isCustomSize']),
                              AreaWidth=d['areaWidth'],AreaHeight=d['areaHeight'],
                              TouchScaleChangeAble=bool(d['touchScaleEnable']),
                              HorizontalAlignmentType=('HT_Left','HT_Center','HT_Right')[d['hAlignment']],
                              VerticalAlignmentType=('VT_Top','VT_Center','VT_Bottom')[d['vAlignment']]))
    if c=='TextBMFont':
        e.set('LabelText',d['text'])
        resource(e,'LabelBMFontFile_CNB',d['fileNameData'])
    if c in ('Sprite','Particle','ImageView'):
        resource(e,'FileData',d['fileNameData'])
        if d.get('blendFunc'):sub(e,'BlendFunc',Src=d['blendFunc'][0],Dst=d['blendFunc'][1])
    if c=='ProjectNode':
        e.set('InnerActionSpeed',fmt(d['innerActionSpeed']))
        if d['fileName']:
            sub(e,'FileData',Type='Normal',Path=re.sub(r'\.csb$','.csd',d['fileName']),Plist='')
    if c=='CheckBox':
        e.set('CheckedState',fmt(bool(d['selectedState'])))
        for tag,key in [('NormalBackFileData','backGroundBoxData'),('PressedBackFileData','backGroundBoxSelectedData'),
                        ('DisableBackFileData','backGroundBoxDisabledData'),('NodeNormalFileData','frontCrossData'),
                        ('NodeDisableFileData','frontCrossDisabledData')]:
            resource(e,tag,d[key])
    if c=='LoadingBar':
        e.attrib.update(props(ProgressInfo=d['percent'],ProgressType='Right_To_Left' if d['direction'] else 'Left_To_Right'))
        resource(e,'ImageFileData',d['textureData'])
    if c in ['Panel','ScrollView']:
        vx,vy=d['colorVector']
        e.attrib.update(props(BackColorAlpha=d['bgColorOpacity'],ComboBoxIndex=d['colorType'],
                              ColorAngle=math.degrees(math.atan2(vy,vx)),ClipAble=bool(d['clipEnabled'])))
        for tag,key in [('SingleColor','bgColor'),('FirstColor','bgStartColor'),('EndColor','bgEndColor')]:colour(e,tag,d[key])
        sub(e,'ColorVector',ScaleX=vx,ScaleY=vy)
        resource(e,'FileData',d['backGroundImageData'])
        if c=='ScrollView':
            e.attrib.update(props(ScrollDirectionType=('None','Vertical','Horizontal','Vertical_Horizontal')[d['direction']],
                                  IsBounceEnabled=bool(d['bounceEnabled'])))
            sub(e,'InnerNodeSize',Width=int(d['innerSize'][0]),Height=int(d['innerSize'][1]))
    e.set('ctype',ctype)

def make_scene(out,rel,b):
    scene=ET.Element('GameFile')
    kind=widget(b['nodeTree'])['name']
    uid=str(uuid.uuid5(uuid.NAMESPACE_URL,'iaq-cocos-studio/'+rel))
    sub(scene,'PropertyGroup',Name=Path(rel).stem,Type=kind,ID=uid,Version=VERSION)
    content=sub(sub(scene,'Content',ctype='GameProjectContent'),'Content')
    timelines(content,b)
    emit_node(content,b['nodeTree'],True)
    write(out,scene)
    return kind

def relpath(value):
    p=Path(value)
    if p.anchor or '..' in p.parts or ':' in value:raise ValueError('Invalid resource: '+value)
    return p

def read_plist(file):
    return plistlib.loads(file.read_bytes().removeprefix(b'\xef\xbb\xbf'))

def build_atlas(exe,src,dst,rel,folder):
    file=src/rel
    data=read_plist(file)
    texture=file.parent/relpath(data['metadata']['textureFileName'])
    target=dst/rel
    target.parent.mkdir(parents=True,exist_ok=True)
    png=target.with_suffix('.png')
    cache=target.parent/('.'+target.stem+'_PList.Dir')
    cache.mkdir(exist_ok=True)
    atlas=sub(folder,'PlistImageFolder',Image=png.name,PListFile=target.name,Name=cache.name)
    lines=[]
    used=set()
    def numbers(s):return [float(x) for x in re.findall(r'[-\d.]+',s)]
    for key,meta in data['frames'].items():
        name=relpath(key).name
        if name.lower() in used:
            name=Path(name).stem+'_'+hashlib.sha256(key.encode()).hexdigest()[:8]+Path(name).suffix
        used.add(name.lower())
        sub(atlas,'PlistImageFile',Name=name,Key=key)
        x,y,w,h=map(int,numbers(meta['frame']))
        sw,sh=map(int,numbers(meta['sourceSize']))
        ox,oy=numbers(meta['offset'])
        # TexturePacker format 2 stores rounded offsets for odd trim widths.
        dx=max(0,min(sw-w,round((sw-w)/2+ox)))
        dy=max(0,min(sh-h,round((sh-h)/2-oy)))
        line=[x,y,w,h,int(meta['rotated']),sw,sh,dx,dy,cache.name+'/'+name]
        lines.append(' '.join(str(v) for v in line))
    subprocess.run([str(exe),str(texture),str(png)],input=('\n'.join(lines)+'\n').encode(),
                   cwd=target.parent,check=True)
    for attr in ['textureFileName','realTextureFileName']:data['metadata'][attr]=png.name
    target.write_bytes(plistlib.dumps(data,sort_keys=False))
    return set(data['frames'])

def project(output):
    project=ET.Element('Solution')
    sub(project,'PropertyGroup',Name='IAQ310',Version=VERSION,Type='CocosStudio')
    root=sub(sub(sub(project,'SolutionFolder'),'Group',ctype='ResourceGroup'),'RootFolder',Name='.')
    folders={'.':root}
    def folder(path):
        name=path.as_posix()
        if name not in folders:folders[name]=sub(folder(path.parent),'Folder',Name=path.name)
        return folders[name]
    return project,folder

def configure(out):
    cfg=ET.Element('SolutionConfig',Version=VERSION)
    for k,v in [('PublishDirectory','studio-publish/'),('PackageDirectory','package/'),
                ('PublishType','Reference'),('SolutionSize','1280 * 720'),('ResolutionName','Custom'),
                ('DefaultSerializer','Serializer_FlatBuffers'),('CustomSerializer','Serializer_FlatBuffers'),
                ('IsNameStandardized','False')]:
        sub(cfg,k,Value=v)
    settings=sub(sub(sub(cfg,'CustomProperties'),'Item',Key='CCS_CocosPropertis'),'Value',ctype='CocosProperties')
    for k,v in [('SolutionCodeType','Complete'),('ProgramLanguage','cpp'),('CreateFrameworkVersion','cocos2d-x-3.10'),
                ('CurrentFrameworkVersion','cocos2d-x-3.10'),('EngineType','SourceCode')]:sub(settings,k,Value=v)
    write(out/'IAQ310.cfg',cfg)

def refs(obj):
    if isinstance(obj,dict):
        if 'resourceType' in obj:yield obj
        for child in obj.values():yield from refs(child)
    elif isinstance(obj,list):
        for child in obj:yield from refs(child)

def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--output',required=True,type=Path,help='New output directory')
    cli.add_argument('--resources',type=Path,default=ROOT/'Resources')
    cli.add_argument('--atlas',type=Path,default=Path('atlas.exe'))
    args=cli.parse_args()
    src=args.resources.resolve()
    exe=args.atlas.resolve()
    out=args.output.resolve()
    dst=out/'cocosstudio'
    if not exe.is_file():cli.error('Build atlas.exe first with build-atlas.cmd.')
    if not src.is_dir():cli.error('Missing Resources directory.')
    if out.exists() and any(out.iterdir()):cli.error('Use an empty output directory to protect manual edits.')
    dst.mkdir(parents=True,exist_ok=True)
    ccs,folder=project(out)
    atlases=set()
    direct=set()
    reads={}
    for file in sorted(src.rglob('*.csb')):
        rel=file.relative_to(src)
        b=CSB(file).root()
        if b['version']!='2.1.0.0':raise ValueError('Unsupported version in '+str(file))
        kind=make_scene((dst/rel).with_suffix('.csd'),rel.as_posix(),b)
        sub(folder(rel.parent),'Project',Name=rel.with_suffix('.csd').name,Type=kind)
        reads[rel.as_posix()]=b
        for ref in refs(b):
            if ref['plistFile']:atlases.add(relpath(ref['plistFile']))
            elif ref['path']:direct.add(relpath(ref['path']))
    keys={}
    for rel in sorted(atlases):keys[rel.as_posix()]=build_atlas(exe,src,dst,rel,folder(rel.parent))
    for name,b in reads.items():
        missing=[r['path'] for r in refs(b) if r['plistFile'] and r['path'] not in keys[r['plistFile']]]
        if missing:
            print('Source atlas lacks',len(set(missing)),'keys in',name)
            if name not in SKIP:raise ValueError(missing)
    for rel in sorted(direct):
        if rel.suffix.lower()=='.fnt':
            for fn in re.findall(rb'file="([^"]+)"',(src/rel).read_bytes()):
                direct.add(rel.parent/relpath(fn.decode()))
        if rel.suffix.lower()=='.plist':
            part=read_plist(src/rel)
            fn=Path(part.get('textureFileName','')).name
            if fn and (src/rel.parent/fn).is_file():direct.add(rel.parent/fn)
    for rel in sorted(direct):
        target=dst/rel
        target.parent.mkdir(parents=True,exist_ok=True)
        if target.exists():raise ValueError('Atlas path collision: '+str(rel))
        shutil.copyfile(src/rel,target)
        typ={'.fnt':'Fnt','.ttf':'TTF','.otf':'TTF','.plist':'PlistParticleFile'}.get(rel.suffix.lower(),'Image')
        sub(folder(rel.parent),typ,Name=rel.name)
    write(out/'IAQ310.ccs',ccs)
    configure(out)
    print('Scenes:',len(reads),'assets:',len(direct),'atlases:',len(keys),'frames in atlases:',sum(map(len,keys.values())))
    print('Widget nodes:',sum(1 for b in reads.values() for node in nodes(b['nodeTree'])))
    print('Keyframes:',sum(len(l['frames']) for b in reads.values() for l in b['action']['timeLines']))

if __name__=='__main__':main()

