// LGClockFontPanel : NSObject  instanceSize=120
//   +0x08 @"UIViewController"                _picker
//   +0x10 @"LGClockEditorState"              _state
//   +0x18 @"UISegmentedControl"              _mode
//   +0x20 @"UIView"                          _weightPanel
//   +0x28 @"UISlider"                        _slider
//   +0x30 @"UILabel"                         _label
//   +0x38 @"UIButton"                        _valueButton
//   +0x40 @"UISlider"                        _softnessSlider
//   +0x48 @"UILabel"                         _softnessLabel
//   +0x50 @"UIButton"                        _softnessValueButton
//   +0x58 @"UIStackView"                     _componentStack
//   +0x60 @"UIViewController"                _nativeFontController
//   +0x68 @"UIView"                          _modeContainer
//   +0x70 @"UIView"                          _weightContainer

// == [inst] initWithPicker:  types=None  imp=0x6c4b4 entry=0x6c4bc
  0x6c4bc: pacibsp  
  0x6c4c0: stp      x22, x21, [sp, #-0x30]!
  0x6c4c4: stp      x20, x19, [sp, #0x10]
  0x6c4c8: stp      x29, x30, [sp, #0x20]
  0x6c4cc: add      x29, sp, #0x20
  0x6c4d0: mov      x20, x0
  0x6c4d4: mov      x0, x2
  0x6c4d8: bl       #0xab9a4  ; objc: _objc_retain
  0x6c4dc: mov      x19, x0
  0x6c4e0: bl       #0xb9240  ; objc: view
  0x6c4e4: mov      x29, x29
  0x6c4e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c4ec: mov      x22, x0
  0x6c4f0: bl       #0x67700
  0x6c4f4: mov      x29, x29
  0x6c4f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c4fc: mov      x21, x0
  0x6c500: mov      x0, x22
  0x6c504: bl       #0xab994  ; objc: _objc_release
  0x6c508: cbz      x21, #0x6c54c
  0x6c50c: mov      x0, x21
  0x6c510: bl       #0x677b8
  0x6c514: mov      x29, x29
  0x6c518: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c51c: mov      x22, x0
  0x6c520: mov      x0, x20
  0x6c524: mov      x2, x19
  0x6c528: mov      x3, x22
  0x6c52c: bl       #0xafc80  ; objc: initWithPicker:state:
  0x6c530: mov      x29, x29
  0x6c534: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c538: mov      x20, x0
  0x6c53c: mov      x0, x22
  0x6c540: bl       #0xab994  ; objc: _objc_release
  0x6c544: mov      x22, x20
  0x6c548: b        #0x6c550
  0x6c54c: mov      x22, #0
  0x6c550: mov      x0, x21
  0x6c554: bl       #0xab994  ; objc: _objc_release
  0x6c558: mov      x0, x19
  0x6c55c: bl       #0xab994  ; objc: _objc_release
  0x6c560: mov      x0, x20
  0x6c564: bl       #0xab994  ; objc: _objc_release
  0x6c568: mov      x0, x22
  0x6c56c: ldp      x29, x30, [sp, #0x20]
  0x6c570: ldp      x20, x19, [sp, #0x10]
  0x6c574: ldp      x22, x21, [sp], #0x30
  0x6c578: retab    

// == [inst] initWithPicker:state:  types=None  imp=0x6c574 entry=0x6c57c
  0x6c57c: pacibsp  
  0x6c580: sub      sp, sp, #0x90
  0x6c584: stp      d9, d8, [sp, #0x20]
  0x6c588: stp      x28, x27, [sp, #0x30]
  0x6c58c: stp      x26, x25, [sp, #0x40]
  0x6c590: stp      x24, x23, [sp, #0x50]
  0x6c594: stp      x22, x21, [sp, #0x60]
  0x6c598: stp      x20, x19, [sp, #0x70]
  0x6c59c: stp      x29, x30, [sp, #0x80]
  0x6c5a0: add      x29, sp, #0x80
  0x6c5a4: mov      x20, x3
  0x6c5a8: mov      x21, x0
  0x6c5ac: mov      x0, x2
  0x6c5b0: bl       #0xab9a4  ; objc: _objc_retain
  0x6c5b4: mov      x19, x0
  0x6c5b8: mov      x0, x20
  0x6c5bc: bl       #0xab9a4  ; objc: _objc_retain
  0x6c5c0: mov      x20, x0
  0x6c5c4: adrp     x8, #0xf9000
  0x6c5c8: ldr      x8, [x8, #0x1e0]  ; classref LGClockFontPanel
  0x6c5cc: stp      x21, x8, [sp, #0x10]
  0x6c5d0: adrp     x8, #0xf5000
  0x6c5d4: ldr      x1, [x8, #0x168]  ; sel "init"
  0x6c5d8: add      x0, sp, #0x10
  0x6c5dc: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x6c5e0: mov      x21, x0
  0x6c5e4: cbz      x0, #0x6d358
  0x6c5e8: mov      x0, x21
  0x6c5ec: mov      x2, x19
  0x6c5f0: bl       #0xb5ba0  ; objc: setPicker:
  0x6c5f4: mov      x0, x21
  0x6c5f8: str      x20, [sp, #8]
  0x6c5fc: mov      x2, x20
  0x6c600: bl       #0xb6860  ; objc: setState:
  0x6c604: adrp     x8, #0xf8000
  0x6c608: ldr      x0, [x8, #0xf30]  ; classref UISegmentedControl
  0x6c60c: bl       #0xab834  ; objc: _objc_alloc
  0x6c610: adrp     x2, #0xe7000
  0x6c614: add      x2, x2, #0x6c8  ; classref NSConstantArray
  0x6c618: bl       #0xafc20  ; objc: initWithItems:
  0x6c61c: mov      x22, x0
  0x6c620: mov      x0, x21
  0x6c624: mov      x2, x22
  0x6c628: bl       #0xb54a0  ; objc: setMode:
  0x6c62c: mov      x0, x22
  0x6c630: bl       #0xab994  ; objc: _objc_release
  0x6c634: mov      x0, x21
  0x6c638: bl       #0xb7b00  ; objc: state
  0x6c63c: mov      x29, x29
  0x6c640: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c644: mov      x22, x0
  0x6c648: bl       #0xb12c0  ; objc: modern
  0x6c64c: mov      w23, w0
  0x6c650: mov      x0, x21
  0x6c654: bl       #0xb1280  ; objc: mode
  0x6c658: mov      x29, x29
  0x6c65c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c660: mov      x24, x0
  0x6c664: mov      x2, x23
  0x6c668: bl       #0xb6400  ; objc: setSelectedSegmentIndex:
  0x6c66c: mov      x0, x24
  0x6c670: bl       #0xab994  ; objc: _objc_release
  0x6c674: mov      x0, x22
  0x6c678: bl       #0xab994  ; objc: _objc_release
  0x6c67c: mov      x0, x21
  0x6c680: bl       #0xb1280  ; objc: mode
  0x6c684: mov      x29, x29
  0x6c688: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c68c: mov      x22, x0
  0x6c690: adrp     x8, #0xf5000
  0x6c694: ldr      x3, [x8, #0x170]  ; sel "changeMode:"
  0x6c698: mov      x2, x21
  0x6c69c: mov      w4, #0x1000
  0x6c6a0: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6c6a4: mov      x0, x22
  0x6c6a8: bl       #0xab994  ; objc: _objc_release
  0x6c6ac: mov      x0, x19
  0x6c6b0: bl       #0xb9240  ; objc: view
  0x6c6b4: mov      x29, x29
  0x6c6b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c6bc: mov      x22, x0
  0x6c6c0: mov      x0, x21
  0x6c6c4: bl       #0xb1280  ; objc: mode
  0x6c6c8: mov      x29, x29
  0x6c6cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c6d0: mov      x23, x0
  0x6c6d4: mov      x0, x22
  0x6c6d8: mov      x2, x23
  0x6c6dc: bl       #0xac280  ; objc: addSubview:
  0x6c6e0: mov      x0, x23
  0x6c6e4: bl       #0xab994  ; objc: _objc_release
  0x6c6e8: mov      x0, x22
  0x6c6ec: bl       #0xab994  ; objc: _objc_release
  0x6c6f0: adrp     x8, #0xf8000
  0x6c6f4: ldr      x0, [x8, #0xd80]  ; classref UIView
  0x6c6f8: bl       #0xab974  ; objc: _objc_opt_new
  0x6c6fc: mov      x22, x0
  0x6c700: mov      x0, x21
  0x6c704: mov      x2, x22
  0x6c708: bl       #0xb7300  ; objc: setWeightPanel:
  0x6c70c: mov      x0, x22
  0x6c710: bl       #0xab994  ; objc: _objc_release
  0x6c714: mov      x0, x21
  0x6c718: bl       #0xb93c0  ; objc: weightPanel
  0x6c71c: mov      x29, x29
  0x6c720: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c724: mov      x22, x0
  0x6c728: bl       #0xb0680  ; objc: layer
  0x6c72c: mov      x29, x29
  0x6c730: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c734: mov      x23, x0
  0x6c738: adrp     x8, #0xc6000
  0x6c73c: ldr      d0, [x8, #0x4c0]  ; classref ___objc_personality_v0
  0x6c740: bl       #0xb3ca0  ; objc: setCornerRadius:
  0x6c744: mov      x0, x23
  0x6c748: bl       #0xab994  ; objc: _objc_release
  0x6c74c: mov      x0, x22
  0x6c750: bl       #0xab994  ; objc: _objc_release
  0x6c754: adrp     x8, #0xdc000
  0x6c758: ldr      x8, [x8, #0x890]  ; classref _kCACornerCurveContinuous
  0x6c75c: ldr      x22, [x8]
  0x6c760: mov      x0, x21
  0x6c764: bl       #0xb93c0  ; objc: weightPanel
  0x6c768: mov      x29, x29
  0x6c76c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c770: mov      x23, x0
  0x6c774: bl       #0xb0680  ; objc: layer
  0x6c778: mov      x29, x29
  0x6c77c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c780: mov      x24, x0
  0x6c784: mov      x2, x22
  0x6c788: bl       #0xb3c80  ; objc: setCornerCurve:
  0x6c78c: mov      x0, x24
  0x6c790: bl       #0xab994  ; objc: _objc_release
  0x6c794: mov      x0, x23
  0x6c798: bl       #0xab994  ; objc: _objc_release
  0x6c79c: mov      x0, x21
  0x6c7a0: bl       #0xb93c0  ; objc: weightPanel
  0x6c7a4: mov      x29, x29
  0x6c7a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c7ac: mov      x22, x0
  0x6c7b0: mov      w2, #1
  0x6c7b4: bl       #0xb3820  ; objc: setClipsToBounds:
  0x6c7b8: mov      x0, x22
  0x6c7bc: bl       #0xab994  ; objc: _objc_release
  0x6c7c0: adrp     x8, #0xf8000
  0x6c7c4: ldr      x0, [x8, #0xe08]  ; classref LGVibranceView
  0x6c7c8: bl       #0xab834  ; objc: _objc_alloc
  0x6c7cc: adrp     x8, #0xdc000
  0x6c7d0: ldr      x8, [x8, #0x918]  ; classref _CGRectZero
  0x6c7d4: ldp      d0, d1, [x8]
  0x6c7d8: ldp      d2, d3, [x8, #0x10]
  0x6c7dc: fmov     d4, #1.00000000
  0x6c7e0: fmov     d5, #1.00000000
  0x6c7e4: bl       #0xafbc0  ; objc: initWithFrame:saturation:contrast:
  0x6c7e8: mov      x20, x0
  0x6c7ec: adrp     x8, #0xc5000
  0x6c7f0: ldr      d0, [x8, #0x910]
  0x6c7f4: bl       #0xb3700  ; objc: setBrightness:
  0x6c7f8: mov      x0, x20
  0x6c7fc: mov      w2, #0
  0x6c800: bl       #0xb7120  ; objc: setUserInteractionEnabled:
  0x6c804: mov      x0, x20
  0x6c808: mov      w2, #0x12
  0x6c80c: bl       #0xb3440  ; objc: setAutoresizingMask:
  0x6c810: mov      x0, x21
  0x6c814: bl       #0xb93c0  ; objc: weightPanel
  0x6c818: mov      x29, x29
  0x6c81c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c820: mov      x23, x0
  0x6c824: str      x20, [sp]
  0x6c828: mov      x2, x20
  0x6c82c: bl       #0xac280  ; objc: addSubview:
  0x6c830: mov      x0, x23
  0x6c834: bl       #0xab994  ; objc: _objc_release
  0x6c838: adrp     x22, #0xf8000
  0x6c83c: ldr      x0, [x22, #0xd88]  ; classref UILabel
  0x6c840: bl       #0xab974  ; objc: _objc_opt_new
  0x6c844: mov      x23, x0
  0x6c848: mov      x0, x21
  0x6c84c: mov      x2, x23
  0x6c850: bl       #0xb4cc0  ; objc: setLabel:
  0x6c854: mov      x0, x23
  0x6c858: bl       #0xab994  ; objc: _objc_release
  0x6c85c: adrp     x25, #0xf8000
  0x6c860: ldr      x0, [x25, #0xda8]  ; classref UIFont
  0x6c864: adrp     x8, #0xdc000
  0x6c868: ldr      x8, [x8, #0x850]  ; classref _UIFontWeightSemibold
  0x6c86c: ldr      d8, [x8]
  0x6c870: fmov     d0, #17.00000000
  0x6c874: fmov     d1, d8
  0x6c878: bl       #0xb8180  ; objc: systemFontOfSize:weight:
  0x6c87c: mov      x29, x29
  0x6c880: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c884: mov      x23, x0
  0x6c888: mov      x0, x21
  0x6c88c: bl       #0xb0500  ; objc: label
  0x6c890: mov      x29, x29
  0x6c894: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c898: mov      x24, x0
  0x6c89c: mov      x2, x23
  0x6c8a0: bl       #0xb4520  ; objc: setFont:
  0x6c8a4: mov      x0, x24
  0x6c8a8: bl       #0xab994  ; objc: _objc_release
  0x6c8ac: mov      x0, x23
  0x6c8b0: bl       #0xab994  ; objc: _objc_release
  0x6c8b4: adrp     x8, #0xf8000
  0x6c8b8: ldr      x0, [x8, #0xd00]  ; classref UIColor
  0x6c8bc: bl       #0xb0520  ; objc: labelColor
  0x6c8c0: mov      x29, x29
  0x6c8c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c8c8: mov      x23, x0
  0x6c8cc: mov      x0, x21
  0x6c8d0: bl       #0xb0500  ; objc: label
  0x6c8d4: mov      x29, x29
  0x6c8d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c8dc: mov      x24, x0
  0x6c8e0: mov      x2, x23
  0x6c8e4: bl       #0xb6ca0  ; objc: setTextColor:
  0x6c8e8: mov      x0, x24
  0x6c8ec: bl       #0xab994  ; objc: _objc_release
  0x6c8f0: mov      x0, x23
  0x6c8f4: bl       #0xab994  ; objc: _objc_release
  0x6c8f8: mov      x0, x21
  0x6c8fc: bl       #0xb0500  ; objc: label
  0x6c900: mov      x29, x29
  0x6c904: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c908: mov      x23, x0
  0x6c90c: adrp     x2, #0xe3000
  0x6c910: add      x2, x2, #0xf88  ; CFSTR "Weight"
  0x6c914: bl       #0xb6c60  ; objc: setText:
  0x6c918: mov      x0, x23
  0x6c91c: bl       #0xab994  ; objc: _objc_release
  0x6c920: mov      x0, x21
  0x6c924: bl       #0xb93c0  ; objc: weightPanel
  0x6c928: mov      x29, x29
  0x6c92c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c930: mov      x23, x0
  0x6c934: mov      x0, x21
  0x6c938: bl       #0xb0500  ; objc: label
  0x6c93c: mov      x29, x29
  0x6c940: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c944: mov      x24, x0
  0x6c948: mov      x0, x23
  0x6c94c: mov      x2, x24
  0x6c950: bl       #0xac280  ; objc: addSubview:
  0x6c954: mov      x0, x24
  0x6c958: bl       #0xab994  ; objc: _objc_release
  0x6c95c: mov      x0, x23
  0x6c960: bl       #0xab994  ; objc: _objc_release
  0x6c964: adrp     x20, #0xf8000
  0x6c968: ldr      x0, [x20, #0xea0]  ; classref UIButton
  0x6c96c: mov      w2, #1
  0x6c970: bl       #0xad020  ; objc: buttonWithType:
  0x6c974: mov      x29, x29
  0x6c978: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c97c: mov      x23, x0
  0x6c980: mov      x0, x21
  0x6c984: mov      x2, x23
  0x6c988: bl       #0xb71a0  ; objc: setValueButton:
  0x6c98c: mov      x0, x23
  0x6c990: bl       #0xab994  ; objc: _objc_release
  0x6c994: ldr      x0, [x25, #0xda8]
  0x6c998: fmov     d0, #15.00000000
  0x6c99c: fmov     d1, d8
  0x6c9a0: bl       #0xb12e0  ; objc: monospacedDigitSystemFontOfSize:weight:
  0x6c9a4: mov      x29, x29
  0x6c9a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c9ac: mov      x23, x0
  0x6c9b0: mov      x0, x21
  0x6c9b4: bl       #0xb8fe0  ; objc: valueButton
  0x6c9b8: mov      x29, x29
  0x6c9bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c9c0: mov      x24, x0
  0x6c9c4: bl       #0xb86e0  ; objc: titleLabel
  0x6c9c8: mov      x29, x29
  0x6c9cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6c9d0: mov      x25, x0
  0x6c9d4: mov      x2, x23
  0x6c9d8: bl       #0xb4520  ; objc: setFont:
  0x6c9dc: mov      x0, x25
  0x6c9e0: bl       #0xab994  ; objc: _objc_release
  0x6c9e4: mov      x0, x24
  0x6c9e8: bl       #0xab994  ; objc: _objc_release
  0x6c9ec: mov      x0, x23
  0x6c9f0: bl       #0xab994  ; objc: _objc_release
  0x6c9f4: mov      x0, x21
  0x6c9f8: bl       #0xb8fe0  ; objc: valueButton
  0x6c9fc: mov      x29, x29
  0x6ca00: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ca04: mov      x23, x0
  0x6ca08: mov      w2, #2
  0x6ca0c: bl       #0xb3a60  ; objc: setContentHorizontalAlignment:
  0x6ca10: mov      x0, x23
  0x6ca14: bl       #0xab994  ; objc: _objc_release
  0x6ca18: mov      x0, x21
  0x6ca1c: bl       #0xb8fe0  ; objc: valueButton
  0x6ca20: mov      x29, x29
  0x6ca24: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ca28: mov      x23, x0
  0x6ca2c: adrp     x2, #0xe3000
  0x6ca30: add      x2, x2, #0xfa8  ; CFSTR "Edit clock weight"
  0x6ca34: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x6ca38: mov      x0, x23
  0x6ca3c: bl       #0xab994  ; objc: _objc_release
  0x6ca40: mov      x0, x21
  0x6ca44: bl       #0xb8fe0  ; objc: valueButton
  0x6ca48: mov      x29, x29
  0x6ca4c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ca50: mov      x24, x0
  0x6ca54: adrp     x8, #0xf5000
  0x6ca58: ldr      x23, [x8, #0x178]  ; sel "editWeight:"
  0x6ca5c: mov      x2, x21
  0x6ca60: mov      x3, x23
  0x6ca64: mov      w4, #0x40
  0x6ca68: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6ca6c: mov      x0, x24
  0x6ca70: bl       #0xab994  ; objc: _objc_release
  0x6ca74: mov      x0, x21
  0x6ca78: bl       #0xb93c0  ; objc: weightPanel
  0x6ca7c: mov      x29, x29
  0x6ca80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ca84: mov      x24, x0
  0x6ca88: mov      x0, x21
  0x6ca8c: bl       #0xb8fe0  ; objc: valueButton
  0x6ca90: mov      x29, x29
  0x6ca94: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ca98: mov      x25, x0
  0x6ca9c: mov      x0, x24
  0x6caa0: mov      x2, x25
  0x6caa4: bl       #0xac280  ; objc: addSubview:
  0x6caa8: mov      x0, x25
  0x6caac: bl       #0xab994  ; objc: _objc_release
  0x6cab0: mov      x0, x24
  0x6cab4: bl       #0xab994  ; objc: _objc_release
  0x6cab8: adrp     x8, #0xf8000
  0x6cabc: ldr      x0, [x8, #0xf08]  ; classref LGPrefsLiquidSlider
  0x6cac0: bl       #0xab974  ; objc: _objc_opt_new
  0x6cac4: mov      x24, x0
  0x6cac8: mov      x0, x21
  0x6cacc: mov      x2, x24
  0x6cad0: bl       #0xb6600  ; objc: setSlider:
  0x6cad4: mov      x0, x24
  0x6cad8: bl       #0xab994  ; objc: _objc_release
  0x6cadc: mov      x0, x21
  0x6cae0: bl       #0xb7760  ; objc: slider
  0x6cae4: mov      x29, x29
  0x6cae8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6caec: mov      x24, x0
  0x6caf0: mov      w8, #0x42c80000
  0x6caf4: fmov     s8, w8
  0x6caf8: fmov     s0, s8
  0x6cafc: bl       #0xb5460  ; objc: setMinimumValue:
  0x6cb00: mov      x0, x24
  0x6cb04: bl       #0xab994  ; objc: _objc_release
  0x6cb08: mov      x0, x21
  0x6cb0c: bl       #0xb7760  ; objc: slider
  0x6cb10: mov      x29, x29
  0x6cb14: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cb18: mov      x24, x0
  0x6cb1c: mov      w8, #0x447a0000
  0x6cb20: fmov     s0, w8
  0x6cb24: bl       #0xb5320  ; objc: setMaximumValue:
  0x6cb28: mov      x0, x24
  0x6cb2c: bl       #0xab994  ; objc: _objc_release
  0x6cb30: mov      x0, x21
  0x6cb34: bl       #0xb7b00  ; objc: state
  0x6cb38: mov      x29, x29
  0x6cb3c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cb40: mov      x24, x0
  0x6cb44: bl       #0xb9380  ; objc: weight
  0x6cb48: fcvt     s9, d0
  0x6cb4c: mov      x0, x21
  0x6cb50: bl       #0xb7760  ; objc: slider
  0x6cb54: mov      x29, x29
  0x6cb58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cb5c: mov      x25, x0
  0x6cb60: fmov     s0, s9
  0x6cb64: bl       #0xb7140  ; objc: setValue:
  0x6cb68: mov      x0, x25
  0x6cb6c: bl       #0xab994  ; objc: _objc_release
  0x6cb70: mov      x0, x24
  0x6cb74: bl       #0xab994  ; objc: _objc_release
  0x6cb78: mov      x0, x21
  0x6cb7c: bl       #0xb7760  ; objc: slider
  0x6cb80: mov      x29, x29
  0x6cb84: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cb88: mov      x24, x0
  0x6cb8c: adrp     x2, #0xe3000
  0x6cb90: add      x2, x2, #0xfc8  ; CFSTR "Clock weight"
  0x6cb94: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x6cb98: mov      x0, x24
  0x6cb9c: bl       #0xab994  ; objc: _objc_release
  0x6cba0: mov      x0, x21
  0x6cba4: bl       #0xb7760  ; objc: slider
  0x6cba8: mov      x29, x29
  0x6cbac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cbb0: mov      x25, x0
  0x6cbb4: adrp     x8, #0xf5000
  0x6cbb8: ldr      x24, [x8, #0x8f8]  ; sel "changeWeight:"
  0x6cbbc: mov      x2, x21
  0x6cbc0: mov      x3, x24
  0x6cbc4: mov      w4, #0x1000
  0x6cbc8: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6cbcc: mov      x0, x25
  0x6cbd0: bl       #0xab994  ; objc: _objc_release
  0x6cbd4: mov      x0, x21
  0x6cbd8: bl       #0xb7760  ; objc: slider
  0x6cbdc: mov      x29, x29
  0x6cbe0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cbe4: mov      x26, x0
  0x6cbe8: adrp     x8, #0xf7000
  0x6cbec: ldr      x25, [x8]  ; sel "saveWeight:"
  0x6cbf0: mov      x2, x21
  0x6cbf4: mov      x3, x25
  0x6cbf8: mov      w4, #0x1c0
  0x6cbfc: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6cc00: mov      x0, x26
  0x6cc04: bl       #0xab994  ; objc: _objc_release
  0x6cc08: mov      x0, x21
  0x6cc0c: bl       #0xb93c0  ; objc: weightPanel
  0x6cc10: mov      x29, x29
  0x6cc14: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cc18: mov      x26, x0
  0x6cc1c: mov      x0, x21
  0x6cc20: bl       #0xb7760  ; objc: slider
  0x6cc24: mov      x29, x29
  0x6cc28: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cc2c: mov      x27, x0
  0x6cc30: mov      x0, x26
  0x6cc34: mov      x2, x27
  0x6cc38: bl       #0xac280  ; objc: addSubview:
  0x6cc3c: mov      x0, x27
  0x6cc40: bl       #0xab994  ; objc: _objc_release
  0x6cc44: mov      x0, x26
  0x6cc48: bl       #0xab994  ; objc: _objc_release
  0x6cc4c: ldr      x0, [x22, #0xd88]
  0x6cc50: bl       #0xab974  ; objc: _objc_opt_new
  0x6cc54: mov      x26, x0
  0x6cc58: mov      x0, x21
  0x6cc5c: mov      x2, x26
  0x6cc60: bl       #0xb6640  ; objc: setSoftnessLabel:
  0x6cc64: mov      x0, x26
  0x6cc68: bl       #0xab994  ; objc: _objc_release
  0x6cc6c: mov      x0, x21
  0x6cc70: bl       #0xb0500  ; objc: label
  0x6cc74: mov      x29, x29
  0x6cc78: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cc7c: mov      x26, x0
  0x6cc80: bl       #0xaee40  ; objc: font
  0x6cc84: mov      x29, x29
  0x6cc88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cc8c: mov      x27, x0
  0x6cc90: mov      x0, x21
  0x6cc94: bl       #0xb77c0  ; objc: softnessLabel
  0x6cc98: mov      x29, x29
  0x6cc9c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cca0: mov      x28, x0
  0x6cca4: mov      x2, x27
  0x6cca8: bl       #0xb4520  ; objc: setFont:
  0x6ccac: mov      x0, x28
  0x6ccb0: bl       #0xab994  ; objc: _objc_release
  0x6ccb4: mov      x0, x27
  0x6ccb8: bl       #0xab994  ; objc: _objc_release
  0x6ccbc: mov      x0, x26
  0x6ccc0: bl       #0xab994  ; objc: _objc_release
  0x6ccc4: adrp     x8, #0xf8000
  0x6ccc8: ldr      x0, [x8, #0xd00]  ; classref UIColor
  0x6cccc: bl       #0xb0520  ; objc: labelColor
  0x6ccd0: mov      x29, x29
  0x6ccd4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ccd8: mov      x26, x0
  0x6ccdc: mov      x0, x21
  0x6cce0: bl       #0xb77c0  ; objc: softnessLabel
  0x6cce4: mov      x29, x29
  0x6cce8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ccec: mov      x27, x0
  0x6ccf0: mov      x2, x26
  0x6ccf4: bl       #0xb6ca0  ; objc: setTextColor:
  0x6ccf8: mov      x0, x27
  0x6ccfc: bl       #0xab994  ; objc: _objc_release
  0x6cd00: mov      x0, x26
  0x6cd04: bl       #0xab994  ; objc: _objc_release
  0x6cd08: mov      x0, x21
  0x6cd0c: bl       #0xb77c0  ; objc: softnessLabel
  0x6cd10: mov      x29, x29
  0x6cd14: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cd18: mov      x26, x0
  0x6cd1c: adrp     x2, #0xe3000
  0x6cd20: add      x2, x2, #0xfe8  ; CFSTR "Softness"
  0x6cd24: bl       #0xb6c60  ; objc: setText:
  0x6cd28: mov      x0, x26
  0x6cd2c: bl       #0xab994  ; objc: _objc_release
  0x6cd30: mov      x0, x21
  0x6cd34: bl       #0xb93c0  ; objc: weightPanel
  0x6cd38: mov      x29, x29
  0x6cd3c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cd40: mov      x26, x0
  0x6cd44: mov      x0, x21
  0x6cd48: bl       #0xb77c0  ; objc: softnessLabel
  0x6cd4c: mov      x29, x29
  0x6cd50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cd54: mov      x27, x0
  0x6cd58: mov      x0, x26
  0x6cd5c: mov      x2, x27
  0x6cd60: bl       #0xac280  ; objc: addSubview:
  0x6cd64: mov      x0, x27
  0x6cd68: bl       #0xab994  ; objc: _objc_release
  0x6cd6c: mov      x0, x26
  0x6cd70: bl       #0xab994  ; objc: _objc_release
  0x6cd74: ldr      x0, [x20, #0xea0]
  0x6cd78: mov      w2, #1
  0x6cd7c: bl       #0xad020  ; objc: buttonWithType:
  0x6cd80: mov      x29, x29
  0x6cd84: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cd88: mov      x26, x0
  0x6cd8c: mov      x0, x21
  0x6cd90: mov      x2, x26
  0x6cd94: bl       #0xb6680  ; objc: setSoftnessValueButton:
  0x6cd98: mov      x0, x26
  0x6cd9c: bl       #0xab994  ; objc: _objc_release
  0x6cda0: mov      x0, x21
  0x6cda4: bl       #0xb8fe0  ; objc: valueButton
  0x6cda8: mov      x29, x29
  0x6cdac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cdb0: mov      x26, x0
  0x6cdb4: bl       #0xb86e0  ; objc: titleLabel
  0x6cdb8: mov      x29, x29
  0x6cdbc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cdc0: mov      x27, x0
  0x6cdc4: bl       #0xaee40  ; objc: font
  0x6cdc8: mov      x29, x29
  0x6cdcc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cdd0: mov      x28, x0
  0x6cdd4: mov      x0, x21
  0x6cdd8: bl       #0xb7800  ; objc: softnessValueButton
  0x6cddc: mov      x29, x29
  0x6cde0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cde4: mov      x20, x0
  0x6cde8: bl       #0xb86e0  ; objc: titleLabel
  0x6cdec: mov      x29, x29
  0x6cdf0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cdf4: mov      x22, x0
  0x6cdf8: mov      x2, x28
  0x6cdfc: bl       #0xb4520  ; objc: setFont:
  0x6ce00: mov      x0, x22
  0x6ce04: bl       #0xab994  ; objc: _objc_release
  0x6ce08: mov      x0, x20
  0x6ce0c: bl       #0xab994  ; objc: _objc_release
  0x6ce10: mov      x0, x28
  0x6ce14: bl       #0xab994  ; objc: _objc_release
  0x6ce18: mov      x0, x27
  0x6ce1c: bl       #0xab994  ; objc: _objc_release
  0x6ce20: mov      x0, x26
  0x6ce24: bl       #0xab994  ; objc: _objc_release
  0x6ce28: mov      x0, x21
  0x6ce2c: bl       #0xb7800  ; objc: softnessValueButton
  0x6ce30: mov      x29, x29
  0x6ce34: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ce38: mov      x20, x0
  0x6ce3c: mov      w2, #2
  0x6ce40: bl       #0xb3a60  ; objc: setContentHorizontalAlignment:
  0x6ce44: mov      x0, x20
  0x6ce48: bl       #0xab994  ; objc: _objc_release
  0x6ce4c: mov      x0, x21
  0x6ce50: bl       #0xb7800  ; objc: softnessValueButton
  0x6ce54: mov      x29, x29
  0x6ce58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ce5c: mov      x20, x0
  0x6ce60: adrp     x2, #0xe4000
  0x6ce64: add      x2, x2, #8  ; CFSTR "Edit clock softness"
  0x6ce68: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x6ce6c: mov      x0, x20
  0x6ce70: bl       #0xab994  ; objc: _objc_release
  0x6ce74: mov      x0, x21
  0x6ce78: bl       #0xb7800  ; objc: softnessValueButton
  0x6ce7c: mov      x29, x29
  0x6ce80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ce84: mov      x20, x0
  0x6ce88: mov      x2, x21
  0x6ce8c: mov      x3, x23
  0x6ce90: mov      w4, #0x40
  0x6ce94: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6ce98: mov      x0, x20
  0x6ce9c: bl       #0xab994  ; objc: _objc_release
  0x6cea0: mov      x0, x21
  0x6cea4: bl       #0xb93c0  ; objc: weightPanel
  0x6cea8: mov      x29, x29
  0x6ceac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ceb0: mov      x20, x0
  0x6ceb4: mov      x0, x21
  0x6ceb8: bl       #0xb7800  ; objc: softnessValueButton
  0x6cebc: mov      x29, x29
  0x6cec0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cec4: mov      x22, x0
  0x6cec8: mov      x0, x20
  0x6cecc: mov      x2, x22
  0x6ced0: bl       #0xac280  ; objc: addSubview:
  0x6ced4: mov      x0, x22
  0x6ced8: bl       #0xab994  ; objc: _objc_release
  0x6cedc: mov      x0, x20
  0x6cee0: bl       #0xab994  ; objc: _objc_release
  0x6cee4: adrp     x8, #0xf8000
  0x6cee8: ldr      x0, [x8, #0xf08]  ; classref LGPrefsLiquidSlider
  0x6ceec: bl       #0xab974  ; objc: _objc_opt_new
  0x6cef0: mov      x20, x0
  0x6cef4: mov      x0, x21
  0x6cef8: mov      x2, x20
  0x6cefc: bl       #0xb6660  ; objc: setSoftnessSlider:
  0x6cf00: mov      x0, x20
  0x6cf04: bl       #0xab994  ; objc: _objc_release
  0x6cf08: mov      x0, x21
  0x6cf0c: bl       #0xb77e0  ; objc: softnessSlider
  0x6cf10: mov      x29, x29
  0x6cf14: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cf18: mov      x20, x0
  0x6cf1c: movi     d0, #0000000000000000
  0x6cf20: bl       #0xb5460  ; objc: setMinimumValue:
  0x6cf24: mov      x0, x20
  0x6cf28: bl       #0xab994  ; objc: _objc_release
  0x6cf2c: mov      x0, x21
  0x6cf30: bl       #0xb77e0  ; objc: softnessSlider
  0x6cf34: mov      x29, x29
  0x6cf38: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cf3c: mov      x20, x0
  0x6cf40: fmov     s0, s8
  0x6cf44: bl       #0xb5320  ; objc: setMaximumValue:
  0x6cf48: mov      x0, x20
  0x6cf4c: bl       #0xab994  ; objc: _objc_release
  0x6cf50: mov      x0, x21
  0x6cf54: bl       #0xb7b00  ; objc: state
  0x6cf58: mov      x29, x29
  0x6cf5c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cf60: mov      x20, x0
  0x6cf64: bl       #0xb77a0  ; objc: softness
  0x6cf68: fcvt     s8, d0
  0x6cf6c: mov      x0, x21
  0x6cf70: bl       #0xb77e0  ; objc: softnessSlider
  0x6cf74: mov      x29, x29
  0x6cf78: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cf7c: mov      x22, x0
  0x6cf80: fmov     s0, s8
  0x6cf84: bl       #0xb7140  ; objc: setValue:
  0x6cf88: mov      x0, x22
  0x6cf8c: bl       #0xab994  ; objc: _objc_release
  0x6cf90: mov      x0, x20
  0x6cf94: bl       #0xab994  ; objc: _objc_release
  0x6cf98: mov      x0, x21
  0x6cf9c: bl       #0xb77e0  ; objc: softnessSlider
  0x6cfa0: mov      x29, x29
  0x6cfa4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cfa8: mov      x20, x0
  0x6cfac: adrp     x2, #0xe4000
  0x6cfb0: add      x2, x2, #0x28  ; CFSTR "Clock softness"
  0x6cfb4: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x6cfb8: mov      x0, x20
  0x6cfbc: bl       #0xab994  ; objc: _objc_release
  0x6cfc0: mov      x0, x21
  0x6cfc4: bl       #0xb77e0  ; objc: softnessSlider
  0x6cfc8: mov      x29, x29
  0x6cfcc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cfd0: mov      x20, x0
  0x6cfd4: mov      x2, x21
  0x6cfd8: mov      x3, x24
  0x6cfdc: mov      w4, #0x1000
  0x6cfe0: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6cfe4: mov      x0, x20
  0x6cfe8: bl       #0xab994  ; objc: _objc_release
  0x6cfec: mov      x0, x21
  0x6cff0: bl       #0xb77e0  ; objc: softnessSlider
  0x6cff4: mov      x29, x29
  0x6cff8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6cffc: mov      x20, x0
  0x6d000: mov      x2, x21
  0x6d004: mov      x3, x25
  0x6d008: mov      w4, #0x1c0
  0x6d00c: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x6d010: mov      x0, x20
  0x6d014: bl       #0xab994  ; objc: _objc_release
  0x6d018: mov      x0, x21
  0x6d01c: bl       #0xb93c0  ; objc: weightPanel
  0x6d020: mov      x29, x29
  0x6d024: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d028: mov      x20, x0
  0x6d02c: mov      x0, x21
  0x6d030: bl       #0xb77e0  ; objc: softnessSlider
  0x6d034: mov      x29, x29
  0x6d038: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d03c: mov      x22, x0
  0x6d040: mov      x0, x20
  0x6d044: mov      x2, x22
  0x6d048: bl       #0xac280  ; objc: addSubview:
  0x6d04c: mov      x0, x22
  0x6d050: bl       #0xab994  ; objc: _objc_release
  0x6d054: mov      x0, x20
  0x6d058: bl       #0xab994  ; objc: _objc_release
  0x6d05c: mov      x0, x19
  0x6d060: bl       #0xb9240  ; objc: view
  0x6d064: mov      x29, x29
  0x6d068: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d06c: mov      x20, x0
  0x6d070: mov      x0, x21
  0x6d074: bl       #0xb93c0  ; objc: weightPanel
  0x6d078: mov      x29, x29
  0x6d07c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d080: mov      x22, x0
  0x6d084: mov      x0, x20
  0x6d088: mov      x2, x22
  0x6d08c: bl       #0xac280  ; objc: addSubview:
  0x6d090: mov      x0, x22
  0x6d094: bl       #0xab994  ; objc: _objc_release
  0x6d098: mov      x0, x20
  0x6d09c: bl       #0xab994  ; objc: _objc_release
  0x6d0a0: adrp     x1, #0xc1000
  0x6d0a4: add      x1, x1, #0xfaa  ; "_fontPickerController"
  0x6d0a8: mov      x0, x19
  0x6d0ac: bl       #0x66048
  0x6d0b0: mov      x29, x29
  0x6d0b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d0b8: mov      x23, x0
  0x6d0bc: adrp     x1, #0xc1000
  0x6d0c0: add      x1, x1, #0xfc0  ; "_rootStackView"
  0x6d0c4: mov      x0, x19
  0x6d0c8: bl       #0x66048
  0x6d0cc: mov      x29, x29
  0x6d0d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d0d4: mov      x24, x0
  0x6d0d8: cbz      x23, #0x6d32c
  0x6d0dc: adrp     x8, #0xf8000
  0x6d0e0: ldr      x0, [x8, #0xda0]  ; classref UIStackView
  0x6d0e4: bl       #0xab954  ; objc: _objc_opt_class
  0x6d0e8: mov      x1, x0
  0x6d0ec: mov      x0, x24
  0x6d0f0: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x6d0f4: tbz      w0, #0, #0x6d32c
  0x6d0f8: mov      x0, x21
  0x6d0fc: mov      x2, x24
  0x6d100: bl       #0xb39e0  ; objc: setComponentStack:
  0x6d104: mov      x0, x21
  0x6d108: mov      x2, x23
  0x6d10c: bl       #0xb5580  ; objc: setNativeFontController:
  0x6d110: adrp     x22, #0xf8000
  0x6d114: ldr      x0, [x22, #0xd80]  ; classref UIView
  0x6d118: bl       #0xab974  ; objc: _objc_opt_new
  0x6d11c: mov      x20, x0
  0x6d120: mov      x0, x21
  0x6d124: mov      x2, x20
  0x6d128: bl       #0xb54c0  ; objc: setModeContainer:
  0x6d12c: mov      x0, x20
  0x6d130: bl       #0xab994  ; objc: _objc_release
  0x6d134: ldr      x0, [x22, #0xd80]
  0x6d138: bl       #0xab974  ; objc: _objc_opt_new
  0x6d13c: mov      x20, x0
  0x6d140: mov      x0, x21
  0x6d144: mov      x2, x20
  0x6d148: bl       #0xb72e0  ; objc: setWeightContainer:
  0x6d14c: mov      x0, x20
  0x6d150: bl       #0xab994  ; objc: _objc_release
  0x6d154: mov      x0, x21
  0x6d158: bl       #0xb12a0  ; objc: modeContainer
  0x6d15c: mov      x29, x29
  0x6d160: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d164: mov      x20, x0
  0x6d168: mov      x0, x21
  0x6d16c: bl       #0xb1280  ; objc: mode
  0x6d170: mov      x29, x29
  0x6d174: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d178: mov      x22, x0
  0x6d17c: mov      x0, x20
  0x6d180: mov      x2, x22
  0x6d184: bl       #0xac280  ; objc: addSubview:
  0x6d188: mov      x0, x22
  0x6d18c: bl       #0xab994  ; objc: _objc_release
  0x6d190: mov      x0, x20
  0x6d194: bl       #0xab994  ; objc: _objc_release
  0x6d198: mov      x0, x21
  0x6d19c: bl       #0xb93a0  ; objc: weightContainer
  0x6d1a0: mov      x29, x29
  0x6d1a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d1a8: mov      x20, x0
  0x6d1ac: mov      x0, x21
  0x6d1b0: bl       #0xb93c0  ; objc: weightPanel
  0x6d1b4: mov      x29, x29
  0x6d1b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d1bc: mov      x22, x0
  0x6d1c0: mov      x0, x20
  0x6d1c4: mov      x2, x22
  0x6d1c8: bl       #0xac280  ; objc: addSubview:
  0x6d1cc: mov      x0, x22
  0x6d1d0: bl       #0xab994  ; objc: _objc_release
  0x6d1d4: mov      x0, x20
  0x6d1d8: bl       #0xab994  ; objc: _objc_release
  0x6d1dc: mov      x0, x21
  0x6d1e0: bl       #0xb12a0  ; objc: modeContainer
  0x6d1e4: mov      x29, x29
  0x6d1e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d1ec: mov      x20, x0
  0x6d1f0: mov      x0, x24
  0x6d1f4: mov      x2, x20
  0x6d1f8: mov      x3, #0
  0x6d1fc: bl       #0xafda0  ; objc: insertArrangedSubview:atIndex:
  0x6d200: mov      x0, x20
  0x6d204: bl       #0xab994  ; objc: _objc_release
  0x6d208: mov      x0, x21
  0x6d20c: bl       #0xb93a0  ; objc: weightContainer
  0x6d210: mov      x29, x29
  0x6d214: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d218: mov      x20, x0
  0x6d21c: mov      x0, x24
  0x6d220: mov      x2, x20
  0x6d224: mov      w3, #1
  0x6d228: bl       #0xafda0  ; objc: insertArrangedSubview:atIndex:
  0x6d22c: mov      x0, x20
  0x6d230: bl       #0xab994  ; objc: _objc_release
  0x6d234: mov      x0, x21
  0x6d238: bl       #0xb12a0  ; objc: modeContainer
  0x6d23c: mov      x29, x29
  0x6d240: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d244: mov      x20, x0
  0x6d248: movi     d0, #0000000000000000
  0x6d24c: mov      x0, x24
  0x6d250: mov      x2, x20
  0x6d254: bl       #0xb3d40  ; objc: setCustomSpacing:afterView:
  0x6d258: mov      x0, x20
  0x6d25c: bl       #0xab994  ; objc: _objc_release
  0x6d260: mov      x0, x21
  0x6d264: bl       #0xb12a0  ; objc: modeContainer
  0x6d268: mov      x29, x29
  0x6d26c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d270: mov      x20, x0
  0x6d274: bl       #0xaf680  ; objc: heightAnchor
  0x6d278: mov      x29, x29
  0x6d27c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d280: mov      x22, x0
  0x6d284: mov      x8, #0x4046000000000000
  0x6d288: fmov     d0, x8
  0x6d28c: bl       #0xad820  ; objc: constraintEqualToConstant:
  0x6d290: mov      x29, x29
  0x6d294: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d298: mov      x25, x0
  0x6d29c: mov      w2, #1
  0x6d2a0: bl       #0xb31e0  ; objc: setActive:
  0x6d2a4: mov      x0, x25
  0x6d2a8: bl       #0xab994  ; objc: _objc_release
  0x6d2ac: mov      x0, x22
  0x6d2b0: bl       #0xab994  ; objc: _objc_release
  0x6d2b4: mov      x0, x20
  0x6d2b8: bl       #0xab994  ; objc: _objc_release
  0x6d2bc: mov      x0, x21
  0x6d2c0: bl       #0xb93a0  ; objc: weightContainer
  0x6d2c4: mov      x29, x29
  0x6d2c8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d2cc: mov      x20, x0
  0x6d2d0: bl       #0xaf680  ; objc: heightAnchor
  0x6d2d4: mov      x29, x29
  0x6d2d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d2dc: mov      x22, x0
  0x6d2e0: mov      x8, #0x406a000000000000
  0x6d2e4: fmov     d0, x8
  0x6d2e8: bl       #0xad820  ; objc: constraintEqualToConstant:
  0x6d2ec: mov      x29, x29
  0x6d2f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d2f4: mov      x25, x0
  0x6d2f8: mov      x0, x22
  0x6d2fc: bl       #0xab994  ; objc: _objc_release
  0x6d300: mov      x0, x20
  0x6d304: bl       #0xab994  ; objc: _objc_release
  0x6d308: adrp     x8, #0xc5000
  0x6d30c: ldr      s0, [x8, #0x960]
  0x6d310: mov      x0, x25
  0x6d314: bl       #0xb5e40  ; objc: setPriority:
  0x6d318: mov      x0, x25
  0x6d31c: mov      w2, #1
  0x6d320: bl       #0xb31e0  ; objc: setActive:
  0x6d324: mov      x0, x25
  0x6d328: bl       #0xab994  ; objc: _objc_release
  0x6d32c: mov      x0, x21
  0x6d330: bl       #0xb06a0  ; objc: layout
  0x6d334: mov      x0, x21
  0x6d338: bl       #0xab9a4  ; objc: _objc_retain
  0x6d33c: mov      x0, x24
  0x6d340: bl       #0xab994  ; objc: _objc_release
  0x6d344: mov      x0, x23
  0x6d348: bl       #0xab994  ; objc: _objc_release
  0x6d34c: ldr      x0, [sp]
  0x6d350: bl       #0xab994  ; objc: _objc_release
  0x6d354: ldr      x20, [sp, #8]
  0x6d358: mov      x0, x20
  0x6d35c: bl       #0xab994  ; objc: _objc_release
  0x6d360: mov      x0, x19
  0x6d364: bl       #0xab994  ; objc: _objc_release
  0x6d368: mov      x0, x21
  0x6d36c: bl       #0xab994  ; objc: _objc_release
  0x6d370: mov      x0, x21
  0x6d374: ldp      x29, x30, [sp, #0x80]
  0x6d378: ldp      x20, x19, [sp, #0x70]
  0x6d37c: ldp      x22, x21, [sp, #0x60]
  0x6d380: ldp      x24, x23, [sp, #0x50]
  0x6d384: ldp      x26, x25, [sp, #0x40]
  0x6d388: ldp      x28, x27, [sp, #0x30]
  0x6d38c: ldp      d9, d8, [sp, #0x20]
  0x6d390: add      sp, sp, #0x90
  0x6d394: retab    

// == [inst] layout  types=v16@0:8  imp=0x6d390 entry=0x6d398
  0x6d398: pacibsp  
  0x6d39c: sub      sp, sp, #0x100
  0x6d3a0: stp      d13, d12, [sp, #0x70]
  0x6d3a4: stp      d11, d10, [sp, #0x80]
  0x6d3a8: stp      d9, d8, [sp, #0x90]
  0x6d3ac: stp      x28, x27, [sp, #0xa0]
  0x6d3b0: stp      x26, x25, [sp, #0xb0]
  0x6d3b4: stp      x24, x23, [sp, #0xc0]
  0x6d3b8: stp      x22, x21, [sp, #0xd0]
  0x6d3bc: stp      x20, x19, [sp, #0xe0]
  0x6d3c0: stp      x29, x30, [sp, #0xf0]
  0x6d3c4: add      x29, sp, #0xf0
  0x6d3c8: mov      x20, x0
  0x6d3cc: bl       #0xb1e80  ; objc: picker
  0x6d3d0: mov      x29, x29
  0x6d3d4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d3d8: mov      x21, x0
  0x6d3dc: bl       #0xb9240  ; objc: view
  0x6d3e0: mov      x29, x29
  0x6d3e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d3e8: mov      x19, x0
  0x6d3ec: mov      x0, x21
  0x6d3f0: bl       #0xab994  ; objc: _objc_release
  0x6d3f4: mov      x0, x20
  0x6d3f8: bl       #0xb1e80  ; objc: picker
  0x6d3fc: mov      x29, x29
  0x6d400: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d404: mov      x22, x0
  0x6d408: adrp     x1, #0xc1000
  0x6d40c: add      x1, x1, #0xfc0  ; "_rootStackView"
  0x6d410: bl       #0x66048
  0x6d414: mov      x29, x29
  0x6d418: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d41c: mov      x21, x0
  0x6d420: mov      x0, x22
  0x6d424: bl       #0xab994  ; objc: _objc_release
  0x6d428: mov      x0, x20
  0x6d42c: bl       #0xad700  ; objc: componentStack
  0x6d430: mov      x29, x29
  0x6d434: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d438: mov      x22, x0
  0x6d43c: cbz      x0, #0x6d450
  0x6d440: mov      x0, x21
  0x6d444: mov      w2, #0
  0x6d448: bl       #0xb4940  ; objc: setHidden:
  0x6d44c: b        #0x6d47c
  0x6d450: mov      x0, x20
  0x6d454: bl       #0xb7b00  ; objc: state
  0x6d458: mov      x29, x29
  0x6d45c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d460: mov      x23, x0
  0x6d464: bl       #0xb12c0  ; objc: modern
  0x6d468: mov      x2, x0
  0x6d46c: mov      x0, x21
  0x6d470: bl       #0xb4940  ; objc: setHidden:
  0x6d474: mov      x0, x23
  0x6d478: bl       #0xab994  ; objc: _objc_release
  0x6d47c: mov      x0, x22
  0x6d480: bl       #0xab994  ; objc: _objc_release
  0x6d484: mov      x0, x20
  0x6d488: bl       #0xb7b00  ; objc: state
  0x6d48c: mov      x29, x29
  0x6d490: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d494: mov      x22, x0
  0x6d498: bl       #0xb12c0  ; objc: modern
  0x6d49c: mov      x23, x0
  0x6d4a0: mov      x0, x20
  0x6d4a4: bl       #0xb1420  ; objc: nativeFontController
  0x6d4a8: mov      x29, x29
  0x6d4ac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d4b0: mov      x24, x0
  0x6d4b4: bl       #0xb9240  ; objc: view
  0x6d4b8: mov      x29, x29
  0x6d4bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d4c0: mov      x25, x0
  0x6d4c4: mov      x2, x23
  0x6d4c8: bl       #0xb4940  ; objc: setHidden:
  0x6d4cc: mov      x0, x25
  0x6d4d0: bl       #0xab994  ; objc: _objc_release
  0x6d4d4: mov      x0, x24
  0x6d4d8: bl       #0xab994  ; objc: _objc_release
  0x6d4dc: mov      x0, x22
  0x6d4e0: bl       #0xab994  ; objc: _objc_release
  0x6d4e4: mov      x0, x20
  0x6d4e8: bl       #0xb7b00  ; objc: state
  0x6d4ec: mov      x29, x29
  0x6d4f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d4f4: mov      x22, x0
  0x6d4f8: bl       #0xb12c0  ; objc: modern
  0x6d4fc: mov      x23, x0
  0x6d500: mov      x0, x20
  0x6d504: bl       #0xb93a0  ; objc: weightContainer
  0x6d508: mov      x29, x29
  0x6d50c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d510: mov      x24, x0
  0x6d514: eor      w2, w23, #1
  0x6d518: bl       #0xb4940  ; objc: setHidden:
  0x6d51c: mov      x0, x24
  0x6d520: bl       #0xab994  ; objc: _objc_release
  0x6d524: mov      x0, x22
  0x6d528: bl       #0xab994  ; objc: _objc_release
  0x6d52c: mov      x0, x20
  0x6d530: bl       #0xb7b00  ; objc: state
  0x6d534: mov      x29, x29
  0x6d538: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d53c: mov      x22, x0
  0x6d540: bl       #0xb12c0  ; objc: modern
  0x6d544: mov      x23, x0
  0x6d548: mov      x0, x20
  0x6d54c: bl       #0xb93c0  ; objc: weightPanel
  0x6d550: mov      x29, x29
  0x6d554: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d558: mov      x24, x0
  0x6d55c: eor      w2, w23, #1
  0x6d560: bl       #0xb4940  ; objc: setHidden:
  0x6d564: mov      x0, x24
  0x6d568: bl       #0xab994  ; objc: _objc_release
  0x6d56c: mov      x0, x22
  0x6d570: bl       #0xab994  ; objc: _objc_release
  0x6d574: mov      x0, x19
  0x6d578: bl       #0xacf00  ; objc: bounds
  0x6d57c: bl       #0xab184  ; objc: _CGRectGetWidth
  0x6d580: mov      x8, #-0x3fb8000000000000
  0x6d584: fmov     d10, x8
  0x6d588: fadd     d8, d0, d10
  0x6d58c: mov      x0, x19
  0x6d590: bl       #0xacf00  ; objc: bounds
  0x6d594: bl       #0xab114  ; objc: _CGRectGetHeight
  0x6d598: fmov     d9, d0
  0x6d59c: mov      x0, x19
  0x6d5a0: bl       #0xb2da0  ; objc: safeAreaInsets
  0x6d5a4: fsub     d0, d9, d2
  0x6d5a8: fadd     d9, d0, d10
  0x6d5ac: mov      x0, x20
  0x6d5b0: bl       #0xb1280  ; objc: mode
  0x6d5b4: mov      x29, x29
  0x6d5b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d5bc: mov      x22, x0
  0x6d5c0: mov      x8, #0x4040000000000000
  0x6d5c4: fmov     d3, x8
  0x6d5c8: fmov     d0, #24.00000000
  0x6d5cc: fmov     d1, d9
  0x6d5d0: fmov     d2, d8
  0x6d5d4: bl       #0xb4580  ; objc: setFrame:
  0x6d5d8: mov      x0, x22
  0x6d5dc: bl       #0xab994  ; objc: _objc_release
  0x6d5e0: mov      x0, x19
  0x6d5e4: bl       #0xb2da0  ; objc: safeAreaInsets
  0x6d5e8: fmov     d1, #7.00000000
  0x6d5ec: fadd     d9, d0, d1
  0x6d5f0: mov      x0, x20
  0x6d5f4: bl       #0xb93c0  ; objc: weightPanel
  0x6d5f8: mov      x29, x29
  0x6d5fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d600: mov      x22, x0
  0x6d604: mov      x8, #0x406a000000000000
  0x6d608: fmov     d3, x8
  0x6d60c: fmov     d0, #24.00000000
  0x6d610: fmov     d1, d9
  0x6d614: fmov     d2, d8
  0x6d618: bl       #0xb4580  ; objc: setFrame:
  0x6d61c: mov      x0, x22
  0x6d620: bl       #0xab994  ; objc: _objc_release
  0x6d624: mov      x0, x20
  0x6d628: bl       #0xad700  ; objc: componentStack
  0x6d62c: mov      x29, x29
  0x6d630: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d634: mov      x22, x0
  0x6d638: bl       #0xab994  ; objc: _objc_release
  0x6d63c: cbz      x22, #0x6d6a8
  0x6d640: mov      x0, x20
  0x6d644: bl       #0xb1280  ; objc: mode
  0x6d648: mov      x29, x29
  0x6d64c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d650: mov      x22, x0
  0x6d654: mov      x8, #0x4040000000000000
  0x6d658: fmov     d3, x8
  0x6d65c: fmov     d0, #24.00000000
  0x6d660: movi     d1, #0000000000000000
  0x6d664: fmov     d2, d8
  0x6d668: bl       #0xb4580  ; objc: setFrame:
  0x6d66c: mov      x0, x22
  0x6d670: bl       #0xab994  ; objc: _objc_release
  0x6d674: mov      x0, x20
  0x6d678: bl       #0xb93c0  ; objc: weightPanel
  0x6d67c: mov      x29, x29
  0x6d680: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d684: mov      x22, x0
  0x6d688: mov      x8, #0x406a000000000000
  0x6d68c: fmov     d3, x8
  0x6d690: fmov     d0, #24.00000000
  0x6d694: movi     d1, #0000000000000000
  0x6d698: fmov     d2, d8
  0x6d69c: bl       #0xb4580  ; objc: setFrame:
  0x6d6a0: mov      x0, x22
  0x6d6a4: bl       #0xab994  ; objc: _objc_release
  0x6d6a8: mov      x0, x20
  0x6d6ac: bl       #0xb93c0  ; objc: weightPanel
  0x6d6b0: mov      x29, x29
  0x6d6b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d6b8: mov      x22, x0
  0x6d6bc: bl       #0xacf00  ; objc: bounds
  0x6d6c0: fmov     d9, d0
  0x6d6c4: fmov     d10, d1
  0x6d6c8: fmov     d11, d2
  0x6d6cc: fmov     d12, d3
  0x6d6d0: mov      x0, x20
  0x6d6d4: bl       #0xb93c0  ; objc: weightPanel
  0x6d6d8: mov      x29, x29
  0x6d6dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d6e0: mov      x23, x0
  0x6d6e4: bl       #0xb8020  ; objc: subviews
  0x6d6e8: mov      x29, x29
  0x6d6ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d6f0: mov      x24, x0
  0x6d6f4: bl       #0xaece0  ; objc: firstObject
  0x6d6f8: mov      x29, x29
  0x6d6fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d700: mov      x25, x0
  0x6d704: fmov     d0, d9
  0x6d708: fmov     d1, d10
  0x6d70c: fmov     d2, d11
  0x6d710: fmov     d3, d12
  0x6d714: bl       #0xb4580  ; objc: setFrame:
  0x6d718: mov      x0, x25
  0x6d71c: bl       #0xab994  ; objc: _objc_release
  0x6d720: mov      x0, x24
  0x6d724: bl       #0xab994  ; objc: _objc_release
  0x6d728: mov      x0, x23
  0x6d72c: bl       #0xab994  ; objc: _objc_release
  0x6d730: mov      x0, x22
  0x6d734: bl       #0xab994  ; objc: _objc_release
  0x6d738: mov      x8, #-0x3fa5000000000000
  0x6d73c: fmov     d0, x8
  0x6d740: fadd     d9, d8, d0
  0x6d744: mov      x0, x20
  0x6d748: bl       #0xb0500  ; objc: label
  0x6d74c: mov      x29, x29
  0x6d750: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d754: mov      x22, x0
  0x6d758: fmov     d0, #14.00000000
  0x6d75c: fmov     d1, #13.00000000
  0x6d760: fmov     d3, #28.00000000
  0x6d764: fmov     d2, d9
  0x6d768: bl       #0xb4580  ; objc: setFrame:
  0x6d76c: mov      x0, x22
  0x6d770: bl       #0xab994  ; objc: _objc_release
  0x6d774: adrp     x8, #0xc6000
  0x6d778: ldr      d0, [x8, #0x4c8]  ; classref ___objc_personality_v0
  0x6d77c: fadd     d9, d8, d0
  0x6d780: mov      x0, x20
  0x6d784: bl       #0xb8fe0  ; objc: valueButton
  0x6d788: mov      x29, x29
  0x6d78c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d790: mov      x22, x0
  0x6d794: mov      x8, #0x4052000000000000
  0x6d798: fmov     d2, x8
  0x6d79c: mov      x8, #0x4046000000000000
  0x6d7a0: fmov     d3, x8
  0x6d7a4: fmov     d1, #5.00000000
  0x6d7a8: fmov     d0, d9
  0x6d7ac: bl       #0xb4580  ; objc: setFrame:
  0x6d7b0: mov      x0, x22
  0x6d7b4: bl       #0xab994  ; objc: _objc_release
  0x6d7b8: adrp     x26, #0xf8000
  0x6d7bc: ldr      x22, [x26, #0xd38]  ; classref NSString
  0x6d7c0: mov      x0, x20
  0x6d7c4: bl       #0xb7b00  ; objc: state
  0x6d7c8: mov      x29, x29
  0x6d7cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d7d0: mov      x23, x0
  0x6d7d4: bl       #0xb9380  ; objc: weight
  0x6d7d8: str      d0, [sp]
  0x6d7dc: adrp     x2, #0xe4000
  0x6d7e0: add      x2, x2, #0x48  ; CFSTR "%.0f"
  0x6d7e4: mov      x0, x22
  0x6d7e8: bl       #0xb7ea0  ; objc: stringWithFormat:
  0x6d7ec: mov      x29, x29
  0x6d7f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d7f4: mov      x22, x0
  0x6d7f8: mov      x0, x23
  0x6d7fc: bl       #0xab994  ; objc: _objc_release
  0x6d800: mov      x0, x20
  0x6d804: bl       #0xb8fe0  ; objc: valueButton
  0x6d808: mov      x29, x29
  0x6d80c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d810: mov      x23, x0
  0x6d814: bl       #0xadf40  ; objc: currentTitle
  0x6d818: mov      x29, x29
  0x6d81c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d820: mov      x24, x0
  0x6d824: mov      x2, x22
  0x6d828: bl       #0xb01e0  ; objc: isEqualToString:
  0x6d82c: mov      x25, x0
  0x6d830: mov      x0, x24
  0x6d834: bl       #0xab994  ; objc: _objc_release
  0x6d838: mov      x0, x23
  0x6d83c: bl       #0xab994  ; objc: _objc_release
  0x6d840: adrp     x27, #0xf8000
  0x6d844: adrp     x28, #0xc5000
  0x6d848: adrp     x9, #0xdc000
  0x6d84c: add      x9, x9, #0xbc0
  0x6d850: tbnz     w25, #0, #0x6d8b4
  0x6d854: ldr      x23, [x27, #0xd80]
  0x6d858: add      x8, sp, #0x38
  0x6d85c: adrp     x16, #0xdc000
  0x6d860: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x6d864: mov      x17, x8
  0x6d868: movk     x17, #0x6ae1, lsl #48
  0x6d86c: pacda    x16, x17
  0x6d870: str      x16, [sp, #0x38]
  0x6d874: ldr      d0, [x28, #0x8f0]
  0x6d878: str      d0, [sp, #0x40]
  0x6d87c: add      x8, x8, #0x10
  0x6d880: adrp     x16, #0x6d000
  0x6d884: add      x16, x16, #0xbc4
  0x6d888: pacia    x16, x8
  0x6d88c: stp      x16, x9, [sp, #0x48]
  0x6d890: str      x20, [sp, #0x58]
  0x6d894: mov      x0, x22
  0x6d898: bl       #0xab9a4  ; objc: _objc_retain
  0x6d89c: str      x0, [sp, #0x60]
  0x6d8a0: add      x2, sp, #0x38
  0x6d8a4: mov      x0, x23
  0x6d8a8: bl       #0xb1e20  ; objc: performWithoutAnimation:
  0x6d8ac: ldr      x0, [sp, #0x60]
  0x6d8b0: bl       #0xab994  ; objc: _objc_release
  0x6d8b4: mov      x0, x20
  0x6d8b8: bl       #0xb8fe0  ; objc: valueButton
  0x6d8bc: mov      x29, x29
  0x6d8c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d8c4: mov      x23, x0
  0x6d8c8: mov      x2, x22
  0x6d8cc: bl       #0xb31a0  ; objc: setAccessibilityValue:
  0x6d8d0: mov      x0, x23
  0x6d8d4: bl       #0xab994  ; objc: _objc_release
  0x6d8d8: fmov     d0, #-28.00000000
  0x6d8dc: fadd     d8, d8, d0
  0x6d8e0: mov      x0, x20
  0x6d8e4: bl       #0xb7760  ; objc: slider
  0x6d8e8: mov      x29, x29
  0x6d8ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d8f0: mov      x23, x0
  0x6d8f4: mov      x8, #0x4049000000000000
  0x6d8f8: fmov     d1, x8
  0x6d8fc: adrp     x8, #0xc6000
  0x6d900: ldr      d3, [x8, #0x4d0]  ; classref ___objc_personality_v0
  0x6d904: fmov     d0, #14.00000000
  0x6d908: fmov     d2, d8
  0x6d90c: bl       #0xb4580  ; objc: setFrame:
  0x6d910: mov      x0, x23
  0x6d914: bl       #0xab994  ; objc: _objc_release
  0x6d918: mov      x0, x20
  0x6d91c: bl       #0xb0500  ; objc: label
  0x6d920: mov      x29, x29
  0x6d924: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d928: mov      x23, x0
  0x6d92c: bl       #0xaef60  ; objc: frame
  0x6d930: mov      x8, #0x405a000000000000
  0x6d934: fmov     d8, x8
  0x6d938: movi     d4, #0000000000000000
  0x6d93c: fmov     d5, d8
  0x6d940: bl       #0xab204  ; objc: _CGRectOffset
  0x6d944: fmov     d9, d0
  0x6d948: fmov     d10, d1
  0x6d94c: fmov     d11, d2
  0x6d950: fmov     d12, d3
  0x6d954: mov      x0, x20
  0x6d958: bl       #0xb77c0  ; objc: softnessLabel
  0x6d95c: mov      x29, x29
  0x6d960: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d964: mov      x24, x0
  0x6d968: fmov     d0, d9
  0x6d96c: fmov     d1, d10
  0x6d970: fmov     d2, d11
  0x6d974: fmov     d3, d12
  0x6d978: bl       #0xb4580  ; objc: setFrame:
  0x6d97c: mov      x0, x24
  0x6d980: bl       #0xab994  ; objc: _objc_release
  0x6d984: mov      x0, x23
  0x6d988: bl       #0xab994  ; objc: _objc_release
  0x6d98c: mov      x0, x20
  0x6d990: bl       #0xb8fe0  ; objc: valueButton
  0x6d994: mov      x29, x29
  0x6d998: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d99c: mov      x23, x0
  0x6d9a0: bl       #0xaef60  ; objc: frame
  0x6d9a4: movi     d4, #0000000000000000
  0x6d9a8: fmov     d5, d8
  0x6d9ac: bl       #0xab204  ; objc: _CGRectOffset
  0x6d9b0: fmov     d9, d0
  0x6d9b4: fmov     d10, d1
  0x6d9b8: fmov     d11, d2
  0x6d9bc: fmov     d12, d3
  0x6d9c0: mov      x0, x20
  0x6d9c4: bl       #0xb7800  ; objc: softnessValueButton
  0x6d9c8: mov      x29, x29
  0x6d9cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6d9d0: mov      x24, x0
  0x6d9d4: fmov     d0, d9
  0x6d9d8: fmov     d1, d10
  0x6d9dc: fmov     d2, d11
  0x6d9e0: fmov     d3, d12
  0x6d9e4: bl       #0xb4580  ; objc: setFrame:
  0x6d9e8: mov      x0, x24
  0x6d9ec: bl       #0xab994  ; objc: _objc_release
  0x6d9f0: mov      x0, x23
  0x6d9f4: bl       #0xab994  ; objc: _objc_release
  0x6d9f8: mov      x0, x20
  0x6d9fc: bl       #0xb7760  ; objc: slider
  0x6da00: mov      x29, x29
  0x6da04: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6da08: mov      x23, x0
  0x6da0c: bl       #0xaef60  ; objc: frame
  0x6da10: movi     d4, #0000000000000000
  0x6da14: fmov     d5, d8
  0x6da18: bl       #0xab204  ; objc: _CGRectOffset
  0x6da1c: fmov     d8, d0
  0x6da20: fmov     d9, d1
  0x6da24: fmov     d10, d2
  0x6da28: fmov     d11, d3
  0x6da2c: mov      x0, x20
  0x6da30: bl       #0xb77e0  ; objc: softnessSlider
  0x6da34: mov      x29, x29
  0x6da38: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6da3c: mov      x24, x0
  0x6da40: fmov     d0, d8
  0x6da44: fmov     d1, d9
  0x6da48: fmov     d2, d10
  0x6da4c: fmov     d3, d11
  0x6da50: bl       #0xb4580  ; objc: setFrame:
  0x6da54: mov      x0, x24
  0x6da58: bl       #0xab994  ; objc: _objc_release
  0x6da5c: mov      x0, x23
  0x6da60: bl       #0xab994  ; objc: _objc_release
  0x6da64: ldr      x23, [x26, #0xd38]
  0x6da68: mov      x0, x20
  0x6da6c: bl       #0xb7b00  ; objc: state
  0x6da70: mov      x29, x29
  0x6da74: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6da78: mov      x24, x0
  0x6da7c: bl       #0xb77a0  ; objc: softness
  0x6da80: str      d0, [sp]
  0x6da84: adrp     x2, #0xe4000
  0x6da88: add      x2, x2, #0x48  ; CFSTR "%.0f"
  0x6da8c: mov      x0, x23
  0x6da90: bl       #0xb7ea0  ; objc: stringWithFormat:
  0x6da94: mov      x29, x29
  0x6da98: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6da9c: mov      x23, x0
  0x6daa0: mov      x0, x24
  0x6daa4: bl       #0xab994  ; objc: _objc_release
  0x6daa8: mov      x0, x20
  0x6daac: bl       #0xb7800  ; objc: softnessValueButton
  0x6dab0: mov      x29, x29
  0x6dab4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dab8: mov      x24, x0
  0x6dabc: bl       #0xadf40  ; objc: currentTitle
  0x6dac0: mov      x29, x29
  0x6dac4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dac8: mov      x25, x0
  0x6dacc: mov      x2, x23
  0x6dad0: bl       #0xb01e0  ; objc: isEqualToString:
  0x6dad4: mov      x26, x0
  0x6dad8: mov      x0, x25
  0x6dadc: bl       #0xab994  ; objc: _objc_release
  0x6dae0: mov      x0, x24
  0x6dae4: bl       #0xab994  ; objc: _objc_release
  0x6dae8: tbnz     w26, #0, #0x6db54
  0x6daec: ldr      x24, [x27, #0xd80]
  0x6daf0: add      x8, sp, #8
  0x6daf4: adrp     x16, #0xdc000
  0x6daf8: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x6dafc: mov      x17, x8
  0x6db00: movk     x17, #0x6ae1, lsl #48
  0x6db04: pacda    x16, x17
  0x6db08: str      x16, [sp, #8]
  0x6db0c: ldr      d0, [x28, #0x8f0]
  0x6db10: str      d0, [sp, #0x10]
  0x6db14: add      x8, x8, #0x10
  0x6db18: adrp     x16, #0x6d000
  0x6db1c: add      x16, x16, #0xc38
  0x6db20: pacia    x16, x8
  0x6db24: adrp     x8, #0xdc000
  0x6db28: add      x8, x8, #0xbc0
  0x6db2c: stp      x16, x8, [sp, #0x18]
  0x6db30: str      x20, [sp, #0x28]
  0x6db34: mov      x0, x23
  0x6db38: bl       #0xab9a4  ; objc: _objc_retain
  0x6db3c: str      x0, [sp, #0x30]
  0x6db40: add      x2, sp, #8
  0x6db44: mov      x0, x24
  0x6db48: bl       #0xb1e20  ; objc: performWithoutAnimation:
  0x6db4c: ldr      x0, [sp, #0x30]
  0x6db50: bl       #0xab994  ; objc: _objc_release
  0x6db54: mov      x0, x20
  0x6db58: bl       #0xb7800  ; objc: softnessValueButton
  0x6db5c: mov      x29, x29
  0x6db60: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6db64: mov      x20, x0
  0x6db68: mov      x2, x23
  0x6db6c: bl       #0xb31a0  ; objc: setAccessibilityValue:
  0x6db70: mov      x0, x20
  0x6db74: bl       #0xab994  ; objc: _objc_release
  0x6db78: mov      x0, x23
  0x6db7c: bl       #0xab994  ; objc: _objc_release
  0x6db80: mov      x0, x22
  0x6db84: bl       #0xab994  ; objc: _objc_release
  0x6db88: mov      x0, x21
  0x6db8c: bl       #0xab994  ; objc: _objc_release
  0x6db90: mov      x0, x19
  0x6db94: bl       #0xab994  ; objc: _objc_release
  0x6db98: ldp      x29, x30, [sp, #0xf0]
  0x6db9c: ldp      x20, x19, [sp, #0xe0]
  0x6dba0: ldp      x22, x21, [sp, #0xd0]
  0x6dba4: ldp      x24, x23, [sp, #0xc0]
  0x6dba8: ldp      x26, x25, [sp, #0xb0]
  0x6dbac: ldp      x28, x27, [sp, #0xa0]
  0x6dbb0: ldp      d9, d8, [sp, #0x90]
  0x6dbb4: ldp      d11, d10, [sp, #0x80]
  0x6dbb8: ldp      d13, d12, [sp, #0x70]
  0x6dbbc: add      sp, sp, #0x100
  0x6dbc0: retab    

// == [inst] editWeight:  types=@16@0:8  imp=0x6dca4 entry=0x6dcac
  0x6dcac: pacibsp  
  0x6dcb0: sub      sp, sp, #0xe0
  0x6dcb4: stp      d9, d8, [sp, #0x80]
  0x6dcb8: stp      x26, x25, [sp, #0x90]
  0x6dcbc: stp      x24, x23, [sp, #0xa0]
  0x6dcc0: stp      x22, x21, [sp, #0xb0]
  0x6dcc4: stp      x20, x19, [sp, #0xc0]
  0x6dcc8: stp      x29, x30, [sp, #0xd0]
  0x6dccc: add      x29, sp, #0xd0
  0x6dcd0: mov      x20, x0
  0x6dcd4: mov      x0, x2
  0x6dcd8: bl       #0xab9a4  ; objc: _objc_retain
  0x6dcdc: mov      x19, x0
  0x6dce0: mov      x0, x20
  0x6dce4: bl       #0xb7800  ; objc: softnessValueButton
  0x6dce8: mov      x29, x29
  0x6dcec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dcf0: mov      x21, x0
  0x6dcf4: cmp      x0, x19
  0x6dcf8: b.eq     #0x6dd10
  0x6dcfc: mov      x0, x20
  0x6dd00: bl       #0xb7760  ; objc: slider
  0x6dd04: mov      x29, x29
  0x6dd08: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dd0c: b        #0x6dd20
  0x6dd10: mov      x0, x20
  0x6dd14: bl       #0xb77e0  ; objc: softnessSlider
  0x6dd18: mov      x29, x29
  0x6dd1c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dd20: mov      x22, x0
  0x6dd24: mov      x0, x21
  0x6dd28: bl       #0xab994  ; objc: _objc_release
  0x6dd2c: adrp     x8, #0xf8000
  0x6dd30: ldr      x21, [x8, #0xd28]  ; classref UIAlertController
  0x6dd34: mov      x0, x20
  0x6dd38: bl       #0xb7800  ; objc: softnessValueButton
  0x6dd3c: mov      x29, x29
  0x6dd40: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dd44: mov      x23, x0
  0x6dd48: adrp     x8, #0xe3000
  0x6dd4c: add      x8, x8, #0xf88  ; CFSTR "Weight"
  0x6dd50: adrp     x9, #0xe3000
  0x6dd54: add      x9, x9, #0xfe8  ; CFSTR "Softness"
  0x6dd58: cmp      x0, x19
  0x6dd5c: csel     x24, x9, x8, eq
  0x6dd60: adrp     x8, #0xf8000
  0x6dd64: ldr      x25, [x8, #0xd38]  ; classref NSString
  0x6dd68: mov      x0, x22
  0x6dd6c: bl       #0xb1260  ; objc: minimumValue
  0x6dd70: fcvt     d8, s0
  0x6dd74: mov      x0, x22
  0x6dd78: bl       #0xb1100  ; objc: maximumValue
  0x6dd7c: fcvt     d0, s0
  0x6dd80: stp      d8, d0, [sp]
  0x6dd84: adrp     x2, #0xe4000
  0x6dd88: add      x2, x2, #0x68  ; CFSTR "Enter a value from %.0f to %.0f."
  0x6dd8c: mov      x0, x25
  0x6dd90: bl       #0xb7ea0  ; objc: stringWithFormat:
  0x6dd94: mov      x29, x29
  0x6dd98: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6dd9c: mov      x25, x0
  0x6dda0: mov      x0, x21
  0x6dda4: mov      x2, x24
  0x6dda8: mov      x3, x25
  0x6ddac: mov      w4, #1
  0x6ddb0: bl       #0xac3c0  ; objc: alertControllerWithTitle:message:preferredStyle:
  0x6ddb4: mov      x29, x29
  0x6ddb8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ddbc: mov      x21, x0
  0x6ddc0: mov      x0, x25
  0x6ddc4: bl       #0xab994  ; objc: _objc_release
  0x6ddc8: mov      x0, x23
  0x6ddcc: bl       #0xab994  ; objc: _objc_release
  0x6ddd0: add      x8, sp, #0x58
  0x6ddd4: adrp     x16, #0xdc000
  0x6ddd8: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x6dddc: mov      x17, x8
  0x6dde0: movk     x17, #0x6ae1, lsl #48
  0x6dde4: pacda    x16, x17
  0x6dde8: str      x16, [sp, #0x58]
  0x6ddec: adrp     x9, #0xc5000
  0x6ddf0: ldr      d8, [x9, #0x8f0]
  0x6ddf4: str      d8, [sp, #0x60]
  0x6ddf8: add      x8, x8, #0x10
  0x6ddfc: adrp     x16, #0x6d000
  0x6de00: add      x16, x16, #0xfe8
  0x6de04: pacia    x16, x8
  0x6de08: adrp     x8, #0xdd000
  0x6de0c: add      x8, x8, #0xb88
  0x6de10: stp      x16, x8, [sp, #0x68]
  0x6de14: mov      x0, x22
  0x6de18: bl       #0xab9a4  ; objc: _objc_retain
  0x6de1c: mov      x22, x0
  0x6de20: str      x0, [sp, #0x78]
  0x6de24: add      x2, sp, #0x58
  0x6de28: mov      x0, x21
  0x6de2c: bl       #0xac2e0  ; objc: addTextFieldWithConfigurationHandler:
  0x6de30: adrp     x24, #0xf8000
  0x6de34: ldr      x0, [x24, #0xd30]  ; classref UIAlertAction
  0x6de38: adrp     x2, #0xe4000
  0x6de3c: add      x2, x2, #0x88  ; CFSTR "Cancel"
  0x6de40: mov      w3, #1
  0x6de44: mov      x4, #0
  0x6de48: bl       #0xabfa0  ; objc: actionWithTitle:style:handler:
  0x6de4c: mov      x29, x29
  0x6de50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6de54: mov      x23, x0
  0x6de58: mov      x0, x21
  0x6de5c: mov      x2, x23
  0x6de60: bl       #0xac080  ; objc: addAction:
  0x6de64: mov      x0, x23
  0x6de68: bl       #0xab994  ; objc: _objc_release
  0x6de6c: add      x0, sp, #0x50
  0x6de70: mov      x1, x20
  0x6de74: bl       #0xab914  ; objc: _objc_initWeak
  0x6de78: add      x0, sp, #0x48
  0x6de7c: mov      x1, x21
  0x6de80: bl       #0xab914  ; objc: _objc_initWeak
  0x6de84: ldr      x23, [x24, #0xd30]
  0x6de88: add      x24, sp, #0x10
  0x6de8c: adrp     x16, #0xdc000
  0x6de90: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x6de94: mov      x17, x24
  0x6de98: movk     x17, #0x6ae1, lsl #48
  0x6de9c: pacda    x16, x17
  0x6dea0: str      x16, [sp, #0x10]
  0x6dea4: str      d8, [sp, #0x18]
  0x6dea8: add      x8, x24, #0x10
  0x6deac: adrp     x16, #0x6e000
  0x6deb0: add      x16, x16, #0xb0
  0x6deb4: pacia    x16, x8
  0x6deb8: adrp     x8, #0xdd000
  0x6debc: add      x8, x8, #0xbb8
  0x6dec0: stp      x16, x8, [sp, #0x20]
  0x6dec4: add      x0, x24, #0x28
  0x6dec8: add      x1, sp, #0x50
  0x6decc: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x6ded0: add      x0, x24, #0x30
  0x6ded4: add      x1, sp, #0x48
  0x6ded8: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x6dedc: mov      x0, x22
  0x6dee0: bl       #0xab9a4  ; objc: _objc_retain
  0x6dee4: mov      x22, x0
  0x6dee8: str      x0, [sp, #0x30]
  0x6deec: adrp     x2, #0xe4000
  0x6def0: add      x2, x2, #0xa8  ; CFSTR "Apply"
  0x6def4: add      x4, sp, #0x10
  0x6def8: mov      x0, x23
  0x6defc: mov      x3, #0
  0x6df00: bl       #0xabfa0  ; objc: actionWithTitle:style:handler:
  0x6df04: mov      x29, x29
  0x6df08: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6df0c: mov      x23, x0
  0x6df10: mov      x0, x21
  0x6df14: mov      x2, x23
  0x6df18: bl       #0xac080  ; objc: addAction:
  0x6df1c: mov      x0, x23
  0x6df20: bl       #0xab994  ; objc: _objc_release
  0x6df24: mov      x0, x20
  0x6df28: bl       #0xb1e80  ; objc: picker
  0x6df2c: mov      x29, x29
  0x6df30: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6df34: mov      x20, x0
  0x6df38: mov      x2, x21
  0x6df3c: mov      w3, #1
  0x6df40: mov      x4, #0
  0x6df44: bl       #0xb2180  ; objc: presentViewController:animated:completion:
  0x6df48: mov      x0, x20
  0x6df4c: bl       #0xab994  ; objc: _objc_release
  0x6df50: ldr      x0, [sp, #0x30]
  0x6df54: bl       #0xab994  ; objc: _objc_release
  0x6df58: add      x0, x24, #0x30
  0x6df5c: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6df60: add      x0, x24, #0x28
  0x6df64: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6df68: add      x0, sp, #0x48
  0x6df6c: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6df70: add      x0, sp, #0x50
  0x6df74: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6df78: ldr      x0, [sp, #0x78]
  0x6df7c: bl       #0xab994  ; objc: _objc_release
  0x6df80: mov      x0, x21
  0x6df84: bl       #0xab994  ; objc: _objc_release
  0x6df88: mov      x0, x22
  0x6df8c: bl       #0xab994  ; objc: _objc_release
  0x6df90: mov      x0, x19
  0x6df94: bl       #0xab994  ; objc: _objc_release
  0x6df98: ldp      x29, x30, [sp, #0xd0]
  0x6df9c: ldp      x20, x19, [sp, #0xc0]
  0x6dfa0: ldp      x22, x21, [sp, #0xb0]
  0x6dfa4: ldp      x24, x23, [sp, #0xa0]
  0x6dfa8: ldp      x26, x25, [sp, #0x90]
  0x6dfac: ldp      d9, d8, [sp, #0x80]
  0x6dfb0: add      sp, sp, #0xe0
  0x6dfb4: retab    
  0x6dfb8: b        #0x6dfbc
  0x6dfbc: mov      x19, x0
  0x6dfc0: add      x0, x24, #0x30
  0x6dfc4: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6dfc8: add      x0, x24, #0x28
  0x6dfcc: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6dfd0: add      x0, sp, #0x48
  0x6dfd4: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6dfd8: add      x0, sp, #0x50
  0x6dfdc: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6dfe0: mov      x0, x19
  0x6dfe4: bl       #0xab444  ; objc: __Unwind_Resume

// == [inst] changeMode:  types=@16@0:8  imp=0x6e2b8 entry=0x6e2c0
  0x6e2c0: pacibsp  
  0x6e2c4: stp      x22, x21, [sp, #-0x30]!
  0x6e2c8: stp      x20, x19, [sp, #0x10]
  0x6e2cc: stp      x29, x30, [sp, #0x20]
  0x6e2d0: add      x29, sp, #0x20
  0x6e2d4: mov      x19, x0
  0x6e2d8: mov      x0, x2
  0x6e2dc: bl       #0xb3020  ; objc: selectedSegmentIndex
  0x6e2e0: cmp      x0, #1
  0x6e2e4: cset     w20, eq
  0x6e2e8: mov      x0, x19
  0x6e2ec: bl       #0xb7b00  ; objc: state
  0x6e2f0: mov      x29, x29
  0x6e2f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e2f8: mov      x21, x0
  0x6e2fc: mov      x2, x20
  0x6e300: bl       #0xb54e0  ; objc: setModern:
  0x6e304: mov      x0, x21
  0x6e308: bl       #0xab994  ; objc: _objc_release
  0x6e30c: mov      x0, x19
  0x6e310: bl       #0xb7b00  ; objc: state
  0x6e314: mov      x29, x29
  0x6e318: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e31c: mov      x20, x0
  0x6e320: bl       #0xb7940  ; objc: stageProgress
  0x6e324: mov      x0, x20
  0x6e328: bl       #0xab994  ; objc: _objc_release
  0x6e32c: mov      x0, x19
  0x6e330: bl       #0xb7b00  ; objc: state
  0x6e334: mov      x29, x29
  0x6e338: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e33c: mov      x20, x0
  0x6e340: bl       #0xb1e40  ; objc: persistProgress
  0x6e344: mov      x0, x20
  0x6e348: bl       #0xab994  ; objc: _objc_release
  0x6e34c: mov      x0, x19
  0x6e350: bl       #0xb7b00  ; objc: state
  0x6e354: mov      x29, x29
  0x6e358: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e35c: mov      x20, x0
  0x6e360: bl       #0xadb60  ; objc: controller
  0x6e364: mov      x29, x29
  0x6e368: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e36c: mov      x21, x0
  0x6e370: bl       #0x62ebc
  0x6e374: mov      x0, x21
  0x6e378: bl       #0xab994  ; objc: _objc_release
  0x6e37c: mov      x0, x20
  0x6e380: bl       #0xab994  ; objc: _objc_release
  0x6e384: bl       #0x62da0
  0x6e388: mov      x0, x19
  0x6e38c: bl       #0xb06a0  ; objc: layout
  0x6e390: mov      x0, x19
  0x6e394: ldp      x29, x30, [sp, #0x20]
  0x6e398: ldp      x20, x19, [sp, #0x10]
  0x6e39c: ldp      x22, x21, [sp], #0x30
  0x6e3a0: autibsp  
  0x6e3a4: eor      x16, x30, x30, lsl #1
  0x6e3a8: tbz      x16, #0x3e, #0x6e3b0
  0x6e3ac: brk      #0xc471
  0x6e3b0: b        #0xb8b80  ; objc: updateDetents

// == [inst] desiredDetentFromNative:  types=d16@0:8  imp=0x6e3ac entry=0x6e3b4
  0x6e3b4: pacibsp  
  0x6e3b8: stp      d9, d8, [sp, #-0x30]!
  0x6e3bc: stp      x20, x19, [sp, #0x10]
  0x6e3c0: stp      x29, x30, [sp, #0x20]
  0x6e3c4: add      x29, sp, #0x20
  0x6e3c8: fmov     d8, d0
  0x6e3cc: mov      x19, x0
  0x6e3d0: bl       #0xb1420  ; objc: nativeFontController
  0x6e3d4: mov      x29, x29
  0x6e3d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e3dc: mov      x20, x0
  0x6e3e0: bl       #0xaea00  ; objc: estimatedHeight
  0x6e3e4: fmov     d9, d0
  0x6e3e8: mov      x0, x20
  0x6e3ec: bl       #0xab994  ; objc: _objc_release
  0x6e3f0: mov      x8, #0x4046000000000000
  0x6e3f4: fmov     d0, x8
  0x6e3f8: fadd     d8, d8, d0
  0x6e3fc: mov      x0, x19
  0x6e400: bl       #0xb7b00  ; objc: state
  0x6e404: mov      x29, x29
  0x6e408: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e40c: mov      x19, x0
  0x6e410: bl       #0xb12c0  ; objc: modern
  0x6e414: mov      x8, #0x406a000000000000
  0x6e418: fmov     d0, x8
  0x6e41c: fsub     d0, d0, d9
  0x6e420: cmp      w0, #0
  0x6e424: movi     d1, #0000000000000000
  0x6e428: fcsel    d0, d0, d1, ne
  0x6e42c: fadd     d8, d8, d0
  0x6e430: mov      x0, x19
  0x6e434: bl       #0xab994  ; objc: _objc_release
  0x6e438: fmov     d0, d8
  0x6e43c: ldp      x29, x30, [sp, #0x20]
  0x6e440: ldp      x20, x19, [sp, #0x10]
  0x6e444: ldp      d9, d8, [sp], #0x30
  0x6e448: retab    

// == [inst] updateDetents  types=v16@0:8  imp=0x6e444 entry=0x6e44c
  0x6e44c: pacibsp  
  0x6e450: sub      sp, sp, #0xc0
  0x6e454: stp      d9, d8, [sp, #0x70]
  0x6e458: stp      x24, x23, [sp, #0x80]
  0x6e45c: stp      x22, x21, [sp, #0x90]
  0x6e460: stp      x20, x19, [sp, #0xa0]
  0x6e464: stp      x29, x30, [sp, #0xb0]
  0x6e468: add      x29, sp, #0xb0
  0x6e46c: mov      x20, x0
  0x6e470: mov      w0, #2
  0x6e474: mov      w1, #0x10
  0x6e478: mov      w2, #0
  0x6e47c: mov      w3, #0
  0x6e480: bl       #0xaa30c
  0x6e484: cbz      w0, #0x6e688
  0x6e488: mov      x0, x20
  0x6e48c: bl       #0xb1e80  ; objc: picker
  0x6e490: mov      x29, x29
  0x6e494: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e498: mov      x21, x0
  0x6e49c: bl       #0xb1460  ; objc: navigationController
  0x6e4a0: mov      x29, x29
  0x6e4a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e4a8: mov      x22, x0
  0x6e4ac: bl       #0xb7640  ; objc: sheetPresentationController
  0x6e4b0: mov      x29, x29
  0x6e4b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e4b8: mov      x19, x0
  0x6e4bc: mov      x0, x22
  0x6e4c0: bl       #0xab994  ; objc: _objc_release
  0x6e4c4: mov      x0, x21
  0x6e4c8: bl       #0xab994  ; objc: _objc_release
  0x6e4cc: mov      x0, x20
  0x6e4d0: bl       #0xb1e80  ; objc: picker
  0x6e4d4: mov      x29, x29
  0x6e4d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e4dc: mov      x20, x0
  0x6e4e0: sub      x0, x29, #0x48
  0x6e4e4: mov      x1, x20
  0x6e4e8: bl       #0xab914  ; objc: _objc_initWeak
  0x6e4ec: mov      x0, x20
  0x6e4f0: bl       #0xab994  ; objc: _objc_release
  0x6e4f4: mov      x0, x19
  0x6e4f8: bl       #0xae2e0  ; objc: detents
  0x6e4fc: mov      x29, x29
  0x6e500: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e504: mov      x21, x0
  0x6e508: bl       #0xaece0  ; objc: firstObject
  0x6e50c: mov      x29, x29
  0x6e510: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e514: mov      x22, x0
  0x6e518: bl       #0xaf860  ; objc: identifier
  0x6e51c: mov      x29, x29
  0x6e520: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e524: mov      x23, x0
  0x6e528: adrp     x8, #0xe4000
  0x6e52c: add      x8, x8, #0xc8  ; CFSTR "LGClockFontPicker"
  0x6e530: cmp      x0, #0
  0x6e534: csel     x0, x8, x0, eq
  0x6e538: bl       #0xab9a4  ; objc: _objc_retain
  0x6e53c: mov      x20, x0
  0x6e540: mov      x0, x23
  0x6e544: bl       #0xab994  ; objc: _objc_release
  0x6e548: mov      x0, x22
  0x6e54c: bl       #0xab994  ; objc: _objc_release
  0x6e550: mov      x0, x21
  0x6e554: bl       #0xab994  ; objc: _objc_release
  0x6e558: adrp     x8, #0xf9000
  0x6e55c: ldr      x21, [x8, #8]  ; classref UISheetPresentationControllerDetent
  0x6e560: add      x23, sp, #0x40
  0x6e564: adrp     x16, #0xdc000
  0x6e568: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x6e56c: mov      x17, x23
  0x6e570: movk     x17, #0x6ae1, lsl #48
  0x6e574: pacda    x16, x17
  0x6e578: str      x16, [sp, #0x40]
  0x6e57c: adrp     x8, #0xc5000
  0x6e580: ldr      d8, [x8, #0x8f0]
  0x6e584: str      d8, [sp, #0x48]
  0x6e588: add      x8, x23, #0x10
  0x6e58c: adrp     x16, #0x6e000
  0x6e590: add      x16, x16, #0x6d8
  0x6e594: pacia    x16, x8
  0x6e598: adrp     x8, #0xdd000
  0x6e59c: add      x8, x8, #0xbe8
  0x6e5a0: stp      x16, x8, [sp, #0x50]
  0x6e5a4: add      x0, x23, #0x20
  0x6e5a8: sub      x1, x29, #0x48
  0x6e5ac: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x6e5b0: add      x3, sp, #0x40
  0x6e5b4: mov      x0, x21
  0x6e5b8: mov      x2, x20
  0x6e5bc: bl       #0xadf60  ; objc: customDetentWithIdentifier:resolver:
  0x6e5c0: mov      x29, x29
  0x6e5c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e5c8: mov      x21, x0
  0x6e5cc: adrp     x8, #0xf8000
  0x6e5d0: ldr      x22, [x8, #0xd80]  ; classref UIView
  0x6e5d4: add      x24, sp, #8
  0x6e5d8: adrp     x16, #0xdc000
  0x6e5dc: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x6e5e0: mov      x17, x24
  0x6e5e4: movk     x17, #0x6ae1, lsl #48
  0x6e5e8: pacda    x16, x17
  0x6e5ec: str      x16, [sp, #8]
  0x6e5f0: str      d8, [sp, #0x10]
  0x6e5f4: add      x8, x24, #0x10
  0x6e5f8: adrp     x16, #0x6e000
  0x6e5fc: add      x16, x16, #0x730
  0x6e600: pacia    x16, x8
  0x6e604: adrp     x8, #0xdd000
  0x6e608: add      x8, x8, #0xc18
  0x6e60c: stp      x16, x8, [sp, #0x18]
  0x6e610: mov      x0, x19
  0x6e614: bl       #0xab9a4  ; objc: _objc_retain
  0x6e618: mov      x19, x0
  0x6e61c: str      x0, [sp, #0x28]
  0x6e620: mov      x0, x21
  0x6e624: bl       #0xab9a4  ; objc: _objc_retain
  0x6e628: mov      x21, x0
  0x6e62c: str      x0, [sp, #0x30]
  0x6e630: add      x0, x24, #0x30
  0x6e634: sub      x1, x29, #0x48
  0x6e638: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x6e63c: add      x2, sp, #8
  0x6e640: mov      x0, x22
  0x6e644: bl       #0xb1e20  ; objc: performWithoutAnimation:
  0x6e648: add      x0, x24, #0x30
  0x6e64c: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6e650: ldr      x0, [sp, #0x30]
  0x6e654: bl       #0xab994  ; objc: _objc_release
  0x6e658: ldr      x0, [sp, #0x28]
  0x6e65c: bl       #0xab994  ; objc: _objc_release
  0x6e660: mov      x0, x21
  0x6e664: bl       #0xab994  ; objc: _objc_release
  0x6e668: add      x0, x23, #0x20
  0x6e66c: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6e670: mov      x0, x20
  0x6e674: bl       #0xab994  ; objc: _objc_release
  0x6e678: sub      x0, x29, #0x48
  0x6e67c: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6e680: mov      x0, x19
  0x6e684: bl       #0xab994  ; objc: _objc_release
  0x6e688: ldp      x29, x30, [sp, #0xb0]
  0x6e68c: ldp      x20, x19, [sp, #0xa0]
  0x6e690: ldp      x22, x21, [sp, #0x90]
  0x6e694: ldp      x24, x23, [sp, #0x80]
  0x6e698: ldp      d9, d8, [sp, #0x70]
  0x6e69c: add      sp, sp, #0xc0
  0x6e6a0: retab    
  0x6e6a4: mov      x19, x0
  0x6e6a8: add      x0, x24, #0x30
  0x6e6ac: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6e6b0: b        #0x6e6b8
  0x6e6b4: mov      x19, x0
  0x6e6b8: add      x0, x23, #0x20
  0x6e6bc: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6e6c0: b        #0x6e6c8
  0x6e6c4: mov      x19, x0
  0x6e6c8: sub      x0, x29, #0x48
  0x6e6cc: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6e6d0: mov      x0, x19
  0x6e6d4: bl       #0xab444  ; objc: __Unwind_Resume

// == [inst] changeWeight:  types=@16@0:8  imp=0x6e8a0 entry=0x6e8a8
  0x6e8a8: pacibsp  
  0x6e8ac: sub      sp, sp, #0x50
  0x6e8b0: stp      d9, d8, [sp, #0x10]
  0x6e8b4: stp      x22, x21, [sp, #0x20]
  0x6e8b8: stp      x20, x19, [sp, #0x30]
  0x6e8bc: stp      x29, x30, [sp, #0x40]
  0x6e8c0: add      x29, sp, #0x40
  0x6e8c4: mov      x19, x0
  0x6e8c8: mov      x0, x2
  0x6e8cc: bl       #0xab9a4  ; objc: _objc_retain
  0x6e8d0: mov      x20, x0
  0x6e8d4: mov      x0, x19
  0x6e8d8: bl       #0xb77e0  ; objc: softnessSlider
  0x6e8dc: mov      x29, x29
  0x6e8e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e8e4: mov      x22, x0
  0x6e8e8: bl       #0xab994  ; objc: _objc_release
  0x6e8ec: mov      x0, x20
  0x6e8f0: bl       #0xb8fc0  ; objc: value
  0x6e8f4: frinta   s0, s0
  0x6e8f8: fcvt     d8, s0
  0x6e8fc: mov      x0, x19
  0x6e900: bl       #0xb7b00  ; objc: state
  0x6e904: mov      x29, x29
  0x6e908: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e90c: mov      x21, x0
  0x6e910: fmov     d0, d8
  0x6e914: cmp      x22, x20
  0x6e918: b.eq     #0x6e924
  0x6e91c: bl       #0xb72c0  ; objc: setWeight:
  0x6e920: b        #0x6e928
  0x6e924: bl       #0xb6620  ; objc: setSoftness:
  0x6e928: mov      x0, x21
  0x6e92c: bl       #0xab994  ; objc: _objc_release
  0x6e930: adrp     x8, #0xf8000
  0x6e934: ldr      x21, [x8, #0xd38]  ; classref NSString
  0x6e938: mov      x0, x20
  0x6e93c: bl       #0xb8fc0  ; objc: value
  0x6e940: frinta   s0, s0
  0x6e944: fcvt     d0, s0
  0x6e948: str      d0, [sp]
  0x6e94c: adrp     x2, #0xe4000
  0x6e950: add      x2, x2, #0x48  ; CFSTR "%.0f"
  0x6e954: mov      x0, x21
  0x6e958: bl       #0xb7ea0  ; objc: stringWithFormat:
  0x6e95c: mov      x29, x29
  0x6e960: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e964: mov      x21, x0
  0x6e968: mov      x0, x20
  0x6e96c: mov      x2, x21
  0x6e970: bl       #0xb31a0  ; objc: setAccessibilityValue:
  0x6e974: mov      x0, x21
  0x6e978: bl       #0xab994  ; objc: _objc_release
  0x6e97c: mov      x0, x19
  0x6e980: bl       #0xb7b00  ; objc: state
  0x6e984: mov      x29, x29
  0x6e988: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e98c: mov      x21, x0
  0x6e990: bl       #0xb7940  ; objc: stageProgress
  0x6e994: mov      x0, x21
  0x6e998: bl       #0xab994  ; objc: _objc_release
  0x6e99c: bl       #0x62da0
  0x6e9a0: mov      x0, x19
  0x6e9a4: bl       #0xb06a0  ; objc: layout
  0x6e9a8: mov      x0, x20
  0x6e9ac: ldp      x29, x30, [sp, #0x40]
  0x6e9b0: ldp      x20, x19, [sp, #0x30]
  0x6e9b4: ldp      x22, x21, [sp, #0x20]
  0x6e9b8: ldp      d9, d8, [sp, #0x10]
  0x6e9bc: add      sp, sp, #0x50
  0x6e9c0: autibsp  
  0x6e9c4: eor      x16, x30, x30, lsl #1
  0x6e9c8: tbz      x16, #0x3e, #0x6e9d0
  0x6e9cc: brk      #0xc471
  0x6e9d0: b        #0xab994  ; objc: _objc_release

// == [inst] saveWeight:  types=@16@0:8  imp=0x6e9cc entry=0x6e9d4
  0x6e9d4: pacibsp  
  0x6e9d8: stp      x20, x19, [sp, #-0x20]!
  0x6e9dc: stp      x29, x30, [sp, #0x10]
  0x6e9e0: add      x29, sp, #0x10
  0x6e9e4: bl       #0xb7b00  ; objc: state
  0x6e9e8: mov      x29, x29
  0x6e9ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6e9f0: mov      x19, x0
  0x6e9f4: bl       #0xb1e40  ; objc: persistProgress
  0x6e9f8: mov      x0, x19
  0x6e9fc: ldp      x29, x30, [sp, #0x10]
  0x6ea00: ldp      x20, x19, [sp], #0x20
  0x6ea04: autibsp  
  0x6ea08: eor      x16, x30, x30, lsl #1
  0x6ea0c: tbz      x16, #0x3e, #0x6ea14
  0x6ea10: brk      #0xc471
  0x6ea14: b        #0xab994  ; objc: _objc_release

// == [inst] picker  types=@16@0:8  imp=0x6ea10 entry=0x6ea18
  0x6ea18: pacibsp  
  0x6ea1c: stp      x29, x30, [sp, #-0x10]!
  0x6ea20: mov      x29, sp
  0x6ea24: add      x0, x0, #8
  0x6ea28: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6ea2c: ldp      x29, x30, [sp], #0x10
  0x6ea30: autibsp  
  0x6ea34: eor      x16, x30, x30, lsl #1
  0x6ea38: tbz      x16, #0x3e, #0x6ea40
  0x6ea3c: brk      #0xc471
  0x6ea40: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x6ea44: mov      x1, x2
  0x6ea48: add      x0, x0, #8
  0x6ea4c: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] setPicker:  types=@16@0:8  imp=0x6ea3c entry=0x6ea44
  0x6ea44: mov      x1, x2
  0x6ea48: add      x0, x0, #8
  0x6ea4c: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] state  types=@16@0:8  imp=0x6ea48 entry=0x6ea50
  0x6ea50: pacibsp  
  0x6ea54: stp      x29, x30, [sp, #-0x10]!
  0x6ea58: mov      x29, sp
  0x6ea5c: add      x0, x0, #0x10
  0x6ea60: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6ea64: ldp      x29, x30, [sp], #0x10
  0x6ea68: autibsp  
  0x6ea6c: eor      x16, x30, x30, lsl #1
  0x6ea70: tbz      x16, #0x3e, #0x6ea78
  0x6ea74: brk      #0xc471
  0x6ea78: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x6ea7c: mov      x1, x2
  0x6ea80: add      x0, x0, #0x10
  0x6ea84: b        #0xaba24  ; objc: _objc_storeWeak
  0x6ea88: ldr      x0, [x0, #0x18]
  0x6ea8c: ret      
  0x6ea90: mov      x1, x2
  0x6ea94: add      x0, x0, #0x18
  0x6ea98: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ea9c: ldr      x0, [x0, #0x20]
  0x6eaa0: ret      
  0x6eaa4: mov      x1, x2
  0x6eaa8: add      x0, x0, #0x20
  0x6eaac: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setState:  types=@16@0:8  imp=0x6ea74 entry=0x6ea7c
  0x6ea7c: mov      x1, x2
  0x6ea80: add      x0, x0, #0x10
  0x6ea84: b        #0xaba24  ; objc: _objc_storeWeak
  0x6ea88: ldr      x0, [x0, #0x18]
  0x6ea8c: ret      
  0x6ea90: mov      x1, x2
  0x6ea94: add      x0, x0, #0x18
  0x6ea98: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ea9c: ldr      x0, [x0, #0x20]
  0x6eaa0: ret      
  0x6eaa4: mov      x1, x2
  0x6eaa8: add      x0, x0, #0x20
  0x6eaac: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] mode  types=@16@0:8  imp=0x6ea80 entry=0x6ea88
  0x6ea88: ldr      x0, [x0, #0x18]
  0x6ea8c: ret      
  0x6ea90: mov      x1, x2
  0x6ea94: add      x0, x0, #0x18
  0x6ea98: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ea9c: ldr      x0, [x0, #0x20]
  0x6eaa0: ret      
  0x6eaa4: mov      x1, x2
  0x6eaa8: add      x0, x0, #0x20
  0x6eaac: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setMode:  types=@16@0:8  imp=0x6ea88 entry=0x6ea90
  0x6ea90: mov      x1, x2
  0x6ea94: add      x0, x0, #0x18
  0x6ea98: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ea9c: ldr      x0, [x0, #0x20]
  0x6eaa0: ret      
  0x6eaa4: mov      x1, x2
  0x6eaa8: add      x0, x0, #0x20
  0x6eaac: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] weightPanel  types=@16@0:8  imp=0x6ea94 entry=0x6ea9c
  0x6ea9c: ldr      x0, [x0, #0x20]
  0x6eaa0: ret      
  0x6eaa4: mov      x1, x2
  0x6eaa8: add      x0, x0, #0x20
  0x6eaac: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setWeightPanel:  types=@16@0:8  imp=0x6ea9c entry=0x6eaa4
  0x6eaa4: mov      x1, x2
  0x6eaa8: add      x0, x0, #0x20
  0x6eaac: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] slider  types=@16@0:8  imp=0x6eaa8 entry=0x6eab0
  0x6eab0: ldr      x0, [x0, #0x28]
  0x6eab4: ret      
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setSlider:  types=@16@0:8  imp=0x6eab0 entry=0x6eab8
  0x6eab8: mov      x1, x2
  0x6eabc: add      x0, x0, #0x28
  0x6eac0: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] label  types=@16@0:8  imp=0x6eabc entry=0x6eac4
  0x6eac4: ldr      x0, [x0, #0x30]
  0x6eac8: ret      
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setLabel:  types=@16@0:8  imp=0x6eac4 entry=0x6eacc
  0x6eacc: mov      x1, x2
  0x6ead0: add      x0, x0, #0x30
  0x6ead4: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] valueButton  types=@16@0:8  imp=0x6ead0 entry=0x6ead8
  0x6ead8: ldr      x0, [x0, #0x38]
  0x6eadc: ret      
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setValueButton:  types=@16@0:8  imp=0x6ead8 entry=0x6eae0
  0x6eae0: mov      x1, x2
  0x6eae4: add      x0, x0, #0x38
  0x6eae8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] softnessSlider  types=@16@0:8  imp=0x6eae4 entry=0x6eaec
  0x6eaec: ldr      x0, [x0, #0x40]
  0x6eaf0: ret      
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setSoftnessSlider:  types=@16@0:8  imp=0x6eaec entry=0x6eaf4
  0x6eaf4: mov      x1, x2
  0x6eaf8: add      x0, x0, #0x40
  0x6eafc: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] softnessLabel  types=@16@0:8  imp=0x6eaf8 entry=0x6eb00
  0x6eb00: ldr      x0, [x0, #0x48]
  0x6eb04: ret      
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setSoftnessLabel:  types=@16@0:8  imp=0x6eb00 entry=0x6eb08
  0x6eb08: mov      x1, x2
  0x6eb0c: add      x0, x0, #0x48
  0x6eb10: b        #0xaba14  ; objc: _objc_storeStrong
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] softnessValueButton  types=@16@0:8  imp=0x6eb0c entry=0x6eb14
  0x6eb14: ldr      x0, [x0, #0x50]
  0x6eb18: ret      
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setSoftnessValueButton:  types=@16@0:8  imp=0x6eb14 entry=0x6eb1c
  0x6eb1c: mov      x1, x2
  0x6eb20: add      x0, x0, #0x50
  0x6eb24: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] componentStack  types=@16@0:8  imp=0x6eb20 entry=0x6eb28
  0x6eb28: pacibsp  
  0x6eb2c: stp      x29, x30, [sp, #-0x10]!
  0x6eb30: mov      x29, sp
  0x6eb34: add      x0, x0, #0x58
  0x6eb38: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6eb3c: ldp      x29, x30, [sp], #0x10
  0x6eb40: autibsp  
  0x6eb44: eor      x16, x30, x30, lsl #1
  0x6eb48: tbz      x16, #0x3e, #0x6eb50
  0x6eb4c: brk      #0xc471
  0x6eb50: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x6eb54: mov      x1, x2
  0x6eb58: add      x0, x0, #0x58
  0x6eb5c: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] setComponentStack:  types=@16@0:8  imp=0x6eb4c entry=0x6eb54
  0x6eb54: mov      x1, x2
  0x6eb58: add      x0, x0, #0x58
  0x6eb5c: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] nativeFontController  types=@16@0:8  imp=0x6eb58 entry=0x6eb60
  0x6eb60: pacibsp  
  0x6eb64: stp      x29, x30, [sp, #-0x10]!
  0x6eb68: mov      x29, sp
  0x6eb6c: add      x0, x0, #0x60
  0x6eb70: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6eb74: ldp      x29, x30, [sp], #0x10
  0x6eb78: autibsp  
  0x6eb7c: eor      x16, x30, x30, lsl #1
  0x6eb80: tbz      x16, #0x3e, #0x6eb88
  0x6eb84: brk      #0xc471
  0x6eb88: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x6eb8c: mov      x1, x2
  0x6eb90: add      x0, x0, #0x60
  0x6eb94: b        #0xaba24  ; objc: _objc_storeWeak
  0x6eb98: ldr      x0, [x0, #0x68]
  0x6eb9c: ret      
  0x6eba0: mov      x1, x2
  0x6eba4: add      x0, x0, #0x68
  0x6eba8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ebac: ldr      x0, [x0, #0x70]
  0x6ebb0: ret      
  0x6ebb4: mov      x1, x2
  0x6ebb8: add      x0, x0, #0x70
  0x6ebbc: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setNativeFontController:  types=@16@0:8  imp=0x6eb84 entry=0x6eb8c
  0x6eb8c: mov      x1, x2
  0x6eb90: add      x0, x0, #0x60
  0x6eb94: b        #0xaba24  ; objc: _objc_storeWeak
  0x6eb98: ldr      x0, [x0, #0x68]
  0x6eb9c: ret      
  0x6eba0: mov      x1, x2
  0x6eba4: add      x0, x0, #0x68
  0x6eba8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ebac: ldr      x0, [x0, #0x70]
  0x6ebb0: ret      
  0x6ebb4: mov      x1, x2
  0x6ebb8: add      x0, x0, #0x70
  0x6ebbc: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] modeContainer  types=@16@0:8  imp=0x6eb90 entry=0x6eb98
  0x6eb98: ldr      x0, [x0, #0x68]
  0x6eb9c: ret      
  0x6eba0: mov      x1, x2
  0x6eba4: add      x0, x0, #0x68
  0x6eba8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ebac: ldr      x0, [x0, #0x70]
  0x6ebb0: ret      
  0x6ebb4: mov      x1, x2
  0x6ebb8: add      x0, x0, #0x70
  0x6ebbc: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setModeContainer:  types=@16@0:8  imp=0x6eb98 entry=0x6eba0
  0x6eba0: mov      x1, x2
  0x6eba4: add      x0, x0, #0x68
  0x6eba8: b        #0xaba14  ; objc: _objc_storeStrong
  0x6ebac: ldr      x0, [x0, #0x70]
  0x6ebb0: ret      
  0x6ebb4: mov      x1, x2
  0x6ebb8: add      x0, x0, #0x70
  0x6ebbc: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] weightContainer  types=@16@0:8  imp=0x6eba4 entry=0x6ebac
  0x6ebac: ldr      x0, [x0, #0x70]
  0x6ebb0: ret      
  0x6ebb4: mov      x1, x2
  0x6ebb8: add      x0, x0, #0x70
  0x6ebbc: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setWeightContainer:  types=@16@0:8  imp=0x6ebac entry=0x6ebb4
  0x6ebb4: mov      x1, x2
  0x6ebb8: add      x0, x0, #0x70
  0x6ebbc: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x6ebb8 entry=0x6ebc0
  0x6ebc0: pacibsp  
  0x6ebc4: stp      x20, x19, [sp, #-0x20]!
  0x6ebc8: stp      x29, x30, [sp, #0x10]
  0x6ebcc: add      x29, sp, #0x10
  0x6ebd0: mov      x19, x0
  0x6ebd4: add      x0, x0, #0x70
  0x6ebd8: mov      x1, #0
  0x6ebdc: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ebe0: add      x0, x19, #0x68
  0x6ebe4: mov      x1, #0
  0x6ebe8: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ebec: add      x0, x19, #0x60
  0x6ebf0: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6ebf4: add      x0, x19, #0x58
  0x6ebf8: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6ebfc: add      x0, x19, #0x50
  0x6ec00: mov      x1, #0
  0x6ec04: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec08: add      x0, x19, #0x48
  0x6ec0c: mov      x1, #0
  0x6ec10: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec14: add      x0, x19, #0x40
  0x6ec18: mov      x1, #0
  0x6ec1c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec20: add      x0, x19, #0x38
  0x6ec24: mov      x1, #0
  0x6ec28: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec2c: add      x0, x19, #0x30
  0x6ec30: mov      x1, #0
  0x6ec34: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec38: add      x0, x19, #0x28
  0x6ec3c: mov      x1, #0
  0x6ec40: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec44: add      x0, x19, #0x20
  0x6ec48: mov      x1, #0
  0x6ec4c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec50: add      x0, x19, #0x18
  0x6ec54: mov      x1, #0
  0x6ec58: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6ec5c: add      x0, x19, #0x10
  0x6ec60: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6ec64: add      x0, x19, #8
  0x6ec68: ldp      x29, x30, [sp, #0x10]
  0x6ec6c: ldp      x20, x19, [sp], #0x20
  0x6ec70: autibsp  
  0x6ec74: eor      x16, x30, x30, lsl #1
  0x6ec78: tbz      x16, #0x3e, #0x6ec80
  0x6ec7c: brk      #0xc471
  0x6ec80: b        #0xab8b4  ; objc: _objc_destroyWeak
