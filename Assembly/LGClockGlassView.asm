// LGClockGlassView : UIView  instanceSize=216
//   +0x08 ^{?=IIQQQQIIffI}                   _mapping
//   +0x10 Q                                  _producer
//   +0x18 Q                                  _firstGeneration
//   +0x20 ^{CGPath=}                         _pendingPath
//   +0x28 {CGSize="width"d"height"d}         _pendingSize
//   +0x38 B                                  _pendingDeferred
//   +0x40 Q                                  _fieldEpoch
//   +0x48 B                                  _busy
//   +0x49 B                                  _invalidated
//   +0x50 Q                                  _publishedCount
//   +0x58 @"LGVibranceView"                  _vibrance
//   +0x60 @"UIView"                          _material
//   +0x68 @"UIView"                          _colorTint
//   +0x70 d                                  _lastGeometryTrace
//   +0x78 Q                                  _geometryTraceCount
//   +0x80 @"CAShapeLayer"                    _glyphMask
//   +0x88 @"LGBlurView"                      _blur
//   +0x90 @"LGLiveBackdropView"              _glass
//   +0x98 B                                  _editor
//   +0xa0 q                                  _posterSlot
//   +0xa8 @"CAShapeLayer"                    _clockSpecular
//   +0xb0 @"LGVibranceView"                  _specularVibrance
//   +0xb8 @"NSArray"                         _digitPaths
//   +0xc0 @"NSString"                        _digitText
//   +0xc8 Q                                  _digitTransition
//   +0xd0 @"UIColor"                         _clockColor

