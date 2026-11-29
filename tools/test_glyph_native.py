#!/usr/bin/env python3
"""Compile production glyph code; execute tests in a new iOS Simulator only."""
import json,os,platform,plistlib,subprocess,time,uuid
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/glyph-native'
RESULT=(OUT/'result.json').resolve()
BUNDLE='com.ning.liquidglassclock.glyphtests'

def run(args, **kwargs):
    args=list(map(str,args)); print('+',' '.join(args),flush=True)
    kwargs.setdefault('timeout',600)
    return subprocess.run(args,cwd=ROOT,check=True,**kwargs)

def output(args): return subprocess.check_output(list(map(str,args)),text=True,cwd=ROOT,timeout=120).strip()

def select_simulator(devices, runtimes):
    def version(r): return tuple(map(int,r['version'].split('.')))
    available=[r for r in runtimes if r.get('isAvailable')
        and r.get('identifier','').startswith('com.apple.CoreSimulator.SimRuntime.iOS-')
        and version(r)>=(16,0)]
    for runtime in sorted(available,key=version,reverse=True):
        parts=(list(version(runtime))+[0,0])[:3]
        packed=(parts[0]<<16)|(parts[1]<<8)|parts[2]
        supported=runtime.get('supportedDeviceTypes')
        identifiers=None if supported is None else {
            d['identifier'] if isinstance(d,dict) else d for d in supported}
        phones=[d for d in devices if d['name'].startswith('iPhone')
            and (identifiers is None or d['identifier'] in identifiers)
            and (identifiers is not None or 'minRuntimeVersion' in d)
            and d.get('minRuntimeVersion',0)<=packed<=d.get('maxRuntimeVersion',0xffffffff)]
        if phones:
            phone=max(phones,key=lambda d:(d.get('minRuntimeVersion',0),d['identifier']))
            return phone['identifier'],runtime['identifier']
    raise SystemExit('No compatible iPhone / installed iOS 16+ Simulator runtime pair; no native test execution')

def main():
    if platform.system()!='Darwin': raise SystemExit('Real iOS Simulator and Xcode required')
    devices=json.loads(output(['xcrun','simctl','list','devicetypes','-j']))['devicetypes']
    runtimes=json.loads(output(['xcrun','simctl','list','runtimes','-j']))['runtimes']
    phone,runtime=select_simulator(devices,runtimes)
    OUT.mkdir(parents=True,exist_ok=True)
    sdk=output(['xcrun','--sdk','iphonesimulator','--show-sdk-path'])
    arch='arm64' if platform.machine()=='arm64' else 'x86_64'
    app=OUT/'GlyphTests.app'; app.mkdir(exist_ok=True)
    common=['-target',arch+'-apple-ios16.0-simulator','-isysroot',sdk,'-I'+str(ROOT/'FieldPipeline'),'-I'+str(ROOT/'GlyphPipeline'),'-O1','-g']
    sdf=OUT/'sdf.o'
    run(['xcrun','--sdk','iphonesimulator','clang',*common,'-c',ROOT/'FieldPipeline/LACClockSDF.c','-o',sdf])
    run(['xcrun','--sdk','iphonesimulator','clang++',*common,'-std=c++17','-fobjc-arc','-fblocks','-DLAC_TEXTFIELD_TEST_APP=1',ROOT/'tests/test_glyph_native.mm',sdf,'-framework','UIKit','-framework','Foundation','-framework','CoreText','-framework','CoreGraphics','-framework','QuartzCore','-o',app/'GlyphTests'])
    (app/'Info.plist').write_bytes(plistlib.dumps({'CFBundleIdentifier':BUNDLE,'CFBundleExecutable':'GlyphTests','CFBundleName':'GlyphTests','CFBundlePackageType':'APPL','CFBundleVersion':'1','CFBundleShortVersionString':'1','MinimumOSVersion':'16.0','LSRequiresIPhoneOS':True,'UIDeviceFamily':[1,2]}))
    run(['codesign','--force','--sign','-',app])
    if RESULT.exists(): RESULT.unlink()
    device=output(['xcrun','simctl','create','LGClockGlyph-'+str(uuid.uuid4())[:8],phone,runtime])
    try:
        run(['xcrun','simctl','boot',device]); run(['xcrun','simctl','bootstatus',device,'-b'])
        run(['xcrun','simctl','install',device,app])
        container=Path(output(['xcrun','simctl','get_app_container',device,BUNDLE,'data']))
        device_result=container/'Documents/result.json'
        device_result.parent.mkdir(parents=True,exist_ok=True)
        if device_result.exists(): device_result.unlink()
        env=os.environ.copy();env['SIMCTL_CHILD_LG_GLYPH_RESULT']=str(device_result)
        run(['xcrun','simctl','launch','--terminate-running-process','--stdout='+str((OUT/'stdout.log').resolve()),'--stderr='+str((OUT/'stderr.log').resolve()),device,BUNDLE],env=env)
        deadline=time.monotonic()+180
        while time.monotonic()<deadline and not device_result.exists(): time.sleep(1)
        if not device_result.exists():
            for p in OUT.glob('*.log'): print(p.read_text(errors='replace')[-12000:])
            raise SystemExit('Native glyph tests produced no success receipt (crash/timeout is failure)')
        RESULT.write_bytes(device_result.read_bytes())
        result=json.loads(RESULT.read_text());assert result.get('passed'),result
        print(json.dumps(result,indent=2))
    finally:
        for action in ('shutdown','delete'):
            try: subprocess.run(['xcrun','simctl',action,device],check=False,timeout=30)
            except subprocess.TimeoutExpired: print('Simulator cleanup timed out:',action,flush=True)
if __name__=='__main__':main()
