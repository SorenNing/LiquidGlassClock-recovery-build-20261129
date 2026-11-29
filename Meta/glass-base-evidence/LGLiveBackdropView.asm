// LGLiveBackdropView : UIView
// Raw method type decoding may be unreliable; verify ABI against instructions/properties.
// ivar {"name": "_lgGroupName", "type": "@\"NSString\"", "offset": 8, "size": 8}
// ivar {"name": "_lgUniqueGroupName", "type": "@\"NSString\"", "offset": 16, "size": 8}
// ivar {"name": "_darkEdgeLayer", "type": "@\"CAGradientLayer\"", "offset": 24, "size": 8}
// ivar {"name": "_darkEdgeMask", "type": "@\"CAShapeLayer\"", "offset": 32, "size": 8}
// ivar {"name": "_fresnelGlareLayer", "type": "@\"CAGradientLayer\"", "offset": 40, "size": 8}
// ivar {"name": "_fresnelGlareMask", "type": "@\"CAGradientLayer\"", "offset": 48, "size": 8}
// ivar {"name": "_specularLayer", "type": "@\"CAGradientLayer\"", "offset": 56, "size": 8}
// ivar {"name": "_specularMask", "type": "@\"CAShapeLayer\"", "offset": 64, "size": 8}
// ivar {"name": "_specularCenterGlow", "type": "@\"CAGradientLayer\"", "offset": 72, "size": 8}
// ivar {"name": "_specularVibrance", "type": "@\"LGVibranceView\"", "offset": 80, "size": 8}
// ivar {"name": "_vibrantSpecularMask", "type": "@\"CALayer\"", "offset": 88, "size": 8}
// ivar {"name": "_inwardGlowMask", "type": "@\"CALayer\"", "offset": 96, "size": 8}
// ivar {"name": "_edge", "type": "@\"CAShapeLayer\"", "offset": 104, "size": 8}
// ivar {"name": "_refractionLayer", "type": "@\"CALayer\"", "offset": 112, "size": 8}
// ivar {"name": "_nativeBlurView", "type": "@\"UIView\"", "offset": 120, "size": 8}
// ivar {"name": "_nativeBlurRadius", "type": "d", "offset": 128, "size": 8}
// ivar {"name": "_backdropConfigured", "type": "B", "offset": 136, "size": 1}
// ivar {"name": "_filterAttached", "type": "B", "offset": 137, "size": 1}
// ivar {"name": "_lgId", "type": "I", "offset": 140, "size": 4}
// ivar {"name": "_appliedScale", "type": "d", "offset": 144, "size": 8}
// ivar {"name": "_appliedBackdropZoom", "type": "d", "offset": 152, "size": 8}
// ivar {"name": "_parameterRefreshVariant", "type": "B", "offset": 160, "size": 1}
// ivar {"name": "_lastRadiusStep", "type": "q", "offset": 168, "size": 8}
// ivar {"name": "_appliedSpecularOpacity", "type": "d", "offset": 176, "size": 8}
// ivar {"name": "_appliedLayoutBounds", "type": "{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}", "offset": 184, "size": 32}
// ivar {"name": "_appliedLayoutShape", "type": "{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}", "offset": 216, "size": 32}
// ivar {"name": "_appliedLayoutRadius", "type": "d", "offset": 248, "size": 8}
// ivar {"name": "_hasAppliedLayout", "type": "B", "offset": 256, "size": 1}
// ivar {"name": "_specularModelIOS27", "type": "B", "offset": 257, "size": 1}
// ivar {"name": "_shaderRim", "type": "B", "offset": 258, "size": 1}
// ivar {"name": "_specularInputsValid", "type": "B", "offset": 259, "size": 1}
// ivar {"name": "_specularInputBounds", "type": "{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}", "offset": 264, "size": 32}
// ivar {"name": "_specularInputShape", "type": "{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}", "offset": 296, "size": 32}
// ivar {"name": "_specularInputRadius", "type": "d", "offset": 328, "size": 8}
// ivar {"name": "_specularInputAlpha", "type": "d", "offset": 336, "size": 8}
// ivar {"name": "_specularInputScale", "type": "d", "offset": 344, "size": 8}
// ivar {"name": "_specularInputMode", "type": "q", "offset": 352, "size": 8}
// ivar {"name": "_specularInputCurve", "type": "@\"NSString\"", "offset": 360, "size": 8}
// ivar {"name": "_captureLogTime", "type": "d", "offset": 368, "size": 8}
// ivar {"name": "_captureLogCount", "type": "I", "offset": 376, "size": 4}
// ivar {"name": "_lgFilterType", "type": "@\"NSString\"", "offset": 384, "size": 8}
// ivar {"name": "_lgShapeCornerRadius", "type": "d", "offset": 392, "size": 8}
// ivar {"name": "_lgBackdropZoom", "type": "d", "offset": 400, "size": 8}
// ivar {"name": "_lgShapeRect", "type": "{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}", "offset": 408, "size": 32}

