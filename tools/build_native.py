#!/usr/bin/env python3
"""Native macOS build; each architecture is linked, signed, packaged and verified.
Experimental source build does not imply recovered shader or device parity.
"""
import gzip, hashlib, io, json, os, plistlib, re, shutil, struct, subprocess, sys, tarfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
DYNAMIC = 'Library/MobileSubstrate/DynamicLibraries'
NAME = 'LiquidGlassClock'
VERSION = '0.1.5~pipeline2'

def run(*args, capture=False):
    print('+', ' '.join(map(str, args)), flush=True)
    r = subprocess.run(list(map(str, args)), cwd=ROOT, check=True, text=True,
                       stdout=subprocess.PIPE if capture else None)
    return r.stdout.strip() if capture else None

def tar_gz(files):
    raw = io.BytesIO(); directories = set()
    for path in files:
        parts = path.split('/')
        assert all(part not in ('', '.', '..') for part in parts)
        for i in range(1, len(parts)): directories.add('/'.join(parts[:i]))
    with tarfile.open(fileobj=raw, mode='w', format=tarfile.USTAR_FORMAT) as tar:
        for path in sorted(directories, key=lambda p: (p.count('/'), p)):
            info = tarfile.TarInfo('./' + path + '/'); info.type = tarfile.DIRTYPE
            info.mode = 0o755; info.uid = info.gid = 0; info.uname = info.gname = 'root'
            tar.addfile(info)
        for path, (data, mode) in sorted(files.items()):
            info = tarfile.TarInfo('./' + path); info.size = len(data); info.mode = mode
            info.uid = info.gid = 0; info.uname = info.gname = 'root'
            tar.addfile(info, io.BytesIO(data))
    return gzip.compress(raw.getvalue(), mtime=0)

def archive(parts):
    result = bytearray(b'!<arch>\n')
    for name, data in parts:
        header = f'{name + "/":<16}{0:<12}{0:<6}{0:<6}{0o100644:<8o}{len(data):<10}`\n'.encode()
        assert len(header) == 60
        result.extend(header); result.extend(data)
        if len(data) & 1: result.extend(b'\n')
    return bytes(result)

def verify_macho(path, arch, expected_id):
    data = path.read_bytes()
    magic, cpu, subtype, kind, count, commands, flags, reserved = struct.unpack_from('<8I', data)
    assert magic == 0xfeedfacf and cpu == 0x100000c and kind == 6
    assert subtype == (0x80000002 if arch == 'arm64e' else 0), hex(subtype)
    cursor = 32; signature = False; image_id = None; dependencies = []
    for _ in range(count):
        command, size = struct.unpack_from('<2I', data, cursor)
        assert size >= 8 and cursor + size <= 32 + commands
        if command in (0xd, 0xc, 0x80000018, 0x8000001f):
            offset = struct.unpack_from('<I', data, cursor + 8)[0]
            value = data[cursor + offset:cursor + size].split(b'\0', 1)[0].decode()
            if command == 0xd: image_id = value
            else: dependencies.append(value)
        if command == 0x1d:
            offset, length = struct.unpack_from('<2I', data, cursor + 8)
            signature = length > 0 and offset + length <= len(data)
        cursor += size
    assert image_id == expected_id and signature
    assert '@loader_path/../../../usr/lib/libsubstrate.dylib' in dependencies
    assert not any('/Users/' in dep or '/_temp/' in dep for dep in dependencies)
    run('codesign', '--verify', '--strict', path)
    return {'subtype': hex(subtype), 'install_name': image_id, 'dependencies': dependencies, 'signed': True}

