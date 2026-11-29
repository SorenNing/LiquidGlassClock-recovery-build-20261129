#!/usr/bin/env python3
"""Run actual public Metal encoder and completion tests on a macOS runner GPU.
This does not install private CoreAnimation hooks and is not an iOS device test.
"""
from pathlib import Path
import json,subprocess,sys
root=Path(__file__).resolve().parents[1]
assert sys.platform=='darwin','Native macOS Metal execution required; no simulated success'
out=root/'build/renderer-native';out.mkdir(parents=True,exist_ok=True)
def run(args):
 print('+',' '.join(map(str,args)),flush=True)
 subprocess.run(list(map(str,args)),cwd=root,check=True)
sdk=subprocess.check_output(['xcrun','--sdk','macosx','--show-sdk-path'],text=True).strip()
common=['-isysroot',sdk,'-I'+str(root/'FieldPipeline'),'-I'+str(root/'RendererPipeline'),'-O1','-g','-Wall','-Wextra','-Werror','-Wno-unused-parameter']
objects=[]
for name in ['LACClockSDF.c','LACClockFieldPublisher.c','LGCFieldPipeline.c','LGCFieldReader.c','NGClockFieldCodec.c']:
 obj=out/(name+'.o');run(['xcrun','--sdk','macosx','clang',*common,'-std=c11','-c',root/'FieldPipeline'/name,'-o',obj]);objects.append(obj)
for name in ['LACClockData.cpp','LACClockMetal.mm']:
 obj=out/(name+'.o');extra=['-fobjc-arc','-fblocks'] if name.endswith('.mm') else []
 run(['xcrun','--sdk','macosx','clang++',*common,'-std=c++17',*extra,'-c',root/'RendererPipeline'/name,'-o',obj]);objects.append(obj)
air=out/'ClockOnly.air';lib=out/'ClockOnly.metallib'
run(['xcrun','--sdk','macosx','metal','-c',root/'RendererPipeline/ClockOnly.metal','-o',air])
run(['xcrun','--sdk','macosx','metallib',air,'-o',lib])
exe=out/'renderer-test'
run(['xcrun','--sdk','macosx','clang++',*common,'-std=c++17','-fobjc-arc','-fblocks',root/'tests/test_renderer_native.mm',*objects,'-framework','Foundation','-framework','Metal','-o',exe])
result=out/'result.json'
if result.exists():result.unlink()
for p in [out/'field.bin',out/'editor.bin',out/'posters.bin']:
 if p.exists():p.unlink()
run([exe,lib.resolve(),out.resolve()])
receipt=json.loads(result.read_text());assert receipt['passed'];print(json.dumps(receipt,indent=2))
