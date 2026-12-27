"""Use the installed Cocos2d-x 3.10 serializer to stage saved Studio scenes."""
import argparse
import os
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from import_scene import inside
from recover import ROOT, CSB

def main():
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('scene',nargs='?',help='e.g. dialog/GameScene.csd (omit to compile all scenes)')
    cli.add_argument('--output',type=Path,default=ROOT/'studio-publish',help='Staging folder, separate from Resources')
    args=cli.parse_args()
    engine=Path(os.environ.get('COCOS310_ROOT', r'C:\Cocos\Cocos2d-x\cocos2d-x-3.10')).resolve()
    libs=engine/'prebuilt/win32'
    if not (libs/'libcocos2d_2015.dll').is_file():
        cli.error('Set COCOS310_ROOT to the Cocos2d-x 3.10 installation containing prebuilt/win32.')
    source=ROOT/'cocosstudio'
    output=args.output.resolve()
    for directory in (source,ROOT/'Resources'):
        if directory==output or directory in output.parents or output in directory.parents:
            cli.error('Use a separate output directory.')
    files=[inside(source,args.scene)] if args.scene else sorted(source.rglob('*.csd'))
    pairs=[]
    for file in files:
        if not file.is_file() or file.suffix!='.csd':cli.error('Missing CSD: '+str(file))
        target=inside(output,file.relative_to(source).with_suffix('.csb'))
        target.parent.mkdir(parents=True, exist_ok=True)
        pairs.append((file,target))
    env=dict(os.environ,COCOS310_ROOT=str(engine),PATH=str(libs)+';'+os.environ['PATH'])
    with TemporaryDirectory() as temp:
        subprocess.run([str(Path(__file__).with_name('build-compiler.cmd'))],cwd=temp,check=True,env=env)
        lines='\n'.join(f.as_posix() for pair in pairs for f in pair)+'\n'
        subprocess.run([str(Path(temp)/'compiler.exe')],input=lines.encode(),cwd=source,check=True,env=env)
    for _,target in pairs:
        if CSB(target).root()['version']!='2.1.0.0':raise ValueError('Invalid CSB: '+str(target))
    print('Staged in',output)

if __name__=='__main__':main()
