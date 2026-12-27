"""Review a Studio-published CSB before updating one IAQ runtime scene."""
from pathlib import Path
import argparse
from collections import Counter
from datetime import datetime
from tempfile import NamedTemporaryFile
import shutil

from recover import ROOT, SKIP, CSB, widget, relpath, read_plist, refs, nodes

def inside(base,rel):
    file=(base/relpath(str(rel))).resolve()
    if base.resolve() not in file.parents:raise ValueError('Path must stay inside '+str(base))
    return file

def names(n,ancestors=()):
    current=ancestors+((n['classname'],widget(n)['name']),)
    yield current
    for child in n['children']:yield from names(child,current)

def check(old,new,resources):
    if old['version']!=new['version'] or new['version']!='2.1.0.0':
        raise ValueError('Incompatible CSB build ID. Publish with Cocos Studio 3.10.')
    before=Counter(names(old['nodeTree']))
    after=Counter(names(new['nodeTree']))
    removed=before-after
    if removed:
        raise ValueError('Missing or reparented node, or type changed: '+str(next(iter(removed))))
    animations={v['name'] for v in new['animationList']}
    for v in old['animationList']:
        if v['name'] not in animations:raise ValueError('Missing animation: '+v['name'])
    paths={}
    def existing(path):
        file=inside(resources,path)
        if not file.is_file():raise FileNotFoundError('Missing runtime asset: '+path)
        return file
    for t in new['textures']:
        if not t:raise ValueError('Empty atlas path. Check FileData tracks before import.')
        existing(t)
    for r in refs(new):
        if r['plistFile']:
            file=existing(r['plistFile'])
            if file not in paths:paths[file]=read_plist(file)['frames']
            if r['path'] not in paths[file]:raise ValueError('Unknown sprite frame: '+r['path'])
        elif r['path']:existing(r['path'])
    for n in nodes(new['nodeTree']):
        if n['classname']=='ProjectNode' and n['options']['data']['fileName']:
            existing(n['options']['data']['fileName'])
    return sum(after.values())

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('scene',help='Relative path such as dialog/GameScene.csb')
    parser.add_argument('--published',type=Path,default=ROOT/'studio-publish')
    parser.add_argument('--apply',action='store_true',help='Back up and update this single runtime file')
    args=parser.parse_args()
    rel=relpath(args.scene).with_suffix('.csb')
    if rel.as_posix().lower() in SKIP:parser.error('The source atlas lacks puzzle art. Keep its original runtime file.')
    dst=inside(ROOT/'Resources',rel)
    src=inside(args.published,rel)
    if not src.is_file():parser.error('Publish to studio-publish first. Missing '+str(src))
    if not dst.is_file():parser.error('No existing runtime scene at '+str(dst))
    old,new=CSB(dst).root(),CSB(src).root()
    count=check(old,new,ROOT/'Resources')
    print('Checked',count,'nodes and all referenced runtime files:',rel)
    if not args.apply:
        print('Preview only. Repeat the command with --apply to install this scene.')
        return
    backup=inside(ROOT/'studio-backups',Path(datetime.now().strftime('%Y%m%d-%H%M%S-%f'))/rel)
    backup.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(dst,backup)
    print('Backup:',backup)
    with NamedTemporaryFile(dir=dst.parent,delete=False) as handle:
        temp=Path(handle.name)
        handle.write(src.read_bytes())
    try:
        check(old,CSB(temp).root(),ROOT/'Resources')
        temp.replace(dst)
    finally:
        temp.unlink(missing_ok=True)
    print('Installed:',dst)

if __name__=='__main__':main()
