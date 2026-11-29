// LGClockResizeHandle : LGButtonView  instanceSize=16
//   +0x08 @?                                 _adjust

// == [inst] initWithFrame:  types=v16@0:8  imp=0x6258c entry=0x62594
  0x62594: pacibsp  
  0x62598: sub      sp, sp, #0x30
  0x6259c: stp      x20, x19, [sp, #0x10]
  0x625a0: stp      x29, x30, [sp, #0x20]
  0x625a4: add      x29, sp, #0x20
  0x625a8: adrp     x8, #0xf9000
  0x625ac: ldr      x8, [x8, #0x1d0]  ; classref LGClockResizeHandle
  0x625b0: stp      x0, x8, [sp]
  0x625b4: adrp     x8, #0xf6000
  0x625b8: ldr      x1, [x8, #0x378]  ; sel "initWithFrame:title:blurRadius:"
  0x625bc: adrp     x2, #0xe0000
  0x625c0: add      x2, x2, #0x188
  0x625c4: mov      x0, sp
  0x625c8: fmov     d4, #3.00000000
  0x625cc: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x625d0: mov      x19, x0
  0x625d4: cbz      x0, #0x62610
  0x625d8: mov      x0, x19
  0x625dc: mov      w2, #1
  0x625e0: bl       #0xb4be0  ; objc: setIsAccessibilityElement:
  0x625e4: adrp     x2, #0xe3000
  0x625e8: add      x2, x2, #0xda8  ; CFSTR "Clock size"
  0x625ec: mov      x0, x19
  0x625f0: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x625f4: adrp     x8, #0xdc000
  0x625f8: ldr      x8, [x8, #0x828]  ; classref _UIAccessibilityTraitAdjustable
  0x625fc: ldr      x2, [x8]
  0x62600: mov      x0, x19
  0x62604: bl       #0xb3180  ; objc: setAccessibilityTraits:
  0x62608: mov      x0, x19
  0x6260c: bl       #0xab9a4  ; objc: _objc_retain
  0x62610: mov      x0, x19
  0x62614: bl       #0xab994  ; objc: _objc_release
  0x62618: mov      x0, x19
  0x6261c: ldp      x29, x30, [sp, #0x20]
  0x62620: ldp      x20, x19, [sp, #0x10]
  0x62624: add      sp, sp, #0x30
  0x62628: retab    

// == [inst] commonInitWithBlurRadius:  types=d16@0:8  imp=0x62624 entry=0x6262c
  0x6262c: pacibsp  
  0x62630: stp      d9, d8, [sp, #-0x70]!
  0x62634: stp      x28, x27, [sp, #0x10]
  0x62638: stp      x26, x25, [sp, #0x20]
  0x6263c: stp      x24, x23, [sp, #0x30]
  0x62640: stp      x22, x21, [sp, #0x40]
  0x62644: stp      x20, x19, [sp, #0x50]
  0x62648: stp      x29, x30, [sp, #0x60]
  0x6264c: add      x29, sp, #0x60
  0x62650: fmov     d8, d0
  0x62654: mov      x19, x0
  0x62658: adrp     x8, #0xf8000
  0x6265c: ldr      x0, [x8, #0xd80]  ; classref UIView
  0x62660: bl       #0xab834  ; objc: _objc_alloc
  0x62664: mov      x20, x0
  0x62668: mov      x0, x19
  0x6266c: bl       #0xacf00  ; objc: bounds
  0x62670: mov      x0, x20
  0x62674: bl       #0xafb40  ; objc: initWithFrame:
  0x62678: mov      x20, x0
  0x6267c: mov      x0, x19
  0x62680: mov      x2, x20
  0x62684: bl       #0xb3500  ; objc: setBackgroundContainer:
  0x62688: mov      x0, x20
  0x6268c: bl       #0xab994  ; objc: _objc_release
  0x62690: mov      x0, x19
  0x62694: bl       #0xacc00  ; objc: backgroundContainer
  0x62698: mov      x29, x29
  0x6269c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x626a0: mov      x20, x0
  0x626a4: mov      w2, #0
  0x626a8: bl       #0xb7120  ; objc: setUserInteractionEnabled:
  0x626ac: mov      x0, x20
  0x626b0: bl       #0xab994  ; objc: _objc_release
  0x626b4: mov      x0, x19
  0x626b8: bl       #0xacc00  ; objc: backgroundContainer
  0x626bc: mov      x29, x29
  0x626c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x626c4: mov      x20, x0
  0x626c8: mov      x0, x19
  0x626cc: mov      x2, x20
  0x626d0: bl       #0xac280  ; objc: addSubview:
  0x626d4: mov      x0, x20
  0x626d8: bl       #0xab994  ; objc: _objc_release
  0x626dc: adrp     x8, #0xf8000
  0x626e0: ldr      x0, [x8, #0xcd8]  ; classref UIBezierPath
  0x626e4: adrp     x8, #0xc6000
  0x626e8: ldr      d4, [x8, #0x430]
  0x626ec: fmov     d0, #14.00000000
  0x626f0: fmov     d1, #14.00000000
  0x626f4: fmov     d2, #16.00000000
  0x626f8: movi     d3, #0000000000000000
  0x626fc: mov      w2, #1
  0x62700: bl       #0xacd20  ; objc: bezierPathWithArcCenter:radius:startAngle:endAngle:clockwise:
  0x62704: mov      x29, x29
  0x62708: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6270c: mov      x20, x0
  0x62710: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x62714: bl       #0xabc60  ; objc: CGPath
  0x62718: fmov     d0, #12.00000000
  0x6271c: movi     d1, #0000000000000000
  0x62720: mov      x1, #0
  0x62724: mov      w2, #1
  0x62728: mov      w3, #1
  0x6272c: bl       #0xab044  ; objc: _CGPathCreateCopyByStrokingPath
  0x62730: mov      x22, x0
  0x62734: adrp     x28, #0xf8000
  0x62738: ldr      x0, [x28, #0xcf0]  ; classref CAShapeLayer
  0x6273c: bl       #0xb0680  ; objc: layer
  0x62740: mov      x29, x29
  0x62744: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62748: mov      x21, x0
  0x6274c: mov      x2, x22
  0x62750: bl       #0xb5b00  ; objc: setPath:
  0x62754: adrp     x8, #0xf8000
  0x62758: ldr      x0, [x8, #0xcf8]  ; classref CALayer
  0x6275c: bl       #0xb0680  ; objc: layer
  0x62760: mov      x29, x29
  0x62764: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62768: mov      x23, x0
  0x6276c: mov      x0, x19
  0x62770: bl       #0xacf00  ; objc: bounds
  0x62774: mov      x0, x23
  0x62778: bl       #0xb4580  ; objc: setFrame:
  0x6277c: mov      x0, x23
  0x62780: mov      x2, x21
  0x62784: bl       #0xac260  ; objc: addSublayer:
  0x62788: mov      x0, x19
  0x6278c: bl       #0xacc00  ; objc: backgroundContainer
  0x62790: mov      x29, x29
  0x62794: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62798: mov      x24, x0
  0x6279c: bl       #0xb0680  ; objc: layer
  0x627a0: mov      x29, x29
  0x627a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x627a8: mov      x25, x0
  0x627ac: mov      x2, x23
  0x627b0: bl       #0xb51a0  ; objc: setMask:
  0x627b4: mov      x0, x25
  0x627b8: bl       #0xab994  ; objc: _objc_release
  0x627bc: mov      x0, x24
  0x627c0: bl       #0xab994  ; objc: _objc_release
  0x627c4: adrp     x8, #0xf8000
  0x627c8: ldr      x0, [x8, #0xdd8]  ; classref LGBlurView
  0x627cc: bl       #0xab834  ; objc: _objc_alloc
  0x627d0: mov      x24, x0
  0x627d4: mov      x0, x19
  0x627d8: bl       #0xacf00  ; objc: bounds
  0x627dc: mov      x0, x24
  0x627e0: fmov     d4, d8
  0x627e4: bl       #0xafb60  ; objc: initWithFrame:blurRadius:
  0x627e8: mov      x24, x0
  0x627ec: mov      x0, x19
  0x627f0: bl       #0xacc00  ; objc: backgroundContainer
  0x627f4: mov      x29, x29
  0x627f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x627fc: mov      x25, x0
  0x62800: mov      x2, x24
  0x62804: bl       #0xac280  ; objc: addSubview:
  0x62808: mov      x0, x25
  0x6280c: bl       #0xab994  ; objc: _objc_release
  0x62810: adrp     x8, #0xf8000
  0x62814: ldr      x0, [x8, #0xe08]  ; classref LGVibranceView
  0x62818: bl       #0xab834  ; objc: _objc_alloc
  0x6281c: mov      x25, x0
  0x62820: mov      x0, x19
  0x62824: bl       #0xacf00  ; objc: bounds
  0x62828: adrp     x8, #0xc5000
  0x6282c: ldr      d4, [x8, #0xef0]
  0x62830: adrp     x8, #0xc5000
  0x62834: ldr      d5, [x8, #0xef8]
  0x62838: mov      x0, x25
  0x6283c: bl       #0xafbc0  ; objc: initWithFrame:saturation:contrast:
  0x62840: mov      x25, x0
  0x62844: adrp     x8, #0xc5000
  0x62848: ldr      d8, [x8, #0xa48]
  0x6284c: fmov     d0, d8
  0x62850: bl       #0xb3700  ; objc: setBrightness:
  0x62854: mov      x0, x19
  0x62858: bl       #0xacc00  ; objc: backgroundContainer
  0x6285c: mov      x29, x29
  0x62860: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62864: mov      x26, x0
  0x62868: mov      x2, x25
  0x6286c: bl       #0xac280  ; objc: addSubview:
  0x62870: mov      x0, x26
  0x62874: bl       #0xab994  ; objc: _objc_release
  0x62878: adrp     x8, #0xf8000
  0x6287c: ldr      x0, [x8, #0xdc0]  ; classref LGVibranceGlowView
  0x62880: bl       #0xab834  ; objc: _objc_alloc
  0x62884: mov      x26, x0
  0x62888: mov      x0, x19
  0x6288c: bl       #0xacf00  ; objc: bounds
  0x62890: mov      x0, x26
  0x62894: bl       #0xafb40  ; objc: initWithFrame:
  0x62898: mov      x26, x0
  0x6289c: mov      x0, x19
  0x628a0: mov      x2, x26
  0x628a4: bl       #0xb4b60  ; objc: setInnerGlowView:
  0x628a8: mov      x0, x26
  0x628ac: bl       #0xab994  ; objc: _objc_release
  0x628b0: mov      x0, x19
  0x628b4: bl       #0xafd80  ; objc: innerGlowView
  0x628b8: mov      x29, x29
  0x628bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x628c0: mov      x26, x0
  0x628c4: fmov     d0, d8
  0x628c8: bl       #0xb3700  ; objc: setBrightness:
  0x628cc: mov      x0, x26
  0x628d0: bl       #0xab994  ; objc: _objc_release
  0x628d4: mov      x0, x19
  0x628d8: bl       #0xafd80  ; objc: innerGlowView
  0x628dc: mov      x29, x29
  0x628e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x628e4: mov      x26, x0
  0x628e8: adrp     x8, #0xc6000
  0x628ec: ldr      d0, [x8, #0x438]  ; classref ___objc_personality_v0
  0x628f0: bl       #0xb3fe0  ; objc: setDiameter:
  0x628f4: mov      x0, x26
  0x628f8: bl       #0xab994  ; objc: _objc_release
  0x628fc: mov      x0, x19
  0x62900: bl       #0xacc00  ; objc: backgroundContainer
  0x62904: mov      x29, x29
  0x62908: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6290c: mov      x26, x0
  0x62910: mov      x0, x19
  0x62914: bl       #0xafd80  ; objc: innerGlowView
  0x62918: mov      x29, x29
  0x6291c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62920: mov      x27, x0
  0x62924: mov      x0, x26
  0x62928: mov      x2, x27
  0x6292c: bl       #0xac280  ; objc: addSubview:
  0x62930: mov      x0, x27
  0x62934: bl       #0xab994  ; objc: _objc_release
  0x62938: mov      x0, x26
  0x6293c: bl       #0xab994  ; objc: _objc_release
  0x62940: ldr      x0, [x28, #0xcf0]
  0x62944: bl       #0xb0680  ; objc: layer
  0x62948: mov      x29, x29
  0x6294c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62950: mov      x26, x0
  0x62954: mov      x2, x22
  0x62958: bl       #0xb5b00  ; objc: setPath:
  0x6295c: adrp     x28, #0xf8000
  0x62960: ldr      x0, [x28, #0xd00]  ; classref UIColor
  0x62964: bl       #0xad2e0  ; objc: clearColor
  0x62968: mov      x29, x29
  0x6296c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62970: mov      x27, x0
  0x62974: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x62978: bl       #0xabc20  ; objc: CGColor
  0x6297c: mov      x2, x0
  0x62980: mov      x0, x26
  0x62984: bl       #0xb43e0  ; objc: setFillColor:
  0x62988: mov      x0, x27
  0x6298c: bl       #0xab994  ; objc: _objc_release
  0x62990: ldr      x0, [x28, #0xd00]
  0x62994: adrp     x8, #0xc6000
  0x62998: ldr      d1, [x8, #0x440]
  0x6299c: fmov     d0, #1.00000000
  0x629a0: bl       #0xad560  ; objc: colorWithWhite:alpha:
  0x629a4: mov      x29, x29
  0x629a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x629ac: mov      x27, x0
  0x629b0: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x629b4: bl       #0xabc20  ; objc: CGColor
  0x629b8: mov      x2, x0
  0x629bc: mov      x0, x26
  0x629c0: bl       #0xb69c0  ; objc: setStrokeColor:
  0x629c4: mov      x0, x27
  0x629c8: bl       #0xab994  ; objc: _objc_release
  0x629cc: fmov     d0, #0.50000000
  0x629d0: mov      x0, x26
  0x629d4: bl       #0xb50a0  ; objc: setLineWidth:
  0x629d8: mov      x0, x19
  0x629dc: bl       #0xacc00  ; objc: backgroundContainer
  0x629e0: mov      x29, x29
  0x629e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x629e8: mov      x19, x0
  0x629ec: bl       #0xb0680  ; objc: layer
  0x629f0: mov      x29, x29
  0x629f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x629f8: mov      x27, x0
  0x629fc: mov      x2, x26
  0x62a00: bl       #0xac260  ; objc: addSublayer:
  0x62a04: mov      x0, x27
  0x62a08: bl       #0xab994  ; objc: _objc_release
  0x62a0c: mov      x0, x19
  0x62a10: bl       #0xab994  ; objc: _objc_release
  0x62a14: mov      x0, x22
  0x62a18: bl       #0xab0d4  ; objc: _CGPathRelease
  0x62a1c: mov      x0, x26
  0x62a20: bl       #0xab994  ; objc: _objc_release
  0x62a24: mov      x0, x25
  0x62a28: bl       #0xab994  ; objc: _objc_release
  0x62a2c: mov      x0, x24
  0x62a30: bl       #0xab994  ; objc: _objc_release
  0x62a34: mov      x0, x23
  0x62a38: bl       #0xab994  ; objc: _objc_release
  0x62a3c: mov      x0, x21
  0x62a40: bl       #0xab994  ; objc: _objc_release
  0x62a44: mov      x0, x20
  0x62a48: ldp      x29, x30, [sp, #0x60]
  0x62a4c: ldp      x20, x19, [sp, #0x50]
  0x62a50: ldp      x22, x21, [sp, #0x40]
  0x62a54: ldp      x24, x23, [sp, #0x30]
  0x62a58: ldp      x26, x25, [sp, #0x20]
  0x62a5c: ldp      x28, x27, [sp, #0x10]
  0x62a60: ldp      d9, d8, [sp], #0x70
  0x62a64: autibsp  
  0x62a68: eor      x16, x30, x30, lsl #1
  0x62a6c: tbz      x16, #0x3e, #0x62a74
  0x62a70: brk      #0xc471
  0x62a74: b        #0xab994  ; objc: _objc_release

// == [inst] unclipHierarchy  types=v16@0:8  imp=0x62a70 entry=0x62a78
  0x62a78: pacibsp  
  0x62a7c: stp      x20, x19, [sp, #-0x20]!
  0x62a80: stp      x29, x30, [sp, #0x10]
  0x62a84: add      x29, sp, #0x10
  0x62a88: mov      x19, x0
  0x62a8c: mov      w2, #0
  0x62a90: bl       #0xb3820  ; objc: setClipsToBounds:
  0x62a94: mov      x0, x19
  0x62a98: bl       #0xb0680  ; objc: layer
  0x62a9c: mov      x29, x29
  0x62aa0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62aa4: mov      x19, x0
  0x62aa8: mov      w2, #0
  0x62aac: bl       #0xb5200  ; objc: setMasksToBounds:
  0x62ab0: mov      x0, x19
  0x62ab4: ldp      x29, x30, [sp, #0x10]
  0x62ab8: ldp      x20, x19, [sp], #0x20
  0x62abc: autibsp  
  0x62ac0: eor      x16, x30, x30, lsl #1
  0x62ac4: tbz      x16, #0x3e, #0x62acc
  0x62ac8: brk      #0xc471
  0x62acc: b        #0xab994  ; objc: _objc_release

// == [inst] updateShapeWithTransform:shiftX:shiftY:  types={CGPoint=dd}16@0:8  imp=0x62ac8 entry=0x62ad0
  0x62ad0: pacibsp  
  0x62ad4: sub      sp, sp, #0x50
  0x62ad8: stp      x20, x19, [sp, #0x30]
  0x62adc: stp      x29, x30, [sp, #0x40]
  0x62ae0: add      x29, sp, #0x40
  0x62ae4: bl       #0xacc00  ; objc: backgroundContainer
  0x62ae8: mov      x29, x29
  0x62aec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62af0: mov      x19, x0
  0x62af4: adrp     x8, #0xdc000
  0x62af8: ldr      x8, [x8, #0x900]  ; classref _CGAffineTransformIdentity
  0x62afc: ldp      q0, q1, [x8]
  0x62b00: stp      q0, q1, [sp]
  0x62b04: ldr      q0, [x8, #0x20]
  0x62b08: str      q0, [sp, #0x20]
  0x62b0c: mov      x2, sp
  0x62b10: bl       #0xb7020  ; objc: setTransform:
  0x62b14: mov      x0, x19
  0x62b18: bl       #0xab994  ; objc: _objc_release
  0x62b1c: ldp      x29, x30, [sp, #0x40]
  0x62b20: ldp      x20, x19, [sp, #0x30]
  0x62b24: add      sp, sp, #0x50
  0x62b28: retab    

// == [inst] accessibilityIncrement  types=v16@0:8  imp=0x62b24 entry=0x62b2c
  0x62b2c: pacibsp  
  0x62b30: stp      x20, x19, [sp, #-0x20]!
  0x62b34: stp      x29, x30, [sp, #0x10]
  0x62b38: add      x29, sp, #0x10
  0x62b3c: mov      x19, x0
  0x62b40: bl       #0xac320  ; objc: adjust
  0x62b44: mov      x29, x29
  0x62b48: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62b4c: mov      x20, x0
  0x62b50: bl       #0xab994  ; objc: _objc_release
  0x62b54: cbz      x20, #0x62ba0
  0x62b58: mov      x0, x19
  0x62b5c: bl       #0xac320  ; objc: adjust
  0x62b60: mov      x29, x29
  0x62b64: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62b68: mov      x19, x0
  0x62b6c: mov      x8, x0
  0x62b70: ldr      x9, [x8, #0x10]!
  0x62b74: adrp     x10, #0xc5000
  0x62b78: ldr      d0, [x10, #0x910]
  0x62b7c: blraa    x9, x8
  0x62b80: mov      x0, x19
  0x62b84: ldp      x29, x30, [sp, #0x10]
  0x62b88: ldp      x20, x19, [sp], #0x20
  0x62b8c: autibsp  
  0x62b90: eor      x16, x30, x30, lsl #1
  0x62b94: tbz      x16, #0x3e, #0x62b9c
  0x62b98: brk      #0xc471
  0x62b9c: b        #0xab994  ; objc: _objc_release
  0x62ba0: ldp      x29, x30, [sp, #0x10]
  0x62ba4: ldp      x20, x19, [sp], #0x20
  0x62ba8: retab    

// == [inst] accessibilityDecrement  types=v16@0:8  imp=0x62ba4 entry=0x62bac
  0x62bac: pacibsp  
  0x62bb0: stp      x20, x19, [sp, #-0x20]!
  0x62bb4: stp      x29, x30, [sp, #0x10]
  0x62bb8: add      x29, sp, #0x10
  0x62bbc: mov      x19, x0
  0x62bc0: bl       #0xac320  ; objc: adjust
  0x62bc4: mov      x29, x29
  0x62bc8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62bcc: mov      x20, x0
  0x62bd0: bl       #0xab994  ; objc: _objc_release
  0x62bd4: cbz      x20, #0x62c20
  0x62bd8: mov      x0, x19
  0x62bdc: bl       #0xac320  ; objc: adjust
  0x62be0: mov      x29, x29
  0x62be4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62be8: mov      x19, x0
  0x62bec: mov      x8, x0
  0x62bf0: ldr      x9, [x8, #0x10]!
  0x62bf4: adrp     x10, #0xc6000
  0x62bf8: ldr      d0, [x10, #0x448]
  0x62bfc: blraa    x9, x8
  0x62c00: mov      x0, x19
  0x62c04: ldp      x29, x30, [sp, #0x10]
  0x62c08: ldp      x20, x19, [sp], #0x20
  0x62c0c: autibsp  
  0x62c10: eor      x16, x30, x30, lsl #1
  0x62c14: tbz      x16, #0x3e, #0x62c1c
  0x62c18: brk      #0xc471
  0x62c1c: b        #0xab994  ; objc: _objc_release
  0x62c20: ldp      x29, x30, [sp, #0x10]
  0x62c24: ldp      x20, x19, [sp], #0x20
  0x62c28: retab    
  0x62c2c: adrp     x8, #0xf9000
  0x62c30: ldrsw    x8, [x8, #0x50c]
  0x62c34: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x62c38: ret      
  0x62c3c: adrp     x8, #0xf9000
  0x62c40: ldrsw    x3, [x8, #0x50c]
  0x62c44: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x62c48: adrp     x8, #0xf9000
  0x62c4c: ldrsw    x8, [x8, #0x50c]
  0x62c50: add      x0, x0, x8
  0x62c54: mov      x1, #0
  0x62c58: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] adjust  types=@?16@0:8  imp=0x62c24 entry=0x62c2c
  0x62c2c: adrp     x8, #0xf9000
  0x62c30: ldrsw    x8, [x8, #0x50c]
  0x62c34: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x62c38: ret      
  0x62c3c: adrp     x8, #0xf9000
  0x62c40: ldrsw    x3, [x8, #0x50c]
  0x62c44: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x62c48: adrp     x8, #0xf9000
  0x62c4c: ldrsw    x8, [x8, #0x50c]
  0x62c50: add      x0, x0, x8
  0x62c54: mov      x1, #0
  0x62c58: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setAdjust:  types=@?16@0:8  imp=0x62c34 entry=0x62c3c
  0x62c3c: adrp     x8, #0xf9000
  0x62c40: ldrsw    x3, [x8, #0x50c]
  0x62c44: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x62c48: adrp     x8, #0xf9000
  0x62c4c: ldrsw    x8, [x8, #0x50c]
  0x62c50: add      x0, x0, x8
  0x62c54: mov      x1, #0
  0x62c58: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x62c40 entry=0x62c48
  0x62c48: adrp     x8, #0xf9000
  0x62c4c: ldrsw    x8, [x8, #0x50c]
  0x62c50: add      x0, x0, x8
  0x62c54: mov      x1, #0
  0x62c58: b        #0xaba14  ; objc: _objc_storeStrong
