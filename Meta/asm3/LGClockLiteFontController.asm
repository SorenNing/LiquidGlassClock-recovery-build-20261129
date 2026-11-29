// LGClockLiteFontController : UIViewController  instanceSize=32
//   +0x08 @"LGClockLiteState"                _state
//   +0x10 @"LGClockFontPanel"                _panel
//   +0x18 @"UILabel"                         _footer

// == [inst] viewDidLoad  types=v16@0:8  imp=0x6f1cc entry=0x6f1d4
  0x6f1d4: pacibsp  
  0x6f1d8: sub      sp, sp, #0x40
  0x6f1dc: stp      x22, x21, [sp, #0x10]
  0x6f1e0: stp      x20, x19, [sp, #0x20]
  0x6f1e4: stp      x29, x30, [sp, #0x30]
  0x6f1e8: add      x29, sp, #0x30
  0x6f1ec: mov      x19, x0
  0x6f1f0: adrp     x8, #0xf9000
  0x6f1f4: ldr      x8, [x8, #0x1e8]  ; sel "h�"
  0x6f1f8: stp      x0, x8, [sp]
  0x6f1fc: adrp     x8, #0xf4000
  0x6f200: ldr      x1, [x8, #0xf88]  ; sel "viewDidLoad"
  0x6f204: mov      x0, sp
  0x6f208: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x6f20c: mov      x0, x19
  0x6f210: mov      w2, #2
  0x6f214: bl       #0xb5aa0  ; objc: setOverrideUserInterfaceStyle:
  0x6f218: adrp     x8, #0xf8000
  0x6f21c: ldr      x0, [x8, #0xdd0]  ; classref UIVisualEffectView
  0x6f220: bl       #0xab834  ; objc: _objc_alloc
  0x6f224: mov      x20, x0
  0x6f228: adrp     x8, #0xf9000
  0x6f22c: ldr      x0, [x8, #0x10]  ; classref UIBlurEffect
  0x6f230: mov      w2, #0x11
  0x6f234: bl       #0xae7c0  ; objc: effectWithStyle:
  0x6f238: mov      x29, x29
  0x6f23c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f240: mov      x21, x0
  0x6f244: mov      x0, x20
  0x6f248: mov      x2, x21
  0x6f24c: bl       #0xafb00  ; objc: initWithEffect:
  0x6f250: mov      x20, x0
  0x6f254: mov      x0, x21
  0x6f258: bl       #0xab994  ; objc: _objc_release
  0x6f25c: mov      x0, x19
  0x6f260: bl       #0xb9240  ; objc: view
  0x6f264: mov      x29, x29
  0x6f268: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f26c: mov      x21, x0
  0x6f270: bl       #0xacf00  ; objc: bounds
  0x6f274: mov      x0, x20
  0x6f278: bl       #0xb4580  ; objc: setFrame:
  0x6f27c: mov      x0, x21
  0x6f280: bl       #0xab994  ; objc: _objc_release
  0x6f284: mov      x0, x20
  0x6f288: mov      w2, #0x12
  0x6f28c: bl       #0xb3440  ; objc: setAutoresizingMask:
  0x6f290: mov      x0, x19
  0x6f294: bl       #0xb9240  ; objc: view
  0x6f298: mov      x29, x29
  0x6f29c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f2a0: mov      x21, x0
  0x6f2a4: mov      x2, x20
  0x6f2a8: bl       #0xac280  ; objc: addSubview:
  0x6f2ac: mov      x0, x21
  0x6f2b0: bl       #0xab994  ; objc: _objc_release
  0x6f2b4: adrp     x8, #0xf9000
  0x6f2b8: ldr      x0, [x8, #0x18]  ; classref LGClockFontPanel
  0x6f2bc: bl       #0xab834  ; objc: _objc_alloc
  0x6f2c0: mov      x21, x0
  0x6f2c4: mov      x0, x19
  0x6f2c8: bl       #0xb7b00  ; objc: state
  0x6f2cc: mov      x29, x29
  0x6f2d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f2d4: mov      x22, x0
  0x6f2d8: mov      x0, x21
  0x6f2dc: mov      x2, x19
  0x6f2e0: mov      x3, x22
  0x6f2e4: bl       #0xafc80  ; objc: initWithPicker:state:
  0x6f2e8: mov      x21, x0
  0x6f2ec: mov      x0, x19
  0x6f2f0: mov      x2, x21
  0x6f2f4: bl       #0xb5ae0  ; objc: setPanel:
  0x6f2f8: mov      x0, x21
  0x6f2fc: bl       #0xab994  ; objc: _objc_release
  0x6f300: mov      x0, x22
  0x6f304: bl       #0xab994  ; objc: _objc_release
  0x6f308: mov      x0, x19
  0x6f30c: bl       #0xb1cc0  ; objc: panel
  0x6f310: mov      x29, x29
  0x6f314: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f318: mov      x21, x0
  0x6f31c: bl       #0xb1280  ; objc: mode
  0x6f320: mov      x29, x29
  0x6f324: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f328: mov      x22, x0
  0x6f32c: mov      w2, #1
  0x6f330: bl       #0xb4940  ; objc: setHidden:
  0x6f334: mov      x0, x22
  0x6f338: bl       #0xab994  ; objc: _objc_release
  0x6f33c: mov      x0, x21
  0x6f340: bl       #0xab994  ; objc: _objc_release
  0x6f344: fmov     d0, #17.00000000
  0x6f348: movi     d1, #0000000000000000
  0x6f34c: movi     d2, #0000000000000000
  0x6f350: movi     d3, #0000000000000000
  0x6f354: mov      x0, x19
  0x6f358: bl       #0xb3220  ; objc: setAdditionalSafeAreaInsets:
  0x6f35c: adrp     x8, #0xf8000
  0x6f360: ldr      x0, [x8, #0xd88]  ; classref UILabel
  0x6f364: bl       #0xab974  ; objc: _objc_opt_new
  0x6f368: mov      x21, x0
  0x6f36c: mov      x0, x19
  0x6f370: mov      x2, x21
  0x6f374: bl       #0xb4540  ; objc: setFooter:
  0x6f378: mov      x0, x21
  0x6f37c: bl       #0xab994  ; objc: _objc_release
  0x6f380: adrp     x8, #0xf8000
  0x6f384: ldr      x0, [x8, #0xda8]  ; classref UIFont
  0x6f388: adrp     x8, #0xdc000
  0x6f38c: ldr      x8, [x8, #0x848]  ; classref _UIFontWeightRegular
  0x6f390: ldr      d1, [x8]
  0x6f394: fmov     d0, #13.00000000
  0x6f398: bl       #0xb8180  ; objc: systemFontOfSize:weight:
  0x6f39c: mov      x29, x29
  0x6f3a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f3a4: mov      x21, x0
  0x6f3a8: mov      x0, x19
  0x6f3ac: bl       #0xaeea0  ; objc: footer
  0x6f3b0: mov      x29, x29
  0x6f3b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f3b8: mov      x22, x0
  0x6f3bc: mov      x2, x21
  0x6f3c0: bl       #0xb4520  ; objc: setFont:
  0x6f3c4: mov      x0, x22
  0x6f3c8: bl       #0xab994  ; objc: _objc_release
  0x6f3cc: mov      x0, x21
  0x6f3d0: bl       #0xab994  ; objc: _objc_release
  0x6f3d4: adrp     x8, #0xf8000
  0x6f3d8: ldr      x0, [x8, #0xd00]  ; classref UIColor
  0x6f3dc: bl       #0xb2f40  ; objc: secondaryLabelColor
  0x6f3e0: mov      x29, x29
  0x6f3e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f3e8: mov      x21, x0
  0x6f3ec: mov      x0, x19
  0x6f3f0: bl       #0xaeea0  ; objc: footer
  0x6f3f4: mov      x29, x29
  0x6f3f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f3fc: mov      x22, x0
  0x6f400: mov      x2, x21
  0x6f404: bl       #0xb6ca0  ; objc: setTextColor:
  0x6f408: mov      x0, x22
  0x6f40c: bl       #0xab994  ; objc: _objc_release
  0x6f410: mov      x0, x21
  0x6f414: bl       #0xab994  ; objc: _objc_release
  0x6f418: mov      x0, x19
  0x6f41c: bl       #0xaeea0  ; objc: footer
  0x6f420: mov      x29, x29
  0x6f424: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f428: mov      x21, x0
  0x6f42c: mov      x2, #0
  0x6f430: bl       #0xb5680  ; objc: setNumberOfLines:
  0x6f434: mov      x0, x21
  0x6f438: bl       #0xab994  ; objc: _objc_release
  0x6f43c: adrp     x0, #0xe4000
  0x6f440: add      x0, x0, #0x1e8  ; CFSTR "prefs.clock_editor.color_footer"
  0x6f444: bl       #0x6ede4  ; -> _LGLocalized
  0x6f448: mov      x29, x29
  0x6f44c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f450: mov      x21, x0
  0x6f454: mov      x0, x19
  0x6f458: bl       #0xaeea0  ; objc: footer
  0x6f45c: mov      x29, x29
  0x6f460: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f464: mov      x22, x0
  0x6f468: mov      x2, x21
  0x6f46c: bl       #0xb6c60  ; objc: setText:
  0x6f470: mov      x0, x22
  0x6f474: bl       #0xab994  ; objc: _objc_release
  0x6f478: mov      x0, x21
  0x6f47c: bl       #0xab994  ; objc: _objc_release
  0x6f480: mov      x0, x19
  0x6f484: bl       #0xb9240  ; objc: view
  0x6f488: mov      x29, x29
  0x6f48c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f490: mov      x21, x0
  0x6f494: mov      x0, x19
  0x6f498: bl       #0xaeea0  ; objc: footer
  0x6f49c: mov      x29, x29
  0x6f4a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f4a4: mov      x19, x0
  0x6f4a8: mov      x0, x21
  0x6f4ac: mov      x2, x19
  0x6f4b0: bl       #0xac280  ; objc: addSubview:
  0x6f4b4: mov      x0, x19
  0x6f4b8: bl       #0xab994  ; objc: _objc_release
  0x6f4bc: mov      x0, x21
  0x6f4c0: bl       #0xab994  ; objc: _objc_release
  0x6f4c4: mov      x0, x20
  0x6f4c8: bl       #0xab994  ; objc: _objc_release
  0x6f4cc: ldp      x29, x30, [sp, #0x30]
  0x6f4d0: ldp      x20, x19, [sp, #0x20]
  0x6f4d4: ldp      x22, x21, [sp, #0x10]
  0x6f4d8: add      sp, sp, #0x40
  0x6f4dc: retab    

// == [inst] viewDidLayoutSubviews  types=v16@0:8  imp=0x6f4d8 entry=0x6f4e0
  0x6f4e0: pacibsp  
  0x6f4e4: sub      sp, sp, #0x80
  0x6f4e8: stp      d11, d10, [sp, #0x10]
  0x6f4ec: stp      d9, d8, [sp, #0x20]
  0x6f4f0: stp      x26, x25, [sp, #0x30]
  0x6f4f4: stp      x24, x23, [sp, #0x40]
  0x6f4f8: stp      x22, x21, [sp, #0x50]
  0x6f4fc: stp      x20, x19, [sp, #0x60]
  0x6f500: stp      x29, x30, [sp, #0x70]
  0x6f504: add      x29, sp, #0x70
  0x6f508: mov      x19, x0
  0x6f50c: adrp     x8, #0xf9000
  0x6f510: ldr      x8, [x8, #0x1e8]  ; sel "h�"
  0x6f514: stp      x0, x8, [sp]
  0x6f518: adrp     x8, #0xf4000
  0x6f51c: ldr      x1, [x8, #0xe38]  ; sel "viewDidLayoutSubviews"
  0x6f520: mov      x0, sp
  0x6f524: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x6f528: mov      x0, x19
  0x6f52c: bl       #0xb1cc0  ; objc: panel
  0x6f530: mov      x29, x29
  0x6f534: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f538: mov      x20, x0
  0x6f53c: bl       #0xb06a0  ; objc: layout
  0x6f540: mov      x0, x20
  0x6f544: bl       #0xab994  ; objc: _objc_release
  0x6f548: mov      x0, x19
  0x6f54c: bl       #0xb1cc0  ; objc: panel
  0x6f550: mov      x29, x29
  0x6f554: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f558: mov      x20, x0
  0x6f55c: bl       #0xb93c0  ; objc: weightPanel
  0x6f560: mov      x29, x29
  0x6f564: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f568: mov      x21, x0
  0x6f56c: bl       #0xaef60  ; objc: frame
  0x6f570: bl       #0xab184  ; objc: _CGRectGetWidth
  0x6f574: fmov     d1, #-28.00000000
  0x6f578: fadd     d8, d0, d1
  0x6f57c: mov      x0, x21
  0x6f580: bl       #0xab994  ; objc: _objc_release
  0x6f584: mov      x0, x20
  0x6f588: bl       #0xab994  ; objc: _objc_release
  0x6f58c: mov      x0, x19
  0x6f590: bl       #0xb1cc0  ; objc: panel
  0x6f594: mov      x29, x29
  0x6f598: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f59c: mov      x20, x0
  0x6f5a0: bl       #0xb93c0  ; objc: weightPanel
  0x6f5a4: mov      x29, x29
  0x6f5a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f5ac: mov      x21, x0
  0x6f5b0: bl       #0xaef60  ; objc: frame
  0x6f5b4: bl       #0xab164  ; objc: _CGRectGetMinX
  0x6f5b8: fmov     d1, #14.00000000
  0x6f5bc: fadd     d9, d0, d1
  0x6f5c0: mov      x0, x19
  0x6f5c4: bl       #0xb1cc0  ; objc: panel
  0x6f5c8: mov      x29, x29
  0x6f5cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f5d0: mov      x22, x0
  0x6f5d4: bl       #0xb93c0  ; objc: weightPanel
  0x6f5d8: mov      x29, x29
  0x6f5dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f5e0: mov      x23, x0
  0x6f5e4: bl       #0xaef60  ; objc: frame
  0x6f5e8: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x6f5ec: fmov     d1, #8.00000000
  0x6f5f0: fadd     d10, d0, d1
  0x6f5f4: mov      x0, x19
  0x6f5f8: bl       #0xaeea0  ; objc: footer
  0x6f5fc: mov      x29, x29
  0x6f600: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f604: mov      x24, x0
  0x6f608: bl       #0xb8500  ; objc: text
  0x6f60c: mov      x29, x29
  0x6f610: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f614: mov      x25, x0
  0x6f618: fmov     d0, d8
  0x6f61c: bl       #0x6f6a8
  0x6f620: fmov     d11, d0
  0x6f624: mov      x0, x19
  0x6f628: bl       #0xaeea0  ; objc: footer
  0x6f62c: mov      x29, x29
  0x6f630: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f634: mov      x19, x0
  0x6f638: fmov     d0, d9
  0x6f63c: fmov     d1, d10
  0x6f640: fmov     d2, d8
  0x6f644: fmov     d3, d11
  0x6f648: bl       #0xb4580  ; objc: setFrame:
  0x6f64c: mov      x0, x19
  0x6f650: bl       #0xab994  ; objc: _objc_release
  0x6f654: mov      x0, x25
  0x6f658: bl       #0xab994  ; objc: _objc_release
  0x6f65c: mov      x0, x24
  0x6f660: bl       #0xab994  ; objc: _objc_release
  0x6f664: mov      x0, x23
  0x6f668: bl       #0xab994  ; objc: _objc_release
  0x6f66c: mov      x0, x22
  0x6f670: bl       #0xab994  ; objc: _objc_release
  0x6f674: mov      x0, x21
  0x6f678: bl       #0xab994  ; objc: _objc_release
  0x6f67c: mov      x0, x20
  0x6f680: bl       #0xab994  ; objc: _objc_release
  0x6f684: ldp      x29, x30, [sp, #0x70]
  0x6f688: ldp      x20, x19, [sp, #0x60]
  0x6f68c: ldp      x22, x21, [sp, #0x50]
  0x6f690: ldp      x24, x23, [sp, #0x40]
  0x6f694: ldp      x26, x25, [sp, #0x30]
  0x6f698: ldp      d9, d8, [sp, #0x20]
  0x6f69c: ldp      d11, d10, [sp, #0x10]
  0x6f6a0: add      sp, sp, #0x80
  0x6f6a4: retab    

// == [inst] state  types=@16@0:8  imp=0x6f7b4 entry=0x6f7bc
  0x6f7bc: adrp     x8, #0xf9000
  0x6f7c0: ldrsw    x8, [x8, #0x654]
  0x6f7c4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f7c8: ret      
  0x6f7cc: mov      x1, x2
  0x6f7d0: adrp     x8, #0xf9000
  0x6f7d4: ldrsw    x8, [x8, #0x654]
  0x6f7d8: add      x0, x0, x8
  0x6f7dc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6f7e0: adrp     x8, #0xf9000
  0x6f7e4: ldrsw    x8, [x8, #0x658]
  0x6f7e8: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f7ec: ret      
  0x6f7f0: mov      x1, x2
  0x6f7f4: adrp     x8, #0xf9000
  0x6f7f8: ldrsw    x8, [x8, #0x658]
  0x6f7fc: add      x0, x0, x8
  0x6f800: b        #0xaba14  ; objc: _objc_storeStrong
  0x6f804: adrp     x8, #0xf9000
  0x6f808: ldrsw    x8, [x8, #0x65c]
  0x6f80c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f810: ret      
  0x6f814: mov      x1, x2
  0x6f818: adrp     x8, #0xf9000
  0x6f81c: ldrsw    x8, [x8, #0x65c]
  0x6f820: add      x0, x0, x8
  0x6f824: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setState:  types=@16@0:8  imp=0x6f7c4 entry=0x6f7cc
  0x6f7cc: mov      x1, x2
  0x6f7d0: adrp     x8, #0xf9000
  0x6f7d4: ldrsw    x8, [x8, #0x654]
  0x6f7d8: add      x0, x0, x8
  0x6f7dc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6f7e0: adrp     x8, #0xf9000
  0x6f7e4: ldrsw    x8, [x8, #0x658]
  0x6f7e8: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f7ec: ret      
  0x6f7f0: mov      x1, x2
  0x6f7f4: adrp     x8, #0xf9000
  0x6f7f8: ldrsw    x8, [x8, #0x658]
  0x6f7fc: add      x0, x0, x8
  0x6f800: b        #0xaba14  ; objc: _objc_storeStrong
  0x6f804: adrp     x8, #0xf9000
  0x6f808: ldrsw    x8, [x8, #0x65c]
  0x6f80c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f810: ret      
  0x6f814: mov      x1, x2
  0x6f818: adrp     x8, #0xf9000
  0x6f81c: ldrsw    x8, [x8, #0x65c]
  0x6f820: add      x0, x0, x8
  0x6f824: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] panel  types=@16@0:8  imp=0x6f7d8 entry=0x6f7e0
  0x6f7e0: adrp     x8, #0xf9000
  0x6f7e4: ldrsw    x8, [x8, #0x658]
  0x6f7e8: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f7ec: ret      
  0x6f7f0: mov      x1, x2
  0x6f7f4: adrp     x8, #0xf9000
  0x6f7f8: ldrsw    x8, [x8, #0x658]
  0x6f7fc: add      x0, x0, x8
  0x6f800: b        #0xaba14  ; objc: _objc_storeStrong
  0x6f804: adrp     x8, #0xf9000
  0x6f808: ldrsw    x8, [x8, #0x65c]
  0x6f80c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f810: ret      
  0x6f814: mov      x1, x2
  0x6f818: adrp     x8, #0xf9000
  0x6f81c: ldrsw    x8, [x8, #0x65c]
  0x6f820: add      x0, x0, x8
  0x6f824: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setPanel:  types=@16@0:8  imp=0x6f7e8 entry=0x6f7f0
  0x6f7f0: mov      x1, x2
  0x6f7f4: adrp     x8, #0xf9000
  0x6f7f8: ldrsw    x8, [x8, #0x658]
  0x6f7fc: add      x0, x0, x8
  0x6f800: b        #0xaba14  ; objc: _objc_storeStrong
  0x6f804: adrp     x8, #0xf9000
  0x6f808: ldrsw    x8, [x8, #0x65c]
  0x6f80c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f810: ret      
  0x6f814: mov      x1, x2
  0x6f818: adrp     x8, #0xf9000
  0x6f81c: ldrsw    x8, [x8, #0x65c]
  0x6f820: add      x0, x0, x8
  0x6f824: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] footer  types=@16@0:8  imp=0x6f7fc entry=0x6f804
  0x6f804: adrp     x8, #0xf9000
  0x6f808: ldrsw    x8, [x8, #0x65c]
  0x6f80c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6f810: ret      
  0x6f814: mov      x1, x2
  0x6f818: adrp     x8, #0xf9000
  0x6f81c: ldrsw    x8, [x8, #0x65c]
  0x6f820: add      x0, x0, x8
  0x6f824: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setFooter:  types=@16@0:8  imp=0x6f80c entry=0x6f814
  0x6f814: mov      x1, x2
  0x6f818: adrp     x8, #0xf9000
  0x6f81c: ldrsw    x8, [x8, #0x65c]
  0x6f820: add      x0, x0, x8
  0x6f824: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x6f820 entry=0x6f828
  0x6f828: pacibsp  
  0x6f82c: stp      x20, x19, [sp, #-0x20]!
  0x6f830: stp      x29, x30, [sp, #0x10]
  0x6f834: add      x29, sp, #0x10
  0x6f838: mov      x19, x0
  0x6f83c: adrp     x8, #0xf9000
  0x6f840: ldrsw    x8, [x8, #0x65c]
  0x6f844: add      x0, x0, x8
  0x6f848: mov      x1, #0
  0x6f84c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6f850: adrp     x8, #0xf9000
  0x6f854: ldrsw    x8, [x8, #0x658]
  0x6f858: add      x0, x19, x8
  0x6f85c: mov      x1, #0
  0x6f860: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6f864: adrp     x8, #0xf9000
  0x6f868: ldrsw    x8, [x8, #0x654]
  0x6f86c: add      x0, x19, x8
  0x6f870: mov      x1, #0
  0x6f874: ldp      x29, x30, [sp, #0x10]
  0x6f878: ldp      x20, x19, [sp], #0x20
  0x6f87c: autibsp  
  0x6f880: eor      x16, x30, x30, lsl #1
  0x6f884: tbz      x16, #0x3e, #0x6f88c
  0x6f888: brk      #0xc471
  0x6f88c: b        #0xaba14  ; objc: _objc_storeStrong