// methods lg_wantsShaderRim entry=0xa0ce0
0xa0ce0: pacibsp   
0xa0ce4: stp       x26, x25, [sp, #-0x50]!
0xa0ce8: stp       x24, x23, [sp, #0x10]
0xa0cec: stp       x22, x21, [sp, #0x20]
0xa0cf0: stp       x20, x19, [sp, #0x30]
0xa0cf4: stp       x29, x30, [sp, #0x40]
0xa0cf8: add       x29, sp, #0x40
0xa0cfc: mov       x19, x0
0xa0d00: bl        #0xa0e24
0xa0d04: cbz       w0, #0xa0d80
0xa0d08: adrp      x8, #0xf9000
0xa0d0c: ldrsw     x23, [x8, #0xa5c]
0xa0d10: ldr       x0, [x19, x23]
0xa0d14: bl        #0xabd00 ; UTF8String
0xa0d18: cbz       x0, #0xa0d80
0xa0d1c: mov       x20, x0
0xa0d20: mov       x24, #0
0xa0d24: adrp      x25, #0xde000
0xa0d28: add       x25, x25, #0xdf8
0xa0d2c: ldr       x22, [x25] ; ref 'dylv.liquidglass.refraction'
0xa0d30: mov       x0, x22
0xa0d34: bl        #0xabb64 ; _strlen
0xa0d38: mov       x21, x0
0xa0d3c: mov       x0, x20
0xa0d40: mov       x1, x22
0xa0d44: mov       x2, x21
0xa0d48: bl        #0xabb74 ; _strncmp
0xa0d4c: cbnz      w0, #0xa0d60
0xa0d50: ldrb      w8, [x20, x21]
0xa0d54: cbz       w8, #0xa0d74
0xa0d58: cmp       w8, #0x2e
0xa0d5c: b.eq      #0xa0d74
0xa0d60: add       x24, x24, #1
0xa0d64: add       x25, x25, #0x48
0xa0d68: cmp       x24, #0x20
0xa0d6c: b.ne      #0xa0d2c
0xa0d70: b         #0xa0d80
0xa0d74: and       x8, x24, #0x7ffffffffffffffe
0xa0d78: cmp       x8, #0x10
0xa0d7c: b.ne      #0xa0da0
0xa0d80: mov       w19, #0
0xa0d84: mov       x0, x19
0xa0d88: ldp       x29, x30, [sp, #0x40]
0xa0d8c: ldp       x20, x19, [sp, #0x30]
0xa0d90: ldp       x22, x21, [sp, #0x20]
0xa0d94: ldp       x24, x23, [sp, #0x10]
0xa0d98: ldp       x26, x25, [sp], #0x50
0xa0d9c: retab     
0xa0da0: mov       x0, x19
0xa0da4: bl        #0xb0a20 ; lgSpecularEnabledOverride
0xa0da8: mov       x29, x29
0xa0dac: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa0db0: mov       x20, x0
0xa0db4: cbz       x0, #0xa0df4
0xa0db8: mov       x0, x20
0xa0dbc: bl        #0xacea0 ; boolValue
0xa0dc0: tbz       w0, #0, #0xa0e04
0xa0dc4: mov       x0, x19
0xa0dc8: bl        #0xb0a40 ; lgSpecularOpacityOverride
0xa0dcc: mov       x29, x29
0xa0dd0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa0dd4: mov       x21, x0
0xa0dd8: cbz       x0, #0xa0e0c
0xa0ddc: ldr       x0, [x19, x23]
0xa0de0: adrp      x2, #0xe2000
0xa0de4: add       x2, x2, #0x5c8 ; CFSTR 'dylv.liquidglass.custom.'
0xa0de8: bl        #0xaf5c0 ; hasPrefix:
0xa0dec: mov       x19, x0
0xa0df0: b         #0xa0e10
0xa0df4: ldr       x0, [x19, x23]
0xa0df8: bl        #0xa0538 ; _LGGlassRimModeForFilterType
0xa0dfc: cmp       x0, #2
0xa0e00: b.eq      #0xa0dc4
0xa0e04: mov       w19, #0
0xa0e08: b         #0xa0e18
0xa0e0c: mov       w19, #1
0xa0e10: mov       x0, x21
0xa0e14: bl        #0xab994 ; _objc_release
0xa0e18: mov       x0, x20
0xa0e1c: bl        #0xab994 ; _objc_release
0xa0e20: b         #0xa0d84

// methods lgEffectiveFilterType entry=0xa0e74
0xa0e74: pacibsp   
0xa0e78: sub       sp, sp, #0x70
0xa0e7c: stp       d9, d8, [sp, #0x10]
0xa0e80: stp       x26, x25, [sp, #0x20]
0xa0e84: stp       x24, x23, [sp, #0x30]
0xa0e88: stp       x22, x21, [sp, #0x40]
0xa0e8c: stp       x20, x19, [sp, #0x50]
0xa0e90: stp       x29, x30, [sp, #0x60]
0xa0e94: add       x29, sp, #0x60
0xa0e98: mov       x19, x0
0xa0e9c: adrp      x8, #0xf9000
0xa0ea0: ldrsw     x20, [x8, #0xa5c]
0xa0ea4: ldr       x0, [x0, x20]
0xa0ea8: bl        #0xb0800 ; length
0xa0eac: cbz       x0, #0xa0f30
0xa0eb0: ldr       x0, [x19, x20]
0xa0eb4: bl        #0xab9a4 ; _objc_retain
0xa0eb8: bl        #0xab9a4 ; _objc_retain
0xa0ebc: mov       x20, x0
0xa0ec0: bl        #0xb0800 ; length
0xa0ec4: mov       x21, x20
0xa0ec8: cbz       x0, #0xa1120
0xa0ecc: mov       x0, x20
0xa0ed0: bl        #0xab9b4 ; _objc_retainAutorelease
0xa0ed4: bl        #0xabd00 ; UTF8String
0xa0ed8: adrp      x24, #0xde000
0xa0edc: add       x24, x24, #0xdf0
0xa0ee0: cbz       x0, #0xa0f64
0xa0ee4: mov       x21, x0
0xa0ee8: mov       w25, #8
0xa0eec: ldr       x23, [x24, x25] ; ref 'Default'
0xa0ef0: mov       x0, x23
0xa0ef4: bl        #0xabb64 ; _strlen
0xa0ef8: mov       x22, x0
0xa0efc: mov       x0, x21
0xa0f00: mov       x1, x23
0xa0f04: mov       x2, x22
0xa0f08: bl        #0xabb74 ; _strncmp
0xa0f0c: cbnz      w0, #0xa0f20
0xa0f10: ldrb      w8, [x21, x22]
0xa0f14: cbz       w8, #0xa0f54
0xa0f18: cmp       w8, #0x2e
0xa0f1c: b.eq      #0xa0f54
0xa0f20: add       x25, x25, #0x48
0xa0f24: cmp       x25, #0x908
0xa0f28: b.ne      #0xa0eec
0xa0f2c: b         #0xa0f64
0xa0f30: adrp      x8, #0xf8000
0xa0f34: ldr       x0, [x8, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0xa0f38: adrp      x2, #0xc4000
0xa0f3c: add       x2, x2, #0x901 ; 'dylv.liquidglass.refraction'
0xa0f40: bl        #0xb7ee0 ; stringWithUTF8String:
0xa0f44: mov       x29, x29
0xa0f48: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa0f4c: mov       x21, x0
0xa0f50: b         #0xa11f4
0xa0f54: cmp       x25, #0x488
0xa0f58: b.ne      #0xa0f64
0xa0f5c: mov       x21, x20
0xa0f60: b         #0xa1120
0xa0f64: mov       x0, x20
0xa0f68: bl        #0xab9b4 ; _objc_retainAutorelease
0xa0f6c: bl        #0xabd00 ; UTF8String
0xa0f70: cbz       x0, #0xa0fbc
0xa0f74: mov       x21, x0
0xa0f78: mov       w25, #8
0xa0f7c: ldr       x23, [x24, x25] ; ref 'Default'
0xa0f80: mov       x0, x23
0xa0f84: bl        #0xabb64 ; _strlen
0xa0f88: mov       x22, x0
0xa0f8c: mov       x0, x21
0xa0f90: mov       x1, x23
0xa0f94: mov       x2, x22
0xa0f98: bl        #0xabb74 ; _strncmp
0xa0f9c: cbnz      w0, #0xa0fb0
0xa0fa0: ldrb      w8, [x21, x22]
0xa0fa4: cbz       w8, #0xa1054
0xa0fa8: cmp       w8, #0x2e
0xa0fac: b.eq      #0xa1054
0xa0fb0: add       x25, x25, #0x48
0xa0fb4: cmp       x25, #0x908
0xa0fb8: b.ne      #0xa0f7c
0xa0fbc: mov       x0, x20
0xa0fc0: bl        #0xab994 ; _objc_release
0xa0fc4: mov       x0, x19
0xa0fc8: bl        #0xacf00 ; bounds
0xa0fcc: bl        #0xab1d4 ; _CGRectIsEmpty
0xa0fd0: tbnz      w0, #0, #0xa112c
0xa0fd4: mov       x0, x19
0xa0fd8: bl        #0xacf00 ; bounds
0xa0fdc: bl        #0xab184 ; _CGRectGetWidth
0xa0fe0: fmov      d8, d0
0xa0fe4: mov       x0, x19
0xa0fe8: bl        #0xacf00 ; bounds
0xa0fec: bl        #0xab114 ; _CGRectGetHeight
0xa0ff0: fcmp      d8, d0
0xa0ff4: fcsel     d9, d8, d0, mi
0xa0ff8: mov       x0, x20
0xa0ffc: bl        #0xab9b4 ; _objc_retainAutorelease
0xa1000: bl        #0xabd00 ; UTF8String
0xa1004: cbz       x0, #0xa1080
0xa1008: mov       x21, x0
0xa100c: mov       w25, #8
0xa1010: ldr       x23, [x24, x25] ; ref 'Default'
0xa1014: mov       x0, x23
0xa1018: bl        #0xabb64 ; _strlen
0xa101c: mov       x22, x0
0xa1020: mov       x0, x21
0xa1024: mov       x1, x23
0xa1028: mov       x2, x22
0xa102c: bl        #0xabb74 ; _strncmp
0xa1030: cbnz      w0, #0xa1044
0xa1034: ldrb      w8, [x21, x22]
0xa1038: cbz       w8, #0xa1068
0xa103c: cmp       w8, #0x2e
0xa1040: b.eq      #0xa1068
0xa1044: add       x25, x25, #0x48
0xa1048: cmp       x25, #0x908
0xa104c: b.ne      #0xa1010
0xa1050: b         #0xa1080
0xa1054: mov       x0, x20
0xa1058: bl        #0xab994 ; _objc_release
0xa105c: cmp       x25, #0x4d0
0xa1060: b.ne      #0xa0fc4
0xa1064: b         #0xa112c
0xa1068: cmp       x25, #0x758
0xa106c: b.ne      #0xa1080
0xa1070: adrp      x8, #0xf9000
0xa1074: ldrsw     x8, [x8, #0xa60]
0xa1078: ldr       d8, [x19, x8]
0xa107c: b         #0xa10a4
0xa1080: mov       x0, x19
0xa1084: bl        #0xb0680 ; layer
0xa1088: mov       x29, x29
0xa108c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1090: mov       x21, x0
0xa1094: bl        #0xadd40 ; cornerRadius
0xa1098: fmov      d8, d0
0xa109c: mov       x0, x21
0xa10a0: bl        #0xab994 ; _objc_release
0xa10a4: fdiv      d0, d8, d9
0xa10a8: fcmp      d9, #0.0
0xa10ac: movi      d1, #0000000000000000
0xa10b0: fcsel     d0, d0, d1, gt
0xa10b4: fmov      d2, #0.50000000
0xa10b8: fcmp      d0, d2
0xa10bc: fcsel     d0, d2, d0, gt
0xa10c0: fmaxnm    d0, d0, d1
0xa10c4: mov       x8, #0x4040000000000000
0xa10c8: fmov      d1, x8
0xa10cc: fmul      d0, d0, d1
0xa10d0: fcvtas    x8, d0
0xa10d4: adrp      x9, #0xf9000
0xa10d8: ldrsw     x9, [x9, #0xa64]
0xa10dc: ldr       x10, [x19, x9]
0xa10e0: ucvtf     d1, x10
0xa10e4: fabd      d0, d0, d1
0xa10e8: fmov      d1, #0.75000000
0xa10ec: fcmp      d0, d1
0xa10f0: csel      x11, x8, x10, pl
0xa10f4: tst       x10, #-0x8000000000000000
0xa10f8: csel      x8, x8, x11, ne
0xa10fc: str       x8, [x19, x9]
0xa1100: str       x8, [sp]
0xa1104: adrp      x2, #0xe6000
0xa1108: add       x2, x2, #0x128 ; CFSTR '.r%ld'
0xa110c: mov       x0, x20
0xa1110: bl        #0xb7d40 ; stringByAppendingFormat:
0xa1114: mov       x29, x29
0xa1118: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa111c: mov       x21, x0
0xa1120: mov       x0, x20
0xa1124: bl        #0xab994 ; _objc_release
0xa1128: mov       x20, x21
0xa112c: mov       x0, x19
0xa1130: bl        #0xb8940 ; traitCollection
0xa1134: mov       x29, x29
0xa1138: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa113c: mov       x22, x0
0xa1140: bl        #0xb8f80 ; userInterfaceStyle
0xa1144: cmp       x0, #2
0xa1148: b.ne      #0xa1168
0xa114c: adrp      x2, #0xe6000
0xa1150: add       x2, x2, #0x148 ; CFSTR '.dark'
0xa1154: mov       x0, x20
0xa1158: bl        #0xb7da0 ; stringByAppendingString:
0xa115c: mov       x29, x29
0xa1160: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1164: b         #0xa1170
0xa1168: mov       x0, x20
0xa116c: bl        #0xab9a4 ; _objc_retain
0xa1170: mov       x21, x0
0xa1174: mov       x0, x22
0xa1178: bl        #0xab994 ; _objc_release
0xa117c: adrp      x8, #0xf9000
0xa1180: ldrsw     x8, [x8, #0xa68]
0xa1184: ldrb      w8, [x19, x8]
0xa1188: cmp       w8, #1
0xa118c: b.ne      #0xa11b8
0xa1190: adrp      x2, #0xe6000
0xa1194: add       x2, x2, #0x168 ; CFSTR '.refresh'
0xa1198: mov       x0, x21
0xa119c: bl        #0xb7da0 ; stringByAppendingString:
0xa11a0: mov       x29, x29
0xa11a4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa11a8: mov       x22, x0
0xa11ac: mov       x0, x21
0xa11b0: bl        #0xab994 ; _objc_release
0xa11b4: mov       x21, x22
0xa11b8: mov       x0, x19
0xa11bc: bl        #0xb0b60 ; lg_wantsShaderRim
0xa11c0: cbz       w0, #0xa11ec
0xa11c4: adrp      x2, #0xe6000
0xa11c8: add       x2, x2, #0x188 ; CFSTR '.s27'
0xa11cc: mov       x0, x21
0xa11d0: bl        #0xb7da0 ; stringByAppendingString:
0xa11d4: mov       x29, x29
0xa11d8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa11dc: mov       x19, x0
0xa11e0: mov       x0, x21
0xa11e4: bl        #0xab994 ; _objc_release
0xa11e8: mov       x21, x19
0xa11ec: mov       x0, x20
0xa11f0: bl        #0xab994 ; _objc_release
0xa11f4: mov       x0, x21
0xa11f8: ldp       x29, x30, [sp, #0x60]
0xa11fc: ldp       x20, x19, [sp, #0x50]
0xa1200: ldp       x22, x21, [sp, #0x40]
0xa1204: ldp       x24, x23, [sp, #0x30]
0xa1208: ldp       x26, x25, [sp, #0x20]
0xa120c: ldp       d9, d8, [sp, #0x10]
0xa1210: add       sp, sp, #0x70
0xa1214: autibsp   
0xa1218: eor       x16, x30, x30, lsl #1
0xa121c: tbz       x16, #0x3e, #0xa1224
0xa1220: brk       #0xc471
0xa1224: b         #0xab884 ; _objc_autoreleaseReturnValue

// methods lgBackdropLayer entry=0xa1234
0xa1234: adrp      x8, #0xf9000
0xa1238: ldrsw     x8, [x8, #0xa6c]
0xa123c: ldr       x0, [x0, x8]
0xa1240: b         #0xab9c4 ; _objc_retainAutoreleaseReturnValue

// methods initWithFrame: entry=0xa1244
0xa1244: mov       x2, #0
0xa1248: mov       x3, #0
0xa124c: b         #0xafba0 ; initWithFrame:groupName:filterType:

// methods initWithFrame:groupName: entry=0xa1250
0xa1250: mov       x3, #0
0xa1254: b         #0xafba0 ; initWithFrame:groupName:filterType:

// methods initWithFrame:groupName:filterType: entry=0xa1258
0xa1258: pacibsp   
0xa125c: sub       sp, sp, #0x90
0xa1260: stp       d11, d10, [sp, #0x30]
0xa1264: stp       d9, d8, [sp, #0x40]
0xa1268: stp       x24, x23, [sp, #0x50]
0xa126c: stp       x22, x21, [sp, #0x60]
0xa1270: stp       x20, x19, [sp, #0x70]
0xa1274: stp       x29, x30, [sp, #0x80]
0xa1278: add       x29, sp, #0x80
0xa127c: mov       x20, x3
0xa1280: fmov      d8, d3
0xa1284: fmov      d9, d2
0xa1288: fmov      d10, d1
0xa128c: fmov      d11, d0
0xa1290: mov       x21, x0
0xa1294: mov       x0, x2
0xa1298: bl        #0xab9a4 ; _objc_retain
0xa129c: mov       x19, x0
0xa12a0: mov       x0, x20
0xa12a4: bl        #0xab9a4 ; _objc_retain
0xa12a8: mov       x20, x0
0xa12ac: adrp      x8, #0xf9000
0xa12b0: ldr       x8, [x8, #0x270] ; class LGLiveBackdropView
0xa12b4: stp       x21, x8, [sp, #0x20]
0xa12b8: adrp      x8, #0xf6000
0xa12bc: ldr       x1, [x8, #0x350] ; ref 'initWithFrame:'
0xa12c0: add       x0, sp, #0x20
0xa12c4: fmov      d0, d11
0xa12c8: fmov      d1, d10
0xa12cc: fmov      d2, d9
0xa12d0: fmov      d3, d8
0xa12d4: bl        #0xab944 ; _objc_msgSendSuper2
0xa12d8: mov       x21, x0
0xa12dc: cbz       x0, #0xa16bc
0xa12e0: adrp      x8, #0xf9000
0xa12e4: ldrsw     x8, [x8, #0xa64]
0xa12e8: mov       x9, #-1
0xa12ec: str       x9, [x21, x8]
0xa12f0: adrp      x8, #0xf9000
0xa12f4: ldrsw     x8, [x8, #0xa70]
0xa12f8: mov       x9, #-0x4010000000000000
0xa12fc: str       x9, [x21, x8]
0xa1300: adrp      x8, #0xf9000
0xa1304: ldrsw     x8, [x8, #0xa74]
0xa1308: add       x8, x21, x8
0xa130c: adrp      x9, #0xdc000
0xa1310: ldr       x9, [x9, #0x910] ; ('sym', '_CGRectNull')
0xa1314: ldp       q1, q0, [x9]
0xa1318: stp       q1, q0, [x8]
0xa131c: mov       x0, x20
0xa1320: bl        #0xadd00 ; copy
0xa1324: adrp      x8, #0xf9000
0xa1328: ldrsw     x9, [x8, #0xa5c]
0xa132c: ldr       x8, [x21, x9]
0xa1330: str       x0, [x21, x9]
0xa1334: mov       x0, x8
0xa1338: bl        #0xab994 ; _objc_release
0xa133c: adrp      x8, #0xfc000
0xa1340: add       x8, x8, #0x600
0xa1344: mov       w9, #1
0xa1348: ldaddal   w9, w8, [x8]
0xa134c: add       w8, w8, #1
0xa1350: adrp      x9, #0xf9000
0xa1354: ldrsw     x23, [x9, #0xa78]
0xa1358: str       w8, [x21, x23]
0xa135c: adrp      x8, #0xfc000
0xa1360: ldr       x8, [x8, #0x608]
0xa1364: cmn       x8, #1
0xa1368: b.ne      #0xa16f8
0xa136c: adrp      x8, #0xf8000
0xa1370: ldr       x22, [x8, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0xa1374: bl        #0xab714 ; _getpid
0xa1378: adrp      x8, #0xfc000
0xa137c: ldr       w9, [x21, x23]
0xa1380: ldr       w8, [x8, #0x604]
0xa1384: stp       x8, x9, [sp, #8]
0xa1388: str       x0, [sp]
0xa138c: adrp      x2, #0xe6000
0xa1390: add       x2, x2, #0x1a8 ; CFSTR 'dylv.liquidglass.p%d.%08x.g%u'
0xa1394: mov       x0, x22
0xa1398: bl        #0xb7ea0 ; stringWithFormat:
0xa139c: mov       x29, x29
0xa13a0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa13a4: adrp      x8, #0xf9000
0xa13a8: ldrsw     x23, [x8, #0xa7c]
0xa13ac: ldr       x8, [x21, x23]
0xa13b0: str       x0, [x21, x23]
0xa13b4: mov       x0, x8
0xa13b8: bl        #0xab994 ; _objc_release
0xa13bc: mov       x0, x19
0xa13c0: bl        #0xb0800 ; length
0xa13c4: mov       x22, x0
0xa13c8: cbz       x0, #0xa13dc
0xa13cc: mov       x0, x19
0xa13d0: bl        #0xadd00 ; copy
0xa13d4: mov       x23, x0
0xa13d8: b         #0xa13e0
0xa13dc: ldr       x23, [x21, x23]
0xa13e0: adrp      x8, #0xf9000
0xa13e4: ldrsw     x8, [x8, #0xa80]
0xa13e8: add       x0, x21, x8
0xa13ec: mov       x1, x23
0xa13f0: bl        #0xaba14 ; _objc_storeStrong
0xa13f4: cbz       x22, #0xa1400
0xa13f8: mov       x0, x23
0xa13fc: bl        #0xab994 ; _objc_release
0xa1400: mov       x0, x21
0xa1404: mov       w2, #0
0xa1408: bl        #0xb7120 ; setUserInteractionEnabled:
0xa140c: adrp      x8, #0xf8000
0xa1410: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa1414: bl        #0xad2e0 ; clearColor
0xa1418: mov       x29, x29
0xa141c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1420: mov       x22, x0
0xa1424: mov       x0, x21
0xa1428: mov       x2, x22
0xa142c: bl        #0xb34e0 ; setBackgroundColor:
0xa1430: mov       x0, x22
0xa1434: bl        #0xab994 ; _objc_release
0xa1438: mov       x0, x21
0xa143c: mov       w2, #0
0xa1440: bl        #0xb5780 ; setOpaque:
0xa1444: fmov      d0, #1.00000000
0xa1448: mov       x0, x21
0xa144c: bl        #0xb32e0 ; setAlpha:
0xa1450: adrp      x0, #0xe1000
0xa1454: add       x0, x0, #0xc8 ; CFSTR 'CABackdropLayer'
0xa1458: bl        #0xab314 ; _NSClassFromString
0xa145c: mov       x22, x0
0xa1460: cbnz      x0, #0xa1474
0xa1464: adrp      x8, #0xf8000
0xa1468: ldr       x0, [x8, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0xa146c: bl        #0xab954 ; _objc_opt_class
0xa1470: mov       x22, x0
0xa1474: mov       x0, x21
0xa1478: bl        #0xb0680 ; layer
0xa147c: mov       x29, x29
0xa1480: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1484: mov       x23, x0
0xa1488: mov       x1, x22
0xa148c: bl        #0xab964 ; _objc_opt_isKindOfClass
0xa1490: tbz       w0, #0, #0xa14d8
0xa1494: adrp      x8, #0xf8000
0xa1498: ldr       x0, [x8, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0xa149c: bl        #0xab954 ; _objc_opt_class
0xa14a0: mov       x24, x0
0xa14a4: mov       x0, x23
0xa14a8: bl        #0xab994 ; _objc_release
0xa14ac: cmp       x22, x24
0xa14b0: b.eq      #0xa14e0
0xa14b4: mov       x0, x21
0xa14b8: bl        #0xb0680 ; layer
0xa14bc: mov       x29, x29
0xa14c0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa14c4: adrp      x8, #0xf9000
0xa14c8: ldrsw     x8, [x8, #0xa6c]
0xa14cc: ldr       x22, [x21, x8]
0xa14d0: str       x0, [x21, x8]
0xa14d4: b         #0xa1534
0xa14d8: mov       x0, x23
0xa14dc: bl        #0xab994 ; _objc_release
0xa14e0: mov       x0, x22
0xa14e4: bl        #0xb0680 ; layer
0xa14e8: mov       x29, x29
0xa14ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa14f0: adrp      x8, #0xf9000
0xa14f4: ldrsw     x23, [x8, #0xa6c]
0xa14f8: ldr       x8, [x21, x23]
0xa14fc: str       x0, [x21, x23]
0xa1500: mov       x0, x8
0xa1504: bl        #0xab994 ; _objc_release
0xa1508: mov       x0, x21
0xa150c: bl        #0xacf00 ; bounds
0xa1510: ldr       x0, [x21, x23]
0xa1514: bl        #0xb4580 ; setFrame:
0xa1518: mov       x0, x21
0xa151c: bl        #0xb0680 ; layer
0xa1520: mov       x29, x29
0xa1524: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1528: mov       x22, x0
0xa152c: ldr       x2, [x21, x23]
0xa1530: bl        #0xac260 ; addSublayer:
0xa1534: mov       x0, x22
0xa1538: bl        #0xab994 ; _objc_release
0xa153c: mov       x0, x21
0xa1540: mov       w2, #0x12
0xa1544: bl        #0xb3440 ; setAutoresizingMask:
0xa1548: adrp      x22, #0xfc000
0xa154c: ldr       x8, [x22, #0x5f8]
0xa1550: cbnz      x8, #0xa1578
0xa1554: adrp      x8, #0xf8000
0xa1558: ldr       x0, [x8, #0xcd0] ; ('sym', '_OBJC_CLASS_$_NSHashTable')
0xa155c: bl        #0xb9320 ; weakObjectsHashTable
0xa1560: mov       x29, x29
0xa1564: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1568: ldr       x8, [x22, #0x5f8]
0xa156c: str       x0, [x22, #0x5f8]
0xa1570: mov       x0, x8
0xa1574: bl        #0xab994 ; _objc_release
0xa1578: adrp      x8, #0xfc000
0xa157c: ldrb      w9, [x8, #0x640]
0xa1580: tbnz      w9, #0, #0xa15e4
0xa1584: mov       w9, #1
0xa1588: strb      w9, [x8, #0x640]
0xa158c: bl        #0xaad74 ; _CFNotificationCenterGetDarwinNotifyCenter
0xa1590: adrp      x3, #0xe6000
0xa1594: add       x3, x3, #0x328 ; CFSTR 'dylv.liquidglass/ParametersReloaded'
0xa1598: adrp      x16, #0xa6000
0xa159c: add       x16, x16, #0xff0
0xa15a0: paciza    x16
0xa15a4: mov       x2, x16
0xa15a8: mov       x1, #0
0xa15ac: mov       x4, #0
0xa15b0: mov       w5, #4
0xa15b4: bl        #0xaad64 ; _CFNotificationCenterAddObserver
0xa15b8: bl        #0xaad74 ; _CFNotificationCenterGetDarwinNotifyCenter
0xa15bc: adrp      x3, #0xe6000
0xa15c0: add       x3, x3, #0x348 ; CFSTR 'dylv.liquidglass/SpecularTypeChanged'
0xa15c4: adrp      x16, #0xa7000
0xa15c8: add       x16, x16, #4
0xa15cc: paciza    x16
0xa15d0: mov       x2, x16
0xa15d4: mov       x1, #0
0xa15d8: mov       x4, #0
0xa15dc: mov       w5, #4
0xa15e0: bl        #0xaad64 ; _CFNotificationCenterAddObserver
0xa15e4: ldr       x0, [x22, #0x5f8]
0xa15e8: mov       x2, x21
0xa15ec: bl        #0xac1c0 ; addObject:
0xa15f0: adrp      x23, #0xfc000
0xa15f4: ldrb      w8, [x23, #0x642]
0xa15f8: adrp      x22, #0xfc000
0xa15fc: tbnz      w8, #0, #0xa16a0
0xa1600: bl        #0xa75f0
0xa1604: cbz       w0, #0xa16a0
0xa1608: bl        #0xa0e24
0xa160c: tbnz      w0, #0, #0xa16a0
0xa1610: ldr       x8, [x22, #0x610]
0xa1614: cbnz      x8, #0xa163c
0xa1618: adrp      x8, #0xf8000
0xa161c: ldr       x0, [x8, #0xcd0] ; ('sym', '_OBJC_CLASS_$_NSHashTable')
0xa1620: bl        #0xb9320 ; weakObjectsHashTable
0xa1624: mov       x29, x29
0xa1628: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa162c: ldr       x8, [x22, #0x610]
0xa1630: str       x0, [x22, #0x610]
0xa1634: mov       x0, x8
0xa1638: bl        #0xab994 ; _objc_release
0xa163c: adrp      x24, #0xfc000
0xa1640: ldr       x8, [x24, #0x618]
0xa1644: cbnz      x8, #0xa1664
0xa1648: adrp      x8, #0xf9000
0xa164c: ldr       x0, [x8, #0x160] ; ('sym', '_OBJC_CLASS_$_CMMotionManager')
0xa1650: bl        #0xab974 ; _objc_opt_new
0xa1654: ldr       x8, [x24, #0x618]
0xa1658: str       x0, [x24, #0x618]
0xa165c: mov       x0, x8
0xa1660: bl        #0xab994 ; _objc_release
0xa1664: mov       w8, #1
0xa1668: strb      w8, [x23, #0x642]
0xa166c: bl        #0xaad74 ; _CFNotificationCenterGetDarwinNotifyCenter
0xa1670: adrp      x3, #0xe0000
0xa1674: add       x3, x3, #0x5c8 ; CFSTR 'dylv.liquidassprefs/Reload'
0xa1678: adrp      x16, #0xa7000
0xa167c: add       x16, x16, #0x7a8
0xa1680: paciza    x16
0xa1684: mov       x2, x16
0xa1688: mov       x1, #0
0xa168c: mov       x4, #0
0xa1690: mov       w5, #4
0xa1694: bl        #0xaad64 ; _CFNotificationCenterAddObserver
0xa1698: bl        #0xa7278
0xa169c: bl        #0xa73bc
0xa16a0: ldr       x0, [x22, #0x610]
0xa16a4: mov       x2, x21
0xa16a8: bl        #0xac1c0 ; addObject:
0xa16ac: mov       x0, x21
0xa16b0: bl        #0xac760 ; applyFilters
0xa16b4: mov       x0, x21
0xa16b8: bl        #0xab9a4 ; _objc_retain
0xa16bc: mov       x0, x20
0xa16c0: bl        #0xab994 ; _objc_release
0xa16c4: mov       x0, x19
0xa16c8: bl        #0xab994 ; _objc_release
0xa16cc: mov       x0, x21
0xa16d0: bl        #0xab994 ; _objc_release
0xa16d4: mov       x0, x21
0xa16d8: ldp       x29, x30, [sp, #0x80]
0xa16dc: ldp       x20, x19, [sp, #0x70]
0xa16e0: ldp       x22, x21, [sp, #0x60]
0xa16e4: ldp       x24, x23, [sp, #0x50]
0xa16e8: ldp       d9, d8, [sp, #0x40]
0xa16ec: ldp       d11, d10, [sp, #0x30]
0xa16f0: add       sp, sp, #0x90
0xa16f4: retab     
0xa16f8: bl        #0xaab20
0xa16fc: b         #0xa136c

// methods dealloc entry=0xa1720
0xa1720: pacibsp   
0xa1724: sub       sp, sp, #0x30
0xa1728: stp       x20, x19, [sp, #0x10]
0xa172c: stp       x29, x30, [sp, #0x20]
0xa1730: add       x29, sp, #0x20
0xa1734: mov       x19, x0
0xa1738: adrp      x8, #0xfc000
0xa173c: ldr       x0, [x8, #0x5f8]
0xa1740: mov       x2, x19
0xa1744: bl        #0xb2860 ; removeObject:
0xa1748: adrp      x8, #0xfc000
0xa174c: ldr       x0, [x8, #0x610]
0xa1750: mov       x2, x19
0xa1754: bl        #0xb2860 ; removeObject:
0xa1758: adrp      x8, #0xf9000
0xa175c: ldr       x8, [x8, #0x270] ; class LGLiveBackdropView
0xa1760: stp       x19, x8, [sp]
0xa1764: adrp      x8, #0xf5000
0xa1768: ldr       x1, [x8, #0xf0] ; ref 'dealloc'
0xa176c: mov       x0, sp
0xa1770: bl        #0xab944 ; _objc_msgSendSuper2
0xa1774: ldp       x29, x30, [sp, #0x20]
0xa1778: ldp       x20, x19, [sp, #0x10]
0xa177c: add       sp, sp, #0x30
0xa1780: retab     

// methods didMoveToWindow entry=0xa1784
0xa1784: pacibsp   
0xa1788: sub       sp, sp, #0x30
0xa178c: stp       x20, x19, [sp, #0x10]
0xa1790: stp       x29, x30, [sp, #0x20]
0xa1794: add       x29, sp, #0x20
0xa1798: mov       x19, x0
0xa179c: adrp      x8, #0xf9000
0xa17a0: ldr       x8, [x8, #0x270] ; class LGLiveBackdropView
0xa17a4: stp       x0, x8, [sp]
0xa17a8: adrp      x8, #0xf4000
0xa17ac: ldr       x1, [x8, #0xe08] ; ref 'didMoveToWindow'
0xa17b0: mov       x0, sp
0xa17b4: bl        #0xab944 ; _objc_msgSendSuper2
0xa17b8: mov       x0, x19
0xa17bc: bl        #0xac760 ; applyFilters
0xa17c0: ldp       x29, x30, [sp, #0x20]
0xa17c4: ldp       x20, x19, [sp, #0x10]
0xa17c8: add       sp, sp, #0x30
0xa17cc: retab     

// methods traitCollectionDidChange: entry=0xa17d0
0xa17d0: pacibsp   
0xa17d4: sub       sp, sp, #0x40
0xa17d8: stp       x22, x21, [sp, #0x10]
0xa17dc: stp       x20, x19, [sp, #0x20]
0xa17e0: stp       x29, x30, [sp, #0x30]
0xa17e4: add       x29, sp, #0x30
0xa17e8: mov       x19, x0
0xa17ec: adrp      x8, #0xf9000
0xa17f0: ldr       x8, [x8, #0x270] ; class LGLiveBackdropView
0xa17f4: stp       x0, x8, [sp]
0xa17f8: adrp      x8, #0xf4000
0xa17fc: ldr       x20, [x8, #0xf80] ; ref 'traitCollectionDidChange:'
0xa1800: mov       x0, x2
0xa1804: bl        #0xab9a4 ; _objc_retain
0xa1808: mov       x21, x0
0xa180c: mov       x0, sp
0xa1810: mov       x1, x20
0xa1814: mov       x2, x21
0xa1818: bl        #0xab944 ; _objc_msgSendSuper2
0xa181c: mov       x0, x21
0xa1820: bl        #0xb8f80 ; userInterfaceStyle
0xa1824: mov       x20, x0
0xa1828: mov       x0, x21
0xa182c: bl        #0xab994 ; _objc_release
0xa1830: mov       x0, x19
0xa1834: bl        #0xb8940 ; traitCollection
0xa1838: mov       x29, x29
0xa183c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1840: mov       x21, x0
0xa1844: bl        #0xb8f80 ; userInterfaceStyle
0xa1848: mov       x22, x0
0xa184c: mov       x0, x21
0xa1850: bl        #0xab994 ; _objc_release
0xa1854: cmp       x20, x22
0xa1858: b.eq      #0xa1878
0xa185c: adrp      x8, #0xf9000
0xa1860: ldrsw     x8, [x8, #0xa84]
0xa1864: strb      wzr, [x19, x8]
0xa1868: mov       x0, x19
0xa186c: bl        #0xac760 ; applyFilters
0xa1870: mov       x0, x19
0xa1874: bl        #0xb8e40 ; updateSpecular
0xa1878: ldp       x29, x30, [sp, #0x30]
0xa187c: ldp       x20, x19, [sp, #0x20]
0xa1880: ldp       x22, x21, [sp, #0x10]
0xa1884: add       sp, sp, #0x40
0xa1888: retab     

// methods lgSpecularEnabledOverride entry=0xa188c
0xa188c: adrp      x8, #0xfb000
0xa1890: ldr       x1, [x8, #0x2d8]
0xa1894: b         #0xab8f4 ; _objc_getAssociatedObject

// methods setLgSpecularEnabledOverride: entry=0xa1898
0xa1898: pacibsp   
0xa189c: stp       x24, x23, [sp, #-0x40]!
0xa18a0: stp       x22, x21, [sp, #0x10]
0xa18a4: stp       x20, x19, [sp, #0x20]
0xa18a8: stp       x29, x30, [sp, #0x30]
0xa18ac: add       x29, sp, #0x30
0xa18b0: mov       x20, x0
0xa18b4: mov       x0, x2
0xa18b8: bl        #0xab9a4 ; _objc_retain
0xa18bc: mov       x19, x0
0xa18c0: mov       x0, x20
0xa18c4: bl        #0xb0a20 ; lgSpecularEnabledOverride
0xa18c8: mov       x29, x29
0xa18cc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa18d0: mov       x21, x0
0xa18d4: cmp       x0, x19
0xa18d8: b.eq      #0xa1924
0xa18dc: mov       x0, x21
0xa18e0: mov       x2, x19
0xa18e4: bl        #0xb01a0 ; isEqualToNumber:
0xa18e8: tbnz      w0, #0, #0xa1924
0xa18ec: adrp      x8, #0xfb000
0xa18f0: ldr       x22, [x8, #0x2d8]
0xa18f4: mov       x0, x19
0xa18f8: bl        #0xadd00 ; copy
0xa18fc: mov       x23, x0
0xa1900: mov       x0, x20
0xa1904: mov       x1, x22
0xa1908: mov       x2, x23
0xa190c: mov       w3, #1
0xa1910: bl        #0xab9f4 ; _objc_setAssociatedObject
0xa1914: mov       x0, x23
0xa1918: bl        #0xab994 ; _objc_release
0xa191c: mov       x0, x20
0xa1920: bl        #0xb8e40 ; updateSpecular
0xa1924: mov       x0, x21
0xa1928: bl        #0xab994 ; _objc_release
0xa192c: mov       x0, x19
0xa1930: ldp       x29, x30, [sp, #0x30]
0xa1934: ldp       x20, x19, [sp, #0x20]
0xa1938: ldp       x22, x21, [sp, #0x10]
0xa193c: ldp       x24, x23, [sp], #0x40
0xa1940: autibsp   
0xa1944: eor       x16, x30, x30, lsl #1
0xa1948: tbz       x16, #0x3e, #0xa1950
0xa194c: brk       #0xc471
0xa1950: b         #0xab994 ; _objc_release

// methods setLgSpecularOpacityOverride: entry=0xa1954
0xa1954: pacibsp   
0xa1958: stp       x22, x21, [sp, #-0x30]!
0xa195c: stp       x20, x19, [sp, #0x10]
0xa1960: stp       x29, x30, [sp, #0x20]
0xa1964: add       x29, sp, #0x20
0xa1968: mov       x20, x0
0xa196c: mov       x0, x2
0xa1970: bl        #0xab9a4 ; _objc_retain
0xa1974: mov       x19, x0
0xa1978: mov       x0, x20
0xa197c: bl        #0xb0a40 ; lgSpecularOpacityOverride
0xa1980: mov       x29, x29
0xa1984: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1988: mov       x21, x0
0xa198c: cmp       x0, x19
0xa1990: b.eq      #0xa19d4
0xa1994: mov       x0, x21
0xa1998: mov       x2, x19
0xa199c: bl        #0xb01a0 ; isEqualToNumber:
0xa19a0: tbnz      w0, #0, #0xa19d4
0xa19a4: adrp      x8, #0xf6000
0xa19a8: ldr       x1, [x8, #0x710] ; ref 'lgSpecularOpacityOverride'
0xa19ac: mov       x0, x20
0xa19b0: mov       x2, x19
0xa19b4: mov       w3, #3
0xa19b8: bl        #0xab9f4 ; _objc_setAssociatedObject
0xa19bc: adrp      x8, #0xf9000
0xa19c0: ldrsw     x8, [x8, #0xa70]
0xa19c4: mov       x9, #-0x4010000000000000
0xa19c8: str       x9, [x20, x8]
0xa19cc: mov       x0, x20
0xa19d0: bl        #0xb8e40 ; updateSpecular
0xa19d4: mov       x0, x21
0xa19d8: bl        #0xab994 ; _objc_release
0xa19dc: mov       x0, x19
0xa19e0: ldp       x29, x30, [sp, #0x20]
0xa19e4: ldp       x20, x19, [sp, #0x10]
0xa19e8: ldp       x22, x21, [sp], #0x30
0xa19ec: autibsp   
0xa19f0: eor       x16, x30, x30, lsl #1
0xa19f4: tbz       x16, #0x3e, #0xa19fc
0xa19f8: brk       #0xc471
0xa19fc: b         #0xab994 ; _objc_release

// methods lgSpecularOpacityOverride entry=0xa1a00
0xa1a00: b         #0xab8f4 ; _objc_getAssociatedObject

// methods setLgNativeBlurRadiusOverride: entry=0xa1a04
0xa1a04: pacibsp   
0xa1a08: stp       x22, x21, [sp, #-0x30]!
0xa1a0c: stp       x20, x19, [sp, #0x10]
0xa1a10: stp       x29, x30, [sp, #0x20]
0xa1a14: add       x29, sp, #0x20
0xa1a18: mov       x20, x0
0xa1a1c: mov       x0, x2
0xa1a20: bl        #0xab9a4 ; _objc_retain
0xa1a24: mov       x19, x0
0xa1a28: mov       x0, x20
0xa1a2c: bl        #0xb0980 ; lgNativeBlurRadiusOverride
0xa1a30: mov       x29, x29
0xa1a34: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1a38: mov       x21, x0
0xa1a3c: cmp       x0, x19
0xa1a40: b.eq      #0xa1a74
0xa1a44: mov       x0, x21
0xa1a48: mov       x2, x19
0xa1a4c: bl        #0xb01a0 ; isEqualToNumber:
0xa1a50: tbnz      w0, #0, #0xa1a74
0xa1a54: adrp      x8, #0xf6000
0xa1a58: ldr       x1, [x8, #0x6e0] ; ref 'lgNativeBlurRadiusOverride'
0xa1a5c: mov       x0, x20
0xa1a60: mov       x2, x19
0xa1a64: mov       w3, #3
0xa1a68: bl        #0xab9f4 ; _objc_setAssociatedObject
0xa1a6c: mov       x0, x20
0xa1a70: bl        #0xac760 ; applyFilters
0xa1a74: mov       x0, x21
0xa1a78: bl        #0xab994 ; _objc_release
0xa1a7c: mov       x0, x19
0xa1a80: ldp       x29, x30, [sp, #0x20]
0xa1a84: ldp       x20, x19, [sp, #0x10]
0xa1a88: ldp       x22, x21, [sp], #0x30
0xa1a8c: autibsp   
0xa1a90: eor       x16, x30, x30, lsl #1
0xa1a94: tbz       x16, #0x3e, #0xa1a9c
0xa1a98: brk       #0xc471
0xa1a9c: b         #0xab994 ; _objc_release

// methods lgNativeBlurRadiusOverride entry=0xa1aa0
0xa1aa0: b         #0xab8f4 ; _objc_getAssociatedObject

// methods layoutSubviews entry=0xa1aa4
0xa1aa4: pacibsp   
0xa1aa8: sub       sp, sp, #0x60
0xa1aac: stp       x26, x25, [sp, #0x10]
0xa1ab0: stp       x24, x23, [sp, #0x20]
0xa1ab4: stp       x22, x21, [sp, #0x30]
0xa1ab8: stp       x20, x19, [sp, #0x40]
0xa1abc: stp       x29, x30, [sp, #0x50]
0xa1ac0: add       x29, sp, #0x50
0xa1ac4: mov       x19, x0
0xa1ac8: adrp      x8, #0xf9000
0xa1acc: ldr       x8, [x8, #0x270] ; class LGLiveBackdropView
0xa1ad0: stp       x0, x8, [sp]
0xa1ad4: adrp      x8, #0xf4000
0xa1ad8: ldr       x1, [x8, #0xda8] ; ref 'layoutSubviews'
0xa1adc: mov       x0, sp
0xa1ae0: bl        #0xab944 ; _objc_msgSendSuper2
0xa1ae4: adrp      x8, #0xf9000
0xa1ae8: ldrsw     x20, [x8, #0xa88]
0xa1aec: ldrb      w8, [x19, x20]
0xa1af0: adrp      x23, #0xf9000
0xa1af4: adrp      x24, #0xf9000
0xa1af8: adrp      x22, #0xf9000
0xa1afc: adrp      x21, #0xf9000
0xa1b00: tbz       w8, #0, #0xa1b78
0xa1b04: mov       x0, x19
0xa1b08: bl        #0xacf00 ; bounds
0xa1b0c: adrp      x8, #0xf9000
0xa1b10: ldrsw     x25, [x8, #0xa8c] ; ref '__auth_stubs'
0xa1b14: add       x8, x19, x25
0xa1b18: ldp       d4, d5, [x8]
0xa1b1c: ldp       d6, d7, [x8, #0x10]
0xa1b20: bl        #0xab104 ; _CGRectEqualToRect
0xa1b24: cbz       w0, #0xa1b88
0xa1b28: ldrsw     x8, [x23, #0xa74]
0xa1b2c: add       x8, x19, x8
0xa1b30: ldrsw     x9, [x24, #0xa90]
0xa1b34: add       x9, x19, x9
0xa1b38: ldp       d0, d1, [x8]
0xa1b3c: ldp       d2, d3, [x8, #0x10]
0xa1b40: ldp       d4, d5, [x9]
0xa1b44: ldp       d6, d7, [x9, #0x10]
0xa1b48: bl        #0xab104 ; _CGRectEqualToRect
0xa1b4c: cbz       w0, #0xa1b88
0xa1b50: ldrsw     x8, [x22, #0xa60]
0xa1b54: ldr       d0, [x19, x8]
0xa1b58: ldrsw     x8, [x21, #0xa94]
0xa1b5c: ldr       d1, [x19, x8]
0xa1b60: fabd      d0, d0, d1
0xa1b64: adrp      x8, #0xc5000
0xa1b68: ldr       d1, [x8, #0x980]
0xa1b6c: fcmp      d0, d1
0xa1b70: cset      w26, mi
0xa1b74: b         #0xa1b8c
0xa1b78: mov       w26, #0
0xa1b7c: adrp      x8, #0xf9000
0xa1b80: ldrsw     x25, [x8, #0xa8c] ; ref '__auth_stubs'
0xa1b84: b         #0xa1b8c
0xa1b88: mov       w26, #0
0xa1b8c: add       x25, x19, x25
0xa1b90: mov       x0, x19
0xa1b94: bl        #0xacf00 ; bounds
0xa1b98: stp       d0, d1, [x25]
0xa1b9c: stp       d2, d3, [x25, #0x10]
0xa1ba0: ldrsw     x8, [x24, #0xa90]
0xa1ba4: add       x8, x19, x8
0xa1ba8: ldrsw     x9, [x23, #0xa74]
0xa1bac: add       x9, x19, x9
0xa1bb0: ldp       q1, q0, [x9]
0xa1bb4: stp       q1, q0, [x8]
0xa1bb8: ldrsw     x8, [x22, #0xa60]
0xa1bbc: ldr       d0, [x19, x8]
0xa1bc0: ldrsw     x8, [x21, #0xa94]
0xa1bc4: str       d0, [x19, x8]
0xa1bc8: mov       w8, #1
0xa1bcc: strb      w8, [x19, x20]
0xa1bd0: tbnz      w26, #0, #0xa1be4
0xa1bd4: mov       x0, x19
0xa1bd8: bl        #0xac760 ; applyFilters
0xa1bdc: mov       x0, x19
0xa1be0: bl        #0xb8e40 ; updateSpecular
0xa1be4: ldp       x29, x30, [sp, #0x50]
0xa1be8: ldp       x20, x19, [sp, #0x40]
0xa1bec: ldp       x22, x21, [sp, #0x30]
0xa1bf0: ldp       x24, x23, [sp, #0x20]
0xa1bf4: ldp       x26, x25, [sp, #0x10]
0xa1bf8: add       sp, sp, #0x60
0xa1bfc: retab     

// methods updateNativeBlurOverlayWithRadius: entry=0xa1c00
0xa1c00: pacibsp   
0xa1c04: stp       d9, d8, [sp, #-0x70]!
0xa1c08: stp       x28, x27, [sp, #0x10]
0xa1c0c: stp       x26, x25, [sp, #0x20]
0xa1c10: stp       x24, x23, [sp, #0x30]
0xa1c14: stp       x22, x21, [sp, #0x40]
0xa1c18: stp       x20, x19, [sp, #0x50]
0xa1c1c: stp       x29, x30, [sp, #0x60]
0xa1c20: add       x29, sp, #0x60
0xa1c24: fmov      d8, d0
0xa1c28: mov       x19, x0
0xa1c2c: adrp      x8, #0xf9000
0xa1c30: ldrsw     x23, [x8, #0xa6c]
0xa1c34: ldr       x21, [x0, x23]
0xa1c38: bl        #0xb0680 ; layer
0xa1c3c: mov       x29, x29
0xa1c40: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1c44: mov       x20, x0
0xa1c48: bl        #0xab994 ; _objc_release
0xa1c4c: cmp       x21, x20
0xa1c50: movi      d0, #0000000000000000
0xa1c54: fcsel     d8, d0, d8, eq
0xa1c58: adrp      x8, #0xf9000
0xa1c5c: ldrsw     x24, [x8, #0xa98] ; ref '__TEXT'
0xa1c60: ldr       x0, [x19, x24]
0xa1c64: fcmp      d8, #0.0
0xa1c68: b.ls      #0xa1fbc
0xa1c6c: cbnz      x0, #0xa1cec
0xa1c70: adrp      x0, #0xe6000
0xa1c74: add       x0, x0, #0x1c8 ; CFSTR 'LGBlurView'
0xa1c78: bl        #0xab314 ; _NSClassFromString
0xa1c7c: cbz       x0, #0xa1fd8
0xa1c80: bl        #0xab834 ; _objc_alloc
0xa1c84: mov       x20, x0
0xa1c88: adrp      x0, #0xe6000
0xa1c8c: add       x0, x0, #0x1e8 ; CFSTR 'initWithFrame:blurRadius:'
0xa1c90: bl        #0xab344 ; _NSSelectorFromString
0xa1c94: mov       x21, x0
0xa1c98: mov       x0, x19
0xa1c9c: bl        #0xacf00 ; bounds
0xa1ca0: mov       x0, x20
0xa1ca4: mov       x1, x21
0xa1ca8: fmov      d4, d8
0xa1cac: bl        #0xab934 ; _objc_msgSend
0xa1cb0: mov       x29, x29
0xa1cb4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1cb8: ldr       x8, [x19, x24]
0xa1cbc: str       x0, [x19, x24]
0xa1cc0: mov       x0, x8
0xa1cc4: bl        #0xab994 ; _objc_release
0xa1cc8: mov       x0, x20
0xa1ccc: bl        #0xab994 ; _objc_release
0xa1cd0: ldr       x0, [x19, x24]
0xa1cd4: mov       w2, #0
0xa1cd8: bl        #0xb7120 ; setUserInteractionEnabled:
0xa1cdc: ldr       x2, [x19, x24]
0xa1ce0: mov       x0, x19
0xa1ce4: mov       x3, #0
0xa1ce8: bl        #0xafe40 ; insertSubview:atIndex:
0xa1cec: adrp      x25, #0xf8000
0xa1cf0: ldr       x0, [x25, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa1cf4: bl        #0xacd00 ; begin
0xa1cf8: ldr       x0, [x25, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa1cfc: mov       w2, #1
0xa1d00: bl        #0xb4080 ; setDisableActions:
0xa1d04: adrp      x8, #0xf9000
0xa1d08: ldrsw     x8, [x8, #0xa5c]
0xa1d0c: ldr       x0, [x19, x8]
0xa1d10: bl        #0xabd00 ; UTF8String
0xa1d14: cbz       x0, #0xa1d6c
0xa1d18: mov       x20, x0
0xa1d1c: mov       w26, #8
0xa1d20: adrp      x27, #0xde000
0xa1d24: add       x27, x27, #0xdf0
0xa1d28: ldr       x22, [x27, x26] ; ref 'Default'
0xa1d2c: mov       x0, x22
0xa1d30: bl        #0xabb64 ; _strlen
0xa1d34: mov       x21, x0
0xa1d38: mov       x0, x20
0xa1d3c: mov       x1, x22
0xa1d40: mov       x2, x21
0xa1d44: bl        #0xabb74 ; _strncmp
0xa1d48: cbnz      w0, #0xa1d60
0xa1d4c: ldrb      w8, [x20, x21]
0xa1d50: mov       w2, #1
0xa1d54: cbz       w8, #0xa1d70
0xa1d58: cmp       w8, #0x2e
0xa1d5c: b.eq      #0xa1d70
0xa1d60: add       x26, x26, #0x48
0xa1d64: cmp       x26, #0x908
0xa1d68: b.ne      #0xa1d28
0xa1d6c: mov       w2, #0
0xa1d70: ldr       x0, [x19, x24]
0xa1d74: bl        #0xb4500 ; setFollowsSurfaceLiquidity:
0xa1d78: mov       x0, x19
0xa1d7c: bl        #0xacf00 ; bounds
0xa1d80: ldr       x0, [x19, x24]
0xa1d84: bl        #0xb4580 ; setFrame:
0xa1d88: mov       x0, x19
0xa1d8c: bl        #0xb0680 ; layer
0xa1d90: mov       x29, x29
0xa1d94: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1d98: mov       x20, x0
0xa1d9c: bl        #0xadd40 ; cornerRadius
0xa1da0: fmov      d9, d0
0xa1da4: ldr       x0, [x19, x24]
0xa1da8: bl        #0xb0680 ; layer
0xa1dac: mov       x29, x29
0xa1db0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1db4: mov       x21, x0
0xa1db8: fmov      d0, d9
0xa1dbc: bl        #0xb3ca0 ; setCornerRadius:
0xa1dc0: mov       x0, x21
0xa1dc4: bl        #0xab994 ; _objc_release
0xa1dc8: mov       x0, x20
0xa1dcc: bl        #0xab994 ; _objc_release
0xa1dd0: mov       x0, x19
0xa1dd4: bl        #0xb0680 ; layer
0xa1dd8: mov       x29, x29
0xa1ddc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1de0: mov       x20, x0
0xa1de4: bl        #0xadd20 ; cornerCurve
0xa1de8: mov       x29, x29
0xa1dec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1df0: mov       x21, x0
0xa1df4: ldr       x0, [x19, x24]
0xa1df8: bl        #0xb0680 ; layer
0xa1dfc: mov       x29, x29
0xa1e00: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1e04: mov       x22, x0
0xa1e08: mov       x2, x21
0xa1e0c: bl        #0xb3c80 ; setCornerCurve:
0xa1e10: mov       x0, x22
0xa1e14: bl        #0xab994 ; _objc_release
0xa1e18: mov       x0, x21
0xa1e1c: bl        #0xab994 ; _objc_release
0xa1e20: mov       x0, x20
0xa1e24: bl        #0xab994 ; _objc_release
0xa1e28: ldr       x0, [x19, x24]
0xa1e2c: mov       w2, #1
0xa1e30: bl        #0xb3820 ; setClipsToBounds:
0xa1e34: adrp      x8, #0xf9000
0xa1e38: ldrsw     x22, [x8, #0xa9c]
0xa1e3c: ldr       d0, [x19, x22]
0xa1e40: fabd      d0, d0, d8
0xa1e44: adrp      x8, #0xc5000
0xa1e48: ldr       d1, [x8, #0x968]
0xa1e4c: fcmp      d0, d1
0xa1e50: b.le      #0xa1e94
0xa1e54: ldr       x20, [x19, x24]
0xa1e58: adrp      x8, #0xf8000
0xa1e5c: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa1e60: fmov      d0, d8
0xa1e64: bl        #0xb16a0 ; numberWithDouble:
0xa1e68: mov       x29, x29
0xa1e6c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1e70: mov       x21, x0
0xa1e74: adrp      x3, #0xe0000
0xa1e78: add       x3, x3, #0xea8 ; CFSTR 'blurRadius'
0xa1e7c: mov       x0, x20
0xa1e80: mov       x2, x21
0xa1e84: bl        #0xb7180 ; setValue:forKey:
0xa1e88: mov       x0, x21
0xa1e8c: bl        #0xab994 ; _objc_release
0xa1e90: str       d8, [x19, x22]
0xa1e94: mov       x0, x19
0xa1e98: bl        #0xb0680 ; layer
0xa1e9c: mov       x29, x29
0xa1ea0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1ea4: mov       x21, x0
0xa1ea8: bl        #0xb7fa0 ; sublayers
0xa1eac: mov       x29, x29
0xa1eb0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1eb4: mov       x20, x0
0xa1eb8: mov       x0, x21
0xa1ebc: bl        #0xab994 ; _objc_release
0xa1ec0: ldr       x0, [x19, x24]
0xa1ec4: bl        #0xb0680 ; layer
0xa1ec8: mov       x29, x29
0xa1ecc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1ed0: mov       x22, x0
0xa1ed4: mov       x0, x20
0xa1ed8: mov       x2, x22
0xa1edc: bl        #0xaf9a0 ; indexOfObjectIdenticalTo:
0xa1ee0: mov       x21, x0
0xa1ee4: mov       x0, x22
0xa1ee8: bl        #0xab994 ; _objc_release
0xa1eec: mov       x8, #0x7fffffffffffffff
0xa1ef0: cmp       x21, x8
0xa1ef4: b.eq      #0xa1f80
0xa1ef8: add       x21, x21, #1
0xa1efc: mov       x0, x20
0xa1f00: bl        #0xadd80 ; count
0xa1f04: cmp       x21, x0
0xa1f08: b.hs      #0xa1f34
0xa1f0c: mov       x0, x20
0xa1f10: mov       x2, x21
0xa1f14: bl        #0xb17c0 ; objectAtIndexedSubscript:
0xa1f18: mov       x29, x29
0xa1f1c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1f20: mov       x21, x0
0xa1f24: ldr       x22, [x19, x23]
0xa1f28: bl        #0xab994 ; _objc_release
0xa1f2c: cmp       x21, x22
0xa1f30: b.eq      #0xa1f80
0xa1f34: mov       x0, x19
0xa1f38: bl        #0xb0680 ; layer
0xa1f3c: mov       x29, x29
0xa1f40: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1f44: mov       x21, x0
0xa1f48: ldr       x22, [x19, x23]
0xa1f4c: ldr       x0, [x19, x24]
0xa1f50: bl        #0xb0680 ; layer
0xa1f54: mov       x29, x29
0xa1f58: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa1f5c: mov       x19, x0
0xa1f60: mov       x0, x21
0xa1f64: mov       x2, x22
0xa1f68: mov       x3, x19
0xa1f6c: bl        #0xafde0 ; insertSublayer:above:
0xa1f70: mov       x0, x19
0xa1f74: bl        #0xab994 ; _objc_release
0xa1f78: mov       x0, x21
0xa1f7c: bl        #0xab994 ; _objc_release
0xa1f80: ldr       x0, [x25, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa1f84: bl        #0xad5a0 ; commit
0xa1f88: mov       x0, x20
0xa1f8c: ldp       x29, x30, [sp, #0x60]
0xa1f90: ldp       x20, x19, [sp, #0x50]
0xa1f94: ldp       x22, x21, [sp, #0x40]
0xa1f98: ldp       x24, x23, [sp, #0x30]
0xa1f9c: ldp       x26, x25, [sp, #0x20]
0xa1fa0: ldp       x28, x27, [sp, #0x10]
0xa1fa4: ldp       d9, d8, [sp], #0x70
0xa1fa8: autibsp   
0xa1fac: eor       x16, x30, x30, lsl #1
0xa1fb0: tbz       x16, #0x3e, #0xa1fb8
0xa1fb4: brk       #0xc471
0xa1fb8: b         #0xab994 ; _objc_release
0xa1fbc: bl        #0xb2800 ; removeFromSuperview
0xa1fc0: ldr       x0, [x19, x24]
0xa1fc4: str       xzr, [x19, x24]
0xa1fc8: bl        #0xab994 ; _objc_release
0xa1fcc: adrp      x8, #0xf9000
0xa1fd0: ldrsw     x8, [x8, #0xa9c]
0xa1fd4: str       xzr, [x19, x8]
0xa1fd8: ldp       x29, x30, [sp, #0x60]
0xa1fdc: ldp       x20, x19, [sp, #0x50]
0xa1fe0: ldp       x22, x21, [sp, #0x40]
0xa1fe4: ldp       x24, x23, [sp, #0x30]
0xa1fe8: ldp       x26, x25, [sp, #0x20]
0xa1fec: ldp       x28, x27, [sp, #0x10]
0xa1ff0: ldp       d9, d8, [sp], #0x70
0xa1ff4: retab     
0xa1ff8: bl        #0xab894 ; _objc_begin_catch
0xa1ffc: bl        #0xab8c4 ; _objc_end_catch
0xa2000: b         #0xa1e90

// methods setLgShapeRect: entry=0xa2004
0xa2004: pacibsp   
0xa2008: stp       d11, d10, [sp, #-0x60]!
0xa200c: stp       d9, d8, [sp, #0x10]
0xa2010: stp       x24, x23, [sp, #0x20]
0xa2014: stp       x22, x21, [sp, #0x30]
0xa2018: stp       x20, x19, [sp, #0x40]
0xa201c: stp       x29, x30, [sp, #0x50]
0xa2020: add       x29, sp, #0x50
0xa2024: fmov      d8, d3
0xa2028: fmov      d9, d2
0xa202c: fmov      d10, d1
0xa2030: fmov      d11, d0
0xa2034: mov       x19, x0
0xa2038: adrp      x8, #0xf9000
0xa203c: ldrsw     x8, [x8, #0xa74]
0xa2040: add       x20, x0, x8
0xa2044: ldp       d0, d1, [x20]
0xa2048: ldp       d2, d3, [x20, #0x10]
0xa204c: fmov      d4, d11
0xa2050: fmov      d5, d10
0xa2054: fmov      d6, d9
0xa2058: fmov      d7, d8
0xa205c: bl        #0xab104 ; _CGRectEqualToRect
0xa2060: tbz       w0, #0, #0xa2080
0xa2064: ldp       x29, x30, [sp, #0x50]
0xa2068: ldp       x20, x19, [sp, #0x40]
0xa206c: ldp       x22, x21, [sp, #0x30]
0xa2070: ldp       x24, x23, [sp, #0x20]
0xa2074: ldp       d9, d8, [sp, #0x10]
0xa2078: ldp       d11, d10, [sp], #0x60
0xa207c: retab     
0xa2080: stp       d11, d10, [x20]
0xa2084: stp       d9, d8, [x20, #0x10]
0xa2088: adrp      x8, #0xf9000
0xa208c: ldrsw     x8, [x8, #0xa5c]
0xa2090: ldr       x0, [x19, x8]
0xa2094: bl        #0xabd00 ; UTF8String
0xa2098: cbz       x0, #0xa210c
0xa209c: mov       x20, x0
0xa20a0: mov       w23, #8
0xa20a4: adrp      x24, #0xde000
0xa20a8: add       x24, x24, #0xdf0
0xa20ac: ldr       x22, [x24, x23] ; ref 'Default'
0xa20b0: mov       x0, x22
0xa20b4: bl        #0xabb64 ; _strlen
0xa20b8: mov       x21, x0
0xa20bc: mov       x0, x20
0xa20c0: mov       x1, x22
0xa20c4: mov       x2, x21
0xa20c8: bl        #0xabb74 ; _strncmp
0xa20cc: cbnz      w0, #0xa20e0
0xa20d0: ldrb      w8, [x20, x21]
0xa20d4: cbz       w8, #0xa20f0
0xa20d8: cmp       w8, #0x2e
0xa20dc: b.eq      #0xa20f0
0xa20e0: add       x23, x23, #0x48
0xa20e4: cmp       x23, #0x908
0xa20e8: b.ne      #0xa20ac
0xa20ec: b         #0xa210c
0xa20f0: cmp       x23, #0x758
0xa20f4: b.ne      #0xa210c
0xa20f8: adrp      x8, #0xf9000
0xa20fc: ldrsw     x8, [x8, #0xa84]
0xa2100: strb      wzr, [x19, x8]
0xa2104: mov       x0, x19
0xa2108: bl        #0xac760 ; applyFilters
0xa210c: mov       x0, x19
0xa2110: ldp       x29, x30, [sp, #0x50]
0xa2114: ldp       x20, x19, [sp, #0x40]
0xa2118: ldp       x22, x21, [sp, #0x30]
0xa211c: ldp       x24, x23, [sp, #0x20]
0xa2120: ldp       d9, d8, [sp, #0x10]
0xa2124: ldp       d11, d10, [sp], #0x60
0xa2128: autibsp   
0xa212c: eor       x16, x30, x30, lsl #1
0xa2130: tbz       x16, #0x3e, #0xa2138
0xa2134: brk       #0xc471
0xa2138: b         #0xb8e40 ; updateSpecular

// methods setLgShapeCornerRadius: entry=0xa213c
0xa213c: adrp      x8, #0xf9000
0xa2140: ldrsw     x8, [x8, #0xa60]
0xa2144: ldr       d1, [x0, x8]
0xa2148: fabd      d1, d1, d0
0xa214c: adrp      x9, #0xc5000
0xa2150: ldr       d2, [x9, #0x980]
0xa2154: fcmp      d1, d2
0xa2158: b.pl      #0xa2160
0xa215c: ret       

// methods invalidateSpecularCache entry=0xa222c
0xa222c: adrp      x8, #0xf9000
0xa2230: ldrsw     x8, [x8, #0xa70]
0xa2234: mov       x9, #-0x4010000000000000
0xa2238: str       x9, [x0, x8]
0xa223c: adrp      x8, #0xf9000
0xa2240: ldrsw     x8, [x8, #0xaa0]
0xa2244: strb      wzr, [x0, x8]
0xa2248: b         #0xb8e40 ; updateSpecular

// methods lg_setRimRasterization: entry=0xa224c
0xa224c: pacibsp   
0xa2250: sub       sp, sp, #0x190
0xa2254: stp       d15, d14, [sp, #0xf0]
0xa2258: stp       d13, d12, [sp, #0x100]
0xa225c: stp       d11, d10, [sp, #0x110]
0xa2260: stp       d9, d8, [sp, #0x120]
0xa2264: stp       x28, x27, [sp, #0x130]
0xa2268: stp       x26, x25, [sp, #0x140]
0xa226c: stp       x24, x23, [sp, #0x150]
0xa2270: stp       x22, x21, [sp, #0x160]
0xa2274: stp       x20, x19, [sp, #0x170]
0xa2278: stp       x29, x30, [sp, #0x180]
0xa227c: add       x29, sp, #0x180
0xa2280: mov       x20, x2
0xa2284: mov       x19, x0
0xa2288: adrp      x8, #0xdc000
0xa228c: ldr       x8, [x8, #0x938] ; ('sym', '___stack_chk_guard')
0xa2290: ldr       x8, [x8]
0xa2294: stur      x8, [x29, #-0xa0]
0xa2298: bl        #0xb9660 ; window
0xa229c: mov       x29, x29
0xa22a0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa22a4: mov       x21, x0
0xa22a8: bl        #0xb2e40 ; screen
0xa22ac: mov       x29, x29
0xa22b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa22b4: mov       x22, x0
0xa22b8: bl        #0xb2e20 ; scale
0xa22bc: fcmp      d0, #0.0
0xa22c0: adrp      x24, #0xf8000
0xa22c4: b.ne      #0xa22f0
0xa22c8: ldr       x0, [x24, #0xf40] ; ('sym', '_OBJC_CLASS_$_UIScreen')
0xa22cc: bl        #0xb0f00 ; mainScreen
0xa22d0: mov       x29, x29
0xa22d4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa22d8: mov       x23, x0
0xa22dc: bl        #0xb2e20 ; scale
0xa22e0: fmov      d8, d0
0xa22e4: mov       x0, x23
0xa22e8: bl        #0xab994 ; _objc_release
0xa22ec: b         #0xa22f4
0xa22f0: fmov      d8, d0
0xa22f4: mov       x0, x22
0xa22f8: bl        #0xab994 ; _objc_release
0xa22fc: mov       x0, x21
0xa2300: bl        #0xab994 ; _objc_release
0xa2304: mov       x0, x19
0xa2308: bl        #0xb9660 ; window
0xa230c: mov       x29, x29
0xa2310: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2314: mov       x21, x0
0xa2318: bl        #0xb2e40 ; screen
0xa231c: mov       x29, x29
0xa2320: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2324: mov       x22, x0
0xa2328: cbz       x0, #0xa2348
0xa232c: mov       x0, x22
0xa2330: bl        #0xacf00 ; bounds
0xa2334: fmov      d9, d0
0xa2338: fmov      d10, d1
0xa233c: fmov      d11, d2
0xa2340: fmov      d12, d3
0xa2344: b         #0xa2378
0xa2348: ldr       x0, [x24, #0xf40] ; ('sym', '_OBJC_CLASS_$_UIScreen')
0xa234c: bl        #0xb0f00 ; mainScreen
0xa2350: mov       x29, x29
0xa2354: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2358: mov       x23, x0
0xa235c: bl        #0xacf00 ; bounds
0xa2360: fmov      d9, d0
0xa2364: fmov      d10, d1
0xa2368: fmov      d11, d2
0xa236c: fmov      d12, d3
0xa2370: mov       x0, x23
0xa2374: bl        #0xab994 ; _objc_release
0xa2378: mov       x0, x22
0xa237c: bl        #0xab994 ; _objc_release
0xa2380: mov       x0, x21
0xa2384: bl        #0xab994 ; _objc_release
0xa2388: cbz       w20, #0xa23f8
0xa238c: mov       x0, x19
0xa2390: bl        #0xacf00 ; bounds
0xa2394: bl        #0xab184 ; _CGRectGetWidth
0xa2398: fmov      d13, d0
0xa239c: mov       x0, x19
0xa23a0: bl        #0xacf00 ; bounds
0xa23a4: bl        #0xab114 ; _CGRectGetHeight
0xa23a8: fmul      d14, d13, d0
0xa23ac: fmov      d0, d9
0xa23b0: fmov      d1, d10
0xa23b4: fmov      d2, d11
0xa23b8: fmov      d3, d12
0xa23bc: bl        #0xab184 ; _CGRectGetWidth
0xa23c0: fmov      d13, d0
0xa23c4: fmov      d0, d9
0xa23c8: fmov      d1, d10
0xa23cc: fmov      d2, d11
0xa23d0: fmov      d3, d12
0xa23d4: bl        #0xab114 ; _CGRectGetHeight
0xa23d8: fmul      d0, d13, d0
0xa23dc: fmov      d1, #0.25000000
0xa23e0: fmul      d0, d0, d1
0xa23e4: fcmp      d14, d0
0xa23e8: b.le      #0xa23f4
0xa23ec: mov       w20, #0
0xa23f0: b         #0xa23f8
0xa23f4: mov       w20, #1
0xa23f8: movi      v0.2d, #0000000000000000
0xa23fc: stp       q0, q0, [sp, #0x20]
0xa2400: stp       q0, q0, [sp]
0xa2404: adrp      x8, #0xf9000
0xa2408: ldrsw     x8, [x8, #0xaa4]
0xa240c: ldr       x25, [x19, x8]
0xa2410: mov       x21, x25
0xa2414: cbnz      x25, #0xa2430
0xa2418: adrp      x8, #0xf8000
0xa241c: ldr       x0, [x8, #0xe68] ; ('sym', '_OBJC_CLASS_$_NSNull')
0xa2420: bl        #0xb15e0 ; null
0xa2424: mov       x29, x29
0xa2428: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa242c: mov       x21, x0
0xa2430: str       x21, [sp, #0x40]
0xa2434: adrp      x8, #0xf9000
0xa2438: ldrsw     x8, [x8, #0xaa8]
0xa243c: ldr       x26, [x19, x8]
0xa2440: mov       x22, x26
0xa2444: cbnz      x26, #0xa2460
0xa2448: adrp      x8, #0xf8000
0xa244c: ldr       x0, [x8, #0xe68] ; ('sym', '_OBJC_CLASS_$_NSNull')
0xa2450: bl        #0xb15e0 ; null
0xa2454: mov       x29, x29
0xa2458: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa245c: mov       x22, x0
0xa2460: str       x22, [sp, #0x48]
0xa2464: adrp      x8, #0xf9000
0xa2468: ldrsw     x8, [x8, #0xaac]
0xa246c: ldr       x27, [x19, x8]
0xa2470: mov       x23, x27
0xa2474: cbnz      x27, #0xa2490
0xa2478: adrp      x8, #0xf8000
0xa247c: ldr       x0, [x8, #0xe68] ; ('sym', '_OBJC_CLASS_$_NSNull')
0xa2480: bl        #0xb15e0 ; null
0xa2484: mov       x29, x29
0xa2488: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa248c: mov       x23, x0
0xa2490: str       x23, [sp, #0x50]
0xa2494: adrp      x8, #0xf9000
0xa2498: ldrsw     x8, [x8, #0xab0]
0xa249c: ldr       x28, [x19, x8]
0xa24a0: mov       x24, x28
0xa24a4: cbnz      x28, #0xa24c0
0xa24a8: adrp      x8, #0xf8000
0xa24ac: ldr       x0, [x8, #0xe68] ; ('sym', '_OBJC_CLASS_$_NSNull')
0xa24b0: bl        #0xb15e0 ; null
0xa24b4: mov       x29, x29
0xa24b8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa24bc: mov       x24, x0
0xa24c0: str       x24, [sp, #0x58]
0xa24c4: adrp      x8, #0xf8000
0xa24c8: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0xa24cc: add       x2, sp, #0x40
0xa24d0: mov       w3, #4
0xa24d4: bl        #0xac8a0 ; arrayWithObjects:count:
0xa24d8: mov       x29, x29
0xa24dc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa24e0: mov       x19, x0
0xa24e4: cbz       x28, #0xa25f8
0xa24e8: cbz       x27, #0xa2604
0xa24ec: cbz       x26, #0xa2610
0xa24f0: cbz       x25, #0xa261c
0xa24f4: mov       x2, sp
0xa24f8: add       x3, sp, #0x60
0xa24fc: mov       x0, x19
0xa2500: mov       w4, #0x10
0xa2504: bl        #0xadda0 ; countByEnumeratingWithState:objects:count:
0xa2508: cbz       x0, #0xa25a8
0xa250c: mov       x21, x0
0xa2510: ldr       x8, [sp, #0x10]
0xa2514: ldr       x23, [x8]
0xa2518: adrp      x24, #0xf8000
0xa251c: mov       x25, #0
0xa2520: ldr       x8, [sp, #0x10]
0xa2524: ldr       x8, [x8]
0xa2528: cmp       x8, x23
0xa252c: b.eq      #0xa2538
0xa2530: mov       x0, x19
0xa2534: bl        #0xab8d4 ; _objc_enumerationMutation
0xa2538: ldr       x8, [sp, #8]
0xa253c: ldr       x22, [x8, x25, lsl #3]
0xa2540: ldr       x0, [x24, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0xa2544: bl        #0xab954 ; _objc_opt_class
0xa2548: mov       x1, x0
0xa254c: mov       x0, x22
0xa2550: bl        #0xab964 ; _objc_opt_isKindOfClass
0xa2554: tbz       w0, #0, #0xa2580
0xa2558: mov       x0, x22
0xa255c: bl        #0xb7680 ; shouldRasterize
0xa2560: cmp       w20, w0
0xa2564: b.eq      #0xa2580
0xa2568: mov       x0, x22
0xa256c: fmov      d0, d8
0xa2570: bl        #0xb5f20 ; setRasterizationScale:
0xa2574: mov       x0, x22
0xa2578: mov       x2, x20
0xa257c: bl        #0xb6540 ; setShouldRasterize:
0xa2580: add       x25, x25, #1
0xa2584: cmp       x21, x25
0xa2588: b.ne      #0xa2520
0xa258c: mov       x2, sp
0xa2590: add       x3, sp, #0x60
0xa2594: mov       x0, x19
0xa2598: mov       w4, #0x10
0xa259c: bl        #0xadda0 ; countByEnumeratingWithState:objects:count:
0xa25a0: mov       x21, x0
0xa25a4: cbnz      x0, #0xa251c
0xa25a8: mov       x0, x19
0xa25ac: bl        #0xab994 ; _objc_release
0xa25b0: ldur      x8, [x29, #-0xa0]
0xa25b4: adrp      x9, #0xdc000
0xa25b8: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0xa25bc: ldr       x9, [x9]
0xa25c0: cmp       x9, x8
0xa25c4: b.ne      #0xa2628
0xa25c8: ldp       x29, x30, [sp, #0x180]
0xa25cc: ldp       x20, x19, [sp, #0x170]
0xa25d0: ldp       x22, x21, [sp, #0x160]
0xa25d4: ldp       x24, x23, [sp, #0x150]
0xa25d8: ldp       x26, x25, [sp, #0x140]
0xa25dc: ldp       x28, x27, [sp, #0x130]
0xa25e0: ldp       d9, d8, [sp, #0x120]
0xa25e4: ldp       d11, d10, [sp, #0x110]
0xa25e8: ldp       d13, d12, [sp, #0x100]
0xa25ec: ldp       d15, d14, [sp, #0xf0]
0xa25f0: add       sp, sp, #0x190
0xa25f4: retab     
0xa25f8: mov       x0, x24
0xa25fc: bl        #0xab994 ; _objc_release
0xa2600: cbnz      x27, #0xa24ec
0xa2604: mov       x0, x23
0xa2608: bl        #0xab994 ; _objc_release
0xa260c: cbnz      x26, #0xa24f0
0xa2610: mov       x0, x22
0xa2614: bl        #0xab994 ; _objc_release
0xa2618: cbnz      x25, #0xa24f4
0xa261c: mov       x0, x21
0xa2620: bl        #0xab994 ; _objc_release
0xa2624: b         #0xa24f4
0xa2628: bl        #0xab484 ; ___stack_chk_fail

// methods lg_enableRimRasterization entry=0xa262c
0xa262c: mov       w2, #1
0xa2630: b         #0xb0ae0 ; lg_setRimRasterization:

// methods newSpecularCenterGlowLayer entry=0xa2634
0xa2634: pacibsp   
0xa2638: stp       d9, d8, [sp, #-0x50]!
0xa263c: stp       x24, x23, [sp, #0x10]
0xa2640: stp       x22, x21, [sp, #0x20]
0xa2644: stp       x20, x19, [sp, #0x30]
0xa2648: stp       x29, x30, [sp, #0x40]
0xa264c: add       x29, sp, #0x40
0xa2650: adrp      x8, #0xf8000
0xa2654: ldr       x0, [x8, #0xe90] ; ('sym', '_OBJC_CLASS_$_CAGradientLayer')
0xa2658: bl        #0xb0680 ; layer
0xa265c: mov       x29, x29
0xa2660: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2664: mov       x19, x0
0xa2668: adrp      x8, #0xdc000
0xa266c: ldr       x8, [x8, #0x8a8] ; ('sym', '_kCAGradientLayerAxial')
0xa2670: ldr       x2, [x8]
0xa2674: bl        #0xb7080 ; setType:
0xa2678: fmov      d0, #2.50000000
0xa267c: mov       x0, x19
0xa2680: bl        #0xb7540 ; setZPosition:
0xa2684: movi      d0, #0000000000000000
0xa2688: fmov      d1, #0.50000000
0xa268c: mov       x0, x19
0xa2690: bl        #0xb67c0 ; setStartPoint:
0xa2694: fmov      d0, #1.00000000
0xa2698: fmov      d1, #0.50000000
0xa269c: mov       x0, x19
0xa26a0: bl        #0xb4260 ; setEndPoint:
0xa26a4: adrp      x2, #0xe7000
0xa26a8: add       x2, x2, #0x878
0xa26ac: mov       x0, x19
0xa26b0: bl        #0xb5140 ; setLocations:
0xa26b4: adrp      x8, #0xf8000
0xa26b8: ldr       x0, [x8, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0xa26bc: mov       w2, #0xb
0xa26c0: bl        #0xac840 ; arrayWithCapacity:
0xa26c4: mov       x29, x29
0xa26c8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa26cc: mov       x20, x0
0xa26d0: mov       x22, #0
0xa26d4: adrp      x24, #0xc7000
0xa26d8: add       x24, x24, #0x990
0xa26dc: adrp      x8, #0xc5000
0xa26e0: ldr       d8, [x8, #0xb98]
0xa26e4: adrp      x23, #0xf8000
0xa26e8: ldr       d0, [x24, x22]
0xa26ec: fmul      d1, d0, d8
0xa26f0: ldr       x0, [x23, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa26f4: fmov      d0, #1.00000000
0xa26f8: bl        #0xad560 ; colorWithWhite:alpha:
0xa26fc: mov       x29, x29
0xa2700: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2704: mov       x21, x0
0xa2708: bl        #0xab9b4 ; _objc_retainAutorelease
0xa270c: bl        #0xabc20 ; CGColor
0xa2710: mov       x2, x0
0xa2714: mov       x0, x20
0xa2718: bl        #0xac1c0 ; addObject:
0xa271c: mov       x0, x21
0xa2720: bl        #0xab994 ; _objc_release
0xa2724: add       x22, x22, #8
0xa2728: cmp       x22, #0x58
0xa272c: b.ne      #0xa26e8
0xa2730: mov       x0, x19
0xa2734: mov       x2, x20
0xa2738: bl        #0xb3960 ; setColors:
0xa273c: adrp      x8, #0xf8000
0xa2740: ldr       x0, [x8, #0xcf0] ; ('sym', '_OBJC_CLASS_$_CAShapeLayer')
0xa2744: bl        #0xb0680 ; layer
0xa2748: mov       x29, x29
0xa274c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2750: mov       x21, x0
0xa2754: ldr       x0, [x23, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa2758: bl        #0xad2e0 ; clearColor
0xa275c: mov       x29, x29
0xa2760: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2764: mov       x22, x0
0xa2768: bl        #0xab9b4 ; _objc_retainAutorelease
0xa276c: bl        #0xabc20 ; CGColor
0xa2770: mov       x2, x0
0xa2774: mov       x0, x21
0xa2778: bl        #0xb34e0 ; setBackgroundColor:
0xa277c: mov       x0, x22
0xa2780: bl        #0xab994 ; _objc_release
0xa2784: ldr       x0, [x23, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa2788: bl        #0xb93e0 ; whiteColor
0xa278c: mov       x29, x29
0xa2790: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2794: mov       x22, x0
0xa2798: bl        #0xab9b4 ; _objc_retainAutorelease
0xa279c: bl        #0xabc20 ; CGColor
0xa27a0: mov       x2, x0
0xa27a4: mov       x0, x21
0xa27a8: bl        #0xb3680 ; setBorderColor:
0xa27ac: mov       x0, x22
0xa27b0: bl        #0xab994 ; _objc_release
0xa27b4: fmov      d0, #1.00000000
0xa27b8: mov       x0, x21
0xa27bc: bl        #0xb36a0 ; setBorderWidth:
0xa27c0: adrp      x8, #0xdc000
0xa27c4: ldr       x8, [x8, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0xa27c8: ldr       x2, [x8]
0xa27cc: mov       x0, x21
0xa27d0: bl        #0xb3c80 ; setCornerCurve:
0xa27d4: mov       x0, x19
0xa27d8: mov       x2, x21
0xa27dc: bl        #0xb51a0 ; setMask:
0xa27e0: mov       x0, x21
0xa27e4: bl        #0xab994 ; _objc_release
0xa27e8: mov       x0, x20
0xa27ec: bl        #0xab994 ; _objc_release
0xa27f0: mov       x0, x19
0xa27f4: ldp       x29, x30, [sp, #0x40]
0xa27f8: ldp       x20, x19, [sp, #0x30]
0xa27fc: ldp       x22, x21, [sp, #0x20]
0xa2800: ldp       x24, x23, [sp, #0x10]
0xa2804: ldp       d9, d8, [sp], #0x50
0xa2808: retab     

// methods updateSpecular entry=0xa280c
0xa280c: pacibsp   
0xa2810: stp       d15, d14, [sp, #-0xa0]!
0xa2814: stp       d13, d12, [sp, #0x10]
0xa2818: stp       d11, d10, [sp, #0x20]
0xa281c: stp       d9, d8, [sp, #0x30]
0xa2820: stp       x28, x27, [sp, #0x40]
0xa2824: stp       x26, x25, [sp, #0x50]
0xa2828: stp       x24, x23, [sp, #0x60]
0xa282c: stp       x22, x21, [sp, #0x70]
0xa2830: stp       x20, x19, [sp, #0x80]
0xa2834: stp       x29, x30, [sp, #0x90]
0xa2838: add       x29, sp, #0x90
0xa283c: sub       sp, sp, #0x1a0
0xa2840: mov       x19, x0
0xa2844: adrp      x8, #0xdc000
0xa2848: ldr       x8, [x8, #0x938] ; ('sym', '___stack_chk_guard')
0xa284c: ldr       x8, [x8]
0xa2850: stur      x8, [x29, #-0xa0]
0xa2854: bl        #0xacf00 ; bounds
0xa2858: bl        #0xab1d4 ; _CGRectIsEmpty
0xa285c: tbnz      w0, #0, #0xa4838
0xa2860: adrp      x8, #0xf9000
0xa2864: ldrsw     x8, [x8, #0xa74]
0xa2868: add       x20, x19, x8
0xa286c: ldp       d0, d1, [x20]
0xa2870: ldp       d2, d3, [x20, #0x10]
0xa2874: bl        #0xab1f4 ; _CGRectIsNull
0xa2878: tbnz      w0, #0, #0xa288c
0xa287c: ldp       d0, d1, [x20]
0xa2880: ldp       d2, d3, [x20, #0x10]
0xa2884: bl        #0xab1d4 ; _CGRectIsEmpty
0xa2888: tbz       w0, #0, #0xa28cc
0xa288c: mov       x0, x19
0xa2890: bl        #0xacf00 ; bounds
0xa2894: fmov      d11, d0
0xa2898: fmov      d14, d1
0xa289c: fmov      d15, d2
0xa28a0: fmov      d8, d3
0xa28a4: mov       x0, x19
0xa28a8: bl        #0xb0680 ; layer
0xa28ac: mov       x29, x29
0xa28b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa28b4: mov       x20, x0
0xa28b8: bl        #0xadd40 ; cornerRadius
0xa28bc: fmov      d12, d0
0xa28c0: mov       x0, x20
0xa28c4: bl        #0xab994 ; _objc_release
0xa28c8: b         #0xa28e0
0xa28cc: ldp       d11, d14, [x20]
0xa28d0: ldp       d15, d8, [x20, #0x10]
0xa28d4: adrp      x8, #0xf9000
0xa28d8: ldrsw     x8, [x8, #0xa60]
0xa28dc: ldr       d12, [x19, x8]
0xa28e0: bl        #0xa0e24
0xa28e4: mov       x21, x0
0xa28e8: adrp      x8, #0xf9000
0xa28ec: ldrsw     x8, [x8, #0xab4]
0xa28f0: ldrb      w9, [x19, x8]
0xa28f4: cmp       w9, w0
0xa28f8: b.eq      #0xa2940
0xa28fc: strb      w21, [x19, x8]
0xa2900: adrp      x8, #0xf9000
0xa2904: ldrsw     x8, [x8, #0xa70]
0xa2908: mov       x9, #-0x4010000000000000
0xa290c: str       x9, [x19, x8]
0xa2910: cmp       w21, #0
0xa2914: adrp      x8, #0xc7000
0xa2918: ldr       d0, [x8, #0x938]
0xa291c: adrp      x8, #0xc7000
0xa2920: ldr       d1, [x8, #0x940]
0xa2924: fcsel     d0, d1, d0, ne
0xa2928: adrp      x8, #0xfb000
0xa292c: str       d0, [x8, #0x2d0]
0xa2930: adrp      x8, #0xfb000
0xa2934: str       d0, [x8, #0x2c8]
0xa2938: adrp      x8, #0xfb000
0xa293c: str       d0, [x8, #0x2e0]
0xa2940: fcmp      d12, #0.0
0xa2944: b.hi      #0xa29a0
0xa2948: mov       x0, x19
0xa294c: bl        #0xb8060 ; superview
0xa2950: mov       x29, x29
0xa2954: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2958: mov       x20, x0
0xa295c: bl        #0xab994 ; _objc_release
0xa2960: cbz       x20, #0xa29a0
0xa2964: mov       x0, x19
0xa2968: bl        #0xb8060 ; superview
0xa296c: mov       x29, x29
0xa2970: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2974: mov       x20, x0
0xa2978: bl        #0xb0680 ; layer
0xa297c: mov       x29, x29
0xa2980: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2984: mov       x22, x0
0xa2988: bl        #0xadd40 ; cornerRadius
0xa298c: fmov      d12, d0
0xa2990: mov       x0, x22
0xa2994: bl        #0xab994 ; _objc_release
0xa2998: mov       x0, x20
0xa299c: bl        #0xab994 ; _objc_release
0xa29a0: fmov      d0, d11
0xa29a4: fmov      d1, d14
0xa29a8: fmov      d2, d15
0xa29ac: fmov      d3, d8
0xa29b0: bl        #0xab184 ; _CGRectGetWidth
0xa29b4: fmov      d13, d0
0xa29b8: fmov      d0, d11
0xa29bc: fmov      d1, d14
0xa29c0: fmov      d2, d15
0xa29c4: fmov      d3, d8
0xa29c8: bl        #0xab114 ; _CGRectGetHeight
0xa29cc: fcmp      d13, d0
0xa29d0: fcsel     d0, d13, d0, mi
0xa29d4: fmov      d1, #0.50000000
0xa29d8: fmul      d0, d0, d1
0xa29dc: fcmp      d12, d0
0xa29e0: fcsel     d12, d12, d0, mi
0xa29e4: fmov      d1, #-1.50000000
0xa29e8: fadd      d1, d0, d1
0xa29ec: fcmp      d0, #0.0
0xa29f0: fccmp     d12, d1, #8, gt
0xa29f4: b.ge      #0xa2a4c
0xa29f8: mov       x0, x19
0xa29fc: bl        #0xb0680 ; layer
0xa2a00: mov       x29, x29
0xa2a04: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2a08: mov       x22, x0
0xa2a0c: bl        #0xadd20 ; cornerCurve
0xa2a10: mov       x29, x29
0xa2a14: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2a18: mov       x23, x0
0xa2a1c: adrp      x8, #0xdc000
0xa2a20: ldr       x8, [x8, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0xa2a24: ldr       x8, [x8]
0xa2a28: cmp       x0, #0
0xa2a2c: csel      x0, x8, x0, eq
0xa2a30: bl        #0xab9a4 ; _objc_retain
0xa2a34: mov       x20, x0
0xa2a38: mov       x0, x23
0xa2a3c: bl        #0xab994 ; _objc_release
0xa2a40: mov       x0, x22
0xa2a44: bl        #0xab994 ; _objc_release
0xa2a48: b         #0xa2a60
0xa2a4c: adrp      x8, #0xdc000
0xa2a50: ldr       x8, [x8, #0x888] ; ('sym', '_kCACornerCurveCircular')
0xa2a54: ldr       x0, [x8]
0xa2a58: bl        #0xab9a4 ; _objc_retain
0xa2a5c: mov       x20, x0
0xa2a60: mov       x0, x19
0xa2a64: bl        #0xb0680 ; layer
0xa2a68: mov       x29, x29
0xa2a6c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2a70: mov       x22, x0
0xa2a74: bl        #0xadd20 ; cornerCurve
0xa2a78: mov       x29, x29
0xa2a7c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2a80: mov       x23, x0
0xa2a84: mov       x2, x20
0xa2a88: bl        #0xb01e0 ; isEqualToString:
0xa2a8c: mov       x24, x0
0xa2a90: mov       x0, x23
0xa2a94: bl        #0xab994 ; _objc_release
0xa2a98: mov       x0, x22
0xa2a9c: bl        #0xab994 ; _objc_release
0xa2aa0: tbnz      w24, #0, #0xa2ac8
0xa2aa4: mov       x0, x19
0xa2aa8: bl        #0xb0680 ; layer
0xa2aac: mov       x29, x29
0xa2ab0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2ab4: mov       x22, x0
0xa2ab8: mov       x2, x20
0xa2abc: bl        #0xb3c80 ; setCornerCurve:
0xa2ac0: mov       x0, x22
0xa2ac4: bl        #0xab994 ; _objc_release
0xa2ac8: mov       x0, x20
0xa2acc: bl        #0xab994 ; _objc_release
0xa2ad0: mov       x0, x19
0xa2ad4: bl        #0xb0a20 ; lgSpecularEnabledOverride
0xa2ad8: mov       x29, x29
0xa2adc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2ae0: mov       x20, x0
0xa2ae4: adrp      x22, #0xf9000
0xa2ae8: cbz       x0, #0xa2b08
0xa2aec: mov       x0, x20
0xa2af0: bl        #0xacea0 ; boolValue
0xa2af4: cmp       w0, #0
0xa2af8: mov       w8, #2
0xa2afc: csel      x23, x8, xzr, ne
0xa2b00: ldrsw     x26, [x22, #0xa5c]
0xa2b04: b         #0xa2b18
0xa2b08: ldrsw     x26, [x22, #0xa5c]
0xa2b0c: ldr       x0, [x19, x26]
0xa2b10: bl        #0xa0538 ; _LGGlassRimModeForFilterType
0xa2b14: mov       x23, x0
0xa2b18: ldr       x0, [x19, x26]
0xa2b1c: bl        #0xabd00 ; UTF8String
0xa2b20: cbz       x0, #0xa2b74
0xa2b24: mov       x22, x0
0xa2b28: adrp      x28, #0xde000
0xa2b2c: add       x28, x28, #0xdf0
0xa2b30: mov       w27, #0x20
0xa2b34: ldr       x25, [x28, #8] ; ref 'dylv.liquidglass.refraction'
0xa2b38: mov       x0, x25
0xa2b3c: bl        #0xabb64 ; _strlen
0xa2b40: mov       x24, x0
0xa2b44: mov       x0, x22
0xa2b48: mov       x1, x25
0xa2b4c: mov       x2, x24
0xa2b50: bl        #0xabb74 ; _strncmp
0xa2b54: cbnz      w0, #0xa2b68
0xa2b58: ldrb      w8, [x22, x24] ; ('sym', '_OBJC_CLASS_$_NSNumberFormatter')
0xa2b5c: cbz       w8, #0xa2b78
0xa2b60: cmp       w8, #0x2e
0xa2b64: b.eq      #0xa2b78
0xa2b68: add       x28, x28, #0x48
0xa2b6c: subs      x27, x27, #1
0xa2b70: b.ne      #0xa2b34
0xa2b74: mov       x28, #0
0xa2b78: adrp      x8, #0xdf000
0xa2b7c: add       x8, x8, #0x270
0xa2b80: cmp       x28, x8
0xa2b84: b.eq      #0xa4830
0xa2b88: adrp      x8, #0xdf000
0xa2b8c: add       x8, x8, #0x2b8
0xa2b90: cmp       x28, x8
0xa2b94: b.eq      #0xa4830
0xa2b98: mov       x0, x19
0xa2b9c: bl        #0xb0b60 ; lg_wantsShaderRim
0xa2ba0: mov       x22, x0
0xa2ba4: adrp      x8, #0xf9000
0xa2ba8: ldrsw     x8, [x8, #0xab8]
0xa2bac: ldrb      w9, [x19, x8]
0xa2bb0: cmp       w9, w0
0xa2bb4: b.eq      #0xa2bec
0xa2bb8: strb      w22, [x19, x8]
0xa2bbc: adrp      x8, #0xf9000
0xa2bc0: ldrsw     x8, [x8, #0xaa0]
0xa2bc4: strb      wzr, [x19, x8]
0xa2bc8: adrp      x8, #0xf9000
0xa2bcc: ldrsw     x8, [x8, #0xa70]
0xa2bd0: mov       x9, #-0x4010000000000000
0xa2bd4: str       x9, [x19, x8]
0xa2bd8: adrp      x8, #0xf9000
0xa2bdc: ldrsw     x8, [x8, #0xabc]
0xa2be0: strb      wzr, [x19, x8]
0xa2be4: mov       x0, x19
0xa2be8: bl        #0xac760 ; applyFilters
0xa2bec: adrp      x8, #0xf9000
0xa2bf0: ldrsw     x25, [x8, #0xaa4]
0xa2bf4: ldr       x0, [x19, x25]
0xa2bf8: cbz       w22, #0xa2c6c
0xa2bfc: mov       w2, #1
0xa2c00: bl        #0xb4940 ; setHidden:
0xa2c04: adrp      x8, #0xf9000
0xa2c08: ldrsw     x8, [x8, #0xac0]
0xa2c0c: ldr       x0, [x19, x8]
0xa2c10: mov       w2, #1
0xa2c14: bl        #0xb4940 ; setHidden:
0xa2c18: adrp      x8, #0xf9000
0xa2c1c: ldrsw     x8, [x8, #0xaac]
0xa2c20: ldr       x0, [x19, x8]
0xa2c24: mov       w2, #1
0xa2c28: bl        #0xb4940 ; setHidden:
0xa2c2c: adrp      x8, #0xf9000
0xa2c30: ldrsw     x8, [x8, #0xab0]
0xa2c34: ldr       x0, [x19, x8]
0xa2c38: mov       w2, #1
0xa2c3c: bl        #0xb4940 ; setHidden:
0xa2c40: adrp      x8, #0xf9000
0xa2c44: ldrsw     x8, [x8, #0xaa8]
0xa2c48: ldr       x0, [x19, x8]
0xa2c4c: mov       w2, #1
0xa2c50: bl        #0xb4940 ; setHidden:
0xa2c54: adrp      x8, #0xf9000
0xa2c58: ldrsw     x8, [x8, #0xac4] ; ref '__text'
0xa2c5c: ldr       x0, [x19, x8]
0xa2c60: mov       w2, #1
0xa2c64: bl        #0xb4940 ; setHidden:
0xa2c68: b         #0xa4830
0xa2c6c: cbz       x0, #0xa2c7c
0xa2c70: cmp       x23, #2
0xa2c74: cset      w2, ne
0xa2c78: bl        #0xb4940 ; setHidden:
0xa2c7c: cmp       x23, #2
0xa2c80: eor       w8, w21, #1
0xa2c84: csinc     w24, w8, wzr, eq
0xa2c88: adrp      x8, #0xf9000
0xa2c8c: ldrsw     x8, [x8, #0xac0]
0xa2c90: str       x8, [sp, #0x48]
0xa2c94: ldr       x0, [x19, x8]
0xa2c98: mov       x2, x24
0xa2c9c: bl        #0xb4940 ; setHidden:
0xa2ca0: adrp      x8, #0xf9000
0xa2ca4: ldrsw     x27, [x8, #0xaac]
0xa2ca8: ldr       x0, [x19, x27]
0xa2cac: cbz       x0, #0xa2cb8
0xa2cb0: mov       x2, x24
0xa2cb4: bl        #0xb4940 ; setHidden:
0xa2cb8: str       x25, [sp, #0x50]
0xa2cbc: adrp      x8, #0xf9000
0xa2cc0: ldrsw     x22, [x8, #0xab0]
0xa2cc4: ldr       x0, [x19, x22]
0xa2cc8: cbz       x0, #0xa2cd4
0xa2ccc: mov       x2, x24
0xa2cd0: bl        #0xb4940 ; setHidden:
0xa2cd4: adrp      x8, #0xf9000
0xa2cd8: ldrsw     x25, [x8, #0xaa8]
0xa2cdc: ldr       x0, [x19, x25]
0xa2ce0: cbz       x0, #0xa2cec
0xa2ce4: mov       x2, x24
0xa2ce8: bl        #0xb4940 ; setHidden:
0xa2cec: adrp      x8, #0xf9000
0xa2cf0: ldrsw     x8, [x8, #0xac4] ; ref '__text'
0xa2cf4: str       x8, [sp, #0x58]
0xa2cf8: ldr       x0, [x19, x8]
0xa2cfc: cbz       x0, #0xa2d34
0xa2d00: mov       w2, #1
0xa2d04: tbnz      w21, #0, #0xa2d30
0xa2d08: cbz       x23, #0xa2d30
0xa2d0c: cmp       x23, #1
0xa2d10: b.ne      #0xa2d2c
0xa2d14: ldr       x0, [x19, x26]
0xa2d18: bl        #0xa4884
0xa2d1c: mov       x2, x0
0xa2d20: ldr       x8, [sp, #0x58]
0xa2d24: ldr       x0, [x19, x8]
0xa2d28: b         #0xa2d30
0xa2d2c: mov       w2, #0
0xa2d30: bl        #0xb4940 ; setHidden:
0xa2d34: cbz       x23, #0xa4830
0xa2d38: cmp       x23, #1
0xa2d3c: b.ne      #0xa2d4c
0xa2d40: ldr       x0, [x19, x26]
0xa2d44: bl        #0xa4884
0xa2d48: tbnz      w0, #0, #0xa4830
0xa2d4c: stp       x22, x25, [sp, #0x30]
0xa2d50: str       w24, [sp, #0x28]
0xa2d54: ldr       x26, [sp, #0x58]
0xa2d58: ldr       x8, [x19, x26]
0xa2d5c: cbnz      x8, #0xa2df4
0xa2d60: adrp      x8, #0xf8000
0xa2d64: ldr       x0, [x8, #0xcf0] ; ('sym', '_OBJC_CLASS_$_CAShapeLayer')
0xa2d68: bl        #0xb0680 ; layer
0xa2d6c: mov       x29, x29
0xa2d70: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2d74: ldr       x8, [x19, x26]
0xa2d78: str       x0, [x19, x26]
0xa2d7c: mov       x0, x8
0xa2d80: bl        #0xab994 ; _objc_release
0xa2d84: ldr       x0, [x19, x26]
0xa2d88: fmov      d0, #1.00000000
0xa2d8c: bl        #0xb7540 ; setZPosition:
0xa2d90: adrp      x8, #0xf8000
0xa2d94: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa2d98: bl        #0xad2e0 ; clearColor
0xa2d9c: mov       x29, x29
0xa2da0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2da4: mov       x24, x0
0xa2da8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa2dac: bl        #0xabc20 ; CGColor
0xa2db0: mov       x2, x0
0xa2db4: ldr       x0, [x19, x26]
0xa2db8: bl        #0xb34e0 ; setBackgroundColor:
0xa2dbc: mov       x0, x24
0xa2dc0: bl        #0xab994 ; _objc_release
0xa2dc4: ldr       x0, [x19, x26]
0xa2dc8: fmov      d0, #1.00000000
0xa2dcc: bl        #0xb36a0 ; setBorderWidth:
0xa2dd0: mov       x0, x19
0xa2dd4: bl        #0xb0680 ; layer
0xa2dd8: mov       x29, x29
0xa2ddc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2de0: mov       x24, x0
0xa2de4: ldr       x2, [x19, x26]
0xa2de8: bl        #0xac260 ; addSublayer:
0xa2dec: mov       x0, x24
0xa2df0: bl        #0xab994 ; _objc_release
0xa2df4: adrp      x22, #0xf8000
0xa2df8: ldr       x0, [x22, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa2dfc: bl        #0xacd00 ; begin
0xa2e00: ldr       x0, [x22, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa2e04: mov       w2, #1
0xa2e08: bl        #0xb4080 ; setDisableActions:
0xa2e0c: ldr       x0, [x19, x26]
0xa2e10: mov       w2, #0
0xa2e14: bl        #0xb4940 ; setHidden:
0xa2e18: ldr       x0, [x19, x26]
0xa2e1c: fmov      d0, d11
0xa2e20: fmov      d1, d14
0xa2e24: fmov      d2, d15
0xa2e28: fmov      d3, d8
0xa2e2c: bl        #0xb4580 ; setFrame:
0xa2e30: ldr       x0, [x19, x26]
0xa2e34: fmov      d0, d12
0xa2e38: bl        #0xb3ca0 ; setCornerRadius:
0xa2e3c: mov       x0, x19
0xa2e40: bl        #0xb0680 ; layer
0xa2e44: mov       x29, x29
0xa2e48: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2e4c: mov       x24, x0
0xa2e50: bl        #0xadd20 ; cornerCurve
0xa2e54: mov       x29, x29
0xa2e58: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2e5c: mov       x25, x0
0xa2e60: ldr       x0, [x19, x26]
0xa2e64: mov       x2, x25
0xa2e68: bl        #0xb3c80 ; setCornerCurve:
0xa2e6c: mov       x0, x25
0xa2e70: bl        #0xab994 ; _objc_release
0xa2e74: mov       x0, x24
0xa2e78: bl        #0xab994 ; _objc_release
0xa2e7c: cmp       x23, #1
0xa2e80: b.ne      #0xa2f58
0xa2e84: mov       x23, x22
0xa2e88: mov       x0, x19
0xa2e8c: bl        #0xb9660 ; window
0xa2e90: mov       x29, x29
0xa2e94: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2e98: mov       x21, x0
0xa2e9c: bl        #0xb2e40 ; screen
0xa2ea0: mov       x29, x29
0xa2ea4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2ea8: mov       x22, x0
0xa2eac: bl        #0xb2e20 ; scale
0xa2eb0: fmov      d8, d0
0xa2eb4: mov       x0, x22
0xa2eb8: bl        #0xab994 ; _objc_release
0xa2ebc: mov       x0, x21
0xa2ec0: bl        #0xab994 ; _objc_release
0xa2ec4: fcmp      d8, #0.0
0xa2ec8: b.hi      #0xa2ef4
0xa2ecc: adrp      x8, #0xf8000
0xa2ed0: ldr       x0, [x8, #0xf40] ; ('sym', '_OBJC_CLASS_$_UIScreen')
0xa2ed4: bl        #0xb0f00 ; mainScreen
0xa2ed8: mov       x29, x29
0xa2edc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2ee0: mov       x21, x0
0xa2ee4: bl        #0xb2e20 ; scale
0xa2ee8: fmov      d8, d0
0xa2eec: mov       x0, x21
0xa2ef0: bl        #0xab994 ; _objc_release
0xa2ef4: fmov      d0, #1.00000000
0xa2ef8: fcmp      d8, d0
0xa2efc: fcsel     d1, d0, d8, mi
0xa2f00: fdiv      d0, d0, d1
0xa2f04: ldr       x0, [x19, x26]
0xa2f08: bl        #0xb36a0 ; setBorderWidth:
0xa2f0c: adrp      x8, #0xf8000
0xa2f10: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa2f14: adrp      x8, #0xc5000
0xa2f18: ldr       d1, [x8, #0xa10]
0xa2f1c: fmov      d0, #1.00000000
0xa2f20: bl        #0xad560 ; colorWithWhite:alpha:
0xa2f24: mov       x29, x29
0xa2f28: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2f2c: mov       x21, x0
0xa2f30: bl        #0xab9b4 ; _objc_retainAutorelease
0xa2f34: bl        #0xabc20 ; CGColor
0xa2f38: mov       x2, x0
0xa2f3c: ldr       x0, [x19, x26]
0xa2f40: bl        #0xb3680 ; setBorderColor:
0xa2f44: mov       x0, x21
0xa2f48: bl        #0xab994 ; _objc_release
0xa2f4c: ldr       x0, [x23, #0xce0]
0xa2f50: bl        #0xad5a0 ; commit
0xa2f54: b         #0xa4830
0xa2f58: mov       x0, x19
0xa2f5c: bl        #0xb0a40 ; lgSpecularOpacityOverride
0xa2f60: mov       x29, x29
0xa2f64: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2f68: mov       x23, x0
0xa2f6c: cbz       x0, #0xa2f98
0xa2f70: mov       x0, x19
0xa2f74: bl        #0xb0a40 ; lgSpecularOpacityOverride
0xa2f78: mov       x29, x29
0xa2f7c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2f80: mov       x24, x0
0xa2f84: bl        #0xae620 ; doubleValue
0xa2f88: fmov      d13, d0
0xa2f8c: mov       x0, x24
0xa2f90: bl        #0xab994 ; _objc_release
0xa2f94: b         #0xa2fa0
0xa2f98: adrp      x8, #0xc5000
0xa2f9c: ldr       d13, [x8, #0xba0]
0xa2fa0: mov       x0, x23
0xa2fa4: bl        #0xab994 ; _objc_release
0xa2fa8: mov       x0, x19
0xa2fac: bl        #0xb0a40 ; lgSpecularOpacityOverride
0xa2fb0: mov       x29, x29
0xa2fb4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2fb8: mov       x23, x0
0xa2fbc: bl        #0xab994 ; _objc_release
0xa2fc0: cbz       x28, #0xa307c
0xa2fc4: cbnz      x23, #0xa307c
0xa2fc8: adrp      x8, #0xf8000
0xa2fcc: ldr       x0, [x8, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0xa2fd0: ldr       x2, [x28, #0x10] ; ref 'FolderIcon'
0xa2fd4: bl        #0xb7ee0 ; stringWithUTF8String:
0xa2fd8: mov       x29, x29
0xa2fdc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa2fe0: mov       x23, x0
0xa2fe4: bl        #0xb0800 ; length
0xa2fe8: cbz       x0, #0xa302c
0xa2fec: adrp      x2, #0xe6000
0xa2ff0: add       x2, x2, #0x208 ; CFSTR '.SpecularOpacity'
0xa2ff4: mov       x0, x23
0xa2ff8: bl        #0xb7da0 ; stringByAppendingString:
0xa2ffc: mov       x29, x29
0xa3000: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3004: mov       x25, x0
0xa3008: bl        #0x9ffdc ; _LGGlassPreferenceValue
0xa300c: mov       x29, x29
0xa3010: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3014: bl        #0xab9a4 ; _objc_retain
0xa3018: mov       x24, x0
0xa301c: bl        #0xab994 ; _objc_release
0xa3020: mov       x0, x25
0xa3024: bl        #0xab994 ; _objc_release
0xa3028: b         #0xa3030
0xa302c: mov       x24, #0
0xa3030: adrp      x8, #0xf5000
0xa3034: ldr       x1, [x8, #0xe08] ; ref 'doubleValue'
0xa3038: mov       x0, x24
0xa303c: bl        #0xab984 ; _objc_opt_respondsToSelector
0xa3040: tbz       w0, #0, #0xa3054
0xa3044: mov       x0, x24
0xa3048: bl        #0xae620 ; doubleValue
0xa304c: fmov      d13, d0
0xa3050: b         #0xa306c
0xa3054: ldr       s0, [x28, #0x30]
0xa3058: adrp      x8, #0xc5000
0xa305c: ldr       s1, [x8, #0xbbc]
0xa3060: fcmp      s0, s1
0xa3064: b.le      #0xa306c
0xa3068: fcvt      d13, s0
0xa306c: mov       x0, x24
0xa3070: bl        #0xab994 ; _objc_release
0xa3074: mov       x0, x23
0xa3078: bl        #0xab994 ; _objc_release
0xa307c: fmov      d0, #1.00000000
0xa3080: fminnm    d9, d13, d0
0xa3084: movi      d10, #0000000000000000
0xa3088: mov       x0, x19
0xa308c: bl        #0xb9660 ; window
0xa3090: mov       x29, x29
0xa3094: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3098: mov       x23, x0
0xa309c: bl        #0xb2e40 ; screen
0xa30a0: mov       x29, x29
0xa30a4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa30a8: mov       x24, x0
0xa30ac: bl        #0xb2e20 ; scale
0xa30b0: fcmp      d0, #0.0
0xa30b4: adrp      x8, #0xf8000
0xa30b8: b.ne      #0xa30e4
0xa30bc: ldr       x0, [x8, #0xf40] ; ('sym', '_OBJC_CLASS_$_UIScreen')
0xa30c0: bl        #0xb0f00 ; mainScreen
0xa30c4: mov       x29, x29
0xa30c8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa30cc: mov       x25, x0
0xa30d0: bl        #0xb2e20 ; scale
0xa30d4: fmov      d13, d0
0xa30d8: mov       x0, x25
0xa30dc: bl        #0xab994 ; _objc_release
0xa30e0: b         #0xa30e8
0xa30e4: fmov      d13, d0
0xa30e8: fmaxnm    d0, d9, d10
0xa30ec: str       d0, [sp, #0x40]
0xa30f0: mov       x0, x24
0xa30f4: bl        #0xab994 ; _objc_release
0xa30f8: mov       x0, x23
0xa30fc: bl        #0xab994 ; _objc_release
0xa3100: adrp      x8, #0xf9000
0xa3104: ldrsw     x26, [x8, #0xaa0]
0xa3108: ldrb      w8, [x19, x26]
0xa310c: adrp      x9, #0xc5000
0xa3110: adrp      x25, #0xf9000
0xa3114: adrp      x28, #0xf9000
0xa3118: adrp      x24, #0xf9000
0xa311c: adrp      x23, #0xf9000
0xa3120: adrp      x10, #0xf9000
0xa3124: adrp      x22, #0xf9000
0xa3128: cmp       w8, #1
0xa312c: b.ne      #0xa327c
0xa3130: ldr       x8, [sp, #0x50]
0xa3134: ldr       x8, [x19, x8]
0xa3138: cbz       x8, #0xa327c
0xa313c: adrp      x8, #0xf9000
0xa3140: ldrsw     x8, [x8, #0xa70]
0xa3144: ldr       d0, [x19, x8]
0xa3148: ldr       d1, [sp, #0x40]
0xa314c: fabd      d1, d0, d1
0xa3150: ldr       d0, [x9, #0x968]
0xa3154: fcmp      d1, d0
0xa3158: b.pl      #0xa327c
0xa315c: ldrsw     x8, [x25, #0xac8] ; class �
0xa3160: ldr       x8, [x19, x8]
0xa3164: cmp       x8, #2
0xa3168: b.ne      #0xa327c
0xa316c: ldrsw     x8, [x28, #0xacc]
0xa3170: ldr       d1, [x19, x8]
0xa3174: ldr       d2, [sp, #0x40]
0xa3178: fabd      d1, d2, d1
0xa317c: fcmp      d1, d0
0xa3180: b.pl      #0xa327c
0xa3184: ldrsw     x8, [x24, #0xad0]
0xa3188: ldr       d1, [x19, x8]
0xa318c: fabd      d1, d12, d1
0xa3190: fcmp      d1, d0
0xa3194: b.pl      #0xa327c
0xa3198: ldrsw     x8, [x23, #0xad4] ; class #��O���{��C
0xa319c: ldr       d0, [x19, x8]
0xa31a0: fcmp      d13, d0
0xa31a4: b.ne      #0xa327c
0xa31a8: mov       x0, x19
0xa31ac: bl        #0xacf00 ; bounds
0xa31b0: adrp      x8, #0xf9000
0xa31b4: ldrsw     x8, [x8, #0xad8] ; ref '__objc_stubs'
0xa31b8: add       x8, x19, x8
0xa31bc: ldp       d4, d5, [x8]
0xa31c0: ldp       d6, d7, [x8, #0x10]
0xa31c4: bl        #0xab104 ; _CGRectEqualToRect
0xa31c8: adrp      x10, #0xf9000
0xa31cc: cbz       w0, #0xa327c
0xa31d0: adrp      x8, #0xf9000
0xa31d4: ldrsw     x8, [x8, #0xadc]
0xa31d8: add       x8, x19, x8
0xa31dc: ldp       d4, d5, [x8]
0xa31e0: ldp       d6, d7, [x8, #0x10]
0xa31e4: fmov      d0, d11
0xa31e8: fmov      d1, d14
0xa31ec: fmov      d2, d15
0xa31f0: fmov      d3, d8
0xa31f4: bl        #0xab104 ; _CGRectEqualToRect
0xa31f8: adrp      x10, #0xf9000
0xa31fc: cbz       w0, #0xa327c
0xa3200: mov       x0, x19
0xa3204: bl        #0xb0680 ; layer
0xa3208: mov       x29, x29
0xa320c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3210: str       x0, [sp, #0x18]
0xa3214: bl        #0xadd20 ; cornerCurve
0xa3218: mov       x29, x29
0xa321c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3220: str       x0, [sp, #8]
0xa3224: ldrsw     x8, [x22, #0xae0] ; ref '__TEXT'
0xa3228: ldr       x2, [x19, x8]
0xa322c: bl        #0xb01e0 ; isEqualToString:
0xa3230: str       w0, [sp, #0x10]
0xa3234: ldr       x0, [sp, #8]
0xa3238: bl        #0xab994 ; _objc_release
0xa323c: ldr       x0, [sp, #0x18]
0xa3240: bl        #0xab994 ; _objc_release
0xa3244: adrp      x10, #0xf9000
0xa3248: ldr       w8, [sp, #0x10]
0xa324c: cbz       w8, #0xa327c
0xa3250: ldr       x8, [sp, #0x50]
0xa3254: ldr       x0, [x19, x8]
0xa3258: mov       w2, #0
0xa325c: bl        #0xb4940 ; setHidden:
0xa3260: ldr       x8, [sp, #0x58]
0xa3264: ldr       x0, [x19, x8]
0xa3268: mov       w2, #1
0xa326c: bl        #0xb4940 ; setHidden:
0xa3270: adrp      x8, #0xf8000
0xa3274: ldr       x0, [x8, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa3278: b         #0xa2f50
0xa327c: mov       w8, #1
0xa3280: strb      w8, [x19, x26]
0xa3284: ldrsw     x8, [x25, #0xac8] ; class �
0xa3288: mov       w9, #2
0xa328c: str       x9, [x19, x8]
0xa3290: ldrsw     x8, [x28, #0xacc]
0xa3294: ldr       d0, [sp, #0x40]
0xa3298: str       d0, [x19, x8]
0xa329c: ldrsw     x8, [x24, #0xad0]
0xa32a0: str       d12, [x19, x8]
0xa32a4: ldrsw     x8, [x23, #0xad4] ; class #��O���{��C
0xa32a8: str       d13, [x19, x8]
0xa32ac: ldrsw     x8, [x10, #0xad8] ; ref '__objc_stubs'
0xa32b0: mov       x24, x22
0xa32b4: add       x22, x19, x8
0xa32b8: mov       x0, x19
0xa32bc: bl        #0xacf00 ; bounds
0xa32c0: stp       d0, d1, [x22]
0xa32c4: stp       d2, d3, [x22, #0x10]
0xa32c8: adrp      x8, #0xf9000
0xa32cc: ldrsw     x8, [x8, #0xadc]
0xa32d0: add       x8, x19, x8
0xa32d4: stp       d11, d14, [x8]
0xa32d8: stp       d15, d8, [x8, #0x10]
0xa32dc: mov       x0, x19
0xa32e0: bl        #0xb0680 ; layer
0xa32e4: mov       x29, x29
0xa32e8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa32ec: mov       x23, x0
0xa32f0: bl        #0xadd20 ; cornerCurve
0xa32f4: mov       x29, x29
0xa32f8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa32fc: ldrsw     x9, [x24, #0xae0] ; ref '__TEXT'
0xa3300: ldr       x8, [x19, x9]
0xa3304: str       x0, [x19, x9]
0xa3308: mov       x0, x8
0xa330c: bl        #0xab994 ; _objc_release
0xa3310: mov       x0, x23
0xa3314: bl        #0xab994 ; _objc_release
0xa3318: ldr       x25, [sp, #0x50]
0xa331c: ldr       x8, [x19, x25]
0xa3320: adrp      x26, #0xf9000
0xa3324: adrp      x28, #0xf8000
0xa3328: ldr       x22, [sp, #0x38]
0xa332c: cbnz      x8, #0xa3474
0xa3330: adrp      x8, #0xf8000
0xa3334: ldr       x0, [x8, #0xe90] ; ('sym', '_OBJC_CLASS_$_CAGradientLayer')
0xa3338: bl        #0xb0680 ; layer
0xa333c: mov       x29, x29
0xa3340: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3344: ldr       x8, [x19, x25]
0xa3348: str       x0, [x19, x25]
0xa334c: mov       x0, x8
0xa3350: bl        #0xab994 ; _objc_release
0xa3354: ldr       x0, [x19, x25]
0xa3358: fmov      d0, #2.00000000
0xa335c: bl        #0xb7540 ; setZPosition:
0xa3360: ldr       x0, [x19, x25]
0xa3364: adrp      x2, #0xe7000
0xa3368: add       x2, x2, #0x890
0xa336c: bl        #0xb5140 ; setLocations:
0xa3370: adrp      x8, #0xf8000
0xa3374: ldr       x0, [x8, #0xcf0] ; ('sym', '_OBJC_CLASS_$_CAShapeLayer')
0xa3378: bl        #0xb0680 ; layer
0xa337c: mov       x29, x29
0xa3380: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3384: ldrsw     x24, [x26, #0xae4]
0xa3388: ldr       x8, [x19, x24]
0xa338c: str       x0, [x19, x24]
0xa3390: mov       x0, x8
0xa3394: bl        #0xab994 ; _objc_release
0xa3398: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa339c: bl        #0xad2e0 ; clearColor
0xa33a0: mov       x29, x29
0xa33a4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa33a8: mov       x23, x0
0xa33ac: bl        #0xab9b4 ; _objc_retainAutorelease
0xa33b0: bl        #0xabc20 ; CGColor
0xa33b4: mov       x2, x0
0xa33b8: ldr       x0, [x19, x24]
0xa33bc: bl        #0xb34e0 ; setBackgroundColor:
0xa33c0: mov       x0, x23
0xa33c4: bl        #0xab994 ; _objc_release
0xa33c8: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa33cc: bl        #0xacde0 ; blackColor
0xa33d0: mov       x29, x29
0xa33d4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa33d8: mov       x23, x0
0xa33dc: bl        #0xab9b4 ; _objc_retainAutorelease
0xa33e0: bl        #0xabc20 ; CGColor
0xa33e4: mov       x2, x0
0xa33e8: ldr       x0, [x19, x24]
0xa33ec: bl        #0xb3680 ; setBorderColor:
0xa33f0: mov       x0, x23
0xa33f4: bl        #0xab994 ; _objc_release
0xa33f8: ldr       x0, [x19, x24]
0xa33fc: fmov      d0, #1.00000000
0xa3400: bl        #0xb36a0 ; setBorderWidth:
0xa3404: ldr       x2, [x19, x24]
0xa3408: ldr       x0, [x19, x25]
0xa340c: bl        #0xb51a0 ; setMask:
0xa3410: mov       x0, x19
0xa3414: bl        #0xb0680 ; layer
0xa3418: mov       x29, x29
0xa341c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3420: mov       x23, x0
0xa3424: ldr       x2, [x19, x25]
0xa3428: bl        #0xac260 ; addSublayer:
0xa342c: mov       x0, x23
0xa3430: bl        #0xab994 ; _objc_release
0xa3434: mov       x0, x19
0xa3438: bl        #0xb14a0 ; newSpecularCenterGlowLayer
0xa343c: ldr       x8, [x19, x22]
0xa3440: str       x0, [x19, x22]
0xa3444: mov       x0, x8
0xa3448: bl        #0xab994 ; _objc_release
0xa344c: mov       x0, x19
0xa3450: bl        #0xb0680 ; layer
0xa3454: mov       x29, x29
0xa3458: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa345c: mov       x23, x0
0xa3460: ldr       x2, [x19, x22]
0xa3464: ldr       x3, [x19, x25]
0xa3468: bl        #0xafde0 ; insertSublayer:above:
0xa346c: mov       x0, x23
0xa3470: bl        #0xab994 ; _objc_release
0xa3474: str       d12, [sp, #0x20]
0xa3478: ldr       x22, [sp, #0x58]
0xa347c: cbz       w21, #0xa3a68
0xa3480: ldr       x8, [x19, x27]
0xa3484: cbnz      x8, #0xa3704
0xa3488: adrp      x8, #0xf8000
0xa348c: ldr       x0, [x8, #0xe90] ; ('sym', '_OBJC_CLASS_$_CAGradientLayer')
0xa3490: bl        #0xb0680 ; layer
0xa3494: mov       x29, x29
0xa3498: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa349c: ldr       x8, [x19, x27]
0xa34a0: str       x0, [x19, x27]
0xa34a4: mov       x0, x8
0xa34a8: bl        #0xab994 ; _objc_release
0xa34ac: ldr       x0, [x19, x27]
0xa34b0: fmov      d0, #1.00000000
0xa34b4: bl        #0xb7540 ; setZPosition:
0xa34b8: ldr       x0, [x19, x27]
0xa34bc: adrp      x2, #0xe7000
0xa34c0: add       x2, x2, #0x8a8
0xa34c4: bl        #0xb5140 ; setLocations:
0xa34c8: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa34cc: adrp      x8, #0xc5000
0xa34d0: ldr       d1, [x8, #0xa98]
0xa34d4: movi      d0, #0000000000000000
0xa34d8: bl        #0xad560 ; colorWithWhite:alpha:
0xa34dc: mov       x29, x29
0xa34e0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa34e4: mov       x22, x0
0xa34e8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa34ec: bl        #0xabc20 ; CGColor
0xa34f0: stur      x0, [x29, #-0xd0]
0xa34f4: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa34f8: adrp      x8, #0xc5000
0xa34fc: ldr       d12, [x8, #0xf20]
0xa3500: movi      d0, #0000000000000000
0xa3504: fmov      d1, d12
0xa3508: bl        #0xad560 ; colorWithWhite:alpha:
0xa350c: mov       x29, x29
0xa3510: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3514: mov       x26, x0
0xa3518: bl        #0xab9b4 ; _objc_retainAutorelease
0xa351c: bl        #0xabc20 ; CGColor
0xa3520: stur      x0, [x29, #-0xc8]
0xa3524: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3528: adrp      x8, #0xc5000
0xa352c: ldr       d13, [x8, #0xad0]
0xa3530: movi      d0, #0000000000000000
0xa3534: fmov      d1, d13
0xa3538: bl        #0xad560 ; colorWithWhite:alpha:
0xa353c: mov       x29, x29
0xa3540: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3544: str       x0, [sp, #0x18]
0xa3548: bl        #0xab9b4 ; _objc_retainAutorelease
0xa354c: bl        #0xabc20 ; CGColor
0xa3550: stur      x0, [x29, #-0xc0]
0xa3554: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3558: movi      d0, #0000000000000000
0xa355c: fmov      d1, d13
0xa3560: bl        #0xad560 ; colorWithWhite:alpha:
0xa3564: mov       x29, x29
0xa3568: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa356c: mov       x24, x0
0xa3570: bl        #0xab9b4 ; _objc_retainAutorelease
0xa3574: bl        #0xabc20 ; CGColor
0xa3578: stur      x0, [x29, #-0xb8]
0xa357c: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3580: movi      d0, #0000000000000000
0xa3584: fmov      d1, d12
0xa3588: bl        #0xad560 ; colorWithWhite:alpha:
0xa358c: mov       x29, x29
0xa3590: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3594: mov       x25, x0
0xa3598: bl        #0xab9b4 ; _objc_retainAutorelease
0xa359c: bl        #0xabc20 ; CGColor
0xa35a0: stur      x0, [x29, #-0xb0]
0xa35a4: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa35a8: adrp      x8, #0xc5000
0xa35ac: ldr       d1, [x8, #0xb50]
0xa35b0: movi      d0, #0000000000000000
0xa35b4: bl        #0xad560 ; colorWithWhite:alpha:
0xa35b8: mov       x29, x29
0xa35bc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa35c0: mov       x28, x0
0xa35c4: bl        #0xab9b4 ; _objc_retainAutorelease
0xa35c8: bl        #0xabc20 ; CGColor
0xa35cc: stur      x0, [x29, #-0xa8]
0xa35d0: adrp      x8, #0xf8000
0xa35d4: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0xa35d8: sub       x2, x29, #0xd0
0xa35dc: mov       w3, #6
0xa35e0: bl        #0xac8a0 ; arrayWithObjects:count:
0xa35e4: mov       x29, x29
0xa35e8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa35ec: mov       x23, x0
0xa35f0: ldr       x0, [x19, x27]
0xa35f4: mov       x2, x23
0xa35f8: bl        #0xb3960 ; setColors:
0xa35fc: mov       x0, x23
0xa3600: bl        #0xab994 ; _objc_release
0xa3604: mov       x0, x28
0xa3608: adrp      x28, #0xf8000
0xa360c: bl        #0xab994 ; _objc_release
0xa3610: mov       x0, x25
0xa3614: bl        #0xab994 ; _objc_release
0xa3618: mov       x0, x24
0xa361c: bl        #0xab994 ; _objc_release
0xa3620: ldr       x0, [sp, #0x18]
0xa3624: bl        #0xab994 ; _objc_release
0xa3628: mov       x0, x26
0xa362c: bl        #0xab994 ; _objc_release
0xa3630: mov       x0, x22
0xa3634: bl        #0xab994 ; _objc_release
0xa3638: adrp      x8, #0xf8000
0xa363c: ldr       x0, [x8, #0xcf0] ; ('sym', '_OBJC_CLASS_$_CAShapeLayer')
0xa3640: bl        #0xb0680 ; layer
0xa3644: mov       x29, x29
0xa3648: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa364c: adrp      x8, #0xf9000
0xa3650: ldrsw     x24, [x8, #0xae8]
0xa3654: ldr       x8, [x19, x24]
0xa3658: str       x0, [x19, x24]
0xa365c: mov       x0, x8
0xa3660: bl        #0xab994 ; _objc_release
0xa3664: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3668: bl        #0xad2e0 ; clearColor
0xa366c: mov       x29, x29
0xa3670: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3674: mov       x23, x0
0xa3678: bl        #0xab9b4 ; _objc_retainAutorelease
0xa367c: bl        #0xabc20 ; CGColor
0xa3680: mov       x2, x0
0xa3684: ldr       x0, [x19, x24]
0xa3688: bl        #0xb34e0 ; setBackgroundColor:
0xa368c: mov       x0, x23
0xa3690: bl        #0xab994 ; _objc_release
0xa3694: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3698: bl        #0xb93e0 ; whiteColor
0xa369c: mov       x29, x29
0xa36a0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa36a4: mov       x23, x0
0xa36a8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa36ac: bl        #0xabc20 ; CGColor
0xa36b0: mov       x2, x0
0xa36b4: ldr       x0, [x19, x24]
0xa36b8: bl        #0xb3680 ; setBorderColor:
0xa36bc: mov       x0, x23
0xa36c0: bl        #0xab994 ; _objc_release
0xa36c4: ldr       x0, [x19, x24]
0xa36c8: adrp      x8, #0xc7000
0xa36cc: ldr       d0, [x8, #0x948]
0xa36d0: bl        #0xb36a0 ; setBorderWidth:
0xa36d4: ldr       x2, [x19, x24]
0xa36d8: ldr       x0, [x19, x27]
0xa36dc: bl        #0xb51a0 ; setMask:
0xa36e0: mov       x0, x19
0xa36e4: bl        #0xb0680 ; layer
0xa36e8: mov       x29, x29
0xa36ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa36f0: mov       x23, x0
0xa36f4: ldr       x2, [x19, x27]
0xa36f8: bl        #0xac260 ; addSublayer:
0xa36fc: mov       x0, x23
0xa3700: bl        #0xab994 ; _objc_release
0xa3704: ldr       x24, [sp, #0x30]
0xa3708: ldr       x8, [x19, x24]
0xa370c: cbnz      x8, #0xa3854
0xa3710: adrp      x22, #0xf8000
0xa3714: ldr       x0, [x22, #0xe90] ; ('sym', '_OBJC_CLASS_$_CAGradientLayer')
0xa3718: bl        #0xb0680 ; layer
0xa371c: mov       x29, x29
0xa3720: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3724: ldr       x8, [x19, x24]
0xa3728: str       x0, [x19, x24]
0xa372c: mov       x0, x8
0xa3730: bl        #0xab994 ; _objc_release
0xa3734: ldr       x0, [x19, x24]
0xa3738: fmov      d0, #1.00000000
0xa373c: bl        #0xb7540 ; setZPosition:
0xa3740: ldr       x0, [x19, x24]
0xa3744: fmov      d0, #0.50000000
0xa3748: movi      d1, #0000000000000000
0xa374c: bl        #0xb67c0 ; setStartPoint:
0xa3750: ldr       x0, [x19, x24]
0xa3754: fmov      d0, #0.50000000
0xa3758: fmov      d1, #1.00000000
0xa375c: bl        #0xb4260 ; setEndPoint:
0xa3760: ldr       x0, [x19, x24]
0xa3764: mov       w2, #1
0xa3768: bl        #0xb5200 ; setMasksToBounds:
0xa376c: ldr       x0, [x22, #0xe90] ; ('sym', '_OBJC_CLASS_$_CAGradientLayer')
0xa3770: bl        #0xb0680 ; layer
0xa3774: mov       x29, x29
0xa3778: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa377c: adrp      x8, #0xf9000
0xa3780: ldrsw     x25, [x8, #0xaec]
0xa3784: ldr       x8, [x19, x25]
0xa3788: str       x0, [x19, x25]
0xa378c: mov       x0, x8
0xa3790: bl        #0xab994 ; _objc_release
0xa3794: ldr       x0, [x19, x25]
0xa3798: movi      d0, #0000000000000000
0xa379c: fmov      d1, #0.50000000
0xa37a0: bl        #0xb67c0 ; setStartPoint:
0xa37a4: ldr       x0, [x19, x25]
0xa37a8: fmov      d0, #1.00000000
0xa37ac: fmov      d1, #0.50000000
0xa37b0: bl        #0xb4260 ; setEndPoint:
0xa37b4: ldr       x0, [x19, x25]
0xa37b8: adrp      x2, #0xe7000
0xa37bc: add       x2, x2, #0x8c0
0xa37c0: bl        #0xb5140 ; setLocations:
0xa37c4: adrp      x8, #0xf8000
0xa37c8: ldr       x0, [x8, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0xa37cc: mov       w2, #0xb
0xa37d0: bl        #0xac840 ; arrayWithCapacity:
0xa37d4: mov       x29, x29
0xa37d8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa37dc: mov       x23, x0
0xa37e0: mov       x22, #0
0xa37e4: adrp      x26, #0xc7000
0xa37e8: add       x26, x26, #0x990
0xa37ec: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa37f0: ldr       d1, [x26, x22]
0xa37f4: fmov      d0, #1.00000000
0xa37f8: bl        #0xad560 ; colorWithWhite:alpha:
0xa37fc: mov       x29, x29
0xa3800: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3804: mov       x24, x0
0xa3808: bl        #0xab9b4 ; _objc_retainAutorelease
0xa380c: bl        #0xabc20 ; CGColor
0xa3810: mov       x2, x0
0xa3814: mov       x0, x23
0xa3818: bl        #0xac1c0 ; addObject:
0xa381c: mov       x0, x24
0xa3820: bl        #0xab994 ; _objc_release
0xa3824: add       x22, x22, #8
0xa3828: cmp       x22, #0x58
0xa382c: b.ne      #0xa37ec
0xa3830: ldr       x0, [x19, x25]
0xa3834: mov       x2, x23
0xa3838: bl        #0xb3960 ; setColors:
0xa383c: ldr       x2, [x19, x25]
0xa3840: ldr       x24, [sp, #0x30]
0xa3844: ldr       x0, [x19, x24]
0xa3848: bl        #0xb51a0 ; setMask:
0xa384c: mov       x0, x23
0xa3850: bl        #0xab994 ; _objc_release
0xa3854: ldr       x8, [sp, #0x48]
0xa3858: ldr       x8, [x19, x8]
0xa385c: adrp      x25, #0xf9000
0xa3860: ldr       d12, [sp, #0x40]
0xa3864: cbnz      x8, #0xa397c
0xa3868: adrp      x8, #0xf8000
0xa386c: ldr       x0, [x8, #0xe08] ; class LGVibranceView
0xa3870: bl        #0xab834 ; _objc_alloc
0xa3874: mov       x23, x0
0xa3878: mov       x0, x19
0xa387c: bl        #0xacf00 ; bounds
0xa3880: adrp      x8, #0xc7000
0xa3884: ldr       d4, [x8, #0x950]
0xa3888: fmov      d5, #1.00000000
0xa388c: mov       x0, x23
0xa3890: bl        #0xafbc0 ; initWithFrame:saturation:contrast:
0xa3894: ldr       x24, [sp, #0x48]
0xa3898: ldr       x8, [x19, x24]
0xa389c: str       x0, [x19, x24]
0xa38a0: mov       x0, x8
0xa38a4: bl        #0xab994 ; _objc_release
0xa38a8: ldr       x0, [x19, x24]
0xa38ac: adrp      x8, #0xc5000
0xa38b0: ldr       d0, [x8, #0xa00]
0xa38b4: bl        #0xb3700 ; setBrightness:
0xa38b8: ldr       x0, [x19, x24]
0xa38bc: fmov      d0, #0.50000000
0xa38c0: bl        #0xb37a0 ; setCaptureScale:
0xa38c4: ldr       x0, [x19, x24]
0xa38c8: bl        #0xb0680 ; layer
0xa38cc: mov       x29, x29
0xa38d0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa38d4: mov       x23, x0
0xa38d8: fmov      d0, #2.00000000
0xa38dc: bl        #0xb7540 ; setZPosition:
0xa38e0: mov       x0, x23
0xa38e4: bl        #0xab994 ; _objc_release
0xa38e8: ldr       x2, [x19, x24]
0xa38ec: mov       x0, x19
0xa38f0: bl        #0xac280 ; addSubview:
0xa38f4: adrp      x22, #0xf8000
0xa38f8: ldr       x0, [x22, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0xa38fc: bl        #0xb0680 ; layer
0xa3900: mov       x29, x29
0xa3904: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3908: ldrsw     x23, [x25, #0xaf0]
0xa390c: ldr       x8, [x19, x23]
0xa3910: str       x0, [x19, x23]
0xa3914: mov       x0, x8
0xa3918: bl        #0xab994 ; _objc_release
0xa391c: ldr       x23, [x19, x23]
0xa3920: ldr       x0, [x19, x24]
0xa3924: bl        #0xb0680 ; layer
0xa3928: mov       x29, x29
0xa392c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3930: mov       x24, x0
0xa3934: mov       x2, x23
0xa3938: bl        #0xb51a0 ; setMask:
0xa393c: mov       x0, x24
0xa3940: ldr       x24, [sp, #0x30]
0xa3944: bl        #0xab994 ; _objc_release
0xa3948: ldr       x0, [x22, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0xa394c: bl        #0xb0680 ; layer
0xa3950: mov       x29, x29
0xa3954: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3958: adrp      x8, #0xf9000
0xa395c: ldrsw     x22, [x8, #0xaf4]
0xa3960: ldr       x8, [x19, x22]
0xa3964: str       x0, [x19, x22]
0xa3968: mov       x0, x8
0xa396c: bl        #0xab994 ; _objc_release
0xa3970: ldr       x0, [x19, x22]
0xa3974: fmov      d0, #1.00000000
0xa3978: bl        #0xb3b60 ; setContentsScale:
0xa397c: ldr       x0, [x19, x24]
0xa3980: bl        #0xb8040 ; superlayer
0xa3984: mov       x29, x29
0xa3988: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa398c: mov       x23, x0
0xa3990: mov       x26, x24
0xa3994: ldrsw     x24, [x25, #0xaf0]
0xa3998: ldr       x22, [x19, x24]
0xa399c: bl        #0xab994 ; _objc_release
0xa39a0: cmp       x23, x22
0xa39a4: b.eq      #0xa39bc
0xa39a8: ldr       x0, [x19, x26]
0xa39ac: bl        #0xb27e0 ; removeFromSuperlayer
0xa39b0: ldr       x0, [x19, x24]
0xa39b4: ldr       x2, [x19, x26]
0xa39b8: bl        #0xac260 ; addSublayer:
0xa39bc: mov       x0, x19
0xa39c0: bl        #0xacf00 ; bounds
0xa39c4: ldr       x22, [sp, #0x48]
0xa39c8: ldr       x0, [x19, x22]
0xa39cc: bl        #0xb4580 ; setFrame:
0xa39d0: ldr       x0, [x19, x22]
0xa39d4: bl        #0xb0680 ; layer
0xa39d8: mov       x29, x29
0xa39dc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa39e0: mov       x23, x0
0xa39e4: movi      d0, #0000000000000000
0xa39e8: bl        #0xb3ca0 ; setCornerRadius:
0xa39ec: mov       x0, x23
0xa39f0: bl        #0xab994 ; _objc_release
0xa39f4: mov       x0, x19
0xa39f8: bl        #0xacf00 ; bounds
0xa39fc: ldr       x0, [x19, x24]
0xa3a00: bl        #0xb4580 ; setFrame:
0xa3a04: ldr       x25, [sp, #0x50]
0xa3a08: ldr       x0, [x19, x25]
0xa3a0c: bl        #0xb8040 ; superlayer
0xa3a10: mov       x29, x29
0xa3a14: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3a18: mov       x23, x0
0xa3a1c: ldr       x22, [x19, x24]
0xa3a20: bl        #0xab994 ; _objc_release
0xa3a24: cmp       x23, x22
0xa3a28: b.eq      #0xa3a40
0xa3a2c: ldr       x0, [x19, x25]
0xa3a30: bl        #0xb27e0 ; removeFromSuperlayer
0xa3a34: ldr       x0, [x19, x24]
0xa3a38: ldr       x2, [x19, x25]
0xa3a3c: bl        #0xac260 ; addSublayer:
0xa3a40: adrp      x8, #0xf9000
0xa3a44: ldrsw     x8, [x8, #0xaf4]
0xa3a48: ldr       x2, [x19, x8]
0xa3a4c: adrp      x8, #0xf9000
0xa3a50: ldrsw     x8, [x8, #0xaec]
0xa3a54: ldr       x0, [x19, x8]
0xa3a58: bl        #0xb51a0 ; setMask:
0xa3a5c: ldr       x22, [sp, #0x58]
0xa3a60: adrp      x26, #0xf9000
0xa3a64: b         #0xa3ad4
0xa3a68: ldr       x0, [x19, x25]
0xa3a6c: bl        #0xb8040 ; superlayer
0xa3a70: mov       x29, x29
0xa3a74: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3a78: mov       x23, x0
0xa3a7c: mov       x0, x19
0xa3a80: bl        #0xb0680 ; layer
0xa3a84: mov       x29, x29
0xa3a88: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3a8c: mov       x24, x0
0xa3a90: bl        #0xab994 ; _objc_release
0xa3a94: mov       x0, x23
0xa3a98: bl        #0xab994 ; _objc_release
0xa3a9c: cmp       x23, x24
0xa3aa0: ldr       d12, [sp, #0x40]
0xa3aa4: b.eq      #0xa3ad4
0xa3aa8: ldr       x0, [x19, x25]
0xa3aac: bl        #0xb27e0 ; removeFromSuperlayer
0xa3ab0: mov       x0, x19
0xa3ab4: bl        #0xb0680 ; layer
0xa3ab8: mov       x29, x29
0xa3abc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3ac0: mov       x23, x0
0xa3ac4: ldr       x2, [x19, x25]
0xa3ac8: bl        #0xac260 ; addSublayer:
0xa3acc: mov       x0, x23
0xa3ad0: bl        #0xab994 ; _objc_release
0xa3ad4: adrp      x8, #0xf9000
0xa3ad8: ldrsw     x25, [x8, #0xa70]
0xa3adc: ldr       d0, [x19, x25]
0xa3ae0: fabd      d13, d0, d12
0xa3ae4: adrp      x8, #0xc5000
0xa3ae8: ldr       d0, [x8, #0x968]
0xa3aec: str       d0, [sp, #0x48]
0xa3af0: fcmp      d13, d0
0xa3af4: b.le      #0xa3b0c
0xa3af8: ldr       x8, [sp, #0x50]
0xa3afc: ldr       x0, [x19, x8]
0xa3b00: adrp      x2, #0xe7000
0xa3b04: add       x2, x2, #0x8d8
0xa3b08: bl        #0xb5140 ; setLocations:
0xa3b0c: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3b10: bl        #0xb93e0 ; whiteColor
0xa3b14: mov       x29, x29
0xa3b18: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3b1c: mov       x23, x0
0xa3b20: bl        #0xab9b4 ; _objc_retainAutorelease
0xa3b24: bl        #0xabc20 ; CGColor
0xa3b28: mov       x2, x0
0xa3b2c: ldrsw     x28, [x26, #0xae4]
0xa3b30: ldr       x0, [x19, x28]
0xa3b34: bl        #0xb3680 ; setBorderColor:
0xa3b38: mov       x0, x23
0xa3b3c: bl        #0xab994 ; _objc_release
0xa3b40: ldr       x0, [x19, x28]
0xa3b44: fmov      d9, #1.00000000
0xa3b48: fmov      d0, #1.00000000
0xa3b4c: bl        #0xb36a0 ; setBorderWidth:
0xa3b50: ldr       d0, [sp, #0x48]
0xa3b54: fcmp      d13, d0
0xa3b58: b.le      #0xa3c20
0xa3b5c: str       x27, [sp, #0x10]
0xa3b60: adrp      x22, #0xc7000
0xa3b64: add       x22, x22, #0xa38
0xa3b68: adrp      x24, #0xc7000
0xa3b6c: add       x24, x24, #0x9e8
0xa3b70: adrp      x8, #0xf8000
0xa3b74: ldr       x0, [x8, #0xd40] ; ('sym', '_OBJC_CLASS_$_NSMutableArray')
0xa3b78: mov       w2, #0xa
0xa3b7c: bl        #0xac840 ; arrayWithCapacity:
0xa3b80: mov       x29, x29
0xa3b84: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3b88: mov       x23, x0
0xa3b8c: mov       x26, #0
0xa3b90: cmp       w21, #0
0xa3b94: csel      x22, x24, x22, ne
0xa3b98: adrp      x8, #0xc7000
0xa3b9c: ldr       d0, [x8, #0x958]
0xa3ba0: fcsel     d10, d0, d9, ne
0xa3ba4: adrp      x27, #0xf8000
0xa3ba8: ldr       d0, [x22, x26]
0xa3bac: fmul      d0, d12, d0
0xa3bb0: fmul      d0, d10, d0
0xa3bb4: fcmp      d0, d9
0xa3bb8: fcsel     d1, d9, d0, gt
0xa3bbc: ldr       x0, [x27, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa3bc0: fmov      d0, #1.00000000
0xa3bc4: bl        #0xad560 ; colorWithWhite:alpha:
0xa3bc8: mov       x29, x29
0xa3bcc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3bd0: mov       x24, x0
0xa3bd4: bl        #0xab9b4 ; _objc_retainAutorelease
0xa3bd8: bl        #0xabc20 ; CGColor
0xa3bdc: mov       x2, x0
0xa3be0: mov       x0, x23
0xa3be4: bl        #0xac1c0 ; addObject:
0xa3be8: mov       x0, x24
0xa3bec: bl        #0xab994 ; _objc_release
0xa3bf0: add       x26, x26, #8
0xa3bf4: cmp       x26, #0x50
0xa3bf8: b.ne      #0xa3ba8
0xa3bfc: ldr       x8, [sp, #0x50]
0xa3c00: ldr       x0, [x19, x8]
0xa3c04: mov       x2, x23
0xa3c08: bl        #0xb3960 ; setColors:
0xa3c0c: str       d12, [x19, x25]
0xa3c10: mov       x0, x23
0xa3c14: bl        #0xab994 ; _objc_release
0xa3c18: ldr       x27, [sp, #0x10]
0xa3c1c: ldr       x22, [sp, #0x58]
0xa3c20: ldr       x25, [sp, #0x50]
0xa3c24: ldr       x0, [x19, x25]
0xa3c28: mov       w2, #0
0xa3c2c: bl        #0xb4940 ; setHidden:
0xa3c30: mov       x0, x19
0xa3c34: bl        #0xb9660 ; window
0xa3c38: mov       x29, x29
0xa3c3c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3c40: mov       x23, x0
0xa3c44: bl        #0xb2e40 ; screen
0xa3c48: mov       x29, x29
0xa3c4c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3c50: mov       x24, x0
0xa3c54: bl        #0xb2e20 ; scale
0xa3c58: fcmp      d0, #0.0
0xa3c5c: str       d13, [sp, #0x18]
0xa3c60: b.ne      #0xa3c94
0xa3c64: adrp      x8, #0xf8000
0xa3c68: ldr       x0, [x8, #0xf40] ; ('sym', '_OBJC_CLASS_$_UIScreen')
0xa3c6c: bl        #0xb0f00 ; mainScreen
0xa3c70: mov       x29, x29
0xa3c74: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3c78: mov       x25, x0
0xa3c7c: bl        #0xb2e20 ; scale
0xa3c80: fmov      d12, d0
0xa3c84: mov       x0, x25
0xa3c88: ldr       x25, [sp, #0x50]
0xa3c8c: bl        #0xab994 ; _objc_release
0xa3c90: b         #0xa3c98
0xa3c94: fmov      d12, d0
0xa3c98: mov       x0, x24
0xa3c9c: bl        #0xab994 ; _objc_release
0xa3ca0: mov       x0, x23
0xa3ca4: bl        #0xab994 ; _objc_release
0xa3ca8: fmov      d0, #1.00000000
0xa3cac: fcmp      d12, d0
0xa3cb0: fcsel     d0, d0, d12, mi
0xa3cb4: fmov      d1, #0.50000000
0xa3cb8: fdiv      d9, d1, d0
0xa3cbc: fmov      d0, d11
0xa3cc0: fmov      d1, d14
0xa3cc4: fmov      d2, d15
0xa3cc8: fmov      d3, d8
0xa3ccc: bl        #0xab184 ; _CGRectGetWidth
0xa3cd0: fmov      d12, d0
0xa3cd4: fmov      d0, d11
0xa3cd8: fmov      d1, d14
0xa3cdc: fmov      d2, d15
0xa3ce0: fmov      d3, d8
0xa3ce4: bl        #0xab114 ; _CGRectGetHeight
0xa3ce8: fcmp      d12, d0
0xa3cec: fcsel     d0, d12, d0, mi
0xa3cf0: fmov      d1, #0.25000000
0xa3cf4: fmul      d0, d0, d1
0xa3cf8: fcmp      d9, d0
0xa3cfc: fcsel     d9, d9, d0, mi
0xa3d00: fmov      d0, d11
0xa3d04: fmov      d1, d14
0xa3d08: fmov      d2, d15
0xa3d0c: fmov      d3, d8
0xa3d10: fmov      d4, d9
0xa3d14: fmov      d5, d9
0xa3d18: bl        #0xab194 ; _CGRectInset
0xa3d1c: str       d14, [sp, #8]
0xa3d20: fmov      d14, d0
0xa3d24: str       d15, [sp, #0x58]
0xa3d28: fmov      d15, d1
0xa3d2c: fmov      d13, d2
0xa3d30: fmov      d12, d3
0xa3d34: ldr       x0, [x19, x25]
0xa3d38: bl        #0xb4580 ; setFrame:
0xa3d3c: ldr       x25, [sp, #0x38]
0xa3d40: ldr       x0, [x19, x25]
0xa3d44: fmov      d0, d14
0xa3d48: fmov      d1, d15
0xa3d4c: fmov      d2, d13
0xa3d50: fmov      d3, d12
0xa3d54: bl        #0xb4580 ; setFrame:
0xa3d58: ldr       x0, [x19, x22]
0xa3d5c: mov       w2, #1
0xa3d60: bl        #0xb4940 ; setHidden:
0xa3d64: str       d11, [sp, #0x50]
0xa3d68: ldr       d11, [sp, #0x20]
0xa3d6c: fcmp      d11, #0.0
0xa3d70: cset      w8, gt
0xa3d74: tst       w21, w8
0xa3d78: adrp      x8, #0xc7000
0xa3d7c: ldr       d0, [x8, #0x948]
0xa3d80: movi      d1, #0000000000000000
0xa3d84: str       d8, [sp, #0x10]
0xa3d88: str       d0, [sp]
0xa3d8c: fcsel     d8, d0, d1, ne
0xa3d90: fmov      d0, d14
0xa3d94: fmov      d1, d15
0xa3d98: fmov      d2, d13
0xa3d9c: fmov      d3, d12
0xa3da0: bl        #0xab184 ; _CGRectGetWidth
0xa3da4: fmov      d10, d0
0xa3da8: fmov      d0, d14
0xa3dac: fmov      d1, d15
0xa3db0: fmov      d2, d13
0xa3db4: fmov      d3, d12
0xa3db8: bl        #0xab114 ; _CGRectGetHeight
0xa3dbc: fcmp      d10, d0
0xa3dc0: fcsel     d0, d10, d0, mi
0xa3dc4: fmov      d1, #0.50000000
0xa3dc8: fmul      d0, d0, d1
0xa3dcc: fsub      d1, d11, d9
0xa3dd0: fadd      d1, d8, d1
0xa3dd4: movi      d2, #0000000000000000
0xa3dd8: fmaxnm    d1, d1, d2
0xa3ddc: fcmp      d0, d1
0xa3de0: fcsel     d9, d0, d1, mi
0xa3de4: fmov      d0, d14
0xa3de8: fmov      d1, d15
0xa3dec: fmov      d2, d13
0xa3df0: fmov      d3, d12
0xa3df4: bl        #0xab184 ; _CGRectGetWidth
0xa3df8: fmov      d10, d0
0xa3dfc: fmov      d0, d14
0xa3e00: fmov      d1, d15
0xa3e04: fmov      d2, d13
0xa3e08: fmov      d3, d12
0xa3e0c: bl        #0xab114 ; _CGRectGetHeight
0xa3e10: fmov      d3, d0
0xa3e14: ldr       x0, [x19, x28]
0xa3e18: movi      d0, #0000000000000000
0xa3e1c: movi      d1, #0000000000000000
0xa3e20: fmov      d2, d10
0xa3e24: bl        #0xb4580 ; setFrame:
0xa3e28: ldr       x0, [x19, x28]
0xa3e2c: fmov      d0, d9
0xa3e30: bl        #0xb3ca0 ; setCornerRadius:
0xa3e34: mov       x0, x19
0xa3e38: bl        #0xb0680 ; layer
0xa3e3c: mov       x29, x29
0xa3e40: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3e44: mov       x23, x0
0xa3e48: bl        #0xadd20 ; cornerCurve
0xa3e4c: mov       x29, x29
0xa3e50: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3e54: mov       x24, x0
0xa3e58: ldr       x0, [x19, x28]
0xa3e5c: mov       x2, x24
0xa3e60: bl        #0xb3c80 ; setCornerCurve:
0xa3e64: mov       x0, x24
0xa3e68: bl        #0xab994 ; _objc_release
0xa3e6c: mov       x0, x23
0xa3e70: bl        #0xab994 ; _objc_release
0xa3e74: ldr       x0, [x19, x28]
0xa3e78: fmov      d0, #1.00000000
0xa3e7c: bl        #0xb36a0 ; setBorderWidth:
0xa3e80: ldr       x0, [x19, x25]
0xa3e84: ldr       w2, [sp, #0x28]
0xa3e88: bl        #0xb4940 ; setHidden:
0xa3e8c: ldr       x0, [x19, x25]
0xa3e90: bl        #0xb0f60 ; mask
0xa3e94: mov       x29, x29
0xa3e98: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3e9c: mov       x22, x0
0xa3ea0: ldr       d0, [sp, #0x40]
0xa3ea4: fcvt      s0, d0
0xa3ea8: ldr       x0, [x19, x25]
0xa3eac: bl        #0xb5760 ; setOpacity:
0xa3eb0: ldr       x0, [x19, x28]
0xa3eb4: bl        #0xaef60 ; frame
0xa3eb8: mov       x0, x22
0xa3ebc: bl        #0xb4580 ; setFrame:
0xa3ec0: ldr       x0, [x19, x28]
0xa3ec4: bl        #0xadd40 ; cornerRadius
0xa3ec8: mov       x0, x22
0xa3ecc: bl        #0xb3ca0 ; setCornerRadius:
0xa3ed0: ldr       x0, [x19, x28]
0xa3ed4: bl        #0xadd20 ; cornerCurve
0xa3ed8: mov       x29, x29
0xa3edc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3ee0: mov       x23, x0
0xa3ee4: mov       x0, x22
0xa3ee8: mov       x2, x23
0xa3eec: bl        #0xb3c80 ; setCornerCurve:
0xa3ef0: mov       x0, x23
0xa3ef4: bl        #0xab994 ; _objc_release
0xa3ef8: fmov      d0, #1.00000000
0xa3efc: mov       x0, x22
0xa3f00: bl        #0xb36a0 ; setBorderWidth:
0xa3f04: adrp      x28, #0xf8000
0xa3f08: cbz       w21, #0xa47c8
0xa3f0c: ldr       x0, [x19, x27]
0xa3f10: mov       w2, #0
0xa3f14: bl        #0xb4940 ; setHidden:
0xa3f18: ldr       x0, [x19, x27]
0xa3f1c: fmov      s0, #0.75000000
0xa3f20: bl        #0xb5760 ; setOpacity:
0xa3f24: ldr       x0, [x19, x27]
0xa3f28: ldp       d11, d13, [sp, #0x50]
0xa3f2c: fmov      d0, d11
0xa3f30: ldp       d12, d8, [sp, #8]
0xa3f34: fmov      d1, d12
0xa3f38: fmov      d2, d13
0xa3f3c: fmov      d3, d8
0xa3f40: bl        #0xb4580 ; setFrame:
0xa3f44: fmov      d0, d11
0xa3f48: fmov      d1, d12
0xa3f4c: fmov      d2, d13
0xa3f50: fmov      d3, d8
0xa3f54: bl        #0xab184 ; _CGRectGetWidth
0xa3f58: fmov      d9, d0
0xa3f5c: fmov      d0, d11
0xa3f60: fmov      d1, d12
0xa3f64: fmov      d2, d13
0xa3f68: fmov      d3, d8
0xa3f6c: bl        #0xab114 ; _CGRectGetHeight
0xa3f70: fmov      d3, d0
0xa3f74: adrp      x8, #0xf9000
0xa3f78: ldrsw     x24, [x8, #0xae8]
0xa3f7c: ldr       x0, [x19, x24]
0xa3f80: movi      d0, #0000000000000000
0xa3f84: movi      d1, #0000000000000000
0xa3f88: fmov      d2, d9
0xa3f8c: bl        #0xb4580 ; setFrame:
0xa3f90: ldr       x0, [x19, x24]
0xa3f94: ldr       d10, [sp, #0x20]
0xa3f98: fmov      d0, d10
0xa3f9c: bl        #0xb3ca0 ; setCornerRadius:
0xa3fa0: mov       x0, x19
0xa3fa4: bl        #0xb0680 ; layer
0xa3fa8: mov       x29, x29
0xa3fac: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3fb0: mov       x21, x0
0xa3fb4: bl        #0xadd20 ; cornerCurve
0xa3fb8: mov       x29, x29
0xa3fbc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa3fc0: mov       x23, x0
0xa3fc4: ldr       x0, [x19, x24]
0xa3fc8: mov       x2, x23
0xa3fcc: bl        #0xb3c80 ; setCornerCurve:
0xa3fd0: mov       x0, x23
0xa3fd4: bl        #0xab994 ; _objc_release
0xa3fd8: mov       x0, x21
0xa3fdc: bl        #0xab994 ; _objc_release
0xa3fe0: ldr       x0, [x19, x24]
0xa3fe4: ldr       d0, [sp]
0xa3fe8: bl        #0xb36a0 ; setBorderWidth:
0xa3fec: ldr       x21, [sp, #0x30]
0xa3ff0: ldr       x0, [x19, x21]
0xa3ff4: mov       w2, #0
0xa3ff8: bl        #0xb4940 ; setHidden:
0xa3ffc: ldr       x0, [x19, x21]
0xa4000: bl        #0xacf00 ; bounds
0xa4004: str       d3, [sp, #0x38]
0xa4008: ldr       x0, [x19, x21]
0xa400c: fmov      d0, d11
0xa4010: fmov      d15, d12
0xa4014: fmov      d1, d12
0xa4018: fmov      d2, d13
0xa401c: fmov      d3, d8
0xa4020: bl        #0xb4580 ; setFrame:
0xa4024: ldr       x0, [x19, x21]
0xa4028: fmov      d0, d10
0xa402c: bl        #0xb3ca0 ; setCornerRadius:
0xa4030: adrp      x8, #0xdc000
0xa4034: ldr       x8, [x8, #0x908] ; ('sym', '_CGPointZero')
0xa4038: ldp       d12, d14, [x8]
0xa403c: adrp      x8, #0xf9000
0xa4040: ldrsw     x21, [x8, #0xaf4]
0xa4044: ldr       x0, [x19, x21]
0xa4048: bl        #0xaef60 ; frame
0xa404c: fmov      d4, d12
0xa4050: fmov      d5, d14
0xa4054: fmov      d6, d13
0xa4058: fmov      d7, d8
0xa405c: bl        #0xab104 ; _CGRectEqualToRect
0xa4060: fmov      d9, d13
0xa4064: cbz       w0, #0xa4078
0xa4068: ldr       x0, [x19, x21]
0xa406c: bl        #0xadd40 ; cornerRadius
0xa4070: fcmp      d0, d10
0xa4074: b.eq      #0xa4118
0xa4078: ldr       x0, [x19, x21]
0xa407c: fmov      d0, d12
0xa4080: fmov      d1, d14
0xa4084: fmov      d2, d9
0xa4088: fmov      d3, d8
0xa408c: bl        #0xb4580 ; setFrame:
0xa4090: ldr       x0, [x19, x21]
0xa4094: fmov      d0, d10
0xa4098: bl        #0xb3ca0 ; setCornerRadius:
0xa409c: adrp      x8, #0xc7000
0xa40a0: ldr       d0, [x8, #0x8a0]
0xa40a4: fmul      d0, d10, d0
0xa40a8: frintp    d0, d0
0xa40ac: fmov      d1, #8.00000000
0xa40b0: fadd      d0, d0, d1
0xa40b4: fmov      d6, #1.00000000
0xa40b8: fmov      d1, #2.00000000
0xa40bc: fmadd     d3, d0, d1, d6
0xa40c0: fcmp      d8, d3
0xa40c4: fcsel     d1, d3, d8, gt
0xa40c8: fdiv      d4, d0, d3
0xa40cc: movi      d7, #0000000000000000
0xa40d0: fcsel     d13, d4, d7, gt
0xa40d4: fdiv      d5, d6, d3
0xa40d8: fmov      d2, d10
0xa40dc: fcsel     d10, d5, d6, gt
0xa40e0: fcmp      d9, d3
0xa40e4: fcsel     d0, d3, d9, gt
0xa40e8: fcsel     d12, d4, d7, gt
0xa40ec: fcsel     d14, d5, d6, gt
0xa40f0: bl        #0xa4924
0xa40f4: mov       x2, x0
0xa40f8: ldr       x0, [x19, x21]
0xa40fc: bl        #0xb3b00 ; setContents:
0xa4100: ldr       x0, [x19, x21]
0xa4104: fmov      d0, d12
0xa4108: fmov      d1, d13
0xa410c: fmov      d2, d14
0xa4110: fmov      d3, d10
0xa4114: bl        #0xb3b20 ; setContentsCenter:
0xa4118: fmov      d0, d11
0xa411c: fmov      d1, d15
0xa4120: fmov      d2, d9
0xa4124: fmov      d3, d8
0xa4128: bl        #0xab184 ; _CGRectGetWidth
0xa412c: fmov      d12, d9
0xa4130: fmov      d9, d0
0xa4134: fmov      d0, d11
0xa4138: fmov      d1, d15
0xa413c: fmov      d2, d12
0xa4140: fmov      d3, d8
0xa4144: bl        #0xab114 ; _CGRectGetHeight
0xa4148: fmov      d3, d0
0xa414c: adrp      x8, #0xf9000
0xa4150: ldrsw     x8, [x8, #0xaec]
0xa4154: ldr       x0, [x19, x8]
0xa4158: movi      d0, #0000000000000000
0xa415c: movi      d1, #0000000000000000
0xa4160: fmov      d2, d9
0xa4164: bl        #0xb4580 ; setFrame:
0xa4168: fmov      d0, d11
0xa416c: fmov      d1, d15
0xa4170: fmov      d2, d12
0xa4174: fmov      d3, d8
0xa4178: bl        #0xab114 ; _CGRectGetHeight
0xa417c: ldr       d1, [sp, #0x18]
0xa4180: ldr       d2, [sp, #0x48]
0xa4184: fcmp      d1, d2
0xa4188: b.gt      #0xa4198
0xa418c: ldr       d1, [sp, #0x38]
0xa4190: fcmp      d1, d8
0xa4194: b.eq      #0xa442c
0xa4198: fmov      d9, #1.00000000
0xa419c: fcmp      d0, d9
0xa41a0: fcsel     d0, d9, d0, mi
0xa41a4: fmov      d1, #7.50000000
0xa41a8: fdiv      d0, d1, d0
0xa41ac: fmov      d1, #0.50000000
0xa41b0: fcmp      d0, d1
0xa41b4: fcsel     d8, d1, d0, gt
0xa41b8: adrp      x8, #0xe7000
0xa41bc: add       x8, x8, #0xe70
0xa41c0: str       x8, [sp, #0xe0]
0xa41c4: adrp      x21, #0xf8000
0xa41c8: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa41cc: adrp      x8, #0xc5000
0xa41d0: ldr       d10, [x8, #0x9c0]
0xa41d4: fmul      d0, d8, d10
0xa41d8: bl        #0xb16a0 ; numberWithDouble:
0xa41dc: mov       x29, x29
0xa41e0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa41e4: str       x0, [sp, #0x58]
0xa41e8: str       x0, [sp, #0xe8]
0xa41ec: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa41f0: fmov      d11, #0.25000000
0xa41f4: fmul      d0, d8, d11
0xa41f8: bl        #0xb16a0 ; numberWithDouble:
0xa41fc: mov       x29, x29
0xa4200: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4204: str       x0, [sp, #0x50]
0xa4208: str       x0, [sp, #0xf0]
0xa420c: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4210: adrp      x8, #0xc5000
0xa4214: ldr       d12, [x8, #0x8d0]
0xa4218: fmul      d0, d8, d12
0xa421c: bl        #0xb16a0 ; numberWithDouble:
0xa4220: mov       x29, x29
0xa4224: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4228: str       x0, [sp, #0x38]
0xa422c: str       x0, [sp, #0xf8]
0xa4230: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4234: adrp      x8, #0xc7000
0xa4238: ldr       d13, [x8, #0x960]
0xa423c: fmul      d0, d8, d13
0xa4240: bl        #0xb16a0 ; numberWithDouble:
0xa4244: mov       x29, x29
0xa4248: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa424c: str       x0, [sp, #0x28]
0xa4250: str       x0, [sp, #0x100]
0xa4254: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4258: fmov      d14, #0.75000000
0xa425c: fmul      d0, d8, d14
0xa4260: bl        #0xb16a0 ; numberWithDouble:
0xa4264: mov       x29, x29
0xa4268: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa426c: str       x0, [sp, #0x20]
0xa4270: str       x0, [sp, #0x108]
0xa4274: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4278: adrp      x8, #0xc5000
0xa427c: ldr       d15, [x8, #0xba8]
0xa4280: fmul      d0, d8, d15
0xa4284: bl        #0xb16a0 ; numberWithDouble:
0xa4288: mov       x29, x29
0xa428c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4290: str       x0, [sp, #0x10]
0xa4294: str       x0, [sp, #0x110]
0xa4298: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa429c: fmov      d0, d8
0xa42a0: bl        #0xb16a0 ; numberWithDouble:
0xa42a4: mov       x29, x29
0xa42a8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa42ac: str       x0, [sp, #8]
0xa42b0: str       x0, [sp, #0x118]
0xa42b4: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa42b8: fsub      d0, d9, d8
0xa42bc: bl        #0xb16a0 ; numberWithDouble:
0xa42c0: mov       x29, x29
0xa42c4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa42c8: str       x0, [sp]
0xa42cc: str       x0, [sp, #0x120]
0xa42d0: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa42d4: fmsub     d0, d8, d15, d9
0xa42d8: bl        #0xb16a0 ; numberWithDouble:
0xa42dc: mov       x29, x29
0xa42e0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa42e4: mov       x23, x0
0xa42e8: str       x0, [sp, #0x128]
0xa42ec: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa42f0: fmsub     d0, d8, d14, d9
0xa42f4: bl        #0xb16a0 ; numberWithDouble:
0xa42f8: mov       x29, x29
0xa42fc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4300: mov       x24, x0
0xa4304: str       x0, [sp, #0x130]
0xa4308: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa430c: fmsub     d0, d8, d13, d9
0xa4310: bl        #0xb16a0 ; numberWithDouble:
0xa4314: mov       x29, x29
0xa4318: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa431c: mov       x25, x0
0xa4320: str       x0, [sp, #0x138]
0xa4324: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4328: fmsub     d0, d8, d12, d9
0xa432c: bl        #0xb16a0 ; numberWithDouble:
0xa4330: mov       x29, x29
0xa4334: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4338: mov       x26, x0
0xa433c: str       x0, [sp, #0x140]
0xa4340: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4344: fmsub     d0, d8, d11, d9
0xa4348: bl        #0xb16a0 ; numberWithDouble:
0xa434c: mov       x29, x29
0xa4350: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4354: mov       x27, x0
0xa4358: str       x0, [sp, #0x148]
0xa435c: ldr       x0, [x21, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa4360: fmsub     d0, d8, d10, d9
0xa4364: bl        #0xb16a0 ; numberWithDouble:
0xa4368: mov       x29, x29
0xa436c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4370: mov       x28, x0
0xa4374: adrp      x8, #0xe7000
0xa4378: add       x8, x8, #0xec0
0xa437c: stp       x0, x8, [sp, #0x150]
0xa4380: adrp      x8, #0xf8000
0xa4384: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0xa4388: add       x2, sp, #0xe0
0xa438c: mov       w3, #0x10
0xa4390: bl        #0xac8a0 ; arrayWithObjects:count:
0xa4394: mov       x29, x29
0xa4398: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa439c: mov       x21, x0
0xa43a0: ldr       x8, [sp, #0x30]
0xa43a4: ldr       x0, [x19, x8]
0xa43a8: mov       x2, x21
0xa43ac: bl        #0xb5140 ; setLocations:
0xa43b0: mov       x0, x21
0xa43b4: bl        #0xab994 ; _objc_release
0xa43b8: mov       x0, x28
0xa43bc: adrp      x28, #0xf8000
0xa43c0: bl        #0xab994 ; _objc_release
0xa43c4: mov       x0, x27
0xa43c8: bl        #0xab994 ; _objc_release
0xa43cc: mov       x0, x26
0xa43d0: bl        #0xab994 ; _objc_release
0xa43d4: mov       x0, x25
0xa43d8: bl        #0xab994 ; _objc_release
0xa43dc: mov       x0, x24
0xa43e0: bl        #0xab994 ; _objc_release
0xa43e4: mov       x0, x23
0xa43e8: bl        #0xab994 ; _objc_release
0xa43ec: ldr       x0, [sp]
0xa43f0: bl        #0xab994 ; _objc_release
0xa43f4: ldr       x0, [sp, #8]
0xa43f8: bl        #0xab994 ; _objc_release
0xa43fc: ldr       x0, [sp, #0x10]
0xa4400: bl        #0xab994 ; _objc_release
0xa4404: ldr       x0, [sp, #0x20]
0xa4408: bl        #0xab994 ; _objc_release
0xa440c: ldr       x0, [sp, #0x28]
0xa4410: bl        #0xab994 ; _objc_release
0xa4414: ldr       x0, [sp, #0x38]
0xa4418: bl        #0xab994 ; _objc_release
0xa441c: ldr       x0, [sp, #0x50]
0xa4420: bl        #0xab994 ; _objc_release
0xa4424: ldr       x0, [sp, #0x58]
0xa4428: bl        #0xab994 ; _objc_release
0xa442c: ldr       d0, [sp, #0x18]
0xa4430: ldp       d1, d2, [sp, #0x40]
0xa4434: fcmp      d0, d2
0xa4438: b.le      #0xa47c8
0xa443c: adrp      x8, #0xc5000
0xa4440: ldr       d0, [x8, #0xac8]
0xa4444: adrp      x8, #0xc5000
0xa4448: fmul      d0, d1, d0
0xa444c: ldr       d1, [x8, #0xb98]
0xa4450: fminnm    d8, d0, d1
0xa4454: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4458: fmov      d0, #1.00000000
0xa445c: fmov      d1, d8
0xa4460: bl        #0xad560 ; colorWithWhite:alpha:
0xa4464: mov       x29, x29
0xa4468: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa446c: str       x0, [sp, #0x58]
0xa4470: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4474: bl        #0xabc20 ; CGColor
0xa4478: str       x0, [sp, #0x60]
0xa447c: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4480: adrp      x8, #0xc7000
0xa4484: ldr       d0, [x8, #0x968]
0xa4488: fmul      d9, d8, d0
0xa448c: fmov      d0, #1.00000000
0xa4490: fmov      d1, d9
0xa4494: bl        #0xad560 ; colorWithWhite:alpha:
0xa4498: mov       x29, x29
0xa449c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa44a0: str       x0, [sp, #0x50]
0xa44a4: bl        #0xab9b4 ; _objc_retainAutorelease
0xa44a8: bl        #0xabc20 ; CGColor
0xa44ac: str       x0, [sp, #0x68]
0xa44b0: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa44b4: adrp      x8, #0xc7000
0xa44b8: ldr       d0, [x8, #0x970]
0xa44bc: fmul      d10, d8, d0
0xa44c0: fmov      d0, #1.00000000
0xa44c4: fmov      d1, d10
0xa44c8: bl        #0xad560 ; colorWithWhite:alpha:
0xa44cc: mov       x29, x29
0xa44d0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa44d4: str       x0, [sp, #0x48]
0xa44d8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa44dc: bl        #0xabc20 ; CGColor
0xa44e0: str       x0, [sp, #0x70]
0xa44e4: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa44e8: adrp      x8, #0xc5000
0xa44ec: ldr       d0, [x8, #0x9e8]
0xa44f0: fmul      d11, d8, d0
0xa44f4: fmov      d0, #1.00000000
0xa44f8: fmov      d1, d11
0xa44fc: bl        #0xad560 ; colorWithWhite:alpha:
0xa4500: mov       x29, x29
0xa4504: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4508: str       x0, [sp, #0x40]
0xa450c: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4510: bl        #0xabc20 ; CGColor
0xa4514: str       x0, [sp, #0x78]
0xa4518: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa451c: adrp      x8, #0xc7000
0xa4520: ldr       d0, [x8, #0x978]
0xa4524: fmul      d12, d8, d0
0xa4528: fmov      d0, #1.00000000
0xa452c: fmov      d1, d12
0xa4530: bl        #0xad560 ; colorWithWhite:alpha:
0xa4534: mov       x29, x29
0xa4538: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa453c: str       x0, [sp, #0x38]
0xa4540: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4544: bl        #0xabc20 ; CGColor
0xa4548: str       x0, [sp, #0x80]
0xa454c: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4550: adrp      x8, #0xc5000
0xa4554: ldr       d0, [x8, #0xa00]
0xa4558: fmul      d13, d8, d0
0xa455c: fmov      d0, #1.00000000
0xa4560: fmov      d1, d13
0xa4564: bl        #0xad560 ; colorWithWhite:alpha:
0xa4568: mov       x29, x29
0xa456c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4570: str       x0, [sp, #0x28]
0xa4574: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4578: bl        #0xabc20 ; CGColor
0xa457c: str       x0, [sp, #0x88]
0xa4580: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4584: adrp      x8, #0xc5000
0xa4588: ldr       d0, [x8, #0xb58]
0xa458c: fmul      d14, d8, d0
0xa4590: fmov      d0, #1.00000000
0xa4594: fmov      d1, d14
0xa4598: bl        #0xad560 ; colorWithWhite:alpha:
0xa459c: mov       x29, x29
0xa45a0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa45a4: str       x0, [sp, #0x20]
0xa45a8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa45ac: bl        #0xabc20 ; CGColor
0xa45b0: str       x0, [sp, #0x90]
0xa45b4: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa45b8: bl        #0xad2e0 ; clearColor
0xa45bc: mov       x29, x29
0xa45c0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa45c4: str       x0, [sp, #0x18]
0xa45c8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa45cc: bl        #0xabc20 ; CGColor
0xa45d0: str       x0, [sp, #0x98]
0xa45d4: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa45d8: bl        #0xad2e0 ; clearColor
0xa45dc: mov       x29, x29
0xa45e0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa45e4: str       x0, [sp, #0x10]
0xa45e8: bl        #0xab9b4 ; _objc_retainAutorelease
0xa45ec: bl        #0xabc20 ; CGColor
0xa45f0: str       x0, [sp, #0xa0]
0xa45f4: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa45f8: fmov      d0, #1.00000000
0xa45fc: fmov      d1, d14
0xa4600: bl        #0xad560 ; colorWithWhite:alpha:
0xa4604: mov       x29, x29
0xa4608: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa460c: str       x0, [sp, #8]
0xa4610: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4614: bl        #0xabc20 ; CGColor
0xa4618: str       x0, [sp, #0xa8]
0xa461c: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4620: fmov      d0, #1.00000000
0xa4624: fmov      d1, d13
0xa4628: bl        #0xad560 ; colorWithWhite:alpha:
0xa462c: mov       x29, x29
0xa4630: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4634: mov       x25, x0
0xa4638: bl        #0xab9b4 ; _objc_retainAutorelease
0xa463c: bl        #0xabc20 ; CGColor
0xa4640: str       x0, [sp, #0xb0]
0xa4644: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4648: fmov      d0, #1.00000000
0xa464c: fmov      d1, d12
0xa4650: bl        #0xad560 ; colorWithWhite:alpha:
0xa4654: mov       x29, x29
0xa4658: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa465c: mov       x26, x0
0xa4660: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4664: bl        #0xabc20 ; CGColor
0xa4668: str       x0, [sp, #0xb8]
0xa466c: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4670: fmov      d0, #1.00000000
0xa4674: fmov      d1, d11
0xa4678: bl        #0xad560 ; colorWithWhite:alpha:
0xa467c: mov       x29, x29
0xa4680: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4684: mov       x27, x0
0xa4688: bl        #0xab9b4 ; _objc_retainAutorelease
0xa468c: bl        #0xabc20 ; CGColor
0xa4690: str       x0, [sp, #0xc0]
0xa4694: ldr       x0, [x28, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0xa4698: fmov      d0, #1.00000000
0xa469c: fmov      d1, d10
0xa46a0: bl        #0xad560 ; colorWithWhite:alpha:
0xa46a4: mov       x29, x29
0xa46a8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa46ac: mov       x23, x28
0xa46b0: mov       x28, x0
0xa46b4: bl        #0xab9b4 ; _objc_retainAutorelease
0xa46b8: bl        #0xabc20 ; CGColor
0xa46bc: str       x0, [sp, #0xc8]
0xa46c0: ldr       x0, [x23, #0xd00]
0xa46c4: fmov      d0, #1.00000000
0xa46c8: fmov      d1, d9
0xa46cc: bl        #0xad560 ; colorWithWhite:alpha:
0xa46d0: mov       x29, x29
0xa46d4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa46d8: mov       x21, x0
0xa46dc: bl        #0xab9b4 ; _objc_retainAutorelease
0xa46e0: bl        #0xabc20 ; CGColor
0xa46e4: str       x0, [sp, #0xd0]
0xa46e8: ldr       x0, [x23, #0xd00]
0xa46ec: fmov      d0, #1.00000000
0xa46f0: fmov      d1, d8
0xa46f4: bl        #0xad560 ; colorWithWhite:alpha:
0xa46f8: mov       x29, x29
0xa46fc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4700: mov       x23, x0
0xa4704: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4708: bl        #0xabc20 ; CGColor
0xa470c: str       x0, [sp, #0xd8]
0xa4710: adrp      x8, #0xf8000
0xa4714: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0xa4718: add       x2, sp, #0x60
0xa471c: mov       w3, #0x10
0xa4720: bl        #0xac8a0 ; arrayWithObjects:count:
0xa4724: mov       x29, x29
0xa4728: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa472c: mov       x24, x0
0xa4730: ldr       x8, [sp, #0x30]
0xa4734: ldr       x0, [x19, x8]
0xa4738: mov       x2, x24
0xa473c: bl        #0xb3960 ; setColors:
0xa4740: mov       x0, x24
0xa4744: bl        #0xab994 ; _objc_release
0xa4748: mov       x0, x23
0xa474c: bl        #0xab994 ; _objc_release
0xa4750: mov       x0, x21
0xa4754: bl        #0xab994 ; _objc_release
0xa4758: mov       x0, x28
0xa475c: bl        #0xab994 ; _objc_release
0xa4760: mov       x0, x27
0xa4764: bl        #0xab994 ; _objc_release
0xa4768: mov       x0, x26
0xa476c: bl        #0xab994 ; _objc_release
0xa4770: mov       x0, x25
0xa4774: bl        #0xab994 ; _objc_release
0xa4778: ldr       x0, [sp, #8]
0xa477c: bl        #0xab994 ; _objc_release
0xa4780: ldr       x0, [sp, #0x10]
0xa4784: bl        #0xab994 ; _objc_release
0xa4788: ldr       x0, [sp, #0x18]
0xa478c: bl        #0xab994 ; _objc_release
0xa4790: ldr       x0, [sp, #0x20]
0xa4794: bl        #0xab994 ; _objc_release
0xa4798: ldr       x0, [sp, #0x28]
0xa479c: bl        #0xab994 ; _objc_release
0xa47a0: ldr       x0, [sp, #0x38]
0xa47a4: bl        #0xab994 ; _objc_release
0xa47a8: ldr       x0, [sp, #0x40]
0xa47ac: bl        #0xab994 ; _objc_release
0xa47b0: ldr       x0, [sp, #0x48]
0xa47b4: bl        #0xab994 ; _objc_release
0xa47b8: ldr       x0, [sp, #0x50]
0xa47bc: bl        #0xab994 ; _objc_release
0xa47c0: ldr       x0, [sp, #0x58]
0xa47c4: bl        #0xab994 ; _objc_release
0xa47c8: adrp      x8, #0xf8000
0xa47cc: ldr       x0, [x8, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa47d0: bl        #0xad5a0 ; commit
0xa47d4: adrp      x8, #0xfb000
0xa47d8: ldr       d0, [x8, #0x2d0]
0xa47dc: mov       x0, x19
0xa47e0: bl        #0xac780 ; applySpecularAngle:
0xa47e4: mov       x0, x19
0xa47e8: mov       w2, #0
0xa47ec: bl        #0xb0ae0 ; lg_setRimRasterization:
0xa47f0: adrp      x8, #0xf9000
0xa47f4: ldr       x0, [x8, #0x150] ; ('sym', '_OBJC_CLASS_$_NSObject')
0xa47f8: adrp      x8, #0xf5000
0xa47fc: ldr       x21, [x8, #0x370] ; ref 'lg_enableRimRasterization'
0xa4800: mov       x2, x19
0xa4804: mov       x3, x21
0xa4808: mov       x4, #0
0xa480c: bl        #0xad100 ; cancelPreviousPerformRequestsWithTarget:selector:object:
0xa4810: adrp      x8, #0xc5000
0xa4814: ldr       d0, [x8, #0xa48]
0xa4818: mov       x0, x19
0xa481c: mov       x2, x21
0xa4820: mov       x3, #0
0xa4824: bl        #0xb1e00 ; performSelector:withObject:afterDelay:
0xa4828: mov       x0, x22
0xa482c: bl        #0xab994 ; _objc_release
0xa4830: mov       x0, x20
0xa4834: bl        #0xab994 ; _objc_release
0xa4838: ldur      x8, [x29, #-0xa0]
0xa483c: adrp      x9, #0xdc000
0xa4840: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0xa4844: ldr       x9, [x9]
0xa4848: cmp       x9, x8
0xa484c: b.ne      #0xa4880
0xa4850: add       sp, sp, #0x1a0
0xa4854: ldp       x29, x30, [sp, #0x90]
0xa4858: ldp       x20, x19, [sp, #0x80]
0xa485c: ldp       x22, x21, [sp, #0x70]
0xa4860: ldp       x24, x23, [sp, #0x60]
0xa4864: ldp       x26, x25, [sp, #0x50]
0xa4868: ldp       x28, x27, [sp, #0x40]
0xa486c: ldp       d9, d8, [sp, #0x30]
0xa4870: ldp       d11, d10, [sp, #0x20]
0xa4874: ldp       d13, d12, [sp, #0x10]
0xa4878: ldp       d15, d14, [sp], #0xa0
0xa487c: retab     
0xa4880: bl        #0xab484 ; ___stack_chk_fail

// methods applySpecularAngle: entry=0xa4b5c
0xa4b5c: pacibsp   
0xa4b60: stp       d11, d10, [sp, #-0x50]!
0xa4b64: stp       d9, d8, [sp, #0x10]
0xa4b68: stp       x22, x21, [sp, #0x20]
0xa4b6c: stp       x20, x19, [sp, #0x30]
0xa4b70: stp       x29, x30, [sp, #0x40]
0xa4b74: add       x29, sp, #0x40
0xa4b78: adrp      x8, #0xf9000
0xa4b7c: ldrsw     x21, [x8, #0xaa4]
0xa4b80: ldr       x20, [x0, x21]
0xa4b84: cbz       x20, #0xa4c14
0xa4b88: mov       x19, x0
0xa4b8c: adrp      x8, #0xf9000
0xa4b90: ldrsw     x8, [x8, #0xab4]
0xa4b94: ldrb      w8, [x0, x8]
0xa4b98: cmp       w8, #1
0xa4b9c: b.ne      #0xa4c2c
0xa4ba0: adrp      x8, #0xf9000
0xa4ba4: ldrsw     x20, [x8, #0xab0]
0xa4ba8: ldr       x0, [x19, x20]
0xa4bac: fmov      d0, #0.50000000
0xa4bb0: movi      d1, #0000000000000000
0xa4bb4: bl        #0xb67c0 ; setStartPoint:
0xa4bb8: ldr       x0, [x19, x20]
0xa4bbc: fmov      d0, #0.50000000
0xa4bc0: fmov      d1, #1.00000000
0xa4bc4: bl        #0xb4260 ; setEndPoint:
0xa4bc8: ldr       x0, [x19, x21]
0xa4bcc: fmov      d0, #0.50000000
0xa4bd0: movi      d1, #0000000000000000
0xa4bd4: bl        #0xb67c0 ; setStartPoint:
0xa4bd8: ldr       x0, [x19, x21]
0xa4bdc: fmov      d0, #0.50000000
0xa4be0: fmov      d1, #1.00000000
0xa4be4: bl        #0xb4260 ; setEndPoint:
0xa4be8: adrp      x8, #0xf9000
0xa4bec: ldrsw     x20, [x8, #0xaac]
0xa4bf0: ldr       x0, [x19, x20]
0xa4bf4: cbz       x0, #0xa4c14
0xa4bf8: fmov      d0, #0.50000000
0xa4bfc: movi      d1, #0000000000000000
0xa4c00: bl        #0xb67c0 ; setStartPoint:
0xa4c04: ldr       x0, [x19, x20]
0xa4c08: fmov      d0, #0.50000000
0xa4c0c: fmov      d1, #1.00000000
0xa4c10: b         #0xa4c80
0xa4c14: ldp       x29, x30, [sp, #0x40]
0xa4c18: ldp       x20, x19, [sp, #0x30]
0xa4c1c: ldp       x22, x21, [sp, #0x20]
0xa4c20: ldp       d9, d8, [sp, #0x10]
0xa4c24: ldp       d11, d10, [sp], #0x50
0xa4c28: retab     
0xa4c2c: bl        #0xab474 ; ___sincos_stret
0xa4c30: fmov      d8, #0.50000000
0xa4c34: fmul      d9, d1, d8
0xa4c38: fmul      d10, d0, d8
0xa4c3c: fadd      d0, d9, d8
0xa4c40: fadd      d1, d10, d8
0xa4c44: mov       x0, x20
0xa4c48: bl        #0xb67c0 ; setStartPoint:
0xa4c4c: fsub      d0, d8, d9
0xa4c50: fsub      d1, d8, d10
0xa4c54: ldr       x0, [x19, x21]
0xa4c58: bl        #0xb4260 ; setEndPoint:
0xa4c5c: ldr       x0, [x19, x21]
0xa4c60: bl        #0xb7a20 ; startPoint
0xa4c64: adrp      x8, #0xf9000
0xa4c68: ldrsw     x20, [x8, #0xab0]
0xa4c6c: ldr       x0, [x19, x20]
0xa4c70: bl        #0xb67c0 ; setStartPoint:
0xa4c74: ldr       x0, [x19, x21]
0xa4c78: bl        #0xae820 ; endPoint
0xa4c7c: ldr       x0, [x19, x20]
0xa4c80: ldp       x29, x30, [sp, #0x40]
0xa4c84: ldp       x20, x19, [sp, #0x30]
0xa4c88: ldp       x22, x21, [sp, #0x20]
0xa4c8c: ldp       d9, d8, [sp, #0x10]
0xa4c90: ldp       d11, d10, [sp], #0x50
0xa4c94: autibsp   
0xa4c98: eor       x16, x30, x30, lsl #1
0xa4c9c: tbz       x16, #0x3e, #0xa4ca4
0xa4ca0: brk       #0xc471
0xa4ca4: b         #0xb4260 ; setEndPoint:

// methods applyFilters entry=0xa4ca8
0xa4ca8: pacibsp   
0xa4cac: sub       sp, sp, #0xb0
0xa4cb0: stp       d9, d8, [sp, #0x40]
0xa4cb4: stp       x28, x27, [sp, #0x50]
0xa4cb8: stp       x26, x25, [sp, #0x60]
0xa4cbc: stp       x24, x23, [sp, #0x70]
0xa4cc0: stp       x22, x21, [sp, #0x80]
0xa4cc4: stp       x20, x19, [sp, #0x90]
0xa4cc8: stp       x29, x30, [sp, #0xa0]
0xa4ccc: add       x29, sp, #0xa0
0xa4cd0: mov       x20, x0
0xa4cd4: adrp      x8, #0xdc000
0xa4cd8: ldr       x8, [x8, #0x938] ; ('sym', '___stack_chk_guard')
0xa4cdc: ldr       x8, [x8]
0xa4ce0: str       x8, [sp, #0x38]
0xa4ce4: adrp      x8, #0xf9000
0xa4ce8: ldrsw     x8, [x8, #0xa6c]
0xa4cec: ldr       x0, [x0, x8]
0xa4cf0: bl        #0xab9a4 ; _objc_retain
0xa4cf4: mov       x19, x0
0xa4cf8: mov       x0, x20
0xa4cfc: bl        #0xb0680 ; layer
0xa4d00: mov       x29, x29
0xa4d04: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4d08: mov       x21, x0
0xa4d0c: bl        #0xab994 ; _objc_release
0xa4d10: cmp       x19, x21
0xa4d14: b.eq      #0xa4ddc
0xa4d18: adrp      x23, #0xf8000
0xa4d1c: ldr       x0, [x23, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa4d20: bl        #0xacd00 ; begin
0xa4d24: ldr       x0, [x23, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa4d28: mov       w2, #1
0xa4d2c: bl        #0xb4080 ; setDisableActions:
0xa4d30: mov       x0, x20
0xa4d34: bl        #0xacf00 ; bounds
0xa4d38: mov       x0, x19
0xa4d3c: bl        #0xb4580 ; setFrame:
0xa4d40: mov       x0, x20
0xa4d44: bl        #0xb0680 ; layer
0xa4d48: mov       x29, x29
0xa4d4c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4d50: mov       x21, x0
0xa4d54: bl        #0xadd40 ; cornerRadius
0xa4d58: mov       x0, x19
0xa4d5c: bl        #0xb3ca0 ; setCornerRadius:
0xa4d60: mov       x0, x21
0xa4d64: bl        #0xab994 ; _objc_release
0xa4d68: mov       x0, x20
0xa4d6c: bl        #0xb0680 ; layer
0xa4d70: mov       x29, x29
0xa4d74: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4d78: mov       x21, x0
0xa4d7c: bl        #0xadd20 ; cornerCurve
0xa4d80: mov       x29, x29
0xa4d84: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4d88: mov       x22, x0
0xa4d8c: mov       x0, x19
0xa4d90: mov       x2, x22
0xa4d94: bl        #0xb3c80 ; setCornerCurve:
0xa4d98: mov       x0, x22
0xa4d9c: bl        #0xab994 ; _objc_release
0xa4da0: mov       x0, x21
0xa4da4: bl        #0xab994 ; _objc_release
0xa4da8: mov       x0, x20
0xa4dac: bl        #0xb0680 ; layer
0xa4db0: mov       x29, x29
0xa4db4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4db8: mov       x21, x0
0xa4dbc: bl        #0xb0fc0 ; masksToBounds
0xa4dc0: mov       x2, x0
0xa4dc4: mov       x0, x19
0xa4dc8: bl        #0xb5200 ; setMasksToBounds:
0xa4dcc: mov       x0, x21
0xa4dd0: bl        #0xab994 ; _objc_release
0xa4dd4: ldr       x0, [x23, #0xce0] ; ('sym', '_OBJC_CLASS_$_CATransaction')
0xa4dd8: bl        #0xad5a0 ; commit
0xa4ddc: adrp      x0, #0xe1000
0xa4de0: add       x0, x0, #0xc8 ; CFSTR 'CABackdropLayer'
0xa4de4: bl        #0xab314 ; _NSClassFromString
0xa4de8: cbz       x0, #0xa55e4
0xa4dec: mov       x1, x0
0xa4df0: mov       x0, x19
0xa4df4: bl        #0xab964 ; _objc_opt_isKindOfClass
0xa4df8: tbz       w0, #0, #0xa55e4
0xa4dfc: adrp      x8, #0xf9000
0xa4e00: ldrsw     x21, [x8, #0xabc]
0xa4e04: ldrb      w8, [x20, x21]
0xa4e08: tbnz      w8, #0, #0xa4eac
0xa4e0c: adrp      x2, #0xdc000
0xa4e10: ldr       x2, [x2, #0x7f8] ; ('sym', '___kCFBooleanFalse')
0xa4e14: adrp      x3, #0xe5000
0xa4e18: add       x3, x3, #0x9e8 ; CFSTR 'layerUsesCoreImageFilters'
0xa4e1c: mov       x0, x19
0xa4e20: bl        #0xb7180 ; setValue:forKey:
0xa4e24: adrp      x2, #0xdc000
0xa4e28: ldr       x2, [x2, #0x7f8] ; ('sym', '___kCFBooleanFalse')
0xa4e2c: adrp      x3, #0xe5000
0xa4e30: add       x3, x3, #0xa08 ; CFSTR 'windowServerAware'
0xa4e34: mov       x0, x19
0xa4e38: bl        #0xb7180 ; setValue:forKey:
0xa4e3c: mov       x0, x20
0xa4e40: bl        #0xb0b60 ; lg_wantsShaderRim
0xa4e44: adrp      x8, #0xf9000
0xa4e48: add       x8, x8, #0xa80
0xa4e4c: adrp      x9, #0xf9000
0xa4e50: add       x9, x9, #0xa7c
0xa4e54: cmp       w0, #0
0xa4e58: csel      x8, x9, x8, ne
0xa4e5c: ldrsw     x8, [x8]
0xa4e60: ldr       x2, [x20, x8]
0xa4e64: adrp      x3, #0xe5000
0xa4e68: add       x3, x3, #0x6e8 ; CFSTR 'groupName'
0xa4e6c: mov       x0, x19
0xa4e70: bl        #0xb7180 ; setValue:forKey:
0xa4e74: adrp      x2, #0xe6000
0xa4e78: add       x2, x2, #0x228 ; CFSTR 'dylv.liquidglass'
0xa4e7c: adrp      x3, #0xe6000
0xa4e80: add       x3, x3, #0x248 ; CFSTR 'groupNamespace'
0xa4e84: mov       x0, x19
0xa4e88: bl        #0xb7180 ; setValue:forKey:
0xa4e8c: adrp      x2, #0xdc000
0xa4e90: ldr       x2, [x2, #0x800] ; ('sym', '___kCFBooleanTrue')
0xa4e94: adrp      x3, #0xe5000
0xa4e98: add       x3, x3, #0xa28 ; CFSTR 'ignoresScreenClip'
0xa4e9c: mov       x0, x19
0xa4ea0: bl        #0xb7180 ; setValue:forKey:
0xa4ea4: mov       w8, #1
0xa4ea8: strb      w8, [x20, x21]
0xa4eac: adrp      x8, #0xf9000
0xa4eb0: ldrsw     x26, [x8, #0xa5c]
0xa4eb4: ldr       x0, [x20, x26]
0xa4eb8: bl        #0xab9a4 ; _objc_retain
0xa4ebc: mov       x22, x0
0xa4ec0: bl        #0xab9b4 ; _objc_retainAutorelease
0xa4ec4: bl        #0xabd00 ; UTF8String
0xa4ec8: mov       x21, x0
0xa4ecc: cbz       x0, #0xa4f24
0xa4ed0: mov       w27, #-0x16
0xa4ed4: adrp      x25, #0xde000
0xa4ed8: add       x25, x25, #0xe00
0xa4edc: mov       w28, #0x20
0xa4ee0: ldur      x24, [x25, #-8] ; ref 'dylv.liquidglass.refraction'
0xa4ee4: mov       x0, x24
0xa4ee8: bl        #0xabb64 ; _strlen
0xa4eec: mov       x23, x0
0xa4ef0: mov       x0, x21
0xa4ef4: mov       x1, x24
0xa4ef8: mov       x2, x23
0xa4efc: bl        #0xabb74 ; _strncmp
0xa4f00: cbnz      w0, #0xa4f14
0xa4f04: ldrb      w8, [x21, x23]
0xa4f08: cbz       w8, #0xa4fe0
0xa4f0c: cmp       w8, #0x2e
0xa4f10: b.eq      #0xa4fe0
0xa4f14: add       w27, w27, #1
0xa4f18: add       x25, x25, #0x48
0xa4f1c: subs      x28, x28, #1
0xa4f20: b.ne      #0xa4ee0
0xa4f24: mov       x0, x22
0xa4f28: bl        #0xab994 ; _objc_release
0xa4f2c: mov       x0, x20
0xa4f30: bl        #0xacf00 ; bounds
0xa4f34: fmul      d8, d2, d3
0xa4f38: fmov      d0, #1.00000000
0xa4f3c: fcmp      d8, d0
0xa4f40: b.ls      #0xa4fd4
0xa4f44: adrp      x0, #0xe6000
0xa4f48: add       x0, x0, #0x4a8 ; CFSTR 'Global.ScaleBudget'
0xa4f4c: bl        #0x9ffdc ; _LGGlassPreferenceValue
0xa4f50: mov       x29, x29
0xa4f54: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4f58: mov       x21, x0
0xa4f5c: adrp      x8, #0xf5000
0xa4f60: ldr       x1, [x8, #0xe08] ; ref 'doubleValue'
0xa4f64: bl        #0xab984 ; _objc_opt_respondsToSelector
0xa4f68: adrp      x8, #0xc7000
0xa4f6c: ldr       d9, [x8, #0x980] ; ('sym', '___objc_personality_v0')
0xa4f70: fmov      d0, d9
0xa4f74: tbz       w0, #0, #0xa4f80
0xa4f78: mov       x0, x21
0xa4f7c: bl        #0xae620 ; doubleValue
0xa4f80: fmov      x8, d0
0xa4f84: and       x8, x8, #0x7fffffffffffffff
0xa4f88: mov       x9, #0x7ff0000000000000
0xa4f8c: cmp       x8, x9
0xa4f90: fcsel     d0, d0, d9, lt
0xa4f94: adrp      x8, #0xc5000
0xa4f98: ldr       d1, [x8, #0xed8] ; ('sym', '___objc_personality_v0')
0xa4f9c: fmaxnm    d0, d0, d1
0xa4fa0: adrp      x8, #0xc7000
0xa4fa4: ldr       d1, [x8, #0x988] ; ('sym', '___objc_personality_v0')
0xa4fa8: fminnm    d9, d0, d1
0xa4fac: mov       x0, x21
0xa4fb0: bl        #0xab994 ; _objc_release
0xa4fb4: str       xzr, [sp, #0x20]
0xa4fb8: fdiv      d0, d9, d8
0xa4fbc: fsqrt     d0, d0
0xa4fc0: fmov      d1, #0.25000000
0xa4fc4: fmaxnm    d0, d0, d1
0xa4fc8: fmov      d1, #0.75000000
0xa4fcc: fminnm    d8, d0, d1
0xa4fd0: b         #0xa51d4
0xa4fd4: str       xzr, [sp, #0x20]
0xa4fd8: fmov      d8, #0.75000000
0xa4fdc: b         #0xa51d4
0xa4fe0: adrp      x24, #0xf8000
0xa4fe4: ldr       x0, [x24, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0xa4fe8: ldr       x2, [x25] ; ref 'FolderIcon'
0xa4fec: bl        #0xb7ee0 ; stringWithUTF8String:
0xa4ff0: mov       x29, x29
0xa4ff4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa4ff8: mov       x23, x0
0xa4ffc: adrp      x2, #0xe2000
0xa5000: add       x2, x2, #0x5c8 ; CFSTR 'dylv.liquidglass.custom.'
0xa5004: mov       x0, x22
0xa5008: bl        #0xaf5c0 ; hasPrefix:
0xa500c: cbz       w0, #0xa5070
0xa5010: adrp      x0, #0xe2000
0xa5014: add       x0, x0, #0x5c8 ; CFSTR 'dylv.liquidglass.custom.'
0xa5018: bl        #0xb0800 ; length
0xa501c: mov       x2, x0
0xa5020: mov       x0, x22
0xa5024: bl        #0xb7fc0 ; substringFromIndex:
0xa5028: mov       x29, x29
0xa502c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5030: mov       x21, x0
0xa5034: bl        #0xb0800 ; length
0xa5038: cbz       x0, #0xa5068
0xa503c: ldr       x0, [x24, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0xa5040: str       x21, [sp]
0xa5044: adrp      x2, #0xe6000
0xa5048: add       x2, x2, #0x448 ; CFSTR 'CustomViews.Rule.%@'
0xa504c: bl        #0xb7ea0 ; stringWithFormat:
0xa5050: mov       x29, x29
0xa5054: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5058: mov       x24, x0
0xa505c: mov       x0, x23
0xa5060: bl        #0xab994 ; _objc_release
0xa5064: mov       x23, x24
0xa5068: mov       x0, x21
0xa506c: bl        #0xab994 ; _objc_release
0xa5070: adrp      x2, #0xe6000
0xa5074: add       x2, x2, #0x468 ; CFSTR '.CustomScaleEnabled'
0xa5078: mov       x0, x23
0xa507c: bl        #0xb7da0 ; stringByAppendingString:
0xa5080: mov       x29, x29
0xa5084: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5088: mov       x21, x0
0xa508c: bl        #0x9ffdc ; _LGGlassPreferenceValue
0xa5090: mov       x29, x29
0xa5094: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5098: mov       x24, x0
0xa509c: mov       x0, x21
0xa50a0: bl        #0xab994 ; _objc_release
0xa50a4: add       w8, w27, #6
0xa50a8: cmp       w8, #0xa
0xa50ac: b.hs      #0xa50c4
0xa50b0: mov       w9, #0x3bd
0xa50b4: lsr       w8, w9, w8
0xa50b8: tbz       w8, #0, #0xa50c4
0xa50bc: mov       w21, #1
0xa50c0: b         #0xa50cc
0xa50c4: cmp       w27, #0
0xa50c8: cset      w21, eq
0xa50cc: adrp      x8, #0xf5000
0xa50d0: ldr       x1, [x8, #0x828] ; ref 'boolValue'
0xa50d4: mov       x0, x24
0xa50d8: bl        #0xab984 ; _objc_opt_respondsToSelector
0xa50dc: tbz       w0, #0, #0xa50ec
0xa50e0: mov       x0, x24
0xa50e4: bl        #0xacea0 ; boolValue
0xa50e8: mov       x21, x0
0xa50ec: cbz       w21, #0xa51a4
0xa50f0: adrp      x2, #0xe6000
0xa50f4: add       x2, x2, #0x488 ; CFSTR '.CustomScale'
0xa50f8: mov       x0, x23
0xa50fc: bl        #0xb7da0 ; stringByAppendingString:
0xa5100: mov       x29, x29
0xa5104: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5108: mov       x21, x0
0xa510c: bl        #0x9ffdc ; _LGGlassPreferenceValue
0xa5110: mov       x29, x29
0xa5114: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5118: mov       x25, x0
0xa511c: mov       x0, x21
0xa5120: bl        #0xab994 ; _objc_release
0xa5124: add       w8, w27, #3
0xa5128: cmp       w8, #4
0xa512c: fmov      d0, #1.00000000
0xa5130: fmov      d1, #1.50000000
0xa5134: fcsel     d8, d1, d0, lo
0xa5138: adrp      x8, #0xf5000
0xa513c: ldr       x1, [x8, #0xe08] ; ref 'doubleValue'
0xa5140: mov       x0, x25
0xa5144: bl        #0xab984 ; _objc_opt_respondsToSelector
0xa5148: fmov      d0, d8
0xa514c: tbz       w0, #0, #0xa5158
0xa5150: mov       x0, x25
0xa5154: bl        #0xae620 ; doubleValue
0xa5158: fmov      x8, d0
0xa515c: and       x8, x8, #0x7fffffffffffffff
0xa5160: mov       x9, #0x7ff0000000000000
0xa5164: cmp       x8, x9
0xa5168: fcsel     d0, d0, d8, lt
0xa516c: adrp      x8, #0xf8000
0xa5170: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa5174: adrp      x8, #0xc5000
0xa5178: ldr       d1, [x8, #0x910]
0xa517c: fmaxnm    d0, d0, d1
0xa5180: fmov      d1, #1.50000000
0xa5184: fminnm    d0, d0, d1
0xa5188: bl        #0xb16a0 ; numberWithDouble:
0xa518c: mov       x29, x29
0xa5190: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5194: mov       x21, x0
0xa5198: mov       x0, x25
0xa519c: bl        #0xab994 ; _objc_release
0xa51a0: b         #0xa51a8
0xa51a4: mov       x21, #0
0xa51a8: mov       x0, x24
0xa51ac: bl        #0xab994 ; _objc_release
0xa51b0: mov       x0, x23
0xa51b4: bl        #0xab994 ; _objc_release
0xa51b8: mov       x0, x22
0xa51bc: bl        #0xab994 ; _objc_release
0xa51c0: cbz       x21, #0xa4f2c
0xa51c4: str       x21, [sp, #0x20]
0xa51c8: mov       x0, x21
0xa51cc: bl        #0xae620 ; doubleValue
0xa51d0: fmov      d8, d0
0xa51d4: mov       x0, x20
0xa51d8: bl        #0xb0b60 ; lg_wantsShaderRim
0xa51dc: cmp       w0, #0
0xa51e0: fmov      d0, #1.00000000
0xa51e4: fcsel     d8, d0, d8, ne
0xa51e8: adrp      x8, #0xf9000
0xa51ec: ldrsw     x8, [x8, #0xaf8]
0xa51f0: ldr       d1, [x20, x8]
0xa51f4: fcmp      d1, #0.0
0xa51f8: fcsel     d9, d1, d0, gt
0xa51fc: fmov      d0, #-1.00000000
0xa5200: fadd      d0, d9, d0
0xa5204: fabs      d2, d0
0xa5208: adrp      x8, #0xf9000
0xa520c: ldrsw     x8, [x8, #0xafc]
0xa5210: ldr       d0, [x20, x8]
0xa5214: adrp      x9, #0xc5000
0xa5218: ldr       d1, [x9, #0x968]
0xa521c: fcmp      d2, d1
0xa5220: b.gt      #0xa522c
0xa5224: fcmp      d0, #0.0
0xa5228: b.le      #0xa52e0
0xa522c: fabd      d0, d9, d0
0xa5230: fcmp      d0, d1
0xa5234: b.le      #0xa52e0
0xa5238: str       d9, [x20, x8]
0xa523c: adrp      x8, #0xf8000
0xa5240: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa5244: fmov      d0, d9
0xa5248: bl        #0xb16a0 ; numberWithDouble:
0xa524c: mov       x29, x29
0xa5250: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5254: mov       x22, x0
0xa5258: adrp      x3, #0xe3000
0xa525c: add       x3, x3, #0xa8 ; CFSTR 'zoom'
0xa5260: mov       x0, x19
0xa5264: mov       x2, x22
0xa5268: bl        #0xb7180 ; setValue:forKey:
0xa526c: mov       x0, x22
0xa5270: bl        #0xab994 ; _objc_release
0xa5274: adrp      x8, #0xf9000
0xa5278: ldrsw     x8, [x8, #0xa78]
0xa527c: ldr       w21, [x20, x8]
0xa5280: ldr       x23, [x20, x26]
0xa5284: adrp      x2, #0xe3000
0xa5288: add       x2, x2, #0xa8 ; CFSTR 'zoom'
0xa528c: mov       x0, x19
0xa5290: bl        #0xb9000 ; valueForKey:
0xa5294: mov       x29, x29
0xa5298: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa529c: mov       x22, x0
0xa52a0: adrp      x8, #0xe1000
0xa52a4: add       x8, x8, #0xf68 ; CFSTR 'default'
0xa52a8: cmp       x23, #0
0xa52ac: csel      x8, x8, x23, eq
0xa52b0: adrp      x9, #0xe6000
0xa52b4: add       x9, x9, #0x288 ; CFSTR '<none>'
0xa52b8: cmp       x0, #0
0xa52bc: csel      x9, x9, x0, eq
0xa52c0: str       x9, [sp, #0x18]
0xa52c4: str       d9, [sp, #0x10]
0xa52c8: stp       x21, x8, [sp]
0xa52cc: adrp      x0, #0xe6000
0xa52d0: add       x0, x0, #0x268 ; CFSTR 'glass#%u zoom type=%@ want=%.3f readback=%@'
0xa52d4: bl        #0xa9604 ; _LGLog
0xa52d8: mov       x0, x22
0xa52dc: bl        #0xab994 ; _objc_release
0xa52e0: adrp      x8, #0xf9000
0xa52e4: ldrsw     x21, [x8, #0xb00]
0xa52e8: ldr       d0, [x20, x21]
0xa52ec: fabd      d0, d8, d0
0xa52f0: adrp      x8, #0xc5000
0xa52f4: ldr       d1, [x8, #0xaa0]
0xa52f8: fcmp      d0, d1
0xa52fc: b.le      #0xa533c
0xa5300: adrp      x8, #0xf8000
0xa5304: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0xa5308: fmov      d0, d8
0xa530c: bl        #0xb16a0 ; numberWithDouble:
0xa5310: mov       x29, x29
0xa5314: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5318: mov       x22, x0
0xa531c: adrp      x3, #0xe1000
0xa5320: add       x3, x3, #0xe8 ; CFSTR 'scale'
0xa5324: mov       x0, x19
0xa5328: mov       x2, x22
0xa532c: bl        #0xb7180 ; setValue:forKey:
0xa5330: mov       x0, x22
0xa5334: bl        #0xab994 ; _objc_release
0xa5338: str       d8, [x20, x21]
0xa533c: mov       x0, x20
0xa5340: bl        #0xb08e0 ; lgEffectiveFilterType
0xa5344: mov       x29, x29
0xa5348: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa534c: ldr       x23, [sp, #0x20]
0xa5350: mov       x22, x0
0xa5354: mov       x0, x19
0xa5358: bl        #0xaec40 ; filters
0xa535c: mov       x29, x29
0xa5360: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5364: str       x0, [sp, #0x28]
0xa5368: adrp      x0, #0xe0000
0xa536c: add       x0, x0, #0x628 ; CFSTR 'CAFilter'
0xa5370: bl        #0xab314 ; _NSClassFromString
0xa5374: mov       x24, x0
0xa5378: mov       x0, x20
0xa537c: bl        #0xb0980 ; lgNativeBlurRadiusOverride
0xa5380: mov       x29, x29
0xa5384: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5388: mov       x25, x0
0xa538c: cbz       x0, #0xa550c
0xa5390: mov       x0, x20
0xa5394: bl        #0xb0980 ; lgNativeBlurRadiusOverride
0xa5398: mov       x29, x29
0xa539c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa53a0: mov       x26, x0
0xa53a4: bl        #0xae620 ; doubleValue
0xa53a8: fmov      d8, d0
0xa53ac: mov       x0, x26
0xa53b0: bl        #0xab994 ; _objc_release
0xa53b4: mov       x0, x25
0xa53b8: bl        #0xab994 ; _objc_release
0xa53bc: mov       x0, x20
0xa53c0: fmov      d0, d8
0xa53c4: bl        #0xb8d80 ; updateNativeBlurOverlayWithRadius:
0xa53c8: adrp      x8, #0xf9000
0xa53cc: ldrsw     x27, [x8, #0xa84]
0xa53d0: ldrb      w8, [x20, x27]
0xa53d4: cmp       w8, #1
0xa53d8: b.ne      #0xa543c
0xa53dc: ldr       x0, [sp, #0x28]
0xa53e0: bl        #0xadd80 ; count
0xa53e4: cmp       x0, #1
0xa53e8: b.ne      #0xa543c
0xa53ec: ldr       x0, [sp, #0x28]
0xa53f0: bl        #0xaece0 ; firstObject
0xa53f4: mov       x29, x29
0xa53f8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa53fc: mov       x26, x0
0xa5400: adrp      x2, #0xe1000
0xa5404: add       x2, x2, #0xf28 ; CFSTR 'type'
0xa5408: bl        #0xb9000 ; valueForKey:
0xa540c: mov       x29, x29
0xa5410: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5414: mov       x25, x0
0xa5418: mov       x0, x26
0xa541c: bl        #0xab994 ; _objc_release
0xa5420: mov       x0, x25
0xa5424: mov       x2, x22
0xa5428: bl        #0xb01e0 ; isEqualToString:
0xa542c: mov       x26, x0
0xa5430: mov       x0, x25
0xa5434: bl        #0xab994 ; _objc_release
0xa5438: tbnz      w26, #0, #0xa558c
0xa543c: cbz       x24, #0xa5580
0xa5440: adrp      x0, #0xe0000
0xa5444: add       x0, x0, #0x668 ; CFSTR 'filterWithType:'
0xa5448: bl        #0xab344 ; _NSSelectorFromString
0xa544c: mov       x1, x0
0xa5450: mov       x0, x24
0xa5454: mov       x2, x22
0xa5458: bl        #0xab934 ; _objc_msgSend
0xa545c: mov       x29, x29
0xa5460: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5464: mov       x24, x0
0xa5468: cbz       x0, #0xa55a8
0xa546c: adrp      x0, #0xc5000
0xa5470: add       x0, x0, #0x185 ; '/var/mobile/Library/Accessibility/liquidass-gaussian-identity-state.bin'
0xa5474: mov       w1, #0
0xa5478: bl        #0xab4b4 ; _access
0xa547c: cbnz      w0, #0xa5498
0xa5480: adrp      x2, #0xe7000
0xa5484: add       x2, x2, #0xec0
0xa5488: adrp      x3, #0xe0000
0xa548c: add       x3, x3, #0x6a8 ; CFSTR 'inputRadius'
0xa5490: mov       x0, x24
0xa5494: bl        #0xb7180 ; setValue:forKey:
0xa5498: str       x24, [sp, #0x30]
0xa549c: adrp      x8, #0xf8000
0xa54a0: ldr       x0, [x8, #0xde8] ; ('sym', '_OBJC_CLASS_$_NSArray')
0xa54a4: add       x2, sp, #0x30
0xa54a8: mov       w3, #1
0xa54ac: bl        #0xac8a0 ; arrayWithObjects:count:
0xa54b0: mov       x29, x29
0xa54b4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa54b8: mov       x25, x0
0xa54bc: mov       x0, x19
0xa54c0: mov       x2, x25
0xa54c4: bl        #0xb4480 ; setFilters:
0xa54c8: mov       x0, x25
0xa54cc: bl        #0xab994 ; _objc_release
0xa54d0: mov       w8, #1
0xa54d4: strb      w8, [x20, x27]
0xa54d8: adrp      x8, #0xf8000
0xa54dc: ldr       x0, [x8, #0xf80] ; ('sym', '_OBJC_CLASS_$_NSNotificationCenter')
0xa54e0: bl        #0xae180 ; defaultCenter
0xa54e4: mov       x29, x29
0xa54e8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa54ec: mov       x25, x0
0xa54f0: adrp      x2, #0xe2000
0xa54f4: add       x2, x2, #0xec8 ; CFSTR 'LGLiveBackdropViewFilterDidAttach'
0xa54f8: mov       x3, x20
0xa54fc: bl        #0xb2000 ; postNotificationName:object:
0xa5500: mov       x0, x25
0xa5504: bl        #0xab994 ; _objc_release
0xa5508: b         #0xa55c4
0xa550c: ldr       x8, [x20, x26]
0xa5510: cmp       x8, #0
0xa5514: csel      x0, x22, x8, eq
0xa5518: bl        #0xab9b4 ; _objc_retainAutorelease
0xa551c: bl        #0xabd00 ; UTF8String
0xa5520: mov       x26, x0
0xa5524: movi      d8, #0000000000000000
0xa5528: cbz       x0, #0xa53b4
0xa552c: adrp      x21, #0xde000
0xa5530: add       x21, x21, #0xe1c
0xa5534: mov       w23, #0x20
0xa5538: ldur      x28, [x21, #-0x24] ; ref 'dylv.liquidglass.refraction'
0xa553c: mov       x0, x28
0xa5540: bl        #0xabb64 ; _strlen
0xa5544: mov       x27, x0
0xa5548: mov       x0, x26
0xa554c: mov       x1, x28
0xa5550: mov       x2, x27
0xa5554: bl        #0xabb74 ; _strncmp
0xa5558: cbnz      w0, #0xa556c
0xa555c: ldrb      w8, [x26, x27]
0xa5560: cbz       w8, #0xa5628
0xa5564: cmp       w8, #0x2e
0xa5568: b.eq      #0xa5628
0xa556c: add       x21, x21, #0x48
0xa5570: subs      x23, x23, #1
0xa5574: b.ne      #0xa5538
0xa5578: ldr       x23, [sp, #0x20]
0xa557c: b         #0xa53b4
0xa5580: adrp      x0, #0xc4000
0xa5584: add       x0, x0, #0xef3 ; 'CAFilter class not found'
0xa5588: bl        #0xa57ac
0xa558c: ldr       x0, [sp, #0x28]
0xa5590: bl        #0xab994 ; _objc_release
0xa5594: mov       x0, x22
0xa5598: bl        #0xab994 ; _objc_release
0xa559c: mov       x0, x23
0xa55a0: bl        #0xab994 ; _objc_release
0xa55a4: b         #0xa55e4
0xa55a8: adrp      x8, #0xf9000
0xa55ac: ldrsw     x8, [x8, #0xa78]
0xa55b0: ldr       w8, [x20, x8]
0xa55b4: str       x8, [sp]
0xa55b8: adrp      x0, #0xe6000
0xa55bc: add       x0, x0, #0x2a8 ; CFSTR 'glass#%u filterWithType nil (not registered yet?)'
0xa55c0: bl        #0xa9604 ; _LGLog
0xa55c4: mov       x0, x24
0xa55c8: bl        #0xab994 ; _objc_release
0xa55cc: ldr       x0, [sp, #0x28]
0xa55d0: bl        #0xab994 ; _objc_release
0xa55d4: mov       x0, x22
0xa55d8: bl        #0xab994 ; _objc_release
0xa55dc: mov       x0, x23
0xa55e0: bl        #0xab994 ; _objc_release
0xa55e4: mov       x0, x19
0xa55e8: bl        #0xab994 ; _objc_release
0xa55ec: ldr       x8, [sp, #0x38]
0xa55f0: adrp      x9, #0xdc000
0xa55f4: ldr       x9, [x9, #0x938] ; ('sym', '___stack_chk_guard')
0xa55f8: ldr       x9, [x9]
0xa55fc: cmp       x9, x8
0xa5600: b.ne      #0xa56b4
0xa5604: ldp       x29, x30, [sp, #0xa0]
0xa5608: ldp       x20, x19, [sp, #0x90]
0xa560c: ldp       x22, x21, [sp, #0x80]
0xa5610: ldp       x24, x23, [sp, #0x70]
0xa5614: ldp       x26, x25, [sp, #0x60]
0xa5618: ldp       x28, x27, [sp, #0x50]
0xa561c: ldp       d9, d8, [sp, #0x40]
0xa5620: add       sp, sp, #0xb0
0xa5624: retab     
0xa5628: adrp      x8, #0xf8000
0xa562c: ldr       x0, [x8, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0xa5630: ldur      x2, [x21, #-0x1c] ; ref 'FolderIcon'
0xa5634: bl        #0xb7ee0 ; stringWithUTF8String:
0xa5638: mov       x29, x29
0xa563c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5640: ldr       x23, [sp, #0x20]
0xa5644: mov       x26, x0
0xa5648: adrp      x2, #0xe6000
0xa564c: add       x2, x2, #0x4c8 ; CFSTR '.Blur'
0xa5650: bl        #0xb7da0 ; stringByAppendingString:
0xa5654: mov       x29, x29
0xa5658: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa565c: mov       x28, x0
0xa5660: bl        #0x9ffdc ; _LGGlassPreferenceValue
0xa5664: mov       x29, x29
0xa5668: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa566c: mov       x27, x0
0xa5670: mov       x0, x28
0xa5674: bl        #0xab994 ; _objc_release
0xa5678: adrp      x8, #0xf5000
0xa567c: ldr       x1, [x8, #0xe08] ; ref 'doubleValue'
0xa5680: mov       x0, x27
0xa5684: bl        #0xab984 ; _objc_opt_respondsToSelector
0xa5688: tbz       w0, #0, #0xa56a0
0xa568c: mov       x0, x27
0xa5690: bl        #0xae620 ; doubleValue
0xa5694: movi      d1, #0000000000000000
0xa5698: fmaxnm    d8, d0, d1
0xa569c: b         #0xa56a8
0xa56a0: ldr       s0, [x21]
0xa56a4: fcvt      d8, s0
0xa56a8: mov       x0, x27
0xa56ac: bl        #0xab994 ; _objc_release
0xa56b0: b         #0xa53ac
0xa56b4: bl        #0xab484 ; ___stack_chk_fail
0xa56b8: mov       x25, x0
0xa56bc: cbz       w1, #0xa57a4
0xa56c0: mov       x0, x25
0xa56c4: bl        #0xab894 ; _objc_begin_catch
0xa56c8: bl        #0xab8c4 ; _objc_end_catch
0xa56cc: ldr       x23, [sp, #0x20]
0xa56d0: b         #0xa5498
0xa56d4: mov       x25, x0
0xa56d8: cbz       w1, #0xa57a4
0xa56dc: mov       x0, x25
0xa56e0: bl        #0xab894 ; _objc_begin_catch
0xa56e4: bl        #0xab8c4 ; _objc_end_catch
0xa56e8: ldr       x23, [sp, #0x20]
0xa56ec: mov       x25, #0
0xa56f0: b         #0xa5420
0xa56f4: b         #0xa5730
0xa56f8: mov       x25, x0
0xa56fc: cmp       w1, #1
0xa5700: b.ne      #0xa5734
0xa5704: mov       x0, x25
0xa5708: bl        #0xab894 ; _objc_begin_catch
0xa570c: bl        #0xab8c4 ; _objc_end_catch
0xa5710: b         #0xa5274
0xa5714: b         #0xa5730
0xa5718: b         #0xa5730
0xa571c: b         #0xa5730
0xa5720: b         #0xa5730
0xa5724: b         #0xa5730
0xa5728: b         #0xa5730
0xa572c: b         #0xa5730
0xa5730: mov       x25, x0
0xa5734: cmp       w1, #1
0xa5738: b.ne      #0xa57a4
0xa573c: mov       x0, x25
0xa5740: bl        #0xab894 ; _objc_begin_catch
0xa5744: mov       x29, x29
0xa5748: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa574c: mov       x20, x0
0xa5750: bl        #0xb25a0 ; reason
0xa5754: mov       x29, x29
0xa5758: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa575c: mov       x21, x0
0xa5760: bl        #0xab9b4 ; _objc_retainAutorelease
0xa5764: mov       x0, x21
0xa5768: bl        #0xabd00 ; UTF8String
0xa576c: str       x0, [sp]
0xa5770: adrp      x0, #0xc4000
0xa5774: add       x0, x0, #0xf3e ; 'applyFilters exception: %s'
0xa5778: bl        #0xa57ac
0xa577c: mov       x0, x21
0xa5780: bl        #0xab994 ; _objc_release
0xa5784: mov       x0, x20
0xa5788: bl        #0xab994 ; _objc_release
0xa578c: bl        #0xab8c4 ; _objc_end_catch
0xa5790: b         #0xa55e4
0xa5794: mov       x25, x0
0xa5798: bl        #0xab8c4 ; _objc_end_catch
0xa579c: b         #0xa57a4
0xa57a0: mov       x25, x0
0xa57a4: mov       x0, x25
0xa57a8: bl        #0xab444 ; __Unwind_Resume

// methods reapplyFilterForParameterReload entry=0xa583c
0xa583c: pacibsp   
0xa5840: stp       x22, x21, [sp, #-0x30]!
0xa5844: stp       x20, x19, [sp, #0x10]
0xa5848: stp       x29, x30, [sp, #0x20]
0xa584c: add       x29, sp, #0x20
0xa5850: mov       x19, x0
0xa5854: adrp      x8, #0xf9000
0xa5858: ldrsw     x8, [x8, #0xa68]
0xa585c: ldrb      w9, [x0, x8]
0xa5860: eor       w9, w9, #1
0xa5864: strb      w9, [x0, x8]
0xa5868: adrp      x8, #0xf9000
0xa586c: ldrsw     x8, [x8, #0xb00]
0xa5870: mov       x9, #-0x4010000000000000
0xa5874: str       x9, [x0, x8]
0xa5878: adrp      x8, #0xf9000
0xa587c: ldrsw     x8, [x8, #0xa84]
0xa5880: strb      wzr, [x0, x8]
0xa5884: bl        #0xac760 ; applyFilters
0xa5888: mov       x0, x19
0xa588c: bl        #0xb8e40 ; updateSpecular
0xa5890: adrp      x8, #0xf9000
0xa5894: ldrsw     x21, [x8, #0xa98] ; ref '__TEXT'
0xa5898: ldr       x0, [x19, x21]
0xa589c: adrp      x8, #0xf5000
0xa58a0: ldr       x20, [x8, #0x658] ; ref 'applyFilters'
0xa58a4: mov       x1, x20
0xa58a8: bl        #0xab984 ; _objc_opt_respondsToSelector
0xa58ac: tbz       w0, #0, #0xa58bc
0xa58b0: ldr       x0, [x19, x21]
0xa58b4: mov       x1, x20
0xa58b8: bl        #0xab934 ; _objc_msgSend
0xa58bc: adrp      x8, #0xf9000
0xa58c0: ldrsw     x8, [x8, #0xa6c]
0xa58c4: ldr       x0, [x19, x8]
0xa58c8: bl        #0xb55c0 ; setNeedsDisplay
0xa58cc: mov       x0, x19
0xa58d0: bl        #0xb0680 ; layer
0xa58d4: mov       x29, x29
0xa58d8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa58dc: mov       x20, x0
0xa58e0: bl        #0xb55c0 ; setNeedsDisplay
0xa58e4: mov       x0, x20
0xa58e8: bl        #0xab994 ; _objc_release
0xa58ec: adrp      x8, #0xf9000
0xa58f0: ldrsw     x8, [x8, #0xaa4]
0xa58f4: ldr       x0, [x19, x8]
0xa58f8: ldp       x29, x30, [sp, #0x20]
0xa58fc: ldp       x20, x19, [sp, #0x10]
0xa5900: ldp       x22, x21, [sp], #0x30
0xa5904: autibsp   
0xa5908: eor       x16, x30, x30, lsl #1
0xa590c: tbz       x16, #0x3e, #0xa5914
0xa5910: brk       #0xc471
0xa5914: b         #0xb55c0 ; setNeedsDisplay

// methods lgInvalidateFilterContents entry=0xa5918
0xa5918: pacibsp   
0xa591c: stp       x20, x19, [sp, #-0x20]!
0xa5920: stp       x29, x30, [sp, #0x10]
0xa5924: add       x29, sp, #0x10
0xa5928: mov       x19, x0
0xa592c: adrp      x8, #0xf9000
0xa5930: ldrsw     x8, [x8, #0xa68]
0xa5934: ldrb      w9, [x0, x8]
0xa5938: eor       w9, w9, #1
0xa593c: strb      w9, [x0, x8]
0xa5940: adrp      x8, #0xf9000
0xa5944: ldrsw     x8, [x8, #0xa84]
0xa5948: strb      wzr, [x0, x8]
0xa594c: bl        #0xac760 ; applyFilters
0xa5950: adrp      x8, #0xf9000
0xa5954: ldrsw     x8, [x8, #0xa6c]
0xa5958: ldr       x0, [x19, x8]
0xa595c: bl        #0xb55c0 ; setNeedsDisplay
0xa5960: mov       x0, x19
0xa5964: bl        #0xb0680 ; layer
0xa5968: mov       x29, x29
0xa596c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0xa5970: mov       x19, x0
0xa5974: bl        #0xb55c0 ; setNeedsDisplay
0xa5978: mov       x0, x19
0xa597c: ldp       x29, x30, [sp, #0x10]
0xa5980: ldp       x20, x19, [sp], #0x20
0xa5984: autibsp   
0xa5988: eor       x16, x30, x30, lsl #1
0xa598c: tbz       x16, #0x3e, #0xa5994
0xa5990: brk       #0xc471
0xa5994: b         #0xab994 ; _objc_release

// methods lgFilterAttached entry=0xa5998
0xa5998: adrp      x8, #0xf9000
0xa599c: ldrsw     x8, [x8, #0xa84]
0xa59a0: ldrb      w0, [x0, x8]
0xa59a4: ret       

// methods lgFilterType entry=0xa59a8
0xa59a8: adrp      x8, #0xf9000
0xa59ac: ldrsw     x8, [x8, #0xa5c]
0xa59b0: ldr       x0, [x0, x8]
0xa59b4: ret       

// methods setLgFilterType: entry=0xa59b8
0xa59b8: adrp      x8, #0xf9000
0xa59bc: ldrsw     x3, [x8, #0xa5c]
0xa59c0: b         #0xaba04 ; _objc_setProperty_nonatomic_copy

// methods lgShapeRect entry=0xa59c4
0xa59c4: adrp      x8, #0xf9000
0xa59c8: ldrsw     x8, [x8, #0xa74]
0xa59cc: add       x8, x0, x8
0xa59d0: ldp       d0, d1, [x8]
0xa59d4: ldp       d2, d3, [x8, #0x10]
0xa59d8: ret       

// methods lgShapeCornerRadius entry=0xa59dc
0xa59dc: adrp      x8, #0xf9000
0xa59e0: ldrsw     x8, [x8, #0xa60]
0xa59e4: ldr       d0, [x0, x8]
0xa59e8: ret       

// methods lgBackdropZoom entry=0xa59ec
0xa59ec: adrp      x8, #0xf9000
0xa59f0: ldrsw     x8, [x8, #0xaf8]
0xa59f4: ldr       d0, [x0, x8]
0xa59f8: ret       

// methods setLgBackdropZoom: entry=0xa59fc
0xa59fc: adrp      x8, #0xf9000
0xa5a00: ldrsw     x8, [x8, #0xaf8]
0xa5a04: str       d0, [x0, x8]
0xa5a08: ret       

// methods .cxx_destruct entry=0xa5a0c
0xa5a0c: pacibsp   
0xa5a10: stp       x20, x19, [sp, #-0x20]!
0xa5a14: stp       x29, x30, [sp, #0x10]
0xa5a18: add       x29, sp, #0x10
0xa5a1c: mov       x19, x0
0xa5a20: adrp      x8, #0xf9000
0xa5a24: ldrsw     x8, [x8, #0xa5c]
0xa5a28: add       x0, x0, x8
0xa5a2c: mov       x1, #0
0xa5a30: bl        #0xaba14 ; _objc_storeStrong
0xa5a34: adrp      x8, #0xf9000
0xa5a38: ldrsw     x8, [x8, #0xae0] ; ref '__TEXT'
0xa5a3c: add       x0, x19, x8
0xa5a40: mov       x1, #0
0xa5a44: bl        #0xaba14 ; _objc_storeStrong
0xa5a48: adrp      x8, #0xf9000
0xa5a4c: ldrsw     x8, [x8, #0xa98] ; ref '__TEXT'
0xa5a50: add       x0, x19, x8
0xa5a54: mov       x1, #0
0xa5a58: bl        #0xaba14 ; _objc_storeStrong
0xa5a5c: adrp      x8, #0xf9000
0xa5a60: ldrsw     x8, [x8, #0xa6c]
0xa5a64: add       x0, x19, x8
0xa5a68: mov       x1, #0
0xa5a6c: bl        #0xaba14 ; _objc_storeStrong
0xa5a70: adrp      x8, #0xf9000
0xa5a74: ldrsw     x8, [x8, #0xac4] ; ref '__text'
0xa5a78: add       x0, x19, x8
0xa5a7c: mov       x1, #0
0xa5a80: bl        #0xaba14 ; _objc_storeStrong
0xa5a84: adrp      x8, #0xf9000
0xa5a88: ldrsw     x8, [x8, #0xaf4]
0xa5a8c: add       x0, x19, x8
0xa5a90: mov       x1, #0
0xa5a94: bl        #0xaba14 ; _objc_storeStrong
0xa5a98: adrp      x8, #0xf9000
0xa5a9c: ldrsw     x8, [x8, #0xaf0]
0xa5aa0: add       x0, x19, x8
0xa5aa4: mov       x1, #0
0xa5aa8: bl        #0xaba14 ; _objc_storeStrong
0xa5aac: adrp      x8, #0xf9000
0xa5ab0: ldrsw     x8, [x8, #0xac0]
0xa5ab4: add       x0, x19, x8
0xa5ab8: mov       x1, #0
0xa5abc: bl        #0xaba14 ; _objc_storeStrong
0xa5ac0: adrp      x8, #0xf9000
0xa5ac4: ldrsw     x8, [x8, #0xaa8]
0xa5ac8: add       x0, x19, x8
0xa5acc: mov       x1, #0
0xa5ad0: bl        #0xaba14 ; _objc_storeStrong
0xa5ad4: adrp      x8, #0xf9000
0xa5ad8: ldrsw     x8, [x8, #0xae4]
0xa5adc: add       x0, x19, x8
0xa5ae0: mov       x1, #0
0xa5ae4: bl        #0xaba14 ; _objc_storeStrong
0xa5ae8: adrp      x8, #0xf9000
0xa5aec: ldrsw     x8, [x8, #0xaa4]
0xa5af0: add       x0, x19, x8
0xa5af4: mov       x1, #0
0xa5af8: bl        #0xaba14 ; _objc_storeStrong
0xa5afc: adrp      x8, #0xf9000
0xa5b00: ldrsw     x8, [x8, #0xaec]
0xa5b04: add       x0, x19, x8
0xa5b08: mov       x1, #0
0xa5b0c: bl        #0xaba14 ; _objc_storeStrong
0xa5b10: adrp      x8, #0xf9000
0xa5b14: ldrsw     x8, [x8, #0xab0]
0xa5b18: add       x0, x19, x8
0xa5b1c: mov       x1, #0
0xa5b20: bl        #0xaba14 ; _objc_storeStrong
0xa5b24: adrp      x8, #0xf9000
0xa5b28: ldrsw     x8, [x8, #0xae8]
0xa5b2c: add       x0, x19, x8
0xa5b30: mov       x1, #0
0xa5b34: bl        #0xaba14 ; _objc_storeStrong
0xa5b38: adrp      x8, #0xf9000
0xa5b3c: ldrsw     x8, [x8, #0xaac]
0xa5b40: add       x0, x19, x8
0xa5b44: mov       x1, #0
0xa5b48: bl        #0xaba14 ; _objc_storeStrong
0xa5b4c: adrp      x8, #0xf9000
0xa5b50: ldrsw     x8, [x8, #0xa7c]
0xa5b54: add       x0, x19, x8
0xa5b58: mov       x1, #0
0xa5b5c: bl        #0xaba14 ; _objc_storeStrong
0xa5b60: adrp      x8, #0xf9000
0xa5b64: ldrsw     x8, [x8, #0xa80]
0xa5b68: add       x0, x19, x8
0xa5b6c: mov       x1, #0
0xa5b70: ldp       x29, x30, [sp, #0x10]
0xa5b74: ldp       x20, x19, [sp], #0x20
0xa5b78: autibsp   
0xa5b7c: eor       x16, x30, x30, lsl #1
0xa5b80: tbz       x16, #0x3e, #0xa5b88
0xa5b84: brk       #0xc471
0xa5b88: b         #0xaba14 ; _objc_storeStrong

// classmethods layerClass entry=0xa1228
0xa1228: adrp      x8, #0xf8000
0xa122c: ldr       x0, [x8, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0xa1230: b         #0xab954 ; _objc_opt_class
