// LGClockArtworkState : NSObject  instanceSize=216
//   +0x08 B                                  _hasDateRestGeometry
//   +0x09 B                                  _hasDateRestMinXInOwner
//   +0x0a B                                  _compact
//   +0x0b B                                  _animating
//   +0x0c B                                  _solidApplied
//   +0x0d B                                  _dateLoggedFinal
//   +0x10 @"UIView"                          _subtitle
//   +0x18 d                                  _dateRestMinXInOwner
//   +0x20 d                                  _expandedHeight
//   +0x28 d                                  _root
//   +0x30 d                                  _shape
//   +0x38 d                                  _date
//   +0x40 d                                  _fromRoot
//   +0x48 d                                  _fromShape
//   +0x50 d                                  _fromDate
//   +0x58 d                                  _began
//   +0x60 d                                  _lastDateLogTime
//   +0x68 Q                                  _dateLogCount
//   +0x70 Q                                  _dateTransition
//   +0x78 {CGPoint="x"d"y"d}                 _dateRestCenter
//   +0x88 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _dateRestBounds
//   +0xa8 {CGAffineTransform="a"d"b"d"c"d"d"d"tx"d"ty"d} _dateTransform

// == [inst] captureRestGeometryIfNeeded  types=v16@0:8  imp=0x666f8 entry=0x66700
  0x66700: pacibsp  
  0x66704: sub      sp, sp, #0xb0
  0x66708: stp      x20, x19, [sp, #0x90]
  0x6670c: stp      x29, x30, [sp, #0xa0]
  0x66710: add      x29, sp, #0xa0
  0x66714: mov      x19, x0
  0x66718: bl       #0xaf520  ; objc: hasDateRestGeometry
  0x6671c: tbnz     w0, #0, #0x66874
  0x66720: mov      x0, x19
  0x66724: bl       #0xad600  ; objc: compact
  0x66728: tbnz     w0, #0, #0x66874
  0x6672c: mov      x0, x19
  0x66730: bl       #0xac540  ; objc: animating
  0x66734: tbnz     w0, #0, #0x66874
  0x66738: mov      x0, x19
  0x6673c: bl       #0xb8000  ; objc: subtitle
  0x66740: mov      x29, x29
  0x66744: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66748: mov      x20, x0
  0x6674c: bl       #0xab994  ; objc: _objc_release
  0x66750: cbz      x20, #0x66874
  0x66754: mov      x0, x19
  0x66758: bl       #0xb8000  ; objc: subtitle
  0x6675c: mov      x29, x29
  0x66760: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66764: mov      x20, x0
  0x66768: cbz      x0, #0x66794
  0x6676c: sub      x8, x29, #0x40
  0x66770: mov      x0, x20
  0x66774: bl       #0xb8980  ; objc: transform
  0x66778: sub      x0, x29, #0x40
  0x6677c: bl       #0xaae04  ; objc: _CGAffineTransformIsIdentity
  0x66780: tbnz     w0, #0, #0x667d4
  0x66784: sub      x8, x29, #0x40
  0x66788: mov      x0, x20
  0x6678c: bl       #0xb8980  ; objc: transform
  0x66790: b        #0x667b8
  0x66794: movi     v0.2d, #0000000000000000
  0x66798: stp      q0, q0, [x29, #-0x30]
  0x6679c: stur     q0, [x29, #-0x40]
  0x667a0: sub      x0, x29, #0x40
  0x667a4: bl       #0xaae04  ; objc: _CGAffineTransformIsIdentity
  0x667a8: tbnz     w0, #0, #0x667d4
  0x667ac: movi     v0.2d, #0000000000000000
  0x667b0: stp      q0, q0, [x29, #-0x30]
  0x667b4: stur     q0, [x29, #-0x40]
  0x667b8: add      x8, sp, #0x30
  0x667bc: mov      x0, x19
  0x667c0: bl       #0xae0e0  ; objc: dateTransform
  0x667c4: sub      x0, x29, #0x40
  0x667c8: add      x1, sp, #0x30
  0x667cc: bl       #0xaadf4  ; objc: _CGAffineTransformEqualToTransform
  0x667d0: cbz      w0, #0x6686c
  0x667d4: mov      x0, x20
  0x667d8: bl       #0xacf00  ; objc: bounds
  0x667dc: mov      x0, x19
  0x667e0: bl       #0xb3e20  ; objc: setDateRestBounds:
  0x667e4: mov      x0, x20
  0x667e8: bl       #0xad1a0  ; objc: center
  0x667ec: mov      x0, x19
  0x667f0: bl       #0xb3e40  ; objc: setDateRestCenter:
  0x667f4: cbz      x20, #0x66820
  0x667f8: sub      x8, x29, #0x40
  0x667fc: mov      x0, x20
  0x66800: bl       #0xb8980  ; objc: transform
  0x66804: sub      x0, x29, #0x40
  0x66808: bl       #0xaae04  ; objc: _CGAffineTransformIsIdentity
  0x6680c: cbz      w0, #0x66860
  0x66810: mov      x8, sp
  0x66814: mov      x0, x20
  0x66818: bl       #0xb8980  ; objc: transform
  0x6681c: b        #0x66844
  0x66820: movi     v0.2d, #0000000000000000
  0x66824: stp      q0, q0, [x29, #-0x30]
  0x66828: stur     q0, [x29, #-0x40]
  0x6682c: sub      x0, x29, #0x40
  0x66830: bl       #0xaae04  ; objc: _CGAffineTransformIsIdentity
  0x66834: tbz      w0, #0, #0x66860
  0x66838: movi     v0.2d, #0000000000000000
  0x6683c: stp      q0, q0, [sp, #0x10]
  0x66840: str      q0, [sp]
  0x66844: ldp      q0, q1, [sp]
  0x66848: stp      q0, q1, [x29, #-0x40]
  0x6684c: ldr      q0, [sp, #0x20]
  0x66850: stur     q0, [x29, #-0x20]
  0x66854: sub      x2, x29, #0x40
  0x66858: mov      x0, x19
  0x6685c: bl       #0xb3e80  ; objc: setDateTransform:
  0x66860: mov      x0, x19
  0x66864: mov      w2, #1
  0x66868: bl       #0xb4820  ; objc: setHasDateRestGeometry:
  0x6686c: mov      x0, x20
  0x66870: bl       #0xab994  ; objc: _objc_release
  0x66874: ldp      x29, x30, [sp, #0xa0]
  0x66878: ldp      x20, x19, [sp, #0x90]
  0x6687c: add      sp, sp, #0xb0
  0x66880: retab    

// == [inst] captureRestMinXInOwner:  types=d16@0:8  imp=0x6687c entry=0x66884
  0x66884: pacibsp  
  0x66888: stp      d9, d8, [sp, #-0x30]!
  0x6688c: stp      x20, x19, [sp, #0x10]
  0x66890: stp      x29, x30, [sp, #0x20]
  0x66894: add      x29, sp, #0x20
  0x66898: fmov     d8, d0
  0x6689c: mov      x19, x0
  0x668a0: bl       #0xaf540  ; objc: hasDateRestMinXInOwner
  0x668a4: tbnz     w0, #0, #0x668c0
  0x668a8: mov      x0, x19
  0x668ac: bl       #0xad600  ; objc: compact
  0x668b0: tbnz     w0, #0, #0x668c0
  0x668b4: mov      x0, x19
  0x668b8: bl       #0xac540  ; objc: animating
  0x668bc: tbz      w0, #0, #0x668d0
  0x668c0: ldp      x29, x30, [sp, #0x20]
  0x668c4: ldp      x20, x19, [sp, #0x10]
  0x668c8: ldp      d9, d8, [sp], #0x30
  0x668cc: retab    
  0x668d0: mov      x0, x19
  0x668d4: fmov     d0, d8
  0x668d8: bl       #0xb3e60  ; objc: setDateRestMinXInOwner:
  0x668dc: mov      x0, x19
  0x668e0: mov      w2, #1
  0x668e4: ldp      x29, x30, [sp, #0x20]
  0x668e8: ldp      x20, x19, [sp, #0x10]
  0x668ec: ldp      d9, d8, [sp], #0x30
  0x668f0: autibsp  
  0x668f4: eor      x16, x30, x30, lsl #1
  0x668f8: tbz      x16, #0x3e, #0x66900
  0x668fc: brk      #0xc471
  0x66900: b        #0xb4840  ; objc: setHasDateRestMinXInOwner:

// == [inst] restoreDate  types=v16@0:8  imp=0x668fc entry=0x66904
  0x66904: pacibsp  
  0x66908: sub      sp, sp, #0x50
  0x6690c: stp      x20, x19, [sp, #0x30]
  0x66910: stp      x29, x30, [sp, #0x40]
  0x66914: add      x29, sp, #0x40
  0x66918: mov      x19, x0
  0x6691c: bl       #0xb8000  ; objc: subtitle
  0x66920: mov      x29, x29
  0x66924: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66928: mov      x20, x0
  0x6692c: bl       #0xab994  ; objc: _objc_release
  0x66930: cbz      x20, #0x669b8
  0x66934: mov      x0, x19
  0x66938: bl       #0xb8000  ; objc: subtitle
  0x6693c: mov      x29, x29
  0x66940: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66944: adrp     x8, #0xf8000
  0x66948: ldr      x20, [x8, #0xd80]  ; classref UIView
  0x6694c: mov      x8, sp
  0x66950: adrp     x16, #0xdc000
  0x66954: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x66958: mov      x17, x8
  0x6695c: movk     x17, #0x6ae1, lsl #48
  0x66960: pacda    x16, x17
  0x66964: str      x16, [sp]
  0x66968: adrp     x9, #0xc5000
  0x6696c: ldr      d0, [x9, #0x8f0]
  0x66970: str      d0, [sp, #8]
  0x66974: add      x8, x8, #0x10
  0x66978: adrp     x9, #0xdc000
  0x6697c: add      x9, x9, #0xbc0
  0x66980: adrp     x16, #0x66000
  0x66984: add      x16, x16, #0x9c8
  0x66988: pacia    x16, x8
  0x6698c: stp      x16, x9, [sp, #0x10]
  0x66990: stp      x0, x19, [sp, #0x20]
  0x66994: bl       #0xab9a4  ; objc: _objc_retain
  0x66998: mov      x19, x0
  0x6699c: mov      x2, sp
  0x669a0: mov      x0, x20
  0x669a4: bl       #0xb1e20  ; objc: performWithoutAnimation:
  0x669a8: ldr      x0, [sp, #0x20]
  0x669ac: bl       #0xab994  ; objc: _objc_release
  0x669b0: mov      x0, x19
  0x669b4: bl       #0xab994  ; objc: _objc_release
  0x669b8: ldp      x29, x30, [sp, #0x40]
  0x669bc: ldp      x20, x19, [sp, #0x30]
  0x669c0: add      sp, sp, #0x50
  0x669c4: retab    

// == [inst] update:  types=B16@0:8  imp=0x66a7c entry=0x66a84
  0x66a84: pacibsp  
  0x66a88: sub      sp, sp, #0x130
  0x66a8c: stp      d15, d14, [sp, #0x90]
  0x66a90: stp      d13, d12, [sp, #0xa0]
  0x66a94: stp      d11, d10, [sp, #0xb0]
  0x66a98: stp      d9, d8, [sp, #0xc0]
  0x66a9c: stp      x28, x27, [sp, #0xd0]
  0x66aa0: stp      x26, x25, [sp, #0xe0]
  0x66aa4: stp      x24, x23, [sp, #0xf0]
  0x66aa8: stp      x22, x21, [sp, #0x100]
  0x66aac: stp      x20, x19, [sp, #0x110]
  0x66ab0: stp      x29, x30, [sp, #0x120]
  0x66ab4: add      x29, sp, #0x120
  0x66ab8: mov      x20, x2
  0x66abc: mov      x19, x0
  0x66ac0: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x66ac4: fmov     d8, d0
  0x66ac8: mov      x0, x19
  0x66acc: bl       #0xac540  ; objc: animating
  0x66ad0: cbz      w0, #0x66c20
  0x66ad4: mov      x0, x19
  0x66ad8: bl       #0xad600  ; objc: compact
  0x66adc: mov      x21, x0
  0x66ae0: mov      x0, x19
  0x66ae4: bl       #0xacce0  ; objc: began
  0x66ae8: mov      x8, #0
  0x66aec: fsub     d0, d8, d0
  0x66af0: adrp     x9, #0xc6000
  0x66af4: add      x9, x9, #0xbc8
  0x66af8: adrp     x10, #0xc6000
  0x66afc: add      x10, x10, #0x528
  0x66b00: cmp      w21, #0
  0x66b04: csel     x9, x10, x9, ne
  0x66b08: mov      w10, #0x1f
  0x66b0c: mov      w11, #0x34
  0x66b10: csel     x10, x11, x10, ne
  0x66b14: add      x11, x9, #0x20
  0x66b18: sub      x12, x10, #1
  0x66b1c: cmp      x12, x8
  0x66b20: b.eq     #0x66b38
  0x66b24: ldr      d1, [x11], #0x20
  0x66b28: add      x8, x8, #1
  0x66b2c: fcmp     d1, d0
  0x66b30: b.mi     #0x66b1c
  0x66b34: b        #0x66b44
  0x66b38: lsl      x8, x10, #5
  0x66b3c: ldr      d1, [x9, x8]
  0x66b40: mov      x8, x10
  0x66b44: add      x8, x9, x8, lsl #5
  0x66b48: ldp      d2, d3, [x8, #-0x20]
  0x66b4c: fsub     d0, d0, d2
  0x66b50: fsub     d1, d1, d2
  0x66b54: fdiv     d0, d0, d1
  0x66b58: movi     d1, #0000000000000000
  0x66b5c: fmaxnm   d0, d0, d1
  0x66b60: fmov     d10, #1.00000000
  0x66b64: fcmp     d0, d10
  0x66b68: fcsel    d0, d10, d0, gt
  0x66b6c: ldp      d1, d2, [x8, #8]
  0x66b70: fsub     d1, d1, d3
  0x66b74: fmadd    d11, d0, d1, d3
  0x66b78: ldp      d1, d3, [x8, #-0x10]
  0x66b7c: fsub     d2, d2, d1
  0x66b80: fmadd    d12, d0, d2, d1
  0x66b84: ldr      d1, [x8, #0x18]
  0x66b88: fsub     d1, d1, d3
  0x66b8c: fmadd    d13, d0, d1, d3
  0x66b90: mov      x0, x19
  0x66b94: bl       #0xad600  ; objc: compact
  0x66b98: ucvtf    d14, w0
  0x66b9c: mov      x0, x19
  0x66ba0: bl       #0xaf000  ; objc: fromRoot
  0x66ba4: fmov     d9, d0
  0x66ba8: mov      x0, x19
  0x66bac: bl       #0xaf000  ; objc: fromRoot
  0x66bb0: fsub     d0, d14, d0
  0x66bb4: fmadd    d0, d0, d11, d9
  0x66bb8: mov      x0, x19
  0x66bbc: bl       #0xb62a0  ; objc: setRoot:
  0x66bc0: mov      x0, x19
  0x66bc4: bl       #0xaf020  ; objc: fromShape
  0x66bc8: fmov     d9, d0
  0x66bcc: mov      x0, x19
  0x66bd0: bl       #0xaf020  ; objc: fromShape
  0x66bd4: fsub     d0, d14, d0
  0x66bd8: fmadd    d0, d0, d12, d9
  0x66bdc: mov      x0, x19
  0x66be0: bl       #0xb64e0  ; objc: setShape:
  0x66be4: mov      x0, x19
  0x66be8: bl       #0xaefe0  ; objc: fromDate
  0x66bec: fmov     d9, d0
  0x66bf0: mov      x0, x19
  0x66bf4: bl       #0xaefe0  ; objc: fromDate
  0x66bf8: fsub     d0, d14, d0
  0x66bfc: fmadd    d0, d0, d13, d9
  0x66c00: mov      x0, x19
  0x66c04: bl       #0xb3da0  ; objc: setDate:
  0x66c08: fminnm   d0, d11, d12
  0x66c0c: fminnm   d0, d0, d13
  0x66c10: fcmp     d0, d10
  0x66c14: cset     w2, mi
  0x66c18: mov      x0, x19
  0x66c1c: bl       #0xb3340  ; objc: setAnimating:
  0x66c20: mov      x0, x19
  0x66c24: bl       #0xad600  ; objc: compact
  0x66c28: cmp      w0, w20
  0x66c2c: b.eq     #0x66d8c
  0x66c30: mov      x0, x19
  0x66c34: bl       #0xad600  ; objc: compact
  0x66c38: tbnz     w0, #0, #0x66c44
  0x66c3c: mov      x0, x19
  0x66c40: bl       #0xad160  ; objc: captureRestGeometryIfNeeded
  0x66c44: mov      x0, x19
  0x66c48: bl       #0xad600  ; objc: compact
  0x66c4c: mov      x21, x0
  0x66c50: mov      x0, x19
  0x66c54: bl       #0xb2d20  ; objc: root
  0x66c58: mov      x0, x19
  0x66c5c: bl       #0xb45e0  ; objc: setFromRoot:
  0x66c60: mov      x0, x19
  0x66c64: bl       #0xb75c0  ; objc: shape
  0x66c68: mov      x0, x19
  0x66c6c: bl       #0xb4600  ; objc: setFromShape:
  0x66c70: mov      x0, x19
  0x66c74: bl       #0xae020  ; objc: date
  0x66c78: mov      x0, x19
  0x66c7c: bl       #0xb45c0  ; objc: setFromDate:
  0x66c80: mov      x0, x19
  0x66c84: mov      x2, x20
  0x66c88: bl       #0xb3980  ; objc: setCompact:
  0x66c8c: mov      x0, x19
  0x66c90: bl       #0xae100  ; objc: dateTransition
  0x66c94: add      x2, x0, #1
  0x66c98: mov      x0, x19
  0x66c9c: bl       #0xb3ea0  ; objc: setDateTransition:
  0x66ca0: movi     d0, #0000000000000000
  0x66ca4: mov      x0, x19
  0x66ca8: bl       #0xb4d00  ; objc: setLastDateLogTime:
  0x66cac: mov      x0, x19
  0x66cb0: mov      x2, #0
  0x66cb4: bl       #0xb3de0  ; objc: setDateLogCount:
  0x66cb8: mov      x0, x19
  0x66cbc: mov      w2, #0
  0x66cc0: bl       #0xb3e00  ; objc: setDateLoggedFinal:
  0x66cc4: mov      x0, x19
  0x66cc8: fmov     d0, d8
  0x66ccc: bl       #0xb35e0  ; objc: setBegan:
  0x66cd0: mov      x0, x19
  0x66cd4: mov      w2, #1
  0x66cd8: bl       #0xb3340  ; objc: setAnimating:
  0x66cdc: mov      x0, x19
  0x66ce0: bl       #0xae100  ; objc: dateTransition
  0x66ce4: mov      x28, x0
  0x66ce8: adrp     x8, #0xe3000
  0x66cec: add      x8, x8, #0xf08  ; CFSTR "expanded"
  0x66cf0: adrp     x9, #0xe3000
  0x66cf4: add      x9, x9, #0xee8  ; CFSTR "compact"
  0x66cf8: cmp      w21, #0
  0x66cfc: csel     x10, x9, x8, ne
  0x66d00: str      x10, [sp, #0x48]
  0x66d04: cmp      w20, #0
  0x66d08: csel     x23, x9, x8, ne
  0x66d0c: mov      x0, x19
  0x66d10: bl       #0xaf000  ; objc: fromRoot
  0x66d14: fmov     d8, d0
  0x66d18: mov      x0, x19
  0x66d1c: bl       #0xaf020  ; objc: fromShape
  0x66d20: fmov     d9, d0
  0x66d24: mov      x0, x19
  0x66d28: bl       #0xaefe0  ; objc: fromDate
  0x66d2c: fmov     d10, d0
  0x66d30: mov      x0, x19
  0x66d34: bl       #0xb8000  ; objc: subtitle
  0x66d38: mov      x29, x29
  0x66d3c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66d40: mov      x21, x0
  0x66d44: mov      x0, x19
  0x66d48: bl       #0xb8000  ; objc: subtitle
  0x66d4c: mov      x29, x29
  0x66d50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66d54: mov      x22, x0
  0x66d58: adrp     x27, #0xe0000
  0x66d5c: add      x27, x27, #0xce8  ; CFSTR "(nil)"
  0x66d60: cbz      x0, #0x66da8
  0x66d64: mov      x0, x19
  0x66d68: bl       #0xb8000  ; objc: subtitle
  0x66d6c: mov      x29, x29
  0x66d70: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66d74: mov      x24, x0
  0x66d78: cbz      x0, #0x66db0
  0x66d7c: add      x8, sp, #0x50
  0x66d80: mov      x0, x24
  0x66d84: bl       #0xb8980  ; objc: transform
  0x66d88: b        #0x66dbc
  0x66d8c: tbnz     w20, #0, #0x66ea4
  0x66d90: mov      x0, x19
  0x66d94: bl       #0xac540  ; objc: animating
  0x66d98: tbnz     w0, #0, #0x66ea4
  0x66d9c: mov      x0, x19
  0x66da0: bl       #0xad160  ; objc: captureRestGeometryIfNeeded
  0x66da4: b        #0x66ea4
  0x66da8: mov      x25, x27
  0x66dac: b        #0x66dd0
  0x66db0: movi     v0.2d, #0000000000000000
  0x66db4: stp      q0, q0, [sp, #0x60]
  0x66db8: str      q0, [sp, #0x50]
  0x66dbc: add      x0, sp, #0x50
  0x66dc0: bl       #0xab354  ; objc: _NSStringFromCGAffineTransform
  0x66dc4: mov      x29, x29
  0x66dc8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66dcc: mov      x25, x0
  0x66dd0: mov      x0, x19
  0x66dd4: bl       #0xb8000  ; objc: subtitle
  0x66dd8: mov      x29, x29
  0x66ddc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66de0: mov      x26, x0
  0x66de4: cbz      x0, #0x66e50
  0x66de8: mov      x0, x19
  0x66dec: bl       #0xb8000  ; objc: subtitle
  0x66df0: mov      x29, x29
  0x66df4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66df8: mov      x27, x0
  0x66dfc: bl       #0xaef60  ; objc: frame
  0x66e00: bl       #0xab374  ; objc: _NSStringFromCGRect
  0x66e04: mov      x29, x29
  0x66e08: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66e0c: mov      x8, x28
  0x66e10: mov      x28, x0
  0x66e14: stp      x25, x0, [sp, #0x38]
  0x66e18: str      x21, [sp, #0x30]
  0x66e1c: stp      d9, d10, [sp, #0x20]
  0x66e20: str      d8, [sp, #0x18]
  0x66e24: adrp     x0, #0xe3000
  0x66e28: add      x0, x0, #0xec8  ; CFSTR "[ClockArtworkDate] transition-start #%lu %@->%@ from={root=%.3f shape=%.3f date=%.3f} subtitle=%p transform=%@ frame=%@"
  0x66e2c: ldr      x9, [sp, #0x48]
  0x66e30: stp      x9, x23, [sp, #8]
  0x66e34: str      x8, [sp]
  0x66e38: bl       #0xa9604  ; -> _LGLog
  0x66e3c: mov      x0, x28
  0x66e40: bl       #0xab994  ; objc: _objc_release
  0x66e44: mov      x0, x27
  0x66e48: bl       #0xab994  ; objc: _objc_release
  0x66e4c: b        #0x66e78
  0x66e50: stp      x25, x27, [sp, #0x38]
  0x66e54: str      x21, [sp, #0x30]
  0x66e58: stp      d9, d10, [sp, #0x20]
  0x66e5c: str      d8, [sp, #0x18]
  0x66e60: adrp     x0, #0xe3000
  0x66e64: add      x0, x0, #0xec8  ; CFSTR "[ClockArtworkDate] transition-start #%lu %@->%@ from={root=%.3f shape=%.3f date=%.3f} subtitle=%p transform=%@ frame=%@"
  0x66e68: ldr      x8, [sp, #0x48]
  0x66e6c: stp      x8, x23, [sp, #8]
  0x66e70: str      x28, [sp]
  0x66e74: bl       #0xa9604  ; -> _LGLog
  0x66e78: mov      x0, x26
  0x66e7c: bl       #0xab994  ; objc: _objc_release
  0x66e80: cbz      x22, #0x66e94
  0x66e84: mov      x0, x25
  0x66e88: bl       #0xab994  ; objc: _objc_release
  0x66e8c: mov      x0, x24
  0x66e90: bl       #0xab994  ; objc: _objc_release
  0x66e94: mov      x0, x22
  0x66e98: bl       #0xab994  ; objc: _objc_release
  0x66e9c: mov      x0, x21
  0x66ea0: bl       #0xab994  ; objc: _objc_release
  0x66ea4: bl       #0xab3d4  ; objc: _UIAccessibilityIsReduceMotionEnabled
  0x66ea8: cbz      w0, #0x66ee0
  0x66eac: ucvtf    d8, w20
  0x66eb0: mov      x0, x19
  0x66eb4: fmov     d0, d8
  0x66eb8: bl       #0xb3da0  ; objc: setDate:
  0x66ebc: mov      x0, x19
  0x66ec0: fmov     d0, d8
  0x66ec4: bl       #0xb64e0  ; objc: setShape:
  0x66ec8: mov      x0, x19
  0x66ecc: fmov     d0, d8
  0x66ed0: bl       #0xb62a0  ; objc: setRoot:
  0x66ed4: mov      x0, x19
  0x66ed8: mov      w2, #0
  0x66edc: bl       #0xb3340  ; objc: setAnimating:
  0x66ee0: ldp      x29, x30, [sp, #0x120]
  0x66ee4: ldp      x20, x19, [sp, #0x110]
  0x66ee8: ldp      x22, x21, [sp, #0x100]
  0x66eec: ldp      x24, x23, [sp, #0xf0]
  0x66ef0: ldp      x26, x25, [sp, #0xe0]
  0x66ef4: ldp      x28, x27, [sp, #0xd0]
  0x66ef8: ldp      d9, d8, [sp, #0xc0]
  0x66efc: ldp      d11, d10, [sp, #0xb0]
  0x66f00: ldp      d13, d12, [sp, #0xa0]
  0x66f04: ldp      d15, d14, [sp, #0x90]
  0x66f08: add      sp, sp, #0x130
  0x66f0c: retab    

// == [inst] dealloc  types=v16@0:8  imp=0x66f08 entry=0x66f10
  0x66f10: pacibsp  
  0x66f14: sub      sp, sp, #0x30
  0x66f18: stp      x20, x19, [sp, #0x10]
  0x66f1c: stp      x29, x30, [sp, #0x20]
  0x66f20: add      x29, sp, #0x20
  0x66f24: mov      x19, x0
  0x66f28: bl       #0xb2c60  ; objc: restoreDate
  0x66f2c: adrp     x8, #0xf9000
  0x66f30: ldr      x8, [x8, #0x1d8]  ; classref LGClockArtworkState
  0x66f34: stp      x19, x8, [sp]
  0x66f38: adrp     x8, #0xf5000
  0x66f3c: ldr      x1, [x8, #0xf0]  ; sel "dealloc"
  0x66f40: mov      x0, sp
  0x66f44: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x66f48: ldp      x29, x30, [sp, #0x20]
  0x66f4c: ldp      x20, x19, [sp, #0x10]
  0x66f50: add      sp, sp, #0x30
  0x66f54: retab    

// == [inst] subtitle  types=@16@0:8  imp=0x66f50 entry=0x66f58
  0x66f58: pacibsp  
  0x66f5c: stp      x29, x30, [sp, #-0x10]!
  0x66f60: mov      x29, sp
  0x66f64: add      x0, x0, #0x10
  0x66f68: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x66f6c: ldp      x29, x30, [sp], #0x10
  0x66f70: autibsp  
  0x66f74: eor      x16, x30, x30, lsl #1
  0x66f78: tbz      x16, #0x3e, #0x66f80
  0x66f7c: brk      #0xc471
  0x66f80: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x66f84: mov      x1, x2
  0x66f88: add      x0, x0, #0x10
  0x66f8c: b        #0xaba24  ; objc: _objc_storeWeak
  0x66f90: ldur     q0, [x0, #0xa8]
  0x66f94: ldur     q1, [x0, #0xb8]
  0x66f98: stp      q0, q1, [x8]
  0x66f9c: ldur     q0, [x0, #0xc8]
  0x66fa0: str      q0, [x8, #0x20]
  0x66fa4: ret      
  0x66fa8: ldp      q0, q1, [x2]
  0x66fac: ldr      q2, [x2, #0x20]
  0x66fb0: stur     q2, [x0, #0xc8]
  0x66fb4: stur     q1, [x0, #0xb8]
  0x66fb8: stur     q0, [x0, #0xa8]
  0x66fbc: ret      
  0x66fc0: ldp      d0, d1, [x0, #0x88]
  0x66fc4: ldp      d2, d3, [x0, #0x98]
  0x66fc8: ret      
  0x66fcc: stp      d0, d1, [x0, #0x88]
  0x66fd0: stp      d2, d3, [x0, #0x98]
  0x66fd4: ret      
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setSubtitle:  types=@16@0:8  imp=0x66f7c entry=0x66f84
  0x66f84: mov      x1, x2
  0x66f88: add      x0, x0, #0x10
  0x66f8c: b        #0xaba24  ; objc: _objc_storeWeak
  0x66f90: ldur     q0, [x0, #0xa8]
  0x66f94: ldur     q1, [x0, #0xb8]
  0x66f98: stp      q0, q1, [x8]
  0x66f9c: ldur     q0, [x0, #0xc8]
  0x66fa0: str      q0, [x8, #0x20]
  0x66fa4: ret      
  0x66fa8: ldp      q0, q1, [x2]
  0x66fac: ldr      q2, [x2, #0x20]
  0x66fb0: stur     q2, [x0, #0xc8]
  0x66fb4: stur     q1, [x0, #0xb8]
  0x66fb8: stur     q0, [x0, #0xa8]
  0x66fbc: ret      
  0x66fc0: ldp      d0, d1, [x0, #0x88]
  0x66fc4: ldp      d2, d3, [x0, #0x98]
  0x66fc8: ret      
  0x66fcc: stp      d0, d1, [x0, #0x88]
  0x66fd0: stp      d2, d3, [x0, #0x98]
  0x66fd4: ret      
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateTransform  types=v32@0:8{CGSize=dd}16  imp=0x66f88 entry=0x66f90
  0x66f90: ldur     q0, [x0, #0xa8]
  0x66f94: ldur     q1, [x0, #0xb8]
  0x66f98: stp      q0, q1, [x8]
  0x66f9c: ldur     q0, [x0, #0xc8]
  0x66fa0: str      q0, [x8, #0x20]
  0x66fa4: ret      
  0x66fa8: ldp      q0, q1, [x2]
  0x66fac: ldr      q2, [x2, #0x20]
  0x66fb0: stur     q2, [x0, #0xc8]
  0x66fb4: stur     q1, [x0, #0xb8]
  0x66fb8: stur     q0, [x0, #0xa8]
  0x66fbc: ret      
  0x66fc0: ldp      d0, d1, [x0, #0x88]
  0x66fc4: ldp      d2, d3, [x0, #0x98]
  0x66fc8: ret      
  0x66fcc: stp      d0, d1, [x0, #0x88]
  0x66fd0: stp      d2, d3, [x0, #0x98]
  0x66fd4: ret      
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateTransform:  types={CGAffineTransform=dddddd}16@0:8  imp=0x66fa0 entry=0x66fa8
  0x66fa8: ldp      q0, q1, [x2]
  0x66fac: ldr      q2, [x2, #0x20]
  0x66fb0: stur     q2, [x0, #0xc8]
  0x66fb4: stur     q1, [x0, #0xb8]
  0x66fb8: stur     q0, [x0, #0xa8]
  0x66fbc: ret      
  0x66fc0: ldp      d0, d1, [x0, #0x88]
  0x66fc4: ldp      d2, d3, [x0, #0x98]
  0x66fc8: ret      
  0x66fcc: stp      d0, d1, [x0, #0x88]
  0x66fd0: stp      d2, d3, [x0, #0x98]
  0x66fd4: ret      
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateRestBounds  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x66fb8 entry=0x66fc0
  0x66fc0: ldp      d0, d1, [x0, #0x88]
  0x66fc4: ldp      d2, d3, [x0, #0x98]
  0x66fc8: ret      
  0x66fcc: stp      d0, d1, [x0, #0x88]
  0x66fd0: stp      d2, d3, [x0, #0x98]
  0x66fd4: ret      
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateRestBounds:  types=v16@0:8  imp=0x66fc4 entry=0x66fcc
  0x66fcc: stp      d0, d1, [x0, #0x88]
  0x66fd0: stp      d2, d3, [x0, #0x98]
  0x66fd4: ret      
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateRestCenter  types={CGPoint=dd}16@0:8  imp=0x66fd0 entry=0x66fd8
  0x66fd8: ldp      d0, d1, [x0, #0x78]
  0x66fdc: ret      
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateRestCenter:  types=B16@0:8  imp=0x66fd8 entry=0x66fe0
  0x66fe0: stp      d0, d1, [x0, #0x78]
  0x66fe4: ret      
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] hasDateRestGeometry  types=B16@0:8  imp=0x66fe0 entry=0x66fe8
  0x66fe8: ldrb     w0, [x0, #8]
  0x66fec: ret      
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setHasDateRestGeometry:  types=B16@0:8  imp=0x66fe8 entry=0x66ff0
  0x66ff0: strb     w2, [x0, #8]
  0x66ff4: ret      
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateRestMinXInOwner  types=d16@0:8  imp=0x66ff0 entry=0x66ff8
  0x66ff8: ldr      d0, [x0, #0x18]
  0x66ffc: ret      
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateRestMinXInOwner:  types=d16@0:8  imp=0x66ff8 entry=0x67000
  0x67000: str      d0, [x0, #0x18]
  0x67004: ret      
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] hasDateRestMinXInOwner  types=B16@0:8  imp=0x67000 entry=0x67008
  0x67008: ldrb     w0, [x0, #9]
  0x6700c: ret      
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setHasDateRestMinXInOwner:  types=B16@0:8  imp=0x67008 entry=0x67010
  0x67010: strb     w2, [x0, #9]
  0x67014: ret      
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] expandedHeight  types=d16@0:8  imp=0x67010 entry=0x67018
  0x67018: ldr      d0, [x0, #0x20]
  0x6701c: ret      
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setExpandedHeight:  types=d16@0:8  imp=0x67018 entry=0x67020
  0x67020: str      d0, [x0, #0x20]
  0x67024: ret      
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] root  types=d16@0:8  imp=0x67020 entry=0x67028
  0x67028: ldr      d0, [x0, #0x28]
  0x6702c: ret      
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setRoot:  types=d16@0:8  imp=0x67028 entry=0x67030
  0x67030: str      d0, [x0, #0x28]
  0x67034: ret      
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] shape  types=d16@0:8  imp=0x67030 entry=0x67038
  0x67038: ldr      d0, [x0, #0x30]
  0x6703c: ret      
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setShape:  types=d16@0:8  imp=0x67038 entry=0x67040
  0x67040: str      d0, [x0, #0x30]
  0x67044: ret      
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] date  types=d16@0:8  imp=0x67040 entry=0x67048
  0x67048: ldr      d0, [x0, #0x38]
  0x6704c: ret      
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDate:  types=d16@0:8  imp=0x67048 entry=0x67050
  0x67050: str      d0, [x0, #0x38]
  0x67054: ret      
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] fromRoot  types=d16@0:8  imp=0x67050 entry=0x67058
  0x67058: ldr      d0, [x0, #0x40]
  0x6705c: ret      
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setFromRoot:  types=d16@0:8  imp=0x67058 entry=0x67060
  0x67060: str      d0, [x0, #0x40]
  0x67064: ret      
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] fromShape  types=d16@0:8  imp=0x67060 entry=0x67068
  0x67068: ldr      d0, [x0, #0x48]
  0x6706c: ret      
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setFromShape:  types=d16@0:8  imp=0x67068 entry=0x67070
  0x67070: str      d0, [x0, #0x48]
  0x67074: ret      
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] fromDate  types=d16@0:8  imp=0x67070 entry=0x67078
  0x67078: ldr      d0, [x0, #0x50]
  0x6707c: ret      
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setFromDate:  types=d16@0:8  imp=0x67078 entry=0x67080
  0x67080: str      d0, [x0, #0x50]
  0x67084: ret      
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] began  types=d16@0:8  imp=0x67080 entry=0x67088
  0x67088: ldr      d0, [x0, #0x58]
  0x6708c: ret      
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setBegan:  types=d16@0:8  imp=0x67088 entry=0x67090
  0x67090: str      d0, [x0, #0x58]
  0x67094: ret      
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] compact  types=B16@0:8  imp=0x67090 entry=0x67098
  0x67098: ldrb     w0, [x0, #0xa]
  0x6709c: ret      
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setCompact:  types=B16@0:8  imp=0x67098 entry=0x670a0
  0x670a0: strb     w2, [x0, #0xa]
  0x670a4: ret      
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] animating  types=B16@0:8  imp=0x670a0 entry=0x670a8
  0x670a8: ldrb     w0, [x0, #0xb]
  0x670ac: ret      
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setAnimating:  types=B16@0:8  imp=0x670a8 entry=0x670b0
  0x670b0: strb     w2, [x0, #0xb]
  0x670b4: ret      
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] solidApplied  types=B16@0:8  imp=0x670b0 entry=0x670b8
  0x670b8: ldrb     w0, [x0, #0xc]
  0x670bc: ret      
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setSolidApplied:  types=B16@0:8  imp=0x670b8 entry=0x670c0
  0x670c0: strb     w2, [x0, #0xc]
  0x670c4: ret      
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] lastDateLogTime  types=d16@0:8  imp=0x670c0 entry=0x670c8
  0x670c8: ldr      d0, [x0, #0x60]
  0x670cc: ret      
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setLastDateLogTime:  types=d16@0:8  imp=0x670c8 entry=0x670d0
  0x670d0: str      d0, [x0, #0x60]
  0x670d4: ret      
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateLogCount  types=Q16@0:8  imp=0x670d0 entry=0x670d8
  0x670d8: ldr      x0, [x0, #0x68]
  0x670dc: ret      
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateLogCount:  types=Q16@0:8  imp=0x670d8 entry=0x670e0
  0x670e0: str      x2, [x0, #0x68]
  0x670e4: ret      
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateTransition  types=Q16@0:8  imp=0x670e0 entry=0x670e8
  0x670e8: ldr      x0, [x0, #0x70]
  0x670ec: ret      
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateTransition:  types=Q16@0:8  imp=0x670e8 entry=0x670f0
  0x670f0: str      x2, [x0, #0x70]
  0x670f4: ret      
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] dateLoggedFinal  types=B16@0:8  imp=0x670f0 entry=0x670f8
  0x670f8: ldrb     w0, [x0, #0xd]
  0x670fc: ret      
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] setDateLoggedFinal:  types=B16@0:8  imp=0x670f8 entry=0x67100
  0x67100: strb     w2, [x0, #0xd]
  0x67104: ret      
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x67100 entry=0x67108
  0x67108: add      x0, x0, #0x10
  0x6710c: b        #0xab8b4  ; objc: _objc_destroyWeak
