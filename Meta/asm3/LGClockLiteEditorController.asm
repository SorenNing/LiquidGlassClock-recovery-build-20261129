// LGClockLiteEditorController : UIViewController  instanceSize=104
//   +0x08 B                                  _closing
//   +0x10 @"UIView"                          _timeView
//   +0x18 @"LGClockLiteState"                _state
//   +0x20 @"NSDictionary"                    _previousStyle
//   +0x28 @"NSNumber"                        _previousProgress
//   +0x30 @"UIButton"                        _box
//   +0x38 @"LGClockResizeHandle"             _handle
//   +0x40 @"LGButtonView"                    _cancelButton
//   +0x48 @"LGButtonView"                    _doneButton
//   +0x50 @"NSMapTable"                      _hiddenViews
//   +0x58 @"NSMapTable"                      _gestures
//   +0x60 d                                  _scrollTravel

// == [inst] hideView:  types=@16@0:8  imp=0x6f888 entry=0x6f890
  0x6f890: pacibsp  
  0x6f894: stp      x22, x21, [sp, #-0x30]!
  0x6f898: stp      x20, x19, [sp, #0x10]
  0x6f89c: stp      x29, x30, [sp, #0x20]
  0x6f8a0: add      x29, sp, #0x20
  0x6f8a4: mov      x20, x0
  0x6f8a8: mov      x0, x2
  0x6f8ac: bl       #0xab9a4  ; objc: _objc_retain
  0x6f8b0: mov      x19, x0
  0x6f8b4: cbz      x0, #0x6f958
  0x6f8b8: mov      x0, x20
  0x6f8bc: bl       #0xaf6c0  ; objc: hiddenViews
  0x6f8c0: mov      x29, x29
  0x6f8c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f8c8: mov      x21, x0
  0x6f8cc: mov      x2, x19
  0x6f8d0: bl       #0xb1800  ; objc: objectForKey:
  0x6f8d4: mov      x29, x29
  0x6f8d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f8dc: mov      x22, x0
  0x6f8e0: bl       #0xab994  ; objc: _objc_release
  0x6f8e4: mov      x0, x21
  0x6f8e8: bl       #0xab994  ; objc: _objc_release
  0x6f8ec: cbnz     x22, #0x6f94c
  0x6f8f0: mov      x0, x20
  0x6f8f4: bl       #0xaf6c0  ; objc: hiddenViews
  0x6f8f8: mov      x29, x29
  0x6f8fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f900: mov      x20, x0
  0x6f904: adrp     x8, #0xf8000
  0x6f908: ldr      x21, [x8, #0xd08]  ; classref NSNumber
  0x6f90c: mov      x0, x19
  0x6f910: bl       #0xb0240  ; objc: isHidden
  0x6f914: mov      x2, x0
  0x6f918: mov      x0, x21
  0x6f91c: bl       #0xb1680  ; objc: numberWithBool:
  0x6f920: mov      x29, x29
  0x6f924: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f928: mov      x21, x0
  0x6f92c: mov      x0, x20
  0x6f930: mov      x2, x21
  0x6f934: mov      x3, x19
  0x6f938: bl       #0xb56c0  ; objc: setObject:forKey:
  0x6f93c: mov      x0, x21
  0x6f940: bl       #0xab994  ; objc: _objc_release
  0x6f944: mov      x0, x20
  0x6f948: bl       #0xab994  ; objc: _objc_release
  0x6f94c: mov      x0, x19
  0x6f950: mov      w2, #1
  0x6f954: bl       #0xb4940  ; objc: setHidden:
  0x6f958: mov      x0, x19
  0x6f95c: ldp      x29, x30, [sp, #0x20]
  0x6f960: ldp      x20, x19, [sp, #0x10]
  0x6f964: ldp      x22, x21, [sp], #0x30
  0x6f968: autibsp  
  0x6f96c: eor      x16, x30, x30, lsl #1
  0x6f970: tbz      x16, #0x3e, #0x6f978
  0x6f974: brk      #0xc471
  0x6f978: b        #0xab994  ; objc: _objc_release

// == [inst] viewDidLoad  types=v16@0:8  imp=0x6f974 entry=0x6f97c
  0x6f97c: pacibsp  
  0x6f980: stp      d13, d12, [sp, #-0x90]!
  0x6f984: stp      d11, d10, [sp, #0x10]
  0x6f988: stp      d9, d8, [sp, #0x20]
  0x6f98c: stp      x28, x27, [sp, #0x30]
  0x6f990: stp      x26, x25, [sp, #0x40]
  0x6f994: stp      x24, x23, [sp, #0x50]
  0x6f998: stp      x22, x21, [sp, #0x60]
  0x6f99c: stp      x20, x19, [sp, #0x70]
  0x6f9a0: stp      x29, x30, [sp, #0x80]
  0x6f9a4: add      x29, sp, #0x80
  0x6f9a8: sub      sp, sp, #0x190
  0x6f9ac: adrp     x8, #0xdc000
  0x6f9b0: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x6f9b4: ldr      x8, [x8]
  0x6f9b8: stur     x8, [x29, #-0x90]
  0x6f9bc: adrp     x8, #0xf9000
  0x6f9c0: ldr      x8, [x8, #0x1f0]  ; classref LGClockLiteEditorController
  0x6f9c4: str      x0, [sp, #0x28]
  0x6f9c8: stp      x0, x8, [sp, #0xf0]
  0x6f9cc: adrp     x8, #0xf4000
  0x6f9d0: ldr      x1, [x8, #0xf88]  ; sel "viewDidLoad"
  0x6f9d4: add      x0, sp, #0xf0
  0x6f9d8: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x6f9dc: adrp     x8, #0xf8000
  0x6f9e0: ldr      x0, [x8, #0xd00]  ; classref UIColor
  0x6f9e4: bl       #0xad2e0  ; objc: clearColor
  0x6f9e8: mov      x29, x29
  0x6f9ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6f9f0: mov      x20, x0
  0x6f9f4: ldr      x0, [sp, #0x28]
  0x6f9f8: bl       #0xb9240  ; objc: view
  0x6f9fc: mov      x29, x29
  0x6fa00: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fa04: mov      x21, x0
  0x6fa08: mov      x2, x20
  0x6fa0c: bl       #0xb34e0  ; objc: setBackgroundColor:
  0x6fa10: mov      x0, x21
  0x6fa14: bl       #0xab994  ; objc: _objc_release
  0x6fa18: mov      x0, x20
  0x6fa1c: bl       #0xab994  ; objc: _objc_release
  0x6fa20: adrp     x19, #0xf8000
  0x6fa24: ldr      x0, [x19, #0xee0]  ; classref NSMapTable
  0x6fa28: bl       #0xb9340  ; objc: weakToStrongObjectsMapTable
  0x6fa2c: mov      x29, x29
  0x6fa30: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fa34: mov      x20, x0
  0x6fa38: ldr      x0, [sp, #0x28]
  0x6fa3c: mov      x2, x20
  0x6fa40: bl       #0xb4960  ; objc: setHiddenViews:
  0x6fa44: mov      x0, x20
  0x6fa48: bl       #0xab994  ; objc: _objc_release
  0x6fa4c: ldr      x0, [x19, #0xee0]
  0x6fa50: bl       #0xb9340  ; objc: weakToStrongObjectsMapTable
  0x6fa54: mov      x29, x29
  0x6fa58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fa5c: mov      x20, x0
  0x6fa60: ldr      x0, [sp, #0x28]
  0x6fa64: mov      x2, x20
  0x6fa68: bl       #0xb46e0  ; objc: setGestures:
  0x6fa6c: mov      x0, x20
  0x6fa70: bl       #0xab994  ; objc: _objc_release
  0x6fa74: adrp     x22, #0xfc000
  0x6fa78: ldr      x2, [x22, #0xe8]
  0x6fa7c: ldr      x0, [sp, #0x28]
  0x6fa80: bl       #0xb5de0  ; objc: setPreviousStyle:
  0x6fa84: adrp     x19, #0xfc000
  0x6fa88: ldr      x2, [x19, #0xe0]
  0x6fa8c: ldr      x0, [sp, #0x28]
  0x6fa90: bl       #0xb5dc0  ; objc: setPreviousProgress:
  0x6fa94: adrp     x8, #0xf9000
  0x6fa98: ldr      x0, [x8, #0x20]  ; classref LGClockLiteState
  0x6fa9c: bl       #0xab974  ; objc: _objc_opt_new
  0x6faa0: mov      x20, x0
  0x6faa4: ldr      x0, [sp, #0x28]
  0x6faa8: mov      x2, x20
  0x6faac: bl       #0xb6860  ; objc: setState:
  0x6fab0: mov      x0, x20
  0x6fab4: bl       #0xab994  ; objc: _objc_release
  0x6fab8: ldr      x0, [sp, #0x28]
  0x6fabc: bl       #0xb7b00  ; objc: state
  0x6fac0: mov      x29, x29
  0x6fac4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fac8: mov      x20, x0
  0x6facc: mov      w2, #1
  0x6fad0: bl       #0xb54e0  ; objc: setModern:
  0x6fad4: mov      x0, x20
  0x6fad8: bl       #0xab994  ; objc: _objc_release
  0x6fadc: ldr      x0, [sp, #0x28]
  0x6fae0: bl       #0xb7b00  ; objc: state
  0x6fae4: mov      x29, x29
  0x6fae8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6faec: mov      x20, x0
  0x6faf0: ldr      x2, [sp, #0x28]
  0x6faf4: bl       #0xb3c60  ; objc: setController:
  0x6faf8: mov      x0, x20
  0x6fafc: bl       #0xab994  ; objc: _objc_release
  0x6fb00: ldr      x0, [x19, #0xe0]
  0x6fb04: cbz      x0, #0x6fb14
  0x6fb08: bl       #0xae620  ; objc: doubleValue
  0x6fb0c: fmov     d8, d0
  0x6fb10: b        #0x6fb18
  0x6fb14: fmov     d8, #1.00000000
  0x6fb18: ldr      x0, [sp, #0x28]
  0x6fb1c: bl       #0xb7b00  ; objc: state
  0x6fb20: mov      x29, x29
  0x6fb24: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fb28: mov      x20, x0
  0x6fb2c: fmov     d0, d8
  0x6fb30: bl       #0xb5e60  ; objc: setProgress:
  0x6fb34: mov      x0, x20
  0x6fb38: bl       #0xab994  ; objc: _objc_release
  0x6fb3c: ldr      x21, [x22, #0xe8]
  0x6fb40: cbz      x21, #0x6fb6c
  0x6fb44: adrp     x2, #0xe3000
  0x6fb48: add      x2, x2, #0xe48  ; CFSTR "weight"
  0x6fb4c: mov      x0, x21
  0x6fb50: bl       #0xb1820  ; objc: objectForKeyedSubscript:
  0x6fb54: mov      x29, x29
  0x6fb58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fb5c: mov      x20, x0
  0x6fb60: bl       #0xae620  ; objc: doubleValue
  0x6fb64: fmov     d8, d0
  0x6fb68: b        #0x6fb74
  0x6fb6c: adrp     x8, #0xc6000
  0x6fb70: ldr      d8, [x8, #0x478]  ; classref ___objc_personality_v0
  0x6fb74: cmp      x21, #0
  0x6fb78: cset     w19, eq
  0x6fb7c: ldr      x0, [sp, #0x28]
  0x6fb80: bl       #0xb7b00  ; objc: state
  0x6fb84: mov      x29, x29
  0x6fb88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fb8c: mov      x21, x0
  0x6fb90: fmov     d0, d8
  0x6fb94: bl       #0xb72c0  ; objc: setWeight:
  0x6fb98: mov      x0, x21
  0x6fb9c: bl       #0xab994  ; objc: _objc_release
  0x6fba0: tbnz     w19, #0, #0x6fbac
  0x6fba4: mov      x0, x20
  0x6fba8: bl       #0xab994  ; objc: _objc_release
  0x6fbac: ldr      x21, [x22, #0xe8]
  0x6fbb0: cbz      x21, #0x6fbdc
  0x6fbb4: adrp     x2, #0xe3000
  0x6fbb8: add      x2, x2, #0xe68  ; CFSTR "softness"
  0x6fbbc: mov      x0, x21
  0x6fbc0: bl       #0xb1820  ; objc: objectForKeyedSubscript:
  0x6fbc4: mov      x29, x29
  0x6fbc8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fbcc: mov      x20, x0
  0x6fbd0: bl       #0xae620  ; objc: doubleValue
  0x6fbd4: fmov     d8, d0
  0x6fbd8: b        #0x6fbe4
  0x6fbdc: mov      x8, #0x404e000000000000
  0x6fbe0: fmov     d8, x8
  0x6fbe4: cmp      x21, #0
  0x6fbe8: cset     w19, eq
  0x6fbec: ldr      x0, [sp, #0x28]
  0x6fbf0: bl       #0xb7b00  ; objc: state
  0x6fbf4: mov      x29, x29
  0x6fbf8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fbfc: mov      x21, x0
  0x6fc00: fmov     d0, d8
  0x6fc04: bl       #0xb6620  ; objc: setSoftness:
  0x6fc08: mov      x0, x21
  0x6fc0c: bl       #0xab994  ; objc: _objc_release
  0x6fc10: tbnz     w19, #0, #0x6fc1c
  0x6fc14: mov      x0, x20
  0x6fc18: bl       #0xab994  ; objc: _objc_release
  0x6fc1c: ldr      x0, [sp, #0x28]
  0x6fc20: bl       #0xb7b00  ; objc: state
  0x6fc24: mov      x29, x29
  0x6fc28: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fc2c: adrp     x9, #0xfc000
  0x6fc30: ldr      x8, [x9, #0xf0]
  0x6fc34: str      x0, [x9, #0xf0]
  0x6fc38: mov      x0, x8
  0x6fc3c: bl       #0xab994  ; objc: _objc_release
  0x6fc40: adrp     x0, #0xfc000
  0x6fc44: add      x0, x0, #0xf8
  0x6fc48: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6fc4c: mov      x20, x0
  0x6fc50: bl       #0xb1520  ; objc: notificationListScrollView
  0x6fc54: mov      x29, x29
  0x6fc58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fc5c: str      x0, [sp]
  0x6fc60: mov      x0, x20
  0x6fc64: bl       #0xab994  ; objc: _objc_release
  0x6fc68: ldr      x0, [sp]
  0x6fc6c: bl       #0xacf00  ; objc: bounds
  0x6fc70: fmov     d8, d1
  0x6fc74: ldr      x0, [sp]
  0x6fc78: bl       #0xad900  ; objc: contentInset
  0x6fc7c: fadd     d0, d8, d0
  0x6fc80: ldr      x0, [sp, #0x28]
  0x6fc84: bl       #0xb6340  ; objc: setScrollTravel:
  0x6fc88: ldr      x0, [sp]
  0x6fc8c: bl       #0xacf00  ; objc: bounds
  0x6fc90: fmov     d8, d0
  0x6fc94: ldr      x0, [sp]
  0x6fc98: bl       #0xad900  ; objc: contentInset
  0x6fc9c: fneg     d1, d0
  0x6fca0: ldr      x0, [sp]
  0x6fca4: fmov     d0, d8
  0x6fca8: mov      w2, #0
  0x6fcac: bl       #0xb3ac0  ; objc: setContentOffset:animated:
  0x6fcb0: adrp     x0, #0xfc000
  0x6fcb4: add      x0, x0, #0xf8
  0x6fcb8: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6fcbc: mov      x20, x0
  0x6fcc0: bl       #0xb9280  ; objc: viewIfLoaded
  0x6fcc4: mov      x29, x29
  0x6fcc8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fccc: mov      x21, x0
  0x6fcd0: ldr      x0, [sp, #0x28]
  0x6fcd4: mov      x2, x21
  0x6fcd8: bl       #0xaf740  ; objc: hideView:
  0x6fcdc: mov      x0, x21
  0x6fce0: bl       #0xab994  ; objc: _objc_release
  0x6fce4: mov      x0, x20
  0x6fce8: bl       #0xab994  ; objc: _objc_release
  0x6fcec: adrp     x8, #0xf8000
  0x6fcf0: ldr      x21, [x8, #0xd40]  ; classref NSMutableArray
  0x6fcf4: ldr      x0, [sp, #0x28]
  0x6fcf8: bl       #0xb8620  ; objc: timeView
  0x6fcfc: mov      x29, x29
  0x6fd00: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fd04: mov      x20, x0
  0x6fd08: bl       #0xb9660  ; objc: window
  0x6fd0c: mov      x29, x29
  0x6fd10: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fd14: mov      x22, x0
  0x6fd18: mov      x0, x21
  0x6fd1c: mov      x2, x22
  0x6fd20: bl       #0xac880  ; objc: arrayWithObject:
  0x6fd24: mov      x29, x29
  0x6fd28: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fd2c: str      x0, [sp, #0x18]
  0x6fd30: mov      x0, x22
  0x6fd34: bl       #0xab994  ; objc: _objc_release
  0x6fd38: mov      x0, x20
  0x6fd3c: bl       #0xab994  ; objc: _objc_release
  0x6fd40: ldr      x0, [sp, #0x18]
  0x6fd44: bl       #0xadd80  ; objc: count
  0x6fd48: adrp     x21, #0xf8000
  0x6fd4c: cbz      x0, #0x6ff3c
  0x6fd50: mov      w8, #0x4b0
  0x6fd54: adrp     x25, #0xf8000
  0x6fd58: adrp     x22, #0xf9000
  0x6fd5c: cbz      x8, #0x6ff3c
  0x6fd60: str      x8, [sp, #8]
  0x6fd64: ldr      x0, [sp, #0x18]  ; classref LGClockFontPanel
  0x6fd68: bl       #0xb05a0  ; objc: lastObject
  0x6fd6c: mov      x29, x29
  0x6fd70: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fd74: str      x0, [sp, #0x20]
  0x6fd78: ldr      x0, [sp, #0x18]
  0x6fd7c: bl       #0xb2840  ; objc: removeLastObject
  0x6fd80: ldr      x0, [sp, #0x20]
  0x6fd84: bl       #0xab954  ; objc: _objc_opt_class
  0x6fd88: bl       #0xab394  ; objc: _NSStringFromClass
  0x6fd8c: mov      x29, x29
  0x6fd90: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fd94: str      x0, [sp, #0x10]
  0x6fd98: ldr      x0, [sp, #0x10]
  0x6fd9c: adrp     x2, #0xe4000
  0x6fda0: add      x2, x2, #0x208  ; CFSTR "SBUICallToActionLabel"
  0x6fda4: bl       #0xb01e0  ; objc: isEqualToString:
  0x6fda8: tbnz     w0, #0, #0x6fdc0
  0x6fdac: ldr      x0, [sp, #0x10]
  0x6fdb0: adrp     x2, #0xe4000
  0x6fdb4: add      x2, x2, #0x228  ; CFSTR "CSQuickActionsView"
  0x6fdb8: bl       #0xb01e0  ; objc: isEqualToString:
  0x6fdbc: cbz      w0, #0x6fdc8
  0x6fdc0: ldp      x2, x0, [sp, #0x20]
  0x6fdc4: bl       #0xaf740  ; objc: hideView:
  0x6fdc8: movi     v0.2d, #0000000000000000
  0x6fdcc: stp      q0, q0, [sp, #0xd0]
  0x6fdd0: stp      q0, q0, [sp, #0xb0]
  0x6fdd4: ldr      x0, [sp, #0x20]
  0x6fdd8: bl       #0xaf0e0  ; objc: gestureRecognizers
  0x6fddc: mov      x29, x29
  0x6fde0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fde4: mov      x26, x0
  0x6fde8: add      x2, sp, #0xb0
  0x6fdec: add      x3, sp, #0x100
  0x6fdf0: mov      w4, #0x10
  0x6fdf4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x6fdf8: mov      x27, x0
  0x6fdfc: cbz      x0, #0x6fee8
  0x6fe00: ldr      x8, [sp, #0xc0]
  0x6fe04: ldr      x24, [x8]
  0x6fe08: mov      x19, #0
  0x6fe0c: ldr      x8, [sp, #0xc0]
  0x6fe10: ldr      x8, [x8]
  0x6fe14: cmp      x8, x24
  0x6fe18: b.eq     #0x6fe24
  0x6fe1c: mov      x0, x26
  0x6fe20: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x6fe24: ldr      x8, [sp, #0xb8]
  0x6fe28: ldr      x28, [x8, x19, lsl #3]
  0x6fe2c: ldr      x0, [x21, #0xfe8]
  0x6fe30: bl       #0xab954  ; objc: _objc_opt_class
  0x6fe34: mov      x1, x0
  0x6fe38: mov      x0, x28
  0x6fe3c: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x6fe40: tbnz     w0, #0, #0x6fe5c
  0x6fe44: ldr      x0, [x22, #0x28]
  0x6fe48: bl       #0xab954  ; objc: _objc_opt_class
  0x6fe4c: mov      x1, x0
  0x6fe50: mov      x0, x28
  0x6fe54: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x6fe58: tbz      w0, #0, #0x6fec0
  0x6fe5c: ldr      x0, [sp, #0x28]
  0x6fe60: bl       #0xaf160  ; objc: gestures
  0x6fe64: mov      x29, x29
  0x6fe68: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fe6c: mov      x20, x0
  0x6fe70: ldr      x23, [x25, #0xd08]
  0x6fe74: mov      x0, x28
  0x6fe78: bl       #0xb0100  ; objc: isEnabled
  0x6fe7c: mov      x2, x0
  0x6fe80: mov      x0, x23
  0x6fe84: bl       #0xb1680  ; objc: numberWithBool:
  0x6fe88: mov      x29, x29
  0x6fe8c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6fe90: mov      x23, x0
  0x6fe94: mov      x0, x20
  0x6fe98: mov      x2, x23
  0x6fe9c: mov      x3, x28
  0x6fea0: bl       #0xb56c0  ; objc: setObject:forKey:
  0x6fea4: mov      x0, x23
  0x6fea8: bl       #0xab994  ; objc: _objc_release
  0x6feac: mov      x0, x20
  0x6feb0: bl       #0xab994  ; objc: _objc_release
  0x6feb4: mov      x0, x28
  0x6feb8: mov      w2, #0
  0x6febc: bl       #0xb4240  ; objc: setEnabled:
  0x6fec0: add      x19, x19, #1
  0x6fec4: cmp      x27, x19
  0x6fec8: b.ne     #0x6fe0c
  0x6fecc: add      x2, sp, #0xb0
  0x6fed0: add      x3, sp, #0x100
  0x6fed4: mov      x0, x26
  0x6fed8: mov      w4, #0x10
  0x6fedc: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x6fee0: mov      x27, x0
  0x6fee4: cbnz     x0, #0x6fe08
  0x6fee8: mov      x0, x26
  0x6feec: bl       #0xab994  ; objc: _objc_release
  0x6fef0: ldr      x0, [sp, #0x20]
  0x6fef4: bl       #0xb8020  ; objc: subviews
  0x6fef8: mov      x29, x29
  0x6fefc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ff00: mov      x20, x0
  0x6ff04: ldr      x0, [sp, #0x18]
  0x6ff08: mov      x2, x20
  0x6ff0c: bl       #0xac1e0  ; objc: addObjectsFromArray:
  0x6ff10: mov      x0, x20
  0x6ff14: bl       #0xab994  ; objc: _objc_release
  0x6ff18: ldr      x0, [sp, #0x10]
  0x6ff1c: bl       #0xab994  ; objc: _objc_release
  0x6ff20: ldr      x0, [sp, #0x20]
  0x6ff24: bl       #0xab994  ; objc: _objc_release
  0x6ff28: ldr      x0, [sp, #0x18]
  0x6ff2c: bl       #0xadd80  ; objc: count
  0x6ff30: ldr      x8, [sp, #8]
  0x6ff34: sub      x8, x8, #1
  0x6ff38: cbnz     x0, #0x6fd5c
  0x6ff3c: adrp     x8, #0xf8000
  0x6ff40: ldr      x0, [x8, #0xea0]  ; classref UIButton
  0x6ff44: mov      x2, #0
  0x6ff48: bl       #0xad020  ; objc: buttonWithType:
  0x6ff4c: mov      x29, x29
  0x6ff50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ff54: mov      x20, x0
  0x6ff58: ldr      x0, [sp, #0x28]
  0x6ff5c: mov      x2, x20
  0x6ff60: bl       #0xb36e0  ; objc: setBox:
  0x6ff64: mov      x0, x20
  0x6ff68: bl       #0xab994  ; objc: _objc_release
  0x6ff6c: ldr      x0, [sp, #0x28]
  0x6ff70: bl       #0xacf20  ; objc: box
  0x6ff74: mov      x29, x29
  0x6ff78: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ff7c: mov      x20, x0
  0x6ff80: bl       #0xb0680  ; objc: layer
  0x6ff84: mov      x29, x29
  0x6ff88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ff8c: mov      x22, x0
  0x6ff90: adrp     x8, #0xc6000
  0x6ff94: ldr      d0, [x8, #0x4c0]  ; classref ___objc_personality_v0
  0x6ff98: bl       #0xb3ca0  ; objc: setCornerRadius:
  0x6ff9c: mov      x0, x22
  0x6ffa0: bl       #0xab994  ; objc: _objc_release
  0x6ffa4: mov      x0, x20
  0x6ffa8: bl       #0xab994  ; objc: _objc_release
  0x6ffac: ldr      x0, [sp, #0x28]
  0x6ffb0: bl       #0xacf20  ; objc: box
  0x6ffb4: mov      x29, x29
  0x6ffb8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ffbc: mov      x20, x0
  0x6ffc0: bl       #0xb0680  ; objc: layer
  0x6ffc4: mov      x29, x29
  0x6ffc8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ffcc: mov      x22, x0
  0x6ffd0: adrp     x8, #0xdc000
  0x6ffd4: ldr      x8, [x8, #0x890]  ; classref _kCACornerCurveContinuous
  0x6ffd8: ldr      x2, [x8]
  0x6ffdc: bl       #0xb3c80  ; objc: setCornerCurve:
  0x6ffe0: mov      x0, x22
  0x6ffe4: bl       #0xab994  ; objc: _objc_release
  0x6ffe8: mov      x0, x20
  0x6ffec: bl       #0xab994  ; objc: _objc_release
  0x6fff0: ldr      x0, [sp, #0x28]
  0x6fff4: bl       #0xacf20  ; objc: box
  0x6fff8: mov      x29, x29
  0x6fffc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70000: mov      x20, x0
  0x70004: bl       #0xb0680  ; objc: layer
  0x70008: mov      x29, x29
  0x7000c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70010: mov      x22, x0
  0x70014: fmov     d0, #1.00000000
  0x70018: bl       #0xb36a0  ; objc: setBorderWidth:
  0x7001c: mov      x0, x22
  0x70020: bl       #0xab994  ; objc: _objc_release
  0x70024: mov      x0, x20
  0x70028: bl       #0xab994  ; objc: _objc_release
  0x7002c: adrp     x8, #0xf8000
  0x70030: ldr      x0, [x8, #0xd00]  ; classref UIColor
  0x70034: adrp     x8, #0xc5000
  0x70038: ldr      d1, [x8, #0xa30]
  0x7003c: fmov     d0, #1.00000000
  0x70040: bl       #0xad560  ; objc: colorWithWhite:alpha:
  0x70044: mov      x29, x29
  0x70048: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7004c: mov      x22, x0
  0x70050: bl       #0xab9b4  ; objc: _objc_retainAutorelease
  0x70054: mov      x0, x22
  0x70058: bl       #0xabc20  ; objc: CGColor
  0x7005c: mov      x23, x0
  0x70060: ldr      x0, [sp, #0x28]
  0x70064: bl       #0xacf20  ; objc: box
  0x70068: mov      x29, x29
  0x7006c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70070: mov      x20, x0
  0x70074: bl       #0xb0680  ; objc: layer
  0x70078: mov      x29, x29
  0x7007c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70080: mov      x24, x0
  0x70084: mov      x2, x23
  0x70088: bl       #0xb3680  ; objc: setBorderColor:
  0x7008c: mov      x0, x24
  0x70090: bl       #0xab994  ; objc: _objc_release
  0x70094: mov      x0, x20
  0x70098: bl       #0xab994  ; objc: _objc_release
  0x7009c: mov      x0, x22
  0x700a0: bl       #0xab994  ; objc: _objc_release
  0x700a4: adrp     x8, #0xf8000
  0x700a8: ldr      x0, [x8, #0xd00]  ; classref UIColor
  0x700ac: adrp     x8, #0xc6000
  0x700b0: ldr      d1, [x8, #0x4d8]
  0x700b4: fmov     d0, #1.00000000
  0x700b8: bl       #0xad560  ; objc: colorWithWhite:alpha:
  0x700bc: mov      x29, x29
  0x700c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x700c4: mov      x20, x0
  0x700c8: ldr      x0, [sp, #0x28]
  0x700cc: bl       #0xacf20  ; objc: box
  0x700d0: mov      x29, x29
  0x700d4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x700d8: mov      x22, x0
  0x700dc: mov      x2, x20
  0x700e0: bl       #0xb34e0  ; objc: setBackgroundColor:
  0x700e4: mov      x0, x22
  0x700e8: bl       #0xab994  ; objc: _objc_release
  0x700ec: mov      x0, x20
  0x700f0: bl       #0xab994  ; objc: _objc_release
  0x700f4: ldr      x0, [sp, #0x28]
  0x700f8: bl       #0xacf20  ; objc: box
  0x700fc: mov      x29, x29
  0x70100: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70104: mov      x20, x0
  0x70108: adrp     x2, #0xe4000
  0x7010c: add      x2, x2, #0x248  ; CFSTR "Clock font and appearance"
  0x70110: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x70114: mov      x0, x20
  0x70118: bl       #0xab994  ; objc: _objc_release
  0x7011c: ldr      x0, [sp, #0x28]
  0x70120: bl       #0xacf20  ; objc: box
  0x70124: mov      x29, x29
  0x70128: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7012c: mov      x20, x0
  0x70130: adrp     x8, #0xf5000
  0x70134: ldr      x3, [x8, #0x180]  ; sel "showFontPanel"
  0x70138: ldr      x2, [sp, #0x28]
  0x7013c: mov      w4, #0x40
  0x70140: bl       #0xac2c0  ; objc: addTarget:action:forControlEvents:
  0x70144: mov      x0, x20
  0x70148: bl       #0xab994  ; objc: _objc_release
  0x7014c: ldr      x0, [sp, #0x28]
  0x70150: bl       #0xb9240  ; objc: view
  0x70154: mov      x29, x29
  0x70158: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7015c: mov      x20, x0
  0x70160: ldr      x0, [sp, #0x28]
  0x70164: bl       #0xacf20  ; objc: box
  0x70168: mov      x29, x29
  0x7016c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70170: mov      x22, x0
  0x70174: mov      x0, x20
  0x70178: mov      x2, x22
  0x7017c: bl       #0xac280  ; objc: addSubview:
  0x70180: mov      x0, x22
  0x70184: bl       #0xab994  ; objc: _objc_release
  0x70188: mov      x0, x20
  0x7018c: bl       #0xab994  ; objc: _objc_release
  0x70190: adrp     x8, #0xf9000
  0x70194: ldr      x0, [x8, #0x30]  ; classref LGClockResizeHandle
  0x70198: bl       #0xab834  ; objc: _objc_alloc
  0x7019c: mov      x8, #0x4048000000000000
  0x701a0: fmov     d2, x8
  0x701a4: movi     d0, #0000000000000000
  0x701a8: movi     d1, #0000000000000000
  0x701ac: fmov     d3, d2
  0x701b0: bl       #0xafb40  ; objc: initWithFrame:
  0x701b4: mov      x20, x0
  0x701b8: ldr      x0, [sp, #0x28]
  0x701bc: mov      x2, x20
  0x701c0: bl       #0xb4800  ; objc: setHandle:
  0x701c4: mov      x0, x20
  0x701c8: bl       #0xab994  ; objc: _objc_release
  0x701cc: ldr      x0, [sp, #0x28]
  0x701d0: bl       #0xaf420  ; objc: handle
  0x701d4: mov      x29, x29
  0x701d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x701dc: mov      x22, x0
  0x701e0: ldr      x0, [x21, #0xfe8]
  0x701e4: bl       #0xab834  ; objc: _objc_alloc
  0x701e8: adrp     x8, #0xf5000
  0x701ec: ldr      x3, [x8, #0x188]  ; sel "resize:"
  0x701f0: ldr      x2, [sp, #0x28]
  0x701f4: bl       #0xafd00  ; objc: initWithTarget:action:
  0x701f8: mov      x20, x0
  0x701fc: mov      x0, x22
  0x70200: mov      x2, x20
  0x70204: bl       #0xac1a0  ; objc: addGestureRecognizer:
  0x70208: mov      x0, x20
  0x7020c: bl       #0xab994  ; objc: _objc_release
  0x70210: mov      x0, x22
  0x70214: bl       #0xab994  ; objc: _objc_release
  0x70218: add      x0, sp, #0xa8
  0x7021c: ldr      x1, [sp, #0x28]
  0x70220: bl       #0xab914  ; objc: _objc_initWeak
  0x70224: add      x21, sp, #0x80
  0x70228: adrp     x16, #0xdc000
  0x7022c: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x70230: mov      x17, x21
  0x70234: movk     x17, #0x6ae1, lsl #48
  0x70238: pacda    x16, x17
  0x7023c: str      x16, [sp, #0x80]
  0x70240: adrp     x8, #0xc5000
  0x70244: ldr      d12, [x8, #0x8f0]
  0x70248: str      d12, [sp, #0x88]
  0x7024c: add      x8, x21, #0x10
  0x70250: adrp     x16, #0x70000
  0x70254: add      x16, x16, #0x6f8
  0x70258: pacia    x16, x8
  0x7025c: adrp     x8, #0xdd000
  0x70260: add      x8, x8, #0xc48
  0x70264: stp      x16, x8, [sp, #0x90]
  0x70268: add      x0, x21, #0x20
  0x7026c: add      x1, sp, #0xa8
  0x70270: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x70274: ldr      x0, [sp, #0x28]
  0x70278: bl       #0xaf420  ; objc: handle
  0x7027c: mov      x29, x29
  0x70280: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70284: mov      x20, x0
  0x70288: add      x2, sp, #0x80
  0x7028c: bl       #0xb3240  ; objc: setAdjust:
  0x70290: mov      x0, x20
  0x70294: bl       #0xab994  ; objc: _objc_release
  0x70298: ldr      x0, [sp, #0x28]
  0x7029c: bl       #0xb9240  ; objc: view
  0x702a0: mov      x29, x29
  0x702a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x702a8: mov      x20, x0
  0x702ac: ldr      x0, [sp, #0x28]
  0x702b0: bl       #0xaf420  ; objc: handle
  0x702b4: mov      x29, x29
  0x702b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x702bc: mov      x22, x0
  0x702c0: mov      x0, x20
  0x702c4: mov      x2, x22
  0x702c8: bl       #0xac280  ; objc: addSubview:
  0x702cc: mov      x0, x22
  0x702d0: bl       #0xab994  ; objc: _objc_release
  0x702d4: mov      x0, x20
  0x702d8: bl       #0xab994  ; objc: _objc_release
  0x702dc: adrp     x19, #0xf8000
  0x702e0: ldr      x0, [x19, #0xeb8]  ; sel "H�"
  0x702e4: bl       #0xab834  ; objc: _objc_alloc
  0x702e8: adrp     x8, #0xdc000
  0x702ec: ldr      x8, [x8, #0x918]  ; classref _CGRectZero
  0x702f0: ldp      d8, d9, [x8]
  0x702f4: ldp      d10, d11, [x8, #0x10]
  0x702f8: adrp     x2, #0xe4000
  0x702fc: add      x2, x2, #0x88  ; CFSTR "Cancel"
  0x70300: fmov     d4, #8.00000000
  0x70304: fmov     d0, d8
  0x70308: fmov     d1, d9
  0x7030c: fmov     d2, d10
  0x70310: fmov     d3, d11
  0x70314: bl       #0xafbe0  ; objc: initWithFrame:title:blurRadius:
  0x70318: mov      x20, x0
  0x7031c: ldr      x0, [sp, #0x28]
  0x70320: mov      x2, x20
  0x70324: bl       #0xb3760  ; objc: setCancelButton:
  0x70328: mov      x0, x20
  0x7032c: bl       #0xab994  ; objc: _objc_release
  0x70330: ldr      x0, [x19, #0xeb8]
  0x70334: bl       #0xab834  ; objc: _objc_alloc
  0x70338: adrp     x2, #0xe4000
  0x7033c: add      x2, x2, #0x268  ; CFSTR "Done"
  0x70340: fmov     d4, #8.00000000
  0x70344: fmov     d0, d8
  0x70348: fmov     d1, d9
  0x7034c: fmov     d2, d10
  0x70350: fmov     d3, d11
  0x70354: bl       #0xafbe0  ; objc: initWithFrame:title:blurRadius:
  0x70358: mov      x20, x0
  0x7035c: ldr      x0, [sp, #0x28]
  0x70360: mov      x2, x20
  0x70364: bl       #0xb4100  ; objc: setDoneButton:
  0x70368: mov      x0, x20
  0x7036c: bl       #0xab994  ; objc: _objc_release
  0x70370: adrp     x19, #0xf8000
  0x70374: ldr      x0, [x19, #0xda8]  ; classref UIFont
  0x70378: adrp     x8, #0xdc000
  0x7037c: ldr      x8, [x8, #0x848]  ; classref _UIFontWeightRegular
  0x70380: ldr      d1, [x8]
  0x70384: fmov     d0, #17.00000000
  0x70388: bl       #0xb8180  ; objc: systemFontOfSize:weight:
  0x7038c: mov      x29, x29
  0x70390: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70394: mov      x22, x0
  0x70398: ldr      x0, [sp, #0x28]
  0x7039c: bl       #0xad0e0  ; objc: cancelButton
  0x703a0: mov      x29, x29
  0x703a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x703a8: mov      x20, x0
  0x703ac: bl       #0xb86e0  ; objc: titleLabel
  0x703b0: mov      x29, x29
  0x703b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x703b8: mov      x23, x0
  0x703bc: mov      x2, x22
  0x703c0: bl       #0xb4520  ; objc: setFont:
  0x703c4: mov      x0, x23
  0x703c8: bl       #0xab994  ; objc: _objc_release
  0x703cc: mov      x0, x20
  0x703d0: bl       #0xab994  ; objc: _objc_release
  0x703d4: mov      x0, x22
  0x703d8: bl       #0xab994  ; objc: _objc_release
  0x703dc: ldr      x0, [x19, #0xda8]
  0x703e0: adrp     x8, #0xdc000
  0x703e4: ldr      x8, [x8, #0x850]  ; classref _UIFontWeightSemibold
  0x703e8: ldr      d1, [x8]
  0x703ec: fmov     d0, #17.00000000
  0x703f0: bl       #0xb8180  ; objc: systemFontOfSize:weight:
  0x703f4: mov      x29, x29
  0x703f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x703fc: mov      x22, x0
  0x70400: ldr      x0, [sp, #0x28]
  0x70404: bl       #0xae600  ; objc: doneButton
  0x70408: mov      x29, x29
  0x7040c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70410: mov      x20, x0
  0x70414: bl       #0xb86e0  ; objc: titleLabel
  0x70418: mov      x29, x29
  0x7041c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70420: mov      x23, x0
  0x70424: mov      x2, x22
  0x70428: bl       #0xb4520  ; objc: setFont:
  0x7042c: mov      x0, x23
  0x70430: bl       #0xab994  ; objc: _objc_release
  0x70434: mov      x0, x20
  0x70438: bl       #0xab994  ; objc: _objc_release
  0x7043c: mov      x0, x22
  0x70440: bl       #0xab994  ; objc: _objc_release
  0x70444: add      x23, sp, #0x58
  0x70448: adrp     x16, #0xdc000
  0x7044c: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x70450: mov      x17, x23
  0x70454: movk     x17, #0x6ae1, lsl #48
  0x70458: pacda    x16, x17
  0x7045c: str      x16, [sp, #0x58]
  0x70460: str      d12, [sp, #0x60]
  0x70464: add      x8, x23, #0x10
  0x70468: adrp     x16, #0x70000
  0x7046c: add      x16, x16, #0x7b8
  0x70470: pacia    x16, x8
  0x70474: adrp     x19, #0xdd000
  0x70478: add      x19, x19, #0x80
  0x7047c: stp      x16, x19, [sp, #0x68]
  0x70480: add      x0, x23, #0x20
  0x70484: add      x1, sp, #0xa8
  0x70488: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x7048c: ldr      x0, [sp, #0x28]
  0x70490: bl       #0xad0e0  ; objc: cancelButton
  0x70494: mov      x29, x29
  0x70498: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7049c: mov      x20, x0
  0x704a0: add      x2, sp, #0x58
  0x704a4: bl       #0xb31c0  ; objc: setActionHandler:
  0x704a8: mov      x0, x20
  0x704ac: bl       #0xab994  ; objc: _objc_release
  0x704b0: add      x24, sp, #0x30
  0x704b4: adrp     x16, #0xdc000
  0x704b8: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x704bc: mov      x17, x24
  0x704c0: movk     x17, #0x6ae1, lsl #48
  0x704c4: pacda    x16, x17
  0x704c8: str      x16, [sp, #0x30]
  0x704cc: str      d12, [sp, #0x38]
  0x704d0: add      x8, x24, #0x10
  0x704d4: adrp     x16, #0x70000
  0x704d8: add      x16, x16, #0x7f8
  0x704dc: pacia    x16, x8
  0x704e0: stp      x16, x19, [sp, #0x40]
  0x704e4: add      x0, x24, #0x20
  0x704e8: add      x1, sp, #0xa8
  0x704ec: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x704f0: ldr      x0, [sp, #0x28]
  0x704f4: bl       #0xae600  ; objc: doneButton
  0x704f8: mov      x29, x29
  0x704fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70500: mov      x20, x0
  0x70504: add      x2, sp, #0x30
  0x70508: bl       #0xb31c0  ; objc: setActionHandler:
  0x7050c: mov      x0, x20
  0x70510: bl       #0xab994  ; objc: _objc_release
  0x70514: ldr      x0, [sp, #0x28]
  0x70518: bl       #0xad0e0  ; objc: cancelButton
  0x7051c: mov      x29, x29
  0x70520: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70524: mov      x20, x0
  0x70528: adrp     x2, #0xe4000
  0x7052c: add      x2, x2, #0x288  ; CFSTR "Cancel clock changes"
  0x70530: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x70534: mov      x0, x20
  0x70538: bl       #0xab994  ; objc: _objc_release
  0x7053c: ldr      x0, [sp, #0x28]
  0x70540: bl       #0xae600  ; objc: doneButton
  0x70544: mov      x29, x29
  0x70548: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7054c: mov      x20, x0
  0x70550: adrp     x2, #0xe4000
  0x70554: add      x2, x2, #0x2a8  ; CFSTR "Save clock changes"
  0x70558: bl       #0xb3160  ; objc: setAccessibilityLabel:
  0x7055c: mov      x0, x20
  0x70560: bl       #0xab994  ; objc: _objc_release
  0x70564: ldr      x0, [sp, #0x28]
  0x70568: bl       #0xb9240  ; objc: view
  0x7056c: mov      x29, x29
  0x70570: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70574: mov      x20, x0
  0x70578: ldr      x0, [sp, #0x28]
  0x7057c: bl       #0xad0e0  ; objc: cancelButton
  0x70580: mov      x29, x29
  0x70584: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70588: mov      x22, x0
  0x7058c: mov      x0, x20
  0x70590: mov      x2, x22
  0x70594: bl       #0xac280  ; objc: addSubview:
  0x70598: mov      x0, x22
  0x7059c: bl       #0xab994  ; objc: _objc_release
  0x705a0: mov      x0, x20
  0x705a4: bl       #0xab994  ; objc: _objc_release
  0x705a8: ldr      x0, [sp, #0x28]
  0x705ac: bl       #0xb9240  ; objc: view
  0x705b0: mov      x29, x29
  0x705b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x705b8: mov      x20, x0
  0x705bc: ldr      x0, [sp, #0x28]
  0x705c0: bl       #0xae600  ; objc: doneButton
  0x705c4: mov      x29, x29
  0x705c8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x705cc: mov      x22, x0
  0x705d0: mov      x0, x20
  0x705d4: mov      x2, x22
  0x705d8: bl       #0xac280  ; objc: addSubview:
  0x705dc: mov      x0, x22
  0x705e0: bl       #0xab994  ; objc: _objc_release
  0x705e4: mov      x0, x20
  0x705e8: bl       #0xab994  ; objc: _objc_release
  0x705ec: ldr      x0, [sp, #0x28]
  0x705f0: bl       #0xb7b00  ; objc: state
  0x705f4: mov      x29, x29
  0x705f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x705fc: mov      x20, x0
  0x70600: bl       #0xb7940  ; objc: stageProgress
  0x70604: mov      x0, x20
  0x70608: bl       #0xab994  ; objc: _objc_release
  0x7060c: ldr      x0, [sp, #0x28]
  0x70610: bl       #0xb8620  ; objc: timeView
  0x70614: mov      x29, x29
  0x70618: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7061c: mov      x19, x0
  0x70620: bl       #0x67c5c
  0x70624: mov      x0, x19
  0x70628: bl       #0xab994  ; objc: _objc_release
  0x7062c: add      x0, x24, #0x20
  0x70630: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x70634: add      x0, x23, #0x20
  0x70638: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x7063c: add      x0, x21, #0x20
  0x70640: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x70644: add      x0, sp, #0xa8
  0x70648: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x7064c: ldr      x0, [sp, #0x18]
  0x70650: bl       #0xab994  ; objc: _objc_release
  0x70654: ldr      x0, [sp]
  0x70658: bl       #0xab994  ; objc: _objc_release
  0x7065c: ldur     x8, [x29, #-0x90]
  0x70660: adrp     x9, #0xdc000
  0x70664: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x70668: ldr      x9, [x9]
  0x7066c: cmp      x9, x8
  0x70670: b.ne     #0x706a0
  0x70674: add      sp, sp, #0x190
  0x70678: ldp      x29, x30, [sp, #0x80]
  0x7067c: ldp      x20, x19, [sp, #0x70]
  0x70680: ldp      x22, x21, [sp, #0x60]
  0x70684: ldp      x24, x23, [sp, #0x50]
  0x70688: ldp      x26, x25, [sp, #0x40]
  0x7068c: ldp      x28, x27, [sp, #0x30]
  0x70690: ldp      d9, d8, [sp, #0x20]
  0x70694: ldp      d11, d10, [sp, #0x10]
  0x70698: ldp      d13, d12, [sp], #0x90
  0x7069c: retab    
  0x706a0: bl       #0xab484  ; objc: ___stack_chk_fail
  0x706a4: b        #0x706bc
  0x706a8: mov      x19, x0
  0x706ac: add      x0, x23, #0x20
  0x706b0: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x706b4: b        #0x706d8
  0x706b8: b        #0x706d4
  0x706bc: mov      x19, x0
  0x706c0: add      x0, x24, #0x20
  0x706c4: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x706c8: add      x0, x23, #0x20
  0x706cc: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x706d0: b        #0x706d8
  0x706d4: mov      x19, x0
  0x706d8: add      x0, x21, #0x20
  0x706dc: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x706e0: add      x0, sp, #0xa8
  0x706e4: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x706e8: b        #0x706f0
  0x706ec: mov      x19, x0
  0x706f0: mov      x0, x19
  0x706f4: bl       #0xab444  ; objc: __Unwind_Resume

// == [inst] viewDidLayoutSubviews  types=v16@0:8  imp=0x70830 entry=0x70838
  0x70838: pacibsp  
  0x7083c: sub      sp, sp, #0x50
  0x70840: stp      d9, d8, [sp, #0x10]
  0x70844: stp      x22, x21, [sp, #0x20]
  0x70848: stp      x20, x19, [sp, #0x30]
  0x7084c: stp      x29, x30, [sp, #0x40]
  0x70850: add      x29, sp, #0x40
  0x70854: mov      x19, x0
  0x70858: adrp     x8, #0xf9000
  0x7085c: ldr      x8, [x8, #0x1f0]  ; classref LGClockLiteEditorController
  0x70860: stp      x0, x8, [sp]
  0x70864: adrp     x8, #0xf4000
  0x70868: ldr      x1, [x8, #0xe38]  ; sel "viewDidLayoutSubviews"
  0x7086c: mov      x0, sp
  0x70870: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x70874: mov      x0, x19
  0x70878: bl       #0xb9240  ; objc: view
  0x7087c: mov      x29, x29
  0x70880: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70884: mov      x20, x0
  0x70888: bl       #0xb2da0  ; objc: safeAreaInsets
  0x7088c: fmov     d1, #8.00000000
  0x70890: fadd     d8, d0, d1
  0x70894: mov      x0, x20
  0x70898: bl       #0xab994  ; objc: _objc_release
  0x7089c: mov      x0, x19
  0x708a0: bl       #0xad0e0  ; objc: cancelButton
  0x708a4: mov      x29, x29
  0x708a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x708ac: mov      x20, x0
  0x708b0: mov      x8, #0x4054000000000000
  0x708b4: fmov     d2, x8
  0x708b8: mov      x8, #0x4046000000000000
  0x708bc: fmov     d9, x8
  0x708c0: fmov     d0, #16.00000000
  0x708c4: fmov     d1, d8
  0x708c8: fmov     d3, d9
  0x708cc: bl       #0xb8c80  ; objc: updateLayoutWithFrame:
  0x708d0: mov      x0, x20
  0x708d4: bl       #0xab994  ; objc: _objc_release
  0x708d8: mov      x0, x19
  0x708dc: bl       #0xae600  ; objc: doneButton
  0x708e0: mov      x29, x29
  0x708e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x708e8: mov      x20, x0
  0x708ec: mov      x0, x19
  0x708f0: bl       #0xb9240  ; objc: view
  0x708f4: mov      x29, x29
  0x708f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x708fc: mov      x21, x0
  0x70900: bl       #0xacf00  ; objc: bounds
  0x70904: mov      x8, #-0x3faa000000000000
  0x70908: fmov     d0, x8
  0x7090c: fadd     d0, d2, d0
  0x70910: mov      x8, #0x4052000000000000
  0x70914: fmov     d2, x8
  0x70918: mov      x0, x20
  0x7091c: fmov     d1, d8
  0x70920: fmov     d3, d9
  0x70924: bl       #0xb8c80  ; objc: updateLayoutWithFrame:
  0x70928: mov      x0, x21
  0x7092c: bl       #0xab994  ; objc: _objc_release
  0x70930: mov      x0, x20
  0x70934: bl       #0xab994  ; objc: _objc_release
  0x70938: mov      x0, x19
  0x7093c: bl       #0xb8b20  ; objc: updateClockBox
  0x70940: ldp      x29, x30, [sp, #0x40]
  0x70944: ldp      x20, x19, [sp, #0x30]
  0x70948: ldp      x22, x21, [sp, #0x20]
  0x7094c: ldp      d9, d8, [sp, #0x10]
  0x70950: add      sp, sp, #0x50
  0x70954: retab    

// == [inst] updateClockBox  types=v16@0:8  imp=0x70950 entry=0x70958
  0x70958: pacibsp  
  0x7095c: sub      sp, sp, #0x1a0
  0x70960: stp      d15, d14, [sp, #0x120]
  0x70964: stp      d13, d12, [sp, #0x130]
  0x70968: stp      d11, d10, [sp, #0x140]
  0x7096c: stp      d9, d8, [sp, #0x150]
  0x70970: stp      x24, x23, [sp, #0x160]
  0x70974: stp      x22, x21, [sp, #0x170]
  0x70978: stp      x20, x19, [sp, #0x180]
  0x7097c: stp      x29, x30, [sp, #0x190]
  0x70980: add      x29, sp, #0x190
  0x70984: mov      x19, x0
  0x70988: adrp     x8, #0xdc000
  0x7098c: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x70990: ldr      x8, [x8]
  0x70994: stur     x8, [x29, #-0x78]
  0x70998: bl       #0xad3c0  ; objc: closing
  0x7099c: tbnz     w0, #0, #0x70d5c
  0x709a0: mov      x0, x19
  0x709a4: bl       #0xb0480  ; objc: isViewLoaded
  0x709a8: cbz      w0, #0x70d5c
  0x709ac: movi     v0.2d, #0000000000000000
  0x709b0: stp      q0, q0, [sp, #0x70]
  0x709b4: stp      q0, q0, [sp, #0x50]
  0x709b8: mov      x0, x19
  0x709bc: bl       #0xaf6c0  ; objc: hiddenViews
  0x709c0: mov      x29, x29
  0x709c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x709c8: mov      x21, x0
  0x709cc: bl       #0xb04c0  ; objc: keyEnumerator
  0x709d0: mov      x29, x29
  0x709d4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x709d8: mov      x20, x0
  0x709dc: mov      x0, x21
  0x709e0: bl       #0xab994  ; objc: _objc_release
  0x709e4: add      x2, sp, #0x50
  0x709e8: add      x3, sp, #0x98
  0x709ec: mov      x0, x20
  0x709f0: mov      w4, #0x10
  0x709f4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x709f8: cbz      x0, #0x70a5c
  0x709fc: mov      x21, x0
  0x70a00: ldr      x8, [sp, #0x60]
  0x70a04: ldr      x22, [x8]
  0x70a08: mov      x23, #0
  0x70a0c: ldr      x8, [sp, #0x60]
  0x70a10: ldr      x8, [x8]
  0x70a14: cmp      x8, x22
  0x70a18: b.eq     #0x70a24
  0x70a1c: mov      x0, x20
  0x70a20: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x70a24: ldr      x8, [sp, #0x58]
  0x70a28: ldr      x0, [x8, x23, lsl #3]
  0x70a2c: mov      w2, #1
  0x70a30: bl       #0xb4940  ; objc: setHidden:
  0x70a34: add      x23, x23, #1
  0x70a38: cmp      x21, x23
  0x70a3c: b.ne     #0x70a0c
  0x70a40: add      x2, sp, #0x50
  0x70a44: add      x3, sp, #0x98
  0x70a48: mov      x0, x20
  0x70a4c: mov      w4, #0x10
  0x70a50: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x70a54: mov      x21, x0
  0x70a58: cbnz     x0, #0x70a08
  0x70a5c: mov      x0, x20
  0x70a60: bl       #0xab994  ; objc: _objc_release
  0x70a64: mov      x0, x19
  0x70a68: bl       #0xb8620  ; objc: timeView
  0x70a6c: mov      x29, x29
  0x70a70: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70a74: mov      x21, x0
  0x70a78: adrp     x8, #0xfb000
  0x70a7c: ldr      x1, [x8, #0x198]
  0x70a80: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x70a84: mov      x29, x29
  0x70a88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70a8c: mov      x20, x0
  0x70a90: mov      x0, x21
  0x70a94: bl       #0xab994  ; objc: _objc_release
  0x70a98: cbz      x20, #0x70d54
  0x70a9c: mov      x0, x20
  0x70aa0: bl       #0xb2a80  ; objc: renderedTop
  0x70aa4: fmov     d8, d0
  0x70aa8: mov      x0, x20
  0x70aac: bl       #0xacf00  ; objc: bounds
  0x70ab0: fmov     d9, d2
  0x70ab4: mov      x0, x20
  0x70ab8: bl       #0xb29a0  ; objc: renderedHeight
  0x70abc: fmov     d10, d0
  0x70ac0: mov      x0, x19
  0x70ac4: bl       #0xb9240  ; objc: view
  0x70ac8: mov      x29, x29
  0x70acc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70ad0: mov      x21, x0
  0x70ad4: movi     d0, #0000000000000000
  0x70ad8: mov      x0, x20
  0x70adc: fmov     d1, d8
  0x70ae0: fmov     d2, d9
  0x70ae4: fmov     d3, d10
  0x70ae8: mov      x2, x21
  0x70aec: bl       #0xadc80  ; objc: convertRect:toView:
  0x70af0: fmov     d8, d0
  0x70af4: fmov     d9, d1
  0x70af8: fmov     d10, d2
  0x70afc: fmov     d11, d3
  0x70b00: mov      x0, x21
  0x70b04: bl       #0xab994  ; objc: _objc_release
  0x70b08: fmov     d4, #-8.00000000
  0x70b0c: fmov     d5, #-8.00000000
  0x70b10: fmov     d0, d8
  0x70b14: fmov     d1, d9
  0x70b18: fmov     d2, d10
  0x70b1c: fmov     d3, d11
  0x70b20: bl       #0xab194  ; objc: _CGRectInset
  0x70b24: adrp     x8, #0xf8000
  0x70b28: ldr      x0, [x8, #0xd80]  ; classref UIView
  0x70b2c: add      x8, sp, #8
  0x70b30: adrp     x16, #0xdc000
  0x70b34: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x70b38: mov      x17, x8
  0x70b3c: movk     x17, #0x6ae1, lsl #48
  0x70b40: pacda    x16, x17
  0x70b44: str      x16, [sp, #8]
  0x70b48: adrp     x9, #0xc5000
  0x70b4c: ldr      d4, [x9, #0x8f0]
  0x70b50: str      d4, [sp, #0x10]
  0x70b54: add      x8, x8, #0x10
  0x70b58: adrp     x16, #0x70000
  0x70b5c: add      x16, x16, #0xda0
  0x70b60: pacia    x16, x8
  0x70b64: adrp     x8, #0xdd000
  0x70b68: add      x8, x8, #0x120
  0x70b6c: stp      x16, x8, [sp, #0x18]
  0x70b70: str      x19, [sp, #0x28]
  0x70b74: stp      d0, d1, [sp, #0x30]
  0x70b78: stp      d2, d3, [sp, #0x40]
  0x70b7c: add      x2, sp, #8
  0x70b80: bl       #0xb1e20  ; objc: performWithoutAnimation:
  0x70b84: mov      x0, x19
  0x70b88: bl       #0xb7b00  ; objc: state
  0x70b8c: mov      x29, x29
  0x70b90: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70b94: mov      x21, x0
  0x70b98: bl       #0xb2bc0  ; objc: resizing
  0x70b9c: mov      x22, x0
  0x70ba0: mov      x0, x21
  0x70ba4: bl       #0xab994  ; objc: _objc_release
  0x70ba8: tbnz     w22, #0, #0x70cd4
  0x70bac: mov      x0, x19
  0x70bb0: bl       #0xb8620  ; objc: timeView
  0x70bb4: mov      x29, x29
  0x70bb8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70bbc: mov      x21, x0
  0x70bc0: bl       #0xb9660  ; objc: window
  0x70bc4: mov      x29, x29
  0x70bc8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70bcc: mov      x22, x0
  0x70bd0: bl       #0xacf00  ; objc: bounds
  0x70bd4: adrp     x8, #0xc6000
  0x70bd8: ldr      d0, [x8, #0x450]  ; classref ___objc_personality_v0
  0x70bdc: fdiv     d13, d2, d0
  0x70be0: mov      x0, x22
  0x70be4: bl       #0xab994  ; objc: _objc_release
  0x70be8: mov      x0, x21
  0x70bec: bl       #0xab994  ; objc: _objc_release
  0x70bf0: adrp     x8, #0xc6000
  0x70bf4: ldr      d0, [x8, #0x468]  ; classref ___objc_personality_v0
  0x70bf8: fmul     d14, d13, d0
  0x70bfc: mov      x0, x19
  0x70c00: bl       #0xb9240  ; objc: view
  0x70c04: mov      x29, x29
  0x70c08: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70c0c: mov      x21, x0
  0x70c10: bl       #0xacf00  ; objc: bounds
  0x70c14: fmov     d12, d3
  0x70c18: fmov     d0, d8
  0x70c1c: fmov     d1, d9
  0x70c20: fmov     d2, d10
  0x70c24: fmov     d3, d11
  0x70c28: bl       #0xab174  ; objc: _CGRectGetMinY
  0x70c2c: fsub     d0, d12, d0
  0x70c30: mov      x8, #-0x3fa8000000000000
  0x70c34: fmov     d1, x8
  0x70c38: fadd     d8, d0, d1
  0x70c3c: mov      x0, x21
  0x70c40: bl       #0xab994  ; objc: _objc_release
  0x70c44: fcmp     d14, d8
  0x70c48: fcsel    d0, d14, d8, mi
  0x70c4c: fmov     d1, #1.00000000
  0x70c50: fmaxnm   d8, d0, d1
  0x70c54: mov      x0, x19
  0x70c58: bl       #0xb7b00  ; objc: state
  0x70c5c: mov      x29, x29
  0x70c60: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70c64: mov      x21, x0
  0x70c68: fmov     d0, d8
  0x70c6c: bl       #0xb52a0  ; objc: setMaximumHeight:
  0x70c70: mov      x0, x21
  0x70c74: bl       #0xab994  ; objc: _objc_release
  0x70c78: mov      x0, x19
  0x70c7c: bl       #0xb7b00  ; objc: state
  0x70c80: mov      x29, x29
  0x70c84: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70c88: mov      x21, x0
  0x70c8c: bl       #0xb10a0  ; objc: maximumHeight
  0x70c90: fmov     d8, d0
  0x70c94: mov      x0, x21
  0x70c98: bl       #0xab994  ; objc: _objc_release
  0x70c9c: adrp     x8, #0xc6000
  0x70ca0: ldr      d0, [x8, #0x460]  ; classref ___objc_personality_v0
  0x70ca4: fmul     d0, d13, d0
  0x70ca8: fcmp     d8, d0
  0x70cac: fcsel    d8, d8, d0, mi
  0x70cb0: mov      x0, x19
  0x70cb4: bl       #0xb7b00  ; objc: state
  0x70cb8: mov      x29, x29
  0x70cbc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70cc0: mov      x21, x0
  0x70cc4: fmov     d0, d8
  0x70cc8: bl       #0xb53c0  ; objc: setMinimumHeight:
  0x70ccc: mov      x0, x21
  0x70cd0: bl       #0xab994  ; objc: _objc_release
  0x70cd4: adrp     x8, #0xf8000
  0x70cd8: ldr      x21, [x8, #0xd38]  ; classref NSString
  0x70cdc: mov      x0, x19
  0x70ce0: bl       #0xb7b00  ; objc: state
  0x70ce4: mov      x29, x29
  0x70ce8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70cec: mov      x22, x0
  0x70cf0: bl       #0xb23e0  ; objc: progress
  0x70cf4: mov      x8, #0x4059000000000000
  0x70cf8: fmov     d1, x8
  0x70cfc: fmul     d0, d0, d1
  0x70d00: str      d0, [sp]
  0x70d04: adrp     x2, #0xe4000
  0x70d08: add      x2, x2, #0x2c8  ; CFSTR "%.0f percent"
  0x70d0c: mov      x0, x21
  0x70d10: bl       #0xb7ea0  ; objc: stringWithFormat:
  0x70d14: mov      x29, x29
  0x70d18: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70d1c: mov      x21, x0
  0x70d20: mov      x0, x19
  0x70d24: bl       #0xaf420  ; objc: handle
  0x70d28: mov      x29, x29
  0x70d2c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70d30: mov      x19, x0
  0x70d34: mov      x2, x21
  0x70d38: bl       #0xb31a0  ; objc: setAccessibilityValue:
  0x70d3c: mov      x0, x19
  0x70d40: bl       #0xab994  ; objc: _objc_release
  0x70d44: mov      x0, x21
  0x70d48: bl       #0xab994  ; objc: _objc_release
  0x70d4c: mov      x0, x22
  0x70d50: bl       #0xab994  ; objc: _objc_release
  0x70d54: mov      x0, x20
  0x70d58: bl       #0xab994  ; objc: _objc_release
  0x70d5c: ldur     x8, [x29, #-0x78]
  0x70d60: adrp     x9, #0xdc000
  0x70d64: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x70d68: ldr      x9, [x9]
  0x70d6c: cmp      x9, x8
  0x70d70: b.ne     #0x70d9c
  0x70d74: ldp      x29, x30, [sp, #0x190]
  0x70d78: ldp      x20, x19, [sp, #0x180]
  0x70d7c: ldp      x22, x21, [sp, #0x170]
  0x70d80: ldp      x24, x23, [sp, #0x160]
  0x70d84: ldp      d9, d8, [sp, #0x150]
  0x70d88: ldp      d11, d10, [sp, #0x140]
  0x70d8c: ldp      d13, d12, [sp, #0x130]
  0x70d90: ldp      d15, d14, [sp, #0x120]
  0x70d94: add      sp, sp, #0x1a0
  0x70d98: retab    
  0x70d9c: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] resize:  types=@16@0:8  imp=0x70e68 entry=0x70e70
  0x70e70: pacibsp  
  0x70e74: stp      d11, d10, [sp, #-0x60]!
  0x70e78: stp      d9, d8, [sp, #0x10]
  0x70e7c: stp      x24, x23, [sp, #0x20]
  0x70e80: stp      x22, x21, [sp, #0x30]
  0x70e84: stp      x20, x19, [sp, #0x40]
  0x70e88: stp      x29, x30, [sp, #0x50]
  0x70e8c: add      x29, sp, #0x50
  0x70e90: mov      x20, x0
  0x70e94: mov      x0, x2
  0x70e98: bl       #0xab9a4  ; objc: _objc_retain
  0x70e9c: mov      x19, x0
  0x70ea0: bl       #0xb7b00  ; objc: state
  0x70ea4: cmp      x0, #1
  0x70ea8: b.ne     #0x70f18
  0x70eac: mov      x0, x20
  0x70eb0: bl       #0xb7b00  ; objc: state
  0x70eb4: mov      x29, x29
  0x70eb8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70ebc: mov      x21, x0
  0x70ec0: bl       #0xb23e0  ; objc: progress
  0x70ec4: fmov     d8, d0
  0x70ec8: mov      x0, x20
  0x70ecc: bl       #0xb7b00  ; objc: state
  0x70ed0: mov      x29, x29
  0x70ed4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70ed8: mov      x22, x0
  0x70edc: fmov     d0, d8
  0x70ee0: bl       #0xb67e0  ; objc: setStartProgress:
  0x70ee4: mov      x0, x22
  0x70ee8: bl       #0xab994  ; objc: _objc_release
  0x70eec: mov      x0, x21
  0x70ef0: bl       #0xab994  ; objc: _objc_release
  0x70ef4: mov      x0, x20
  0x70ef8: bl       #0xb7b00  ; objc: state
  0x70efc: mov      x29, x29
  0x70f00: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70f04: mov      x21, x0
  0x70f08: mov      w2, #1
  0x70f0c: bl       #0xb61e0  ; objc: setResizing:
  0x70f10: mov      x0, x21
  0x70f14: bl       #0xab994  ; objc: _objc_release
  0x70f18: mov      x0, x20
  0x70f1c: bl       #0xb7b00  ; objc: state
  0x70f20: mov      x29, x29
  0x70f24: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70f28: mov      x21, x0
  0x70f2c: bl       #0xb7a40  ; objc: startProgress
  0x70f30: fmov     d8, d0
  0x70f34: mov      x0, x20
  0x70f38: bl       #0xb9240  ; objc: view
  0x70f3c: mov      x29, x29
  0x70f40: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70f44: mov      x22, x0
  0x70f48: mov      x0, x19
  0x70f4c: mov      x2, x22
  0x70f50: bl       #0xb89e0  ; objc: translationInView:
  0x70f54: fmov     d9, d1
  0x70f58: mov      x0, x20
  0x70f5c: bl       #0xb7b00  ; objc: state
  0x70f60: mov      x29, x29
  0x70f64: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70f68: mov      x23, x0
  0x70f6c: bl       #0xb10a0  ; objc: maximumHeight
  0x70f70: fmov     d10, d0
  0x70f74: mov      x0, x20
  0x70f78: bl       #0xb7b00  ; objc: state
  0x70f7c: mov      x29, x29
  0x70f80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70f84: mov      x24, x0
  0x70f88: bl       #0xb11e0  ; objc: minimumHeight
  0x70f8c: fsub     d10, d10, d0
  0x70f90: mov      x0, x24
  0x70f94: bl       #0xab994  ; objc: _objc_release
  0x70f98: mov      x0, x23
  0x70f9c: bl       #0xab994  ; objc: _objc_release
  0x70fa0: fmov     d11, #1.00000000
  0x70fa4: fmaxnm   d0, d10, d11
  0x70fa8: fdiv     d0, d9, d0
  0x70fac: fadd     d8, d8, d0
  0x70fb0: mov      x0, x22
  0x70fb4: bl       #0xab994  ; objc: _objc_release
  0x70fb8: mov      x0, x21
  0x70fbc: bl       #0xab994  ; objc: _objc_release
  0x70fc0: movi     d0, #0000000000000000
  0x70fc4: fmaxnm   d0, d8, d0
  0x70fc8: fcmp     d0, d11
  0x70fcc: fcsel    d8, d11, d0, gt
  0x70fd0: mov      x0, x20
  0x70fd4: bl       #0xb7b00  ; objc: state
  0x70fd8: mov      x29, x29
  0x70fdc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x70fe0: mov      x21, x0
  0x70fe4: fmov     d0, d8
  0x70fe8: bl       #0xb5e60  ; objc: setProgress:
  0x70fec: mov      x0, x21
  0x70ff0: bl       #0xab994  ; objc: _objc_release
  0x70ff4: mov      x0, x19
  0x70ff8: bl       #0xb7b00  ; objc: state
  0x70ffc: cmp      x0, #4
  0x71000: b.ne     #0x7104c
  0x71004: mov      x0, x20
  0x71008: bl       #0xb7b00  ; objc: state
  0x7100c: mov      x29, x29
  0x71010: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71014: mov      x21, x0
  0x71018: bl       #0xb7a40  ; objc: startProgress
  0x7101c: fmov     d8, d0
  0x71020: mov      x0, x20
  0x71024: bl       #0xb7b00  ; objc: state
  0x71028: mov      x29, x29
  0x7102c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71030: mov      x22, x0
  0x71034: fmov     d0, d8
  0x71038: bl       #0xb5e60  ; objc: setProgress:
  0x7103c: mov      x0, x22
  0x71040: bl       #0xab994  ; objc: _objc_release
  0x71044: mov      x0, x21
  0x71048: bl       #0xab994  ; objc: _objc_release
  0x7104c: mov      x0, x19
  0x71050: bl       #0xb7b00  ; objc: state
  0x71054: cmp      x0, #3
  0x71058: b.eq     #0x7106c
  0x7105c: mov      x0, x19
  0x71060: bl       #0xb7b00  ; objc: state
  0x71064: cmp      x0, #4
  0x71068: b.ne     #0x71090
  0x7106c: mov      x0, x20
  0x71070: bl       #0xb7b00  ; objc: state
  0x71074: mov      x29, x29
  0x71078: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7107c: mov      x21, x0
  0x71080: mov      w2, #0
  0x71084: bl       #0xb61e0  ; objc: setResizing:
  0x71088: mov      x0, x21
  0x7108c: bl       #0xab994  ; objc: _objc_release
  0x71090: mov      x0, x20
  0x71094: bl       #0xb7b00  ; objc: state
  0x71098: mov      x29, x29
  0x7109c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x710a0: mov      x20, x0
  0x710a4: bl       #0xb7940  ; objc: stageProgress
  0x710a8: mov      x0, x20
  0x710ac: bl       #0xab994  ; objc: _objc_release
  0x710b0: mov      x0, x19
  0x710b4: ldp      x29, x30, [sp, #0x50]
  0x710b8: ldp      x20, x19, [sp, #0x40]
  0x710bc: ldp      x22, x21, [sp, #0x30]
  0x710c0: ldp      x24, x23, [sp, #0x20]
  0x710c4: ldp      d9, d8, [sp, #0x10]
  0x710c8: ldp      d11, d10, [sp], #0x60
  0x710cc: autibsp  
  0x710d0: eor      x16, x30, x30, lsl #1
  0x710d4: tbz      x16, #0x3e, #0x710dc
  0x710d8: brk      #0xc471
  0x710dc: b        #0xab994  ; objc: _objc_release

// == [inst] showFontPanel  types=v16@0:8  imp=0x710d8 entry=0x710e0
  0x710e0: pacibsp  
  0x710e4: sub      sp, sp, #0x60
  0x710e8: stp      d9, d8, [sp, #0x10]
  0x710ec: stp      x24, x23, [sp, #0x20]
  0x710f0: stp      x22, x21, [sp, #0x30]
  0x710f4: stp      x20, x19, [sp, #0x40]
  0x710f8: stp      x29, x30, [sp, #0x50]
  0x710fc: add      x29, sp, #0x50
  0x71100: mov      x19, x0
  0x71104: adrp     x8, #0xdc000
  0x71108: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x7110c: ldr      x8, [x8]
  0x71110: str      x8, [sp, #8]
  0x71114: bl       #0xb2200  ; objc: presentedViewController
  0x71118: mov      x29, x29
  0x7111c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71120: cbz      x0, #0x71168
  0x71124: ldr      x8, [sp, #8]
  0x71128: adrp     x9, #0xdc000
  0x7112c: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x71130: ldr      x9, [x9]
  0x71134: cmp      x9, x8
  0x71138: b.ne     #0x713f8
  0x7113c: ldp      x29, x30, [sp, #0x50]
  0x71140: ldp      x20, x19, [sp, #0x40]
  0x71144: ldp      x22, x21, [sp, #0x30]
  0x71148: ldp      x24, x23, [sp, #0x20]
  0x7114c: ldp      d9, d8, [sp, #0x10]
  0x71150: add      sp, sp, #0x60
  0x71154: autibsp  
  0x71158: eor      x16, x30, x30, lsl #1
  0x7115c: tbz      x16, #0x3e, #0x71164
  0x71160: brk      #0xc471
  0x71164: b        #0xab994  ; objc: _objc_release
  0x71168: mov      x0, x19
  0x7116c: bl       #0xb7b00  ; objc: state
  0x71170: mov      x29, x29
  0x71174: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71178: mov      x20, x0
  0x7117c: bl       #0xb2bc0  ; objc: resizing
  0x71180: mov      x21, x0
  0x71184: mov      x0, x20
  0x71188: bl       #0xab994  ; objc: _objc_release
  0x7118c: tbnz     w21, #0, #0x713c4
  0x71190: adrp     x8, #0xf9000
  0x71194: ldr      x0, [x8, #0x38]  ; sel "h�"
  0x71198: bl       #0xab974  ; objc: _objc_opt_new
  0x7119c: mov      x20, x0
  0x711a0: mov      x0, x19
  0x711a4: bl       #0xb7b00  ; objc: state
  0x711a8: mov      x29, x29
  0x711ac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x711b0: mov      x21, x0
  0x711b4: mov      x0, x20
  0x711b8: mov      x2, x21
  0x711bc: bl       #0xb6860  ; objc: setState:
  0x711c0: mov      x0, x21
  0x711c4: bl       #0xab994  ; objc: _objc_release
  0x711c8: mov      x0, x20
  0x711cc: mov      w2, #1
  0x711d0: bl       #0xb5480  ; objc: setModalPresentationStyle:
  0x711d4: mov      w0, #2
  0x711d8: mov      w1, #0xf
  0x711dc: mov      w2, #0
  0x711e0: mov      w3, #0
  0x711e4: bl       #0xaa30c
  0x711e8: cbz      w0, #0x713a8
  0x711ec: adrp     x24, #0xf9000
  0x711f0: ldr      x0, [x24, #8]  ; classref UISheetPresentationControllerDetent
  0x711f4: bl       #0xb1120  ; objc: mediumDetent
  0x711f8: mov      x29, x29
  0x711fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71200: mov      x21, x0
  0x71204: adrp     x8, #0xdc000
  0x71208: ldr      x8, [x8, #0x870]  ; classref _UISheetPresentationControllerDetentIdentifierMedium
  0x7120c: ldr      x0, [x8]
  0x71210: bl       #0xab9a4  ; objc: _objc_retain
  0x71214: mov      x22, x0
  0x71218: ldr      x0, [x24, #8]
  0x7121c: adrp     x8, #0xf5000
  0x71220: ldr      x1, [x8, #0x3f0]
  0x71224: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x71228: tbz      w0, #0, #0x712d8
  0x7122c: mov      x0, x22
  0x71230: bl       #0xab994  ; objc: _objc_release
  0x71234: adrp     x0, #0xe4000
  0x71238: add      x0, x0, #0x1e8  ; CFSTR "prefs.clock_editor.color_footer"
  0x7123c: bl       #0x6ede4  ; -> _LGLocalized
  0x71240: mov      x29, x29
  0x71244: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71248: mov      x22, x0
  0x7124c: mov      x0, x19
  0x71250: bl       #0xb9240  ; objc: view
  0x71254: mov      x29, x29
  0x71258: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7125c: mov      x23, x0
  0x71260: bl       #0xacf00  ; objc: bounds
  0x71264: bl       #0xab184  ; objc: _CGRectGetWidth
  0x71268: mov      x8, #-0x3fb8000000000000
  0x7126c: fmov     d1, x8
  0x71270: fadd     d0, d0, d1
  0x71274: fmov     d1, #-28.00000000
  0x71278: fadd     d0, d0, d1
  0x7127c: mov      x0, x22
  0x71280: bl       #0x6f6a8
  0x71284: fmov     d8, d0
  0x71288: mov      x0, x23
  0x7128c: bl       #0xab994  ; objc: _objc_release
  0x71290: mov      x0, x22
  0x71294: bl       #0xab994  ; objc: _objc_release
  0x71298: ldr      x0, [x24, #8]
  0x7129c: mov      x8, #0x406e000000000000
  0x712a0: fmov     d0, x8
  0x712a4: fadd     d0, d8, d0
  0x712a8: fmov     d1, #16.00000000
  0x712ac: fadd     d0, d0, d1
  0x712b0: adrp     x22, #0xe4000
  0x712b4: add      x22, x22, #0x2e8  ; CFSTR "LGClockLiteFont"
  0x712b8: mov      x2, x22
  0x712bc: bl       #0xabdc0  ; objc: _detentWithIdentifier:constant:
  0x712c0: mov      x29, x29
  0x712c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x712c8: mov      x23, x0
  0x712cc: mov      x0, x21
  0x712d0: bl       #0xab994  ; objc: _objc_release
  0x712d4: mov      x21, x23
  0x712d8: str      x21, [sp]
  0x712dc: adrp     x8, #0xf8000
  0x712e0: ldr      x0, [x8, #0xde8]  ; classref NSArray
  0x712e4: mov      x2, sp
  0x712e8: mov      w3, #1
  0x712ec: bl       #0xac8a0  ; objc: arrayWithObjects:count:
  0x712f0: mov      x29, x29
  0x712f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x712f8: mov      x23, x0
  0x712fc: mov      x0, x20
  0x71300: bl       #0xb7640  ; objc: sheetPresentationController
  0x71304: mov      x29, x29
  0x71308: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7130c: mov      x24, x0
  0x71310: mov      x2, x23
  0x71314: bl       #0xb3fa0  ; objc: setDetents:
  0x71318: mov      x0, x24
  0x7131c: bl       #0xab994  ; objc: _objc_release
  0x71320: mov      x0, x23
  0x71324: bl       #0xab994  ; objc: _objc_release
  0x71328: mov      x0, x20
  0x7132c: bl       #0xb7640  ; objc: sheetPresentationController
  0x71330: mov      x29, x29
  0x71334: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71338: mov      x23, x0
  0x7133c: mov      x2, x22
  0x71340: bl       #0xb4ce0  ; objc: setLargestUndimmedDetentIdentifier:
  0x71344: mov      x0, x23
  0x71348: bl       #0xab994  ; objc: _objc_release
  0x7134c: mov      x0, x20
  0x71350: bl       #0xb7640  ; objc: sheetPresentationController
  0x71354: mov      x29, x29
  0x71358: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7135c: mov      x23, x0
  0x71360: mov      w2, #1
  0x71364: bl       #0xb5cc0  ; objc: setPrefersGrabberVisible:
  0x71368: mov      x0, x23
  0x7136c: bl       #0xab994  ; objc: _objc_release
  0x71370: mov      x0, x20
  0x71374: bl       #0xb7640  ; objc: sheetPresentationController
  0x71378: mov      x29, x29
  0x7137c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71380: mov      x23, x0
  0x71384: adrp     x8, #0xc6000
  0x71388: ldr      d0, [x8, #0x4c0]  ; classref ___objc_personality_v0
  0x7138c: bl       #0xb5c40  ; objc: setPreferredCornerRadius:
  0x71390: mov      x0, x23
  0x71394: bl       #0xab994  ; objc: _objc_release
  0x71398: mov      x0, x22
  0x7139c: bl       #0xab994  ; objc: _objc_release
  0x713a0: mov      x0, x21
  0x713a4: bl       #0xab994  ; objc: _objc_release
  0x713a8: mov      x0, x19
  0x713ac: mov      x2, x20
  0x713b0: mov      w3, #1
  0x713b4: mov      x4, #0
  0x713b8: bl       #0xb2180  ; objc: presentViewController:animated:completion:
  0x713bc: mov      x0, x20
  0x713c0: bl       #0xab994  ; objc: _objc_release
  0x713c4: ldr      x8, [sp, #8]
  0x713c8: adrp     x9, #0xdc000
  0x713cc: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x713d0: ldr      x9, [x9]
  0x713d4: cmp      x9, x8
  0x713d8: b.ne     #0x713f8
  0x713dc: ldp      x29, x30, [sp, #0x50]
  0x713e0: ldp      x20, x19, [sp, #0x40]
  0x713e4: ldp      x22, x21, [sp, #0x30]
  0x713e8: ldp      x24, x23, [sp, #0x20]
  0x713ec: ldp      d9, d8, [sp, #0x10]
  0x713f0: add      sp, sp, #0x60
  0x713f4: retab    
  0x713f8: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] done  types=v16@0:8  imp=0x713f4 entry=0x713fc
  0x713fc: pacibsp  
  0x71400: sub      sp, sp, #0x40
  0x71404: stp      x22, x21, [sp, #0x10]
  0x71408: stp      x20, x19, [sp, #0x20]
  0x7140c: stp      x29, x30, [sp, #0x30]
  0x71410: add      x29, sp, #0x30
  0x71414: mov      x20, x0
  0x71418: str      xzr, [sp, #8]
  0x7141c: adrp     x0, #0xdd000
  0x71420: add      x0, x0, #0xc98  ; classref __NSConcreteGlobalBlock
  0x71424: add      x1, sp, #8
  0x71428: bl       #0xa802c  ; -> _LGPerformPreferencesTransaction
  0x7142c: mov      x21, x0
  0x71430: ldr      x0, [sp, #8]
  0x71434: bl       #0xab9a4  ; objc: _objc_retain
  0x71438: mov      x19, x0
  0x7143c: tbz      w21, #0, #0x7145c
  0x71440: mov      x0, x20
  0x71444: bl       #0xaec60  ; objc: finish
  0x71448: adrp     x8, #0xdf000
  0x7144c: add      x8, x8, #0x828  ; sel "dylv.liquidassprefs/Reload"
  0x71450: ldr      x0, [x8]
  0x71454: bl       #0xab7f4  ; objc: _notify_post
  0x71458: b        #0x7151c
  0x7145c: adrp     x8, #0xf8000
  0x71460: ldr      x21, [x8, #0xd28]  ; classref UIAlertController
  0x71464: mov      x0, x19
  0x71468: bl       #0xb0d80  ; objc: localizedDescription
  0x7146c: mov      x29, x29
  0x71470: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71474: mov      x22, x0
  0x71478: adrp     x2, #0xe4000
  0x7147c: add      x2, x2, #0x308  ; CFSTR "Couldn't save clock"
  0x71480: mov      x0, x21
  0x71484: mov      x3, x22
  0x71488: mov      w4, #1
  0x7148c: bl       #0xac3c0  ; objc: alertControllerWithTitle:message:preferredStyle:
  0x71490: mov      x29, x29
  0x71494: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71498: mov      x21, x0
  0x7149c: mov      x0, x22
  0x714a0: bl       #0xab994  ; objc: _objc_release
  0x714a4: adrp     x8, #0xf8000
  0x714a8: ldr      x0, [x8, #0xd30]  ; classref UIAlertAction
  0x714ac: adrp     x2, #0xdf000
  0x714b0: add      x2, x2, #0xcc8  ; CFSTR "OK"
  0x714b4: mov      x3, #0
  0x714b8: mov      x4, #0
  0x714bc: bl       #0xabfa0  ; objc: actionWithTitle:style:handler:
  0x714c0: mov      x29, x29
  0x714c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x714c8: mov      x22, x0
  0x714cc: mov      x0, x21
  0x714d0: mov      x2, x22
  0x714d4: bl       #0xac080  ; objc: addAction:
  0x714d8: mov      x0, x22
  0x714dc: bl       #0xab994  ; objc: _objc_release
  0x714e0: mov      x0, x20
  0x714e4: bl       #0xb2200  ; objc: presentedViewController
  0x714e8: mov      x29, x29
  0x714ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x714f0: mov      x22, x0
  0x714f4: cmp      x0, #0
  0x714f8: csel     x0, x20, x0, eq
  0x714fc: mov      x2, x21
  0x71500: mov      w3, #1
  0x71504: mov      x4, #0
  0x71508: bl       #0xb2180  ; objc: presentViewController:animated:completion:
  0x7150c: mov      x0, x22
  0x71510: bl       #0xab994  ; objc: _objc_release
  0x71514: mov      x0, x21
  0x71518: bl       #0xab994  ; objc: _objc_release
  0x7151c: mov      x0, x19
  0x71520: bl       #0xab994  ; objc: _objc_release
  0x71524: ldp      x29, x30, [sp, #0x30]
  0x71528: ldp      x20, x19, [sp, #0x20]
  0x7152c: ldp      x22, x21, [sp, #0x10]
  0x71530: add      sp, sp, #0x40
  0x71534: retab    

// == [inst] cancel  types=v16@0:8  imp=0x715ec entry=0x715f4
  0x715f4: pacibsp  
  0x715f8: stp      x20, x19, [sp, #-0x20]!
  0x715fc: stp      x29, x30, [sp, #0x10]
  0x71600: add      x29, sp, #0x10
  0x71604: mov      x19, x0
  0x71608: bl       #0xad3c0  ; objc: closing
  0x7160c: tbz      w0, #0, #0x7161c
  0x71610: ldp      x29, x30, [sp, #0x10]
  0x71614: ldp      x20, x19, [sp], #0x20
  0x71618: retab    
  0x7161c: mov      x0, x19
  0x71620: bl       #0xb2300  ; objc: previousStyle
  0x71624: mov      x29, x29
  0x71628: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7162c: adrp     x9, #0xfc000
  0x71630: ldr      x8, [x9, #0xe8]
  0x71634: str      x0, [x9, #0xe8]
  0x71638: mov      x0, x8
  0x7163c: bl       #0xab994  ; objc: _objc_release
  0x71640: mov      x0, x19
  0x71644: bl       #0xb22e0  ; objc: previousProgress
  0x71648: mov      x29, x29
  0x7164c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71650: adrp     x9, #0xfc000
  0x71654: ldr      x8, [x9, #0xe0]
  0x71658: str      x0, [x9, #0xe0]
  0x7165c: mov      x0, x8
  0x71660: bl       #0xab994  ; objc: _objc_release
  0x71664: mov      x0, x19
  0x71668: ldp      x29, x30, [sp, #0x10]
  0x7166c: ldp      x20, x19, [sp], #0x20
  0x71670: autibsp  
  0x71674: eor      x16, x30, x30, lsl #1
  0x71678: tbz      x16, #0x3e, #0x71680
  0x7167c: brk      #0xc471
  0x71680: b        #0xaec60  ; objc: finish

// == [inst] finish  types=v16@0:8  imp=0x7167c entry=0x71684
  0x71684: pacibsp  
  0x71688: stp      d9, d8, [sp, #-0x70]!
  0x7168c: stp      x28, x27, [sp, #0x10]
  0x71690: stp      x26, x25, [sp, #0x20]
  0x71694: stp      x24, x23, [sp, #0x30]
  0x71698: stp      x22, x21, [sp, #0x40]
  0x7169c: stp      x20, x19, [sp, #0x50]
  0x716a0: stp      x29, x30, [sp, #0x60]
  0x716a4: add      x29, sp, #0x60
  0x716a8: sub      sp, sp, #0x190
  0x716ac: mov      x19, x0
  0x716b0: adrp     x8, #0xdc000
  0x716b4: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x716b8: ldr      x8, [x8]
  0x716bc: stur     x8, [x29, #-0x68]
  0x716c0: bl       #0xad3c0  ; objc: closing
  0x716c4: tbnz     w0, #0, #0x719f0
  0x716c8: mov      x0, x19
  0x716cc: mov      w2, #1
  0x716d0: bl       #0xb38c0  ; objc: setClosing:
  0x716d4: mov      x0, x19
  0x716d8: bl       #0xb2200  ; objc: presentedViewController
  0x716dc: mov      x29, x29
  0x716e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x716e4: mov      x20, x0
  0x716e8: bl       #0xab994  ; objc: _objc_release
  0x716ec: cbz      x20, #0x71700
  0x716f0: mov      x0, x19
  0x716f4: mov      w2, #0
  0x716f8: mov      x3, #0
  0x716fc: bl       #0xae460  ; objc: dismissViewControllerAnimated:completion:
  0x71700: movi     v0.2d, #0000000000000000
  0x71704: stp      q0, q0, [sp, #0x60]
  0x71708: stp      q0, q0, [sp, #0x40]
  0x7170c: mov      x0, x19
  0x71710: bl       #0xaf6c0  ; objc: hiddenViews
  0x71714: mov      x29, x29
  0x71718: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7171c: mov      x21, x0
  0x71720: bl       #0xb04c0  ; objc: keyEnumerator
  0x71724: mov      x29, x29
  0x71728: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7172c: mov      x20, x0
  0x71730: mov      x0, x21
  0x71734: bl       #0xab994  ; objc: _objc_release
  0x71738: add      x2, sp, #0x40
  0x7173c: sub      x3, x29, #0xe8
  0x71740: mov      x0, x20
  0x71744: mov      w4, #0x10
  0x71748: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x7174c: cbz      x0, #0x717f0
  0x71750: mov      x21, x0
  0x71754: ldr      x8, [sp, #0x50]
  0x71758: ldr      x25, [x8]
  0x7175c: mov      x26, #0
  0x71760: ldr      x8, [sp, #0x50]
  0x71764: ldr      x8, [x8]
  0x71768: cmp      x8, x25
  0x7176c: b.eq     #0x71778
  0x71770: mov      x0, x20
  0x71774: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x71778: ldr      x8, [sp, #0x48]
  0x7177c: ldr      x22, [x8, x26, lsl #3]
  0x71780: mov      x0, x19
  0x71784: bl       #0xaf6c0  ; objc: hiddenViews
  0x71788: mov      x29, x29
  0x7178c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71790: mov      x23, x0
  0x71794: mov      x2, x22
  0x71798: bl       #0xb1800  ; objc: objectForKey:
  0x7179c: mov      x29, x29
  0x717a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x717a4: mov      x24, x0
  0x717a8: bl       #0xacea0  ; objc: boolValue
  0x717ac: mov      x2, x0
  0x717b0: mov      x0, x22
  0x717b4: bl       #0xb4940  ; objc: setHidden:
  0x717b8: mov      x0, x24
  0x717bc: bl       #0xab994  ; objc: _objc_release
  0x717c0: mov      x0, x23
  0x717c4: bl       #0xab994  ; objc: _objc_release
  0x717c8: add      x26, x26, #1
  0x717cc: cmp      x21, x26
  0x717d0: b.ne     #0x71760
  0x717d4: add      x2, sp, #0x40
  0x717d8: sub      x3, x29, #0xe8
  0x717dc: mov      x0, x20
  0x717e0: mov      w4, #0x10
  0x717e4: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x717e8: mov      x21, x0
  0x717ec: cbnz     x0, #0x7175c
  0x717f0: mov      x0, x20
  0x717f4: bl       #0xab994  ; objc: _objc_release
  0x717f8: movi     v0.2d, #0000000000000000
  0x717fc: stp      q0, q0, [sp, #0x20]
  0x71800: stp      q0, q0, [sp]
  0x71804: mov      x0, x19
  0x71808: bl       #0xaf160  ; objc: gestures
  0x7180c: mov      x29, x29
  0x71810: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71814: mov      x21, x0
  0x71818: bl       #0xb04c0  ; objc: keyEnumerator
  0x7181c: mov      x29, x29
  0x71820: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71824: mov      x20, x0
  0x71828: mov      x0, x21
  0x7182c: bl       #0xab994  ; objc: _objc_release
  0x71830: mov      x2, sp
  0x71834: add      x3, sp, #0x88
  0x71838: mov      x0, x20
  0x7183c: mov      w4, #0x10
  0x71840: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x71844: cbz      x0, #0x718e8
  0x71848: mov      x21, x0
  0x7184c: ldr      x8, [sp, #0x10]
  0x71850: ldr      x25, [x8]
  0x71854: mov      x26, #0
  0x71858: ldr      x8, [sp, #0x10]
  0x7185c: ldr      x8, [x8]
  0x71860: cmp      x8, x25
  0x71864: b.eq     #0x71870
  0x71868: mov      x0, x20
  0x7186c: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x71870: ldr      x8, [sp, #8]
  0x71874: ldr      x22, [x8, x26, lsl #3]
  0x71878: mov      x0, x19
  0x7187c: bl       #0xaf160  ; objc: gestures
  0x71880: mov      x29, x29
  0x71884: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71888: mov      x23, x0
  0x7188c: mov      x2, x22
  0x71890: bl       #0xb1800  ; objc: objectForKey:
  0x71894: mov      x29, x29
  0x71898: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7189c: mov      x24, x0
  0x718a0: bl       #0xacea0  ; objc: boolValue
  0x718a4: mov      x2, x0
  0x718a8: mov      x0, x22
  0x718ac: bl       #0xb4240  ; objc: setEnabled:
  0x718b0: mov      x0, x24
  0x718b4: bl       #0xab994  ; objc: _objc_release
  0x718b8: mov      x0, x23
  0x718bc: bl       #0xab994  ; objc: _objc_release
  0x718c0: add      x26, x26, #1
  0x718c4: cmp      x21, x26
  0x718c8: b.ne     #0x71858
  0x718cc: mov      x2, sp
  0x718d0: add      x3, sp, #0x88
  0x718d4: mov      x0, x20
  0x718d8: mov      w4, #0x10
  0x718dc: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x718e0: mov      x21, x0
  0x718e4: cbnz     x0, #0x71854
  0x718e8: mov      x0, x20
  0x718ec: bl       #0xab994  ; objc: _objc_release
  0x718f0: adrp     x8, #0xfc000
  0x718f4: ldr      x0, [x8, #0xf0]
  0x718f8: str      xzr, [x8, #0xf0]
  0x718fc: bl       #0xab994  ; objc: _objc_release
  0x71900: mov      x0, x19
  0x71904: bl       #0xb8620  ; objc: timeView
  0x71908: mov      x29, x29
  0x7190c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71910: mov      x20, x0
  0x71914: bl       #0x67c5c
  0x71918: mov      x0, x20
  0x7191c: bl       #0xab994  ; objc: _objc_release
  0x71920: bl       #0x6c408
  0x71924: adrp     x0, #0xfc000
  0x71928: add      x0, x0, #0xf8
  0x7192c: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x71930: mov      x21, x0
  0x71934: bl       #0xb1520  ; objc: notificationListScrollView
  0x71938: mov      x29, x29
  0x7193c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71940: mov      x20, x0
  0x71944: mov      x0, x21
  0x71948: bl       #0xab994  ; objc: _objc_release
  0x7194c: mov      x0, x20
  0x71950: bl       #0xacf00  ; objc: bounds
  0x71954: fmov     d8, d0
  0x71958: mov      x0, x19
  0x7195c: bl       #0xb2e60  ; objc: scrollTravel
  0x71960: fmov     d9, d0
  0x71964: mov      x0, x20
  0x71968: bl       #0xad900  ; objc: contentInset
  0x7196c: fsub     d1, d9, d0
  0x71970: mov      x0, x20
  0x71974: fmov     d0, d8
  0x71978: mov      w2, #0
  0x7197c: bl       #0xb3ac0  ; objc: setContentOffset:animated:
  0x71980: mov      x0, x19
  0x71984: bl       #0xb8620  ; objc: timeView
  0x71988: mov      x29, x29
  0x7198c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x71990: mov      x21, x0
  0x71994: bl       #0x67c5c
  0x71998: mov      x0, x21
  0x7199c: bl       #0xab994  ; objc: _objc_release
  0x719a0: mov      x0, x19
  0x719a4: mov      x2, #0
  0x719a8: bl       #0xb9640  ; objc: willMoveToParentViewController:
  0x719ac: mov      x0, x19
  0x719b0: bl       #0xb9240  ; objc: view
  0x719b4: mov      x29, x29
  0x719b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x719bc: mov      x21, x0
  0x719c0: bl       #0xb2800  ; objc: removeFromSuperview
  0x719c4: mov      x0, x21
  0x719c8: bl       #0xab994  ; objc: _objc_release
  0x719cc: mov      x0, x19
  0x719d0: bl       #0xb27c0  ; objc: removeFromParentViewController
  0x719d4: adrp     x8, #0xfc000
  0x719d8: ldr      x0, [x8, #0x100]
  0x719dc: str      xzr, [x8, #0x100]
  0x719e0: bl       #0xab994  ; objc: _objc_release
  0x719e4: bl       #0x62da0
  0x719e8: mov      x0, x20
  0x719ec: bl       #0xab994  ; objc: _objc_release
  0x719f0: ldur     x8, [x29, #-0x68]
  0x719f4: adrp     x9, #0xdc000
  0x719f8: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x719fc: ldr      x9, [x9]
  0x71a00: cmp      x9, x8
  0x71a04: b.ne     #0x71a2c
  0x71a08: add      sp, sp, #0x190
  0x71a0c: ldp      x29, x30, [sp, #0x60]
  0x71a10: ldp      x20, x19, [sp, #0x50]
  0x71a14: ldp      x22, x21, [sp, #0x40]
  0x71a18: ldp      x24, x23, [sp, #0x30]
  0x71a1c: ldp      x26, x25, [sp, #0x20]
  0x71a20: ldp      x28, x27, [sp, #0x10]
  0x71a24: ldp      d9, d8, [sp], #0x70
  0x71a28: retab    
  0x71a2c: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] timeView  types=@16@0:8  imp=0x71a28 entry=0x71a30
  0x71a30: pacibsp  
  0x71a34: stp      x29, x30, [sp, #-0x10]!
  0x71a38: mov      x29, sp
  0x71a3c: adrp     x8, #0xf9000
  0x71a40: ldrsw    x8, [x8, #0x660]
  0x71a44: add      x0, x0, x8
  0x71a48: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x71a4c: ldp      x29, x30, [sp], #0x10
  0x71a50: autibsp  
  0x71a54: eor      x16, x30, x30, lsl #1
  0x71a58: tbz      x16, #0x3e, #0x71a60
  0x71a5c: brk      #0xc471
  0x71a60: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x71a64: mov      x1, x2
  0x71a68: adrp     x8, #0xf9000
  0x71a6c: ldrsw    x8, [x8, #0x660]
  0x71a70: add      x0, x0, x8
  0x71a74: b        #0xaba24  ; objc: _objc_storeWeak
  0x71a78: adrp     x8, #0xf9000
  0x71a7c: ldrsw    x8, [x8, #0x664]
  0x71a80: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71a84: ret      
  0x71a88: mov      x1, x2
  0x71a8c: adrp     x8, #0xf9000
  0x71a90: ldrsw    x8, [x8, #0x664]
  0x71a94: add      x0, x0, x8
  0x71a98: b        #0xaba14  ; objc: _objc_storeStrong
  0x71a9c: adrp     x8, #0xf9000
  0x71aa0: ldrsw    x8, [x8, #0x668]
  0x71aa4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71aa8: ret      
  0x71aac: adrp     x8, #0xf9000
  0x71ab0: ldrsw    x3, [x8, #0x668]
  0x71ab4: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setTimeView:  types=@16@0:8  imp=0x71a5c entry=0x71a64
  0x71a64: mov      x1, x2
  0x71a68: adrp     x8, #0xf9000
  0x71a6c: ldrsw    x8, [x8, #0x660]
  0x71a70: add      x0, x0, x8
  0x71a74: b        #0xaba24  ; objc: _objc_storeWeak
  0x71a78: adrp     x8, #0xf9000
  0x71a7c: ldrsw    x8, [x8, #0x664]
  0x71a80: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71a84: ret      
  0x71a88: mov      x1, x2
  0x71a8c: adrp     x8, #0xf9000
  0x71a90: ldrsw    x8, [x8, #0x664]
  0x71a94: add      x0, x0, x8
  0x71a98: b        #0xaba14  ; objc: _objc_storeStrong
  0x71a9c: adrp     x8, #0xf9000
  0x71aa0: ldrsw    x8, [x8, #0x668]
  0x71aa4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71aa8: ret      
  0x71aac: adrp     x8, #0xf9000
  0x71ab0: ldrsw    x3, [x8, #0x668]
  0x71ab4: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] state  types=@16@0:8  imp=0x71a70 entry=0x71a78
  0x71a78: adrp     x8, #0xf9000
  0x71a7c: ldrsw    x8, [x8, #0x664]
  0x71a80: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71a84: ret      
  0x71a88: mov      x1, x2
  0x71a8c: adrp     x8, #0xf9000
  0x71a90: ldrsw    x8, [x8, #0x664]
  0x71a94: add      x0, x0, x8
  0x71a98: b        #0xaba14  ; objc: _objc_storeStrong
  0x71a9c: adrp     x8, #0xf9000
  0x71aa0: ldrsw    x8, [x8, #0x668]
  0x71aa4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71aa8: ret      
  0x71aac: adrp     x8, #0xf9000
  0x71ab0: ldrsw    x3, [x8, #0x668]
  0x71ab4: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setState:  types=@16@0:8  imp=0x71a80 entry=0x71a88
  0x71a88: mov      x1, x2
  0x71a8c: adrp     x8, #0xf9000
  0x71a90: ldrsw    x8, [x8, #0x664]
  0x71a94: add      x0, x0, x8
  0x71a98: b        #0xaba14  ; objc: _objc_storeStrong
  0x71a9c: adrp     x8, #0xf9000
  0x71aa0: ldrsw    x8, [x8, #0x668]
  0x71aa4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71aa8: ret      
  0x71aac: adrp     x8, #0xf9000
  0x71ab0: ldrsw    x3, [x8, #0x668]
  0x71ab4: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] previousStyle  types=@16@0:8  imp=0x71a94 entry=0x71a9c
  0x71a9c: adrp     x8, #0xf9000
  0x71aa0: ldrsw    x8, [x8, #0x668]
  0x71aa4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71aa8: ret      
  0x71aac: adrp     x8, #0xf9000
  0x71ab0: ldrsw    x3, [x8, #0x668]
  0x71ab4: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setPreviousStyle:  types=@16@0:8  imp=0x71aa4 entry=0x71aac
  0x71aac: adrp     x8, #0xf9000
  0x71ab0: ldrsw    x3, [x8, #0x668]
  0x71ab4: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] previousProgress  types=@16@0:8  imp=0x71ab0 entry=0x71ab8
  0x71ab8: adrp     x8, #0xf9000
  0x71abc: ldrsw    x8, [x8, #0x66c]
  0x71ac0: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ac4: ret      
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setPreviousProgress:  types=@16@0:8  imp=0x71ac0 entry=0x71ac8
  0x71ac8: mov      x1, x2
  0x71acc: adrp     x8, #0xf9000
  0x71ad0: ldrsw    x8, [x8, #0x66c]
  0x71ad4: add      x0, x0, x8
  0x71ad8: b        #0xaba14  ; objc: _objc_storeStrong
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] box  types=@16@0:8  imp=0x71ad4 entry=0x71adc
  0x71adc: adrp     x8, #0xf9000
  0x71ae0: ldrsw    x8, [x8, #0x670]
  0x71ae4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71ae8: ret      
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setBox:  types=@16@0:8  imp=0x71ae4 entry=0x71aec
  0x71aec: mov      x1, x2
  0x71af0: adrp     x8, #0xf9000
  0x71af4: ldrsw    x8, [x8, #0x670]
  0x71af8: add      x0, x0, x8
  0x71afc: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] handle  types=@16@0:8  imp=0x71af8 entry=0x71b00
  0x71b00: adrp     x8, #0xf9000
  0x71b04: ldrsw    x8, [x8, #0x674]
  0x71b08: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b0c: ret      
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setHandle:  types=@16@0:8  imp=0x71b08 entry=0x71b10
  0x71b10: mov      x1, x2
  0x71b14: adrp     x8, #0xf9000
  0x71b18: ldrsw    x8, [x8, #0x674]
  0x71b1c: add      x0, x0, x8
  0x71b20: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] cancelButton  types=@16@0:8  imp=0x71b1c entry=0x71b24
  0x71b24: adrp     x8, #0xf9000
  0x71b28: ldrsw    x8, [x8, #0x678]
  0x71b2c: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b30: ret      
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setCancelButton:  types=@16@0:8  imp=0x71b2c entry=0x71b34
  0x71b34: mov      x1, x2
  0x71b38: adrp     x8, #0xf9000
  0x71b3c: ldrsw    x8, [x8, #0x678]
  0x71b40: add      x0, x0, x8
  0x71b44: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] doneButton  types=@16@0:8  imp=0x71b40 entry=0x71b48
  0x71b48: adrp     x8, #0xf9000
  0x71b4c: ldrsw    x8, [x8, #0x67c]
  0x71b50: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b54: ret      
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setDoneButton:  types=@16@0:8  imp=0x71b50 entry=0x71b58
  0x71b58: mov      x1, x2
  0x71b5c: adrp     x8, #0xf9000
  0x71b60: ldrsw    x8, [x8, #0x67c]
  0x71b64: add      x0, x0, x8
  0x71b68: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] hiddenViews  types=@16@0:8  imp=0x71b64 entry=0x71b6c
  0x71b6c: adrp     x8, #0xf9000
  0x71b70: ldrsw    x8, [x8, #0x680]
  0x71b74: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b78: ret      
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setHiddenViews:  types=@16@0:8  imp=0x71b74 entry=0x71b7c
  0x71b7c: mov      x1, x2
  0x71b80: adrp     x8, #0xf9000
  0x71b84: ldrsw    x8, [x8, #0x680]
  0x71b88: add      x0, x0, x8
  0x71b8c: b        #0xaba14  ; objc: _objc_storeStrong
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] gestures  types=@16@0:8  imp=0x71b88 entry=0x71b90
  0x71b90: adrp     x8, #0xf9000
  0x71b94: ldrsw    x8, [x8, #0x684]
  0x71b98: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x71b9c: ret      
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setGestures:  types=@16@0:8  imp=0x71b98 entry=0x71ba0
  0x71ba0: mov      x1, x2
  0x71ba4: adrp     x8, #0xf9000
  0x71ba8: ldrsw    x8, [x8, #0x684]
  0x71bac: add      x0, x0, x8
  0x71bb0: b        #0xaba14  ; objc: _objc_storeStrong
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] scrollTravel  types=d16@0:8  imp=0x71bac entry=0x71bb4
  0x71bb4: adrp     x8, #0xf9000
  0x71bb8: ldrsw    x8, [x8, #0x688]
  0x71bbc: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x71bc0: ret      
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setScrollTravel:  types=d16@0:8  imp=0x71bbc entry=0x71bc4
  0x71bc4: adrp     x8, #0xf9000
  0x71bc8: ldrsw    x8, [x8, #0x688]
  0x71bcc: str      d0, [x0, x8]
  0x71bd0: ret      
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] closing  types=B16@0:8  imp=0x71bcc entry=0x71bd4
  0x71bd4: adrp     x8, #0xf9000
  0x71bd8: ldrsw    x8, [x8, #0x68c]
  0x71bdc: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x71be0: ret      
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] setClosing:  types=B16@0:8  imp=0x71bdc entry=0x71be4
  0x71be4: adrp     x8, #0xf9000
  0x71be8: ldrsw    x8, [x8, #0x68c]
  0x71bec: strb     w2, [x0, x8]
  0x71bf0: ret      

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x71bec entry=0x71bf4
  0x71bf4: pacibsp  
  0x71bf8: stp      x20, x19, [sp, #-0x20]!
  0x71bfc: stp      x29, x30, [sp, #0x10]
  0x71c00: add      x29, sp, #0x10
  0x71c04: mov      x19, x0
  0x71c08: adrp     x8, #0xf9000
  0x71c0c: ldrsw    x8, [x8, #0x684]
  0x71c10: add      x0, x0, x8
  0x71c14: mov      x1, #0
  0x71c18: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c1c: adrp     x8, #0xf9000
  0x71c20: ldrsw    x8, [x8, #0x680]
  0x71c24: add      x0, x19, x8
  0x71c28: mov      x1, #0
  0x71c2c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c30: adrp     x8, #0xf9000
  0x71c34: ldrsw    x8, [x8, #0x67c]
  0x71c38: add      x0, x19, x8
  0x71c3c: mov      x1, #0
  0x71c40: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c44: adrp     x8, #0xf9000
  0x71c48: ldrsw    x8, [x8, #0x678]
  0x71c4c: add      x0, x19, x8
  0x71c50: mov      x1, #0
  0x71c54: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c58: adrp     x8, #0xf9000
  0x71c5c: ldrsw    x8, [x8, #0x674]
  0x71c60: add      x0, x19, x8
  0x71c64: mov      x1, #0
  0x71c68: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c6c: adrp     x8, #0xf9000
  0x71c70: ldrsw    x8, [x8, #0x670]
  0x71c74: add      x0, x19, x8
  0x71c78: mov      x1, #0
  0x71c7c: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c80: adrp     x8, #0xf9000
  0x71c84: ldrsw    x8, [x8, #0x66c]
  0x71c88: add      x0, x19, x8
  0x71c8c: mov      x1, #0
  0x71c90: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71c94: adrp     x8, #0xf9000
  0x71c98: ldrsw    x8, [x8, #0x668]
  0x71c9c: add      x0, x19, x8
  0x71ca0: mov      x1, #0
  0x71ca4: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71ca8: adrp     x8, #0xf9000
  0x71cac: ldrsw    x8, [x8, #0x664]
  0x71cb0: add      x0, x19, x8
  0x71cb4: mov      x1, #0
  0x71cb8: bl       #0xaba14  ; objc: _objc_storeStrong
  0x71cbc: adrp     x8, #0xf9000
  0x71cc0: ldrsw    x8, [x8, #0x660]
  0x71cc4: add      x0, x19, x8
  0x71cc8: ldp      x29, x30, [sp, #0x10]
  0x71ccc: ldp      x20, x19, [sp], #0x20
  0x71cd0: autibsp  
  0x71cd4: eor      x16, x30, x30, lsl #1
  0x71cd8: tbz      x16, #0x3e, #0x71ce0
  0x71cdc: brk      #0xc471
  0x71ce0: b        #0xab8b4  ; objc: _objc_destroyWeak
