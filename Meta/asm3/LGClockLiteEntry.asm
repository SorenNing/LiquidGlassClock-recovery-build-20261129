// LGClockLiteEntry : NSObject  instanceSize=16
//   +0x08 @"UIWindow"                        _window

// == [inst] gestureRecognizer:shouldReceiveTouch:  types=@"NSString"16@0:8  imp=0x71cdc entry=0x71ce4
  0x71ce4: pacibsp  
  0x71ce8: stp      d11, d10, [sp, #-0x80]!
  0x71cec: stp      d9, d8, [sp, #0x10]
  0x71cf0: stp      x28, x27, [sp, #0x20]
  0x71cf4: stp      x26, x25, [sp, #0x30]
  0x71cf8: stp      x24, x23, [sp, #0x40]
  0x71cfc: stp      x22, x21, [sp, #0x50]
  0x71d00: stp      x20, x19, [sp, #0x60]
  0x71d04: stp      x29, x30, [sp, #0x70]
  0x71d08: add      x29, sp, #0x70
  0x71d0c: mov      x22, x0
  0x71d10: mov      x0, x3
  0x71d14: bl       #0xab9a4  ; objc: _objc_retain
  0x71d18: mov      x19, x0
  0x71d1c: adrp     x8, #0xfc000
  0x71d20: ldr      x8, [x8, #0x100]
  0x71d24: cbnz     x8, #0x71f40
  0x71d28: adrp     x0, #0xe3000
  0x71d2c: add      x0, x0, #0xdc8  ; CFSTR "Clock"
  0x71d30: bl       #0x9cf1c  ; -> _lgHostEnabled
  0x71d34: cbz      w0, #0x71f40
  0x71d38: bl       #0x72010
  0x71d3c: cbz      w0, #0x71f40
  0x71d40: mov      x0, x19
  0x71d44: bl       #0xb9240  ; objc: view
  0x71d48: mov      x29, x29
  0x71d4c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71d50: cbz      x0, #0x71e94
  0x71d54: mov      x20, x0
  0x71d58: adrp     x28, #0xf8000
  0x71d5c: adrp     x23, #0xe4000
  0x71d60: add      x23, x23, #0x328  ; CFSTR "NCNotificationListCell"
  0x71d64: adrp     x24, #0xe4000
  0x71d68: add      x24, x24, #0x348  ; CFSTR "NCNotificationShortLook"
  0x71d6c: adrp     x25, #0xe4000
  0x71d70: add      x25, x25, #0x368  ; CFSTR "NCNotificationLongLook"
  0x71d74: adrp     x26, #0xe4000
  0x71d78: add      x26, x26, #0x388  ; CFSTR "NCNotificationListHeader"
  0x71d7c: adrp     x27, #0xe4000
  0x71d80: add      x27, x27, #0x3a8  ; CFSTR "NCNotificationListSectionHeader"
  0x71d84: mov      x0, x22
  0x71d88: bl       #0xb9660  ; objc: window
  0x71d8c: mov      x29, x29
  0x71d90: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71d94: mov      x21, x0
  0x71d98: bl       #0xab994  ; objc: _objc_release
  0x71d9c: cmp      x20, x21
  0x71da0: b.eq     #0x71e8c
  0x71da4: mov      x0, x20
  0x71da8: bl       #0xab954  ; objc: _objc_opt_class
  0x71dac: bl       #0xab394  ; objc: _NSStringFromClass
  0x71db0: mov      x29, x29
  0x71db4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71db8: mov      x21, x0
  0x71dbc: ldr      x0, [x28, #0xed8]
  0x71dc0: bl       #0xab954  ; objc: _objc_opt_class
  0x71dc4: mov      x1, x0
  0x71dc8: mov      x0, x20
  0x71dcc: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x71dd0: tbnz     w0, #0, #0x71f28
  0x71dd4: mov      x0, x21
  0x71dd8: mov      x2, x23
  0x71ddc: bl       #0xb01e0  ; objc: isEqualToString:
  0x71de0: tbnz     w0, #0, #0x71f28
  0x71de4: mov      x0, x21
  0x71de8: mov      x2, x24
  0x71dec: bl       #0xaf5c0  ; objc: hasPrefix:
  0x71df0: tbnz     w0, #0, #0x71f28
  0x71df4: mov      x0, x21
  0x71df8: mov      x2, x25
  0x71dfc: bl       #0xaf5c0  ; objc: hasPrefix:
  0x71e00: tbnz     w0, #0, #0x71f28
  0x71e04: mov      x0, x21
  0x71e08: mov      x2, x26
  0x71e0c: bl       #0xaf5c0  ; objc: hasPrefix:
  0x71e10: tbnz     w0, #0, #0x71f28
  0x71e14: mov      x0, x21
  0x71e18: mov      x2, x27
  0x71e1c: bl       #0xaf5c0  ; objc: hasPrefix:
  0x71e20: tbnz     w0, #0, #0x71f28
  0x71e24: mov      x0, x21
  0x71e28: adrp     x2, #0xe4000
  0x71e2c: add      x2, x2, #0x3c8  ; CFSTR "CSQuickActions"
  0x71e30: bl       #0xaf5c0  ; objc: hasPrefix:
  0x71e34: tbnz     w0, #0, #0x71f28
  0x71e38: mov      x0, x21
  0x71e3c: adrp     x2, #0xe4000
  0x71e40: add      x2, x2, #0x3e8  ; CFSTR "CSAdjunct"
  0x71e44: bl       #0xaf5c0  ; objc: hasPrefix:
  0x71e48: tbnz     w0, #0, #0x71f28
  0x71e4c: mov      x0, x21
  0x71e50: adrp     x2, #0xe4000
  0x71e54: add      x2, x2, #0x208  ; CFSTR "SBUICallToActionLabel"
  0x71e58: bl       #0xb01e0  ; objc: isEqualToString:
  0x71e5c: tbnz     w0, #0, #0x71f28
  0x71e60: mov      x0, x21
  0x71e64: bl       #0xab994  ; objc: _objc_release
  0x71e68: mov      x0, x20
  0x71e6c: bl       #0xb8060  ; objc: superview
  0x71e70: mov      x29, x29
  0x71e74: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71e78: mov      x21, x0
  0x71e7c: mov      x0, x20
  0x71e80: bl       #0xab994  ; objc: _objc_release
  0x71e84: mov      x20, x21
  0x71e88: cbnz     x21, #0x71d84
  0x71e8c: mov      x0, x20
  0x71e90: bl       #0xab994  ; objc: _objc_release
  0x71e94: adrp     x0, #0xfc000
  0x71e98: add      x0, x0, #0xf8
  0x71e9c: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x71ea0: mov      x21, x0
  0x71ea4: bl       #0x7209c
  0x71ea8: mov      x29, x29
  0x71eac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71eb0: mov      x20, x0
  0x71eb4: mov      x0, x21
  0x71eb8: bl       #0xab994  ; objc: _objc_release
  0x71ebc: adrp     x8, #0xfb000
  0x71ec0: ldr      x1, [x8, #0x198]
  0x71ec4: mov      x0, x20
  0x71ec8: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x71ecc: mov      x29, x29
  0x71ed0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71ed4: mov      x21, x0
  0x71ed8: cbz      x0, #0x71f28
  0x71edc: mov      x0, x20
  0x71ee0: bl       #0xb9660  ; objc: window
  0x71ee4: mov      x29, x29
  0x71ee8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71eec: mov      x23, x0
  0x71ef0: mov      x0, x22
  0x71ef4: bl       #0xb9660  ; objc: window
  0x71ef8: mov      x29, x29
  0x71efc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71f00: mov      x22, x0
  0x71f04: cmp      x23, x0
  0x71f08: b.ne     #0x71f18
  0x71f0c: mov      x0, x20
  0x71f10: bl       #0xb0240  ; objc: isHidden
  0x71f14: cbz      w0, #0x71f74
  0x71f18: mov      x0, x22
  0x71f1c: bl       #0xab994  ; objc: _objc_release
  0x71f20: mov      x0, x23
  0x71f24: bl       #0xab994  ; objc: _objc_release
  0x71f28: mov      w22, #0
  0x71f2c: mov      x0, x21
  0x71f30: bl       #0xab994  ; objc: _objc_release
  0x71f34: mov      x0, x20
  0x71f38: bl       #0xab994  ; objc: _objc_release
  0x71f3c: b        #0x71f44
  0x71f40: mov      w22, #0
  0x71f44: mov      x0, x19
  0x71f48: bl       #0xab994  ; objc: _objc_release
  0x71f4c: mov      x0, x22
  0x71f50: ldp      x29, x30, [sp, #0x70]
  0x71f54: ldp      x20, x19, [sp, #0x60]
  0x71f58: ldp      x22, x21, [sp, #0x50]
  0x71f5c: ldp      x24, x23, [sp, #0x40]
  0x71f60: ldp      x26, x25, [sp, #0x30]
  0x71f64: ldp      x28, x27, [sp, #0x20]
  0x71f68: ldp      d9, d8, [sp, #0x10]
  0x71f6c: ldp      d11, d10, [sp], #0x80
  0x71f70: retab    
  0x71f74: mov      x0, x20
  0x71f78: bl       #0xac460  ; objc: alpha
  0x71f7c: fmov     d8, d0
  0x71f80: mov      x0, x22
  0x71f84: bl       #0xab994  ; objc: _objc_release
  0x71f88: mov      x0, x23
  0x71f8c: bl       #0xab994  ; objc: _objc_release
  0x71f90: adrp     x8, #0xc5000
  0x71f94: ldr      d0, [x8, #0x980]
  0x71f98: fcmp     d8, d0
  0x71f9c: b.ls     #0x71f28
  0x71fa0: mov      x0, x21
  0x71fa4: bl       #0xb0680  ; objc: layer
  0x71fa8: mov      x29, x29
  0x71fac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71fb0: mov      x23, x0
  0x71fb4: bl       #0xb1d00  ; objc: path
  0x71fb8: mov      x22, x0
  0x71fbc: mov      x0, x23
  0x71fc0: bl       #0xab994  ; objc: _objc_release
  0x71fc4: cbz      x22, #0x71f2c
  0x71fc8: mov      x0, x22
  0x71fcc: bl       #0xab0b4  ; objc: _CGPathGetPathBoundingBox
  0x71fd0: fmov     d8, d0
  0x71fd4: fmov     d9, d1
  0x71fd8: fmov     d10, d2
  0x71fdc: fmov     d11, d3
  0x71fe0: mov      x0, x19
  0x71fe4: mov      x2, x21
  0x71fe8: bl       #0xb0dc0  ; objc: locationInView:
  0x71fec: fmov     d4, d0
  0x71ff0: fmov     d5, d1
  0x71ff4: fmov     d0, d8
  0x71ff8: fmov     d1, d9
  0x71ffc: fmov     d2, d10
  0x72000: fmov     d3, d11
  0x72004: bl       #0xab0e4  ; objc: _CGRectContainsPoint
  0x72008: mov      x22, x0
  0x7200c: b        #0x71f2c

// == [inst] hold:  types=@16@0:8  imp=0x722ac entry=0x722b4
  0x722b4: pacibsp  
  0x722b8: stp      d11, d10, [sp, #-0x60]!
  0x722bc: stp      d9, d8, [sp, #0x10]
  0x722c0: stp      x24, x23, [sp, #0x20]
  0x722c4: stp      x22, x21, [sp, #0x30]
  0x722c8: stp      x20, x19, [sp, #0x40]
  0x722cc: stp      x29, x30, [sp, #0x50]
  0x722d0: add      x29, sp, #0x50
  0x722d4: mov      x21, x0
  0x722d8: mov      x0, x2
  0x722dc: bl       #0xb7b00  ; objc: state
  0x722e0: cmp      x0, #1
  0x722e4: b.ne     #0x72528
  0x722e8: adrp     x24, #0xfc000
  0x722ec: ldr      x8, [x24, #0x100]
  0x722f0: cbnz     x8, #0x72528
  0x722f4: mov      x0, x21
  0x722f8: bl       #0xb9660  ; objc: window
  0x722fc: mov      x29, x29
  0x72300: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x72304: mov      x19, x0
  0x72308: bl       #0xb0240  ; objc: isHidden
  0x7230c: tbnz     w0, #0, #0x724f8
  0x72310: bl       #0x72010
  0x72314: mov      x20, x0
  0x72318: mov      x0, x19
  0x7231c: bl       #0xab994  ; objc: _objc_release
  0x72320: cbz      w20, #0x72528
  0x72324: adrp     x0, #0xfc000
  0x72328: add      x0, x0, #0xf8
  0x7232c: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x72330: mov      x20, x0
  0x72334: bl       #0x7209c
  0x72338: mov      x29, x29
  0x7233c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x72340: mov      x19, x0
  0x72344: mov      x0, x20
  0x72348: bl       #0xab994  ; objc: _objc_release
  0x7234c: adrp     x8, #0xfb000
  0x72350: ldr      x1, [x8, #0x198]
  0x72354: mov      x0, x19
  0x72358: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x7235c: mov      x29, x29
  0x72360: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x72364: mov      x20, x0
  0x72368: cbz      x0, #0x724f0
  0x7236c: mov      x0, x21
  0x72370: bl       #0xb9660  ; objc: window
  0x72374: mov      x29, x29
  0x72378: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7237c: mov      x22, x0
  0x72380: bl       #0xb2d40  ; objc: rootViewController
  0x72384: mov      x29, x29
  0x72388: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7238c: mov      x23, x0
  0x72390: bl       #0xab994  ; objc: _objc_release
  0x72394: mov      x0, x22
  0x72398: bl       #0xab994  ; objc: _objc_release
  0x7239c: cbz      x23, #0x724f0
  0x723a0: adrp     x8, #0xf9000
  0x723a4: ldr      x0, [x8, #0x40]  ; classref LGClockLiteEditorController
  0x723a8: bl       #0xab974  ; objc: _objc_opt_new
  0x723ac: mov      x22, x0
  0x723b0: mov      x2, x19
  0x723b4: bl       #0xb6d40  ; objc: setTimeView:
  0x723b8: ldr      x23, [x24, #0x100]
  0x723bc: str      x22, [x24, #0x100]
  0x723c0: mov      x0, x22
  0x723c4: bl       #0xab9a4  ; objc: _objc_retain
  0x723c8: mov      x22, x0
  0x723cc: mov      x0, x23
  0x723d0: bl       #0xab994  ; objc: _objc_release
  0x723d4: mov      x0, x21
  0x723d8: bl       #0xb9660  ; objc: window
  0x723dc: mov      x29, x29
  0x723e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x723e4: mov      x23, x0
  0x723e8: bl       #0xb2d40  ; objc: rootViewController
  0x723ec: mov      x29, x29
  0x723f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x723f4: mov      x21, x0
  0x723f8: mov      x0, x23
  0x723fc: bl       #0xab994  ; objc: _objc_release
  0x72400: mov      x0, x21
  0x72404: mov      x2, x22
  0x72408: bl       #0xac140  ; objc: addChildViewController:
  0x7240c: mov      x0, x21
  0x72410: bl       #0xb9240  ; objc: view
  0x72414: mov      x29, x29
  0x72418: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7241c: mov      x23, x0
  0x72420: bl       #0xacf00  ; objc: bounds
  0x72424: fmov     d8, d0
  0x72428: fmov     d9, d1
  0x7242c: fmov     d10, d2
  0x72430: fmov     d11, d3
  0x72434: mov      x0, x22
  0x72438: bl       #0xb9240  ; objc: view
  0x7243c: mov      x29, x29
  0x72440: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x72444: mov      x24, x0
  0x72448: fmov     d0, d8
  0x7244c: fmov     d1, d9
  0x72450: fmov     d2, d10
  0x72454: fmov     d3, d11
  0x72458: bl       #0xb4580  ; objc: setFrame:
  0x7245c: mov      x0, x24
  0x72460: bl       #0xab994  ; objc: _objc_release
  0x72464: mov      x0, x23
  0x72468: bl       #0xab994  ; objc: _objc_release
  0x7246c: mov      x0, x22
  0x72470: bl       #0xb9240  ; objc: view
  0x72474: mov      x29, x29
  0x72478: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7247c: mov      x23, x0
  0x72480: mov      w2, #0x12
  0x72484: bl       #0xb3440  ; objc: setAutoresizingMask:
  0x72488: mov      x0, x23
  0x7248c: bl       #0xab994  ; objc: _objc_release
  0x72490: mov      x0, x21
  0x72494: bl       #0xb9240  ; objc: view
  0x72498: mov      x29, x29
  0x7249c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x724a0: mov      x23, x0
  0x724a4: mov      x0, x22
  0x724a8: bl       #0xb9240  ; objc: view
  0x724ac: mov      x29, x29
  0x724b0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x724b4: mov      x24, x0
  0x724b8: mov      x0, x23
  0x724bc: mov      x2, x24
  0x724c0: bl       #0xac280  ; objc: addSubview:
  0x724c4: mov      x0, x24
  0x724c8: bl       #0xab994  ; objc: _objc_release
  0x724cc: mov      x0, x23
  0x724d0: bl       #0xab994  ; objc: _objc_release
  0x724d4: mov      x0, x22
  0x724d8: mov      x2, x21
  0x724dc: bl       #0xae3c0  ; objc: didMoveToParentViewController:
  0x724e0: mov      x0, x22
  0x724e4: bl       #0xab994  ; objc: _objc_release
  0x724e8: mov      x0, x21
  0x724ec: bl       #0xab994  ; objc: _objc_release
  0x724f0: mov      x0, x20
  0x724f4: bl       #0xab994  ; objc: _objc_release
  0x724f8: mov      x0, x19
  0x724fc: ldp      x29, x30, [sp, #0x50]
  0x72500: ldp      x20, x19, [sp, #0x40]
  0x72504: ldp      x22, x21, [sp, #0x30]
  0x72508: ldp      x24, x23, [sp, #0x20]
  0x7250c: ldp      d9, d8, [sp, #0x10]
  0x72510: ldp      d11, d10, [sp], #0x60
  0x72514: autibsp  
  0x72518: eor      x16, x30, x30, lsl #1
  0x7251c: tbz      x16, #0x3e, #0x72524
  0x72520: brk      #0xc471
  0x72524: b        #0xab994  ; objc: _objc_release
  0x72528: ldp      x29, x30, [sp, #0x50]
  0x7252c: ldp      x20, x19, [sp, #0x40]
  0x72530: ldp      x22, x21, [sp, #0x30]
  0x72534: ldp      x24, x23, [sp, #0x20]
  0x72538: ldp      d9, d8, [sp, #0x10]
  0x7253c: ldp      d11, d10, [sp], #0x60
  0x72540: retab    

// == [inst] window  types=@16@0:8  imp=0x7253c entry=0x72544
  0x72544: pacibsp  
  0x72548: stp      x29, x30, [sp, #-0x10]!
  0x7254c: mov      x29, sp
  0x72550: add      x0, x0, #8
  0x72554: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x72558: ldp      x29, x30, [sp], #0x10
  0x7255c: autibsp  
  0x72560: eor      x16, x30, x30, lsl #1
  0x72564: tbz      x16, #0x3e, #0x7256c
  0x72568: brk      #0xc471
  0x7256c: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x72570: mov      x1, x2
  0x72574: add      x0, x0, #8
  0x72578: b        #0xaba24  ; objc: _objc_storeWeak
  0x7257c: add      x0, x0, #8
  0x72580: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setWindow:  types=@16@0:8  imp=0x72568 entry=0x72570
  0x72570: mov      x1, x2
  0x72574: add      x0, x0, #8
  0x72578: b        #0xaba24  ; objc: _objc_storeWeak
  0x7257c: add      x0, x0, #8
  0x72580: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x72574 entry=0x7257c
  0x7257c: add      x0, x0, #8
  0x72580: b        #0xab8b4  ; objc: _objc_destroyWeak
