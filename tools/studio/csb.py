"""Read Cocos Studio FlatBuffers using the Cocos2d-x 3.10 CSParseBinary schema."""
from pathlib import Path
import struct
import json

RAW = json.loads(Path(__file__).with_name('schema.json').read_text())
SCHEMA = {k: [item.split(':') for item in v.split()] for k,v in RAW.items()}
STRUCT = {'RotationSkew':'ff', 'Position':'ff', 'Scale':'ff', 'AnchorPoint':'ff',
          'Color':'BBBB', 'ColorVector':'ff', 'FlatSize':'ff', 'CapInsets':'ffff', 'BlendFunc':'ii'}
NUMBER = {'float':'f','int32_t':'i','uint8_t':'B'}
CLASS = {'Node':'Widget','GameNode':'Widget','GameLayer':'Widget','Layer':'Widget','Particle':'ParticleSystem',
         'SimpleAudio':'Component','Layout':'Panel','TextArea':'Text','Label':'Text',
         'LabelAtlas':'TextAtlas','LabelBMFont':'TextBMFont'}

class CSB:
    def __init__(self, path):
        self.data = Path(path).read_bytes()
        self.source = str(path)

    def number(self, pos, fmt='I'):
        return struct.unpack_from('<' + fmt, self.data, pos)[0]

    def root(self):
        return self.table(self.number(0), 'CSParseBinary')

    def table(self, pos, name, context=None):
        if not 0 < pos < len(self.data):
            raise ValueError('Invalid table offset in ' + self.source)
        if name == 'String':
            length=self.number(pos)
            return self.data[pos+4:pos+4+length].decode('utf8')
        vt = pos-self.number(pos,'i')
        if vt < 0 or vt >= len(self.data):
            raise ValueError('Invalid vtable in ' + self.source)
        vsize = self.number(vt,'H')
        result={}
        for i,(key,field) in enumerate(SCHEMA[name]):
            index=4+2*i
            ofs=self.number(vt+index,'H') if index<vsize else 0
            p=pos+ofs
            kind,_,default=field.partition('=')
            if kind in NUMBER:
                value=self.number(p,NUMBER[kind]) if ofs else int(default or '0')
            elif not ofs:
                value=[] if kind.startswith(('[','Vector')) else ('' if kind=='String' else None)
            elif kind in STRUCT:
                value=struct.unpack_from('<'+STRUCT[kind],self.data,p)
            else:
                target=p+self.number(p)
                if kind.startswith(('[','Vector')):
                    n=self.number(target)
                    if n>len(self.data)//4: raise ValueError('Invalid vector length')
                    if kind=='Vector<Position>':
                        value=[struct.unpack_from('<ff',self.data,target+4+8*j) for j in range(n)]
                    else:
                        value=[self.table(j+self.number(j),kind[1:-1]) for j in range(target+4,target+4+4*n,4)]
                else:
                    if kind=='Table': kind=CLASS.get(context,context)+'Options'
                    value=self.table(target,kind,result.get('classname'))
            result[key]=value
        return result

def nodes(item):
    yield item
    for child in item['children']:
        yield from nodes(child)
