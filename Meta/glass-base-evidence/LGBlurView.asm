// LGBlurView : UIView
// Raw method type decoding may be unreliable; verify ABI against instructions/properties.
// ivar {"name": "_blurFilter", "type": "@", "offset": 8, "size": 8}
// ivar {"name": "_fadeLayer", "type": "@\"CALayer\"", "offset": 16, "size": 8}
// ivar {"name": "_appliedBlurRadius", "type": "d", "offset": 24, "size": 8}
// ivar {"name": "_backdropConfigured", "type": "B", "offset": 32, "size": 1}
// ivar {"name": "_followsSurfaceLiquidity", "type": "B", "offset": 33, "size": 1}
// ivar {"name": "_capturesAppIcon", "type": "B", "offset": 34, "size": 1}
// ivar {"name": "_cornerRadius", "type": "d", "offset": 40, "size": 8}
// ivar {"name": "_blurRadius", "type": "d", "offset": 48, "size": 8}
// ivar {"name": "_qualityScale", "type": "d", "offset": 56, "size": 8}

// methods initWithFrame:blurRadius: entry=0x94544
0x94544: pacibsp   
0x94548: sub       sp, sp, #0x50
0x9454c: stp       d9, d8, [sp, #0x10]
0x94550: stp       x22, x21, [sp, #0x20]
0x94554: stp       x20, x19, [sp, #0x30]
0x94558: stp       x29, x30, [sp, #0x40]
0x9455c: add       x29, sp, #0x40
0x94560: fmov      d8, d4
0x94564: adrp      x8, #0xf9000
0x94568: ldr       x8, [x8, #0x230] ; class LGBlurView
0x9456c: stp       x0, x8, [sp]
0x94570: adrp      x8, #0xf6000
0x94574: ldr       x1, [x8, #0x350] ; ref 'initWithFrame:'
0x94578: mov       x0, sp
0x9457c: bl        #0xab944 ; _objc_msgSendSuper2
0x94580: mov       x19, x0
0x94584: cbz       x0, #0x9465c
0x94588: adrp      x8, #0xf9000
0x9458c: ldrsw     x8, [x8, #0x94c]
0x94590: str       d8, [x19, x8]
0x94594: adrp      x8, #0xf9000
0x94598: ldrsw     x8, [x8, #0x950]
0x9459c: mov       x9, #0x6666666666666666
0x945a0: movk      x9, #0x3fd6, lsl #48
0x945a4: str       x9, [x19, x8]
0x945a8: mov       x0, x19
0x945ac: bl        #0xb0680 ; layer
0x945b0: mov       x29, x29
0x945b4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x945b8: mov       x20, x0
0x945bc: adrp      x2, #0xdc000
0x945c0: ldr       x2, [x2, #0x800] ; ('sym', '___kCFBooleanTrue')
0x945c4: adrp      x3, #0xe5000
0x945c8: add       x3, x3, #0xa28 ; CFSTR 'ignoresScreenClip'
0x945cc: bl        #0xb7180 ; setValue:forKey:
0x945d0: mov       x0, x20
0x945d4: bl        #0xab994 ; _objc_release
0x945d8: mov       x0, x19
0x945dc: mov       w2, #0
0x945e0: bl        #0xb7120 ; setUserInteractionEnabled:
0x945e4: adrp      x8, #0xf8000
0x945e8: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x945ec: bl        #0xad2e0 ; clearColor
0x945f0: mov       x29, x29
0x945f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x945f8: mov       x20, x0
0x945fc: mov       x0, x19
0x94600: mov       x2, x20
0x94604: bl        #0xb34e0 ; setBackgroundColor:
0x94608: mov       x0, x20
0x9460c: bl        #0xab994 ; _objc_release
0x94610: mov       x0, x19
0x94614: mov       w2, #0
0x94618: bl        #0xb5780 ; setOpaque:
0x9461c: adrp      x8, #0xdc000
0x94620: ldr       x8, [x8, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0x94624: ldr       x20, [x8]
0x94628: mov       x0, x19
0x9462c: bl        #0xb0680 ; layer
0x94630: mov       x29, x29
0x94634: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94638: mov       x21, x0
0x9463c: mov       x2, x20
0x94640: bl        #0xb3c80 ; setCornerCurve:
0x94644: mov       x0, x21
0x94648: bl        #0xab994 ; _objc_release
0x9464c: mov       x0, x19
0x94650: bl        #0xac760 ; applyFilters
0x94654: mov       x0, x19
0x94658: bl        #0xab9a4 ; _objc_retain
0x9465c: mov       x0, x19
0x94660: bl        #0xab994 ; _objc_release
0x94664: mov       x0, x19
0x94668: ldp       x29, x30, [sp, #0x40]
0x9466c: ldp       x20, x19, [sp, #0x30]
0x94670: ldp       x22, x21, [sp, #0x20]
0x94674: ldp       d9, d8, [sp, #0x10]
0x94678: add       sp, sp, #0x50
0x9467c: retab     
0x94680: bl        #0xab894 ; _objc_begin_catch
0x94684: bl        #0xab8c4 ; _objc_end_catch
0x94688: b         #0x945d8

// methods setCornerRadius: entry=0x9468c
0x9468c: pacibsp   
0x94690: stp       d9, d8, [sp, #-0x40]!
0x94694: stp       x22, x21, [sp, #0x10]
0x94698: stp       x20, x19, [sp, #0x20]
0x9469c: stp       x29, x30, [sp, #0x30]
0x946a0: add       x29, sp, #0x30
0x946a4: fmov      d8, d0
0x946a8: mov       x19, x0
0x946ac: adrp      x8, #0xf9000
0x946b0: ldrsw     x8, [x8, #0x954]
0x946b4: str       d0, [x0, x8]
0x946b8: bl        #0xb0680 ; layer
0x946bc: mov       x29, x29
0x946c0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x946c4: mov       x20, x0
0x946c8: fmov      d0, d8
0x946cc: bl        #0xb3ca0 ; setCornerRadius:
0x946d0: mov       x0, x20
0x946d4: bl        #0xab994 ; _objc_release
0x946d8: adrp      x8, #0xdc000
0x946dc: ldr       x8, [x8, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0x946e0: ldr       x20, [x8]
0x946e4: mov       x0, x19
0x946e8: bl        #0xb0680 ; layer
0x946ec: mov       x29, x29
0x946f0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x946f4: mov       x21, x0
0x946f8: mov       x2, x20
0x946fc: bl        #0xb3c80 ; setCornerCurve:
0x94700: mov       x0, x21
0x94704: bl        #0xab994 ; _objc_release
0x94708: mov       x0, x19
0x9470c: bl        #0xb0680 ; layer
0x94710: mov       x29, x29
0x94714: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94718: mov       x19, x0
0x9471c: mov       w2, #1
0x94720: bl        #0xb5200 ; setMasksToBounds:
0x94724: mov       x0, x19
0x94728: ldp       x29, x30, [sp, #0x30]
0x9472c: ldp       x20, x19, [sp, #0x20]
0x94730: ldp       x22, x21, [sp, #0x10]
0x94734: ldp       d9, d8, [sp], #0x40
0x94738: autibsp   
0x9473c: eor       x16, x30, x30, lsl #1
0x94740: tbz       x16, #0x3e, #0x94748
0x94744: brk       #0xc471
0x94748: b         #0xab994 ; _objc_release

// methods didMoveToWindow entry=0x9474c
0x9474c: pacibsp   
0x94750: sub       sp, sp, #0x30
0x94754: stp       x20, x19, [sp, #0x10]
0x94758: stp       x29, x30, [sp, #0x20]
0x9475c: add       x29, sp, #0x20
0x94760: mov       x19, x0
0x94764: adrp      x8, #0xf9000
0x94768: ldr       x8, [x8, #0x230] ; class LGBlurView
0x9476c: stp       x0, x8, [sp]
0x94770: adrp      x8, #0xf4000
0x94774: ldr       x1, [x8, #0xe08] ; ref 'didMoveToWindow'
0x94778: mov       x0, sp
0x9477c: bl        #0xab944 ; _objc_msgSendSuper2
0x94780: mov       x0, x19
0x94784: bl        #0xac760 ; applyFilters
0x94788: ldp       x29, x30, [sp, #0x20]
0x9478c: ldp       x20, x19, [sp, #0x10]
0x94790: add       sp, sp, #0x30
0x94794: retab     

// methods layoutSubviews entry=0x94798
0x94798: pacibsp   
0x9479c: sub       sp, sp, #0x30
0x947a0: stp       x20, x19, [sp, #0x10]
0x947a4: stp       x29, x30, [sp, #0x20]
0x947a8: add       x29, sp, #0x20
0x947ac: mov       x19, x0
0x947b0: adrp      x8, #0xf9000
0x947b4: ldr       x8, [x8, #0x230] ; class LGBlurView
0x947b8: stp       x0, x8, [sp]
0x947bc: adrp      x8, #0xf4000
0x947c0: ldr       x1, [x8, #0xda8] ; ref 'layoutSubviews'
0x947c4: mov       x0, sp
0x947c8: bl        #0xab944 ; _objc_msgSendSuper2
0x947cc: mov       x0, x19
0x947d0: bl        #0xac760 ; applyFilters
0x947d4: ldp       x29, x30, [sp, #0x20]
0x947d8: ldp       x20, x19, [sp, #0x10]
0x947dc: add       sp, sp, #0x30
0x947e0: retab     

// methods setBlurRadius: entry=0x947e4
0x947e4: adrp      x8, #0xf9000
0x947e8: ldrsw     x8, [x8, #0x94c]
0x947ec: ldr       d1, [x0, x8]
0x947f0: fabd      d1, d1, d0
0x947f4: adrp      x9, #0xc5000
0x947f8: ldr       d2, [x9, #0x980]
0x947fc: fcmp      d1, d2
0x94800: b.ls      #0x9480c
0x94804: str       d0, [x0, x8]
0x94808: b         #0xac760 ; applyFilters
0x9480c: ret       

// methods setFollowsSurfaceLiquidity: entry=0x94810
0x94810: adrp      x8, #0xf9000
0x94814: ldrsw     x8, [x8, #0x958]
0x94818: ldrb      w9, [x0, x8]
0x9481c: cmp       w9, w2
0x94820: b.ne      #0x94828
0x94824: ret       
0x94828: strb      w2, [x0, x8]
0x9482c: b         #0xac760 ; applyFilters

// methods applyFilters entry=0x94830
0x94830: pacibsp   
0x94834: sub       sp, sp, #0x80
0x94838: stp       d9, d8, [sp, #0x20]
0x9483c: stp       x26, x25, [sp, #0x30]
0x94840: stp       x24, x23, [sp, #0x40]
0x94844: stp       x22, x21, [sp, #0x50]
0x94848: stp       x20, x19, [sp, #0x60]
0x9484c: stp       x29, x30, [sp, #0x70]
0x94850: add       x29, sp, #0x70
0x94854: mov       x19, x0
0x94858: adrp      x8, #0xdc000
0x9485c: ldr       x8, [x8, #0x938] ; ('sym', '___stack_chk_guard')
0x94860: ldr       x8, [x8]
0x94864: str       x8, [sp, #0x18]
0x94868: adrp      x0, #0xe1000
0x9486c: add       x0, x0, #0xc8 ; CFSTR 'CABackdropLayer'
0x94870: bl        #0xab314 ; _NSClassFromString
0x94874: cbz       x0, #0x94f98
0x94878: mov       x20, x0
0x9487c: mov       x0, x19
0x94880: bl        #0xb0680 ; layer
0x94884: mov       x29, x29
0x94888: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9488c: mov       x21, x0
0x94890: mov       x1, x20
0x94894: bl        #0xab964 ; _objc_opt_isKindOfClass
0x94898: mov       x22, x0
0x9489c: mov       x0, x21
0x948a0: bl        #0xab994 ; _objc_release
0x948a4: tbz       w22, #0, #0x94f98
0x948a8: mov       x0, x19
0x948ac: bl        #0xace00 ; blurRadius
0x948b0: fcmp      d0, #0.0
0x948b4: b.ls      #0x94a40
0x948b8: adrp      x8, #0xf9000
0x948bc: ldrsw     x24, [x8, #0x95c]
0x948c0: ldrb      w8, [x19, x24]
0x948c4: tbnz      w8, #0, #0x949d4
0x948c8: mov       x0, x19
0x948cc: bl        #0xb0680 ; layer
0x948d0: mov       x29, x29
0x948d4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x948d8: mov       x21, x0
0x948dc: adrp      x2, #0xdc000
0x948e0: ldr       x2, [x2, #0x7f8] ; ('sym', '___kCFBooleanFalse')
0x948e4: adrp      x3, #0xe5000
0x948e8: add       x3, x3, #0x9e8 ; CFSTR 'layerUsesCoreImageFilters'
0x948ec: bl        #0xb7180 ; setValue:forKey:
0x948f0: mov       x0, x21
0x948f4: bl        #0xab994 ; _objc_release
0x948f8: mov       x0, x19
0x948fc: bl        #0xb0680 ; layer
0x94900: mov       x29, x29
0x94904: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94908: mov       x21, x0
0x9490c: adrp      x2, #0xdc000
0x94910: ldr       x2, [x2, #0x800] ; ('sym', '___kCFBooleanTrue')
0x94914: adrp      x3, #0xe5000
0x94918: add       x3, x3, #0xa08 ; CFSTR 'windowServerAware'
0x9491c: bl        #0xb7180 ; setValue:forKey:
0x94920: mov       x0, x21
0x94924: bl        #0xab994 ; _objc_release
0x94928: mov       x0, x19
0x9492c: bl        #0xb0680 ; layer
0x94930: mov       x29, x29
0x94934: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94938: mov       x21, x0
0x9493c: adrp      x2, #0xe5000
0x94940: add       x2, x2, #0x6e8 ; CFSTR 'groupName'
0x94944: bl        #0xb9000 ; valueForKey:
0x94948: mov       x29, x29
0x9494c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94950: mov       x22, x0
0x94954: bl        #0xab994 ; _objc_release
0x94958: mov       x0, x21
0x9495c: bl        #0xab994 ; _objc_release
0x94960: cbnz      x22, #0x949cc
0x94964: mov       x0, x19
0x94968: bl        #0xb0680 ; layer
0x9496c: mov       x29, x29
0x94970: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94974: mov       x21, x0
0x94978: adrp      x8, #0xf9000
0x9497c: ldr       x0, [x8, #0xd0] ; ('sym', '_OBJC_CLASS_$_NSUUID')
0x94980: bl        #0xabd20 ; UUID
0x94984: mov       x29, x29
0x94988: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9498c: mov       x22, x0
0x94990: bl        #0xabd40 ; UUIDString
0x94994: mov       x29, x29
0x94998: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9499c: mov       x23, x0
0x949a0: adrp      x3, #0xe5000
0x949a4: add       x3, x3, #0x6e8 ; CFSTR 'groupName'
0x949a8: mov       x0, x21
0x949ac: mov       x2, x23
0x949b0: bl        #0xb7180 ; setValue:forKey:
0x949b4: mov       x0, x23
0x949b8: bl        #0xab994 ; _objc_release
0x949bc: mov       x0, x22
0x949c0: bl        #0xab994 ; _objc_release
0x949c4: mov       x0, x21
0x949c8: bl        #0xab994 ; _objc_release
0x949cc: mov       w8, #1
0x949d0: strb      w8, [x19, x24]
0x949d4: mov       x0, x19
0x949d8: bl        #0xaee20 ; followsSurfaceLiquidity
0x949dc: fmov      d9, #1.00000000
0x949e0: cbz       w0, #0x94b54
0x949e4: adrp      x0, #0xe5000
0x949e8: add       x0, x0, #0x848 ; CFSTR 'Global.Liquidity'
0x949ec: bl        #0x9ffdc ; _LGGlassPreferenceValue
0x949f0: mov       x29, x29
0x949f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x949f8: mov       x21, x0
0x949fc: adrp      x8, #0xf5000
0x94a00: ldr       x1, [x8, #0xe08] ; ref 'doubleValue'
0x94a04: bl        #0xab984 ; _objc_opt_respondsToSelector
0x94a08: tbz       w0, #0, #0x94ae8
0x94a0c: mov       x0, x21
0x94a10: bl        #0xae620 ; doubleValue
0x94a14: fmov      d8, d0
0x94a18: fmov      x8, d8
0x94a1c: and       x22, x8, #0x7fffffffffffffff
0x94a20: mov       x0, x21
0x94a24: bl        #0xab994 ; _objc_release
0x94a28: mov       x8, #0x7fefffffffffffff
0x94a2c: cmp       x22, x8
0x94a30: b.gt      #0x94af0
0x94a34: fcmp      d8, d9
0x94a38: b.mi      #0x94af8
0x94a3c: b         #0x94b54
0x94a40: mov       x0, x19
0x94a44: bl        #0xb0680 ; layer
0x94a48: mov       x29, x29
0x94a4c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94a50: mov       x20, x0
0x94a54: bl        #0xaec40 ; filters
0x94a58: mov       x29, x29
0x94a5c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94a60: mov       x21, x0
0x94a64: bl        #0xadd80 ; count
0x94a68: mov       x22, x0
0x94a6c: mov       x0, x21
0x94a70: bl        #0xab994 ; _objc_release
0x94a74: mov       x0, x20
0x94a78: bl        #0xab994 ; _objc_release
0x94a7c: cbz       x22, #0x94f98
0x94a80: mov       x0, x19
0x94a84: bl        #0xb0680 ; layer
0x94a88: mov       x29, x29
0x94a8c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94a90: mov       x19, x0
0x94a94: mov       x2, #0
0x94a98: bl        #0xb4480 ; setFilters:
0x94a9c: ldr       x8, [sp, #0x18]
0x94aa0: adrp      x9, #0xdc000
0x94aa4: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0x94aa8: ldr       x9, [x9]
0x94aac: cmp       x9, x8
0x94ab0: b.ne      #0x94fd0
0x94ab4: mov       x0, x19
0x94ab8: ldp       x29, x30, [sp, #0x70]
0x94abc: ldp       x20, x19, [sp, #0x60]
0x94ac0: ldp       x22, x21, [sp, #0x50]
0x94ac4: ldp       x24, x23, [sp, #0x40]
0x94ac8: ldp       x26, x25, [sp, #0x30]
0x94acc: ldp       d9, d8, [sp, #0x20]
0x94ad0: add       sp, sp, #0x80
0x94ad4: autibsp   
0x94ad8: eor       x16, x30, x30, lsl #1
0x94adc: tbz       x16, #0x3e, #0x94ae4
0x94ae0: brk       #0xc471
0x94ae4: b         #0xab994 ; _objc_release
0x94ae8: mov       x0, x21
0x94aec: bl        #0xab994 ; _objc_release
0x94af0: adrp      x8, #0xc7000
0x94af4: ldr       d8, [x8, #0x870]
0x94af8: adrp      x8, #0xc5000
0x94afc: ldr       d0, [x8, #0x910]
0x94b00: fmaxnm    d0, d8, d0
0x94b04: adrp      x8, #0xc6000
0x94b08: ldr       d1, [x8, #0x448]
0x94b0c: fadd      d0, d0, d1
0x94b10: adrp      x8, #0xc5000
0x94b14: ldr       d1, [x8, #0x9a0]
0x94b18: fmul      d0, d0, d1
0x94b1c: adrp      x8, #0xc5000
0x94b20: ldr       d1, [x8, #0xba8]
0x94b24: fdiv      d0, d0, d1
0x94b28: adrp      x8, #0xc5000
0x94b2c: ldr       d1, [x8, #0x928]
0x94b30: fadd      d9, d0, d1
0x94b34: fmov      d0, #1.00000000
0x94b38: fcmp      d9, d0
0x94b3c: b.pl      #0x94b54
0x94b40: mov       x0, x19
0x94b44: bl        #0xace00 ; blurRadius
0x94b48: fmov      d8, d0
0x94b4c: mov       w26, #1
0x94b50: b         #0x94b80
0x94b54: mov       x0, x19
0x94b58: bl        #0xaee20 ; followsSurfaceLiquidity
0x94b5c: cbz       w0, #0x94b70
0x94b60: mov       x0, x19
0x94b64: bl        #0xace00 ; blurRadius
0x94b68: bl        #0x90b30 ; _LGBlurRadiusWithLiquidity
0x94b6c: b         #0x94b78
0x94b70: mov       x0, x19
0x94b74: bl        #0xace00 ; blurRadius
0x94b78: fmov      d8, d0
0x94b7c: mov       w26, #0
0x94b80: adrp      x8, #0xf9000
0x94b84: ldrsw     x25, [x8, #0x960]
0x94b88: ldr       x8, [x19, x25]
0x94b8c: cbz       x8, #0x94bb0
0x94b90: adrp      x8, #0xf9000
0x94b94: ldrsw     x8, [x8, #0x964]
0x94b98: ldr       d0, [x19, x8]
0x94b9c: fabd      d0, d0, d8
0x94ba0: adrp      x8, #0xc5000
0x94ba4: ldr       d1, [x8, #0x968]
0x94ba8: fcmp      d0, d1
0x94bac: b.le      #0x94c78
0x94bb0: adrp      x0, #0xe0000
0x94bb4: add       x0, x0, #0x628 ; CFSTR 'CAFilter'
0x94bb8: bl        #0xab314 ; _NSClassFromString
0x94bbc: mov       x21, x0
0x94bc0: adrp      x0, #0xe5000
0x94bc4: add       x0, x0, #0xa48 ; CFSTR 'filterWithName:'
0x94bc8: bl        #0xab344 ; _NSSelectorFromString
0x94bcc: cbz       x21, #0x94f98
0x94bd0: mov       x22, x0
0x94bd4: mov       x0, x21
0x94bd8: mov       x1, x22
0x94bdc: bl        #0xab984 ; _objc_opt_respondsToSelector
0x94be0: tbz       w0, #0, #0x94f98
0x94be4: adrp      x2, #0xe0000
0x94be8: add       x2, x2, #0x688 ; CFSTR 'gaussianBlur'
0x94bec: mov       x0, x21
0x94bf0: mov       x1, x22
0x94bf4: bl        #0xab934 ; _objc_msgSend
0x94bf8: mov       x29, x29
0x94bfc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94c00: mov       x21, x0
0x94c04: cbz       x0, #0x94f98
0x94c08: adrp      x8, #0xf8000
0x94c0c: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x94c10: fmov      d0, d8
0x94c14: bl        #0xb16a0 ; numberWithDouble:
0x94c18: mov       x29, x29
0x94c1c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94c20: mov       x22, x0
0x94c24: adrp      x3, #0xe0000
0x94c28: add       x3, x3, #0x6a8 ; CFSTR 'inputRadius'
0x94c2c: mov       x0, x21
0x94c30: mov       x2, x22
0x94c34: bl        #0xb7180 ; setValue:forKey:
0x94c38: mov       x0, x22
0x94c3c: bl        #0xab994 ; _objc_release
0x94c40: adrp      x2, #0xdc000
0x94c44: ldr       x2, [x2, #0x800] ; ('sym', '___kCFBooleanTrue')
0x94c48: adrp      x3, #0xe5000
0x94c4c: add       x3, x3, #0xa68 ; CFSTR 'inputNormalizeEdges'
0x94c50: mov       x0, x21
0x94c54: bl        #0xb7180 ; setValue:forKey:
0x94c58: ldr       x0, [x19, x25]
0x94c5c: str       x21, [x19, x25]
0x94c60: bl        #0xab994 ; _objc_release
0x94c64: adrp      x8, #0xf9000
0x94c68: ldrsw     x8, [x8, #0x964]
0x94c6c: str       d8, [x19, x8]
0x94c70: mov       w24, #1
0x94c74: b         #0x94c7c
0x94c78: mov       w24, #0
0x94c7c: adrp      x8, #0xf9000
0x94c80: ldrsw     x23, [x8, #0x968]
0x94c84: cbz       w26, #0x94c90
0x94c88: ldr       x8, [x19, x23]
0x94c8c: cbz       x8, #0x94cb4
0x94c90: fmov      d0, #1.00000000
0x94c94: fcmp      d9, d0
0x94c98: b.lt      #0x94d28
0x94c9c: ldr       x0, [x19, x23]
0x94ca0: cbz       x0, #0x94d28
0x94ca4: bl        #0xb27e0 ; removeFromSuperlayer
0x94ca8: ldr       x20, [x19, x23]
0x94cac: str       xzr, [x19, x23]
0x94cb0: b         #0x94d20
0x94cb4: mov       x0, x20
0x94cb8: bl        #0xb0680 ; layer
0x94cbc: mov       x29, x29
0x94cc0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94cc4: ldr       x8, [x19, x23]
0x94cc8: str       x0, [x19, x23]
0x94ccc: mov       x0, x8
0x94cd0: bl        #0xab994 ; _objc_release
0x94cd4: ldr       x0, [x19, x23]
0x94cd8: adrp      x2, #0xdc000
0x94cdc: ldr       x2, [x2, #0x7f8] ; ('sym', '___kCFBooleanFalse')
0x94ce0: adrp      x3, #0xe5000
0x94ce4: add       x3, x3, #0x9e8 ; CFSTR 'layerUsesCoreImageFilters'
0x94ce8: bl        #0xb7180 ; setValue:forKey:
0x94cec: ldr       x0, [x19, x23]
0x94cf0: adrp      x2, #0xdc000
0x94cf4: ldr       x2, [x2, #0x800] ; ('sym', '___kCFBooleanTrue')
0x94cf8: adrp      x3, #0xe5000
0x94cfc: add       x3, x3, #0xa08 ; CFSTR 'windowServerAware'
0x94d00: bl        #0xb7180 ; setValue:forKey:
0x94d04: mov       x0, x19
0x94d08: bl        #0xb0680 ; layer
0x94d0c: mov       x29, x29
0x94d10: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94d14: mov       x20, x0
0x94d18: ldr       x2, [x19, x23]
0x94d1c: bl        #0xac260 ; addSublayer:
0x94d20: mov       x0, x20
0x94d24: bl        #0xab994 ; _objc_release
0x94d28: ldr       x21, [x19, x23]
0x94d2c: cbz       x21, #0x94e98
0x94d30: mov       x0, x19
0x94d34: bl        #0xb0680 ; layer
0x94d38: mov       x29, x29
0x94d3c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94d40: mov       x20, x0
0x94d44: adrp      x2, #0xe5000
0x94d48: add       x2, x2, #0x6e8 ; CFSTR 'groupName'
0x94d4c: bl        #0xb9000 ; valueForKey:
0x94d50: mov       x29, x29
0x94d54: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94d58: mov       x22, x0
0x94d5c: adrp      x3, #0xe5000
0x94d60: add       x3, x3, #0x6e8 ; CFSTR 'groupName'
0x94d64: mov       x0, x21
0x94d68: mov       x2, x22
0x94d6c: bl        #0xb7180 ; setValue:forKey:
0x94d70: mov       x0, x22
0x94d74: bl        #0xab994 ; _objc_release
0x94d78: mov       x0, x20
0x94d7c: bl        #0xab994 ; _objc_release
0x94d80: mov       x0, x19
0x94d84: bl        #0xb0680 ; layer
0x94d88: mov       x29, x29
0x94d8c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94d90: mov       x20, x0
0x94d94: bl        #0xacf00 ; bounds
0x94d98: ldr       x0, [x19, x23]
0x94d9c: bl        #0xb4580 ; setFrame:
0x94da0: mov       x0, x20
0x94da4: bl        #0xab994 ; _objc_release
0x94da8: fcvt      s0, d9
0x94dac: ldr       x0, [x19, x23]
0x94db0: bl        #0xb5760 ; setOpacity:
0x94db4: tbnz      w24, #0, #0x94df4
0x94db8: ldr       x0, [x19, x23]
0x94dbc: bl        #0xaec40 ; filters
0x94dc0: mov       x29, x29
0x94dc4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94dc8: mov       x20, x0
0x94dcc: bl        #0xaece0 ; firstObject
0x94dd0: mov       x29, x29
0x94dd4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94dd8: mov       x21, x0
0x94ddc: ldr       x22, [x19, x25]
0x94de0: bl        #0xab994 ; _objc_release
0x94de4: mov       x0, x20
0x94de8: bl        #0xab994 ; _objc_release
0x94dec: cmp       x21, x22
0x94df0: b.eq      #0x94e30
0x94df4: ldr       x8, [x19, x25]
0x94df8: str       x8, [sp, #0x10]
0x94dfc: adrp      x8, #0xf8000
0x94e00: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0x94e04: add       x2, sp, #0x10
0x94e08: mov       w3, #1
0x94e0c: bl        #0xac8a0 ; arrayWithObjects:count:
0x94e10: mov       x29, x29
0x94e14: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94e18: mov       x20, x0
0x94e1c: ldr       x0, [x19, x23]
0x94e20: mov       x2, x20
0x94e24: bl        #0xb4480 ; setFilters:
0x94e28: mov       x0, x20
0x94e2c: bl        #0xab994 ; _objc_release
0x94e30: mov       x0, x19
0x94e34: bl        #0xb0680 ; layer
0x94e38: mov       x29, x29
0x94e3c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94e40: mov       x20, x0
0x94e44: bl        #0xaec40 ; filters
0x94e48: mov       x29, x29
0x94e4c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94e50: mov       x22, x0
0x94e54: bl        #0xadd80 ; count
0x94e58: mov       x21, x0
0x94e5c: mov       x0, x22
0x94e60: bl        #0xab994 ; _objc_release
0x94e64: mov       x0, x20
0x94e68: bl        #0xab994 ; _objc_release
0x94e6c: cbz       x21, #0x94f98
0x94e70: mov       x0, x19
0x94e74: bl        #0xb0680 ; layer
0x94e78: mov       x29, x29
0x94e7c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94e80: mov       x19, x0
0x94e84: mov       x2, #0
0x94e88: bl        #0xb4480 ; setFilters:
0x94e8c: mov       x0, x19
0x94e90: bl        #0xab994 ; _objc_release
0x94e94: b         #0x94f98
0x94e98: tbnz      w24, #0, #0x94f44
0x94e9c: mov       x0, x19
0x94ea0: bl        #0xb0680 ; layer
0x94ea4: mov       x29, x29
0x94ea8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94eac: mov       x20, x0
0x94eb0: bl        #0xaec40 ; filters
0x94eb4: mov       x29, x29
0x94eb8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94ebc: mov       x21, x0
0x94ec0: bl        #0xadd80 ; count
0x94ec4: cmp       x0, #1
0x94ec8: b.ne      #0x94f34
0x94ecc: mov       x0, x19
0x94ed0: bl        #0xb0680 ; layer
0x94ed4: mov       x29, x29
0x94ed8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94edc: mov       x22, x0
0x94ee0: bl        #0xaec40 ; filters
0x94ee4: mov       x29, x29
0x94ee8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94eec: mov       x24, x0
0x94ef0: bl        #0xaece0 ; firstObject
0x94ef4: mov       x29, x29
0x94ef8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94efc: mov       x23, x0
0x94f00: ldr       x26, [x19, x25]
0x94f04: bl        #0xab994 ; _objc_release
0x94f08: mov       x0, x24
0x94f0c: bl        #0xab994 ; _objc_release
0x94f10: mov       x0, x22
0x94f14: bl        #0xab994 ; _objc_release
0x94f18: mov       x0, x21
0x94f1c: bl        #0xab994 ; _objc_release
0x94f20: mov       x0, x20
0x94f24: bl        #0xab994 ; _objc_release
0x94f28: cmp       x23, x26
0x94f2c: b.ne      #0x94f44
0x94f30: b         #0x94f98
0x94f34: mov       x0, x21
0x94f38: bl        #0xab994 ; _objc_release
0x94f3c: mov       x0, x20
0x94f40: bl        #0xab994 ; _objc_release
0x94f44: ldr       x8, [x19, x25]
0x94f48: str       x8, [sp, #8]
0x94f4c: adrp      x8, #0xf8000
0x94f50: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0x94f54: add       x2, sp, #8
0x94f58: mov       w3, #1
0x94f5c: bl        #0xac8a0 ; arrayWithObjects:count:
0x94f60: mov       x29, x29
0x94f64: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94f68: mov       x20, x0
0x94f6c: mov       x0, x19
0x94f70: bl        #0xb0680 ; layer
0x94f74: mov       x29, x29
0x94f78: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94f7c: mov       x19, x0
0x94f80: mov       x2, x20
0x94f84: bl        #0xb4480 ; setFilters:
0x94f88: mov       x0, x19
0x94f8c: bl        #0xab994 ; _objc_release
0x94f90: mov       x0, x20
0x94f94: bl        #0xab994 ; _objc_release
0x94f98: ldr       x8, [sp, #0x18]
0x94f9c: adrp      x9, #0xdc000
0x94fa0: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0x94fa4: ldr       x9, [x9]
0x94fa8: cmp       x9, x8
0x94fac: b.ne      #0x94fd0
0x94fb0: ldp       x29, x30, [sp, #0x70]
0x94fb4: ldp       x20, x19, [sp, #0x60]
0x94fb8: ldp       x22, x21, [sp, #0x50]
0x94fbc: ldp       x24, x23, [sp, #0x40]
0x94fc0: ldp       x26, x25, [sp, #0x30]
0x94fc4: ldp       d9, d8, [sp, #0x20]
0x94fc8: add       sp, sp, #0x80
0x94fcc: retab     
0x94fd0: bl        #0xab484 ; ___stack_chk_fail
0x94fd4: b         #0x94ff4
0x94fd8: b         #0x94ff4
0x94fdc: b         #0x94ff4
0x94fe0: b         #0x94ff4
0x94fe4: b         #0x94ff4
0x94fe8: b         #0x94ff4
0x94fec: b         #0x94ff4
0x94ff0: bl        #0xab444 ; __Unwind_Resume
0x94ff4: cmp       w1, #1
0x94ff8: b.ne      #0x94ff0
0x94ffc: bl        #0xab894 ; _objc_begin_catch
0x95000: bl        #0xab8c4 ; _objc_end_catch
0x95004: b         #0x94f98

// methods followsSurfaceLiquidity entry=0x95008
0x95008: adrp      x8, #0xf9000
0x9500c: ldrsw     x8, [x8, #0x958]
0x95010: ldrb      w0, [x0, x8]
0x95014: ret       

// methods cornerRadius entry=0x95018
0x95018: adrp      x8, #0xf9000
0x9501c: ldrsw     x8, [x8, #0x954]
0x95020: ldr       d0, [x0, x8]
0x95024: ret       

// methods blurRadius entry=0x95028
0x95028: adrp      x8, #0xf9000
0x9502c: ldrsw     x8, [x8, #0x94c]
0x95030: ldr       d0, [x0, x8]
0x95034: ret       

// methods qualityScale entry=0x95038
0x95038: adrp      x8, #0xf9000
0x9503c: ldrsw     x8, [x8, #0x950]
0x95040: ldr       d0, [x0, x8]
0x95044: ret       

// methods setQualityScale: entry=0x95048
0x95048: adrp      x8, #0xf9000
0x9504c: ldrsw     x8, [x8, #0x950]
0x95050: str       d0, [x0, x8]
0x95054: ret       

// methods capturesAppIcon entry=0x95058
0x95058: adrp      x8, #0xf9000
0x9505c: ldrsw     x8, [x8, #0x96c]
0x95060: ldrb      w0, [x0, x8]
0x95064: ret       

// methods setCapturesAppIcon: entry=0x95068
0x95068: adrp      x8, #0xf9000
0x9506c: ldrsw     x8, [x8, #0x96c]
0x95070: strb      w2, [x0, x8]
0x95074: ret       

// methods .cxx_destruct entry=0x95078
0x95078: pacibsp   
0x9507c: stp       x20, x19, [sp, #-0x20]!
0x95080: stp       x29, x30, [sp, #0x10]
0x95084: add       x29, sp, #0x10
0x95088: mov       x19, x0
0x9508c: adrp      x8, #0xf9000
0x95090: ldrsw     x8, [x8, #0x968]
0x95094: add       x0, x0, x8
0x95098: mov       x1, #0
0x9509c: bl        #0xaba14 ; _objc_storeStrong
0x950a0: adrp      x8, #0xf9000
0x950a4: ldrsw     x8, [x8, #0x960]
0x950a8: add       x0, x19, x8
0x950ac: mov       x1, #0
0x950b0: ldp       x29, x30, [sp, #0x10]
0x950b4: ldp       x20, x19, [sp], #0x20
0x950b8: autibsp   
0x950bc: eor       x16, x30, x30, lsl #1
0x950c0: tbz       x16, #0x3e, #0x950c8
0x950c4: brk       #0xc471
0x950c8: b         #0xaba14 ; _objc_storeStrong

// classmethods layerClass entry=0x94504
0x94504: pacibsp   
0x94508: stp       x29, x30, [sp, #-0x10]!
0x9450c: mov       x29, sp
0x94510: adrp      x0, #0xe1000
0x94514: add       x0, x0, #0xc8 ; CFSTR 'CABackdropLayer'
0x94518: bl        #0xab314 ; _NSClassFromString
0x9451c: cbnz      x0, #0x9452c
0x94520: adrp      x8, #0xf8000
0x94524: ldr       x0, [x8, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0x94528: bl        #0xab954 ; _objc_opt_class
0x9452c: ldp       x29, x30, [sp], #0x10
0x94530: autibsp   
0x94534: eor       x16, x30, x30, lsl #1
0x94538: tbz       x16, #0x3e, #0x94540
0x9453c: brk       #0xc471
0x94540: b         #0xab9c4 ; _objc_retainAutoreleaseReturnValue
