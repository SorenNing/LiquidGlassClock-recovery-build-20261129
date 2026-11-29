// LGVibranceView : UIView
// Raw method type decoding may be unreliable; verify ABI against instructions/properties.
// ivar {"name": "_baseSize", "type": "{CGSize=\"width\"d\"height\"d}", "offset": 8, "size": 16}
// ivar {"name": "_saturation", "type": "d", "offset": 24, "size": 8}
// ivar {"name": "_contrast", "type": "d", "offset": 32, "size": 8}
// ivar {"name": "_brightness", "type": "d", "offset": 40, "size": 8}
// ivar {"name": "_filters", "type": "@\"NSArray\"", "offset": 48, "size": 8}
// ivar {"name": "_backdropConfigured", "type": "B", "offset": 56, "size": 1}
// ivar {"name": "_captureScale", "type": "d", "offset": 64, "size": 8}

// methods initWithFrame: entry=0x93bcc
0x93bcc: adrp      x8, #0xc7000
0x93bd0: ldr       d4, [x8, #0x898]
0x93bd4: adrp      x8, #0xc7000
0x93bd8: ldr       d5, [x8, #0x780]
0x93bdc: b         #0xafbc0 ; initWithFrame:saturation:contrast:

// methods initWithFrame:saturation:contrast: entry=0x93be0
0x93be0: pacibsp   
0x93be4: sub       sp, sp, #0x60
0x93be8: stp       d11, d10, [sp, #0x10]
0x93bec: stp       d9, d8, [sp, #0x20]
0x93bf0: stp       x22, x21, [sp, #0x30]
0x93bf4: stp       x20, x19, [sp, #0x40]
0x93bf8: stp       x29, x30, [sp, #0x50]
0x93bfc: add       x29, sp, #0x50
0x93c00: fmov      d9, d5
0x93c04: fmov      d10, d4
0x93c08: fmov      d8, d3
0x93c0c: fmov      d11, d2
0x93c10: adrp      x8, #0xf9000
0x93c14: ldr       x8, [x8, #0x228] ; class LGVibranceView
0x93c18: stp       x0, x8, [sp]
0x93c1c: adrp      x8, #0xf6000
0x93c20: ldr       x1, [x8, #0x350] ; ref 'initWithFrame:'
0x93c24: mov       x0, sp
0x93c28: bl        #0xab944 ; _objc_msgSendSuper2
0x93c2c: mov       x19, x0
0x93c30: cbz       x0, #0x93d28
0x93c34: adrp      x8, #0xf9000
0x93c38: ldrsw     x8, [x8, #0x930]
0x93c3c: add       x8, x19, x8
0x93c40: stp       d11, d8, [x8]
0x93c44: adrp      x8, #0xf9000
0x93c48: ldrsw     x8, [x8, #0x934]
0x93c4c: str       d10, [x19, x8]
0x93c50: adrp      x8, #0xf9000
0x93c54: ldrsw     x8, [x8, #0x938]
0x93c58: str       d9, [x19, x8]
0x93c5c: adrp      x8, #0xf9000
0x93c60: ldrsw     x8, [x8, #0x93c]
0x93c64: mov       x9, #0x3ff0000000000000
0x93c68: str       x9, [x19, x8]
0x93c6c: mov       x0, x19
0x93c70: mov       w2, #0
0x93c74: bl        #0xb7120 ; setUserInteractionEnabled:
0x93c78: adrp      x8, #0xf8000
0x93c7c: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x93c80: bl        #0xad2e0 ; clearColor
0x93c84: mov       x29, x29
0x93c88: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93c8c: mov       x20, x0
0x93c90: mov       x0, x19
0x93c94: mov       x2, x20
0x93c98: bl        #0xb34e0 ; setBackgroundColor:
0x93c9c: mov       x0, x20
0x93ca0: bl        #0xab994 ; _objc_release
0x93ca4: mov       x0, x19
0x93ca8: mov       w2, #0
0x93cac: bl        #0xb5780 ; setOpaque:
0x93cb0: mov       x0, x19
0x93cb4: mov       w2, #1
0x93cb8: bl        #0xb3820 ; setClipsToBounds:
0x93cbc: fmov      d0, #0.50000000
0x93cc0: fmul      d8, d8, d0
0x93cc4: mov       x0, x19
0x93cc8: bl        #0xb0680 ; layer
0x93ccc: mov       x29, x29
0x93cd0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93cd4: mov       x20, x0
0x93cd8: fmov      d0, d8
0x93cdc: bl        #0xb3ca0 ; setCornerRadius:
0x93ce0: mov       x0, x20
0x93ce4: bl        #0xab994 ; _objc_release
0x93ce8: adrp      x8, #0xdc000
0x93cec: ldr       x8, [x8, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0x93cf0: ldr       x20, [x8]
0x93cf4: mov       x0, x19
0x93cf8: bl        #0xb0680 ; layer
0x93cfc: mov       x29, x29
0x93d00: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93d04: mov       x21, x0
0x93d08: mov       x2, x20
0x93d0c: bl        #0xb3c80 ; setCornerCurve:
0x93d10: mov       x0, x21
0x93d14: bl        #0xab994 ; _objc_release
0x93d18: mov       x0, x19
0x93d1c: bl        #0xac760 ; applyFilters
0x93d20: mov       x0, x19
0x93d24: bl        #0xab9a4 ; _objc_retain
0x93d28: mov       x0, x19
0x93d2c: bl        #0xab994 ; _objc_release
0x93d30: mov       x0, x19
0x93d34: ldp       x29, x30, [sp, #0x50]
0x93d38: ldp       x20, x19, [sp, #0x40]
0x93d3c: ldp       x22, x21, [sp, #0x30]
0x93d40: ldp       d9, d8, [sp, #0x20]
0x93d44: ldp       d11, d10, [sp, #0x10]
0x93d48: add       sp, sp, #0x60
0x93d4c: retab     

// methods didMoveToWindow entry=0x93d50
0x93d50: pacibsp   
0x93d54: sub       sp, sp, #0x30
0x93d58: stp       x20, x19, [sp, #0x10]
0x93d5c: stp       x29, x30, [sp, #0x20]
0x93d60: add       x29, sp, #0x20
0x93d64: mov       x19, x0
0x93d68: adrp      x8, #0xf9000
0x93d6c: ldr       x8, [x8, #0x228] ; class LGVibranceView
0x93d70: stp       x0, x8, [sp]
0x93d74: adrp      x8, #0xf4000
0x93d78: ldr       x1, [x8, #0xe08] ; ref 'didMoveToWindow'
0x93d7c: mov       x0, sp
0x93d80: bl        #0xab944 ; _objc_msgSendSuper2
0x93d84: mov       x0, x19
0x93d88: bl        #0xac760 ; applyFilters
0x93d8c: ldp       x29, x30, [sp, #0x20]
0x93d90: ldp       x20, x19, [sp, #0x10]
0x93d94: add       sp, sp, #0x30
0x93d98: retab     

// methods layoutSubviews entry=0x93d9c
0x93d9c: pacibsp   
0x93da0: sub       sp, sp, #0x30
0x93da4: stp       x20, x19, [sp, #0x10]
0x93da8: stp       x29, x30, [sp, #0x20]
0x93dac: add       x29, sp, #0x20
0x93db0: mov       x19, x0
0x93db4: adrp      x8, #0xf9000
0x93db8: ldr       x8, [x8, #0x228] ; class LGVibranceView
0x93dbc: stp       x0, x8, [sp]
0x93dc0: adrp      x8, #0xf4000
0x93dc4: ldr       x1, [x8, #0xda8] ; ref 'layoutSubviews'
0x93dc8: mov       x0, sp
0x93dcc: bl        #0xab944 ; _objc_msgSendSuper2
0x93dd0: mov       x0, x19
0x93dd4: bl        #0xac760 ; applyFilters
0x93dd8: ldp       x29, x30, [sp, #0x20]
0x93ddc: ldp       x20, x19, [sp, #0x10]
0x93de0: add       sp, sp, #0x30
0x93de4: retab     

// methods brightness entry=0x93de8
0x93de8: adrp      x8, #0xf9000
0x93dec: ldrsw     x8, [x8, #0x940] ; ref '__TEXT'
0x93df0: ldr       d0, [x0, x8]
0x93df4: ret       

// methods setCaptureScale: entry=0x93df8
0x93df8: fmov      x8, d0
0x93dfc: ands      x9, x8, #0x7fffffffffffffff
0x93e00: sub       x10, x9, #1
0x93e04: mov       x11, #0xfffffffffffff
0x93e08: cmp       x10, x11
0x93e0c: cset      w10, lo
0x93e10: mov       x11, #-0x10000000000000
0x93e14: add       x9, x9, x11
0x93e18: lsr       x9, x9, #0x35
0x93e1c: cmp       x9, #0x3ff
0x93e20: cset      w9, lo
0x93e24: cmp       x8, #0
0x93e28: csel      w9, wzr, w9, ge
0x93e2c: csel      w10, wzr, w10, ge
0x93e30: ands      x8, x8, #0x7fffffffffffffff
0x93e34: csinc     w10, w10, wzr, ne
0x93e38: mov       x11, #0x7ff0000000000000
0x93e3c: cmp       x8, x11
0x93e40: csinc     w8, w10, wzr, ne
0x93e44: csinc     w8, w8, wzr, le
0x93e48: orr       w8, w8, w9
0x93e4c: tbnz      w8, #0, #0x93e70
0x93e50: adrp      x8, #0xf9000
0x93e54: ldrsw     x8, [x8, #0x93c]
0x93e58: ldr       d1, [x0, x8]
0x93e5c: fabd      d1, d1, d0
0x93e60: adrp      x9, #0xc5000
0x93e64: ldr       d2, [x9, #0x968]
0x93e68: fcmp      d1, d2
0x93e6c: b.pl      #0x93e74
0x93e70: ret       
0x93e74: str       d0, [x0, x8]
0x93e78: adrp      x8, #0xf9000
0x93e7c: ldrsw     x8, [x8, #0x944]
0x93e80: strb      wzr, [x0, x8]
0x93e84: b         #0xac760 ; applyFilters

// methods setBrightness: entry=0x93e88
0x93e88: adrp      x8, #0xf9000
0x93e8c: ldrsw     x8, [x8, #0x940] ; ref '__TEXT'
0x93e90: ldr       d1, [x0, x8]
0x93e94: fabd      d1, d1, d0
0x93e98: adrp      x9, #0xc5000
0x93e9c: ldr       d2, [x9, #0x968]
0x93ea0: fcmp      d1, d2
0x93ea4: b.pl      #0x93eac
0x93ea8: ret       

// methods applyFilters entry=0x93ef8
0x93ef8: pacibsp   
0x93efc: stp       x24, x23, [sp, #-0x40]!
0x93f00: stp       x22, x21, [sp, #0x10]
0x93f04: stp       x20, x19, [sp, #0x20]
0x93f08: stp       x29, x30, [sp, #0x30]
0x93f0c: add       x29, sp, #0x30
0x93f10: mov       x19, x0
0x93f14: adrp      x0, #0xe1000
0x93f18: add       x0, x0, #0xc8 ; CFSTR 'CABackdropLayer'
0x93f1c: bl        #0xab314 ; _NSClassFromString
0x93f20: cbz       x0, #0x94194
0x93f24: mov       x20, x0
0x93f28: mov       x0, x19
0x93f2c: bl        #0xb0680 ; layer
0x93f30: mov       x29, x29
0x93f34: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93f38: mov       x21, x0
0x93f3c: mov       x1, x20
0x93f40: bl        #0xab964 ; _objc_opt_isKindOfClass
0x93f44: mov       x20, x0
0x93f48: mov       x0, x21
0x93f4c: bl        #0xab994 ; _objc_release
0x93f50: tbz       w20, #0, #0x94194
0x93f54: adrp      x8, #0xf9000
0x93f58: ldrsw     x22, [x8, #0x944]
0x93f5c: ldrb      w8, [x19, x22]
0x93f60: tbnz      w8, #0, #0x94028
0x93f64: mov       x0, x19
0x93f68: bl        #0xb0680 ; layer
0x93f6c: mov       x29, x29
0x93f70: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93f74: mov       x20, x0
0x93f78: adrp      x2, #0xdc000
0x93f7c: ldr       x2, [x2, #0x7f8] ; ('sym', '___kCFBooleanFalse')
0x93f80: adrp      x3, #0xe5000
0x93f84: add       x3, x3, #0x9e8 ; CFSTR 'layerUsesCoreImageFilters'
0x93f88: bl        #0xb7180 ; setValue:forKey:
0x93f8c: mov       x0, x20
0x93f90: bl        #0xab994 ; _objc_release
0x93f94: mov       x0, x19
0x93f98: bl        #0xb0680 ; layer
0x93f9c: mov       x29, x29
0x93fa0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93fa4: mov       x20, x0
0x93fa8: adrp      x2, #0xdc000
0x93fac: ldr       x2, [x2, #0x800] ; ('sym', '___kCFBooleanTrue')
0x93fb0: adrp      x3, #0xe5000
0x93fb4: add       x3, x3, #0xa08 ; CFSTR 'windowServerAware'
0x93fb8: bl        #0xb7180 ; setValue:forKey:
0x93fbc: mov       x0, x20
0x93fc0: bl        #0xab994 ; _objc_release
0x93fc4: mov       x0, x19
0x93fc8: bl        #0xb0680 ; layer
0x93fcc: mov       x29, x29
0x93fd0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93fd4: mov       x20, x0
0x93fd8: adrp      x8, #0xf8000
0x93fdc: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x93fe0: adrp      x8, #0xf9000
0x93fe4: ldrsw     x8, [x8, #0x93c]
0x93fe8: ldr       d0, [x19, x8]
0x93fec: bl        #0xb16a0 ; numberWithDouble:
0x93ff0: mov       x29, x29
0x93ff4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x93ff8: mov       x21, x0
0x93ffc: adrp      x3, #0xe1000
0x94000: add       x3, x3, #0xe8 ; CFSTR 'scale'
0x94004: mov       x0, x20
0x94008: mov       x2, x21
0x9400c: bl        #0xb7180 ; setValue:forKey:
0x94010: mov       x0, x21
0x94014: bl        #0xab994 ; _objc_release
0x94018: mov       x0, x20
0x9401c: bl        #0xab994 ; _objc_release
0x94020: mov       w8, #1
0x94024: strb      w8, [x19, x22]
0x94028: adrp      x8, #0xf9000
0x9402c: ldrsw     x23, [x8, #0x948]
0x94030: ldr       x0, [x19, x23]
0x94034: bl        #0xadd80 ; count
0x94038: cbnz      x0, #0x94144
0x9403c: adrp      x8, #0xf9000
0x94040: ldrsw     x8, [x8, #0x934]
0x94044: ldr       d0, [x19, x8]
0x94048: adrp      x8, #0xf9000
0x9404c: ldrsw     x8, [x8, #0x938]
0x94050: ldr       d1, [x19, x8]
0x94054: bl        #0x9394c ; _LGVibranceFilters
0x94058: mov       x29, x29
0x9405c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94060: mov       x21, x0
0x94064: bl        #0xb1380 ; mutableCopy
0x94068: mov       x20, x0
0x9406c: mov       x0, x21
0x94070: bl        #0xab994 ; _objc_release
0x94074: adrp      x8, #0xf9000
0x94078: ldrsw     x22, [x8, #0x940] ; ref '__TEXT'
0x9407c: ldr       d0, [x19, x22]
0x94080: fabs      d0, d0
0x94084: adrp      x8, #0xc5000
0x94088: ldr       d1, [x8, #0x968]
0x9408c: fcmp      d0, d1
0x94090: b.le      #0x94124
0x94094: adrp      x0, #0xe0000
0x94098: add       x0, x0, #0x628 ; CFSTR 'CAFilter'
0x9409c: bl        #0xab314 ; _NSClassFromString
0x940a0: mov       x21, x0
0x940a4: cbz       x0, #0x9411c
0x940a8: adrp      x0, #0xe0000
0x940ac: add       x0, x0, #0x668 ; CFSTR 'filterWithType:'
0x940b0: bl        #0xab344 ; _NSSelectorFromString
0x940b4: mov       x1, x0
0x940b8: adrp      x2, #0xe0000
0x940bc: add       x2, x2, #0x708 ; CFSTR 'colorBrightness'
0x940c0: mov       x0, x21
0x940c4: bl        #0xab934 ; _objc_msgSend
0x940c8: mov       x29, x29
0x940cc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x940d0: mov       x21, x0
0x940d4: cbz       x0, #0x9411c
0x940d8: adrp      x8, #0xf8000
0x940dc: ldr       x0, [x8, #0xd08] ; ('sym', '_OBJC_CLASS_$_NSNumber')
0x940e0: ldr       d0, [x19, x22]
0x940e4: bl        #0xb16a0 ; numberWithDouble:
0x940e8: mov       x29, x29
0x940ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x940f0: mov       x22, x0
0x940f4: adrp      x3, #0xe0000
0x940f8: add       x3, x3, #0x728 ; CFSTR 'inputAmount'
0x940fc: mov       x0, x21
0x94100: mov       x2, x22
0x94104: bl        #0xb7180 ; setValue:forKey:
0x94108: mov       x0, x22
0x9410c: bl        #0xab994 ; _objc_release
0x94110: mov       x0, x20
0x94114: mov       x2, x21
0x94118: bl        #0xac1c0 ; addObject:
0x9411c: mov       x0, x21
0x94120: bl        #0xab994 ; _objc_release
0x94124: mov       x0, x20
0x94128: bl        #0xadd00 ; copy
0x9412c: ldr       x8, [x19, x23]
0x94130: str       x0, [x19, x23]
0x94134: mov       x0, x8
0x94138: bl        #0xab994 ; _objc_release
0x9413c: mov       x0, x20
0x94140: bl        #0xab994 ; _objc_release
0x94144: ldr       x0, [x19, x23]
0x94148: bl        #0xadd80 ; count
0x9414c: cbz       x0, #0x94194
0x94150: mov       x0, x19
0x94154: bl        #0xb0680 ; layer
0x94158: mov       x29, x29
0x9415c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94160: mov       x20, x0
0x94164: bl        #0xaec40 ; filters
0x94168: mov       x29, x29
0x9416c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x94170: mov       x21, x0
0x94174: ldr       x2, [x19, x23]
0x94178: bl        #0xb0160 ; isEqualToArray:
0x9417c: mov       x22, x0
0x94180: mov       x0, x21
0x94184: bl        #0xab994 ; _objc_release
0x94188: mov       x0, x20
0x9418c: bl        #0xab994 ; _objc_release
0x94190: tbz       w22, #0, #0x941a8
0x94194: ldp       x29, x30, [sp, #0x30]
0x94198: ldp       x20, x19, [sp, #0x20]
0x9419c: ldp       x22, x21, [sp, #0x10]
0x941a0: ldp       x24, x23, [sp], #0x40
0x941a4: retab     
0x941a8: ldr       x20, [x19, x23]
0x941ac: mov       x0, x19
0x941b0: bl        #0xb0680 ; layer
0x941b4: mov       x29, x29
0x941b8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x941bc: mov       x19, x0
0x941c0: mov       x2, x20
0x941c4: bl        #0xb4480 ; setFilters:
0x941c8: mov       x0, x19
0x941cc: ldp       x29, x30, [sp, #0x30]
0x941d0: ldp       x20, x19, [sp, #0x20]
0x941d4: ldp       x22, x21, [sp, #0x10]
0x941d8: ldp       x24, x23, [sp], #0x40
0x941dc: autibsp   
0x941e0: eor       x16, x30, x30, lsl #1
0x941e4: tbz       x16, #0x3e, #0x941ec
0x941e8: brk       #0xc471
0x941ec: b         #0xab994 ; _objc_release
0x941f0: b         #0x941fc
0x941f4: b         #0x941fc
0x941f8: b         #0x941fc
0x941fc: cmp       w1, #1
0x94200: b.ne      #0x9422c
0x94204: bl        #0xab894 ; _objc_begin_catch
0x94208: ldp       x29, x30, [sp, #0x30]
0x9420c: ldp       x20, x19, [sp, #0x20]
0x94210: ldp       x22, x21, [sp, #0x10]
0x94214: ldp       x24, x23, [sp], #0x40
0x94218: autibsp   
0x9421c: eor       x16, x30, x30, lsl #1
0x94220: tbz       x16, #0x3e, #0x94228
0x94224: brk       #0xc471
0x94228: b         #0xab8c4 ; _objc_end_catch
0x9422c: bl        #0xab444 ; __Unwind_Resume

// methods updateShapeForBounds: entry=0x94230
0x94230: pacibsp   
0x94234: stp       x20, x19, [sp, #-0x20]!
0x94238: stp       x29, x30, [sp, #0x10]
0x9423c: add       x29, sp, #0x10
0x94240: mov       x19, x0
0x94244: adrp      x8, #0xf9000
0x94248: ldrsw     x8, [x8, #0x930]
0x9424c: add       x8, x0, x8
0x94250: stp       d2, d3, [x8]
0x94254: bl        #0xb4580 ; setFrame:
0x94258: fmov      d0, #1.00000000
0x9425c: fmov      d1, #1.00000000
0x94260: fmov      d2, #1.00000000
0x94264: movi      d3, #0000000000000000
0x94268: movi      d4, #0000000000000000
0x9426c: mov       x0, x19
0x94270: ldp       x29, x30, [sp, #0x10]
0x94274: ldp       x20, x19, [sp], #0x20
0x94278: autibsp   
0x9427c: eor       x16, x30, x30, lsl #1
0x94280: tbz       x16, #0x3e, #0x94288
0x94284: brk       #0xc471
0x94288: b         #0xb8e00 ; updateShapeWithScale:stretchX:stretchY:shiftX:shiftY:

// methods updateShapeWithScale:stretchX:stretchY:shiftX:shiftY: entry=0x9428c
0x9428c: pacibsp   
0x94290: stp       d15, d14, [sp, #-0x70]!
0x94294: stp       d13, d12, [sp, #0x10]
0x94298: stp       d11, d10, [sp, #0x20]
0x9429c: stp       d9, d8, [sp, #0x30]
0x942a0: stp       x22, x21, [sp, #0x40]
0x942a4: stp       x20, x19, [sp, #0x50]
0x942a8: stp       x29, x30, [sp, #0x60]
0x942ac: add       x29, sp, #0x60
0x942b0: fmov      d8, d4
0x942b4: fmov      d9, d3
0x942b8: fmov      d10, d2
0x942bc: fmov      d12, d1
0x942c0: fmov      d11, d0
0x942c4: mov       x19, x0
0x942c8: bl        #0xb8060 ; superview
0x942cc: mov       x29, x29
0x942d0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x942d4: mov       x20, x0
0x942d8: cbz       x0, #0x94308
0x942dc: mov       x0, x19
0x942e0: bl        #0xb8060 ; superview
0x942e4: mov       x29, x29
0x942e8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x942ec: mov       x21, x0
0x942f0: bl        #0xacf00 ; bounds
0x942f4: fmov      d14, d2
0x942f8: fmov      d13, d3
0x942fc: mov       x0, x21
0x94300: bl        #0xab994 ; _objc_release
0x94304: b         #0x94318
0x94308: adrp      x8, #0xf9000
0x9430c: ldrsw     x8, [x8, #0x930]
0x94310: add       x8, x19, x8
0x94314: ldp       d14, d13, [x8]
0x94318: mov       x0, x20
0x9431c: bl        #0xab994 ; _objc_release
0x94320: fcmp      d14, #0.0
0x94324: mov       x8, #0x404e000000000000
0x94328: fmov      d0, x8
0x9432c: fcsel     d14, d14, d0, gt
0x94330: fcmp      d13, #0.0
0x94334: fcsel     d13, d13, d0, gt
0x94338: fmul      d0, d14, d11
0x9433c: fmul      d2, d0, d12
0x94340: fmul      d0, d13, d11
0x94344: fmul      d3, d0, d10
0x94348: movi      d0, #0000000000000000
0x9434c: movi      d1, #0000000000000000
0x94350: mov       x0, x19
0x94354: bl        #0xb36c0 ; setBounds:
0x94358: fmov      d10, #0.50000000
0x9435c: fmadd     d0, d14, d10, d9
0x94360: fmadd     d1, d13, d10, d8
0x94364: mov       x0, x19
0x94368: bl        #0xb37c0 ; setCenter:
0x9436c: mov       x0, x19
0x94370: bl        #0xacf00 ; bounds
0x94374: bl        #0xab114 ; _CGRectGetHeight
0x94378: fmul      d8, d0, d10
0x9437c: mov       x0, x19
0x94380: bl        #0xb0680 ; layer
0x94384: mov       x29, x29
0x94388: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9438c: mov       x19, x0
0x94390: fmov      d0, d8
0x94394: bl        #0xb3ca0 ; setCornerRadius:
0x94398: mov       x0, x19
0x9439c: ldp       x29, x30, [sp, #0x60]
0x943a0: ldp       x20, x19, [sp, #0x50]
0x943a4: ldp       x22, x21, [sp, #0x40]
0x943a8: ldp       d9, d8, [sp, #0x30]
0x943ac: ldp       d11, d10, [sp, #0x20]
0x943b0: ldp       d13, d12, [sp, #0x10]
0x943b4: ldp       d15, d14, [sp], #0x70
0x943b8: autibsp   
0x943bc: eor       x16, x30, x30, lsl #1
0x943c0: tbz       x16, #0x3e, #0x943c8
0x943c4: brk       #0xc471
0x943c8: b         #0xab994 ; _objc_release

// methods captureScale entry=0x943cc
0x943cc: adrp      x8, #0xf9000
0x943d0: ldrsw     x8, [x8, #0x93c]
0x943d4: ldr       d0, [x0, x8]
0x943d8: ret       

// methods .cxx_destruct entry=0x943dc
0x943dc: adrp      x8, #0xf9000
0x943e0: ldrsw     x8, [x8, #0x948]
0x943e4: add       x0, x0, x8
0x943e8: mov       x1, #0
0x943ec: b         #0xaba14 ; _objc_storeStrong

// classmethods layerClass entry=0x93b8c
0x93b8c: pacibsp   
0x93b90: stp       x29, x30, [sp, #-0x10]!
0x93b94: mov       x29, sp
0x93b98: adrp      x0, #0xe1000
0x93b9c: add       x0, x0, #0xc8 ; CFSTR 'CABackdropLayer'
0x93ba0: bl        #0xab314 ; _NSClassFromString
0x93ba4: cbnz      x0, #0x93bb4
0x93ba8: adrp      x8, #0xf8000
0x93bac: ldr       x0, [x8, #0xcf8] ; ('sym', '_OBJC_CLASS_$_CALayer')
0x93bb0: bl        #0xab954 ; _objc_opt_class
0x93bb4: ldp       x29, x30, [sp], #0x10
0x93bb8: autibsp   
0x93bbc: eor       x16, x30, x30, lsl #1
0x93bc0: tbz       x16, #0x3e, #0x93bc8
0x93bc4: brk       #0xc471
0x93bc8: b         #0xab9c4 ; _objc_retainAutoreleaseReturnValue
