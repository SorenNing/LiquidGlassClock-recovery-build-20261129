// LGVibranceGlowView : UIView
// Raw method type decoding may be unreliable; verify ABI against instructions/properties.
// ivar {"name": "_vibrance", "type": "@\"LGVibranceView\"", "offset": 8, "size": 8}
// ivar {"name": "_glowMask", "type": "@\"CAGradientLayer\"", "offset": 16, "size": 8}
// ivar {"name": "_glowPoint", "type": "{CGPoint=\"x\"d\"y\"d}", "offset": 24, "size": 16}
// ivar {"name": "_visibilityDisplayLink", "type": "@\"CADisplayLink\"", "offset": 40, "size": 8}
// ivar {"name": "_releaseActive", "type": "B", "offset": 48, "size": 1}
// ivar {"name": "_releaseGeneration", "type": "Q", "offset": 56, "size": 8}
// ivar {"name": "_spreadsOnRelease", "type": "B", "offset": 64, "size": 1}
// ivar {"name": "_diameter", "type": "d", "offset": 72, "size": 8}

// methods glowPoint entry=0x973a8
0x973a8: adrp      x8, #0xf9000
0x973ac: ldrsw     x8, [x8, #0x998]
0x973b0: add       x8, x0, x8
0x973b4: ldp       d0, d1, [x8]
0x973b8: ret       

// methods brightness entry=0x973bc
0x973bc: adrp      x8, #0xf9000
0x973c0: ldrsw     x8, [x8, #0x99c]
0x973c4: ldr       x0, [x0, x8]
0x973c8: b         #0xacf40 ; brightness

// methods setBrightness: entry=0x973cc
0x973cc: adrp      x8, #0xf9000
0x973d0: ldrsw     x8, [x8, #0x99c]
0x973d4: ldr       x0, [x0, x8]
0x973d8: b         #0xb3700 ; setBrightness:

// methods initWithFrame: entry=0x973dc
0x973dc: pacibsp   
0x973e0: sub       sp, sp, #0x80
0x973e4: stp       x26, x25, [sp, #0x30]
0x973e8: stp       x24, x23, [sp, #0x40]
0x973ec: stp       x22, x21, [sp, #0x50]
0x973f0: stp       x20, x19, [sp, #0x60]
0x973f4: stp       x29, x30, [sp, #0x70]
0x973f8: add       x29, sp, #0x70
0x973fc: adrp      x8, #0xdc000
0x97400: ldr       x8, [x8, #0x938] ; ('sym', '___stack_chk_guard')
0x97404: ldr       x8, [x8]
0x97408: str       x8, [sp, #0x28]
0x9740c: adrp      x8, #0xf9000
0x97410: ldr       x8, [x8, #0x248] ; class LGVibranceGlowView
0x97414: stp       x0, x8, [sp]
0x97418: adrp      x8, #0xf6000
0x9741c: ldr       x1, [x8, #0x350] ; ref 'initWithFrame:'
0x97420: mov       x0, sp
0x97424: bl        #0xab944 ; _objc_msgSendSuper2
0x97428: mov       x19, x0
0x9742c: cbz       x0, #0x97650
0x97430: mov       x0, x19
0x97434: mov       w2, #0
0x97438: bl        #0xb7120 ; setUserInteractionEnabled:
0x9743c: mov       x0, x19
0x97440: mov       w2, #1
0x97444: bl        #0xb3140 ; setAccessibilityElementsHidden:
0x97448: mov       x0, x19
0x9744c: mov       w2, #1
0x97450: bl        #0xb3820 ; setClipsToBounds:
0x97454: movi      d0, #0000000000000000
0x97458: mov       x0, x19
0x9745c: bl        #0xb32e0 ; setAlpha:
0x97460: mov       x0, x19
0x97464: mov       w2, #1
0x97468: bl        #0xb4940 ; setHidden:
0x9746c: adrp      x8, #0xf8000
0x97470: ldr       x0, [x8, #0xe08] ; class LGVibranceView
0x97474: bl        #0xab834 ; _objc_alloc
0x97478: mov       x20, x0
0x9747c: mov       x0, x19
0x97480: bl        #0xacf00 ; bounds
0x97484: adrp      x8, #0xc5000
0x97488: ldr       d4, [x8, #0xef0]
0x9748c: adrp      x8, #0xc5000
0x97490: ldr       d5, [x8, #0xef8]
0x97494: mov       x0, x20
0x97498: bl        #0xafbc0 ; initWithFrame:saturation:contrast:
0x9749c: adrp      x8, #0xf9000
0x974a0: ldrsw     x24, [x8, #0x99c]
0x974a4: ldr       x8, [x19, x24]
0x974a8: str       x0, [x19, x24]
0x974ac: mov       x0, x8
0x974b0: bl        #0xab994 ; _objc_release
0x974b4: ldr       x0, [x19, x24]
0x974b8: adrp      x8, #0xc5000
0x974bc: ldr       d0, [x8, #0x988]
0x974c0: bl        #0xb3700 ; setBrightness:
0x974c4: ldr       x0, [x19, x24]
0x974c8: bl        #0xb0680 ; layer
0x974cc: mov       x29, x29
0x974d0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x974d4: mov       x20, x0
0x974d8: movi      d0, #0000000000000000
0x974dc: bl        #0xb3ca0 ; setCornerRadius:
0x974e0: mov       x0, x20
0x974e4: bl        #0xab994 ; _objc_release
0x974e8: adrp      x8, #0xf8000
0x974ec: ldr       x0, [x8, #0xe90] ; ('sym', '_OBJC_CLASS_$_CAGradientLayer')
0x974f0: bl        #0xb0680 ; layer
0x974f4: mov       x29, x29
0x974f8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x974fc: adrp      x8, #0xf9000
0x97500: ldrsw     x25, [x8, #0x9a0]
0x97504: ldr       x8, [x19, x25]
0x97508: str       x0, [x19, x25]
0x9750c: mov       x0, x8
0x97510: bl        #0xab994 ; _objc_release
0x97514: adrp      x8, #0xdc000
0x97518: ldr       x8, [x8, #0x8b0] ; ('sym', '_kCAGradientLayerRadial')
0x9751c: ldr       x2, [x8]
0x97520: ldr       x0, [x19, x25]
0x97524: bl        #0xb7080 ; setType:
0x97528: ldr       x0, [x19, x25]
0x9752c: fmov      d0, #0.50000000
0x97530: fmov      d1, #0.50000000
0x97534: bl        #0xb67c0 ; setStartPoint:
0x97538: ldr       x0, [x19, x25]
0x9753c: fmov      d0, #1.00000000
0x97540: fmov      d1, #1.00000000
0x97544: bl        #0xb4260 ; setEndPoint:
0x97548: adrp      x22, #0xf8000
0x9754c: ldr       x0, [x22, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x97550: bl        #0xb93e0 ; whiteColor
0x97554: mov       x29, x29
0x97558: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9755c: mov       x20, x0
0x97560: bl        #0xab9b4 ; _objc_retainAutorelease
0x97564: bl        #0xabc20 ; CGColor
0x97568: str       x0, [sp, #0x10]
0x9756c: ldr       x0, [x22, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x97570: adrp      x8, #0xc5000
0x97574: ldr       d1, [x8, #0xa30]
0x97578: fmov      d0, #1.00000000
0x9757c: bl        #0xad560 ; colorWithWhite:alpha:
0x97580: mov       x29, x29
0x97584: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97588: mov       x21, x0
0x9758c: bl        #0xab9b4 ; _objc_retainAutorelease
0x97590: bl        #0xabc20 ; CGColor
0x97594: str       x0, [sp, #0x18]
0x97598: ldr       x0, [x22, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x9759c: bl        #0xad2e0 ; clearColor
0x975a0: mov       x29, x29
0x975a4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x975a8: mov       x22, x0
0x975ac: bl        #0xab9b4 ; _objc_retainAutorelease
0x975b0: bl        #0xabc20 ; CGColor
0x975b4: str       x0, [sp, #0x20]
0x975b8: adrp      x8, #0xf8000
0x975bc: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0x975c0: add       x2, sp, #0x10
0x975c4: mov       w3, #3
0x975c8: bl        #0xac8a0 ; arrayWithObjects:count:
0x975cc: mov       x29, x29
0x975d0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x975d4: mov       x23, x0
0x975d8: ldr       x0, [x19, x25]
0x975dc: mov       x2, x23
0x975e0: bl        #0xb3960 ; setColors:
0x975e4: mov       x0, x23
0x975e8: bl        #0xab994 ; _objc_release
0x975ec: mov       x0, x22
0x975f0: bl        #0xab994 ; _objc_release
0x975f4: mov       x0, x21
0x975f8: bl        #0xab994 ; _objc_release
0x975fc: mov       x0, x20
0x97600: bl        #0xab994 ; _objc_release
0x97604: ldr       x0, [x19, x25]
0x97608: adrp      x2, #0xe7000
0x9760c: add       x2, x2, #0x7e8
0x97610: bl        #0xb5140 ; setLocations:
0x97614: ldr       x20, [x19, x25]
0x97618: ldr       x0, [x19, x24]
0x9761c: bl        #0xb0680 ; layer
0x97620: mov       x29, x29
0x97624: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97628: mov       x21, x0
0x9762c: mov       x2, x20
0x97630: bl        #0xb51a0 ; setMask:
0x97634: mov       x0, x21
0x97638: bl        #0xab994 ; _objc_release
0x9763c: ldr       x2, [x19, x24]
0x97640: mov       x0, x19
0x97644: bl        #0xac280 ; addSubview:
0x97648: mov       x0, x19
0x9764c: bl        #0xab9a4 ; _objc_retain
0x97650: mov       x0, x19
0x97654: bl        #0xab994 ; _objc_release
0x97658: ldr       x8, [sp, #0x28]
0x9765c: adrp      x9, #0xdc000
0x97660: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0x97664: ldr       x9, [x9]
0x97668: cmp       x9, x8
0x9766c: b.ne      #0x97690
0x97670: mov       x0, x19
0x97674: ldp       x29, x30, [sp, #0x70]
0x97678: ldp       x20, x19, [sp, #0x60]
0x9767c: ldp       x22, x21, [sp, #0x50]
0x97680: ldp       x24, x23, [sp, #0x40]
0x97684: ldp       x26, x25, [sp, #0x30]
0x97688: add       sp, sp, #0x80
0x9768c: retab     
0x97690: bl        #0xab484 ; ___stack_chk_fail

// methods layoutSubviews entry=0x97694
0x97694: pacibsp   
0x97698: sub       sp, sp, #0x30
0x9769c: stp       x20, x19, [sp, #0x10]
0x976a0: stp       x29, x30, [sp, #0x20]
0x976a4: add       x29, sp, #0x20
0x976a8: mov       x19, x0
0x976ac: adrp      x8, #0xf9000
0x976b0: ldr       x8, [x8, #0x248] ; class LGVibranceGlowView
0x976b4: stp       x0, x8, [sp]
0x976b8: adrp      x8, #0xf4000
0x976bc: ldr       x1, [x8, #0xda8] ; ref 'layoutSubviews'
0x976c0: mov       x0, sp
0x976c4: bl        #0xab944 ; _objc_msgSendSuper2
0x976c8: mov       x0, x19
0x976cc: bl        #0xacf00 ; bounds
0x976d0: adrp      x8, #0xf9000
0x976d4: ldrsw     x8, [x8, #0x99c]
0x976d8: ldr       x0, [x19, x8]
0x976dc: bl        #0xb4580 ; setFrame:
0x976e0: adrp      x8, #0xf9000
0x976e4: ldrsw     x8, [x8, #0x998]
0x976e8: add       x8, x19, x8
0x976ec: ldp       d0, d1, [x8]
0x976f0: mov       x0, x19
0x976f4: bl        #0xb1340 ; moveToPoint:
0x976f8: ldp       x29, x30, [sp, #0x20]
0x976fc: ldp       x20, x19, [sp, #0x10]
0x97700: add       sp, sp, #0x30
0x97704: retab     

// methods didMoveToSuperview entry=0x97708
0x97708: pacibsp   
0x9770c: sub       sp, sp, #0x30
0x97710: stp       x20, x19, [sp, #0x10]
0x97714: stp       x29, x30, [sp, #0x20]
0x97718: add       x29, sp, #0x20
0x9771c: mov       x19, x0
0x97720: adrp      x8, #0xf9000
0x97724: ldr       x8, [x8, #0x248] ; class LGVibranceGlowView
0x97728: stp       x0, x8, [sp]
0x9772c: adrp      x8, #0xf4000
0x97730: ldr       x1, [x8, #0xdf0] ; ref 'didMoveToSuperview'
0x97734: mov       x0, sp
0x97738: bl        #0xab944 ; _objc_msgSendSuper2
0x9773c: mov       x0, x19
0x97740: bl        #0xb8060 ; superview
0x97744: mov       x29, x29
0x97748: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9774c: mov       x20, x0
0x97750: bl        #0xab994 ; _objc_release
0x97754: cbnz      x20, #0x97760
0x97758: mov       x0, x19
0x9775c: bl        #0xb7c80 ; stopGlow
0x97760: ldp       x29, x30, [sp, #0x20]
0x97764: ldp       x20, x19, [sp, #0x10]
0x97768: add       sp, sp, #0x30
0x9776c: retab     

// methods didMoveToWindow entry=0x97770
0x97770: pacibsp   
0x97774: sub       sp, sp, #0x30
0x97778: stp       x20, x19, [sp, #0x10]
0x9777c: stp       x29, x30, [sp, #0x20]
0x97780: add       x29, sp, #0x20
0x97784: mov       x19, x0
0x97788: adrp      x8, #0xf9000
0x9778c: ldr       x8, [x8, #0x248] ; class LGVibranceGlowView
0x97790: stp       x0, x8, [sp]
0x97794: adrp      x8, #0xf4000
0x97798: ldr       x1, [x8, #0xe08] ; ref 'didMoveToWindow'
0x9779c: mov       x0, sp
0x977a0: bl        #0xab944 ; _objc_msgSendSuper2
0x977a4: mov       x0, x19
0x977a8: bl        #0xb9660 ; window
0x977ac: mov       x29, x29
0x977b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x977b4: mov       x20, x0
0x977b8: bl        #0xab994 ; _objc_release
0x977bc: cbnz      x20, #0x977c8
0x977c0: mov       x0, x19
0x977c4: bl        #0xb7c80 ; stopGlow
0x977c8: ldp       x29, x30, [sp, #0x20]
0x977cc: ldp       x20, x19, [sp, #0x10]
0x977d0: add       sp, sp, #0x30
0x977d4: retab     

// methods hostIsVisible entry=0x977d8
0x977d8: pacibsp   
0x977dc: stp       d9, d8, [sp, #-0x40]!
0x977e0: stp       x22, x21, [sp, #0x10]
0x977e4: stp       x20, x19, [sp, #0x20]
0x977e8: stp       x29, x30, [sp, #0x30]
0x977ec: add       x29, sp, #0x30
0x977f0: mov       x19, x0
0x977f4: bl        #0xb8060 ; superview
0x977f8: mov       x29, x29
0x977fc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97800: mov       x20, x0
0x97804: cbz       x0, #0x978dc
0x97808: mov       x0, x19
0x9780c: bl        #0xb9660 ; window
0x97810: mov       x29, x29
0x97814: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97818: mov       x21, x0
0x9781c: bl        #0xab994 ; _objc_release
0x97820: mov       x0, x20
0x97824: bl        #0xab994 ; _objc_release
0x97828: cbz       x21, #0x978c0
0x9782c: mov       x0, x19
0x97830: bl        #0xb8060 ; superview
0x97834: mov       x29, x29
0x97838: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9783c: cbz       x0, #0x978d8
0x97840: mov       x19, x0
0x97844: adrp      x8, #0xc5000
0x97848: ldr       d8, [x8, #0x980]
0x9784c: mov       x0, x19
0x97850: bl        #0xb0240 ; isHidden
0x97854: tbnz      w0, #0, #0x978c8
0x97858: mov       x0, x19
0x9785c: bl        #0xac460 ; alpha
0x97860: fcmp      d0, d8
0x97864: b.ls      #0x978c8
0x97868: mov       x0, x19
0x9786c: bl        #0xb0680 ; layer
0x97870: mov       x29, x29
0x97874: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97878: mov       x20, x0
0x9787c: bl        #0xb1880 ; opacity
0x97880: fcvt      d9, s0
0x97884: mov       x0, x20
0x97888: bl        #0xab994 ; _objc_release
0x9788c: fcmp      d9, d8
0x97890: b.ls      #0x978c8
0x97894: mov       x0, x19
0x97898: bl        #0xb8060 ; superview
0x9789c: mov       x29, x29
0x978a0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x978a4: mov       x20, x0
0x978a8: mov       x0, x19
0x978ac: bl        #0xab994 ; _objc_release
0x978b0: mov       x19, x20
0x978b4: cbnz      x20, #0x9784c
0x978b8: mov       w20, #1
0x978bc: b         #0x978cc
0x978c0: mov       w20, #0
0x978c4: b         #0x978dc
0x978c8: mov       w20, #0
0x978cc: mov       x0, x19
0x978d0: bl        #0xab994 ; _objc_release
0x978d4: b         #0x978dc
0x978d8: mov       w20, #1
0x978dc: mov       x0, x20
0x978e0: ldp       x29, x30, [sp, #0x30]
0x978e4: ldp       x20, x19, [sp, #0x20]
0x978e8: ldp       x22, x21, [sp, #0x10]
0x978ec: ldp       d9, d8, [sp], #0x40
0x978f0: retab     

// methods checkHostVisibility: entry=0x978f4
0x978f4: pacibsp   
0x978f8: stp       x20, x19, [sp, #-0x20]!
0x978fc: stp       x29, x30, [sp, #0x10]
0x97900: add       x29, sp, #0x10
0x97904: mov       x19, x0
0x97908: bl        #0xaf7e0 ; hostIsVisible
0x9790c: tbz       w0, #0, #0x9791c
0x97910: ldp       x29, x30, [sp, #0x10]
0x97914: ldp       x20, x19, [sp], #0x20
0x97918: retab     
0x9791c: mov       x0, x19
0x97920: ldp       x29, x30, [sp, #0x10]
0x97924: ldp       x20, x19, [sp], #0x20
0x97928: autibsp   
0x9792c: eor       x16, x30, x30, lsl #1
0x97930: tbz       x16, #0x3e, #0x97938
0x97934: brk       #0xc471
0x97938: b         #0xb7c80 ; stopGlow

// methods startVisibilityCheck entry=0x9793c
0x9793c: pacibsp   
0x97940: stp       x20, x19, [sp, #-0x20]!
0x97944: stp       x29, x30, [sp, #0x10]
0x97948: add       x29, sp, #0x10
0x9794c: mov       x19, x0
0x97950: bl        #0xb7900 ; spreadsOnRelease
0x97954: cbz       w0, #0x97968
0x97958: adrp      x8, #0xf9000
0x9795c: ldrsw     x20, [x8, #0x9a4] ; ref '__TEXT'
0x97960: ldr       x8, [x19, x20]
0x97964: cbz       x8, #0x97974
0x97968: ldp       x29, x30, [sp, #0x10]
0x9796c: ldp       x20, x19, [sp], #0x20
0x97970: retab     
0x97974: adrp      x8, #0xf8000
0x97978: ldr       x0, [x8, #0xe80] ; ('sym', '_OBJC_CLASS_$_CADisplayLink')
0x9797c: adrp      x8, #0xf5000
0x97980: ldr       x3, [x8, #0x348] ; ref 'checkHostVisibility:'
0x97984: mov       x2, x19
0x97988: bl        #0xae4a0 ; displayLinkWithTarget:selector:
0x9798c: mov       x29, x29
0x97990: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97994: ldr       x8, [x19, x20]
0x97998: str       x0, [x19, x20]
0x9799c: mov       x0, x8
0x979a0: bl        #0xab994 ; _objc_release
0x979a4: ldr       x0, [x19, x20]
0x979a8: mov       w2, #0x1e
0x979ac: bl        #0xb5c80 ; setPreferredFramesPerSecond:
0x979b0: ldr       x19, [x19, x20]
0x979b4: adrp      x8, #0xf8000
0x979b8: ldr       x0, [x8, #0xe88] ; ('sym', '_OBJC_CLASS_$_NSRunLoop')
0x979bc: bl        #0xb0ee0 ; mainRunLoop
0x979c0: mov       x29, x29
0x979c4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x979c8: mov       x20, x0
0x979cc: adrp      x8, #0xdc000
0x979d0: ldr       x8, [x8, #0x7d8] ; ('sym', '_NSRunLoopCommonModes')
0x979d4: ldr       x3, [x8]
0x979d8: mov       x0, x19
0x979dc: mov       x2, x20
0x979e0: bl        #0xac300 ; addToRunLoop:forMode:
0x979e4: mov       x0, x20
0x979e8: ldp       x29, x30, [sp, #0x10]
0x979ec: ldp       x20, x19, [sp], #0x20
0x979f0: autibsp   
0x979f4: eor       x16, x30, x30, lsl #1
0x979f8: tbz       x16, #0x3e, #0x97a00
0x979fc: brk       #0xc471
0x97a00: b         #0xab994 ; _objc_release

// methods stopVisibilityCheck entry=0x97a04
0x97a04: pacibsp   
0x97a08: stp       x20, x19, [sp, #-0x20]!
0x97a0c: stp       x29, x30, [sp, #0x10]
0x97a10: add       x29, sp, #0x10
0x97a14: mov       x19, x0
0x97a18: adrp      x8, #0xf9000
0x97a1c: ldrsw     x20, [x8, #0x9a4] ; ref '__TEXT'
0x97a20: ldr       x0, [x0, x20]
0x97a24: bl        #0xaff60 ; invalidate
0x97a28: ldr       x0, [x19, x20]
0x97a2c: str       xzr, [x19, x20]
0x97a30: ldp       x29, x30, [sp, #0x10]
0x97a34: ldp       x20, x19, [sp], #0x20
0x97a38: autibsp   
0x97a3c: eor       x16, x30, x30, lsl #1
0x97a40: tbz       x16, #0x3e, #0x97a48
0x97a44: brk       #0xc471
0x97a48: b         #0xab994 ; _objc_release

// methods moveToPoint: entry=0x97a4c
0x97a4c: adrp      x8, #0xf9000
0x97a50: ldrsw     x8, [x8, #0x9a8]
0x97a54: ldrb      w8, [x0, x8]
0x97a58: tbz       w8, #0, #0x97a60
0x97a5c: ret       

// methods showAtPoint: entry=0x97b40
0x97b40: pacibsp   
0x97b44: sub       sp, sp, #0xb0
0x97b48: stp       d9, d8, [sp, #0x50]
0x97b4c: stp       x26, x25, [sp, #0x60]
0x97b50: stp       x24, x23, [sp, #0x70]
0x97b54: stp       x22, x21, [sp, #0x80]
0x97b58: stp       x20, x19, [sp, #0x90]
0x97b5c: stp       x29, x30, [sp, #0xa0]
0x97b60: add       x29, sp, #0xa0
0x97b64: fmov      d8, d1
0x97b68: fmov      d9, d0
0x97b6c: mov       x19, x0
0x97b70: adrp      x8, #0xdc000
0x97b74: ldr       x8, [x8, #0x938] ; ('sym', '___stack_chk_guard')
0x97b78: ldr       x8, [x8]
0x97b7c: str       x8, [sp, #0x48]
0x97b80: bl        #0xaf7e0 ; hostIsVisible
0x97b84: tbz       w0, #0, #0x97de4
0x97b88: adrp      x8, #0xf9000
0x97b8c: ldrsw     x8, [x8, #0x9a8]
0x97b90: strb      wzr, [x19, x8]
0x97b94: adrp      x8, #0xf9000
0x97b98: ldrsw     x8, [x8, #0x9ac]
0x97b9c: ldr       x9, [x19, x8]
0x97ba0: add       x9, x9, #1
0x97ba4: str       x9, [x19, x8]
0x97ba8: adrp      x24, #0xf8000
0x97bac: ldr       x0, [x24, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x97bb0: bl        #0xacd00 ; begin
0x97bb4: ldr       x0, [x24, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x97bb8: mov       w2, #1
0x97bbc: bl        #0xb4080 ; setDisableActions:
0x97bc0: adrp      x8, #0xf9000
0x97bc4: ldrsw     x25, [x8, #0x9a0]
0x97bc8: ldr       x0, [x19, x25]
0x97bcc: adrp      x2, #0xe5000
0x97bd0: add       x2, x2, #0xba8 ; CFSTR 'releaseRingBounds'
0x97bd4: bl        #0xb27a0 ; removeAnimationForKey:
0x97bd8: ldr       x0, [x19, x25]
0x97bdc: adrp      x2, #0xe5000
0x97be0: add       x2, x2, #0xbc8 ; CFSTR 'releaseRingColors'
0x97be4: bl        #0xb27a0 ; removeAnimationForKey:
0x97be8: mov       x0, x19
0x97bec: fmov      d0, d9
0x97bf0: fmov      d1, d8
0x97bf4: bl        #0xb1340 ; moveToPoint:
0x97bf8: ldr       x0, [x19, x25]
0x97bfc: fmov      d0, #0.50000000
0x97c00: fmov      d1, #0.50000000
0x97c04: bl        #0xb67c0 ; setStartPoint:
0x97c08: ldr       x0, [x19, x25]
0x97c0c: fmov      d0, #1.00000000
0x97c10: fmov      d1, #1.00000000
0x97c14: bl        #0xb4260 ; setEndPoint:
0x97c18: adrp      x22, #0xf8000
0x97c1c: ldr       x0, [x22, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x97c20: bl        #0xb93e0 ; whiteColor
0x97c24: mov       x29, x29
0x97c28: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97c2c: mov       x20, x0
0x97c30: bl        #0xab9b4 ; _objc_retainAutorelease
0x97c34: bl        #0xabc20 ; CGColor
0x97c38: str       x0, [sp, #0x30]
0x97c3c: ldr       x0, [x22, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x97c40: adrp      x8, #0xc5000
0x97c44: ldr       d1, [x8, #0xa30]
0x97c48: fmov      d0, #1.00000000
0x97c4c: bl        #0xad560 ; colorWithWhite:alpha:
0x97c50: mov       x29, x29
0x97c54: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97c58: mov       x21, x0
0x97c5c: bl        #0xab9b4 ; _objc_retainAutorelease
0x97c60: bl        #0xabc20 ; CGColor
0x97c64: str       x0, [sp, #0x38]
0x97c68: ldr       x0, [x22, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x97c6c: bl        #0xad2e0 ; clearColor
0x97c70: mov       x29, x29
0x97c74: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97c78: mov       x22, x0
0x97c7c: bl        #0xab9b4 ; _objc_retainAutorelease
0x97c80: bl        #0xabc20 ; CGColor
0x97c84: str       x0, [sp, #0x40]
0x97c88: adrp      x8, #0xf8000
0x97c8c: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0x97c90: add       x2, sp, #0x30
0x97c94: mov       w3, #3
0x97c98: bl        #0xac8a0 ; arrayWithObjects:count:
0x97c9c: mov       x29, x29
0x97ca0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x97ca4: mov       x23, x0
0x97ca8: ldr       x0, [x19, x25]
0x97cac: mov       x2, x23
0x97cb0: bl        #0xb3960 ; setColors:
0x97cb4: mov       x0, x23
0x97cb8: bl        #0xab994 ; _objc_release
0x97cbc: mov       x0, x22
0x97cc0: bl        #0xab994 ; _objc_release
0x97cc4: mov       x0, x21
0x97cc8: bl        #0xab994 ; _objc_release
0x97ccc: mov       x0, x20
0x97cd0: bl        #0xab994 ; _objc_release
0x97cd4: ldr       x0, [x19, x25]
0x97cd8: adrp      x2, #0xe7000
0x97cdc: add       x2, x2, #0x800
0x97ce0: bl        #0xb5140 ; setLocations:
0x97ce4: ldr       x0, [x24, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x97ce8: bl        #0xad5a0 ; commit
0x97cec: mov       x0, x19
0x97cf0: mov       w2, #0
0x97cf4: bl        #0xb4940 ; setHidden:
0x97cf8: adrp      x8, #0xf9000
0x97cfc: ldrsw     x8, [x8, #0x99c]
0x97d00: ldr       x0, [x19, x8]
0x97d04: mov       w2, #0
0x97d08: bl        #0xb4940 ; setHidden:
0x97d0c: mov       x0, x19
0x97d10: bl        #0xb7900 ; spreadsOnRelease
0x97d14: cmp       w0, #0
0x97d18: adrp      x8, #0xc7000
0x97d1c: ldr       s0, [x8, #0x8f0]
0x97d20: fmov      s1, #1.00000000
0x97d24: fcsel     s0, s0, s1, ne
0x97d28: adrp      x8, #0xc5000
0x97d2c: ldr       d8, [x8, #0x9b0]
0x97d30: mov       x0, x19
0x97d34: fmov      d1, d8
0x97d38: bl        #0xac4c0 ; animateMaskOpacity:duration:
0x97d3c: adrp      x8, #0xf8000
0x97d40: ldr       x0, [x8, #0xd80] ; ('sym', '_OBJC_CLASS_$_UIView')
0x97d44: add       x8, sp, #8
0x97d48: adrp      x16, #0xdc000
0x97d4c: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x97d50: mov       x17, x8
0x97d54: movk      x17, #0x6ae1, lsl #48
0x97d58: pacda     x16, x17
0x97d5c: str       x16, [sp, #8]
0x97d60: adrp      x9, #0xc5000
0x97d64: ldr       d0, [x9, #0x8f0]
0x97d68: str       d0, [sp, #0x10]
0x97d6c: add       x8, x8, #0x10
0x97d70: adrp      x16, #0x97000
0x97d74: add       x16, x16, #0xe34
0x97d78: pacia     x16, x8
0x97d7c: adrp      x8, #0xdc000
0x97d80: add       x8, x8, #0xb00
0x97d84: stp       x16, x8, [sp, #0x18]
0x97d88: str       x19, [sp, #0x28]
0x97d8c: movi      d1, #0000000000000000
0x97d90: add       x3, sp, #8
0x97d94: fmov      d0, d8
0x97d98: mov       w2, #6
0x97d9c: mov       x4, #0
0x97da0: bl        #0xac500 ; animateWithDuration:delay:options:animations:completion:
0x97da4: mov       x0, x19
0x97da8: bl        #0xb7ac0 ; startVisibilityCheck
0x97dac: ldr       x8, [sp, #0x48]
0x97db0: adrp      x9, #0xdc000
0x97db4: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0x97db8: ldr       x9, [x9]
0x97dbc: cmp       x9, x8
0x97dc0: b.ne      #0x97e30
0x97dc4: ldp       x29, x30, [sp, #0xa0]
0x97dc8: ldp       x20, x19, [sp, #0x90]
0x97dcc: ldp       x22, x21, [sp, #0x80]
0x97dd0: ldp       x24, x23, [sp, #0x70]
0x97dd4: ldp       x26, x25, [sp, #0x60]
0x97dd8: ldp       d9, d8, [sp, #0x50]
0x97ddc: add       sp, sp, #0xb0
0x97de0: retab     
0x97de4: ldr       x8, [sp, #0x48]
0x97de8: adrp      x9, #0xdc000
0x97dec: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0x97df0: ldr       x9, [x9]
0x97df4: cmp       x9, x8
0x97df8: b.ne      #0x97e30
0x97dfc: mov       x0, x19
0x97e00: ldp       x29, x30, [sp, #0xa0]
0x97e04: ldp       x20, x19, [sp, #0x90]
0x97e08: ldp       x22, x21, [sp, #0x80]
0x97e0c: ldp       x24, x23, [sp, #0x70]
0x97e10: ldp       x26, x25, [sp, #0x60]
0x97e14: ldp       d9, d8, [sp, #0x50]
0x97e18: add       sp, sp, #0xb0
0x97e1c: autibsp   
0x97e20: eor       x16, x30, x30, lsl #1
0x97e24: tbz       x16, #0x3e, #0x97e2c
0x97e28: brk       #0xc471
0x97e2c: b         #0xb7c80 ; stopGlow
0x97e30: bl        #0xab484 ; ___stack_chk_fail
0x97e34: ldr       x0, [x0, #0x20]
0x97e38: fmov      d0, #1.00000000
0x97e3c: b         #0xb32e0 ; setAlpha:

// methods hideGlow entry=0x97e40
0x97e40: pacibsp   
0x97e44: sub       sp, sp, #0x180
0x97e48: stp       d15, d14, [sp, #0xe0]
0x97e4c: stp       d13, d12, [sp, #0xf0]
0x97e50: stp       d11, d10, [sp, #0x100]
0x97e54: stp       d9, d8, [sp, #0x110]
0x97e58: stp       x28, x27, [sp, #0x120]
0x97e5c: stp       x26, x25, [sp, #0x130]
0x97e60: stp       x24, x23, [sp, #0x140]
0x97e64: stp       x22, x21, [sp, #0x150]
0x97e68: stp       x20, x19, [sp, #0x160]
0x97e6c: stp       x29, x30, [sp, #0x170]
0x97e70: add       x29, sp, #0x170
0x97e74: mov       x19, x0
0x97e78: bl        #0xaf7e0 ; hostIsVisible
0x97e7c: tbz       w0, #0, #0x97ec8
0x97e80: mov       x0, x19
0x97e84: bl        #0xb7900 ; spreadsOnRelease
0x97e88: cbz       w0, #0x97f0c
0x97e8c: adrp      x8, #0xf9000
0x97e90: ldrsw     x20, [x8, #0x9a8]
0x97e94: ldrb      w8, [x19, x20]
0x97e98: tbnz      w8, #0, #0x97fcc
0x97e9c: mov       x0, x19
0x97ea0: bl        #0xb0240 ; isHidden
0x97ea4: cbz       w0, #0x97eb8
0x97ea8: mov       x0, x19
0x97eac: bl        #0xac460 ; alpha
0x97eb0: fcmp      d0, #0.0
0x97eb4: b.eq      #0x97fcc
0x97eb8: mov       w8, #1
0x97ebc: strb      w8, [x19, x20]
0x97ec0: bl        #0xab3d4 ; _UIAccessibilityIsReduceMotionEnabled
0x97ec4: cbz       w0, #0x97ffc
0x97ec8: mov       x0, x19
0x97ecc: ldp       x29, x30, [sp, #0x170]
0x97ed0: ldp       x20, x19, [sp, #0x160]
0x97ed4: ldp       x22, x21, [sp, #0x150]
0x97ed8: ldp       x24, x23, [sp, #0x140]
0x97edc: ldp       x26, x25, [sp, #0x130]
0x97ee0: ldp       x28, x27, [sp, #0x120]
0x97ee4: ldp       d9, d8, [sp, #0x110]
0x97ee8: ldp       d11, d10, [sp, #0x100]
0x97eec: ldp       d13, d12, [sp, #0xf0]
0x97ef0: ldp       d15, d14, [sp, #0xe0]
0x97ef4: add       sp, sp, #0x180
0x97ef8: autibsp   
0x97efc: eor       x16, x30, x30, lsl #1
0x97f00: tbz       x16, #0x3e, #0x97f08
0x97f04: brk       #0xc471
0x97f08: b         #0xb7c80 ; stopGlow
0x97f0c: adrp      x8, #0xc7000
0x97f10: ldr       d8, [x8, #0x8a8]
0x97f14: movi      d0, #0000000000000000
0x97f18: mov       x0, x19
0x97f1c: fmov      d1, d8
0x97f20: bl        #0xac4c0 ; animateMaskOpacity:duration:
0x97f24: adrp      x8, #0xf8000
0x97f28: ldr       x0, [x8, #0xd80] ; ('sym', '_OBJC_CLASS_$_UIView')
0x97f2c: add       x8, sp, #0x80
0x97f30: adrp      x16, #0xdc000
0x97f34: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x97f38: mov       x17, x8
0x97f3c: movk      x17, #0x6ae1, lsl #48
0x97f40: pacda     x16, x17
0x97f44: str       x16, [sp, #0x80]
0x97f48: adrp      x9, #0xc5000
0x97f4c: ldr       d0, [x9, #0x8f0]
0x97f50: str       d0, [sp, #0x88]
0x97f54: add       x8, x8, #0x10
0x97f58: adrp      x9, #0xdc000
0x97f5c: add       x9, x9, #0xb00
0x97f60: adrp      x16, #0x98000
0x97f64: add       x16, x16, #0x6f4
0x97f68: pacia     x16, x8
0x97f6c: stp       x16, x9, [sp, #0x90]
0x97f70: str       x19, [sp, #0xa0]
0x97f74: add       x8, sp, #0x58
0x97f78: adrp      x16, #0xdc000
0x97f7c: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x97f80: mov       x17, x8
0x97f84: movk      x17, #0x6ae1, lsl #48
0x97f88: pacda     x16, x17
0x97f8c: str       x16, [sp, #0x58]
0x97f90: str       d0, [sp, #0x60]
0x97f94: add       x8, x8, #0x10
0x97f98: adrp      x16, #0x98000
0x97f9c: add       x16, x16, #0x700
0x97fa0: pacia     x16, x8
0x97fa4: adrp      x8, #0xdc000
0x97fa8: add       x8, x8, #0xdd0
0x97fac: stp       x16, x8, [sp, #0x68]
0x97fb0: str       x19, [sp, #0x78]
0x97fb4: movi      d1, #0000000000000000
0x97fb8: add       x3, sp, #0x80
0x97fbc: add       x4, sp, #0x58
0x97fc0: fmov      d0, d8
0x97fc4: mov       w2, #6
0x97fc8: bl        #0xac500 ; animateWithDuration:delay:options:animations:completion:
0x97fcc: ldp       x29, x30, [sp, #0x170]
0x97fd0: ldp       x20, x19, [sp, #0x160]
0x97fd4: ldp       x22, x21, [sp, #0x150]
0x97fd8: ldp       x24, x23, [sp, #0x140]
0x97fdc: ldp       x26, x25, [sp, #0x130]
0x97fe0: ldp       x28, x27, [sp, #0x120]
0x97fe4: ldp       d9, d8, [sp, #0x110]
0x97fe8: ldp       d11, d10, [sp, #0x100]
0x97fec: ldp       d13, d12, [sp, #0xf0]
0x97ff0: ldp       d15, d14, [sp, #0xe0]
0x97ff4: add       sp, sp, #0x180
0x97ff8: retab     
0x97ffc: adrp      x8, #0xf9000
0x98000: ldrsw     x25, [x8, #0x9a0]
0x98004: ldr       x0, [x19, x25]
0x98008: bl        #0xb21a0 ; presentationLayer
0x9800c: mov       x29, x29
0x98010: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98014: mov       x20, x0
0x98018: cbz       x0, #0x98044
0x9801c: mov       x0, x20
0x98020: bl        #0xacf00 ; bounds
0x98024: stp       d1, d0, [sp, #0x20]
0x98028: fmov      d12, d2
0x9802c: str       d3, [sp, #0x10]
0x98030: mov       x0, x20
0x98034: bl        #0xb1fc0 ; position
0x98038: stp       d1, d0, [sp, #0x30]
0x9803c: mov       x0, x20
0x98040: b         #0x98068
0x98044: ldr       x0, [x19, x25]
0x98048: bl        #0xacf00 ; bounds
0x9804c: stp       d1, d0, [sp, #0x20]
0x98050: fmov      d12, d2
0x98054: str       d3, [sp, #0x10]
0x98058: ldr       x0, [x19, x25]
0x9805c: bl        #0xb1fc0 ; position
0x98060: stp       d1, d0, [sp, #0x30]
0x98064: ldr       x0, [x19, x25]
0x98068: bl        #0xb1880 ; opacity
0x9806c: fmov      s14, s0
0x98070: mov       x0, x19
0x98074: bl        #0xb0680 ; layer
0x98078: mov       x29, x29
0x9807c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98080: mov       x21, x0
0x98084: bl        #0xb21a0 ; presentationLayer
0x98088: mov       x29, x29
0x9808c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98090: mov       x22, x0
0x98094: str       x20, [sp, #0x48]
0x98098: cbz       x0, #0x980dc
0x9809c: mov       x0, x19
0x980a0: bl        #0xb0680 ; layer
0x980a4: mov       x29, x29
0x980a8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x980ac: mov       x23, x0
0x980b0: bl        #0xb21a0 ; presentationLayer
0x980b4: mov       x29, x29
0x980b8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x980bc: mov       x24, x0
0x980c0: bl        #0xb1880 ; opacity
0x980c4: fcvt      d15, s0
0x980c8: mov       x0, x24
0x980cc: bl        #0xab994 ; _objc_release
0x980d0: mov       x0, x23
0x980d4: bl        #0xab994 ; _objc_release
0x980d8: b         #0x980e8
0x980dc: mov       x0, x19
0x980e0: bl        #0xac460 ; alpha
0x980e4: fmov      d15, d0
0x980e8: mov       x0, x22
0x980ec: bl        #0xab994 ; _objc_release
0x980f0: mov       x0, x21
0x980f4: bl        #0xab994 ; _objc_release
0x980f8: ldr       x0, [x19, x25]
0x980fc: adrp      x21, #0xe1000
0x98100: add       x21, x21, #0x168 ; CFSTR 'opacity'
0x98104: mov       x2, x21
0x98108: bl        #0xb27a0 ; removeAnimationForKey:
0x9810c: mov       x0, x19
0x98110: bl        #0xb0680 ; layer
0x98114: mov       x29, x29
0x98118: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9811c: mov       x22, x0
0x98120: mov       x2, x21
0x98124: bl        #0xb27a0 ; removeAnimationForKey:
0x98128: mov       x0, x22
0x9812c: bl        #0xab994 ; _objc_release
0x98130: adrp      x20, #0xf8000
0x98134: ldr       x0, [x20, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x98138: bl        #0xacd00 ; begin
0x9813c: ldr       x0, [x20, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x98140: mov       w2, #1
0x98144: bl        #0xb4080 ; setDisableActions:
0x98148: ldr       x0, [x19, x25]
0x9814c: fmov      s0, s14
0x98150: bl        #0xb5760 ; setOpacity:
0x98154: mov       x0, x19
0x98158: fmov      d0, d15
0x9815c: bl        #0xb32e0 ; setAlpha:
0x98160: ldr       x0, [x20, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x98164: bl        #0xad5a0 ; commit
0x98168: adrp      x8, #0xf9000
0x9816c: ldrsw     x8, [x8, #0x998]
0x98170: add       x8, x19, x8
0x98174: ldp       d14, d15, [x8]
0x98178: mov       x0, x19
0x9817c: bl        #0xacf00 ; bounds
0x98180: bl        #0xab184 ; _CGRectGetWidth
0x98184: fmov      d8, d0
0x98188: mov       x0, x19
0x9818c: bl        #0xacf00 ; bounds
0x98190: bl        #0xab114 ; _CGRectGetHeight
0x98194: fmov      d9, d0
0x98198: fmov      d0, d14
0x9819c: fmov      d1, d15
0x981a0: bl        #0xab734 ; _hypot
0x981a4: fmov      d10, d0
0x981a8: fsub      d8, d8, d14
0x981ac: fmov      d0, d8
0x981b0: fmov      d1, d15
0x981b4: bl        #0xab734 ; _hypot
0x981b8: fcmp      d10, d0
0x981bc: fcsel     d11, d0, d10, mi
0x981c0: fsub      d9, d9, d15
0x981c4: fmov      d0, d14
0x981c8: fmov      d1, d9
0x981cc: bl        #0xab734 ; _hypot
0x981d0: fmov      d10, d0
0x981d4: fmov      d0, d8
0x981d8: fmov      d1, d9
0x981dc: bl        #0xab734 ; _hypot
0x981e0: fcmp      d10, d0
0x981e4: fcsel     d0, d0, d10, mi
0x981e8: fcmp      d11, d0
0x981ec: fcsel     d0, d0, d11, mi
0x981f0: fmov      d1, #0.75000000
0x981f4: str       d12, [sp, #0x18]
0x981f8: fmul      d1, d12, d1
0x981fc: fmov      d2, #2.00000000
0x98200: fadd      d0, d0, d2
0x98204: adrp      x8, #0xc7000
0x98208: ldr       d2, [x8, #0x870]
0x9820c: fdiv      d0, d0, d2
0x98210: fcmp      d1, d0
0x98214: fcsel     d0, d0, d1, mi
0x98218: str       d0, [sp]
0x9821c: adrp      x26, #0xf8000
0x98220: ldr       x0, [x26, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0x98224: mov       w2, #0x15
0x98228: bl        #0xac840 ; arrayWithCapacity:
0x9822c: mov       x29, x29
0x98230: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98234: mov       x23, x0
0x98238: mov       x21, #0
0x9823c: adrp      x20, #0xf8000
0x98240: fmov      d8, #20.00000000
0x98244: ldr       x0, [x20, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x98248: ucvtf     d0, x21
0x9824c: fdiv      d0, d0, d8
0x98250: bl        #0xb16a0 ; numberWithDouble:
0x98254: mov       x29, x29
0x98258: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9825c: mov       x22, x0
0x98260: mov       x0, x23
0x98264: mov       x2, x22
0x98268: bl        #0xac1c0 ; addObject:
0x9826c: mov       x0, x22
0x98270: bl        #0xab994 ; _objc_release
0x98274: add       x21, x21, #1
0x98278: cmp       x21, #0x15
0x9827c: b.ne      #0x98244
0x98280: str       x23, [sp, #8]
0x98284: str       x25, [sp, #0x40]
0x98288: ldr       x0, [x26, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0x9828c: mov       w2, #0xd
0x98290: bl        #0xac840 ; arrayWithCapacity:
0x98294: mov       x29, x29
0x98298: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9829c: mov       x22, x0
0x982a0: ldr       x0, [x26, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0x982a4: mov       w2, #0xd
0x982a8: bl        #0xac840 ; arrayWithCapacity:
0x982ac: mov       x29, x29
0x982b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x982b4: mov       x23, x0
0x982b8: mov       x28, #0
0x982bc: adrp      x8, #0xc7000
0x982c0: ldr       d0, [x8, #0x8b0]
0x982c4: str       d0, [sp, #0x50]
0x982c8: fmov      d11, #20.00000000
0x982cc: adrp      x8, #0xc5000
0x982d0: ldr       d13, [x8, #0xa30]
0x982d4: fmov      d12, #1.00000000
0x982d8: adrp      x8, #0xc5000
0x982dc: ldr       d8, [x8, #0x9c8]
0x982e0: movi      d9, #0000000000000000
0x982e4: adrp      x8, #0xc7000
0x982e8: ldr       d15, [x8, #0x8b8]
0x982ec: adrp      x27, #0xf8000
0x982f0: ucvtf     d0, x28
0x982f4: fmov      d1, #12.00000000
0x982f8: fdiv      d14, d0, d1
0x982fc: ldr       d0, [sp, #0x50]
0x98300: fmov      d1, #-1.00000000
0x98304: fmadd     d10, d14, d0, d1
0x98308: ldr       x0, [x26, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0x9830c: mov       w2, #0x15
0x98310: bl        #0xac840 ; arrayWithCapacity:
0x98314: mov       x29, x29
0x98318: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9831c: mov       x24, x0
0x98320: mov       x21, #0
0x98324: ucvtf     d0, x21
0x98328: fdiv      d1, d0, d11
0x9832c: fcmp      d1, d13
0x98330: b.ls      #0x98344
0x98334: fsub      d0, d12, d1
0x98338: fmul      d0, d0, d13
0x9833c: fdiv      d0, d0, d8
0x98340: b         #0x98350
0x98344: fmul      d0, d1, d15
0x98348: fdiv      d0, d0, d13
0x9834c: fadd      d0, d0, d12
0x98350: fsub      d1, d1, d10
0x98354: fmaxnm    d1, d1, d9
0x98358: fcmp      d1, d12
0x9835c: fcsel     d1, d12, d1, gt
0x98360: fsub      d1, d12, d1
0x98364: fcmp      d1, d13
0x98368: b.ls      #0x9837c
0x9836c: fsub      d1, d12, d1
0x98370: fmul      d1, d1, d13
0x98374: fdiv      d1, d1, d8
0x98378: b         #0x98388
0x9837c: fmul      d1, d1, d15
0x98380: fdiv      d1, d1, d13
0x98384: fadd      d1, d1, d12
0x98388: ldr       x0, [x27, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x9838c: fmul      d1, d0, d1
0x98390: fmov      d0, #1.00000000
0x98394: bl        #0xad560 ; colorWithWhite:alpha:
0x98398: mov       x29, x29
0x9839c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x983a0: mov       x25, x0
0x983a4: bl        #0xab9b4 ; _objc_retainAutorelease
0x983a8: bl        #0xabc20 ; CGColor
0x983ac: mov       x2, x0
0x983b0: mov       x0, x24
0x983b4: bl        #0xac1c0 ; addObject:
0x983b8: mov       x0, x25
0x983bc: bl        #0xab994 ; _objc_release
0x983c0: add       x21, x21, #1
0x983c4: cmp       x21, #0x15
0x983c8: b.ne      #0x98324
0x983cc: ldr       x0, [x20, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x983d0: fmov      d0, d14
0x983d4: bl        #0xb16a0 ; numberWithDouble:
0x983d8: mov       x29, x29
0x983dc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x983e0: mov       x25, x0
0x983e4: mov       x0, x22
0x983e8: mov       x2, x25
0x983ec: bl        #0xac1c0 ; addObject:
0x983f0: mov       x0, x25
0x983f4: bl        #0xab994 ; _objc_release
0x983f8: mov       x0, x23
0x983fc: mov       x2, x24
0x98400: bl        #0xac1c0 ; addObject:
0x98404: mov       x0, x24
0x98408: bl        #0xab994 ; _objc_release
0x9840c: add       x28, x28, #1
0x98410: cmp       x28, #0xd
0x98414: b.ne      #0x982f0
0x98418: adrp      x8, #0xf9000
0x9841c: ldrsw     x8, [x8, #0x9ac]
0x98420: ldr       x9, [x19, x8]
0x98424: ldr       d0, [sp]
0x98428: fadd      d14, d0, d0
0x9842c: add       x20, x9, #1
0x98430: str       x20, [x19, x8]
0x98434: adrp      x8, #0xf8000
0x98438: ldr       x0, [x8, #0xe28] ; ('sym', '_OBJC_CLASS_$_CABasicAnimation')
0x9843c: adrp      x2, #0xe0000
0x98440: add       x2, x2, #0x9c8 ; CFSTR 'bounds'
0x98444: bl        #0xac5c0 ; animationWithKeyPath:
0x98448: mov       x29, x29
0x9844c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98450: mov       x24, x0
0x98454: adrp      x21, #0xf8000
0x98458: ldr       x0, [x21, #0xe18] ; ('sym', '_OBJC_CLASS_$_NSValue')
0x9845c: ldp       d1, d0, [sp, #0x20]
0x98460: ldp       d3, d2, [sp, #0x10]
0x98464: bl        #0xb90a0 ; valueWithCGRect:
0x98468: mov       x29, x29
0x9846c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98470: mov       x25, x0
0x98474: mov       x0, x24
0x98478: mov       x2, x25
0x9847c: bl        #0xb4620 ; setFromValue:
0x98480: mov       x0, x25
0x98484: bl        #0xab994 ; _objc_release
0x98488: ldr       x0, [x21, #0xe18] ; ('sym', '_OBJC_CLASS_$_NSValue')
0x9848c: movi      d0, #0000000000000000
0x98490: movi      d1, #0000000000000000
0x98494: fmov      d2, d14
0x98498: fmov      d3, d14
0x9849c: bl        #0xb90a0 ; valueWithCGRect:
0x984a0: mov       x29, x29
0x984a4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x984a8: mov       x25, x0
0x984ac: mov       x0, x24
0x984b0: mov       x2, x25
0x984b4: bl        #0xb6e80 ; setToValue:
0x984b8: mov       x0, x25
0x984bc: bl        #0xab994 ; _objc_release
0x984c0: fmov      d0, #0.50000000
0x984c4: mov       x0, x24
0x984c8: bl        #0xb4220 ; setDuration:
0x984cc: adrp      x8, #0xf8000
0x984d0: ldr       x0, [x8, #0xdf8] ; ('sym', '_OBJC_CLASS_$_CAMediaTimingFunction')
0x984d4: adrp      x8, #0xdc000
0x984d8: ldr       x8, [x8, #0x8d0] ; ('sym', '_kCAMediaTimingFunctionEaseOut')
0x984dc: ldr       x2, [x8]
0x984e0: bl        #0xaf080 ; functionWithName:
0x984e4: mov       x29, x29
0x984e8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x984ec: mov       x25, x0
0x984f0: mov       x0, x24
0x984f4: mov       x2, x25
0x984f8: bl        #0xb6d80 ; setTimingFunction:
0x984fc: mov       x0, x25
0x98500: bl        #0xab994 ; _objc_release
0x98504: adrp      x8, #0xf8000
0x98508: ldr       x0, [x8, #0xdf0] ; ('sym', '_OBJC_CLASS_$_CAKeyframeAnimation')
0x9850c: adrp      x2, #0xe5000
0x98510: add       x2, x2, #0xbe8 ; CFSTR 'colors'
0x98514: bl        #0xac5c0 ; animationWithKeyPath:
0x98518: mov       x29, x29
0x9851c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98520: mov       x25, x0
0x98524: mov       x2, x23
0x98528: bl        #0xb71c0 ; setValues:
0x9852c: mov       x0, x25
0x98530: mov       x2, x22
0x98534: bl        #0xb4c80 ; setKeyTimes:
0x98538: adrp      x8, #0xdc000
0x9853c: ldr       x8, [x8, #0x880] ; ('sym', '_kCAAnimationLinear')
0x98540: ldr       x2, [x8]
0x98544: mov       x0, x25
0x98548: bl        #0xb3740 ; setCalculationMode:
0x9854c: mov       x0, x24
0x98550: bl        #0xae7a0 ; duration
0x98554: mov       x0, x25
0x98558: bl        #0xb4220 ; setDuration:
0x9855c: mov       x0, x24
0x98560: bl        #0xb8660 ; timingFunction
0x98564: mov       x29, x29
0x98568: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9856c: mov       x26, x0
0x98570: mov       x0, x25
0x98574: mov       x2, x26
0x98578: bl        #0xb6d80 ; setTimingFunction:
0x9857c: mov       x0, x26
0x98580: bl        #0xab994 ; _objc_release
0x98584: adrp      x21, #0xf8000
0x98588: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x9858c: bl        #0xacd00 ; begin
0x98590: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x98594: mov       w2, #1
0x98598: bl        #0xb4080 ; setDisableActions:
0x9859c: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x985a0: add       x8, sp, #0xa8
0x985a4: adrp      x16, #0xdc000
0x985a8: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x985ac: mov       x17, x8
0x985b0: movk      x17, #0x6ae1, lsl #48
0x985b4: pacda     x16, x17
0x985b8: str       x16, [sp, #0xa8]
0x985bc: adrp      x9, #0xc5000
0x985c0: ldr       d0, [x9, #0x8f0]
0x985c4: str       d0, [sp, #0xb0]
0x985c8: add       x8, x8, #0x10
0x985cc: adrp      x9, #0xdd000
0x985d0: add       x9, x9, #0xb0
0x985d4: adrp      x16, #0x98000
0x985d8: add       x16, x16, #0x6d4
0x985dc: pacia     x16, x8
0x985e0: stp       x16, x9, [sp, #0xb8]
0x985e4: stp       x19, x20, [sp, #0xc8]
0x985e8: add       x2, sp, #0xa8
0x985ec: bl        #0xb39a0 ; setCompletionBlock:
0x985f0: ldr       x20, [sp, #0x40]
0x985f4: ldr       x0, [x19, x20]
0x985f8: ldp       d1, d0, [sp, #0x30]
0x985fc: bl        #0xb5c00 ; setPosition:
0x98600: ldr       x0, [x19, x20]
0x98604: movi      d0, #0000000000000000
0x98608: movi      d1, #0000000000000000
0x9860c: fmov      d2, d14
0x98610: fmov      d3, d14
0x98614: bl        #0xb36c0 ; setBounds:
0x98618: ldr       x0, [x19, x20]
0x9861c: fmov      d0, #0.50000000
0x98620: fmov      d1, #0.50000000
0x98624: bl        #0xb67c0 ; setStartPoint:
0x98628: ldr       x0, [x19, x20]
0x9862c: fmov      d0, #1.00000000
0x98630: fmov      d1, #1.00000000
0x98634: bl        #0xb4260 ; setEndPoint:
0x98638: mov       x0, x23
0x9863c: bl        #0xb05a0 ; lastObject
0x98640: mov       x29, x29
0x98644: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98648: mov       x26, x0
0x9864c: ldr       x0, [x19, x20]
0x98650: mov       x2, x26
0x98654: bl        #0xb3960 ; setColors:
0x98658: mov       x0, x26
0x9865c: bl        #0xab994 ; _objc_release
0x98660: ldr       x0, [x19, x20]
0x98664: ldr       x26, [sp, #8]
0x98668: mov       x2, x26
0x9866c: bl        #0xb5140 ; setLocations:
0x98670: ldr       x0, [x19, x20]
0x98674: adrp      x3, #0xe5000
0x98678: add       x3, x3, #0xba8 ; CFSTR 'releaseRingBounds'
0x9867c: mov       x2, x24
0x98680: bl        #0xac0c0 ; addAnimation:forKey:
0x98684: ldr       x0, [x19, x20]
0x98688: adrp      x3, #0xe5000
0x9868c: add       x3, x3, #0xbc8 ; CFSTR 'releaseRingColors'
0x98690: mov       x2, x25
0x98694: bl        #0xac0c0 ; addAnimation:forKey:
0x98698: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x9869c: bl        #0xad5a0 ; commit
0x986a0: mov       x0, x25
0x986a4: bl        #0xab994 ; _objc_release
0x986a8: mov       x0, x24
0x986ac: bl        #0xab994 ; _objc_release
0x986b0: mov       x0, x23
0x986b4: bl        #0xab994 ; _objc_release
0x986b8: mov       x0, x22
0x986bc: bl        #0xab994 ; _objc_release
0x986c0: mov       x0, x26
0x986c4: bl        #0xab994 ; _objc_release
0x986c8: ldr       x0, [sp, #0x48]
0x986cc: bl        #0xab994 ; _objc_release
0x986d0: b         #0x97fcc
0x986d4: ldp       x0, x8, [x0, #0x20]
0x986d8: adrp      x9, #0xf9000
0x986dc: ldrsw     x9, [x9, #0x9ac]
0x986e0: ldr       x9, [x0, x9]
0x986e4: cmp       x8, x9
0x986e8: b.ne      #0x986f0
0x986ec: b         #0xb7c80 ; stopGlow
0x986f0: ret       
0x986f4: ldr       x0, [x0, #0x20]
0x986f8: movi      d0, #0000000000000000
0x986fc: b         #0xb32e0 ; setAlpha:

// methods stopGlow entry=0x98758
0x98758: pacibsp   
0x9875c: stp       x22, x21, [sp, #-0x30]!
0x98760: stp       x20, x19, [sp, #0x10]
0x98764: stp       x29, x30, [sp, #0x20]
0x98768: add       x29, sp, #0x20
0x9876c: mov       x19, x0
0x98770: adrp      x8, #0xf9000
0x98774: ldrsw     x8, [x8, #0x9ac]
0x98778: ldr       x9, [x0, x8]
0x9877c: add       x9, x9, #1
0x98780: str       x9, [x0, x8]
0x98784: adrp      x8, #0xf9000
0x98788: ldrsw     x8, [x8, #0x9a8]
0x9878c: strb      wzr, [x0, x8]
0x98790: bl        #0xb7cc0 ; stopVisibilityCheck
0x98794: adrp      x8, #0xf9000
0x98798: ldrsw     x21, [x8, #0x9a0]
0x9879c: ldr       x0, [x19, x21]
0x987a0: bl        #0xb2760 ; removeAllAnimations
0x987a4: mov       x0, x19
0x987a8: bl        #0xb0680 ; layer
0x987ac: mov       x29, x29
0x987b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x987b4: mov       x20, x0
0x987b8: bl        #0xb2760 ; removeAllAnimations
0x987bc: mov       x0, x20
0x987c0: bl        #0xab994 ; _objc_release
0x987c4: adrp      x20, #0xf8000
0x987c8: ldr       x0, [x20, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x987cc: bl        #0xacd00 ; begin
0x987d0: ldr       x0, [x20, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x987d4: mov       w2, #1
0x987d8: bl        #0xb4080 ; setDisableActions:
0x987dc: ldr       x0, [x19, x21]
0x987e0: movi      d0, #0000000000000000
0x987e4: bl        #0xb5760 ; setOpacity:
0x987e8: movi      d0, #0000000000000000
0x987ec: mov       x0, x19
0x987f0: bl        #0xb32e0 ; setAlpha:
0x987f4: ldr       x0, [x20, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x987f8: bl        #0xad5a0 ; commit
0x987fc: mov       x0, x19
0x98800: mov       w2, #1
0x98804: bl        #0xb4940 ; setHidden:
0x98808: adrp      x8, #0xf9000
0x9880c: ldrsw     x8, [x8, #0x99c]
0x98810: ldr       x0, [x19, x8]
0x98814: mov       w2, #1
0x98818: ldp       x29, x30, [sp, #0x20]
0x9881c: ldp       x20, x19, [sp, #0x10]
0x98820: ldp       x22, x21, [sp], #0x30
0x98824: autibsp   
0x98828: eor       x16, x30, x30, lsl #1
0x9882c: tbz       x16, #0x3e, #0x98834
0x98830: brk       #0xc471
0x98834: b         #0xb4940 ; setHidden:

// methods animateMaskOpacity:duration: entry=0x98838
0x98838: pacibsp   
0x9883c: stp       d9, d8, [sp, #-0x50]!
0x98840: stp       x24, x23, [sp, #0x10]
0x98844: stp       x22, x21, [sp, #0x20]
0x98848: stp       x20, x19, [sp, #0x30]
0x9884c: stp       x29, x30, [sp, #0x40]
0x98850: add       x29, sp, #0x40
0x98854: fmov      d9, d1
0x98858: fmov      s8, s0
0x9885c: mov       x20, x0
0x98860: adrp      x8, #0xf8000
0x98864: ldr       x0, [x8, #0xe28] ; ('sym', '_OBJC_CLASS_$_CABasicAnimation')
0x98868: adrp      x2, #0xe1000
0x9886c: add       x2, x2, #0x168 ; CFSTR 'opacity'
0x98870: bl        #0xac5c0 ; animationWithKeyPath:
0x98874: mov       x29, x29
0x98878: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9887c: mov       x19, x0
0x98880: adrp      x24, #0xf8000
0x98884: ldr       x22, [x24, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x98888: adrp      x8, #0xf9000
0x9888c: ldrsw     x23, [x8, #0x9a0]
0x98890: ldr       x0, [x20, x23]
0x98894: bl        #0xb21a0 ; presentationLayer
0x98898: mov       x29, x29
0x9889c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x988a0: mov       x21, x0
0x988a4: cbnz      x0, #0x988ac
0x988a8: ldr       x0, [x20, x23]
0x988ac: bl        #0xb1880 ; opacity
0x988b0: mov       x0, x22
0x988b4: bl        #0xb16c0 ; numberWithFloat:
0x988b8: mov       x29, x29
0x988bc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x988c0: mov       x22, x0
0x988c4: mov       x0, x19
0x988c8: mov       x2, x22
0x988cc: bl        #0xb4620 ; setFromValue:
0x988d0: mov       x0, x22
0x988d4: bl        #0xab994 ; _objc_release
0x988d8: mov       x0, x21
0x988dc: bl        #0xab994 ; _objc_release
0x988e0: ldr       x0, [x24, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x988e4: fmov      s0, s8
0x988e8: bl        #0xb16c0 ; numberWithFloat:
0x988ec: mov       x29, x29
0x988f0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x988f4: mov       x21, x0
0x988f8: mov       x0, x19
0x988fc: mov       x2, x21
0x98900: bl        #0xb6e80 ; setToValue:
0x98904: mov       x0, x21
0x98908: bl        #0xab994 ; _objc_release
0x9890c: mov       x0, x19
0x98910: fmov      d0, d9
0x98914: bl        #0xb4220 ; setDuration:
0x98918: adrp      x8, #0xf8000
0x9891c: ldr       x0, [x8, #0xdf8] ; ('sym', '_OBJC_CLASS_$_CAMediaTimingFunction')
0x98920: adrp      x8, #0xdc000
0x98924: ldr       x8, [x8, #0x8c8] ; ('sym', '_kCAMediaTimingFunctionEaseInEaseOut')
0x98928: ldr       x2, [x8]
0x9892c: bl        #0xaf080 ; functionWithName:
0x98930: mov       x29, x29
0x98934: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x98938: mov       x21, x0
0x9893c: mov       x0, x19
0x98940: mov       x2, x21
0x98944: bl        #0xb6d80 ; setTimingFunction:
0x98948: mov       x0, x21
0x9894c: bl        #0xab994 ; _objc_release
0x98950: adrp      x21, #0xf8000
0x98954: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x98958: bl        #0xacd00 ; begin
0x9895c: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x98960: mov       w2, #1
0x98964: bl        #0xb4080 ; setDisableActions:
0x98968: ldr       x0, [x20, x23]
0x9896c: fmov      s0, s8
0x98970: bl        #0xb5760 ; setOpacity:
0x98974: ldr       x0, [x20, x23]
0x98978: adrp      x3, #0xe1000
0x9897c: add       x3, x3, #0x168 ; CFSTR 'opacity'
0x98980: mov       x2, x19
0x98984: bl        #0xac0c0 ; addAnimation:forKey:
0x98988: ldr       x0, [x21, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0x9898c: bl        #0xad5a0 ; commit
0x98990: mov       x0, x19
0x98994: ldp       x29, x30, [sp, #0x40]
0x98998: ldp       x20, x19, [sp, #0x30]
0x9899c: ldp       x22, x21, [sp, #0x20]
0x989a0: ldp       x24, x23, [sp, #0x10]
0x989a4: ldp       d9, d8, [sp], #0x50
0x989a8: autibsp   
0x989ac: eor       x16, x30, x30, lsl #1
0x989b0: tbz       x16, #0x3e, #0x989b8
0x989b4: brk       #0xc471
0x989b8: b         #0xab994 ; _objc_release

// methods diameter entry=0x989bc
0x989bc: adrp      x8, #0xf9000
0x989c0: ldrsw     x8, [x8, #0x9b0]
0x989c4: ldr       d0, [x0, x8]
0x989c8: ret       

// methods setDiameter: entry=0x989cc
0x989cc: adrp      x8, #0xf9000
0x989d0: ldrsw     x8, [x8, #0x9b0]
0x989d4: str       d0, [x0, x8]
0x989d8: ret       

// methods spreadsOnRelease entry=0x989dc
0x989dc: adrp      x8, #0xf9000
0x989e0: ldrsw     x8, [x8, #0x9b4]
0x989e4: ldrb      w0, [x0, x8]
0x989e8: ret       

// methods setSpreadsOnRelease: entry=0x989ec
0x989ec: adrp      x8, #0xf9000
0x989f0: ldrsw     x8, [x8, #0x9b4]
0x989f4: strb      w2, [x0, x8]
0x989f8: ret       

// methods .cxx_destruct entry=0x989fc
0x989fc: pacibsp   
0x98a00: stp       x20, x19, [sp, #-0x20]!
0x98a04: stp       x29, x30, [sp, #0x10]
0x98a08: add       x29, sp, #0x10
0x98a0c: mov       x19, x0
0x98a10: adrp      x8, #0xf9000
0x98a14: ldrsw     x8, [x8, #0x9a4] ; ref '__TEXT'
0x98a18: add       x0, x0, x8
0x98a1c: mov       x1, #0
0x98a20: bl        #0xaba14 ; _objc_storeStrong
0x98a24: adrp      x8, #0xf9000
0x98a28: ldrsw     x8, [x8, #0x9a0]
0x98a2c: add       x0, x19, x8
0x98a30: mov       x1, #0
0x98a34: bl        #0xaba14 ; _objc_storeStrong
0x98a38: adrp      x8, #0xf9000
0x98a3c: ldrsw     x8, [x8, #0x99c]
0x98a40: add       x0, x19, x8
0x98a44: mov       x1, #0
0x98a48: ldp       x29, x30, [sp, #0x10]
0x98a4c: ldp       x20, x19, [sp], #0x20
0x98a50: autibsp   
0x98a54: eor       x16, x30, x30, lsl #1
0x98a58: tbz       x16, #0x3e, #0x98a60
0x98a5c: brk       #0xc471
0x98a60: b         #0xaba14 ; _objc_storeStrong