// == [inst] initWithFrame:  types=v16@0:8  imp=0x8c1ac entry=0x8c1b4
  0x8c1b4: pacibsp  
  0x8c1b8: sub      sp, sp, #0x140
  0x8c1bc: stp      x28, x27, [sp, #0xe0]
  0x8c1c0: stp      x26, x25, [sp, #0xf0]
  0x8c1c4: stp      x24, x23, [sp, #0x100]
  0x8c1c8: stp      x22, x21, [sp, #0x110]
  0x8c1cc: stp      x20, x19, [sp, #0x120]
  0x8c1d0: stp      x29, x30, [sp, #0x130]
  0x8c1d4: add      x29, sp, #0x130
  0x8c1d8: adrp     x8, #0xf9000
  0x8c1dc: ldr      x8, [x8, #0x218]  ; classref LGClockGlassView
  0x8c1e0: stp      x0, x8, [sp, #0x38]
  0x8c1e4: adrp     x8, #0xf6000
  0x8c1e8: ldr      x1, [x8, #0x350]  ; sel "initWithFrame:"
  0x8c1ec: add      x0, sp, #0x38
  0x8c1f0: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x8c1f4: mov      x19, x0
  0x8c1f8: cbz      x0, #0x8c948
  0x8c1fc: mov      x0, x19
  0x8c200: mov      w2, #0
  0x8c204: bl       #0xb7120  ; objc: setUserInteractionEnabled:
  0x8c208: adrp     x26, #0xf8000
  0x8c20c: ldr      x0, [x26, #0xd00]  ; classref UIColor
  0x8c210: bl       #0xad2e0  ; objc: clearColor
  0x8c214: mov      x29, x29
  0x8c218: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c21c: mov      x20, x0
  0x8c220: mov      x0, x19
  0x8c224: mov      x2, x20
  0x8c228: bl       #0xb34e0  ; objc: setBackgroundColor:
  0x8c22c: mov      x0, x20
  0x8c230: bl       #0xab994  ; objc: _objc_release
  0x8c234: mov      x0, x19
  0x8c238: mov      w2, #0
  0x8c23c: bl       #0xb5780  ; objc: setOpaque:
  0x8c240: adrp     x27, #0xf8000
  0x8c244: ldr      x0, [x27, #0xd80]  ; classref UIView
  0x8c248: bl       #0xab834  ; objc: _objc_alloc
  0x8c24c: mov      x20, x0
  0x8c250: mov      x0, x19
  0x8c254: bl       #0xacf00  ; objc: bounds
  0x8c258: mov      x0, x20
  0x8c25c: bl       #0xafb40  ; objc: initWithFrame:
  0x8c260: adrp     x8, #0xf9000
  0x8c264: ldrsw    x28, [x8, #0x868]
  0x8c268: ldr      x8, [x19, x28]  ; classref NSNumberFormatter
  0x8c26c: str      x0, [x19, x28]
  0x8c270: mov      x0, x8
  0x8c274: bl       #0xab994  ; objc: _objc_release
  0x8c278: adrp     x8, #0xf8000
  0x8c27c: ldr      x0, [x8, #0xcf0]  ; classref CAShapeLayer
  0x8c280: bl       #0xb0680  ; objc: layer
  0x8c284: mov      x29, x29
  0x8c288: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c28c: adrp     x8, #0xf9000
  0x8c290: ldrsw    x20, [x8, #0x86c]
  0x8c294: ldr      x8, [x19, x20]  ; classref NSNumberFormatter
  0x8c298: str      x0, [x19, x20]
  0x8c29c: mov      x0, x8
  0x8c2a0: bl       #0xab994  ; objc: _objc_release
  0x8c2a4: ldr      x20, [x19, x20]
  0x8c2a8: ldr      x0, [x19, x28]
  0x8c2ac: bl       #0xb0680  ; objc: layer
  0x8c2b0: mov      x29, x29
  0x8c2b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c2b8: mov      x21, x0
  0x8c2bc: mov      x2, x20
  0x8c2c0: bl       #0xb51a0  ; objc: setMask:
  0x8c2c4: mov      x0, x21
  0x8c2c8: bl       #0xab994  ; objc: _objc_release
  0x8c2cc: ldr      x2, [x19, x28]
  0x8c2d0: mov      x0, x19
  0x8c2d4: bl       #0xac280  ; objc: addSubview:
  0x8c2d8: adrp     x8, #0xf8000
  0x8c2dc: ldr      x0, [x8, #0xdd8]  ; classref LGBlurView
  0x8c2e0: bl       #0xab834  ; objc: _objc_alloc
  0x8c2e4: mov      x20, x0
  0x8c2e8: mov      x0, x19
  0x8c2ec: bl       #0xacf00  ; objc: bounds
  0x8c2f0: fmov     d4, #6.00000000
  0x8c2f4: mov      x0, x20
  0x8c2f8: bl       #0xafb60  ; objc: initWithFrame:blurRadius:
  0x8c2fc: adrp     x8, #0xf9000
  0x8c300: ldrsw    x21, [x8, #0x870]
  0x8c304: ldr      x8, [x19, x21]  ; classref NSNumberFormatter
  0x8c308: str      x0, [x19, x21]
  0x8c30c: mov      x0, x8
  0x8c310: bl       #0xab994  ; objc: _objc_release
  0x8c314: ldr      x0, [x19, x21]
  0x8c318: mov      w2, #1
  0x8c31c: bl       #0xb4500  ; objc: setFollowsSurfaceLiquidity:
  0x8c320: ldr      x0, [x19, x21]
  0x8c324: bl       #0xb0680  ; objc: layer
  0x8c328: mov      x29, x29
  0x8c32c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c330: mov      x20, x0
  0x8c334: adrp     x2, #0xe7000
  0x8c338: add      x2, x2, #0xb20  ; classref NSConstantDoubleNumber
  0x8c33c: adrp     x3, #0xe1000
  0x8c340: add      x3, x3, #0xe8  ; CFSTR "scale"
  0x8c344: bl       #0xb7180  ; objc: setValue:forKey:
  0x8c348: mov      x0, x20
  0x8c34c: bl       #0xab994  ; objc: _objc_release
  0x8c350: ldr      x0, [x19, x28]
  0x8c354: ldr      x2, [x19, x21]
  0x8c358: bl       #0xac280  ; objc: addSubview:
  0x8c35c: adrp     x23, #0xf8000
  0x8c360: ldr      x0, [x23, #0xe08]  ; classref LGVibranceView
  0x8c364: bl       #0xab834  ; objc: _objc_alloc
  0x8c368: mov      x20, x0
  0x8c36c: mov      x0, x19
  0x8c370: bl       #0xacf00  ; objc: bounds
  0x8c374: adrp     x8, #0xc7000
  0x8c378: ldr      d4, [x8, #0x778]
  0x8c37c: adrp     x8, #0xc7000
  0x8c380: ldr      d5, [x8, #0x780]
  0x8c384: mov      x0, x20
  0x8c388: bl       #0xafbc0  ; objc: initWithFrame:saturation:contrast:
  0x8c38c: adrp     x8, #0xf9000
  0x8c390: ldrsw    x21, [x8, #0x874]
  0x8c394: ldr      x8, [x19, x21]  ; classref NSNumberFormatter
  0x8c398: str      x0, [x19, x21]
  0x8c39c: mov      x0, x8
  0x8c3a0: bl       #0xab994  ; objc: _objc_release
  0x8c3a4: ldr      x0, [x19, x21]
  0x8c3a8: adrp     x8, #0xc5000
  0x8c3ac: ldr      d0, [x8, #0x9c0]
  0x8c3b0: bl       #0xb3700  ; objc: setBrightness:
  0x8c3b4: ldr      x0, [x19, x21]
  0x8c3b8: bl       #0xb0680  ; objc: layer
  0x8c3bc: mov      x29, x29
  0x8c3c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c3c4: mov      x20, x0
  0x8c3c8: movi     d0, #0000000000000000
  0x8c3cc: bl       #0xb3ca0  ; objc: setCornerRadius:
  0x8c3d0: mov      x0, x20
  0x8c3d4: bl       #0xab994  ; objc: _objc_release
  0x8c3d8: ldr      x0, [x19, x28]
  0x8c3dc: ldr      x2, [x19, x21]
  0x8c3e0: bl       #0xac280  ; objc: addSubview:
  0x8c3e4: adrp     x22, #0xf8000
  0x8c3e8: ldr      x0, [x22, #0xea8]  ; classref NSBundle
  0x8c3ec: bl       #0xb0e80  ; objc: mainBundle
  0x8c3f0: mov      x29, x29
  0x8c3f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c3f8: mov      x20, x0
  0x8c3fc: bl       #0xacfe0  ; objc: bundleIdentifier
  0x8c400: mov      x29, x29
  0x8c404: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c408: mov      x21, x0
  0x8c40c: adrp     x2, #0xe1000
  0x8c410: add      x2, x2, #0x208  ; CFSTR "com.apple.springboard"
  0x8c414: bl       #0xb01e0  ; objc: isEqualToString:
  0x8c418: eor      w8, w0, #1
  0x8c41c: adrp     x9, #0xf9000
  0x8c420: ldrsw    x24, [x9, #0x878]
  0x8c424: strb     w8, [x19, x24]
  0x8c428: mov      x0, x21
  0x8c42c: bl       #0xab994  ; objc: _objc_release
  0x8c430: mov      x0, x20
  0x8c434: bl       #0xab994  ; objc: _objc_release
  0x8c438: adrp     x8, #0xf9000
  0x8c43c: ldrsw    x25, [x8, #0x87c]
  0x8c440: mov      x8, #-1
  0x8c444: str      x8, [x19, x25]
  0x8c448: ldr      x0, [x22, #0xea8]  ; classref meta:NSObject
  0x8c44c: bl       #0xb0e80  ; objc: mainBundle
  0x8c450: mov      x29, x29
  0x8c454: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c458: mov      x20, x0
  0x8c45c: bl       #0xacfe0  ; objc: bundleIdentifier
  0x8c460: mov      x29, x29
  0x8c464: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c468: mov      x21, x0
  0x8c46c: adrp     x2, #0xe4000
  0x8c470: add      x2, x2, #0x708  ; CFSTR "com.apple.PosterBoard"
  0x8c474: bl       #0xb01e0  ; objc: isEqualToString:
  0x8c478: mov      x22, x0
  0x8c47c: mov      x0, x21
  0x8c480: bl       #0xab994  ; objc: _objc_release
  0x8c484: mov      x0, x20
  0x8c488: bl       #0xab994  ; objc: _objc_release
  0x8c48c: cbz      w22, #0x8c4c0
  0x8c490: mov      x8, #0
  0x8c494: adrp     x9, #0xfc000
  0x8c498: add      x9, x9, #0x520
  0x8c49c: ldrb     w10, [x9, x8]
  0x8c4a0: tbz      w10, #0, #0x8c4b4
  0x8c4a4: add      x8, x8, #1
  0x8c4a8: cmp      x8, #0x10
  0x8c4ac: b.ne     #0x8c49c
  0x8c4b0: b        #0x8c4c0
  0x8c4b4: mov      w10, #1
  0x8c4b8: strb     w10, [x9, x8]
  0x8c4bc: str      x8, [x19, x25]
  0x8c4c0: ldrb     w8, [x19, x24]
  0x8c4c4: adrp     x9, #0xe4000
  0x8c4c8: add      x9, x9, #0x9e8  ; CFSTR "dylv.liquidglass.clock"
  0x8c4cc: adrp     x10, #0xe4000
  0x8c4d0: add      x10, x10, #0xa08  ; CFSTR "dylv.liquidglass.clockeditor"
  0x8c4d4: cmp      w8, #0
  0x8c4d8: csel     x0, x10, x9, ne
  0x8c4dc: bl       #0xab9a4  ; objc: _objc_retain
  0x8c4e0: mov      x20, x0
  0x8c4e4: ldr      x8, [x19, x25]
  0x8c4e8: tbnz     x8, #0x3f, #0x8c518
  0x8c4ec: str      x8, [sp]
  0x8c4f0: adrp     x2, #0xe5000
  0x8c4f4: add      x2, x2, #0x4e8  ; CFSTR ".poster%ld"
  0x8c4f8: mov      x0, x20
  0x8c4fc: bl       #0xb7d40  ; objc: stringByAppendingFormat:
  0x8c500: mov      x29, x29
  0x8c504: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c508: mov      x21, x0
  0x8c50c: mov      x0, x20
  0x8c510: bl       #0xab994  ; objc: _objc_release
  0x8c514: mov      x20, x21
  0x8c518: adrp     x8, #0xf9000
  0x8c51c: ldr      x0, [x8, #0xc8]  ; classref LGClockRefractionView
  0x8c520: bl       #0xab834  ; objc: _objc_alloc
  0x8c524: mov      x21, x0
  0x8c528: mov      x0, x19
  0x8c52c: bl       #0xacf00  ; objc: bounds
  0x8c530: mov      x0, x21
  0x8c534: mov      x2, #0
  0x8c538: mov      x3, x20
  0x8c53c: bl       #0xafba0  ; objc: initWithFrame:groupName:filterType:
  0x8c540: adrp     x8, #0xf9000
  0x8c544: ldrsw    x21, [x8, #0x880]
  0x8c548: ldr      x8, [x19, x21]  ; classref NSNumberFormatter
  0x8c54c: str      x0, [x19, x21]
  0x8c550: mov      x0, x8
  0x8c554: bl       #0xab994  ; objc: _objc_release
  0x8c558: ldr      x0, [x19, x21]
  0x8c55c: adrp     x2, #0xe8000
  0x8c560: add      x2, x2, #0x98  ; classref NSConstantIntegerNumber
  0x8c564: bl       #0xb4f80  ; objc: setLgNativeBlurRadiusOverride:
  0x8c568: ldr      x0, [x19, x21]
  0x8c56c: adrp     x2, #0xdc000
  0x8c570: ldr      x2, [x2, #0x7f8]  ; classref ___kCFBooleanFalse
  0x8c574: bl       #0xb5000  ; objc: setLgSpecularEnabledOverride:
  0x8c578: ldr      x0, [x19, x28]
  0x8c57c: ldr      x2, [x19, x21]
  0x8c580: bl       #0xac280  ; objc: addSubview:
  0x8c584: ldr      x0, [x27, #0xd80]
  0x8c588: bl       #0xab834  ; objc: _objc_alloc
  0x8c58c: mov      x21, x0
  0x8c590: mov      x0, x19
  0x8c594: bl       #0xacf00  ; objc: bounds
  0x8c598: mov      x0, x21
  0x8c59c: bl       #0xafb40  ; objc: initWithFrame:
  0x8c5a0: adrp     x8, #0xf9000
  0x8c5a4: ldrsw    x21, [x8, #0x884]
  0x8c5a8: ldr      x8, [x19, x21]  ; classref NSNumberFormatter
  0x8c5ac: str      x0, [x19, x21]
  0x8c5b0: mov      x0, x8
  0x8c5b4: bl       #0xab994  ; objc: _objc_release
  0x8c5b8: ldr      x0, [x19, x21]
  0x8c5bc: mov      w2, #0
  0x8c5c0: bl       #0xb7120  ; objc: setUserInteractionEnabled:
  0x8c5c4: ldr      x0, [x19, x28]
  0x8c5c8: ldr      x2, [x19, x21]
  0x8c5cc: bl       #0xac280  ; objc: addSubview:
  0x8c5d0: mov      x0, x19
  0x8c5d4: bl       #0xb25e0  ; objc: refreshAppearance
  0x8c5d8: adrp     x8, #0xf8000
  0x8c5dc: ldr      x0, [x8, #0xcf0]  ; classref CAShapeLayer
  0x8c5e0: bl       #0xb0680  ; objc: layer
  0x8c5e4: mov      x29, x29
  0x8c5e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c5ec: adrp     x8, #0xf9000
  0x8c5f0: ldrsw    x22, [x8, #0x888]
  0x8c5f4: ldr      x8, [x19, x22]  ; classref NSNumberFormatter
  0x8c5f8: str      x0, [x19, x22]
  0x8c5fc: mov      x0, x8
  0x8c600: bl       #0xab994  ; objc: _objc_release
  0x8c604: ldr      x0, [x26, #0xd00]
  0x8c608: bl       #0xad2e0  ; objc: clearColor
  0x8c60c: mov      x29, x29
  0x8c610: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c614: mov      x21, x0
  0x8c618: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8c61c: bl       #0xabc20  ; objc: CGColor
  0x8c620: mov      x2, x0
  0x8c624: ldr      x0, [x19, x22]
  0x8c628: bl       #0xb43e0  ; objc: setFillColor:
  0x8c62c: mov      x0, x21
  0x8c630: bl       #0xab994  ; objc: _objc_release
  0x8c634: ldr      x0, [x26, #0xd00]
  0x8c638: adrp     x8, #0xc5000
  0x8c63c: ldr      d1, [x8, #0x9f0]
  0x8c640: fmov     d0, #1.00000000
  0x8c644: bl       #0xad560  ; objc: colorWithWhite:alpha:
  0x8c648: mov      x29, x29
  0x8c64c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c650: mov      x21, x0
  0x8c654: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8c658: bl       #0xabc20  ; objc: CGColor
  0x8c65c: mov      x2, x0
  0x8c660: ldr      x0, [x19, x22]
  0x8c664: bl       #0xb69c0  ; objc: setStrokeColor:
  0x8c668: mov      x0, x21
  0x8c66c: bl       #0xab994  ; objc: _objc_release
  0x8c670: ldr      x0, [x19, x22]
  0x8c674: fmov     d0, #1.00000000
  0x8c678: bl       #0xb50a0  ; objc: setLineWidth:
  0x8c67c: adrp     x8, #0xdc000
  0x8c680: ldr      x8, [x8, #0x8b8]  ; classref _kCAGravityResize
  0x8c684: ldr      x2, [x8]
  0x8c688: ldr      x0, [x19, x22]
  0x8c68c: bl       #0xb3b40  ; objc: setContentsGravity:
  0x8c690: adrp     x8, #0xf8000
  0x8c694: ldr      x0, [x8, #0xf40]  ; classref UIScreen
  0x8c698: bl       #0xb0f00  ; objc: mainScreen
  0x8c69c: mov      x29, x29
  0x8c6a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c6a4: mov      x21, x0
  0x8c6a8: bl       #0xb2e20  ; objc: scale
  0x8c6ac: ldr      x0, [x19, x22]
  0x8c6b0: bl       #0xb3b60  ; objc: setContentsScale:
  0x8c6b4: mov      x0, x21
  0x8c6b8: bl       #0xab994  ; objc: _objc_release
  0x8c6bc: ldr      x0, [x19, x22]
  0x8c6c0: fmov     s0, #1.00000000
  0x8c6c4: bl       #0xb5760  ; objc: setOpacity:
  0x8c6c8: ldr      x0, [x23, #0xe08]
  0x8c6cc: bl       #0xab834  ; objc: _objc_alloc
  0x8c6d0: mov      x21, x0
  0x8c6d4: mov      x0, x19
  0x8c6d8: bl       #0xacf00  ; objc: bounds
  0x8c6dc: adrp     x8, #0xc5000
  0x8c6e0: ldr      d4, [x8, #0x920]
  0x8c6e4: fmov     d5, #1.00000000
  0x8c6e8: mov      x0, x21
  0x8c6ec: bl       #0xafbc0  ; objc: initWithFrame:saturation:contrast:
  0x8c6f0: adrp     x8, #0xf9000
  0x8c6f4: ldrsw    x23, [x8, #0x88c]
  0x8c6f8: ldr      x8, [x19, x23]  ; classref NSNumberFormatter
  0x8c6fc: str      x0, [x19, x23]
  0x8c700: mov      x0, x8
  0x8c704: bl       #0xab994  ; objc: _objc_release
  0x8c708: ldr      x0, [x19, x23]
  0x8c70c: adrp     x8, #0xc5000
  0x8c710: ldr      d0, [x8, #0xa98]
  0x8c714: bl       #0xb3700  ; objc: setBrightness:
  0x8c718: ldr      x0, [x19, x23]
  0x8c71c: mov      w2, #0
  0x8c720: bl       #0xb3820  ; objc: setClipsToBounds:
  0x8c724: ldr      x0, [x19, x23]
  0x8c728: bl       #0xb0680  ; objc: layer
  0x8c72c: mov      x29, x29
  0x8c730: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c734: mov      x21, x0
  0x8c738: movi     d0, #0000000000000000
  0x8c73c: bl       #0xb3ca0  ; objc: setCornerRadius:
  0x8c740: mov      x0, x21
  0x8c744: bl       #0xab994  ; objc: _objc_release
  0x8c748: ldr      x21, [x19, x22]
  0x8c74c: ldr      x0, [x19, x23]
  0x8c750: bl       #0xb0680  ; objc: layer
  0x8c754: mov      x29, x29
  0x8c758: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c75c: mov      x22, x0
  0x8c760: mov      x2, x21
  0x8c764: bl       #0xb51a0  ; objc: setMask:
  0x8c768: mov      x0, x22
  0x8c76c: bl       #0xab994  ; objc: _objc_release
  0x8c770: ldr      x2, [x19, x23]
  0x8c774: mov      x0, x19
  0x8c778: bl       #0xac280  ; objc: addSubview:
  0x8c77c: ldrb     w8, [x19, x24]
  0x8c780: cmp      w8, #1
  0x8c784: b.ne     #0x8c798
  0x8c788: mov      w0, #1
  0x8c78c: bl       #0xa9e78  ; -> _LGClockEditorFieldMap
  0x8c790: mov      x22, x0
  0x8c794: b        #0x8c810
  0x8c798: adrp     x23, #0xfc000
  0x8c79c: ldr      x22, [x23, #0x540]
  0x8c7a0: cbnz     x22, #0x8c810
  0x8c7a4: mov      w8, #0x180
  0x8c7a8: str      x8, [sp]
  0x8c7ac: adrp     x0, #0xc4000
  0x8c7b0: add      x0, x0, #0x268  ; "/var/mobile/Library/Accessibility/liquidglass-clock-field.bin"
  0x8c7b4: mov      w1, #0x302
  0x8c7b8: movk     w1, #0x100, lsl #16
  0x8c7bc: bl       #0xaba94  ; objc: _open
  0x8c7c0: tbnz     w0, #0x1f, #0x8c80c
  0x8c7c4: mov      x21, x0
  0x8c7c8: add      x1, sp, #0x48
  0x8c7cc: bl       #0xab6e4  ; objc: _fstat
  0x8c7d0: cbnz     w0, #0x8c804
  0x8c7d4: ldrh     w8, [sp, #0x4c]
  0x8c7d8: and      w8, w8, #0xf000
  0x8c7dc: cmp      w8, #8, lsl #12
  0x8c7e0: b.ne     #0x8c804
  0x8c7e4: ldr      w22, [sp, #0x58]
  0x8c7e8: bl       #0xab724  ; objc: _getuid
  0x8c7ec: cmp      w22, w0
  0x8c7f0: b.ne     #0x8c804
  0x8c7f4: mov      x0, x21
  0x8c7f8: mov      w1, #0x400040
  0x8c7fc: bl       #0xab704  ; objc: _ftruncate
  0x8c800: cbz      w0, #0x8c974
  0x8c804: mov      x0, x21
  0x8c808: bl       #0xab564  ; objc: _close
  0x8c80c: mov      x22, #0
  0x8c810: adrp     x8, #0xf9000
  0x8c814: ldrsw    x26, [x8, #0x890]
  0x8c818: str      x22, [x19, x26]
  0x8c81c: adrp     x8, #0xf8000
  0x8c820: ldr      x0, [x8, #0xea8]  ; classref NSBundle
  0x8c824: bl       #0xb0e80  ; objc: mainBundle
  0x8c828: mov      x29, x29
  0x8c82c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c830: mov      x21, x0
  0x8c834: bl       #0xacfe0  ; objc: bundleIdentifier
  0x8c838: mov      x29, x29
  0x8c83c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c840: mov      x22, x0
  0x8c844: adrp     x2, #0xe4000
  0x8c848: add      x2, x2, #0x708  ; CFSTR "com.apple.PosterBoard"
  0x8c84c: bl       #0xb01e0  ; objc: isEqualToString:
  0x8c850: mov      x23, x0
  0x8c854: mov      x0, x22
  0x8c858: bl       #0xab994  ; objc: _objc_release
  0x8c85c: mov      x0, x21
  0x8c860: bl       #0xab994  ; objc: _objc_release
  0x8c864: cbz      w23, #0x8c884
  0x8c868: ldr      x1, [x19, x25]
  0x8c86c: tbnz     x1, #0x3f, #0x8c87c
  0x8c870: mov      w0, #1
  0x8c874: bl       #0xa9fe0  ; -> _LGClockPosterFieldMap
  0x8c878: b        #0x8c880
  0x8c87c: mov      x0, #0
  0x8c880: str      x0, [x19, x26]
  0x8c884: bl       #0xab774  ; objc: _mach_absolute_time
  0x8c888: mov      x21, x0
  0x8c88c: adrp     x8, #0xf9000
  0x8c890: ldrsw    x22, [x8, #0x894]
  0x8c894: str      x0, [x19, x22]
  0x8c898: ldrb     w8, [x19, x24]  ; classref NSNumberFormatter
  0x8c89c: cmp      w8, #1
  0x8c8a0: b.ne     #0x8c8c8
  0x8c8a4: ldr      x8, [x19, x25]
  0x8c8a8: tbz      x8, #0x3f, #0x8c8c8
  0x8c8ac: adrp     x8, #0xfc000
  0x8c8b0: ldr      x8, [x8, #0x538]
  0x8c8b4: cmn      x8, #1
  0x8c8b8: b.ne     #0x8c9c4
  0x8c8bc: adrp     x8, #0xfc000
  0x8c8c0: ldr      x21, [x8, #0x530]
  0x8c8c4: str      x21, [x19, x22]
  0x8c8c8: ldr      x23, [x19, x26]
  0x8c8cc: cbz      x23, #0x8c938
  0x8c8d0: bl       #0x8c9f8
  0x8c8d4: mov      x29, x29
  0x8c8d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8c8dc: mov      x22, x0
  0x8c8e0: add      x8, sp, #8
  0x8c8e4: adrp     x16, #0xdc000
  0x8c8e8: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x8c8ec: mov      x17, x8
  0x8c8f0: movk     x17, #0x6ae1, lsl #48
  0x8c8f4: pacda    x16, x17
  0x8c8f8: str      x16, [sp, #8]
  0x8c8fc: adrp     x9, #0xc5000
  0x8c900: ldr      d0, [x9, #0x970]
  0x8c904: str      d0, [sp, #0x10]
  0x8c908: add      x8, x8, #0x10
  0x8c90c: adrp     x9, #0xde000
  0x8c910: add      x9, x9, #0x118
  0x8c914: adrp     x16, #0x8c000
  0x8c918: add      x16, x16, #0xa3c
  0x8c91c: pacia    x16, x8
  0x8c920: stp      x16, x9, [sp, #0x18]
  0x8c924: stp      x23, x21, [sp, #0x28]
  0x8c928: add      x1, sp, #8
  0x8c92c: bl       #0xab5e4  ; objc: _dispatch_sync
  0x8c930: mov      x0, x22
  0x8c934: bl       #0xab994  ; objc: _objc_release
  0x8c938: mov      x0, x19
  0x8c93c: bl       #0xab9a4  ; objc: _objc_retain
  0x8c940: mov      x0, x20
  0x8c944: bl       #0xab994  ; objc: _objc_release
  0x8c948: mov      x0, x19
  0x8c94c: bl       #0xab994  ; objc: _objc_release
  0x8c950: mov      x0, x19
  0x8c954: ldp      x29, x30, [sp, #0x130]
  0x8c958: ldp      x20, x19, [sp, #0x120]
  0x8c95c: ldp      x22, x21, [sp, #0x110]
  0x8c960: ldp      x24, x23, [sp, #0x100]
  0x8c964: ldp      x26, x25, [sp, #0xf0]
  0x8c968: ldp      x28, x27, [sp, #0xe0]
  0x8c96c: add      sp, sp, #0x140
  0x8c970: retab    
  0x8c974: mov      w8, #4
  0x8c978: str      x8, [sp]
  0x8c97c: mov      x0, x21
  0x8c980: mov      w1, #0x40
  0x8c984: bl       #0xab674  ; objc: _fcntl
  0x8c988: tbnz     w0, #0x1f, #0x8c804
  0x8c98c: mov      x0, #0
  0x8c990: mov      w1, #0x400040
  0x8c994: mov      w2, #3
  0x8c998: mov      w3, #1
  0x8c99c: mov      x4, x21
  0x8c9a0: mov      x5, #0
  0x8c9a4: bl       #0xab7d4  ; objc: _mmap
  0x8c9a8: mov      x22, x0
  0x8c9ac: mov      x0, x21
  0x8c9b0: bl       #0xab564  ; objc: _close
  0x8c9b4: cmn      x22, #1
  0x8c9b8: b.eq     #0x8c80c
  0x8c9bc: str      x22, [x23, #0x540]
  0x8c9c0: b        #0x8c810
  0x8c9c4: bl       #0xaa9fc
  0x8c9c8: b        #0x8c8bc
  0x8c9cc: bl       #0xab894  ; objc: _objc_begin_catch
  0x8c9d0: bl       #0xab8c4  ; objc: _objc_end_catch
  0x8c9d4: b        #0x8c350

// == [inst] ensureFieldOwnership  types=v16@0:8  imp=0x8caa0 entry=0x8caa8
  0x8caa8: pacibsp  
  0x8caac: sub      sp, sp, #0x70
  0x8cab0: stp      x24, x23, [sp, #0x30]
  0x8cab4: stp      x22, x21, [sp, #0x40]
  0x8cab8: stp      x20, x19, [sp, #0x50]
  0x8cabc: stp      x29, x30, [sp, #0x60]
  0x8cac0: add      x29, sp, #0x60
  0x8cac4: mov      x19, x0
  0x8cac8: bl       #0xb8bc0  ; objc: updateFieldOrientation
  0x8cacc: adrp     x8, #0xf9000
  0x8cad0: ldrsw    x8, [x8, #0x878]
  0x8cad4: ldrb     w8, [x19, x8]  ; classref NSNumberFormatter
  0x8cad8: cmp      w8, #1
  0x8cadc: b.ne     #0x8cc18
  0x8cae0: adrp     x8, #0xf9000
  0x8cae4: ldrsw    x8, [x8, #0x898]
  0x8cae8: ldrb     w8, [x19, x8]  ; classref NSNumberFormatter
  0x8caec: tbnz     w8, #0, #0x8cc18
  0x8caf0: adrp     x8, #0xf9000
  0x8caf4: ldrsw    x20, [x8, #0x890]
  0x8caf8: ldr      x8, [x19, x20]  ; classref NSNumberFormatter
  0x8cafc: cbz      x8, #0x8cc18
  0x8cb00: adrp     x8, #0xf9000
  0x8cb04: ldrsw    x21, [x8, #0x86c]
  0x8cb08: ldr      x0, [x19, x21]  ; classref NSNumberFormatter
  0x8cb0c: bl       #0xb1d00  ; objc: path
  0x8cb10: cbz      x0, #0x8cc18
  0x8cb14: ldr      x8, [x19, x20]
  0x8cb18: add      x8, x8, #0x10
  0x8cb1c: ldapr    x8, [x8]
  0x8cb20: adrp     x9, #0xf9000
  0x8cb24: ldrsw    x9, [x9, #0x894]
  0x8cb28: ldr      x22, [x19, x9]  ; classref NSNumberFormatter
  0x8cb2c: cmp      x8, x22
  0x8cb30: b.eq     #0x8cc18
  0x8cb34: ldr      x23, [x19, x20]
  0x8cb38: bl       #0x8c9f8
  0x8cb3c: mov      x29, x29
  0x8cb40: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cb44: mov      x20, x0
  0x8cb48: mov      x8, sp
  0x8cb4c: adrp     x16, #0xdc000
  0x8cb50: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x8cb54: mov      x17, x8
  0x8cb58: movk     x17, #0x6ae1, lsl #48
  0x8cb5c: pacda    x16, x17
  0x8cb60: str      x16, [sp]
  0x8cb64: adrp     x9, #0xc5000
  0x8cb68: ldr      d0, [x9, #0x970]
  0x8cb6c: str      d0, [sp, #8]
  0x8cb70: add      x8, x8, #0x10
  0x8cb74: adrp     x9, #0xde000
  0x8cb78: add      x9, x9, #0x118
  0x8cb7c: adrp     x16, #0x8c000
  0x8cb80: add      x16, x16, #0xc30
  0x8cb84: pacia    x16, x8
  0x8cb88: stp      x16, x9, [sp, #0x10]
  0x8cb8c: stp      x23, x22, [sp, #0x20]
  0x8cb90: mov      x1, sp
  0x8cb94: bl       #0xab5e4  ; objc: _dispatch_sync
  0x8cb98: mov      x0, x20
  0x8cb9c: bl       #0xab994  ; objc: _objc_release
  0x8cba0: adrp     x8, #0xf9000
  0x8cba4: ldrsw    x8, [x8, #0x89c]
  0x8cba8: str      xzr, [x19, x8]
  0x8cbac: mov      x0, x19
  0x8cbb0: bl       #0xb8bc0  ; objc: updateFieldOrientation
  0x8cbb4: adrp     x8, #0xf9000
  0x8cbb8: ldrsw    x20, [x8, #0x8a0]
  0x8cbbc: ldr      x0, [x19, x20]  ; classref NSNumberFormatter
  0x8cbc0: cbz      x0, #0x8cbc8
  0x8cbc4: bl       #0xab0d4  ; objc: _CGPathRelease
  0x8cbc8: ldr      x0, [x19, x21]
  0x8cbcc: bl       #0xb1d00  ; objc: path
  0x8cbd0: bl       #0xab034  ; objc: _CGPathCreateCopy
  0x8cbd4: str      x0, [x19, x20]
  0x8cbd8: adrp     x8, #0xf9000
  0x8cbdc: ldrsw    x8, [x8, #0x8a4]
  0x8cbe0: add      x20, x19, x8
  0x8cbe4: ldr      x0, [x19, x21]
  0x8cbe8: bl       #0xacf00  ; objc: bounds
  0x8cbec: stp      d2, d3, [x20]
  0x8cbf0: adrp     x8, #0xf9000
  0x8cbf4: ldrsw    x8, [x8, #0x8a8]
  0x8cbf8: strb     wzr, [x19, x8]
  0x8cbfc: adrp     x8, #0xf9000
  0x8cc00: ldrsw    x8, [x8, #0x8ac]
  0x8cc04: ldr      x9, [x19, x8]  ; classref NSNumberFormatter
  0x8cc08: add      x9, x9, #1
  0x8cc0c: str      x9, [x19, x8]
  0x8cc10: mov      x0, x19
  0x8cc14: bl       #0xb24c0  ; objc: publishPendingField
  0x8cc18: ldp      x29, x30, [sp, #0x60]
  0x8cc1c: ldp      x20, x19, [sp, #0x50]
  0x8cc20: ldp      x22, x21, [sp, #0x40]
  0x8cc24: ldp      x24, x23, [sp, #0x30]
  0x8cc28: add      sp, sp, #0x70
  0x8cc2c: retab    
  0x8cc30: ldr      x8, [x0, #0x20]
  0x8cc34: add      x9, x8, #8
  0x8cc38: ldr      x8, [x8, #8]
  0x8cc3c: add      x8, x8, #1
  0x8cc40: orr      x8, x8, #1
  0x8cc44: stlr     x8, [x9]
  0x8cc48: ldp      x9, x10, [x0, #0x20]
  0x8cc4c: add      x9, x9, #0x10
  0x8cc50: stlr     x10, [x9]
  0x8cc54: ldr      x9, [x0, #0x20]
  0x8cc58: str      xzr, [x9, #0x18]
  0x8cc5c: add      x9, x9, #0x20
  0x8cc60: stlr     xzr, [x9]
  0x8cc64: ldr      x9, [x0, #0x20]
  0x8cc68: add      x9, x9, #8
  0x8cc6c: add      x8, x8, #1
  0x8cc70: stlr     x8, [x9]
  0x8cc74: ret      

// == [inst] logClockGeometry:  types=@16@0:8  imp=0x8cc70 entry=0x8cc78
  0x8cc78: pacibsp  
  0x8cc7c: stp      d11, d10, [sp, #-0x80]!
  0x8cc80: stp      d9, d8, [sp, #0x10]
  0x8cc84: stp      x28, x27, [sp, #0x20]
  0x8cc88: stp      x26, x25, [sp, #0x30]
  0x8cc8c: stp      x24, x23, [sp, #0x40]
  0x8cc90: stp      x22, x21, [sp, #0x50]
  0x8cc94: stp      x20, x19, [sp, #0x60]
  0x8cc98: stp      x29, x30, [sp, #0x70]
  0x8cc9c: add      x29, sp, #0x70
  0x8cca0: sub      sp, sp, #0x1d0
  0x8cca4: mov      x22, x0
  0x8cca8: adrp     x8, #0xdc000
  0x8ccac: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x8ccb0: ldr      x8, [x8]
  0x8ccb4: stur     x8, [x29, #-0x80]
  0x8ccb8: mov      x0, x2
  0x8ccbc: bl       #0xab9a4  ; objc: _objc_retain
  0x8ccc0: mov      x21, x0
  0x8ccc4: bl       #0xa95f4  ; -> _LGDebugLoggingEnabled
  0x8ccc8: cbz      w0, #0x8d808
  0x8cccc: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x8ccd0: adrp     x8, #0xf9000
  0x8ccd4: ldrsw    x19, [x8, #0x8b0]
  0x8ccd8: ldr      x8, [x22, x19]  ; classref NSNumberFormatter
  0x8ccdc: cmp      x8, #0x4f
  0x8cce0: b.hi     #0x8d808
  0x8cce4: fmov     d8, d0
  0x8cce8: adrp     x9, #0xf9000
  0x8ccec: ldrsw    x20, [x9, #0x8b4]
  0x8ccf0: ldr      d0, [x22, x20]  ; classref NSNumberFormatter
  0x8ccf4: fsub     d0, d8, d0
  0x8ccf8: fmov     d1, #0.50000000
  0x8ccfc: fcmp     d0, d1
  0x8cd00: b.pl     #0x8cd1c
  0x8cd04: adrp     x2, #0xe5000
  0x8cd08: add      x2, x2, #0x508  ; CFSTR "layout"
  0x8cd0c: mov      x0, x21
  0x8cd10: bl       #0xb01e0  ; objc: isEqualToString:
  0x8cd14: tbnz     w0, #0, #0x8d808
  0x8cd18: ldr      x8, [x22, x19]
  0x8cd1c: str      d8, [x22, x20]
  0x8cd20: add      x8, x8, #1
  0x8cd24: str      x8, [x22, x19]
  0x8cd28: adrp     x8, #0xf8000
  0x8cd2c: ldr      x0, [x8, #0xcc8]  ; classref NSProcessInfo
  0x8cd30: bl       #0xb23a0  ; objc: processInfo
  0x8cd34: mov      x29, x29
  0x8cd38: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cd3c: str      x0, [sp, #0xd8]
  0x8cd40: bl       #0xb23c0  ; objc: processName
  0x8cd44: mov      x29, x29
  0x8cd48: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cd4c: str      x0, [sp, #0xd0]
  0x8cd50: adrp     x8, #0xf9000
  0x8cd54: ldrsw    x8, [x8, #0x878]
  0x8cd58: ldrb     w8, [x22, x8]  ; classref NSNumberFormatter
  0x8cd5c: str      x8, [sp, #0xf0]
  0x8cd60: adrp     x8, #0xf9000
  0x8cd64: ldrsw    x8, [x8, #0x87c]
  0x8cd68: ldr      x9, [x22, x8]  ; classref NSNumberFormatter
  0x8cd6c: adrp     x8, #0xf9000
  0x8cd70: ldrsw    x8, [x8, #0x890]
  0x8cd74: ldr      x24, [x22, x8]  ; classref NSNumberFormatter
  0x8cd78: adrp     x8, #0xf9000
  0x8cd7c: ldrsw    x8, [x8, #0x894]
  0x8cd80: stp      x22, x21, [sp, #0x98]
  0x8cd84: ldr      x8, [x22, x8]  ; classref NSNumberFormatter
  0x8cd88: stp      x8, x9, [sp, #0xe0]
  0x8cd8c: cbz      x24, #0x8ce1c
  0x8cd90: ldp      x19, x20, [x24, #0x10]
  0x8cd94: ldr      x28, [x24, #0x20]
  0x8cd98: ldr      w8, [x24]
  0x8cd9c: mov      w9, #0x4446
  0x8cda0: movk     w9, #0x4c47, lsl #16
  0x8cda4: cmp      w8, w9
  0x8cda8: b.ne     #0x8cdfc
  0x8cdac: ldr      w8, [x24, #4]
  0x8cdb0: cmp      w8, #2
  0x8cdb4: ccmp     x19, #0, #4, eq
  0x8cdb8: ccmp     x20, #0, #4, ne
  0x8cdbc: b.eq     #0x8cdfc
  0x8cdc0: ldr      w8, [x24, #0x28]
  0x8cdc4: cbz      w8, #0x8cdfc
  0x8cdc8: mov      w23, #0
  0x8cdcc: cmp      w8, #0x400
  0x8cdd0: b.hi     #0x8ce00
  0x8cdd4: ldr      w8, [x24, #0x2c]
  0x8cdd8: sub      w8, w8, #1
  0x8cddc: cmp      w8, #0x3ff
  0x8cde0: b.hi     #0x8ce00
  0x8cde4: ldr      s0, [x24, #0x30]
  0x8cde8: fmov     w8, s0
  0x8cdec: and      w9, w8, #0x7fffffff
  0x8cdf0: mov      w8, #0x7f7fffff
  0x8cdf4: cmp      w9, w8
  0x8cdf8: b.le     #0x8d850
  0x8cdfc: mov      w23, #0
  0x8ce00: ldp      w25, w8, [x24, #0x28]
  0x8ce04: str      x8, [sp, #0xc8]
  0x8ce08: ldp      s0, s1, [x24, #0x30]
  0x8ce0c: fcvt     d10, s0
  0x8ce10: fcvt     d9, s1
  0x8ce14: ldr      w22, [x24, #0x38]
  0x8ce18: b        #0x8ce40
  0x8ce1c: str      xzr, [sp, #0xc8]
  0x8ce20: mov      w23, #0
  0x8ce24: mov      x20, #0
  0x8ce28: mov      x19, #0
  0x8ce2c: mov      x28, #0
  0x8ce30: mov      w25, #0
  0x8ce34: mov      w22, #0
  0x8ce38: movi     d9, #0000000000000000
  0x8ce3c: movi     d10, #0000000000000000
  0x8ce40: adrp     x8, #0xf9000
  0x8ce44: ldrsw    x26, [x8, #0x880]
  0x8ce48: ldr      x27, [sp, #0x98]  ; classref NSCache
  0x8ce4c: ldr      x0, [x27, x26]
  0x8ce50: bl       #0xb0920  ; objc: lgFilterType
  0x8ce54: mov      x29, x29
  0x8ce58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8ce5c: mov      x21, x0
  0x8ce60: str      x26, [sp, #0xf8]
  0x8ce64: ldr      x0, [x27, x26]
  0x8ce68: bl       #0xb0900  ; objc: lgFilterAttached
  0x8ce6c: stp      x21, x0, [sp, #0x80]
  0x8ce70: str      x22, [sp, #0x78]
  0x8ce74: stp      d10, d9, [sp, #0x68]
  0x8ce78: ldr      x8, [sp, #0xc8]
  0x8ce7c: stp      x25, x8, [sp, #0x58]
  0x8ce80: stp      x28, x23, [sp, #0x48]
  0x8ce84: stp      x19, x20, [sp, #0x38]
  0x8ce88: ldp      x9, x10, [sp, #0xe0]
  0x8ce8c: stp      x24, x9, [sp, #0x28]
  0x8ce90: ldr      x8, [sp, #0xf0]
  0x8ce94: stp      x8, x10, [sp, #0x18]
  0x8ce98: adrp     x0, #0xe5000
  0x8ce9c: add      x0, x0, #0x528  ; CFSTR "[ClockPosterField] reason=%@ process=%@ view=%p editor=%d slot=%ld mapping=%p owner=%llu currentProducer=%llu generation=%llu consumed=%llu valid=%d field=%ux%u points=%.3fx%.3f orientation=%u filter=%@ attached=%d"
  0x8cea0: ldr      x19, [sp, #0xd0]
  0x8cea4: stp      x19, x27, [sp, #8]
  0x8cea8: ldr      x8, [sp, #0xa0]
  0x8ceac: str      x8, [sp]
  0x8ceb0: bl       #0xa9604  ; -> _LGLog
  0x8ceb4: mov      x0, x21
  0x8ceb8: bl       #0xab994  ; objc: _objc_release
  0x8cebc: mov      x0, x19
  0x8cec0: bl       #0xab994  ; objc: _objc_release
  0x8cec4: ldr      x0, [sp, #0xd8]
  0x8cec8: bl       #0xab994  ; objc: _objc_release
  0x8cecc: adrp     x8, #0xf8000
  0x8ced0: ldr      x8, [x8, #0xdb0]  ; classref NSMutableString
  0x8ced4: str      x8, [sp, #0xe8]
  0x8ced8: adrp     x8, #0xf8000
  0x8cedc: ldr      x0, [x8, #0xdb8]  ; classref UIDevice
  0x8cee0: bl       #0xade60  ; objc: currentDevice
  0x8cee4: mov      x29, x29
  0x8cee8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8ceec: str      x0, [sp, #0xf0]
  0x8cef0: bl       #0xb8260  ; objc: systemVersion
  0x8cef4: mov      x29, x29
  0x8cef8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cefc: mov      x20, x0
  0x8cf00: mov      x0, x27
  0x8cf04: bl       #0xb9660  ; objc: window
  0x8cf08: mov      x29, x29
  0x8cf0c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cf10: mov      x22, x0
  0x8cf14: mov      x0, x27
  0x8cf18: bl       #0xaef60  ; objc: frame
  0x8cf1c: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8cf20: mov      x29, x29
  0x8cf24: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cf28: mov      x23, x0
  0x8cf2c: mov      x0, x27
  0x8cf30: bl       #0xacf00  ; objc: bounds
  0x8cf34: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8cf38: mov      x29, x29
  0x8cf3c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cf40: mov      x24, x0
  0x8cf44: add      x8, sp, #0x100
  0x8cf48: mov      x0, x27
  0x8cf4c: bl       #0xb8980  ; objc: transform
  0x8cf50: add      x0, sp, #0x100
  0x8cf54: bl       #0xab354  ; objc: _NSStringFromCGAffineTransform
  0x8cf58: mov      x29, x29
  0x8cf5c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cf60: mov      x25, x0
  0x8cf64: adrp     x8, #0xf9000
  0x8cf68: ldrsw    x21, [x8, #0x86c]
  0x8cf6c: ldr      x0, [x27, x21]  ; classref NSNumberFormatter
  0x8cf70: bl       #0xb1d00  ; objc: path
  0x8cf74: cbz      x0, #0x8cf88
  0x8cf78: ldr      x0, [x27, x21]
  0x8cf7c: bl       #0xb1d00  ; objc: path
  0x8cf80: bl       #0xab0a4  ; objc: _CGPathGetBoundingBox
  0x8cf84: b        #0x8cf98
  0x8cf88: adrp     x8, #0xdc000
  0x8cf8c: ldr      x8, [x8, #0x918]  ; classref _CGRectZero
  0x8cf90: ldp      d0, d1, [x8]
  0x8cf94: ldp      d2, d3, [x8, #0x10]
  0x8cf98: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8cf9c: mov      x29, x29
  0x8cfa0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cfa4: mov      x26, x0
  0x8cfa8: adrp     x8, #0xf9000
  0x8cfac: ldrsw    x28, [x8, #0x888]
  0x8cfb0: ldr      x0, [x27, x28]  ; classref NSNumberFormatter
  0x8cfb4: bl       #0xb1d00  ; objc: path
  0x8cfb8: cbz      x0, #0x8cfcc
  0x8cfbc: ldr      x0, [x27, x28]
  0x8cfc0: bl       #0xb1d00  ; objc: path
  0x8cfc4: bl       #0xab0a4  ; objc: _CGPathGetBoundingBox
  0x8cfc8: b        #0x8cfdc
  0x8cfcc: adrp     x8, #0xdc000
  0x8cfd0: ldr      x8, [x8, #0x918]  ; classref _CGRectZero
  0x8cfd4: ldp      d0, d1, [x8]
  0x8cfd8: ldp      d2, d3, [x8, #0x10]
  0x8cfdc: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8cfe0: mov      x29, x29
  0x8cfe4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8cfe8: mov      x19, x0
  0x8cfec: stp      x26, x0, [sp, #0x40]
  0x8cff0: stp      x24, x25, [sp, #0x30]
  0x8cff4: stp      x22, x23, [sp, #0x20]
  0x8cff8: adrp     x2, #0xe5000
  0x8cffc: add      x2, x2, #0x548  ; CFSTR "[CLOCK-GEOMETRY] %.6f reason=%@ view=%p os=%@ window=%p frame=%@ bounds=%@ transform=%@ glyphBounds=%@ specularPathBounds=%@
"
  0x8d000: stp      x27, x20, [sp, #0x10]
  0x8d004: ldr      x8, [sp, #0xa0]
  0x8d008: str      x8, [sp, #8]
  0x8d00c: str      d8, [sp]
  0x8d010: ldr      x0, [sp, #0xe8]
  0x8d014: bl       #0xb7ea0  ; objc: stringWithFormat:
  0x8d018: mov      x29, x29
  0x8d01c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d020: str      x0, [sp, #0xb0]
  0x8d024: mov      x0, x19
  0x8d028: bl       #0xab994  ; objc: _objc_release
  0x8d02c: mov      x0, x26
  0x8d030: bl       #0xab994  ; objc: _objc_release
  0x8d034: mov      x0, x25
  0x8d038: bl       #0xab994  ; objc: _objc_release
  0x8d03c: mov      x0, x24
  0x8d040: bl       #0xab994  ; objc: _objc_release
  0x8d044: mov      x0, x23
  0x8d048: bl       #0xab994  ; objc: _objc_release
  0x8d04c: mov      x0, x22
  0x8d050: bl       #0xab994  ; objc: _objc_release
  0x8d054: mov      x0, x20
  0x8d058: bl       #0xab994  ; objc: _objc_release
  0x8d05c: ldr      x0, [sp, #0xf0]
  0x8d060: bl       #0xab994  ; objc: _objc_release
  0x8d064: mov      x0, x27
  0x8d068: bl       #0xb0680  ; objc: layer
  0x8d06c: mov      x29, x29
  0x8d070: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d074: mov      x19, x0
  0x8d078: stur     x0, [x29, #-0xc0]
  0x8d07c: adrp     x8, #0xf9000
  0x8d080: ldrsw    x8, [x8, #0x868]
  0x8d084: ldr      x0, [x27, x8]  ; classref NSNumberFormatter
  0x8d088: bl       #0xb0680  ; objc: layer
  0x8d08c: mov      x29, x29
  0x8d090: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d094: mov      x20, x0
  0x8d098: ldr      x8, [x27, x21]
  0x8d09c: stp      x0, x8, [x29, #-0xb8]
  0x8d0a0: adrp     x8, #0xf9000
  0x8d0a4: ldrsw    x8, [x8, #0x870]
  0x8d0a8: ldr      x0, [x27, x8]  ; classref NSNumberFormatter
  0x8d0ac: bl       #0xb0680  ; objc: layer
  0x8d0b0: mov      x29, x29
  0x8d0b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d0b8: mov      x21, x0
  0x8d0bc: stur     x0, [x29, #-0xa8]
  0x8d0c0: ldr      x8, [sp, #0xf8]
  0x8d0c4: ldr      x0, [x27, x8]
  0x8d0c8: bl       #0xb0680  ; objc: layer
  0x8d0cc: mov      x29, x29
  0x8d0d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d0d4: mov      x22, x0
  0x8d0d8: stur     x0, [x29, #-0xa0]
  0x8d0dc: adrp     x8, #0xf9000
  0x8d0e0: ldrsw    x8, [x8, #0x874]
  0x8d0e4: ldr      x0, [x27, x8]  ; classref NSNumberFormatter
  0x8d0e8: bl       #0xb0680  ; objc: layer
  0x8d0ec: mov      x29, x29
  0x8d0f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d0f4: mov      x23, x0
  0x8d0f8: ldr      x8, [x27, x28]
  0x8d0fc: stp      x0, x8, [x29, #-0x98]
  0x8d100: adrp     x8, #0xf9000
  0x8d104: ldrsw    x8, [x8, #0x88c]
  0x8d108: ldr      x0, [x27, x8]  ; classref NSNumberFormatter
  0x8d10c: bl       #0xb0680  ; objc: layer
  0x8d110: mov      x29, x29
  0x8d114: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d118: mov      x24, x0
  0x8d11c: stur     x0, [x29, #-0x88]
  0x8d120: adrp     x8, #0xf8000
  0x8d124: ldr      x0, [x8, #0xde8]  ; classref NSArray
  0x8d128: sub      x2, x29, #0xc0
  0x8d12c: mov      w3, #8
  0x8d130: bl       #0xac8a0  ; objc: arrayWithObjects:count:
  0x8d134: mov      x29, x29
  0x8d138: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d13c: mov      x25, x0
  0x8d140: mov      x0, x24
  0x8d144: bl       #0xab994  ; objc: _objc_release
  0x8d148: mov      x0, x23
  0x8d14c: bl       #0xab994  ; objc: _objc_release
  0x8d150: mov      x0, x22
  0x8d154: bl       #0xab994  ; objc: _objc_release
  0x8d158: mov      x0, x21
  0x8d15c: bl       #0xab994  ; objc: _objc_release
  0x8d160: mov      x0, x20
  0x8d164: bl       #0xab994  ; objc: _objc_release
  0x8d168: mov      x0, x19
  0x8d16c: bl       #0xab994  ; objc: _objc_release
  0x8d170: mov      x0, x25
  0x8d174: bl       #0xadd80  ; objc: count
  0x8d178: str      x25, [sp, #0xa8]
  0x8d17c: cbz      x0, #0x8d464
  0x8d180: mov      x19, #0
  0x8d184: mov      x0, x25
  0x8d188: mov      x2, x19
  0x8d18c: bl       #0xb17c0  ; objc: objectAtIndexedSubscript:
  0x8d190: mov      x29, x29
  0x8d194: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d198: mov      x26, x0
  0x8d19c: bl       #0xb21a0  ; objc: presentationLayer
  0x8d1a0: mov      x29, x29
  0x8d1a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d1a8: mov      x27, x0
  0x8d1ac: adrp     x0, #0xe7000
  0x8d1b0: add      x0, x0, #0x6f8  ; classref NSConstantArray
  0x8d1b4: str      x19, [sp, #0xd0]
  0x8d1b8: mov      x2, x19
  0x8d1bc: bl       #0xb17c0  ; objc: objectAtIndexedSubscript:
  0x8d1c0: mov      x29, x29
  0x8d1c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d1c8: str      x0, [sp, #0xe8]
  0x8d1cc: mov      x0, x26
  0x8d1d0: bl       #0xb8040  ; objc: superlayer
  0x8d1d4: mov      x29, x29
  0x8d1d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d1dc: str      x0, [sp, #0xf8]
  0x8d1e0: mov      x0, x26
  0x8d1e4: bl       #0xaef60  ; objc: frame
  0x8d1e8: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d1ec: mov      x29, x29
  0x8d1f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d1f4: str      x0, [sp, #0xf0]
  0x8d1f8: mov      x0, x26
  0x8d1fc: bl       #0xacf00  ; objc: bounds
  0x8d200: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d204: mov      x29, x29
  0x8d208: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d20c: str      x0, [sp, #0xe0]
  0x8d210: mov      x0, x26
  0x8d214: bl       #0xb1fc0  ; objc: position
  0x8d218: bl       #0xab364  ; objc: _NSStringFromCGPoint
  0x8d21c: mov      x29, x29
  0x8d220: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d224: str      x0, [sp, #0xd8]
  0x8d228: mov      x0, x26
  0x8d22c: bl       #0xac4a0  ; objc: anchorPoint
  0x8d230: bl       #0xab364  ; objc: _NSStringFromCGPoint
  0x8d234: mov      x29, x29
  0x8d238: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d23c: mov      x25, x0
  0x8d240: adrp     x8, #0xf8000
  0x8d244: ldr      x19, [x8, #0xe18]  ; classref NSValue
  0x8d248: cbz      x26, #0x8d25c
  0x8d24c: add      x8, sp, #0x100
  0x8d250: mov      x0, x26
  0x8d254: bl       #0xb8980  ; objc: transform
  0x8d258: b        #0x8d270
  0x8d25c: movi     v0.2d, #0000000000000000
  0x8d260: stp      q0, q0, [sp, #0x160]
  0x8d264: stp      q0, q0, [sp, #0x140]
  0x8d268: stp      q0, q0, [sp, #0x120]
  0x8d26c: stp      q0, q0, [sp, #0x100]
  0x8d270: add      x2, sp, #0x100
  0x8d274: mov      x0, x19
  0x8d278: bl       #0xb9040  ; objc: valueWithCATransform3D:
  0x8d27c: mov      x29, x29
  0x8d280: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d284: mov      x19, x0
  0x8d288: mov      x0, x26
  0x8d28c: bl       #0xb1880  ; objc: opacity
  0x8d290: fmov     s9, s0
  0x8d294: mov      x0, x26
  0x8d298: bl       #0xb0240  ; objc: isHidden
  0x8d29c: str      x0, [sp, #0xb8]
  0x8d2a0: mov      x0, x26
  0x8d2a4: bl       #0xb0fc0  ; objc: masksToBounds
  0x8d2a8: str      x0, [sp, #0xc8]
  0x8d2ac: mov      x0, x26
  0x8d2b0: bl       #0xb0f60  ; objc: mask
  0x8d2b4: mov      x29, x29
  0x8d2b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d2bc: mov      x22, x0
  0x8d2c0: mov      x0, x26
  0x8d2c4: bl       #0xada40  ; objc: contentsScale
  0x8d2c8: fmov     d8, d0
  0x8d2cc: mov      x0, x26
  0x8d2d0: bl       #0xada20  ; objc: contentsRect
  0x8d2d4: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d2d8: mov      x29, x29
  0x8d2dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d2e0: mov      x23, x0
  0x8d2e4: mov      x0, x27
  0x8d2e8: bl       #0xaef60  ; objc: frame
  0x8d2ec: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d2f0: mov      x29, x29
  0x8d2f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d2f8: mov      x21, x0
  0x8d2fc: mov      x0, x27
  0x8d300: bl       #0xacf00  ; objc: bounds
  0x8d304: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d308: mov      x29, x29
  0x8d30c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d310: mov      x24, x0
  0x8d314: mov      x0, x27
  0x8d318: bl       #0xb1fc0  ; objc: position
  0x8d31c: bl       #0xab364  ; objc: _NSStringFromCGPoint
  0x8d320: mov      x29, x29
  0x8d324: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d328: mov      x28, x0
  0x8d32c: adrp     x8, #0xf8000
  0x8d330: ldr      x20, [x8, #0xe18]  ; classref NSValue
  0x8d334: str      x27, [sp, #0xc0]
  0x8d338: cbz      x27, #0x8d34c
  0x8d33c: add      x8, sp, #0x100
  0x8d340: mov      x0, x27
  0x8d344: bl       #0xb8980  ; objc: transform
  0x8d348: b        #0x8d360
  0x8d34c: movi     v0.2d, #0000000000000000
  0x8d350: stp      q0, q0, [sp, #0x160]
  0x8d354: stp      q0, q0, [sp, #0x140]
  0x8d358: stp      q0, q0, [sp, #0x120]
  0x8d35c: stp      q0, q0, [sp, #0x100]
  0x8d360: fcvt     d9, s9
  0x8d364: add      x2, sp, #0x100
  0x8d368: mov      x0, x20
  0x8d36c: bl       #0xb9040  ; objc: valueWithCATransform3D:
  0x8d370: mov      x29, x29
  0x8d374: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d378: mov      x20, x0
  0x8d37c: stp      x28, x0, [sp, #0x80]
  0x8d380: stp      x21, x24, [sp, #0x70]
  0x8d384: str      x23, [sp, #0x68]
  0x8d388: str      d8, [sp, #0x60]
  0x8d38c: ldr      x8, [sp, #0xc8]
  0x8d390: stp      x8, x22, [sp, #0x50]
  0x8d394: ldp      x0, x8, [sp, #0xb0]
  0x8d398: str      x8, [sp, #0x48]
  0x8d39c: str      d9, [sp, #0x40]
  0x8d3a0: stp      x25, x19, [sp, #0x30]
  0x8d3a4: str      x25, [sp, #0xc8]
  0x8d3a8: ldp      x25, x27, [sp, #0xd8]
  0x8d3ac: stp      x27, x25, [sp, #0x20]
  0x8d3b0: ldp      x9, x8, [sp, #0xf0]
  0x8d3b4: stp      x8, x9, [sp, #0x10]
  0x8d3b8: str      x19, [sp, #0xb8]
  0x8d3bc: ldr      x19, [sp, #0xe8]
  0x8d3c0: stp      x19, x26, [sp]
  0x8d3c4: adrp     x2, #0xe5000
  0x8d3c8: add      x2, x2, #0x628  ; CFSTR " %@ layer=%p parent=%p frame=%@ bounds=%@ position=%@ anchor=%@ transform=%@ opacity=%g hidden=%d masks=%d mask=%p contentsScale=%g contentsRect=%@ presentationFrame=%@ presentationBounds=%@ presentationPosition=%@ presentationTransform=%@
"
  0x8d3cc: bl       #0xac660  ; objc: appendFormat:
  0x8d3d0: mov      x0, x20
  0x8d3d4: bl       #0xab994  ; objc: _objc_release
  0x8d3d8: mov      x0, x28
  0x8d3dc: bl       #0xab994  ; objc: _objc_release
  0x8d3e0: mov      x0, x24
  0x8d3e4: bl       #0xab994  ; objc: _objc_release
  0x8d3e8: mov      x0, x21
  0x8d3ec: bl       #0xab994  ; objc: _objc_release
  0x8d3f0: mov      x0, x23
  0x8d3f4: bl       #0xab994  ; objc: _objc_release
  0x8d3f8: mov      x0, x22
  0x8d3fc: bl       #0xab994  ; objc: _objc_release
  0x8d400: ldr      x0, [sp, #0xb8]
  0x8d404: bl       #0xab994  ; objc: _objc_release
  0x8d408: ldr      x0, [sp, #0xc8]
  0x8d40c: bl       #0xab994  ; objc: _objc_release
  0x8d410: mov      x0, x25
  0x8d414: bl       #0xab994  ; objc: _objc_release
  0x8d418: mov      x0, x27
  0x8d41c: bl       #0xab994  ; objc: _objc_release
  0x8d420: ldr      x0, [sp, #0xf0]
  0x8d424: bl       #0xab994  ; objc: _objc_release
  0x8d428: ldr      x0, [sp, #0xf8]
  0x8d42c: bl       #0xab994  ; objc: _objc_release
  0x8d430: mov      x0, x19
  0x8d434: bl       #0xab994  ; objc: _objc_release
  0x8d438: ldr      x0, [sp, #0xc0]
  0x8d43c: bl       #0xab994  ; objc: _objc_release
  0x8d440: mov      x0, x26
  0x8d444: bl       #0xab994  ; objc: _objc_release
  0x8d448: ldr      x19, [sp, #0xd0]
  0x8d44c: add      x19, x19, #1
  0x8d450: ldr      x25, [sp, #0xa8]
  0x8d454: mov      x0, x25
  0x8d458: bl       #0xadd80  ; objc: count
  0x8d45c: cmp      x19, x0
  0x8d460: b.lo     #0x8d184
  0x8d464: adrp     x8, #0xf8000
  0x8d468: ldr      x19, [x8, #0xd40]  ; classref NSMutableArray
  0x8d46c: ldr      x0, [sp, #0x98]
  0x8d470: bl       #0xb0680  ; objc: layer
  0x8d474: mov      x29, x29
  0x8d478: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d47c: mov      x20, x0
  0x8d480: bl       #0xb7fa0  ; objc: sublayers
  0x8d484: mov      x29, x29
  0x8d488: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d48c: mov      x21, x0
  0x8d490: adrp     x8, #0xdc000
  0x8d494: ldr      x8, [x8, #0x7e8]  ; classref ___NSArray0__struct
  0x8d498: cmp      x0, #0
  0x8d49c: csel     x2, x8, x0, eq
  0x8d4a0: mov      x0, x19
  0x8d4a4: bl       #0xac820  ; objc: arrayWithArray:
  0x8d4a8: mov      x29, x29
  0x8d4ac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d4b0: mov      x26, x0
  0x8d4b4: mov      x0, x21
  0x8d4b8: bl       #0xab994  ; objc: _objc_release
  0x8d4bc: mov      x0, x20
  0x8d4c0: bl       #0xab994  ; objc: _objc_release
  0x8d4c4: mov      x0, x26
  0x8d4c8: bl       #0xadd80  ; objc: count
  0x8d4cc: cbz      x0, #0x8d6ec
  0x8d4d0: mov      w24, #0x29
  0x8d4d4: str      x26, [sp, #0xe0]
  0x8d4d8: subs     x24, x24, #1
  0x8d4dc: b.eq     #0x8d6ec
  0x8d4e0: mov      x0, x26
  0x8d4e4: bl       #0xb05a0  ; objc: lastObject
  0x8d4e8: mov      x29, x29
  0x8d4ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d4f0: mov      x20, x0
  0x8d4f4: mov      x0, x26
  0x8d4f8: bl       #0xb2840  ; objc: removeLastObject
  0x8d4fc: mov      x0, x20
  0x8d500: bl       #0xb21a0  ; objc: presentationLayer
  0x8d504: mov      x29, x29
  0x8d508: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d50c: mov      x21, x0
  0x8d510: mov      x0, x20
  0x8d514: bl       #0xab954  ; objc: _objc_opt_class
  0x8d518: bl       #0xab394  ; objc: _NSStringFromClass
  0x8d51c: mov      x29, x29
  0x8d520: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d524: mov      x19, x0
  0x8d528: mov      x0, x20
  0x8d52c: bl       #0xb8040  ; objc: superlayer
  0x8d530: mov      x29, x29
  0x8d534: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d538: mov      x26, x0
  0x8d53c: mov      x0, x20
  0x8d540: bl       #0xaef60  ; objc: frame
  0x8d544: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d548: mov      x29, x29
  0x8d54c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d550: mov      x25, x0
  0x8d554: mov      x0, x20
  0x8d558: bl       #0xacf00  ; objc: bounds
  0x8d55c: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d560: mov      x29, x29
  0x8d564: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d568: str      x0, [sp, #0xf8]
  0x8d56c: mov      x0, x20
  0x8d570: bl       #0xb1fc0  ; objc: position
  0x8d574: bl       #0xab364  ; objc: _NSStringFromCGPoint
  0x8d578: mov      x29, x29
  0x8d57c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d580: mov      x27, x0
  0x8d584: adrp     x8, #0xf8000
  0x8d588: ldr      x28, [x8, #0xe18]  ; classref NSValue
  0x8d58c: str      x24, [sp, #0xf0]
  0x8d590: mov      x22, x19
  0x8d594: cbz      x20, #0x8d5a8
  0x8d598: add      x8, sp, #0x100
  0x8d59c: mov      x0, x20
  0x8d5a0: bl       #0xb8980  ; objc: transform
  0x8d5a4: b        #0x8d5bc
  0x8d5a8: movi     v0.2d, #0000000000000000
  0x8d5ac: stp      q0, q0, [sp, #0x160]
  0x8d5b0: stp      q0, q0, [sp, #0x140]
  0x8d5b4: stp      q0, q0, [sp, #0x120]
  0x8d5b8: stp      q0, q0, [sp, #0x100]
  0x8d5bc: add      x2, sp, #0x100
  0x8d5c0: mov      x0, x28
  0x8d5c4: bl       #0xb9040  ; objc: valueWithCATransform3D:
  0x8d5c8: mov      x29, x29
  0x8d5cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d5d0: mov      x28, x0
  0x8d5d4: mov      x0, x21
  0x8d5d8: bl       #0xaef60  ; objc: frame
  0x8d5dc: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d5e0: mov      x29, x29
  0x8d5e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d5e8: mov      x19, x0
  0x8d5ec: mov      x0, x21
  0x8d5f0: bl       #0xacf00  ; objc: bounds
  0x8d5f4: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d5f8: mov      x29, x29
  0x8d5fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d600: mov      x23, x0
  0x8d604: mov      x0, x20
  0x8d608: bl       #0xaec40  ; objc: filters
  0x8d60c: mov      x29, x29
  0x8d610: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d614: str      x21, [sp, #0xe8]
  0x8d618: mov      x21, x0
  0x8d61c: stp      x23, x0, [sp, #0x40]
  0x8d620: stp      x28, x19, [sp, #0x30]
  0x8d624: str      x27, [sp, #0x28]
  0x8d628: mov      x24, x27
  0x8d62c: ldr      x27, [sp, #0xf8]
  0x8d630: stp      x25, x27, [sp, #0x18]
  0x8d634: stp      x22, x26, [sp, #8]
  0x8d638: str      x20, [sp]
  0x8d63c: ldr      x0, [sp, #0xb0]
  0x8d640: adrp     x2, #0xe5000
  0x8d644: add      x2, x2, #0x648  ; CFSTR " internal=%p class=%@ parent=%p frame=%@ bounds=%@ position=%@ transform=%@ presentationFrame=%@ presentationBounds=%@ filters=%@
"
  0x8d648: bl       #0xac660  ; objc: appendFormat:
  0x8d64c: mov      x0, x21
  0x8d650: bl       #0xab994  ; objc: _objc_release
  0x8d654: mov      x0, x23
  0x8d658: bl       #0xab994  ; objc: _objc_release
  0x8d65c: mov      x0, x19
  0x8d660: bl       #0xab994  ; objc: _objc_release
  0x8d664: mov      x0, x28
  0x8d668: bl       #0xab994  ; objc: _objc_release
  0x8d66c: mov      x0, x24
  0x8d670: bl       #0xab994  ; objc: _objc_release
  0x8d674: mov      x0, x27
  0x8d678: bl       #0xab994  ; objc: _objc_release
  0x8d67c: mov      x0, x25
  0x8d680: bl       #0xab994  ; objc: _objc_release
  0x8d684: mov      x0, x26
  0x8d688: bl       #0xab994  ; objc: _objc_release
  0x8d68c: mov      x0, x22
  0x8d690: bl       #0xab994  ; objc: _objc_release
  0x8d694: mov      x0, x20
  0x8d698: bl       #0xb7fa0  ; objc: sublayers
  0x8d69c: mov      x29, x29
  0x8d6a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d6a4: mov      x19, x0
  0x8d6a8: cmp      x0, #0
  0x8d6ac: adrp     x8, #0xdc000
  0x8d6b0: ldr      x8, [x8, #0x7e8]  ; classref ___NSArray0__struct
  0x8d6b4: csel     x2, x8, x0, eq
  0x8d6b8: ldr      x26, [sp, #0xe0]
  0x8d6bc: mov      x0, x26
  0x8d6c0: bl       #0xac1e0  ; objc: addObjectsFromArray:
  0x8d6c4: mov      x0, x19
  0x8d6c8: bl       #0xab994  ; objc: _objc_release
  0x8d6cc: ldr      x0, [sp, #0xe8]
  0x8d6d0: bl       #0xab994  ; objc: _objc_release
  0x8d6d4: mov      x0, x20
  0x8d6d8: bl       #0xab994  ; objc: _objc_release
  0x8d6dc: mov      x0, x26
  0x8d6e0: bl       #0xadd80  ; objc: count
  0x8d6e4: ldr      x24, [sp, #0xf0]
  0x8d6e8: cbnz     x0, #0x8d4d8
  0x8d6ec: ldr      x0, [sp, #0x98]
  0x8d6f0: bl       #0xb8060  ; objc: superview
  0x8d6f4: mov      x29, x29
  0x8d6f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d6fc: ldr      x25, [sp, #0xb0]
  0x8d700: cbz      x0, #0x8d7dc
  0x8d704: mov      x19, x0
  0x8d708: adrp     x20, #0xe5000
  0x8d70c: add      x20, x20, #0x668  ; CFSTR " ancestor=%p class=%@ frame=%@ bounds=%@ transform=%@ clips=%d
"
  0x8d710: mov      x0, x19
  0x8d714: bl       #0xab954  ; objc: _objc_opt_class
  0x8d718: bl       #0xab394  ; objc: _NSStringFromClass
  0x8d71c: mov      x29, x29
  0x8d720: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d724: mov      x21, x0
  0x8d728: mov      x0, x19
  0x8d72c: bl       #0xaef60  ; objc: frame
  0x8d730: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d734: mov      x29, x29
  0x8d738: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d73c: mov      x22, x0
  0x8d740: mov      x0, x19
  0x8d744: bl       #0xacf00  ; objc: bounds
  0x8d748: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x8d74c: mov      x29, x29
  0x8d750: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d754: mov      x23, x0
  0x8d758: add      x8, sp, #0x100
  0x8d75c: mov      x0, x19
  0x8d760: bl       #0xb8980  ; objc: transform
  0x8d764: add      x0, sp, #0x100
  0x8d768: bl       #0xab354  ; objc: _NSStringFromCGAffineTransform
  0x8d76c: mov      x29, x29
  0x8d770: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d774: mov      x24, x0
  0x8d778: mov      x0, x19
  0x8d77c: bl       #0xad320  ; objc: clipsToBounds
  0x8d780: stp      x24, x0, [sp, #0x20]
  0x8d784: stp      x22, x23, [sp, #0x10]
  0x8d788: stp      x19, x21, [sp]
  0x8d78c: mov      x0, x25
  0x8d790: mov      x2, x20
  0x8d794: bl       #0xac660  ; objc: appendFormat:
  0x8d798: mov      x0, x24
  0x8d79c: bl       #0xab994  ; objc: _objc_release
  0x8d7a0: mov      x0, x23
  0x8d7a4: bl       #0xab994  ; objc: _objc_release
  0x8d7a8: mov      x0, x22
  0x8d7ac: bl       #0xab994  ; objc: _objc_release
  0x8d7b0: mov      x0, x21
  0x8d7b4: bl       #0xab994  ; objc: _objc_release
  0x8d7b8: mov      x0, x19
  0x8d7bc: bl       #0xb8060  ; objc: superview
  0x8d7c0: mov      x29, x29
  0x8d7c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8d7c8: mov      x21, x0
  0x8d7cc: mov      x0, x19
  0x8d7d0: bl       #0xab994  ; objc: _objc_release
  0x8d7d4: mov      x19, x21
  0x8d7d8: cbnz     x21, #0x8d710
  0x8d7dc: str      x25, [sp]
  0x8d7e0: adrp     x0, #0xe0000
  0x8d7e4: add      x0, x0, #0x328  ; CFSTR "%@"
  0x8d7e8: bl       #0xa9604  ; -> _LGLog
  0x8d7ec: mov      x0, x26
  0x8d7f0: bl       #0xab994  ; objc: _objc_release
  0x8d7f4: ldr      x0, [sp, #0xa8]
  0x8d7f8: bl       #0xab994  ; objc: _objc_release
  0x8d7fc: mov      x0, x25
  0x8d800: bl       #0xab994  ; objc: _objc_release
  0x8d804: ldr      x21, [sp, #0xa0]
  0x8d808: mov      x0, x21
  0x8d80c: bl       #0xab994  ; objc: _objc_release
  0x8d810: ldur     x8, [x29, #-0x80]
  0x8d814: adrp     x9, #0xdc000
  0x8d818: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x8d81c: ldr      x9, [x9]
  0x8d820: cmp      x9, x8
  0x8d824: b.ne     #0x8d8a0
  0x8d828: add      sp, sp, #0x1d0
  0x8d82c: ldp      x29, x30, [sp, #0x70]
  0x8d830: ldp      x20, x19, [sp, #0x60]
  0x8d834: ldp      x22, x21, [sp, #0x50]
  0x8d838: ldp      x24, x23, [sp, #0x40]
  0x8d83c: ldp      x26, x25, [sp, #0x30]
  0x8d840: ldp      x28, x27, [sp, #0x20]
  0x8d844: ldp      d9, d8, [sp, #0x10]
  0x8d848: ldp      d11, d10, [sp], #0x80
  0x8d84c: retab    
  0x8d850: mov      w23, #0
  0x8d854: ldr      s1, [x24, #0x34]
  0x8d858: fmov     w9, s1
  0x8d85c: and      w9, w9, #0x7fffffff
  0x8d860: cmp      w9, w8
  0x8d864: b.gt     #0x8ce00
  0x8d868: fcmp     s0, #0.0
  0x8d86c: b.le     #0x8ce00
  0x8d870: fcmp     s1, #0.0
  0x8d874: b.le     #0x8ce00
  0x8d878: ldr      w8, [x24, #0x38]
  0x8d87c: sub      w8, w8, #1
  0x8d880: cmp      w8, #4
  0x8d884: cset     w8, lo
  0x8d888: movi     v2.2s, #0x45, lsl #24
  0x8d88c: fcmp     s1, s2
  0x8d890: fccmp    s0, s2, #2, ls
  0x8d894: cset     w9, ls
  0x8d898: and      w23, w9, w8
  0x8d89c: b        #0x8ce00
  0x8d8a0: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] layoutSubviews  types=v16@0:8  imp=0x8d89c entry=0x8d8a4
  0x8d8a4: pacibsp  
  0x8d8a8: sub      sp, sp, #0x30
  0x8d8ac: stp      x20, x19, [sp, #0x10]
  0x8d8b0: stp      x29, x30, [sp, #0x20]
  0x8d8b4: add      x29, sp, #0x20
  0x8d8b8: mov      x19, x0
  0x8d8bc: adrp     x8, #0xf9000
  0x8d8c0: ldr      x8, [x8, #0x218]  ; classref LGClockGlassView
  0x8d8c4: stp      x0, x8, [sp]
  0x8d8c8: adrp     x8, #0xf4000
  0x8d8cc: ldr      x1, [x8, #0xda8]  ; sel "layoutSubviews"
  0x8d8d0: mov      x0, sp
  0x8d8d4: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x8d8d8: mov      x0, x19
  0x8d8dc: bl       #0xb8bc0  ; objc: updateFieldOrientation
  0x8d8e0: adrp     x20, #0xf8000
  0x8d8e4: ldr      x0, [x20, #0xce0]  ; classref CATransaction
  0x8d8e8: bl       #0xacd00  ; objc: begin
  0x8d8ec: ldr      x0, [x20, #0xce0]
  0x8d8f0: mov      w2, #1
  0x8d8f4: bl       #0xb4080  ; objc: setDisableActions:
  0x8d8f8: mov      x0, x19
  0x8d8fc: bl       #0xacf00  ; objc: bounds
  0x8d900: adrp     x8, #0xf9000
  0x8d904: ldrsw    x8, [x8, #0x868]
  0x8d908: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d90c: bl       #0xb4580  ; objc: setFrame:
  0x8d910: mov      x0, x19
  0x8d914: bl       #0xacf00  ; objc: bounds
  0x8d918: adrp     x8, #0xf9000
  0x8d91c: ldrsw    x8, [x8, #0x884]
  0x8d920: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d924: bl       #0xb4580  ; objc: setFrame:
  0x8d928: mov      x0, x19
  0x8d92c: bl       #0xacf00  ; objc: bounds
  0x8d930: adrp     x8, #0xf9000
  0x8d934: ldrsw    x8, [x8, #0x86c]
  0x8d938: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d93c: bl       #0xb4580  ; objc: setFrame:
  0x8d940: mov      x0, x19
  0x8d944: bl       #0xacf00  ; objc: bounds
  0x8d948: adrp     x8, #0xf9000
  0x8d94c: ldrsw    x8, [x8, #0x870]
  0x8d950: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d954: bl       #0xb4580  ; objc: setFrame:
  0x8d958: mov      x0, x19
  0x8d95c: bl       #0xacf00  ; objc: bounds
  0x8d960: adrp     x8, #0xf9000
  0x8d964: ldrsw    x8, [x8, #0x880]
  0x8d968: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d96c: bl       #0xb4580  ; objc: setFrame:
  0x8d970: mov      x0, x19
  0x8d974: bl       #0xacf00  ; objc: bounds
  0x8d978: adrp     x8, #0xf9000
  0x8d97c: ldrsw    x8, [x8, #0x874]
  0x8d980: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d984: bl       #0xb4580  ; objc: setFrame:
  0x8d988: mov      x0, x19
  0x8d98c: bl       #0xacf00  ; objc: bounds
  0x8d990: adrp     x8, #0xf9000
  0x8d994: ldrsw    x8, [x8, #0x888]
  0x8d998: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d99c: bl       #0xb4580  ; objc: setFrame:
  0x8d9a0: mov      x0, x19
  0x8d9a4: bl       #0xacf00  ; objc: bounds
  0x8d9a8: adrp     x8, #0xf9000
  0x8d9ac: ldrsw    x8, [x8, #0x88c]
  0x8d9b0: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8d9b4: bl       #0xb4580  ; objc: setFrame:
  0x8d9b8: ldr      x0, [x20, #0xce0]
  0x8d9bc: bl       #0xad5a0  ; objc: commit
  0x8d9c0: adrp     x2, #0xe5000
  0x8d9c4: add      x2, x2, #0x508  ; CFSTR "layout"
  0x8d9c8: mov      x0, x19
  0x8d9cc: bl       #0xb0e00  ; objc: logClockGeometry:
  0x8d9d0: ldp      x29, x30, [sp, #0x20]
  0x8d9d4: ldp      x20, x19, [sp, #0x10]
  0x8d9d8: add      sp, sp, #0x30
  0x8d9dc: retab    

// == [inst] updateFieldOrientation  types=v16@0:8  imp=0x8d9d8 entry=0x8d9e0
  0x8d9e0: pacibsp  
  0x8d9e4: stp      d11, d10, [sp, #-0x60]!
  0x8d9e8: stp      d9, d8, [sp, #0x10]
  0x8d9ec: stp      x24, x23, [sp, #0x20]
  0x8d9f0: stp      x22, x21, [sp, #0x30]
  0x8d9f4: stp      x20, x19, [sp, #0x40]
  0x8d9f8: stp      x29, x30, [sp, #0x50]
  0x8d9fc: add      x29, sp, #0x50
  0x8da00: adrp     x8, #0xf9000
  0x8da04: ldrsw    x23, [x8, #0x890]
  0x8da08: ldr      x8, [x0, x23]  ; classref NSNumberFormatter
  0x8da0c: cbz      x8, #0x8db74
  0x8da10: mov      x19, x0
  0x8da14: adrp     x8, #0xf9000
  0x8da18: ldrsw    x8, [x8, #0x898]
  0x8da1c: ldrb     w8, [x0, x8]  ; classref NSNumberFormatter
  0x8da20: tbnz     w8, #0, #0x8db74
  0x8da24: mov      x0, x19
  0x8da28: bl       #0xb9660  ; objc: window
  0x8da2c: mov      x29, x29
  0x8da30: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8da34: cbz      x0, #0x8db74
  0x8da38: ldr      x8, [x19, x23]
  0x8da3c: add      x8, x8, #0x10
  0x8da40: ldapr    x20, [x8]
  0x8da44: adrp     x8, #0xf9000
  0x8da48: ldrsw    x8, [x8, #0x894]
  0x8da4c: ldr      x21, [x19, x8]  ; classref NSNumberFormatter
  0x8da50: bl       #0xab994  ; objc: _objc_release
  0x8da54: cmp      x20, x21
  0x8da58: b.ne     #0x8db74
  0x8da5c: mov      x0, x19
  0x8da60: bl       #0xb9660  ; objc: window
  0x8da64: mov      x29, x29
  0x8da68: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8da6c: mov      x21, x0
  0x8da70: bl       #0xb2e40  ; objc: screen
  0x8da74: mov      x29, x29
  0x8da78: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8da7c: mov      x22, x0
  0x8da80: bl       #0xaed00  ; objc: fixedCoordinateSpace
  0x8da84: mov      x29, x29
  0x8da88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8da8c: mov      x20, x0
  0x8da90: mov      x0, x22
  0x8da94: bl       #0xab994  ; objc: _objc_release
  0x8da98: mov      x0, x21
  0x8da9c: bl       #0xab994  ; objc: _objc_release
  0x8daa0: mov      x0, x19
  0x8daa4: bl       #0xacf00  ; objc: bounds
  0x8daa8: mov      x0, x19
  0x8daac: mov      x2, x20
  0x8dab0: bl       #0xadbc0  ; objc: convertPoint:toCoordinateSpace:
  0x8dab4: fmov     d8, d0
  0x8dab8: fmov     d9, d1
  0x8dabc: mov      x0, x19
  0x8dac0: bl       #0xacf00  ; objc: bounds
  0x8dac4: bl       #0xab124  ; objc: _CGRectGetMaxX
  0x8dac8: fmov     d10, d0
  0x8dacc: mov      x0, x19
  0x8dad0: bl       #0xacf00  ; objc: bounds
  0x8dad4: bl       #0xab174  ; objc: _CGRectGetMinY
  0x8dad8: fmov     d1, d0
  0x8dadc: mov      x0, x19
  0x8dae0: fmov     d0, d10
  0x8dae4: mov      x2, x20
  0x8dae8: bl       #0xadbc0  ; objc: convertPoint:toCoordinateSpace:
  0x8daec: fsub     d2, d0, d8
  0x8daf0: fsub     d3, d1, d9
  0x8daf4: fabd     d0, d0, d8
  0x8daf8: fabd     d1, d1, d9
  0x8dafc: fcmp     d2, #0.0
  0x8db00: mov      w8, #2
  0x8db04: csinc    w8, w8, wzr, mi
  0x8db08: fcmp     d3, #0.0
  0x8db0c: mov      w9, #4
  0x8db10: mov      w10, #3
  0x8db14: csel     w9, w10, w9, gt
  0x8db18: fcmp     d0, d1
  0x8db1c: csel     w8, w9, w8, lt
  0x8db20: ldr      x9, [x19, x23]
  0x8db24: add      x9, x9, #0x38
  0x8db28: swpal    w8, w9, [x9]
  0x8db2c: cmp      w9, w8
  0x8db30: b.eq     #0x8db44
  0x8db34: adrp     x8, #0xf9000
  0x8db38: ldrsw    x8, [x8, #0x880]
  0x8db3c: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8db40: bl       #0xb0960  ; objc: lgInvalidateFilterContents
  0x8db44: mov      x0, x20
  0x8db48: ldp      x29, x30, [sp, #0x50]
  0x8db4c: ldp      x20, x19, [sp, #0x40]
  0x8db50: ldp      x22, x21, [sp, #0x30]
  0x8db54: ldp      x24, x23, [sp, #0x20]
  0x8db58: ldp      d9, d8, [sp, #0x10]
  0x8db5c: ldp      d11, d10, [sp], #0x60
  0x8db60: autibsp  
  0x8db64: eor      x16, x30, x30, lsl #1
  0x8db68: tbz      x16, #0x3e, #0x8db70
  0x8db6c: brk      #0xc471
  0x8db70: b        #0xab994  ; objc: _objc_release
  0x8db74: ldp      x29, x30, [sp, #0x50]
  0x8db78: ldp      x20, x19, [sp, #0x40]
  0x8db7c: ldp      x22, x21, [sp, #0x30]
  0x8db80: ldp      x24, x23, [sp, #0x20]
  0x8db84: ldp      d9, d8, [sp, #0x10]
  0x8db88: ldp      d11, d10, [sp], #0x60
  0x8db8c: retab    

// == [inst] setClockColor:  types=@16@0:8  imp=0x8db88 entry=0x8db90
  0x8db90: pacibsp  
  0x8db94: sub      sp, sp, #0x90
  0x8db98: stp      d9, d8, [sp, #0x50]
  0x8db9c: stp      x22, x21, [sp, #0x60]
  0x8dba0: stp      x20, x19, [sp, #0x70]
  0x8dba4: stp      x29, x30, [sp, #0x80]
  0x8dba8: add      x29, sp, #0x80
  0x8dbac: mov      x21, x2
  0x8dbb0: mov      x20, x0
  0x8dbb4: mov      x0, x2
  0x8dbb8: bl       #0xab9a4  ; objc: _objc_retain
  0x8dbbc: mov      x19, x0
  0x8dbc0: adrp     x8, #0xf9000
  0x8dbc4: ldrsw    x22, [x8, #0x8b8]
  0x8dbc8: ldr      x0, [x20, x22]  ; classref NSNumberFormatter
  0x8dbcc: mov      x2, x19
  0x8dbd0: bl       #0xb0140  ; objc: isEqual:
  0x8dbd4: tbnz     w0, #0, #0x8dcb0
  0x8dbd8: add      x0, x20, x22
  0x8dbdc: mov      x1, x21
  0x8dbe0: bl       #0xaba14  ; objc: _objc_storeStrong
  0x8dbe4: stur     xzr, [x29, #-0x38]
  0x8dbe8: stp      xzr, xzr, [sp, #0x38]
  0x8dbec: mov      x8, #0x3ff0000000000000
  0x8dbf0: str      x8, [sp, #0x30]
  0x8dbf4: sub      x2, x29, #0x38
  0x8dbf8: add      x3, sp, #0x40
  0x8dbfc: add      x4, sp, #0x38
  0x8dc00: add      x5, sp, #0x30
  0x8dc04: mov      x0, x19
  0x8dc08: bl       #0xaf1e0  ; objc: getHue:saturation:brightness:alpha:
  0x8dc0c: ldr      d0, [sp, #0x30]
  0x8dc10: ldr      d1, [sp, #0x40]
  0x8dc14: fmov     d2, #1.00000000
  0x8dc18: fcmp     d1, d2
  0x8dc1c: fcsel    d1, d2, d1, gt
  0x8dc20: movi     d2, #0000000000000000
  0x8dc24: fmaxnm   d1, d1, d2
  0x8dc28: fsqrt    d1, d1
  0x8dc2c: adrp     x8, #0xc5000
  0x8dc30: ldr      d2, [x8, #0xa00]
  0x8dc34: adrp     x8, #0xc5000
  0x8dc38: ldr      d3, [x8, #0x9e8]
  0x8dc3c: fmadd    d1, d1, d3, d2
  0x8dc40: fmul     d0, d0, d1
  0x8dc44: mov      x0, x19
  0x8dc48: bl       #0xad4e0  ; objc: colorWithAlphaComponent:
  0x8dc4c: mov      x29, x29
  0x8dc50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8dc54: mov      x21, x0
  0x8dc58: adrp     x8, #0xf9000
  0x8dc5c: ldrsw    x22, [x8, #0x884]
  0x8dc60: ldr      x0, [x20, x22]  ; classref NSNumberFormatter
  0x8dc64: mov      x2, x21
  0x8dc68: bl       #0xb34e0  ; objc: setBackgroundColor:
  0x8dc6c: mov      x0, x21
  0x8dc70: bl       #0xab994  ; objc: _objc_release
  0x8dc74: ldr      d8, [sp, #0x30]
  0x8dc78: ldr      d9, [sp, #0x40]
  0x8dc7c: ldr      x0, [x20, x22]
  0x8dc80: bl       #0xacbe0  ; objc: backgroundColor
  0x8dc84: mov      x29, x29
  0x8dc88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8dc8c: mov      x21, x0
  0x8dc90: str      x0, [sp, #0x20]
  0x8dc94: stp      d8, d9, [sp, #0x10]
  0x8dc98: stp      x20, x19, [sp]
  0x8dc9c: adrp     x0, #0xe5000
  0x8dca0: add      x0, x0, #0x688  ; CFSTR "[ClockColor] glass view=%p input=%@ alpha=%.3f saturation=%.3f overlay=%@"
  0x8dca4: bl       #0xa9604  ; -> _LGLog
  0x8dca8: mov      x0, x21
  0x8dcac: bl       #0xab994  ; objc: _objc_release
  0x8dcb0: mov      x0, x19
  0x8dcb4: bl       #0xab994  ; objc: _objc_release
  0x8dcb8: ldp      x29, x30, [sp, #0x80]
  0x8dcbc: ldp      x20, x19, [sp, #0x70]
  0x8dcc0: ldp      x22, x21, [sp, #0x60]
  0x8dcc4: ldp      d9, d8, [sp, #0x50]
  0x8dcc8: add      sp, sp, #0x90
  0x8dccc: retab    

// == [inst] refreshAppearance  types=v16@0:8  imp=0x8dcc8 entry=0x8dcd0
  0x8dcd0: pacibsp  
  0x8dcd4: stp      d9, d8, [sp, #-0x40]!
  0x8dcd8: stp      x22, x21, [sp, #0x10]
  0x8dcdc: stp      x20, x19, [sp, #0x20]
  0x8dce0: stp      x29, x30, [sp, #0x30]
  0x8dce4: add      x29, sp, #0x30
  0x8dce8: mov      x19, x0
  0x8dcec: adrp     x0, #0xe5000
  0x8dcf0: add      x0, x0, #0x6a8  ; CFSTR "Clock.Blur"
  0x8dcf4: bl       #0x9ffdc  ; -> _LGGlassPreferenceValue
  0x8dcf8: mov      x29, x29
  0x8dcfc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8dd00: mov      x20, x0
  0x8dd04: adrp     x8, #0xf5000
  0x8dd08: ldr      x1, [x8, #0xe08]  ; sel "doubleValue"
  0x8dd0c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x8dd10: fmov     d8, #6.00000000
  0x8dd14: fmov     d0, #6.00000000
  0x8dd18: tbz      w0, #0, #0x8dd24
  0x8dd1c: mov      x0, x20
  0x8dd20: bl       #0xae620  ; objc: doubleValue
  0x8dd24: fmov     x8, d0
  0x8dd28: and      x8, x8, #0x7fffffffffffffff
  0x8dd2c: mov      x9, #0x7ff0000000000000
  0x8dd30: cmp      x8, x9
  0x8dd34: fcsel    d0, d0, d8, lt
  0x8dd38: movi     d1, #0000000000000000
  0x8dd3c: fmaxnm   d0, d0, d1
  0x8dd40: mov      x8, #0x4049000000000000
  0x8dd44: fmov     d1, x8
  0x8dd48: fcmp     d0, d1
  0x8dd4c: fcsel    d0, d1, d0, gt
  0x8dd50: adrp     x8, #0xf9000
  0x8dd54: ldrsw    x21, [x8, #0x870]
  0x8dd58: ldr      x0, [x19, x21]  ; classref NSNumberFormatter
  0x8dd5c: bl       #0xb3620  ; objc: setBlurRadius:
  0x8dd60: ldr      x0, [x19, x21]
  0x8dd64: bl       #0xace00  ; objc: blurRadius
  0x8dd68: fcmp     d0, #0.0
  0x8dd6c: cset     w2, ls
  0x8dd70: ldr      x0, [x19, x21]
  0x8dd74: bl       #0xb4940  ; objc: setHidden:
  0x8dd78: ldr      x0, [x19, x21]
  0x8dd7c: bl       #0xac760  ; objc: applyFilters
  0x8dd80: adrp     x8, #0xf9000
  0x8dd84: ldrsw    x8, [x8, #0x880]
  0x8dd88: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8dd8c: bl       #0xac760  ; objc: applyFilters
  0x8dd90: mov      x0, x20
  0x8dd94: ldp      x29, x30, [sp, #0x30]
  0x8dd98: ldp      x20, x19, [sp, #0x20]
  0x8dd9c: ldp      x22, x21, [sp, #0x10]
  0x8dda0: ldp      d9, d8, [sp], #0x40
  0x8dda4: autibsp  
  0x8dda8: eor      x16, x30, x30, lsl #1
  0x8ddac: tbz      x16, #0x3e, #0x8ddb4
  0x8ddb0: brk      #0xc471
  0x8ddb4: b        #0xab994  ; objc: _objc_release
  0x8ddb8: adrp     x8, #0xf9000
  0x8ddbc: ldrsw    x8, [x8, #0x890]
  0x8ddc0: ldr      x10, [x0, x8]  ; classref NSNumberFormatter
  0x8ddc4: cbz      x10, #0x8de0c
  0x8ddc8: adrp     x9, #0xf9000
  0x8ddcc: ldrsw    x9, [x9, #0x89c]
  0x8ddd0: ldr      x11, [x0, x9]  ; classref NSNumberFormatter
  0x8ddd4: cbz      x11, #0x8de0c
  0x8ddd8: add      x10, x10, #0x10
  0x8dddc: ldapr    x10, [x10]
  0x8dde0: adrp     x11, #0xf9000
  0x8dde4: ldrsw    x11, [x11, #0x894]
  0x8dde8: ldr      x11, [x0, x11]  ; classref NSNumberFormatter
  0x8ddec: cmp      x10, x11
  0x8ddf0: b.ne     #0x8de0c
  0x8ddf4: ldr      x8, [x0, x8]
  0x8ddf8: add      x8, x8, #0x20
  0x8ddfc: ldapr    x8, [x8]
  0x8de00: ldr      x9, [x0, x9]
  0x8de04: cmp      x8, x9
  0x8de08: b.hs     #0x8de14
  0x8de0c: mov      w0, #0
  0x8de10: ret      
  0x8de14: adrp     x8, #0xf9000
  0x8de18: ldrsw    x8, [x8, #0x880]
  0x8de1c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x8de20: b        #0xb0900  ; objc: lgFilterAttached
  0x8de24: adrp     x8, #0xf9000
  0x8de28: ldrsw    x8, [x8, #0x898]
  0x8de2c: ldrb     w9, [x0, x8]  ; classref NSNumberFormatter
  0x8de30: tbnz     w9, #0, #0x8df08

// == [inst] fieldReady  types=B16@0:8  imp=0x8ddb0 entry=0x8ddb8
  0x8ddb8: adrp     x8, #0xf9000
  0x8ddbc: ldrsw    x8, [x8, #0x890]
  0x8ddc0: ldr      x10, [x0, x8]  ; classref NSNumberFormatter
  0x8ddc4: cbz      x10, #0x8de0c
  0x8ddc8: adrp     x9, #0xf9000
  0x8ddcc: ldrsw    x9, [x9, #0x89c]
  0x8ddd0: ldr      x11, [x0, x9]  ; classref NSNumberFormatter
  0x8ddd4: cbz      x11, #0x8de0c
  0x8ddd8: add      x10, x10, #0x10
  0x8dddc: ldapr    x10, [x10]
  0x8dde0: adrp     x11, #0xf9000
  0x8dde4: ldrsw    x11, [x11, #0x894]
  0x8dde8: ldr      x11, [x0, x11]  ; classref NSNumberFormatter
  0x8ddec: cmp      x10, x11
  0x8ddf0: b.ne     #0x8de0c
  0x8ddf4: ldr      x8, [x0, x8]
  0x8ddf8: add      x8, x8, #0x20
  0x8ddfc: ldapr    x8, [x8]
  0x8de00: ldr      x9, [x0, x9]
  0x8de04: cmp      x8, x9
  0x8de08: b.hs     #0x8de14
  0x8de0c: mov      w0, #0
  0x8de10: ret      
  0x8de14: adrp     x8, #0xf9000
  0x8de18: ldrsw    x8, [x8, #0x880]
  0x8de1c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x8de20: b        #0xb0900  ; objc: lgFilterAttached
  0x8de24: adrp     x8, #0xf9000
  0x8de28: ldrsw    x8, [x8, #0x898]
  0x8de2c: ldrb     w9, [x0, x8]  ; classref NSNumberFormatter
  0x8de30: tbnz     w9, #0, #0x8df08

// == [inst] invalidateField  types=v16@0:8  imp=0x8de1c entry=0x8de24
  0x8de24: adrp     x8, #0xf9000
  0x8de28: ldrsw    x8, [x8, #0x898]
  0x8de2c: ldrb     w9, [x0, x8]  ; classref NSNumberFormatter
  0x8de30: tbnz     w9, #0, #0x8df08

// == [inst] dealloc  types=v16@0:8  imp=0x8df40 entry=0x8df48
  0x8df48: pacibsp  
  0x8df4c: sub      sp, sp, #0x30
  0x8df50: stp      x20, x19, [sp, #0x10]
  0x8df54: stp      x29, x30, [sp, #0x20]
  0x8df58: add      x29, sp, #0x20
  0x8df5c: mov      x19, x0
  0x8df60: adrp     x8, #0xf9000
  0x8df64: ldrsw    x8, [x8, #0x87c]
  0x8df68: ldr      x8, [x0, x8]  ; classref NSNumberFormatter
  0x8df6c: tbnz     x8, #0x3f, #0x8df7c
  0x8df70: adrp     x9, #0xfc000
  0x8df74: add      x9, x9, #0x520
  0x8df78: strb     wzr, [x9, x8]
  0x8df7c: adrp     x8, #0xf9000
  0x8df80: ldrsw    x8, [x8, #0x8a0]
  0x8df84: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8df88: cbz      x0, #0x8df90
  0x8df8c: bl       #0xab0d4  ; objc: _CGPathRelease
  0x8df90: adrp     x8, #0xf9000
  0x8df94: ldr      x8, [x8, #0x218]  ; classref LGClockGlassView
  0x8df98: stp      x19, x8, [sp]
  0x8df9c: adrp     x8, #0xf5000
  0x8dfa0: ldr      x1, [x8, #0xf0]  ; sel "dealloc"
  0x8dfa4: mov      x0, sp
  0x8dfa8: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x8dfac: ldp      x29, x30, [sp, #0x20]
  0x8dfb0: ldp      x20, x19, [sp, #0x10]
  0x8dfb4: add      sp, sp, #0x30
  0x8dfb8: retab    

// == [inst] setGlyphPath:canvasSize:deferRendering:  types=None  imp=0x8dfb4 entry=0x8dfbc
  0x8dfbc: pacibsp  
  0x8dfc0: sub      sp, sp, #0x1a0
  0x8dfc4: stp      d11, d10, [sp, #0x120]
  0x8dfc8: stp      d9, d8, [sp, #0x130]
  0x8dfcc: stp      x28, x27, [sp, #0x140]
  0x8dfd0: stp      x26, x25, [sp, #0x150]
  0x8dfd4: stp      x24, x23, [sp, #0x160]
  0x8dfd8: stp      x22, x21, [sp, #0x170]
  0x8dfdc: stp      x20, x19, [sp, #0x180]
  0x8dfe0: stp      x29, x30, [sp, #0x190]
  0x8dfe4: add      x29, sp, #0x190
  0x8dfe8: fmov     d8, d1
  0x8dfec: fmov     d9, d0
  0x8dff0: str      x2, [sp, #0x10]
  0x8dff4: mov      x19, x0
  0x8dff8: adrp     x8, #0xdc000
  0x8dffc: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x8e000: ldr      x8, [x8]
  0x8e004: stur     x8, [x29, #-0x80]
  0x8e008: adrp     x8, #0xf9000
  0x8e00c: ldrsw    x8, [x8, #0x8bc]
  0x8e010: ldr      x9, [x0, x8]  ; classref NSNumberFormatter
  0x8e014: add      x9, x9, #1
  0x8e018: str      x9, [x0, x8]
  0x8e01c: adrp     x8, #0xf9000
  0x8e020: ldrsw    x24, [x8, #0x86c]
  0x8e024: cbz      w3, #0x8e04c
  0x8e028: ldr      x0, [x19, x24]  ; classref NSNumberFormatter
  0x8e02c: bl       #0xb7fa0  ; objc: sublayers
  0x8e030: mov      x29, x29
  0x8e034: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e038: mov      x21, x0
  0x8e03c: bl       #0xadd80  ; objc: count
  0x8e040: cbz      x0, #0x8e580
  0x8e044: mov      x0, x21
  0x8e048: bl       #0xab994  ; objc: _objc_release
  0x8e04c: adrp     x8, #0xf9000
  0x8e050: ldrsw    x8, [x8, #0x8ac]
  0x8e054: ldr      x9, [x19, x8]  ; classref NSNumberFormatter
  0x8e058: add      x9, x9, #1
  0x8e05c: str      x9, [x19, x8]
  0x8e060: ldr      x0, [x19, x24]
  0x8e064: bl       #0xb7fa0  ; objc: sublayers
  0x8e068: mov      x29, x29
  0x8e06c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e070: mov      x22, x0
  0x8e074: adrp     x8, #0xf6000
  0x8e078: ldr      x21, [x8, #0xe78]  ; sel "removeFromSuperlayer"
  0x8e07c: mov      x2, x21
  0x8e080: bl       #0xb0f40  ; objc: makeObjectsPerformSelector:
  0x8e084: mov      x0, x22
  0x8e088: bl       #0xab994  ; objc: _objc_release
  0x8e08c: adrp     x8, #0xf9000
  0x8e090: ldrsw    x26, [x8, #0x888]
  0x8e094: ldr      x0, [x19, x26]  ; classref NSNumberFormatter
  0x8e098: bl       #0xb7fa0  ; objc: sublayers
  0x8e09c: mov      x29, x29
  0x8e0a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e0a4: mov      x22, x0
  0x8e0a8: mov      x2, x21
  0x8e0ac: bl       #0xb0f40  ; objc: makeObjectsPerformSelector:
  0x8e0b0: mov      x0, x22
  0x8e0b4: bl       #0xab994  ; objc: _objc_release
  0x8e0b8: mov      x0, x19
  0x8e0bc: bl       #0xb9660  ; objc: window
  0x8e0c0: mov      x29, x29
  0x8e0c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e0c8: mov      x21, x0
  0x8e0cc: bl       #0xb2e40  ; objc: screen
  0x8e0d0: mov      x29, x29
  0x8e0d4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e0d8: mov      x22, x0
  0x8e0dc: bl       #0xb2e20  ; objc: scale
  0x8e0e0: fcmp     d0, #0.0
  0x8e0e4: b.ne     #0x8e114
  0x8e0e8: adrp     x8, #0xf8000
  0x8e0ec: ldr      x0, [x8, #0xf40]  ; classref UIScreen
  0x8e0f0: bl       #0xb0f00  ; objc: mainScreen
  0x8e0f4: mov      x29, x29
  0x8e0f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e0fc: mov      x23, x0
  0x8e100: bl       #0xb2e20  ; objc: scale
  0x8e104: fmov     d10, d0
  0x8e108: mov      x0, x23
  0x8e10c: bl       #0xab994  ; objc: _objc_release
  0x8e110: b        #0x8e118
  0x8e114: fmov     d10, d0
  0x8e118: mov      x0, x22
  0x8e11c: bl       #0xab994  ; objc: _objc_release
  0x8e120: mov      x0, x21
  0x8e124: bl       #0xab994  ; objc: _objc_release
  0x8e128: adrp     x0, #0xe5000
  0x8e12c: add      x0, x0, #0x6c8  ; CFSTR "Clock.BezelWidth"
  0x8e130: bl       #0x9ffdc  ; -> _LGGlassPreferenceValue
  0x8e134: mov      x29, x29
  0x8e138: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e13c: str      x0, [sp, #8]
  0x8e140: adrp     x8, #0xf5000
  0x8e144: ldr      x1, [x8, #0xe08]  ; sel "doubleValue"
  0x8e148: ldr      x0, [sp, #8]
  0x8e14c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x8e150: fmov     d11, #9.00000000
  0x8e154: fmov     d0, #9.00000000
  0x8e158: tbz      w0, #0, #0x8e164
  0x8e15c: ldr      x0, [sp, #8]
  0x8e160: bl       #0xae620  ; objc: doubleValue
  0x8e164: fmov     x8, d0
  0x8e168: and      x8, x8, #0x7fffffffffffffff
  0x8e16c: mov      x9, #0x7ff0000000000000
  0x8e170: cmp      x8, x9
  0x8e174: fcsel    d0, d0, d11, lt
  0x8e178: movi     d1, #0000000000000000
  0x8e17c: fmaxnm   d0, d0, d1
  0x8e180: mov      x8, #0x4059000000000000
  0x8e184: fmov     d1, x8
  0x8e188: fcmp     d0, d1
  0x8e18c: fcsel    d2, d1, d0, gt
  0x8e190: ldr      x20, [sp, #0x10]
  0x8e194: mov      x0, x20
  0x8e198: fmov     d0, d9
  0x8e19c: fmov     d1, d8
  0x8e1a0: fmov     d3, d10
  0x8e1a4: bl       #0x8e688
  0x8e1a8: mov      x21, x0
  0x8e1ac: adrp     x28, #0xf8000
  0x8e1b0: ldr      x0, [x28, #0xce0]  ; classref CATransaction
  0x8e1b4: bl       #0xacd00  ; objc: begin
  0x8e1b8: ldr      x0, [x28, #0xce0]
  0x8e1bc: mov      w2, #1
  0x8e1c0: bl       #0xb4080  ; objc: setDisableActions:
  0x8e1c4: adrp     x8, #0xdc000
  0x8e1c8: ldr      x8, [x8, #0x908]  ; classref _CGPointZero
  0x8e1cc: ldp      d10, d11, [x8]
  0x8e1d0: adrp     x8, #0xf9000
  0x8e1d4: ldrsw    x8, [x8, #0x874]
  0x8e1d8: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8e1dc: fmov     d0, d10
  0x8e1e0: fmov     d1, d11
  0x8e1e4: fmov     d2, d9
  0x8e1e8: fmov     d3, d8
  0x8e1ec: bl       #0xb4580  ; objc: setFrame:
  0x8e1f0: adrp     x8, #0xf9000
  0x8e1f4: ldrsw    x8, [x8, #0x868]
  0x8e1f8: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8e1fc: fmov     d0, d10
  0x8e200: fmov     d1, d11
  0x8e204: fmov     d2, d9
  0x8e208: fmov     d3, d8
  0x8e20c: bl       #0xb4580  ; objc: setFrame:
  0x8e210: adrp     x8, #0xf9000
  0x8e214: ldrsw    x8, [x8, #0x884]
  0x8e218: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8e21c: fmov     d0, d10
  0x8e220: fmov     d1, d11
  0x8e224: fmov     d2, d9
  0x8e228: fmov     d3, d8
  0x8e22c: bl       #0xb4580  ; objc: setFrame:
  0x8e230: ldr      x0, [x19, x24]
  0x8e234: fmov     d0, d10
  0x8e238: fmov     d1, d11
  0x8e23c: fmov     d2, d9
  0x8e240: fmov     d3, d8
  0x8e244: bl       #0xb4580  ; objc: setFrame:
  0x8e248: ldr      x0, [x19, x24]
  0x8e24c: mov      x2, x20
  0x8e250: bl       #0xb5b00  ; objc: setPath:
  0x8e254: adrp     x8, #0xf9000
  0x8e258: ldrsw    x20, [x8, #0x870]
  0x8e25c: ldr      x0, [x19, x20]  ; classref NSNumberFormatter
  0x8e260: bl       #0xb0240  ; objc: isHidden
  0x8e264: tbnz     w0, #0, #0x8e2d0
  0x8e268: ldr      x0, [x19, x20]
  0x8e26c: bl       #0xb0680  ; objc: layer
  0x8e270: mov      x29, x29
  0x8e274: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e278: mov      x23, x0
  0x8e27c: adrp     x8, #0xf9000
  0x8e280: ldr      x0, [x8, #0xd0]  ; classref NSUUID
  0x8e284: bl       #0xabd20  ; objc: UUID
  0x8e288: mov      x29, x29
  0x8e28c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e290: mov      x24, x0
  0x8e294: bl       #0xabd40  ; objc: UUIDString
  0x8e298: mov      x29, x29
  0x8e29c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8e2a0: mov      x25, x0
  0x8e2a4: adrp     x3, #0xe5000
  0x8e2a8: add      x3, x3, #0x6e8  ; CFSTR "groupName"
  0x8e2ac: mov      x0, x23
  0x8e2b0: mov      x2, x25
  0x8e2b4: bl       #0xb7180  ; objc: setValue:forKey:
  0x8e2b8: mov      x0, x25
  0x8e2bc: bl       #0xab994  ; objc: _objc_release
  0x8e2c0: mov      x0, x24
  0x8e2c4: bl       #0xab994  ; objc: _objc_release
  0x8e2c8: mov      x0, x23
  0x8e2cc: bl       #0xab994  ; objc: _objc_release
  0x8e2d0: ldr      x0, [x19, x20]
  0x8e2d4: fmov     d0, d10
  0x8e2d8: fmov     d1, d11
  0x8e2dc: fmov     d2, d9
  0x8e2e0: fmov     d3, d8
  0x8e2e4: bl       #0xb4580  ; objc: setFrame:
  0x8e2e8: adrp     x8, #0xf9000
  0x8e2ec: ldrsw    x8, [x8, #0x880]
  0x8e2f0: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8e2f4: fmov     d0, d10
  0x8e2f8: fmov     d1, d11
  0x8e2fc: fmov     d2, d9
  0x8e300: fmov     d3, d8
  0x8e304: bl       #0xb4580  ; objc: setFrame:
  0x8e308: ldr      x0, [x19, x26]
  0x8e30c: fmov     d0, d10
  0x8e310: fmov     d1, d11
  0x8e314: fmov     d2, d9
  0x8e318: fmov     d3, d8
  0x8e31c: bl       #0xb4580  ; objc: setFrame:
  0x8e320: adrp     x8, #0xf9000
  0x8e324: ldrsw    x8, [x8, #0x88c]
  0x8e328: ldr      x0, [x19, x8]  ; classref NSNumberFormatter
  0x8e32c: fmov     d0, d10
  0x8e330: fmov     d1, d11
  0x8e334: fmov     d2, d9
  0x8e338: fmov     d3, d8
  0x8e33c: bl       #0xb4580  ; objc: setFrame:
  0x8e340: ldr      x0, [x19, x26]
  0x8e344: mov      x2, x21
  0x8e348: bl       #0xb3b00  ; objc: setContents:
  0x8e34c: cmp      x21, #0
  0x8e350: ldr      x8, [sp, #0x10]
  0x8e354: csel     x2, x8, xzr, eq
  0x8e358: ldr      x0, [x19, x26]
  0x8e35c: bl       #0xb5b00  ; objc: setPath:
  0x8e360: ldr      x0, [x28, #0xce0]
  0x8e364: bl       #0xad5a0  ; objc: commit
  0x8e368: adrp     x2, #0xe5000
  0x8e36c: add      x2, x2, #0x708  ; CFSTR "glyph-update"
  0x8e370: mov      x0, x19
  0x8e374: bl       #0xb0e00  ; objc: logClockGeometry:
  0x8e378: adrp     x8, #0xf9000
  0x8e37c: ldrsw    x8, [x8, #0x8b0]
  0x8e380: ldr      x8, [x19, x8]  ; classref NSNumberFormatter
  0x8e384: cmp      x8, #3
  0x8e388: b.hi     #0x8e4c0
  0x8e38c: str      x21, [sp]
  0x8e390: add      x0, sp, #0x88
  0x8e394: mov      x1, x19
  0x8e398: bl       #0xab914  ; objc: _objc_initWeak
  0x8e39c: movi     v0.2d, #0000000000000000
  0x8e3a0: stp      q0, q0, [sp, #0x60]
  0x8e3a4: stp      q0, q0, [sp, #0x40]
  0x8e3a8: adrp     x0, #0xe7000
  0x8e3ac: add      x0, x0, #0x710  ; classref NSConstantArray
  0x8e3b0: add      x2, sp, #0x40
  0x8e3b4: add      x3, sp, #0x90
  0x8e3b8: mov      w4, #0x10
  0x8e3bc: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x8e3c0: mov      x23, x0
  0x8e3c4: cbz      x0, #0x8e4b4
  0x8e3c8: ldr      x8, [sp, #0x50]
  0x8e3cc: ldr      x28, [x8]
  0x8e3d0: add      x27, sp, #0x18
  0x8e3d4: add      x21, x27, #0x10
  0x8e3d8: adrp     x8, #0xc5000
  0x8e3dc: ldr      d10, [x8, #0x9a8]  ; classref ___objc_personality_v0
  0x8e3e0: adrp     x8, #0xc5000
  0x8e3e4: ldr      d11, [x8, #0x8f0]
  0x8e3e8: adrp     x20, #0xdd000
  0x8e3ec: add      x20, x20, #0x80
  0x8e3f0: adrp     x24, #0xdc000
  0x8e3f4: ldr      x24, [x24, #0x940]  ; classref __dispatch_main_q
  0x8e3f8: adrp     x25, #0xe7000
  0x8e3fc: add      x25, x25, #0x710  ; classref NSConstantArray
  0x8e400: mov      x22, #0
  0x8e404: ldr      x8, [sp, #0x50]
  0x8e408: ldr      x8, [x8]
  0x8e40c: cmp      x8, x28
  0x8e410: b.eq     #0x8e41c
  0x8e414: mov      x0, x25
  0x8e418: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x8e41c: ldr      x8, [sp, #0x48]
  0x8e420: ldr      x0, [x8, x22, lsl #3]
  0x8e424: bl       #0xae620  ; objc: doubleValue
  0x8e428: fmul     d0, d0, d10
  0x8e42c: fcvtzs   x1, d0
  0x8e430: mov      x0, #0
  0x8e434: bl       #0xab5f4  ; objc: _dispatch_time
  0x8e438: mov      x26, x0
  0x8e43c: adrp     x16, #0xdc000
  0x8e440: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x8e444: mov      x17, x27
  0x8e448: movk     x17, #0x6ae1, lsl #48
  0x8e44c: pacda    x16, x17
  0x8e450: str      x16, [sp, #0x18]
  0x8e454: str      d11, [sp, #0x20]
  0x8e458: adrp     x16, #0x8e000
  0x8e45c: add      x16, x16, #0xc3c
  0x8e460: pacia    x16, x21
  0x8e464: stp      x16, x20, [sp, #0x28]
  0x8e468: add      x0, x27, #0x20
  0x8e46c: add      x1, sp, #0x88
  0x8e470: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x8e474: add      x2, sp, #0x18
  0x8e478: mov      x0, x26
  0x8e47c: mov      x1, x24
  0x8e480: bl       #0xab574  ; objc: _dispatch_after
  0x8e484: add      x0, x27, #0x20
  0x8e488: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x8e48c: add      x22, x22, #1
  0x8e490: cmp      x23, x22
  0x8e494: b.ne     #0x8e404
  0x8e498: add      x2, sp, #0x40
  0x8e49c: add      x3, sp, #0x90
  0x8e4a0: mov      x0, x25
  0x8e4a4: mov      w4, #0x10
  0x8e4a8: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x8e4ac: mov      x23, x0
  0x8e4b0: cbnz     x0, #0x8e400
  0x8e4b4: add      x0, sp, #0x88
  0x8e4b8: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x8e4bc: ldr      x21, [sp]
  0x8e4c0: cbz      x21, #0x8e4cc
  0x8e4c4: mov      x0, x21
  0x8e4c8: bl       #0xab004  ; objc: _CGImageRelease
  0x8e4cc: adrp     x8, #0xf9000
  0x8e4d0: ldrsw    x8, [x8, #0x898]
  0x8e4d4: ldrb     w8, [x19, x8]  ; classref NSNumberFormatter
  0x8e4d8: tbnz     w8, #0, #0x8e538
  0x8e4dc: ldr      x8, [sp, #0x10]
  0x8e4e0: cbz      x8, #0x8e538
  0x8e4e4: adrp     x8, #0xf9000
  0x8e4e8: ldrsw    x8, [x8, #0x890]
  0x8e4ec: ldr      x8, [x19, x8]  ; classref NSNumberFormatter
  0x8e4f0: cbz      x8, #0x8e538
  0x8e4f4: adrp     x8, #0xf9000
  0x8e4f8: ldrsw    x20, [x8, #0x8a0]
  0x8e4fc: ldr      x0, [x19, x20]  ; classref NSNumberFormatter
  0x8e500: cbz      x0, #0x8e508
  0x8e504: bl       #0xab0d4  ; objc: _CGPathRelease
  0x8e508: ldr      x0, [sp, #0x10]
  0x8e50c: bl       #0xab034  ; objc: _CGPathCreateCopy
  0x8e510: str      x0, [x19, x20]
  0x8e514: adrp     x8, #0xf9000
  0x8e518: ldrsw    x8, [x8, #0x8a4]
  0x8e51c: add      x8, x19, x8
  0x8e520: stp      d9, d8, [x8]
  0x8e524: adrp     x8, #0xf9000
  0x8e528: ldrsw    x8, [x8, #0x8a8]
  0x8e52c: strb     wzr, [x19, x8]
  0x8e530: mov      x0, x19
  0x8e534: bl       #0xb24c0  ; objc: publishPendingField
  0x8e538: ldr      x0, [sp, #8]  ; classref UISheetPresentationControllerDetent
  0x8e53c: bl       #0xab994  ; objc: _objc_release
  0x8e540: ldur     x8, [x29, #-0x80]
  0x8e544: adrp     x9, #0xdc000
  0x8e548: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x8e54c: ldr      x9, [x9]
  0x8e550: cmp      x9, x8
  0x8e554: b.ne     #0x8e644
  0x8e558: ldp      x29, x30, [sp, #0x190]
  0x8e55c: ldp      x20, x19, [sp, #0x180]
  0x8e560: ldp      x22, x21, [sp, #0x170]
  0x8e564: ldp      x24, x23, [sp, #0x160]
  0x8e568: ldp      x26, x25, [sp, #0x150]
  0x8e56c: ldp      x28, x27, [sp, #0x140]
  0x8e570: ldp      d9, d8, [sp, #0x130]
  0x8e574: ldp      d11, d10, [sp, #0x120]
  0x8e578: add      sp, sp, #0x1a0
  0x8e57c: retab    
  0x8e580: adrp     x8, #0xf9000
  0x8e584: ldrsw    x8, [x8, #0x890]
  0x8e588: ldr      x8, [x19, x8]  ; classref NSNumberFormatter
  0x8e58c: cbz      x8, #0x8e044
  0x8e590: adrp     x8, #0xf9000
  0x8e594: ldrsw    x8, [x8, #0x898]
  0x8e598: ldrb     w20, [x19, x8]  ; classref NSNumberFormatter
  0x8e59c: mov      x0, x21
  0x8e5a0: bl       #0xab994  ; objc: _objc_release
  0x8e5a4: ldr      x8, [sp, #0x10]
  0x8e5a8: cbz      x8, #0x8e04c
  0x8e5ac: tbnz     w20, #0, #0x8e04c
  0x8e5b0: adrp     x8, #0xf9000
  0x8e5b4: ldrsw    x20, [x8, #0x8a0]
  0x8e5b8: ldr      x0, [x19, x20]  ; classref NSNumberFormatter
  0x8e5bc: cbz      x0, #0x8e5c4
  0x8e5c0: bl       #0xab0d4  ; objc: _CGPathRelease
  0x8e5c4: ldr      x0, [sp, #0x10]
  0x8e5c8: bl       #0xab034  ; objc: _CGPathCreateCopy
  0x8e5cc: str      x0, [x19, x20]
  0x8e5d0: adrp     x8, #0xf9000
  0x8e5d4: ldrsw    x8, [x8, #0x8a4]
  0x8e5d8: add      x8, x19, x8
  0x8e5dc: stp      d9, d8, [x8]
  0x8e5e0: adrp     x8, #0xf9000
  0x8e5e4: ldrsw    x8, [x8, #0x8a8]
  0x8e5e8: mov      w9, #1
  0x8e5ec: strb     w9, [x19, x8]
  0x8e5f0: ldur     x8, [x29, #-0x80]
  0x8e5f4: adrp     x9, #0xdc000
  0x8e5f8: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x8e5fc: ldr      x9, [x9]
  0x8e600: cmp      x9, x8
  0x8e604: b.ne     #0x8e644
  0x8e608: mov      x0, x19
  0x8e60c: ldp      x29, x30, [sp, #0x190]
  0x8e610: ldp      x20, x19, [sp, #0x180]
  0x8e614: ldp      x22, x21, [sp, #0x170]
  0x8e618: ldp      x24, x23, [sp, #0x160]
  0x8e61c: ldp      x26, x25, [sp, #0x150]
  0x8e620: ldp      x28, x27, [sp, #0x140]
  0x8e624: ldp      d9, d8, [sp, #0x130]
  0x8e628: ldp      d11, d10, [sp, #0x120]
  0x8e62c: add      sp, sp, #0x1a0
  0x8e630: autibsp  
  0x8e634: eor      x16, x30, x30, lsl #1
  0x8e638: tbz      x16, #0x3e, #0x8e640
  0x8e63c: brk      #0xc471
  0x8e640: b        #0xb24c0  ; objc: publishPendingField
  0x8e644: bl       #0xab484  ; objc: ___stack_chk_fail
  0x8e648: b        #0x8e66c
  0x8e64c: mov      x23, x0
  0x8e650: cmp      w1, #1
  0x8e654: b.ne     #0x8e680
  0x8e658: mov      x0, x23
  0x8e65c: bl       #0xab894  ; objc: _objc_begin_catch
  0x8e660: bl       #0xab8c4  ; objc: _objc_end_catch
  0x8e664: b        #0x8e2d0
  0x8e668: b        #0x8e66c
  0x8e66c: mov      x23, x0
  0x8e670: add      x0, sp, #0x88
  0x8e674: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x8e678: b        #0x8e680
  0x8e67c: mov      x23, x0
  0x8e680: mov      x0, x23
  0x8e684: bl       #0xab444  ; objc: __Unwind_Resume

// == [inst] transitionDigits:text:animated:  types=B16@0:8  imp=0x8ec7c entry=0x8ec84
  0x8ec84: pacibsp  
  0x8ec88: stp      d15, d14, [sp, #-0xa0]!
  0x8ec8c: stp      d13, d12, [sp, #0x10]
  0x8ec90: stp      d11, d10, [sp, #0x20]
  0x8ec94: stp      d9, d8, [sp, #0x30]
  0x8ec98: stp      x28, x27, [sp, #0x40]
  0x8ec9c: stp      x26, x25, [sp, #0x50]
  0x8eca0: stp      x24, x23, [sp, #0x60]
  0x8eca4: stp      x22, x21, [sp, #0x70]
  0x8eca8: stp      x20, x19, [sp, #0x80]
  0x8ecac: stp      x29, x30, [sp, #0x90]
  0x8ecb0: add      x29, sp, #0x90
  0x8ecb4: sub      sp, sp, #0x220
  0x8ecb8: mov      x19, x4
  0x8ecbc: mov      x20, x3
  0x8ecc0: mov      x26, x0
  0x8ecc4: adrp     x8, #0xdc000
  0x8ecc8: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x8eccc: ldr      x8, [x8]
  0x8ecd0: stur     x8, [x29, #-0xa0]
  0x8ecd4: mov      x0, x2
  0x8ecd8: bl       #0xab9a4  ; objc: _objc_retain
  0x8ecdc: mov      x22, x0
  0x8ece0: mov      x0, x20
  0x8ece4: bl       #0xab9a4  ; objc: _objc_retain
  0x8ece8: mov      x23, x0
  0x8ecec: adrp     x8, #0xf9000
  0x8ecf0: ldrsw    x20, [x8, #0x8c0]
  0x8ecf4: ldr      x0, [x26, x20]  ; classref NSNumberFormatter
  0x8ecf8: bl       #0xab9a4  ; objc: _objc_retain
  0x8ecfc: mov      x24, x0
  0x8ed00: adrp     x8, #0xf9000
  0x8ed04: ldrsw    x21, [x8, #0x8c4]
  0x8ed08: ldr      x0, [x26, x21]  ; classref NSNumberFormatter
  0x8ed0c: bl       #0xab9a4  ; objc: _objc_retain
  0x8ed10: mov      x25, x0
  0x8ed14: mov      x0, x22
  0x8ed18: bl       #0xadd00  ; objc: copy
  0x8ed1c: ldr      x8, [x26, x20]
  0x8ed20: str      x0, [x26, x20]
  0x8ed24: mov      x0, x8
  0x8ed28: bl       #0xab994  ; objc: _objc_release
  0x8ed2c: mov      x0, x23
  0x8ed30: bl       #0xadd00  ; objc: copy
  0x8ed34: ldr      x8, [x26, x21]
  0x8ed38: str      x0, [x26, x21]
  0x8ed3c: mov      x21, x26
  0x8ed40: mov      x0, x8
  0x8ed44: bl       #0xab994  ; objc: _objc_release
  0x8ed48: cbz      w19, #0x8ee48
  0x8ed4c: mov      x0, x21
  0x8ed50: bl       #0xb9660  ; objc: window
  0x8ed54: mov      x29, x29
  0x8ed58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8ed5c: mov      x19, x0
  0x8ed60: cbz      x0, #0x8ee40
  0x8ed64: mov      x0, x25
  0x8ed68: bl       #0xb0800  ; objc: length
  0x8ed6c: mov      x20, x0
  0x8ed70: mov      x0, x23
  0x8ed74: bl       #0xb0800  ; objc: length
  0x8ed78: cmp      x20, x0
  0x8ed7c: b.ne     #0x8ee40
  0x8ed80: mov      x0, x24
  0x8ed84: bl       #0xadd80  ; objc: count
  0x8ed88: mov      x20, x0
  0x8ed8c: mov      x0, x23
  0x8ed90: bl       #0xb0800  ; objc: length
  0x8ed94: cmp      x20, x0
  0x8ed98: b.ne     #0x8ee40
  0x8ed9c: mov      x0, x22
  0x8eda0: bl       #0xadd80  ; objc: count
  0x8eda4: mov      x20, x0
  0x8eda8: mov      x0, x23
  0x8edac: bl       #0xb0800  ; objc: length
  0x8edb0: cmp      x20, x0
  0x8edb4: b.ne     #0x8ee40
  0x8edb8: mov      x0, x25
  0x8edbc: mov      x2, x23
  0x8edc0: bl       #0xb01e0  ; objc: isEqualToString:
  0x8edc4: mov      x20, x0
  0x8edc8: mov      x0, x19
  0x8edcc: bl       #0xab994  ; objc: _objc_release
  0x8edd0: tbnz     w20, #0, #0x8ee48
  0x8edd4: adrp     x8, #0xf9000
  0x8edd8: ldrsw    x8, [x8, #0x8bc]
  0x8eddc: ldr      x19, [x21, x8]  ; classref NSNumberFormatter
  0x8ede0: adrp     x8, #0xf9000
  0x8ede4: ldrsw    x8, [x8, #0x86c]
  0x8ede8: str      x8, [sp, #0x50]
  0x8edec: ldr      x0, [x21, x8]  ; classref NSNumberFormatter
  0x8edf0: bl       #0xb1d00  ; objc: path
  0x8edf4: bl       #0xab034  ; objc: _CGPathCreateCopy
  0x8edf8: str      x0, [sp, #0x18]
  0x8edfc: adrp     x8, #0xf9000
  0x8ee00: ldrsw    x20, [x8, #0x888]
  0x8ee04: ldr      x0, [x21, x20]  ; classref NSNumberFormatter
  0x8ee08: bl       #0xada00  ; objc: contents
  0x8ee0c: mov      x29, x29
  0x8ee10: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8ee14: str      x0, [sp, #0x10]
  0x8ee18: ldr      x0, [x21, x20]
  0x8ee1c: bl       #0xb1d00  ; objc: path
  0x8ee20: str      x20, [sp, #0x60]
  0x8ee24: str      x19, [sp, #0x20]
  0x8ee28: cbz      x0, #0x8eeb0
  0x8ee2c: ldr      x0, [x21, x20]
  0x8ee30: bl       #0xb1d00  ; objc: path
  0x8ee34: bl       #0xab034  ; objc: _CGPathCreateCopy
  0x8ee38: str      x0, [sp, #8]
  0x8ee3c: b        #0x8eeb4
  0x8ee40: mov      x0, x19
  0x8ee44: bl       #0xab994  ; objc: _objc_release
  0x8ee48: mov      x0, x25
  0x8ee4c: bl       #0xab994  ; objc: _objc_release
  0x8ee50: mov      x0, x24
  0x8ee54: bl       #0xab994  ; objc: _objc_release
  0x8ee58: mov      x0, x23
  0x8ee5c: bl       #0xab994  ; objc: _objc_release
  0x8ee60: mov      x0, x22
  0x8ee64: bl       #0xab994  ; objc: _objc_release
  0x8ee68: ldur     x8, [x29, #-0xa0]
  0x8ee6c: adrp     x9, #0xdc000
  0x8ee70: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x8ee74: ldr      x9, [x9]
  0x8ee78: cmp      x9, x8
  0x8ee7c: b.ne     #0x8f810
  0x8ee80: add      sp, sp, #0x220
  0x8ee84: ldp      x29, x30, [sp, #0x90]
  0x8ee88: ldp      x20, x19, [sp, #0x80]
  0x8ee8c: ldp      x22, x21, [sp, #0x70]
  0x8ee90: ldp      x24, x23, [sp, #0x60]
  0x8ee94: ldp      x26, x25, [sp, #0x50]
  0x8ee98: ldp      x28, x27, [sp, #0x40]
  0x8ee9c: ldp      d9, d8, [sp, #0x30]
  0x8eea0: ldp      d11, d10, [sp, #0x20]
  0x8eea4: ldp      d13, d12, [sp, #0x10]
  0x8eea8: ldp      d15, d14, [sp], #0xa0
  0x8eeac: retab    
  0x8eeb0: str      xzr, [sp, #8]
  0x8eeb4: mov      x0, x21
  0x8eeb8: bl       #0xb9660  ; objc: window
  0x8eebc: mov      x29, x29
  0x8eec0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8eec4: mov      x19, x0
  0x8eec8: bl       #0xb2e40  ; objc: screen
  0x8eecc: mov      x29, x29
  0x8eed0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8eed4: mov      x20, x0
  0x8eed8: bl       #0xb2e20  ; objc: scale
  0x8eedc: fmov     d8, d0
  0x8eee0: mov      x0, x20
  0x8eee4: bl       #0xab994  ; objc: _objc_release
  0x8eee8: mov      x0, x19
  0x8eeec: bl       #0xab994  ; objc: _objc_release
  0x8eef0: adrp     x0, #0xe5000
  0x8eef4: add      x0, x0, #0x6c8  ; CFSTR "Clock.BezelWidth"
  0x8eef8: bl       #0x9ffdc  ; -> _LGGlassPreferenceValue
  0x8eefc: mov      x29, x29
  0x8ef00: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8ef04: mov      x19, x0
  0x8ef08: adrp     x8, #0xf5000
  0x8ef0c: ldr      x1, [x8, #0xe08]  ; sel "doubleValue"
  0x8ef10: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x8ef14: fmov     d9, #9.00000000
  0x8ef18: fmov     d0, #9.00000000
  0x8ef1c: tbz      w0, #0, #0x8ef28
  0x8ef20: mov      x0, x19
  0x8ef24: bl       #0xae620  ; objc: doubleValue
  0x8ef28: str      x19, [sp]
  0x8ef2c: fmov     x8, d0
  0x8ef30: and      x8, x8, #0x7fffffffffffffff
  0x8ef34: mov      x9, #0x7ff0000000000000
  0x8ef38: cmp      x8, x9
  0x8ef3c: fcsel    d0, d0, d9, lt
  0x8ef40: movi     d1, #0000000000000000
  0x8ef44: fmaxnm   d0, d0, d1
  0x8ef48: mov      x8, #0x4059000000000000
  0x8ef4c: fmov     d1, x8
  0x8ef50: fcmp     d0, d1
  0x8ef54: fcsel    d9, d1, d0, gt
  0x8ef58: ldr      x20, [sp, #0x50]
  0x8ef5c: ldr      x19, [x21, x20]
  0x8ef60: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x8ef64: mov      x0, x19
  0x8ef68: mov      x2, #0
  0x8ef6c: bl       #0xadca0  ; objc: convertTime:fromLayer:
  0x8ef70: fmov     d10, d0
  0x8ef74: adrp     x19, #0xf8000
  0x8ef78: ldr      x0, [x19, #0xce0]  ; classref CATransaction
  0x8ef7c: bl       #0xacd00  ; objc: begin
  0x8ef80: ldr      x0, [x19, #0xce0]
  0x8ef84: mov      w2, #1
  0x8ef88: bl       #0xb4080  ; objc: setDisableActions:
  0x8ef8c: ldr      x0, [x21, x20]
  0x8ef90: mov      x2, #0
  0x8ef94: bl       #0xb5b00  ; objc: setPath:
  0x8ef98: ldr      x19, [sp, #0x60]
  0x8ef9c: ldr      x0, [x21, x19]
  0x8efa0: mov      x2, #0
  0x8efa4: bl       #0xb5b00  ; objc: setPath:
  0x8efa8: ldr      x0, [x21, x19]
  0x8efac: mov      x2, #0
  0x8efb0: bl       #0xb3b00  ; objc: setContents:
  0x8efb4: mov      x0, x22
  0x8efb8: bl       #0xadd80  ; objc: count
  0x8efbc: cbz      x0, #0x8f764
  0x8efc0: mov      x19, #0
  0x8efc4: adrp     x8, #0xdc000
  0x8efc8: ldr      x8, [x8, #0x908]  ; classref _CGPointZero
  0x8efcc: adrp     x9, #0xdc000
  0x8efd0: ldr      x9, [x9, #0x880]  ; classref _kCAAnimationLinear
  0x8efd4: adrp     x10, #0xdc000
  0x8efd8: ldr      x10, [x10, #0x898]  ; classref _kCAFillModeBoth
  0x8efdc: adrp     x27, #0xf8000
  0x8efe0: ldp      d11, d12, [x8]
  0x8efe4: ldr      x11, [x9]  ; sel "setTitle:forState:"
  0x8efe8: ldr      x8, [x10]
  0x8efec: stp      x8, x11, [sp, #0xa0]
  0x8eff0: fmov     d14, #-0.50000000
  0x8eff4: stp      x24, x22, [sp, #0x40]
  0x8eff8: stp      x23, x21, [sp, #0x28]
  0x8effc: str      x25, [sp, #0x38]
  0x8f000: mov      x0, x25
  0x8f004: mov      x2, x19
  0x8f008: bl       #0xad220  ; objc: characterAtIndex:
  0x8f00c: mov      x26, x0
  0x8f010: mov      x0, x23
  0x8f014: mov      x2, x19
  0x8f018: bl       #0xad220  ; objc: characterAtIndex:
  0x8f01c: stp      w0, w26, [sp, #0x68]
  0x8f020: cmp      w26, w0
  0x8f024: cset     w8, ne
  0x8f028: str      x19, [sp, #0x70]
  0x8f02c: str      w8, [sp, #0xd4]
  0x8f030: tst      w8, #1
  0x8f034: csel     x0, x24, x22, ne
  0x8f038: mov      x2, x19
  0x8f03c: bl       #0xb17c0  ; objc: objectAtIndexedSubscript:
  0x8f040: mov      x29, x29
  0x8f044: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f048: mov      x26, x0
  0x8f04c: bl       #0xab994  ; objc: _objc_release
  0x8f050: mov      x0, x26
  0x8f054: bl       #0xab0c4  ; objc: _CGPathIsEmpty
  0x8f058: tbnz     w0, #0, #0x8f734
  0x8f05c: adrp     x8, #0xf8000
  0x8f060: str      x26, [sp, #0xb8]
  0x8f064: mov      x26, x8
  0x8f068: ldr      x0, [x8, #0xcf0]  ; classref CAShapeLayer
  0x8f06c: bl       #0xb0680  ; objc: layer
  0x8f070: mov      x29, x29
  0x8f074: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f078: mov      x28, x0
  0x8f07c: mov      x0, x21
  0x8f080: bl       #0xacf00  ; objc: bounds
  0x8f084: mov      x0, x28
  0x8f088: bl       #0xb4580  ; objc: setFrame:
  0x8f08c: mov      x0, x28
  0x8f090: ldr      x2, [sp, #0xb8]
  0x8f094: bl       #0xb5b00  ; objc: setPath:
  0x8f098: ldr      x0, [x27, #0xd00]
  0x8f09c: bl       #0xb93e0  ; objc: whiteColor
  0x8f0a0: mov      x29, x29
  0x8f0a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f0a8: mov      x19, x0
  0x8f0ac: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8f0b0: bl       #0xabc20  ; objc: CGColor
  0x8f0b4: mov      x2, x0
  0x8f0b8: mov      x0, x28
  0x8f0bc: bl       #0xb43e0  ; objc: setFillColor:
  0x8f0c0: mov      x0, x19
  0x8f0c4: bl       #0xab994  ; objc: _objc_release
  0x8f0c8: ldr      x0, [x21, x20]
  0x8f0cc: str      x28, [sp, #0x80]
  0x8f0d0: mov      x2, x28
  0x8f0d4: bl       #0xac260  ; objc: addSublayer:
  0x8f0d8: ldr      x0, [x26, #0xcf0]
  0x8f0dc: ldr      x26, [sp, #0xb8]
  0x8f0e0: bl       #0xb0680  ; objc: layer
  0x8f0e4: mov      x29, x29
  0x8f0e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f0ec: mov      x28, x0
  0x8f0f0: mov      x0, x21
  0x8f0f4: bl       #0xacf00  ; objc: bounds
  0x8f0f8: mov      x0, x28
  0x8f0fc: bl       #0xb4580  ; objc: setFrame:
  0x8f100: mov      x0, x28
  0x8f104: fmov     d0, d8
  0x8f108: bl       #0xb3b60  ; objc: setContentsScale:
  0x8f10c: mov      x0, x21
  0x8f110: bl       #0xacf00  ; objc: bounds
  0x8f114: fmov     d0, d2
  0x8f118: fmov     d1, d3
  0x8f11c: mov      x0, x26
  0x8f120: fmov     d2, d9
  0x8f124: fmov     d3, d8
  0x8f128: bl       #0x8e688
  0x8f12c: mov      x19, x0
  0x8f130: mov      x0, x28
  0x8f134: mov      x2, x19
  0x8f138: bl       #0xb3b00  ; objc: setContents:
  0x8f13c: cbz      x19, #0x8f150
  0x8f140: mov      x0, x19
  0x8f144: bl       #0xab004  ; objc: _CGImageRelease
  0x8f148: ldr      x19, [sp, #0x60]
  0x8f14c: b        #0x8f1b4
  0x8f150: mov      x0, x28
  0x8f154: mov      x2, x26
  0x8f158: bl       #0xb5b00  ; objc: setPath:
  0x8f15c: ldr      x0, [x27, #0xd00]
  0x8f160: bl       #0xad2e0  ; objc: clearColor
  0x8f164: mov      x29, x29
  0x8f168: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f16c: mov      x19, x0
  0x8f170: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8f174: bl       #0xabc20  ; objc: CGColor
  0x8f178: mov      x2, x0
  0x8f17c: mov      x0, x28
  0x8f180: bl       #0xb43e0  ; objc: setFillColor:
  0x8f184: mov      x0, x19
  0x8f188: bl       #0xab994  ; objc: _objc_release
  0x8f18c: ldr      x19, [sp, #0x60]
  0x8f190: ldr      x0, [x21, x19]
  0x8f194: bl       #0xb7f20  ; objc: strokeColor
  0x8f198: mov      x2, x0
  0x8f19c: mov      x0, x28
  0x8f1a0: bl       #0xb69c0  ; objc: setStrokeColor:
  0x8f1a4: ldr      x0, [x21, x19]
  0x8f1a8: bl       #0xb0be0  ; objc: lineWidth
  0x8f1ac: mov      x0, x28
  0x8f1b0: bl       #0xb50a0  ; objc: setLineWidth:
  0x8f1b4: ldr      x0, [x21, x19]
  0x8f1b8: mov      x2, x28
  0x8f1bc: bl       #0xac260  ; objc: addSublayer:
  0x8f1c0: ldp      w9, w8, [sp, #0x68]
  0x8f1c4: cmp      w8, w9
  0x8f1c8: b.eq     #0x8f720
  0x8f1cc: str      x28, [sp, #0x78]
  0x8f1d0: ldr      w8, [sp, #0xd4]
  0x8f1d4: tst      w8, #1
  0x8f1d8: adrp     x8, #0xe7000
  0x8f1dc: add      x8, x8, #0x728  ; classref NSConstantArray
  0x8f1e0: adrp     x9, #0xe7000
  0x8f1e4: add      x9, x9, #0x740  ; classref NSConstantArray
  0x8f1e8: csel     x0, x9, x8, ne
  0x8f1ec: adrp     x8, #0xe7000
  0x8f1f0: add      x8, x8, #0x758  ; classref NSConstantArray
  0x8f1f4: adrp     x9, #0xe7000
  0x8f1f8: add      x9, x9, #0x770  ; classref NSConstantArray
  0x8f1fc: csel     x19, x9, x8, ne
  0x8f200: bl       #0xab9a4  ; objc: _objc_retain
  0x8f204: mov      x21, x0
  0x8f208: mov      x0, x19
  0x8f20c: bl       #0xab9a4  ; objc: _objc_retain
  0x8f210: mov      x28, x0
  0x8f214: mov      x0, x21
  0x8f218: bl       #0xadd80  ; objc: count
  0x8f21c: mov      x19, x0
  0x8f220: mov      x0, x28
  0x8f224: bl       #0xadd80  ; objc: count
  0x8f228: cmp      x19, x0
  0x8f22c: b.ne     #0x8f744
  0x8f230: mov      x0, x21
  0x8f234: bl       #0xb05a0  ; objc: lastObject
  0x8f238: mov      x29, x29
  0x8f23c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f240: mov      x19, x0
  0x8f244: bl       #0xae620  ; objc: doubleValue
  0x8f248: fmov     d13, d0
  0x8f24c: mov      x0, x19
  0x8f250: bl       #0xab994  ; objc: _objc_release
  0x8f254: adrp     x20, #0xf8000
  0x8f258: ldr      x19, [x20, #0xd40]  ; classref NSMutableArray
  0x8f25c: mov      x0, x21
  0x8f260: bl       #0xadd80  ; objc: count
  0x8f264: mov      x2, x0
  0x8f268: mov      x0, x19
  0x8f26c: bl       #0xac840  ; objc: arrayWithCapacity:
  0x8f270: mov      x29, x29
  0x8f274: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f278: str      x0, [sp, #0xc8]
  0x8f27c: ldr      x19, [x20, #0xd40]
  0x8f280: mov      x0, x21
  0x8f284: bl       #0xadd80  ; objc: count
  0x8f288: mov      x2, x0
  0x8f28c: mov      x0, x19
  0x8f290: bl       #0xac840  ; objc: arrayWithCapacity:
  0x8f294: mov      x29, x29
  0x8f298: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f29c: str      x0, [sp, #0xc0]
  0x8f2a0: ldr      x20, [x20, #0xd40]
  0x8f2a4: mov      x0, x21
  0x8f2a8: bl       #0xadd80  ; objc: count
  0x8f2ac: mov      x2, x0
  0x8f2b0: mov      x0, x20
  0x8f2b4: bl       #0xac840  ; objc: arrayWithCapacity:
  0x8f2b8: mov      x29, x29
  0x8f2bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f2c0: mov      x23, x0
  0x8f2c4: mov      x0, x21
  0x8f2c8: bl       #0xadd80  ; objc: count
  0x8f2cc: adrp     x19, #0xf8000
  0x8f2d0: adrp     x24, #0xf8000
  0x8f2d4: mov      x25, x21
  0x8f2d8: cbz      x0, #0x8f3f8
  0x8f2dc: mov      x20, #0
  0x8f2e0: ldr      x21, [x19, #0xd08]  ; classref NSNumber
  0x8f2e4: mov      x0, x25
  0x8f2e8: mov      x2, x20
  0x8f2ec: bl       #0xb17c0  ; objc: objectAtIndexedSubscript:
  0x8f2f0: mov      x29, x29
  0x8f2f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f2f8: mov      x22, x0
  0x8f2fc: bl       #0xae620  ; objc: doubleValue
  0x8f300: fdiv     d0, d0, d13
  0x8f304: mov      x0, x21
  0x8f308: bl       #0xb16a0  ; objc: numberWithDouble:
  0x8f30c: mov      x29, x29
  0x8f310: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f314: mov      x21, x0
  0x8f318: ldr      x0, [sp, #0xc8]
  0x8f31c: mov      x2, x21
  0x8f320: bl       #0xac1c0  ; objc: addObject:
  0x8f324: mov      x0, x21
  0x8f328: bl       #0xab994  ; objc: _objc_release
  0x8f32c: mov      x0, x22
  0x8f330: bl       #0xab994  ; objc: _objc_release
  0x8f334: ldr      x21, [x24, #0xe18]
  0x8f338: mov      x0, x28
  0x8f33c: mov      x2, x20
  0x8f340: bl       #0xb17c0  ; objc: objectAtIndexedSubscript:
  0x8f344: mov      x29, x29
  0x8f348: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f34c: mov      x22, x0
  0x8f350: bl       #0xae620  ; objc: doubleValue
  0x8f354: fmov     d1, d0
  0x8f358: movi     d0, #0000000000000000
  0x8f35c: mov      x0, x21
  0x8f360: bl       #0xb9080  ; objc: valueWithCGPoint:
  0x8f364: mov      x29, x29
  0x8f368: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f36c: mov      x21, x0
  0x8f370: ldr      x0, [sp, #0xc0]
  0x8f374: mov      x2, x21
  0x8f378: bl       #0xac1c0  ; objc: addObject:
  0x8f37c: mov      x0, x21
  0x8f380: bl       #0xab994  ; objc: _objc_release
  0x8f384: mov      x0, x22
  0x8f388: bl       #0xab994  ; objc: _objc_release
  0x8f38c: ldr      x21, [x24, #0xe18]
  0x8f390: mov      x0, x28
  0x8f394: mov      x2, x20
  0x8f398: bl       #0xb17c0  ; objc: objectAtIndexedSubscript:
  0x8f39c: mov      x29, x29
  0x8f3a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f3a4: mov      x22, x0
  0x8f3a8: bl       #0xae620  ; objc: doubleValue
  0x8f3ac: fadd     d1, d0, d14
  0x8f3b0: movi     d0, #0000000000000000
  0x8f3b4: mov      x0, x21
  0x8f3b8: bl       #0xb9080  ; objc: valueWithCGPoint:
  0x8f3bc: mov      x29, x29
  0x8f3c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f3c4: mov      x21, x0
  0x8f3c8: mov      x0, x23
  0x8f3cc: mov      x2, x21
  0x8f3d0: bl       #0xac1c0  ; objc: addObject:
  0x8f3d4: mov      x0, x21
  0x8f3d8: bl       #0xab994  ; objc: _objc_release
  0x8f3dc: mov      x0, x22
  0x8f3e0: bl       #0xab994  ; objc: _objc_release
  0x8f3e4: add      x20, x20, #1
  0x8f3e8: mov      x0, x25
  0x8f3ec: bl       #0xadd80  ; objc: count
  0x8f3f0: cmp      x20, x0
  0x8f3f4: b.lo     #0x8f2e0
  0x8f3f8: str      x23, [sp, #0xb0]
  0x8f3fc: str      x25, [sp, #0x58]
  0x8f400: movi     v0.2d, #0000000000000000
  0x8f404: stp      q0, q0, [sp, #0x140]
  0x8f408: stp      q0, q0, [sp, #0x120]
  0x8f40c: ldp      x8, x9, [sp, #0x78]
  0x8f410: stp      x9, x8, [sp, #0x180]
  0x8f414: adrp     x8, #0xf8000
  0x8f418: ldr      x0, [x8, #0xde8]  ; classref NSArray
  0x8f41c: add      x2, sp, #0x180
  0x8f420: mov      w3, #2
  0x8f424: bl       #0xac8a0  ; objc: arrayWithObjects:count:
  0x8f428: mov      x29, x29
  0x8f42c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f430: add      x2, sp, #0x120
  0x8f434: add      x3, sp, #0x190
  0x8f438: str      x0, [sp, #0x88]
  0x8f43c: mov      w4, #0x10
  0x8f440: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x8f444: cbz      x0, #0x8f6e0
  0x8f448: mov      x22, x0
  0x8f44c: ldr      x8, [sp, #0x130]
  0x8f450: ldr      x19, [x8]
  0x8f454: mov      x25, #0
  0x8f458: ldr      x8, [sp, #0x130]
  0x8f45c: ldr      x8, [x8]
  0x8f460: cmp      x8, x19
  0x8f464: b.eq     #0x8f470
  0x8f468: ldr      x0, [sp, #0x88]
  0x8f46c: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x8f470: ldr      x8, [sp, #0x128]
  0x8f474: ldr      x21, [x8, x25, lsl #3]
  0x8f478: adrp     x8, #0xf8000
  0x8f47c: ldr      x0, [x8, #0xe90]  ; classref CAGradientLayer
  0x8f480: bl       #0xb0680  ; objc: layer
  0x8f484: mov      x29, x29
  0x8f488: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f48c: mov      x20, x0
  0x8f490: mov      x0, x26
  0x8f494: bl       #0xab0b4  ; objc: _CGPathGetPathBoundingBox
  0x8f498: mov      x0, x20
  0x8f49c: bl       #0xb4580  ; objc: setFrame:
  0x8f4a0: mov      x0, x20
  0x8f4a4: fmov     d0, d11
  0x8f4a8: fmov     d1, d12
  0x8f4ac: bl       #0xb67c0  ; objc: setStartPoint:
  0x8f4b0: movi     d0, #0000000000000000
  0x8f4b4: fmov     d1, #-0.50000000
  0x8f4b8: mov      x0, x20
  0x8f4bc: bl       #0xb4260  ; objc: setEndPoint:
  0x8f4c0: ldr      x0, [x27, #0xd00]
  0x8f4c4: ldr      w8, [sp, #0xd4]
  0x8f4c8: tbz      w8, #0, #0x8f4e0
  0x8f4cc: bl       #0xad2e0  ; objc: clearColor
  0x8f4d0: mov      x29, x29
  0x8f4d4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f4d8: str      x0, [sp, #0x90]
  0x8f4dc: b        #0x8f4f0
  0x8f4e0: bl       #0xb93e0  ; objc: whiteColor
  0x8f4e4: mov      x29, x29
  0x8f4e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f4ec: str      x0, [sp, #0x98]
  0x8f4f0: mov      x23, x28
  0x8f4f4: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8f4f8: bl       #0xabc20  ; objc: CGColor
  0x8f4fc: str      x0, [sp, #0x168]
  0x8f500: ldr      x0, [x27, #0xd00]
  0x8f504: fmov     d0, #1.00000000
  0x8f508: fmov     d1, #0.50000000
  0x8f50c: bl       #0xad560  ; objc: colorWithWhite:alpha:
  0x8f510: mov      x29, x29
  0x8f514: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f518: mov      x24, x0
  0x8f51c: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8f520: bl       #0xabc20  ; objc: CGColor
  0x8f524: str      x0, [sp, #0x170]
  0x8f528: ldr      x0, [x27, #0xd00]
  0x8f52c: ldr      w8, [sp, #0xd4]
  0x8f530: tbz      w8, #0, #0x8f54c
  0x8f534: bl       #0xb93e0  ; objc: whiteColor
  0x8f538: mov      x29, x29
  0x8f53c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f540: mov      x28, x0
  0x8f544: ldr      x26, [sp, #0x90]
  0x8f548: b        #0x8f560
  0x8f54c: bl       #0xad2e0  ; objc: clearColor
  0x8f550: mov      x29, x29
  0x8f554: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f558: mov      x28, x0
  0x8f55c: ldr      x26, [sp, #0x98]
  0x8f560: mov      x0, x28
  0x8f564: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x8f568: bl       #0xabc20  ; objc: CGColor
  0x8f56c: str      x0, [sp, #0x178]
  0x8f570: adrp     x8, #0xf8000
  0x8f574: ldr      x0, [x8, #0xde8]  ; classref NSArray
  0x8f578: add      x2, sp, #0x168
  0x8f57c: mov      w3, #3
  0x8f580: bl       #0xac8a0  ; objc: arrayWithObjects:count:
  0x8f584: mov      x29, x29
  0x8f588: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f58c: mov      x27, x0
  0x8f590: mov      x0, x20
  0x8f594: mov      x2, x27
  0x8f598: bl       #0xb3960  ; objc: setColors:
  0x8f59c: mov      x0, x27
  0x8f5a0: bl       #0xab994  ; objc: _objc_release
  0x8f5a4: mov      x0, x28
  0x8f5a8: bl       #0xab994  ; objc: _objc_release
  0x8f5ac: mov      x0, x24
  0x8f5b0: bl       #0xab994  ; objc: _objc_release
  0x8f5b4: mov      x0, x26
  0x8f5b8: bl       #0xab994  ; objc: _objc_release
  0x8f5bc: mov      x0, x20
  0x8f5c0: adrp     x2, #0xe7000
  0x8f5c4: add      x2, x2, #0x788  ; classref NSConstantArray
  0x8f5c8: bl       #0xb5140  ; objc: setLocations:
  0x8f5cc: mov      x0, x21
  0x8f5d0: mov      x2, x20
  0x8f5d4: bl       #0xb51a0  ; objc: setMask:
  0x8f5d8: adrp     x8, #0xf8000
  0x8f5dc: ldr      x0, [x8, #0xdf0]  ; classref CAKeyframeAnimation
  0x8f5e0: adrp     x2, #0xe5000
  0x8f5e4: add      x2, x2, #0x788  ; CFSTR "startPoint"
  0x8f5e8: bl       #0xac5c0  ; objc: animationWithKeyPath:
  0x8f5ec: mov      x29, x29
  0x8f5f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x8f5f4: mov      x21, x0
  0x8f5f8: ldr      x2, [sp, #0xc0]
  0x8f5fc: bl       #0xb71c0  ; objc: setValues:
  0x8f600: mov      x0, x21
  0x8f604: ldr      x2, [sp, #0xc8]
  0x8f608: bl       #0xb4c80  ; objc: setKeyTimes:
  0x8f60c: mov      x0, x21
  0x8f610: fmov     d0, d10
  0x8f614: bl       #0xb3600  ; objc: setBeginTime:
  0x8f618: mov      x0, x21
  0x8f61c: fmov     d0, d13
  0x8f620: bl       #0xb4220  ; objc: setDuration:
  0x8f624: mov      x0, x21
  0x8f628: ldr      x2, [sp, #0xa8]
  0x8f62c: bl       #0xb3740  ; objc: setCalculationMode:
  0x8f630: mov      x0, x21
  0x8f634: ldr      x2, [sp, #0xa0]
  0x8f638: bl       #0xb4400  ; objc: setFillMode:
  0x8f63c: mov      x0, x21
  0x8f640: mov      w2, #0
  0x8f644: bl       #0xb5fe0  ; objc: setRemovedOnCompletion:
  0x8f648: mov      x0, x20
  0x8f64c: mov      x2, x21
  0x8f650: adrp     x3, #0xe5000
  0x8f654: add      x3, x3, #0x7a8  ; CFSTR "digitWipeStart"
  0x8f658: bl       #0xac0c0  ; objc: addAnimation:forKey:
  0x8f65c: mov      x0, x21
  0x8f660: bl       #0xadd00  ; objc: copy
  0x8f664: mov      x24, x0
  0x8f668: adrp     x2, #0xe5000
  0x8f66c: add      x2, x2, #0x7c8  ; CFSTR "endPoint"
  0x8f670: bl       #0xb4c60  ; objc: setKeyPath:
  0x8f674: mov      x0, x24
  0x8f678: ldr      x2, [sp, #0xb0]
  0x8f67c: bl       #0xb71c0  ; objc: setValues:
  0x8f680: mov      x0, x20
  0x8f684: mov      x2, x24
  0x8f688: adrp     x3, #0xe5000
  0x8f68c: add      x3, x3, #0x7e8  ; CFSTR "digitWipeEnd"
  0x8f690: bl       #0xac0c0  ; objc: addAnimation:forKey:
  0x8f694: mov      x0, x24
  0x8f698: bl       #0xab994  ; objc: _objc_release
  0x8f69c: mov      x0, x21
  0x8f6a0: bl       #0xab994  ; objc: _objc_release
  0x8f6a4: mov      x0, x20
  0x8f6a8: bl       #0xab994  ; objc: _objc_release
  0x8f6ac: add      x25, x25, #1
  0x8f6b0: cmp      x22, x25
  0x8f6b4: adrp     x27, #0xf8000
  0x8f6b8: ldr      x26, [sp, #0xb8]  ; sel "setUpdating:"
  0x8f6bc: mov      x28, x23
  0x8f6c0: b.ne     #0x8f458
  0x8f6c4: add      x2, sp, #0x120
  0x8f6c8: add      x3, sp, #0x190
  0x8f6cc: ldr      x0, [sp, #0x88]
  0x8f6d0: mov      w4, #0x10
  0x8f6d4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x8f6d8: mov      x22, x0
  0x8f6dc: cbnz     x0, #0x8f454
  0x8f6e0: ldr      x0, [sp, #0x88]
  0x8f6e4: bl       #0xab994  ; objc: _objc_release
  0x8f6e8: ldr      x0, [sp, #0xb0]
  0x8f6ec: bl       #0xab994  ; objc: _objc_release
  0x8f6f0: ldr      x0, [sp, #0xc0]
  0x8f6f4: bl       #0xab994  ; objc: _objc_release
  0x8f6f8: ldr      x0, [sp, #0xc8]
  0x8f6fc: bl       #0xab994  ; objc: _objc_release
  0x8f700: mov      x0, x28
  0x8f704: bl       #0xab994  ; objc: _objc_release
  0x8f708: ldr      x0, [sp, #0x58]
  0x8f70c: bl       #0xab994  ; objc: _objc_release
  0x8f710: ldp      x24, x22, [sp, #0x40]
  0x8f714: ldp      x21, x25, [sp, #0x30]
  0x8f718: ldr      x20, [sp, #0x50]
  0x8f71c: ldr      x28, [sp, #0x78]
  0x8f720: mov      x0, x28
  0x8f724: bl       #0xab994  ; objc: _objc_release
  0x8f728: ldr      x0, [sp, #0x80]
  0x8f72c: bl       #0xab994  ; objc: _objc_release
  0x8f730: ldr      x19, [sp, #0x70]
  0x8f734: mov      w8, #0
  0x8f738: ldr      w9, [sp, #0xd4]
  0x8f73c: tbnz     w9, #0, #0x8f02c
  0x8f740: b        #0x8f74c
  0x8f744: bl       #0xaaa38
  0x8f748: b        #0x8f230
  0x8f74c: add      x19, x19, #1
  0x8f750: mov      x0, x22
  0x8f754: bl       #0xadd80  ; objc: count
  0x8f758: cmp      x19, x0
  0x8f75c: ldr      x23, [sp, #0x28]
  0x8f760: b.lo     #0x8f000
  0x8f764: adrp     x8, #0xf8000
  0x8f768: ldr      x0, [x8, #0xce0]  ; classref CATransaction
  0x8f76c: bl       #0xad5a0  ; objc: commit
  0x8f770: mov      x0, #0
  0x8f774: mov      w1, #0x1000
  0x8f778: movk     w1, #0x5f5e, lsl #16
  0x8f77c: bl       #0xab5f4  ; objc: _dispatch_time
  0x8f780: mov      x19, x0
  0x8f784: add      x8, sp, #0xd8
  0x8f788: adrp     x16, #0xdc000
  0x8f78c: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x8f790: mov      x17, x8
  0x8f794: movk     x17, #0x6ae1, lsl #48
  0x8f798: pacda    x16, x17
  0x8f79c: str      x16, [sp, #0xd8]
  0x8f7a0: adrp     x9, #0xc5000
  0x8f7a4: ldr      d0, [x9, #0x8f0]
  0x8f7a8: str      d0, [sp, #0xe0]
  0x8f7ac: add      x8, x8, #0x10
  0x8f7b0: adrp     x16, #0x8f000
  0x8f7b4: add      x16, x16, #0x814
  0x8f7b8: pacia    x16, x8
  0x8f7bc: adrp     x8, #0xde000
  0x8f7c0: add      x8, x8, #0x138
  0x8f7c4: stp      x16, x8, [sp, #0xe8]
  0x8f7c8: ldp      x8, x9, [sp, #0x18]
  0x8f7cc: stp      x9, x8, [sp, #0x108]
  0x8f7d0: ldp      x8, x0, [sp, #8]
  0x8f7d4: stp      x21, x0, [sp, #0xf8]
  0x8f7d8: str      x8, [sp, #0x118]
  0x8f7dc: bl       #0xab9a4  ; objc: _objc_retain
  0x8f7e0: mov      x20, x0
  0x8f7e4: adrp     x1, #0xdc000
  0x8f7e8: ldr      x1, [x1, #0x940]  ; classref __dispatch_main_q
  0x8f7ec: add      x2, sp, #0xd8
  0x8f7f0: mov      x0, x19
  0x8f7f4: bl       #0xab574  ; objc: _dispatch_after
  0x8f7f8: ldr      x0, [sp, #0x100]
  0x8f7fc: bl       #0xab994  ; objc: _objc_release
  0x8f800: mov      x0, x20
  0x8f804: bl       #0xab994  ; objc: _objc_release
  0x8f808: ldr      x0, [sp]
  0x8f80c: b        #0x8ee44
  0x8f810: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] publishPendingField  types=v16@0:8  imp=0x8f940 entry=0x8f948
  0x8f948: adrp     x8, #0xf9000
  0x8f94c: ldrsw    x8, [x8, #0x8c8]
  0x8f950: ldrb     w9, [x0, x8]  ; classref NSNumberFormatter
  0x8f954: tbnz     w9, #0, #0x8fb94

// == [inst] clockColor  types=@16@0:8  imp=0x90810 entry=0x90818
  0x90818: adrp     x8, #0xf9000
  0x9081c: ldrsw    x8, [x8, #0x8b8]
  0x90820: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x90824: ret      

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x90820 entry=0x90828
  0x90828: pacibsp  
  0x9082c: stp      x20, x19, [sp, #-0x20]!
  0x90830: stp      x29, x30, [sp, #0x10]
  0x90834: add      x29, sp, #0x10
  0x90838: mov      x19, x0
  0x9083c: adrp     x8, #0xf9000
  0x90840: ldrsw    x8, [x8, #0x8b8]
  0x90844: add      x0, x0, x8
  0x90848: mov      x1, #0
  0x9084c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x90850: adrp     x8, #0xf9000
  0x90854: ldrsw    x8, [x8, #0x8c4]
  0x90858: add      x0, x19, x8
  0x9085c: mov      x1, #0
  0x90860: bl       #0xaba14  ; objc: _objc_storeStrong
  0x90864: adrp     x8, #0xf9000
  0x90868: ldrsw    x8, [x8, #0x8c0]
  0x9086c: add      x0, x19, x8
  0x90870: mov      x1, #0
  0x90874: bl       #0xaba14  ; objc: _objc_storeStrong
  0x90878: adrp     x8, #0xf9000
  0x9087c: ldrsw    x8, [x8, #0x88c]
  0x90880: add      x0, x19, x8
  0x90884: mov      x1, #0
  0x90888: bl       #0xaba14  ; objc: _objc_storeStrong
  0x9088c: adrp     x8, #0xf9000
  0x90890: ldrsw    x8, [x8, #0x888]
  0x90894: add      x0, x19, x8
  0x90898: mov      x1, #0
  0x9089c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x908a0: adrp     x8, #0xf9000
  0x908a4: ldrsw    x8, [x8, #0x880]
  0x908a8: add      x0, x19, x8
  0x908ac: mov      x1, #0
  0x908b0: bl       #0xaba14  ; objc: _objc_storeStrong
  0x908b4: adrp     x8, #0xf9000
  0x908b8: ldrsw    x8, [x8, #0x870]
  0x908bc: add      x0, x19, x8
  0x908c0: mov      x1, #0
  0x908c4: bl       #0xaba14  ; objc: _objc_storeStrong
  0x908c8: adrp     x8, #0xf9000
  0x908cc: ldrsw    x8, [x8, #0x86c]
  0x908d0: add      x0, x19, x8
  0x908d4: mov      x1, #0
  0x908d8: bl       #0xaba14  ; objc: _objc_storeStrong
  0x908dc: adrp     x8, #0xf9000
  0x908e0: ldrsw    x8, [x8, #0x884]
  0x908e4: add      x0, x19, x8
  0x908e8: mov      x1, #0
  0x908ec: bl       #0xaba14  ; objc: _objc_storeStrong
  0x908f0: adrp     x8, #0xf9000
  0x908f4: ldrsw    x8, [x8, #0x868]
  0x908f8: add      x0, x19, x8
  0x908fc: mov      x1, #0
  0x90900: bl       #0xaba14  ; objc: _objc_storeStrong
  0x90904: adrp     x8, #0xf9000
  0x90908: ldrsw    x8, [x8, #0x874]
  0x9090c: add      x0, x19, x8
  0x90910: mov      x1, #0
  0x90914: ldp      x29, x30, [sp, #0x10]
  0x90918: ldp      x20, x19, [sp], #0x20
  0x9091c: autibsp  
  0x90920: eor      x16, x30, x30, lsl #1
  0x90924: tbz      x16, #0x3e, #0x9092c
  0x90928: brk      #0xc471
  0x9092c: b        #0xaba14  ; objc: _objc_storeStrong
