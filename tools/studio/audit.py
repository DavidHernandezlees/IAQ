"""Check CSD structure. Optionally verify a complete Cocos 3.10 CSB round trip."""
from pathlib import Path
import argparse
import math
import xml.etree.ElementTree as ET
from recover import ROOT, CSB, nodes, widget

def compare(a,b,where):
    if type(a) is dict and type(b) is dict and a.keys()==b.keys():
        for key in a:compare(a[key],b[key],where+'.'+key)
    elif type(a) in (tuple,list) and type(a) is type(b) and len(a)==len(b):
        for j,(x,y) in enumerate(zip(a,b)):compare(x,y,where+'['+str(j)+']')
    elif isinstance(a,(int,float)) and isinstance(b,(int,float)) and math.isclose(a,b,abs_tol=1e-5):
        return
    elif a!=b:raise ValueError('Changed data: '+where)

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--roundtrip',type=Path,help='Directory of freshly recompiled CSBs')
    args=ap.parse_args()
    registered=ET.parse(ROOT/'IAQ310.ccs').findall('.//Project')
    files=list((ROOT/'Resources').rglob('*.csb'))
    if len(registered)!=len(files):raise ValueError('Unexpected number of registered projects')
    widgets=frames=0
    for f in files:
        rel=f.relative_to(ROOT/'Resources')
        scene=ET.parse((ROOT/'cocosstudio'/rel).with_suffix('.csd'))
        data=CSB(f).root()
        expected=[widget(n)['name'] for n in nodes(data['nodeTree'])]
        actual=[n.get('Name') for n in scene.iter() if n.tag in ('ObjectData','AbstractNodeData')]
        if actual!=expected:raise ValueError('Widget names differ: '+str(rel))
        widgets+=len(actual)
        tracks=scene.findall('.//Timeline')
        got=[(v.get('Property'),int(v.get('ActionTag')),len(v)) for v in tracks]
        wanted=[(v['property'],v['actionTag'],len(v['frames'])) for v in data['action']['timeLines']]
        if got!=wanted:raise ValueError('Animation tracks differ: '+str(rel))
        frames+=sum(len(v) for v in tracks)
        if args.roundtrip:compare(data,CSB(args.roundtrip/rel).root(),rel.as_posix())
    print('Verified',len(files),'scenes,',widgets,'nodes and',frames,'keyframes.')
    if args.roundtrip:print('Matched decoded 3.10 CSB fields, including resource tables.')

if __name__=='__main__':main()
