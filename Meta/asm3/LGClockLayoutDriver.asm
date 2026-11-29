// LGClockLayoutDriver : NSObject  instanceSize=24
//   +0x08 @"CADisplayLink"                   _displayLink
//   +0x10 d                                  _deadline

// == [inst] start  types=v16@0:8  imp=0x67108 entry=0x67110
  0x67110: pacibsp  
  0x67114: stp      d11, d10, [sp, #-0x50]!
  0x67118: stp      d9, d8, [sp, #0x10]
  0x6711c: stp      x22, x21, [sp, #0x20]
  0x67120: stp      x20, x19, [sp, #0x30]
  0x67124: stp      x29, x30, [sp, #0x40]
  0x67128: add      x29, sp, #0x40
  0x6712c: mov      x19, x0
  0x67130: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x67134: adrp     x8, #0xc5000
  0x67138: ldr      d1, [x8, #0x928]
  0x6713c: fadd     d0, d0, d1
  0x67140: mov      x0, x19
  0x67144: bl       #0xb3ec0  ; objc: setDeadline:
  0x67148: mov      x0, x19
  0x6714c: bl       #0xae480  ; objc: displayLink
  0x67150: mov      x29, x29
  0x67154: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67158: mov      x20, x0
  0x6715c: bl       #0xab994  ; objc: _objc_release
  0x67160: cbz      x20, #0x6717c
  0x67164: ldp      x29, x30, [sp, #0x40]
  0x67168: ldp      x20, x19, [sp, #0x30]
  0x6716c: ldp      x22, x21, [sp, #0x20]
  0x67170: ldp      d9, d8, [sp, #0x10]
  0x67174: ldp      d11, d10, [sp], #0x50
  0x67178: retab    
  0x6717c: adrp     x8, #0xf8000
  0x67180: ldr      x0, [x8, #0xe80]  ; classref CADisplayLink
  0x67184: adrp     x8, #0xf4000
  0x67188: ldr      x3, [x8, #0xff0]  ; sel "tick:"
  0x6718c: mov      x2, x19
  0x67190: bl       #0xae4a0  ; objc: displayLinkWithTarget:selector:
  0x67194: mov      x29, x29
  0x67198: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6719c: mov      x20, x0
  0x671a0: mov      x0, x19
  0x671a4: mov      x2, x20
  0x671a8: bl       #0xb40a0  ; objc: setDisplayLink:
  0x671ac: mov      x0, x20
  0x671b0: bl       #0xab994  ; objc: _objc_release
  0x671b4: adrp     x22, #0xf8000
  0x671b8: ldr      x0, [x22, #0xf40]  ; classref UIScreen
  0x671bc: bl       #0xb0f00  ; objc: mainScreen
  0x671c0: mov      x29, x29
  0x671c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x671c8: mov      x20, x0
  0x671cc: bl       #0xb1080  ; objc: maximumFramesPerSecond
  0x671d0: mov      x21, x0
  0x671d4: mov      x0, x20
  0x671d8: bl       #0xab994  ; objc: _objc_release
  0x671dc: ldr      x0, [x22, #0xf40]
  0x671e0: bl       #0xb0f00  ; objc: mainScreen
  0x671e4: mov      x29, x29
  0x671e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x671ec: mov      x20, x0
  0x671f0: bl       #0xb1080  ; objc: maximumFramesPerSecond
  0x671f4: mov      x1, x0
  0x671f8: adrp     x0, #0xe3000
  0x671fc: add      x0, x0, #0xf28  ; CFSTR "Clock.FPS"
  0x67200: bl       #0xa94ec  ; -> _LG_prefInteger
  0x67204: mov      x22, x0
  0x67208: mov      x0, x20
  0x6720c: bl       #0xab994  ; objc: _objc_release
  0x67210: cmp      x22, #1
  0x67214: csinc    x8, x22, xzr, gt
  0x67218: cmp      x21, x8
  0x6721c: csel     x20, x21, x8, lt
  0x67220: mov      x0, x19
  0x67224: bl       #0xae480  ; objc: displayLink
  0x67228: mov      x29, x29
  0x6722c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67230: mov      x21, x0
  0x67234: mov      x2, x20
  0x67238: bl       #0xb5c80  ; objc: setPreferredFramesPerSecond:
  0x6723c: mov      x0, x21
  0x67240: bl       #0xab994  ; objc: _objc_release
  0x67244: mov      w0, #2
  0x67248: mov      w1, #0xf
  0x6724c: mov      w2, #0
  0x67250: mov      w3, #0
  0x67254: bl       #0xaa30c
  0x67258: cbz      w0, #0x672a4
  0x6725c: scvtf    s0, x20
  0x67260: fmov     s1, s0
  0x67264: fmov     s2, s0
  0x67268: bl       #0xaaca4  ; objc: _CAFrameRateRangeMake
  0x6726c: fmov     s8, s0
  0x67270: fmov     s9, s1
  0x67274: fmov     s10, s2
  0x67278: mov      x0, x19
  0x6727c: bl       #0xae480  ; objc: displayLink
  0x67280: mov      x29, x29
  0x67284: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67288: mov      x20, x0
  0x6728c: fmov     s0, s8
  0x67290: fmov     s1, s9
  0x67294: fmov     s2, s10
  0x67298: bl       #0xb5c60  ; objc: setPreferredFrameRateRange:
  0x6729c: mov      x0, x20
  0x672a0: bl       #0xab994  ; objc: _objc_release
  0x672a4: mov      x0, x19
  0x672a8: bl       #0xae480  ; objc: displayLink
  0x672ac: mov      x29, x29
  0x672b0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x672b4: mov      x19, x0
  0x672b8: adrp     x8, #0xf8000
  0x672bc: ldr      x0, [x8, #0xe88]  ; classref NSRunLoop
  0x672c0: bl       #0xb0ee0  ; objc: mainRunLoop
  0x672c4: mov      x29, x29
  0x672c8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x672cc: mov      x20, x0
  0x672d0: adrp     x8, #0xdc000
  0x672d4: ldr      x8, [x8, #0x7d8]  ; classref _NSRunLoopCommonModes
  0x672d8: ldr      x3, [x8]
  0x672dc: mov      x0, x19
  0x672e0: mov      x2, x20
  0x672e4: bl       #0xac300  ; objc: addToRunLoop:forMode:
  0x672e8: mov      x0, x20
  0x672ec: bl       #0xab994  ; objc: _objc_release
  0x672f0: mov      x0, x19
  0x672f4: ldp      x29, x30, [sp, #0x40]
  0x672f8: ldp      x20, x19, [sp, #0x30]
  0x672fc: ldp      x22, x21, [sp, #0x20]
  0x67300: ldp      d9, d8, [sp, #0x10]
  0x67304: ldp      d11, d10, [sp], #0x50
  0x67308: autibsp  
  0x6730c: eor      x16, x30, x30, lsl #1
  0x67310: tbz      x16, #0x3e, #0x67318
  0x67314: brk      #0xc471
  0x67318: b        #0xab994  ; objc: _objc_release

// == [inst] tick:  types=@16@0:8  imp=0x67314 entry=0x6731c
  0x6731c: pacibsp  
  0x67320: stp      d9, d8, [sp, #-0x70]!
  0x67324: stp      x28, x27, [sp, #0x10]
  0x67328: stp      x26, x25, [sp, #0x20]
  0x6732c: stp      x24, x23, [sp, #0x30]
  0x67330: stp      x22, x21, [sp, #0x40]
  0x67334: stp      x20, x19, [sp, #0x50]
  0x67338: stp      x29, x30, [sp, #0x60]
  0x6733c: add      x29, sp, #0x60
  0x67340: sub      sp, sp, #0x1b0
  0x67344: str      x0, [sp, #0x10]
  0x67348: adrp     x8, #0xdc000
  0x6734c: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x67350: ldr      x8, [x8]
  0x67354: stur     x8, [x29, #-0x70]
  0x67358: mov      x0, x2
  0x6735c: bl       #0xab9a4  ; objc: _objc_retain
  0x67360: mov      x21, x0
  0x67364: adrp     x8, #0xf8000
  0x67368: ldr      x0, [x8, #0xf68]  ; classref NSMutableSet
  0x6736c: bl       #0xb3120  ; objc: set
  0x67370: mov      x29, x29
  0x67374: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67378: mov      x20, x0
  0x6737c: movi     v0.2d, #0000000000000000
  0x67380: stp      q0, q0, [sp, #0x60]
  0x67384: stp      q0, q0, [sp, #0x80]
  0x67388: bl       #0x676bc
  0x6738c: mov      x29, x29
  0x67390: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67394: mov      x23, x0
  0x67398: bl       #0xac400  ; objc: allObjects
  0x6739c: mov      x29, x29
  0x673a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x673a4: mov      x22, x0
  0x673a8: mov      x0, x23
  0x673ac: bl       #0xab994  ; objc: _objc_release
  0x673b0: add      x2, sp, #0x60
  0x673b4: sub      x3, x29, #0xf0
  0x673b8: mov      x0, x22
  0x673bc: mov      w4, #0x10
  0x673c0: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x673c4: cbz      x0, #0x674bc
  0x673c8: mov      x23, x0
  0x673cc: mov      w28, #0
  0x673d0: ldr      x8, [sp, #0x70]
  0x673d4: ldr      x26, [x8]
  0x673d8: mov      x19, #0
  0x673dc: ldr      x8, [sp, #0x70]
  0x673e0: ldr      x8, [x8]
  0x673e4: cmp      x8, x26
  0x673e8: b.eq     #0x673f4
  0x673ec: mov      x0, x22
  0x673f0: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x673f4: ldr      x8, [sp, #0x68]
  0x673f8: ldr      x0, [x8, x19, lsl #3]
  0x673fc: bl       #0x67700
  0x67400: mov      x29, x29
  0x67404: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67408: mov      x24, x0
  0x6740c: cbz      x0, #0x67488
  0x67410: mov      x0, x20
  0x67414: mov      x2, x24
  0x67418: bl       #0xad8a0  ; objc: containsObject:
  0x6741c: tbnz     w0, #0, #0x67488
  0x67420: mov      x0, x20
  0x67424: mov      x2, x24
  0x67428: bl       #0xac1c0  ; objc: addObject:
  0x6742c: mov      x0, x24
  0x67430: bl       #0x677b8
  0x67434: mov      x29, x29
  0x67438: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6743c: mov      x25, x0
  0x67440: bl       #0xad340  ; objc: clockAnimating
  0x67444: tbnz     w0, #0, #0x67454
  0x67448: mov      x0, x25
  0x6744c: bl       #0xb9440  ; objc: widgetAnimating
  0x67450: cbz      w0, #0x67480
  0x67454: mov      x0, x24
  0x67458: bl       #0x62ebc
  0x6745c: mov      x0, x25
  0x67460: bl       #0xad340  ; objc: clockAnimating
  0x67464: tbz      w0, #0, #0x67470
  0x67468: mov      w0, #1
  0x6746c: b        #0x67478
  0x67470: mov      x0, x25
  0x67474: bl       #0xb9440  ; objc: widgetAnimating
  0x67478: and      w8, w28, #1
  0x6747c: orr      w28, w0, w8
  0x67480: mov      x0, x25
  0x67484: bl       #0xab994  ; objc: _objc_release
  0x67488: mov      x0, x24
  0x6748c: bl       #0xab994  ; objc: _objc_release
  0x67490: add      x19, x19, #1
  0x67494: cmp      x23, x19
  0x67498: b.ne     #0x673dc
  0x6749c: add      x2, sp, #0x60
  0x674a0: sub      x3, x29, #0xf0
  0x674a4: mov      x0, x22
  0x674a8: mov      w4, #0x10
  0x674ac: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x674b0: mov      x23, x0
  0x674b4: cbnz     x0, #0x673d8
  0x674b8: b        #0x674c0
  0x674bc: mov      w28, #0
  0x674c0: str      x20, [sp, #0x18]
  0x674c4: mov      x0, x22
  0x674c8: bl       #0xab994  ; objc: _objc_release
  0x674cc: movi     v0.2d, #0000000000000000
  0x674d0: stp      q0, q0, [sp, #0x40]
  0x674d4: stp      q0, q0, [sp, #0x20]
  0x674d8: bl       #0x676bc
  0x674dc: mov      x29, x29
  0x674e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x674e4: mov      x23, x0
  0x674e8: bl       #0xac400  ; objc: allObjects
  0x674ec: mov      x29, x29
  0x674f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x674f4: mov      x22, x0
  0x674f8: mov      x0, x23
  0x674fc: bl       #0xab994  ; objc: _objc_release
  0x67500: add      x2, sp, #0x20
  0x67504: add      x3, sp, #0xa0
  0x67508: mov      x0, x22
  0x6750c: mov      w4, #0x10
  0x67510: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x67514: cbz      x0, #0x67630
  0x67518: mov      x23, x0
  0x6751c: str      x21, [sp, #8]
  0x67520: mov      w20, #0
  0x67524: ldr      x8, [sp, #0x30]
  0x67528: ldr      x19, [x8]
  0x6752c: mov      x21, #0
  0x67530: ldr      x8, [sp, #0x30]
  0x67534: ldr      x8, [x8]
  0x67538: cmp      x8, x19
  0x6753c: b.eq     #0x67548
  0x67540: mov      x0, x22
  0x67544: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x67548: ldr      x8, [sp, #0x28]
  0x6754c: ldr      x24, [x8, x21, lsl #3]
  0x67550: mov      x0, x24
  0x67554: bl       #0xb9660  ; objc: window
  0x67558: mov      x29, x29
  0x6755c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67560: cbz      x0, #0x675d0
  0x67564: mov      x25, x0
  0x67568: mov      x0, x24
  0x6756c: bl       #0xb9660  ; objc: window
  0x67570: mov      x29, x29
  0x67574: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67578: mov      x26, x0
  0x6757c: bl       #0xb0240  ; objc: isHidden
  0x67580: mov      x27, x0
  0x67584: mov      x0, x26
  0x67588: bl       #0xab994  ; objc: _objc_release
  0x6758c: mov      x0, x25
  0x67590: bl       #0xab994  ; objc: _objc_release
  0x67594: tbnz     w27, #0, #0x675d0
  0x67598: mov      x0, x24
  0x6759c: bl       #0x67c5c
  0x675a0: adrp     x8, #0xfb000
  0x675a4: ldr      x1, [x8, #0x190]
  0x675a8: mov      x0, x24
  0x675ac: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x675b0: mov      x29, x29
  0x675b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x675b8: mov      x24, x0
  0x675bc: bl       #0xac540  ; objc: animating
  0x675c0: orr      w28, w28, w0
  0x675c4: mov      x0, x24
  0x675c8: bl       #0xab994  ; objc: _objc_release
  0x675cc: mov      w20, #1
  0x675d0: add      x21, x21, #1
  0x675d4: cmp      x23, x21
  0x675d8: b.ne     #0x67530
  0x675dc: add      x2, sp, #0x20
  0x675e0: add      x3, sp, #0xa0
  0x675e4: mov      x0, x22
  0x675e8: mov      w4, #0x10
  0x675ec: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x675f0: mov      x23, x0
  0x675f4: cbnz     x0, #0x6752c
  0x675f8: mov      x0, x22
  0x675fc: bl       #0xab994  ; objc: _objc_release
  0x67600: bl       #0x6c408
  0x67604: ldr      x21, [sp, #8]
  0x67608: tbz      w20, #0, #0x6763c
  0x6760c: tbnz     w28, #0, #0x6766c
  0x67610: mov      x0, x21
  0x67614: bl       #0xb8640  ; objc: timestamp
  0x67618: fmov     d8, d0
  0x6761c: ldr      x0, [sp, #0x10]
  0x67620: bl       #0xae160  ; objc: deadline
  0x67624: fcmp     d8, d0
  0x67628: b.ge     #0x6763c
  0x6762c: b        #0x6766c
  0x67630: mov      x0, x22
  0x67634: bl       #0xab994  ; objc: _objc_release
  0x67638: bl       #0x6c408
  0x6763c: ldr      x19, [sp, #0x10]
  0x67640: mov      x0, x19
  0x67644: bl       #0xae480  ; objc: displayLink
  0x67648: mov      x29, x29
  0x6764c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x67650: mov      x22, x0
  0x67654: bl       #0xaff60  ; objc: invalidate
  0x67658: mov      x0, x22
  0x6765c: bl       #0xab994  ; objc: _objc_release
  0x67660: mov      x0, x19
  0x67664: mov      x2, #0
  0x67668: bl       #0xb40a0  ; objc: setDisplayLink:
  0x6766c: ldr      x0, [sp, #0x18]
  0x67670: bl       #0xab994  ; objc: _objc_release
  0x67674: mov      x0, x21
  0x67678: bl       #0xab994  ; objc: _objc_release
  0x6767c: ldur     x8, [x29, #-0x70]
  0x67680: adrp     x9, #0xdc000
  0x67684: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x67688: ldr      x9, [x9]
  0x6768c: cmp      x9, x8
  0x67690: b.ne     #0x676b8
  0x67694: add      sp, sp, #0x1b0
  0x67698: ldp      x29, x30, [sp, #0x60]
  0x6769c: ldp      x20, x19, [sp, #0x50]
  0x676a0: ldp      x22, x21, [sp, #0x40]
  0x676a4: ldp      x24, x23, [sp, #0x30]
  0x676a8: ldp      x26, x25, [sp, #0x20]
  0x676ac: ldp      x28, x27, [sp, #0x10]
  0x676b0: ldp      d9, d8, [sp], #0x70
  0x676b4: retab    
  0x676b8: bl       #0xab484  ; objc: ___stack_chk_fail
  0x676bc: adrp     x8, #0xfc000
  0x676c0: ldr      x8, [x8, #0x448]
  0x676c4: cmn      x8, #1
  0x676c8: b.ne     #0x676e4
  0x676cc: adrp     x8, #0xfc000
  0x676d0: ldr      x0, [x8, #0x440]
  0x676d4: eor      x16, x30, x30, lsl #1
  0x676d8: tbz      x16, #0x3e, #0x676e0
  0x676dc: brk      #0xc471
  0x676e0: b        #0xab9c4  ; objc: _objc_retainAutoreleaseReturnValue

// == [inst] displayLink  types=@16@0:8  imp=0x6c484 entry=0x6c48c
  0x6c48c: ldr      x0, [x0, #8]
  0x6c490: ret      
  0x6c494: mov      x1, x2
  0x6c498: add      x0, x0, #8
  0x6c49c: b        #0xaba14  ; objc: _objc_storeStrong
  0x6c4a0: ldr      d0, [x0, #0x10]
  0x6c4a4: ret      
  0x6c4a8: str      d0, [x0, #0x10]
  0x6c4ac: ret      
  0x6c4b0: add      x0, x0, #8
  0x6c4b4: mov      x1, #0
  0x6c4b8: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setDisplayLink:  types=v24@0:8@16  imp=0x6c48c entry=0x6c494
  0x6c494: mov      x1, x2
  0x6c498: add      x0, x0, #8
  0x6c49c: b        #0xaba14  ; objc: _objc_storeStrong
  0x6c4a0: ldr      d0, [x0, #0x10]
  0x6c4a4: ret      
  0x6c4a8: str      d0, [x0, #0x10]
  0x6c4ac: ret      
  0x6c4b0: add      x0, x0, #8
  0x6c4b4: mov      x1, #0
  0x6c4b8: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] deadline  types=d16@0:8  imp=0x6c498 entry=0x6c4a0
  0x6c4a0: ldr      d0, [x0, #0x10]
  0x6c4a4: ret      
  0x6c4a8: str      d0, [x0, #0x10]
  0x6c4ac: ret      
  0x6c4b0: add      x0, x0, #8
  0x6c4b4: mov      x1, #0
  0x6c4b8: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setDeadline:  types=d16@0:8  imp=0x6c4a0 entry=0x6c4a8
  0x6c4a8: str      d0, [x0, #0x10]
  0x6c4ac: ret      
  0x6c4b0: add      x0, x0, #8
  0x6c4b4: mov      x1, #0
  0x6c4b8: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x6c4a8 entry=0x6c4b0
  0x6c4b0: add      x0, x0, #8
  0x6c4b4: mov      x1, #0
  0x6c4b8: b        #0xaba14  ; objc: _objc_storeStrong