def build(arch, sdk, theos):
    out = ROOT/'build'/arch; out.mkdir(parents=True, exist_ok=True)
    generated = out/'Tweak.mm'
    with generated.open('w') as target:
        subprocess.run(['perl', str(theos/'bin/logos.pl'), str(ROOT/'Tweak.xm')], cwd=ROOT, stdout=target, check=True)
    objects = []
    sources = [generated, *sorted((ROOT/'Sources').glob('*.m')),
               *sorted((ROOT/'FieldPipeline').glob('*.c')),
               ROOT/'GlyphPipeline/LACClockTextField.mm',
               ROOT/'RendererPipeline/LACClockData.cpp', ROOT/'RendererPipeline/LACClockMetal.mm']
    for source in sources:
        obj = out/(source.parent.name + '-' + source.stem + '.o')
        cpp = source.suffix in ('.mm', '.cpp')
        language = ['-std=c++17'] if cpp else []
        if source.suffix in ('.m', '.mm'): language += ['-fobjc-arc', '-fblocks']
        args = ['xcrun', '--sdk', 'iphoneos', 'clang++' if cpp else 'clang',
                '-target', arch + '-apple-ios15.0', '-isysroot', sdk, *language, '-O2',
                '-include',str(ROOT/'Headers/LGClockClassNamespace.h'),
                '-I'+str(ROOT/'Headers'), '-I'+str(ROOT/'Sources'),
                '-I'+str(ROOT/'FieldPipeline'), '-I'+str(ROOT/'GlyphPipeline'), '-I'+str(ROOT/'RendererPipeline'),
                '-I'+str(theos/'include'),
                '-I'+str(theos/'vendor/include'), '-I'+str(theos/'vendor/include/iphone'),
                '-I'+str(theos/'include/iphone'),
                '-F'+str(theos/'vendor/lib'), '-F'+str(theos/'lib'),
                '-Wno-everything', '-Werror=implicit-function-declaration', '-c', source, '-o', obj]
        run(*args); objects.append(obj)
    stub = out/'libsubstrate.tbd'
    stub.write_text('--- !tapi-tbd\ntbd-version: 4\ntargets: [ '+arch+'-ios ]\ninstall-name: "@loader_path/../../../usr/lib/libsubstrate.dylib"\nexports:\n  - targets: [ '+arch+'-ios ]\n    symbols: [ _MSHookMessageEx, _MSHookFunction ]\n...\n')
    image_id = ('@loader_path/.jbroot/' if arch == 'arm64e' else '/var/jb/') + DYNAMIC + '/' + NAME + '.dylib'
    dylib = out/(NAME+'.dylib')
    run('xcrun', '--sdk', 'iphoneos', 'clang++', '-target', arch+'-apple-ios15.0', '-isysroot', sdk,
        '-dynamiclib', '-Wl,-install_name,'+image_id, *objects,
        '-framework', 'UIKit', '-framework', 'QuartzCore', '-framework', 'Foundation', '-framework', 'CoreGraphics',
        '-framework', 'CoreText', '-framework', 'Metal',
        '-L'+str(out), '-lsubstrate', '-o', dylib)
    run('codesign', '--force', '--sign', '-', '--timestamp=none', dylib)
    receipt = verify_macho(dylib, arch, image_id)
    payload_base = ('' if arch == 'arm64e' else 'var/jb/') + DYNAMIC + '/'
    payload = {payload_base + NAME+'.dylib': (dylib.read_bytes(), 0o755),
               payload_base + NAME+'.plist': (plistlib.dumps({'Filter': {'Bundles': ['com.apple.springboard', 'com.apple.PosterBoard']}}), 0o644)}
    control = (ROOT/'control').read_text()
    control = re.sub(r'^Architecture:.*$', 'Architecture: iphoneos-'+arch, control, flags=re.M)
    control = re.sub(r'^Version:.*$', 'Version: '+VERSION, control, flags=re.M)
    control += 'Installed-Size: '+str((sum(len(v[0]) for v in payload.values())+1023)//1024)+'\n'
    package = ROOT/'dist'/f'dylv.liquidglassclock_{VERSION}_iphoneos-{arch}.deb'
    package.write_bytes(archive([('debian-binary', b'2.0\n'), ('control.tar.gz', tar_gz({'control': (control.encode(), 0o644)})), ('data.tar.gz', tar_gz(payload))]))
    run('dpkg-deb', '--info', package)
    check = out/'package-check'; check.mkdir(exist_ok=True)
    run('dpkg-deb', '-x', package, check)
    assert (check/(payload_base+NAME+'.dylib')).read_bytes() == dylib.read_bytes()
    run('codesign', '--verify', '--strict', check/(payload_base+NAME+'.dylib'))
    with tarfile.open(fileobj=io.BytesIO(tar_gz(payload)), mode='r:gz') as tar:
        for member in tar.getmembers(): assert member.uid == 0 and member.gid == 0
    receipt.update(arch=arch, package_arch='iphoneos-'+arch, payload_prefix=payload_base,
                   sha256=hashlib.sha256(package.read_bytes()).hexdigest(), size=package.stat().st_size,
                   package=package.name, source_commit=run('git', 'rev-parse', 'HEAD', capture=True),
                   experimental=True, device_validated=False, original_shader_recovered=False)
    return receipt

if __name__ == '__main__':
    assert sys.platform == 'darwin', 'Native Xcode linker/signing required'
    theos = Path(os.environ['THEOS'])
    sdk = run('xcrun', '--sdk', 'iphoneos', '--show-sdk-path', capture=True)
    (ROOT/'dist').mkdir(exist_ok=True)
    receipts = [build(arch, sdk, theos) for arch in ('arm64', 'arm64e')]
    (ROOT/'dist/verification.json').write_text(json.dumps(receipts, indent=2)+'\n')
