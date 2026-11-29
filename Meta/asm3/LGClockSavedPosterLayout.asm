// LGClockSavedPosterLayout : NSObject  instanceSize=8

// == [class] clearDepthMaskForPosterCell:  types=@16@0:8  imp=0x76e28 entry=0x76e30
  0x76e30: pacibsp  
  0x76e34: sub      sp, sp, #0x140
  0x76e38: stp      x28, x27, [sp, #0xe0]
  0x76e3c: stp      x26, x25, [sp, #0xf0]
  0x76e40: stp      x24, x23, [sp, #0x100]
  0x76e44: stp      x22, x21, [sp, #0x110]
  0x76e48: stp      x20, x19, [sp, #0x120]
  0x76e4c: stp      x29, x30, [sp, #0x130]
  0x76e50: add      x29, sp, #0x130
  0x76e54: mov      x0, x2
  0x76e58: adrp     x8, #0xdc000
  0x76e5c: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x76e60: ldr      x8, [x8]
  0x76e64: stur     x8, [x29, #-0x60]
  0x76e68: bl       #0xab9a4  ; objc: _objc_retain
  0x76e6c: adrp     x8, #0xfb000
  0x76e70: ldr      x1, [x8, #0x218]
  0x76e74: str      x0, [sp, #8]
  0x76e78: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x76e7c: mov      x29, x29
  0x76e80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76e84: mov      x20, x0
  0x76e88: movi     v0.2d, #0000000000000000
  0x76e8c: stp      q0, q0, [sp, #0x10]
  0x76e90: stp      q0, q0, [sp, #0x30]
  0x76e94: bl       #0xb0fa0  ; objc: masks
  0x76e98: mov      x29, x29
  0x76e9c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76ea0: mov      x22, x0
  0x76ea4: bl       #0xb04c0  ; objc: keyEnumerator
  0x76ea8: mov      x29, x29
  0x76eac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76eb0: mov      x23, x0
  0x76eb4: bl       #0xac400  ; objc: allObjects
  0x76eb8: mov      x29, x29
  0x76ebc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76ec0: mov      x21, x0
  0x76ec4: mov      x0, x23
  0x76ec8: bl       #0xab994  ; objc: _objc_release
  0x76ecc: mov      x0, x22
  0x76ed0: bl       #0xab994  ; objc: _objc_release
  0x76ed4: add      x2, sp, #0x10
  0x76ed8: add      x3, sp, #0x50
  0x76edc: mov      x0, x21
  0x76ee0: mov      w4, #0x10
  0x76ee4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x76ee8: cbz      x0, #0x76fd8
  0x76eec: mov      x22, x0
  0x76ef0: ldr      x8, [sp, #0x20]
  0x76ef4: ldr      x28, [x8]
  0x76ef8: mov      x19, #0
  0x76efc: ldr      x8, [sp, #0x20]
  0x76f00: ldr      x8, [x8]
  0x76f04: cmp      x8, x28
  0x76f08: b.eq     #0x76f14
  0x76f0c: mov      x0, x21
  0x76f10: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x76f14: ldr      x8, [sp, #0x18]
  0x76f18: ldr      x23, [x8, x19, lsl #3]
  0x76f1c: mov      x0, x23
  0x76f20: bl       #0xb0680  ; objc: layer
  0x76f24: mov      x29, x29
  0x76f28: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76f2c: mov      x24, x0
  0x76f30: bl       #0xb0f60  ; objc: mask
  0x76f34: mov      x29, x29
  0x76f38: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76f3c: mov      x25, x0
  0x76f40: mov      x0, x20
  0x76f44: bl       #0xb0fa0  ; objc: masks
  0x76f48: mov      x29, x29
  0x76f4c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76f50: mov      x26, x0
  0x76f54: mov      x2, x23
  0x76f58: bl       #0xb1800  ; objc: objectForKey:
  0x76f5c: mov      x29, x29
  0x76f60: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76f64: mov      x27, x0
  0x76f68: bl       #0xab994  ; objc: _objc_release
  0x76f6c: mov      x0, x26
  0x76f70: bl       #0xab994  ; objc: _objc_release
  0x76f74: mov      x0, x25
  0x76f78: bl       #0xab994  ; objc: _objc_release
  0x76f7c: mov      x0, x24
  0x76f80: bl       #0xab994  ; objc: _objc_release
  0x76f84: cmp      x25, x27
  0x76f88: b.ne     #0x76fb0
  0x76f8c: mov      x0, x23
  0x76f90: bl       #0xb0680  ; objc: layer
  0x76f94: mov      x29, x29
  0x76f98: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76f9c: mov      x23, x0
  0x76fa0: mov      x2, #0
  0x76fa4: bl       #0xb51a0  ; objc: setMask:
  0x76fa8: mov      x0, x23
  0x76fac: bl       #0xab994  ; objc: _objc_release
  0x76fb0: add      x19, x19, #1
  0x76fb4: cmp      x22, x19
  0x76fb8: b.ne     #0x76efc
  0x76fbc: add      x2, sp, #0x10
  0x76fc0: add      x3, sp, #0x50
  0x76fc4: mov      x0, x21
  0x76fc8: mov      w4, #0x10
  0x76fcc: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x76fd0: mov      x22, x0
  0x76fd4: cbnz     x0, #0x76ef8
  0x76fd8: mov      x0, x21
  0x76fdc: bl       #0xab994  ; objc: _objc_release
  0x76fe0: adrp     x8, #0xfb000
  0x76fe4: ldr      x1, [x8, #0x218]
  0x76fe8: ldr      x19, [sp, #8]
  0x76fec: mov      x0, x19
  0x76ff0: mov      x2, #0
  0x76ff4: mov      w3, #1
  0x76ff8: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x76ffc: mov      x0, x20
  0x77000: bl       #0xab994  ; objc: _objc_release
  0x77004: mov      x0, x19
  0x77008: bl       #0xab994  ; objc: _objc_release
  0x7700c: ldur     x8, [x29, #-0x60]
  0x77010: adrp     x9, #0xdc000
  0x77014: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x77018: ldr      x9, [x9]
  0x7701c: cmp      x9, x8
  0x77020: b.ne     #0x77044
  0x77024: ldp      x29, x30, [sp, #0x130]
  0x77028: ldp      x20, x19, [sp, #0x120]
  0x7702c: ldp      x22, x21, [sp, #0x110]
  0x77030: ldp      x24, x23, [sp, #0x100]
  0x77034: ldp      x26, x25, [sp, #0xf0]
  0x77038: ldp      x28, x27, [sp, #0xe0]
  0x7703c: add      sp, sp, #0x140
  0x77040: retab    
  0x77044: bl       #0xab484  ; objc: ___stack_chk_fail

// == [class] updateDepthMaskForPosterCell:  types=@16@0:8  imp=0x77040 entry=0x77048
  0x77048: pacibsp  
  0x7704c: stp      d13, d12, [sp, #-0x90]!
  0x77050: stp      d11, d10, [sp, #0x10]
  0x77054: stp      d9, d8, [sp, #0x20]
  0x77058: stp      x28, x27, [sp, #0x30]
  0x7705c: stp      x26, x25, [sp, #0x40]
  0x77060: stp      x24, x23, [sp, #0x50]
  0x77064: stp      x22, x21, [sp, #0x60]
  0x77068: stp      x20, x19, [sp, #0x70]
  0x7706c: stp      x29, x30, [sp, #0x80]
  0x77070: add      x29, sp, #0x80
  0x77074: sub      sp, sp, #0x290
  0x77078: mov      x25, x0
  0x7707c: adrp     x8, #0xdc000
  0x77080: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x77084: ldr      x8, [x8]
  0x77088: stur     x8, [x29, #-0x90]
  0x7708c: mov      x0, x2
  0x77090: bl       #0xab9a4  ; objc: _objc_retain
  0x77094: mov      x21, x0
  0x77098: bl       #0x77a84
  0x7709c: mov      x29, x29
  0x770a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x770a4: mov      x19, x0
  0x770a8: bl       #0x779e8
  0x770ac: mov      x20, x0
  0x770b0: mov      x0, x19
  0x770b4: bl       #0xab994  ; objc: _objc_release
  0x770b8: tbz      w20, #0, #0x770f8
  0x770bc: mov      x0, x21
  0x770c0: bl       #0x72964  ; -> _LGClockSavedPosterCellComplicationLayout
  0x770c4: mov      x29, x29
  0x770c8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x770cc: mov      x19, x0
  0x770d0: adrp     x8, #0xf5000
  0x770d4: ldr      x1, [x8, #0xa38]  ; sel "complications"
  0x770d8: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x770dc: tbz      w0, #0, #0x77108
  0x770e0: mov      x0, x19
  0x770e4: bl       #0xad6e0  ; objc: complications
  0x770e8: mov      x29, x29
  0x770ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x770f0: mov      x20, x0
  0x770f4: b        #0x7710c
  0x770f8: mov      x0, x25
  0x770fc: mov      x2, x21
  0x77100: bl       #0xad300  ; objc: clearDepthMaskForPosterCell:
  0x77104: b        #0x77998
  0x77108: mov      x20, #0
  0x7710c: mov      x0, x21
  0x77110: bl       #0x77bb8
  0x77114: mov      x29, x29
  0x77118: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7711c: mov      x22, x0
  0x77120: adrp     x8, #0xf5000
  0x77124: ldr      x1, [x8, #0xa30]  ; sel "complicationRowView"
  0x77128: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x7712c: tbz      w0, #0, #0x77148
  0x77130: mov      x0, x22
  0x77134: bl       #0xad6c0  ; objc: complicationRowView
  0x77138: mov      x29, x29
  0x7713c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77140: str      x0, [sp, #0x38]
  0x77144: b        #0x7714c
  0x77148: str      xzr, [sp, #0x38]
  0x7714c: adrp     x8, #0xf8000
  0x77150: ldr      x0, [x8, #0xd40]  ; classref NSMutableArray
  0x77154: bl       #0xac800  ; objc: array
  0x77158: mov      x29, x29
  0x7715c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77160: mov      x26, x0
  0x77164: adrp     x8, #0xf8000
  0x77168: ldr      x0, [x8, #0xde8]  ; classref NSArray
  0x7716c: bl       #0xab954  ; objc: _objc_opt_class
  0x77170: mov      x1, x0
  0x77174: mov      x0, x20
  0x77178: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x7717c: str      x26, [sp, #0x28]
  0x77180: tbz      w0, #0, #0x773dc
  0x77184: mov      x0, x20
  0x77188: bl       #0xadd80  ; objc: count
  0x7718c: cbz      x0, #0x773dc
  0x77190: ldr      x8, [sp, #0x38]
  0x77194: cbz      x8, #0x773dc
  0x77198: ldr      x0, [sp, #0x38]
  0x7719c: bl       #0xb0240  ; objc: isHidden
  0x771a0: tbnz     w0, #0, #0x773dc
  0x771a4: ldr      x0, [sp, #0x38]
  0x771a8: bl       #0xacf00  ; objc: bounds
  0x771ac: bl       #0xab1d4  ; objc: _CGRectIsEmpty
  0x771b0: tbnz     w0, #0, #0x773dc
  0x771b4: mov      x0, x22
  0x771b8: bl       #0xacf00  ; objc: bounds
  0x771bc: fcmp     d3, d2
  0x771c0: b.lt     #0x773dc
  0x771c4: stp      x20, x19, [sp, #8]
  0x771c8: str      x21, [sp, #0x18]
  0x771cc: adrp     x0, #0xe4000
  0x771d0: add      x0, x0, #0x5c8  ; CFSTR "CSProminentDisplayView"
  0x771d4: bl       #0xab314  ; objc: _NSClassFromString
  0x771d8: mov      x20, x0
  0x771dc: adrp     x0, #0xe4000
  0x771e0: add      x0, x0, #0x5e8  ; CFSTR "_UIPortalView"
  0x771e4: bl       #0xab314  ; objc: _NSClassFromString
  0x771e8: str      x0, [sp, #0x30]
  0x771ec: movi     v0.2d, #0000000000000000
  0x771f0: stp      q0, q0, [sp, #0xc0]
  0x771f4: stp      q0, q0, [sp, #0xe0]
  0x771f8: mov      x26, x22
  0x771fc: mov      x0, x22
  0x77200: bl       #0xb8060  ; objc: superview
  0x77204: mov      x29, x29
  0x77208: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7720c: mov      x19, x0
  0x77210: bl       #0xb8020  ; objc: subviews
  0x77214: mov      x29, x29
  0x77218: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7721c: mov      x21, x0
  0x77220: mov      x0, x19
  0x77224: bl       #0xab994  ; objc: _objc_release
  0x77228: add      x2, sp, #0xc0
  0x7722c: add      x3, sp, #0x200
  0x77230: mov      x0, x21
  0x77234: mov      w4, #0x10
  0x77238: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x7723c: cbz      x0, #0x773c4
  0x77240: mov      x27, x0
  0x77244: mov      w24, #0
  0x77248: ldr      x8, [sp, #0xd0]
  0x7724c: ldr      x19, [x8]
  0x77250: mov      x23, #0
  0x77254: mov      x22, x24
  0x77258: ldr      x8, [sp, #0xd0]
  0x7725c: ldr      x8, [x8]
  0x77260: cmp      x8, x19
  0x77264: b.eq     #0x77270
  0x77268: mov      x0, x21
  0x7726c: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x77270: ldr      x8, [sp, #0xc8]
  0x77274: ldr      x28, [x8, x23, lsl #3]
  0x77278: cmp      x28, x26
  0x7727c: cset     w8, eq
  0x77280: orr      w24, w8, w22
  0x77284: b.eq     #0x7739c
  0x77288: eor      w8, w22, #1
  0x7728c: tbnz     w8, #0, #0x7739c
  0x77290: mov      x0, x28
  0x77294: mov      x1, x20
  0x77298: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x7729c: tbnz     w0, #0, #0x773c4
  0x772a0: adrp     x8, #0xf8000
  0x772a4: ldr      x0, [x8, #0xde0]  ; classref UIImageView
  0x772a8: bl       #0xab954  ; objc: _objc_opt_class
  0x772ac: mov      x1, x0
  0x772b0: mov      x0, x28
  0x772b4: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x772b8: tbnz     w0, #0, #0x772d0
  0x772bc: ldr      x1, [sp, #0x30]
  0x772c0: cbz      x1, #0x77398
  0x772c4: mov      x0, x28
  0x772c8: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x772cc: tbz      w0, #0, #0x77398
  0x772d0: mov      x0, x28
  0x772d4: bl       #0xacf00  ; objc: bounds
  0x772d8: fmov     d8, d0
  0x772dc: fmov     d9, d1
  0x772e0: fmov     d10, d2
  0x772e4: fmov     d11, d3
  0x772e8: mov      x0, x26
  0x772ec: bl       #0xacf00  ; objc: bounds
  0x772f0: fmov     d4, d0
  0x772f4: fmov     d5, d1
  0x772f8: fmov     d6, d2
  0x772fc: fmov     d7, d3
  0x77300: fmov     d0, d8
  0x77304: fmov     d1, d9
  0x77308: fmov     d2, d10
  0x7730c: fmov     d3, d11
  0x77310: bl       #0xab104  ; objc: _CGRectEqualToRect
  0x77314: cbz      w0, #0x77398
  0x77318: ldr      x24, [sp, #0x38]
  0x7731c: mov      x0, x24
  0x77320: bl       #0xacf00  ; objc: bounds
  0x77324: mov      x0, x24
  0x77328: mov      x2, x28
  0x7732c: bl       #0xadc80  ; objc: convertRect:toView:
  0x77330: fmov     d8, d0
  0x77334: fmov     d9, d1
  0x77338: fmov     d10, d2
  0x7733c: fmov     d11, d3
  0x77340: bl       #0xab174  ; objc: _CGRectGetMinY
  0x77344: fmov     d12, d0
  0x77348: mov      x0, x28
  0x7734c: bl       #0xacf00  ; objc: bounds
  0x77350: bl       #0xab154  ; objc: _CGRectGetMidY
  0x77354: fcmp     d12, d0
  0x77358: b.lt     #0x77398
  0x7735c: mov      x0, x28
  0x77360: bl       #0xacf00  ; objc: bounds
  0x77364: fmov     d4, d0
  0x77368: fmov     d5, d1
  0x7736c: fmov     d6, d2
  0x77370: fmov     d7, d3
  0x77374: fmov     d0, d8
  0x77378: fmov     d1, d9
  0x7737c: fmov     d2, d10
  0x77380: fmov     d3, d11
  0x77384: bl       #0xab1c4  ; objc: _CGRectIntersectsRect
  0x77388: cbz      w0, #0x77398
  0x7738c: ldr      x0, [sp, #0x28]
  0x77390: mov      x2, x28
  0x77394: bl       #0xac1c0  ; objc: addObject:
  0x77398: mov      x24, x22
  0x7739c: add      x23, x23, #1
  0x773a0: cmp      x27, x23
  0x773a4: b.ne     #0x77254
  0x773a8: add      x2, sp, #0xc0
  0x773ac: add      x3, sp, #0x200
  0x773b0: mov      x0, x21
  0x773b4: mov      w4, #0x10
  0x773b8: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x773bc: mov      x27, x0
  0x773c0: cbnz     x0, #0x77250
  0x773c4: mov      x0, x21
  0x773c8: bl       #0xab994  ; objc: _objc_release
  0x773cc: ldp      x19, x21, [sp, #0x10]
  0x773d0: ldr      x20, [sp, #8]
  0x773d4: mov      x22, x26
  0x773d8: ldr      x26, [sp, #0x28]
  0x773dc: mov      x0, x26
  0x773e0: bl       #0xadd80  ; objc: count
  0x773e4: cbz      x0, #0x77964
  0x773e8: stp      x22, x20, [sp]
  0x773ec: str      x19, [sp, #0x10]
  0x773f0: adrp     x20, #0xfb000
  0x773f4: ldr      x1, [x20, #0x218]
  0x773f8: mov      x0, x21
  0x773fc: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x77400: mov      x29, x29
  0x77404: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77408: mov      x25, x0
  0x7740c: cbnz     x0, #0x77460
  0x77410: adrp     x8, #0xf9000
  0x77414: ldr      x0, [x8, #0x58]  ; classref LGClockSavedPosterDepthMask
  0x77418: bl       #0xab974  ; objc: _objc_opt_new
  0x7741c: mov      x25, x0
  0x77420: adrp     x8, #0xf8000
  0x77424: ldr      x0, [x8, #0xee0]  ; classref NSMapTable
  0x77428: bl       #0xb9340  ; objc: weakToStrongObjectsMapTable
  0x7742c: mov      x29, x29
  0x77430: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77434: mov      x19, x0
  0x77438: mov      x0, x25
  0x7743c: mov      x2, x19
  0x77440: bl       #0xb51e0  ; objc: setMasks:
  0x77444: mov      x0, x19
  0x77448: bl       #0xab994  ; objc: _objc_release
  0x7744c: ldr      x1, [x20, #0x218]
  0x77450: mov      x0, x21
  0x77454: mov      x2, x25
  0x77458: mov      w3, #1
  0x7745c: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x77460: str      x21, [sp, #0x18]
  0x77464: movi     v0.2d, #0000000000000000
  0x77468: stp      q0, q0, [sp, #0xa0]
  0x7746c: stp      q0, q0, [sp, #0x80]
  0x77470: mov      x0, x25
  0x77474: bl       #0xb0fa0  ; objc: masks
  0x77478: mov      x29, x29
  0x7747c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77480: mov      x19, x0
  0x77484: bl       #0xb04c0  ; objc: keyEnumerator
  0x77488: mov      x29, x29
  0x7748c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77490: mov      x21, x0
  0x77494: bl       #0xac400  ; objc: allObjects
  0x77498: mov      x29, x29
  0x7749c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x774a0: mov      x20, x0
  0x774a4: mov      x0, x21
  0x774a8: bl       #0xab994  ; objc: _objc_release
  0x774ac: mov      x0, x19
  0x774b0: bl       #0xab994  ; objc: _objc_release
  0x774b4: add      x2, sp, #0x80
  0x774b8: add      x3, sp, #0x180
  0x774bc: mov      x0, x20
  0x774c0: mov      w4, #0x10
  0x774c4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x774c8: cbz      x0, #0x775f0
  0x774cc: mov      x21, x0
  0x774d0: ldr      x8, [sp, #0x90]
  0x774d4: ldr      x23, [x8]
  0x774d8: mov      x24, #0
  0x774dc: ldr      x8, [sp, #0x90]
  0x774e0: ldr      x8, [x8]
  0x774e4: cmp      x8, x23
  0x774e8: b.eq     #0x774f4
  0x774ec: mov      x0, x20
  0x774f0: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x774f4: ldr      x8, [sp, #0x88]
  0x774f8: ldr      x22, [x8, x24, lsl #3]
  0x774fc: mov      x0, x26
  0x77500: mov      x2, x22
  0x77504: bl       #0xad8a0  ; objc: containsObject:
  0x77508: tbnz     w0, #0, #0x775c8
  0x7750c: mov      x0, x22
  0x77510: bl       #0xb0680  ; objc: layer
  0x77514: mov      x29, x29
  0x77518: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7751c: mov      x19, x0
  0x77520: bl       #0xb0f60  ; objc: mask
  0x77524: mov      x29, x29
  0x77528: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7752c: mov      x26, x0
  0x77530: mov      x0, x25
  0x77534: bl       #0xb0fa0  ; objc: masks
  0x77538: mov      x29, x29
  0x7753c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77540: mov      x27, x0
  0x77544: mov      x2, x22
  0x77548: bl       #0xb1800  ; objc: objectForKey:
  0x7754c: mov      x29, x29
  0x77550: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77554: mov      x28, x0
  0x77558: bl       #0xab994  ; objc: _objc_release
  0x7755c: mov      x0, x27
  0x77560: bl       #0xab994  ; objc: _objc_release
  0x77564: mov      x0, x26
  0x77568: bl       #0xab994  ; objc: _objc_release
  0x7756c: mov      x0, x19
  0x77570: bl       #0xab994  ; objc: _objc_release
  0x77574: cmp      x26, x28
  0x77578: b.ne     #0x775a0
  0x7757c: mov      x0, x22
  0x77580: bl       #0xb0680  ; objc: layer
  0x77584: mov      x29, x29
  0x77588: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7758c: mov      x19, x0
  0x77590: mov      x2, #0
  0x77594: bl       #0xb51a0  ; objc: setMask:
  0x77598: mov      x0, x19
  0x7759c: bl       #0xab994  ; objc: _objc_release
  0x775a0: mov      x0, x25
  0x775a4: bl       #0xb0fa0  ; objc: masks
  0x775a8: mov      x29, x29
  0x775ac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x775b0: mov      x19, x0
  0x775b4: mov      x2, x22
  0x775b8: bl       #0xb2880  ; objc: removeObjectForKey:
  0x775bc: mov      x0, x19
  0x775c0: bl       #0xab994  ; objc: _objc_release
  0x775c4: ldr      x26, [sp, #0x28]
  0x775c8: add      x24, x24, #1
  0x775cc: cmp      x21, x24
  0x775d0: b.ne     #0x774dc
  0x775d4: add      x2, sp, #0x80
  0x775d8: add      x3, sp, #0x180
  0x775dc: mov      x0, x20
  0x775e0: mov      w4, #0x10
  0x775e4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x775e8: mov      x21, x0
  0x775ec: cbnz     x0, #0x774d8
  0x775f0: mov      x0, x20
  0x775f4: bl       #0xab994  ; objc: _objc_release
  0x775f8: adrp     x19, #0xf8000
  0x775fc: ldr      x0, [x19, #0xce0]  ; classref CATransaction
  0x77600: bl       #0xacd00  ; objc: begin
  0x77604: ldr      x0, [x19, #0xce0]
  0x77608: mov      w2, #1
  0x7760c: bl       #0xb4080  ; objc: setDisableActions:
  0x77610: movi     v0.2d, #0000000000000000
  0x77614: stp      q0, q0, [sp, #0x60]
  0x77618: stp      q0, q0, [sp, #0x40]
  0x7761c: mov      x0, x26
  0x77620: bl       #0xab9a4  ; objc: _objc_retain
  0x77624: add      x2, sp, #0x40
  0x77628: add      x3, sp, #0x100
  0x7762c: str      x0, [sp, #0x30]
  0x77630: mov      w4, #0x10
  0x77634: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x77638: cbz      x0, #0x77938
  0x7763c: mov      x28, x0
  0x77640: ldr      x8, [sp, #0x50]
  0x77644: ldr      x23, [x8]
  0x77648: adrp     x8, #0xdc000
  0x7764c: ldr      x8, [x8, #0x8a0]  ; classref _kCAFillRuleEvenOdd
  0x77650: ldr      x8, [x8]
  0x77654: str      x8, [sp, #0x20]
  0x77658: mov      x26, #0
  0x7765c: ldr      x8, [sp, #0x50]
  0x77660: ldr      x8, [x8]
  0x77664: cmp      x8, x23
  0x77668: b.eq     #0x77674
  0x7766c: ldr      x0, [sp, #0x30]
  0x77670: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x77674: ldr      x8, [sp, #0x48]
  0x77678: ldr      x21, [x8, x26, lsl #3]
  0x7767c: mov      x0, x25
  0x77680: bl       #0xb0fa0  ; objc: masks
  0x77684: mov      x29, x29
  0x77688: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7768c: mov      x19, x0
  0x77690: mov      x2, x21
  0x77694: bl       #0xb1800  ; objc: objectForKey:
  0x77698: mov      x29, x29
  0x7769c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x776a0: mov      x20, x0
  0x776a4: mov      x0, x19
  0x776a8: bl       #0xab994  ; objc: _objc_release
  0x776ac: mov      x0, x21
  0x776b0: bl       #0xb0680  ; objc: layer
  0x776b4: mov      x29, x29
  0x776b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x776bc: mov      x22, x0
  0x776c0: bl       #0xb0f60  ; objc: mask
  0x776c4: mov      x29, x29
  0x776c8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x776cc: cbz      x0, #0x778c4
  0x776d0: mov      x19, x0
  0x776d4: mov      x0, x21
  0x776d8: bl       #0xb0680  ; objc: layer
  0x776dc: mov      x29, x29
  0x776e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x776e4: mov      x27, x0
  0x776e8: bl       #0xb0f60  ; objc: mask
  0x776ec: mov      x29, x29
  0x776f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x776f4: mov      x24, x0
  0x776f8: bl       #0xab994  ; objc: _objc_release
  0x776fc: mov      x0, x27
  0x77700: bl       #0xab994  ; objc: _objc_release
  0x77704: mov      x0, x19
  0x77708: bl       #0xab994  ; objc: _objc_release
  0x7770c: mov      x0, x22
  0x77710: bl       #0xab994  ; objc: _objc_release
  0x77714: cmp      x24, x20
  0x77718: b.ne     #0x778ac
  0x7771c: cbz      x20, #0x778d0
  0x77720: ldr      x19, [sp, #0x38]
  0x77724: mov      x0, x19
  0x77728: bl       #0xacf00  ; objc: bounds
  0x7772c: mov      x0, x19
  0x77730: mov      x2, x21
  0x77734: bl       #0xadc80  ; objc: convertRect:toView:
  0x77738: fmov     d8, d0
  0x7773c: fmov     d9, d1
  0x77740: fmov     d10, d2
  0x77744: fmov     d11, d3
  0x77748: adrp     x24, #0xf8000
  0x7774c: ldr      x19, [x24, #0xcd8]  ; classref UIBezierPath
  0x77750: mov      x0, x21
  0x77754: bl       #0xacf00  ; objc: bounds
  0x77758: mov      x0, x19
  0x7775c: bl       #0xacd80  ; objc: bezierPathWithRect:
  0x77760: mov      x29, x29
  0x77764: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77768: mov      x22, x0
  0x7776c: ldr      x0, [x24, #0xcd8]
  0x77770: fmov     d0, d8
  0x77774: fmov     d1, d9
  0x77778: fmov     d2, d10
  0x7777c: fmov     d3, d11
  0x77780: bl       #0xacd80  ; objc: bezierPathWithRect:
  0x77784: mov      x29, x29
  0x77788: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7778c: mov      x19, x0
  0x77790: mov      x0, x22
  0x77794: mov      x2, x19
  0x77798: bl       #0xac680  ; objc: appendPath:
  0x7779c: mov      x0, x19
  0x777a0: bl       #0xab994  ; objc: _objc_release
  0x777a4: mov      x0, x20
  0x777a8: bl       #0xaef60  ; objc: frame
  0x777ac: fmov     d8, d0
  0x777b0: fmov     d9, d1
  0x777b4: fmov     d10, d2
  0x777b8: fmov     d11, d3
  0x777bc: mov      x0, x21
  0x777c0: bl       #0xacf00  ; objc: bounds
  0x777c4: fmov     d4, d0
  0x777c8: fmov     d5, d1
  0x777cc: fmov     d6, d2
  0x777d0: fmov     d7, d3
  0x777d4: fmov     d0, d8
  0x777d8: fmov     d1, d9
  0x777dc: fmov     d2, d10
  0x777e0: fmov     d3, d11
  0x777e4: bl       #0xab104  ; objc: _CGRectEqualToRect
  0x777e8: tbnz     w0, #0, #0x777fc
  0x777ec: mov      x0, x21
  0x777f0: bl       #0xacf00  ; objc: bounds
  0x777f4: mov      x0, x20
  0x777f8: bl       #0xb4580  ; objc: setFrame:
  0x777fc: mov      x0, x20
  0x77800: bl       #0xb1d00  ; objc: path
  0x77804: cbz      x0, #0x77830
  0x77808: mov      x0, x20
  0x7780c: bl       #0xb1d00  ; objc: path
  0x77810: mov      x19, x0
  0x77814: mov      x0, x22
  0x77818: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x7781c: bl       #0xabc60  ; objc: CGPath
  0x77820: mov      x1, x0
  0x77824: mov      x0, x19
  0x77828: bl       #0xab094  ; objc: _CGPathEqualToPath
  0x7782c: tbnz     w0, #0, #0x77848
  0x77830: mov      x0, x22
  0x77834: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x77838: bl       #0xabc60  ; objc: CGPath
  0x7783c: mov      x2, x0
  0x77840: mov      x0, x20
  0x77844: bl       #0xb5b00  ; objc: setPath:
  0x77848: mov      x0, x21
  0x7784c: bl       #0xb0680  ; objc: layer
  0x77850: mov      x29, x29
  0x77854: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77858: mov      x19, x0
  0x7785c: bl       #0xb0f60  ; objc: mask
  0x77860: mov      x29, x29
  0x77864: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77868: mov      x24, x0
  0x7786c: bl       #0xab994  ; objc: _objc_release
  0x77870: mov      x0, x19
  0x77874: bl       #0xab994  ; objc: _objc_release
  0x77878: cmp      x24, x20
  0x7787c: b.eq     #0x778a4
  0x77880: mov      x0, x21
  0x77884: bl       #0xb0680  ; objc: layer
  0x77888: mov      x29, x29
  0x7788c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77890: mov      x19, x0
  0x77894: mov      x2, x20
  0x77898: bl       #0xb51a0  ; objc: setMask:
  0x7789c: mov      x0, x19
  0x778a0: bl       #0xab994  ; objc: _objc_release
  0x778a4: mov      x0, x22
  0x778a8: bl       #0xab994  ; objc: _objc_release
  0x778ac: mov      x0, x20
  0x778b0: bl       #0xab994  ; objc: _objc_release
  0x778b4: add      x26, x26, #1
  0x778b8: cmp      x28, x26
  0x778bc: b.ne     #0x7765c
  0x778c0: b        #0x7791c
  0x778c4: mov      x0, x22
  0x778c8: bl       #0xab994  ; objc: _objc_release
  0x778cc: cbnz     x20, #0x77720
  0x778d0: adrp     x8, #0xf8000
  0x778d4: ldr      x0, [x8, #0xcf0]  ; classref CAShapeLayer
  0x778d8: bl       #0xb0680  ; objc: layer
  0x778dc: mov      x29, x29
  0x778e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x778e4: mov      x20, x0
  0x778e8: ldr      x2, [sp, #0x20]
  0x778ec: bl       #0xb4420  ; objc: setFillRule:
  0x778f0: mov      x0, x25
  0x778f4: bl       #0xb0fa0  ; objc: masks
  0x778f8: mov      x29, x29
  0x778fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77900: mov      x19, x0
  0x77904: mov      x2, x20
  0x77908: mov      x3, x21
  0x7790c: bl       #0xb56c0  ; objc: setObject:forKey:
  0x77910: mov      x0, x19
  0x77914: bl       #0xab994  ; objc: _objc_release
  0x77918: b        #0x77720
  0x7791c: add      x2, sp, #0x40
  0x77920: add      x3, sp, #0x100
  0x77924: ldr      x0, [sp, #0x30]
  0x77928: mov      w4, #0x10
  0x7792c: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x77930: mov      x28, x0
  0x77934: cbnz     x0, #0x77658
  0x77938: ldr      x0, [sp, #0x30]
  0x7793c: bl       #0xab994  ; objc: _objc_release
  0x77940: adrp     x8, #0xf8000
  0x77944: ldr      x0, [x8, #0xce0]  ; classref CATransaction
  0x77948: bl       #0xad5a0  ; objc: commit
  0x7794c: mov      x0, x25
  0x77950: bl       #0xab994  ; objc: _objc_release
  0x77954: ldp      x19, x21, [sp, #0x10]
  0x77958: ldp      x22, x20, [sp]
  0x7795c: ldr      x26, [sp, #0x28]
  0x77960: b        #0x77970
  0x77964: mov      x0, x25
  0x77968: mov      x2, x21
  0x7796c: bl       #0xad300  ; objc: clearDepthMaskForPosterCell:
  0x77970: mov      x0, x26
  0x77974: bl       #0xab994  ; objc: _objc_release
  0x77978: ldr      x0, [sp, #0x38]
  0x7797c: bl       #0xab994  ; objc: _objc_release
  0x77980: mov      x0, x22
  0x77984: bl       #0xab994  ; objc: _objc_release
  0x77988: mov      x0, x20
  0x7798c: bl       #0xab994  ; objc: _objc_release
  0x77990: mov      x0, x19
  0x77994: bl       #0xab994  ; objc: _objc_release
  0x77998: mov      x0, x21
  0x7799c: bl       #0xab994  ; objc: _objc_release
  0x779a0: ldur     x8, [x29, #-0x90]
  0x779a4: adrp     x9, #0xdc000
  0x779a8: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x779ac: ldr      x9, [x9]
  0x779b0: cmp      x9, x8
  0x779b4: b.ne     #0x779e4
  0x779b8: add      sp, sp, #0x290
  0x779bc: ldp      x29, x30, [sp, #0x80]
  0x779c0: ldp      x20, x19, [sp, #0x70]
  0x779c4: ldp      x22, x21, [sp, #0x60]
  0x779c8: ldp      x24, x23, [sp, #0x50]
  0x779cc: ldp      x26, x25, [sp, #0x40]
  0x779d0: ldp      x28, x27, [sp, #0x30]
  0x779d4: ldp      d9, d8, [sp, #0x20]
  0x779d8: ldp      d11, d10, [sp, #0x10]
  0x779dc: ldp      d13, d12, [sp], #0x90
  0x779e0: retab    
  0x779e4: bl       #0xab484  ; objc: ___stack_chk_fail

// == [class] isSupported  types=B16@0:8  imp=0x77d40 entry=0x77d48
  0x77d48: pacibsp  
  0x77d4c: stp      x20, x19, [sp, #-0x20]!
  0x77d50: stp      x29, x30, [sp, #0x10]
  0x77d54: add      x29, sp, #0x10
  0x77d58: adrp     x0, #0xe4000
  0x77d5c: add      x0, x0, #0x608  ; CFSTR "PRComplicationContainerViewController"
  0x77d60: bl       #0xab314  ; objc: _NSClassFromString
  0x77d64: mov      x19, x0
  0x77d68: adrp     x0, #0xe4000
  0x77d6c: add      x0, x0, #0x628  ; CFSTR "setWidgetsUseBottomLayout:"
  0x77d70: bl       #0xab344  ; objc: _NSSelectorFromString
  0x77d74: mov      x2, x0
  0x77d78: mov      x0, x19
  0x77d7c: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x77d80: tbz      w0, #0, #0x77d8c
  0x77d84: mov      w0, #0
  0x77d88: b        #0x77de4
  0x77d8c: adrp     x0, #0xe4000
  0x77d90: add      x0, x0, #0x508  ; CFSTR "CSProminentLayoutController"
  0x77d94: bl       #0xab314  ; objc: _NSClassFromString
  0x77d98: mov      x19, x0
  0x77d9c: adrp     x8, #0xf5000
  0x77da0: ldr      x2, [x8, #0x1a0]
  0x77da4: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x77da8: cbz      w0, #0x77de4
  0x77dac: adrp     x8, #0xf5000
  0x77db0: ldr      x2, [x8, #0x1a8]  ; sel "complicationRowElementEditingReticleFrameWithBoundingRect:"
  0x77db4: mov      x0, x19
  0x77db8: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x77dbc: cbz      w0, #0x77de4
  0x77dc0: adrp     x8, #0xf5000
  0x77dc4: ldr      x2, [x8, #0x1b0]  ; sel "frameForElements:variant:withBoundingRect:"
  0x77dc8: mov      x0, x19
  0x77dcc: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x77dd0: cbz      w0, #0x77de4
  0x77dd4: adrp     x8, #0xf5000
  0x77dd8: ldr      x1, [x8, #0x1b8]  ; sel "frameForElements:variant:"
  0x77ddc: mov      x0, x19
  0x77de0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x77de4: and      w0, w0, #1
  0x77de8: ldp      x29, x30, [sp, #0x10]
  0x77dec: ldp      x20, x19, [sp], #0x20
  0x77df0: retab    

// == [class] layoutControllerUsesBottomLayout:  types=#16@0:8  imp=0x77dec entry=0x77df4
  0x77df4: pacibsp  
  0x77df8: stp      x24, x23, [sp, #-0x40]!
  0x77dfc: stp      x22, x21, [sp, #0x10]
  0x77e00: stp      x20, x19, [sp, #0x20]
  0x77e04: stp      x29, x30, [sp, #0x30]
  0x77e08: add      x29, sp, #0x30
  0x77e0c: mov      x0, x2
  0x77e10: bl       #0xb8960  ; objc: traitEnvironment
  0x77e14: mov      x29, x29
  0x77e18: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77e1c: mov      x19, x0
  0x77e20: adrp     x8, #0xf8000
  0x77e24: ldr      x0, [x8, #0xe20]  ; classref UIViewController
  0x77e28: bl       #0xab954  ; objc: _objc_opt_class
  0x77e2c: mov      x1, x0
  0x77e30: mov      x0, x19
  0x77e34: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x77e38: tbz      w0, #0, #0x77e50
  0x77e3c: mov      x0, x19
  0x77e40: bl       #0xb9280  ; objc: viewIfLoaded
  0x77e44: mov      x29, x29
  0x77e48: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77e4c: b        #0x77e58
  0x77e50: mov      x0, x19
  0x77e54: bl       #0xab9a4  ; objc: _objc_retain
  0x77e58: mov      x20, x0
  0x77e5c: adrp     x8, #0xf8000
  0x77e60: ldr      x0, [x8, #0xd80]  ; classref UIView
  0x77e64: bl       #0xab954  ; objc: _objc_opt_class
  0x77e68: mov      x1, x0
  0x77e6c: mov      x0, x20
  0x77e70: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x77e74: tbz      w0, #0, #0x77eb8
  0x77e78: mov      x0, x20
  0x77e7c: bl       #0x77f08
  0x77e80: mov      x29, x29
  0x77e84: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77e88: mov      x21, x0
  0x77e8c: cbz      x0, #0x77ec0
  0x77e90: mov      x0, x21
  0x77e94: bl       #0x77a84
  0x77e98: mov      x29, x29
  0x77e9c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x77ea0: mov      x23, x0
  0x77ea4: bl       #0x779e8
  0x77ea8: mov      x22, x0
  0x77eac: mov      x0, x23
  0x77eb0: bl       #0xab994  ; objc: _objc_release
  0x77eb4: b        #0x77ed8
  0x77eb8: mov      w22, #0
  0x77ebc: b        #0x77ee0
  0x77ec0: adrp     x8, #0xfc000
  0x77ec4: ldrb     w8, [x8, #0x109]
  0x77ec8: tbnz     w8, #0, #0x77ed0
  0x77ecc: bl       #0x72a0c  ; -> _LGClockSavedDockGeometryReload
  0x77ed0: adrp     x8, #0xfc000
  0x77ed4: ldrb     w22, [x8, #0x108]
  0x77ed8: mov      x0, x21
  0x77edc: bl       #0xab994  ; objc: _objc_release
  0x77ee0: mov      x0, x20
  0x77ee4: bl       #0xab994  ; objc: _objc_release
  0x77ee8: mov      x0, x19
  0x77eec: bl       #0xab994  ; objc: _objc_release
  0x77ef0: and      w0, w22, #1
  0x77ef4: ldp      x29, x30, [sp, #0x30]
  0x77ef8: ldp      x20, x19, [sp, #0x20]
  0x77efc: ldp      x22, x21, [sp, #0x10]
  0x77f00: ldp      x24, x23, [sp], #0x40
  0x77f04: retab    

// == [class] frameByAdjustingFrame:forElement:boundingRect:variant:layoutController:  types=@"UIView"16@0:8  imp=0x77fd0 entry=0x77fd8
  0x77fd8: pacibsp  
  0x77fdc: sub      sp, sp, #0x80
  0x77fe0: stp      d15, d14, [sp, #0x10]
  0x77fe4: stp      d13, d12, [sp, #0x20]
  0x77fe8: stp      d11, d10, [sp, #0x30]
  0x77fec: stp      d9, d8, [sp, #0x40]
  0x77ff0: stp      x22, x21, [sp, #0x50]
  0x77ff4: stp      x20, x19, [sp, #0x60]
  0x77ff8: stp      x29, x30, [sp, #0x70]
  0x77ffc: add      x29, sp, #0x70
  0x78000: mov      x22, x3
  0x78004: fmov     d12, d7
  0x78008: fmov     d13, d6
  0x7800c: fmov     d14, d5
  0x78010: fmov     d15, d4
  0x78014: mov      x21, x2
  0x78018: fmov     d8, d3
  0x7801c: fmov     d9, d2
  0x78020: fmov     d11, d1
  0x78024: fmov     d10, d0
  0x78028: mov      x20, x0
  0x7802c: mov      x0, x4
  0x78030: bl       #0xab9a4  ; objc: _objc_retain
  0x78034: mov      x19, x0
  0x78038: adrp     x0, #0xe3000
  0x7803c: add      x0, x0, #0xdc8  ; CFSTR "Clock"
  0x78040: bl       #0x9cf1c  ; -> _lgHostEnabled
  0x78044: and      x8, x22, #0xfffffffffffffffe
  0x78048: cmp      x8, #2
  0x7804c: b.eq     #0x780e4
  0x78050: cmp      x21, #8
  0x78054: b.ne     #0x780e4
  0x78058: cbz      w0, #0x780e4
  0x7805c: mov      x0, x20
  0x78060: mov      x2, x19
  0x78064: bl       #0xb06e0  ; objc: layoutControllerUsesBottomLayout:
  0x78068: cbz      w0, #0x780e4
  0x7806c: adrp     x8, #0xfc000
  0x78070: ldrb     w8, [x8, #0x109]
  0x78074: tbnz     w8, #0, #0x7807c
  0x78078: bl       #0x72a0c  ; -> _LGClockSavedDockGeometryReload
  0x7807c: adrp     x8, #0xfb000
  0x78080: ldr      d0, [x8, #0x1a8]  ; classref ___objc_personality_v0
  0x78084: fmov     x8, d0
  0x78088: and      x8, x8, #0x7fffffffffffffff
  0x7808c: mov      x9, #0x7fefffffffffffff
  0x78090: cmp      x8, x9
  0x78094: b.gt     #0x780e4
  0x78098: str      d0, [sp, #8]
  0x7809c: fmov     d0, d10
  0x780a0: fmov     d1, d11
  0x780a4: fmov     d2, d9
  0x780a8: fmov     d3, d8
  0x780ac: bl       #0xab1f4  ; objc: _CGRectIsNull
  0x780b0: cbnz     w0, #0x780e4
  0x780b4: fcmp     d8, #0.0
  0x780b8: b.ls     #0x780e4
  0x780bc: fcmp     d12, d13
  0x780c0: b.lt     #0x780e4
  0x780c4: fmov     d0, d15
  0x780c8: fmov     d1, d14
  0x780cc: fmov     d2, d13
  0x780d0: fmov     d3, d12
  0x780d4: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x780d8: ldr      d1, [sp, #8]
  0x780dc: fsub     d0, d0, d1
  0x780e0: fsub     d11, d0, d8
  0x780e4: mov      x0, x19
  0x780e8: bl       #0xab994  ; objc: _objc_release
  0x780ec: fmov     d0, d10
  0x780f0: fmov     d1, d11
  0x780f4: fmov     d2, d9
  0x780f8: fmov     d3, d8
  0x780fc: ldp      x29, x30, [sp, #0x70]
  0x78100: ldp      x20, x19, [sp, #0x60]
  0x78104: ldp      x22, x21, [sp, #0x50]
  0x78108: ldp      d9, d8, [sp, #0x40]
  0x7810c: ldp      d11, d10, [sp, #0x30]
  0x78110: ldp      d13, d12, [sp, #0x20]
  0x78114: ldp      d15, d14, [sp, #0x10]
  0x78118: add      sp, sp, #0x80
  0x7811c: retab    

// == [class] registerComplicationContainerViewController:  types=@16@0:8  imp=0x78118 entry=0x78120
  0x78120: pacibsp  
  0x78124: stp      x20, x19, [sp, #-0x20]!
  0x78128: stp      x29, x30, [sp, #0x10]
  0x7812c: add      x29, sp, #0x10
  0x78130: mov      x0, x2
  0x78134: bl       #0xab9a4  ; objc: _objc_retain
  0x78138: mov      x19, x0
  0x7813c: adrp     x20, #0xfc000
  0x78140: ldr      x0, [x20, #0x120]
  0x78144: cbnz     x0, #0x78170
  0x78148: adrp     x8, #0xf8000
  0x7814c: ldr      x0, [x8, #0xcd0]  ; classref NSHashTable
  0x78150: bl       #0xb9320  ; objc: weakObjectsHashTable
  0x78154: mov      x29, x29
  0x78158: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7815c: ldr      x8, [x20, #0x120]
  0x78160: str      x0, [x20, #0x120]
  0x78164: mov      x0, x8
  0x78168: bl       #0xab994  ; objc: _objc_release
  0x7816c: ldr      x0, [x20, #0x120]
  0x78170: mov      x2, x19
  0x78174: bl       #0xac1c0  ; objc: addObject:
  0x78178: mov      x0, x19
  0x7817c: ldp      x29, x30, [sp, #0x10]
  0x78180: ldp      x20, x19, [sp], #0x20
  0x78184: autibsp  
  0x78188: eor      x16, x30, x30, lsl #1
  0x7818c: tbz      x16, #0x3e, #0x78194
  0x78190: brk      #0xc471
  0x78194: b        #0xab994  ; objc: _objc_release

// == [class] relayoutAnimated:  types=B16@0:8  imp=0x78190 entry=0x78198
  0x78198: pacibsp  
  0x7819c: stp      x29, x30, [sp, #-0x10]!
  0x781a0: mov      x29, sp
  0x781a4: cbz      w2, #0x781b0
  0x781a8: bl       #0xab3d4  ; objc: _UIAccessibilityIsReduceMotionEnabled
  0x781ac: cbz      w0, #0x781c8
  0x781b0: ldp      x29, x30, [sp], #0x10
  0x781b4: autibsp  
  0x781b8: eor      x16, x30, x30, lsl #1
  0x781bc: tbz      x16, #0x3e, #0x781c4
  0x781c0: brk      #0xc471
  0x781c4: b        #0x7820c
  0x781c8: adrp     x8, #0xf8000
  0x781cc: ldr      x0, [x8, #0xd80]  ; classref UIView
  0x781d0: adrp     x3, #0xdd000
  0x781d4: add      x3, x3, #0xcd8  ; classref __NSConcreteGlobalBlock
  0x781d8: adrp     x8, #0xc5000
  0x781dc: ldr      d0, [x8, #0xa30]
  0x781e0: movi     d1, #0000000000000000
  0x781e4: fmov     d2, #1.00000000
  0x781e8: movi     d3, #0000000000000000
  0x781ec: mov      w2, #6
  0x781f0: mov      x4, #0
  0x781f4: ldp      x29, x30, [sp], #0x10
  0x781f8: autibsp  
  0x781fc: eor      x16, x30, x30, lsl #1
  0x78200: tbz      x16, #0x3e, #0x78208
  0x78204: brk      #0xc471
  0x78208: b        #0xac520  ; objc: animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
