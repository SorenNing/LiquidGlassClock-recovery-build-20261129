// LGClockEditorState : NSObject  instanceSize=440
//   +0x08 B                                  _installed
//   +0x09 B                                  _applying
//   +0x0a B                                  _scrollingEnabled
//   +0x0b B                                  _resizing
//   +0x0c B                                  _widgetsAtTop
//   +0x0d B                                  _widgetPickerLayout
//   +0x0e B                                  _draggingWidgets
//   +0x0f B                                  _remoteWidgetDragging
//   +0x10 B                                  _widgetShrankClock
//   +0x11 B                                  _widgetAnimating
//   +0x12 B                                  _clockAnimating
//   +0x13 B                                  _modern
//   +0x18 @"UIViewController"                _controller
//   +0x20 @"LGClockResizeHandle"             _handle
//   +0x28 @"UIView"                          _originalEmptySuperview
//   +0x30 @"UIView"                          _reticleMaterial
//   +0x38 d                                  _leadingInset
//   +0x40 d                                  _trailingInset
//   +0x48 @"UILabel"                         _cropHint
//   +0x50 @"UIPanGestureRecognizer"          _widgetPan
//   +0x58 @"UITapGestureRecognizer"          _widgetTap
//   +0x60 d                                  _widgetDragTop
//   +0x68 d                                  _widgetStartTop
//   +0x70 d                                  _widgetAnimationFrom
//   +0x78 d                                  _widgetAnimationTarget
//   +0x80 d                                  _widgetAnimationStart
//   +0x88 d                                  _widgetAnimationDuration
//   +0x90 d                                  _progress
//   +0x98 d                                  _clockAnimationFrom
//   +0xa0 d                                  _clockAnimationStart
//   +0xa8 d                                  _startProgress
//   +0xb0 d                                  _minimumHeight
//   +0xb8 d                                  _maximumHeight
//   +0xc0 @                                  _targetConfiguration
//   +0xc8 d                                  _weight
//   +0xd0 d                                  _softness
//   +0xd8 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _originalTimeFrame
//   +0xf8 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _originalInlineFrame
//   +0x118 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _originalWidgetsFrame
//   +0x138 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _originalGestureFrame
//   +0x158 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _originalMaterialFrame
//   +0x178 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _originalCropHintFrame
//   +0x198 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _widgetsFrame

// == [inst] displayProgress  types=d16@0:8  imp=0x62c54 entry=0x62c5c
  0x62c5c: pacibsp  
  0x62c60: stp      d11, d10, [sp, #-0x40]!
  0x62c64: stp      d9, d8, [sp, #0x10]
  0x62c68: stp      x20, x19, [sp, #0x20]
  0x62c6c: stp      x29, x30, [sp, #0x30]
  0x62c70: add      x29, sp, #0x30
  0x62c74: mov      x19, x0
  0x62c78: bl       #0xb9540  ; objc: widgetPickerLayout
  0x62c7c: movi     d8, #0000000000000000
  0x62c80: tbnz     w0, #0, #0x62c90
  0x62c84: mov      x0, x19
  0x62c88: bl       #0xb23e0  ; objc: progress
  0x62c8c: fmov     d8, d0
  0x62c90: mov      x0, x19
  0x62c94: bl       #0xad340  ; objc: clockAnimating
  0x62c98: cbz      w0, #0x62d04
  0x62c9c: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x62ca0: fmov     d9, d0
  0x62ca4: mov      x0, x19
  0x62ca8: bl       #0xad380  ; objc: clockAnimationStart
  0x62cac: fsub     d0, d9, d0
  0x62cb0: adrp     x8, #0xc5000
  0x62cb4: ldr      d1, [x8, #0xa10]
  0x62cb8: fdiv     d0, d0, d1
  0x62cbc: movi     d1, #0000000000000000
  0x62cc0: fmaxnm   d0, d0, d1
  0x62cc4: fmov     d9, #1.00000000
  0x62cc8: fcmp     d0, d9
  0x62ccc: fcsel    d10, d9, d0, gt
  0x62cd0: fcmp     d10, d9
  0x62cd4: b.lt     #0x62ce4
  0x62cd8: mov      x0, x19
  0x62cdc: mov      w2, #0
  0x62ce0: bl       #0xb3840  ; objc: setClockAnimating:
  0x62ce4: fsub     d9, d9, d10
  0x62ce8: mov      x0, x19
  0x62cec: bl       #0xad360  ; objc: clockAnimationFrom
  0x62cf0: fsub     d0, d0, d8
  0x62cf4: fmul     d0, d9, d0
  0x62cf8: fmul     d0, d9, d0
  0x62cfc: fmadd    d0, d0, d9, d8
  0x62d00: b        #0x62d08
  0x62d04: fmov     d0, d8
  0x62d08: ldp      x29, x30, [sp, #0x30]
  0x62d0c: ldp      x20, x19, [sp, #0x20]
  0x62d10: ldp      d9, d8, [sp, #0x10]
  0x62d14: ldp      d11, d10, [sp], #0x40
  0x62d18: retab    

// == [inst] shrinkClock  types=v16@0:8  imp=0x62d14 entry=0x62d1c
  0x62d1c: pacibsp  
  0x62d20: stp      x20, x19, [sp, #-0x20]!
  0x62d24: stp      x29, x30, [sp, #0x10]
  0x62d28: add      x29, sp, #0x10
  0x62d2c: mov      x19, x0
  0x62d30: bl       #0xae4c0  ; objc: displayProgress
  0x62d34: mov      x0, x19
  0x62d38: bl       #0xb3860  ; objc: setClockAnimationFrom:
  0x62d3c: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x62d40: mov      x0, x19
  0x62d44: bl       #0xb3880  ; objc: setClockAnimationStart:
  0x62d48: bl       #0xab3d4  ; objc: _UIAccessibilityIsReduceMotionEnabled
  0x62d4c: tbz      w0, #0, #0x62d58
  0x62d50: mov      w2, #0
  0x62d54: b        #0x62d68
  0x62d58: mov      x0, x19
  0x62d5c: bl       #0xad360  ; objc: clockAnimationFrom
  0x62d60: fcmp     d0, #0.0
  0x62d64: cset     w2, gt
  0x62d68: mov      x0, x19
  0x62d6c: bl       #0xb3840  ; objc: setClockAnimating:
  0x62d70: movi     d0, #0000000000000000
  0x62d74: mov      x0, x19
  0x62d78: bl       #0xb5e60  ; objc: setProgress:
  0x62d7c: mov      x0, x19
  0x62d80: bl       #0xb7940  ; objc: stageProgress
  0x62d84: ldp      x29, x30, [sp, #0x10]
  0x62d88: ldp      x20, x19, [sp], #0x20
  0x62d8c: autibsp  
  0x62d90: eor      x16, x30, x30, lsl #1
  0x62d94: tbz      x16, #0x3e, #0x62d9c
  0x62d98: brk      #0xc471
  0x62d9c: b        #0x62da0

// == [inst] layoutWidgetsWithDuration:  types=d16@0:8  imp=0x62e14 entry=0x62e1c
  0x62e1c: pacibsp  
  0x62e20: stp      d9, d8, [sp, #-0x30]!
  0x62e24: stp      x20, x19, [sp, #0x10]
  0x62e28: stp      x29, x30, [sp, #0x20]
  0x62e2c: add      x29, sp, #0x20
  0x62e30: fmov     d8, d0
  0x62e34: mov      x19, x0
  0x62e38: bl       #0xb9440  ; objc: widgetAnimating
  0x62e3c: cbz      w0, #0x62e70
  0x62e40: mov      x0, x19
  0x62e44: bl       #0xb9460  ; objc: widgetAnimationDuration
  0x62e48: fcmp     d0, d8
  0x62e4c: b.eq     #0x62e70
  0x62e50: mov      x0, x19
  0x62e54: bl       #0xb95e0  ; objc: widgetsFrame
  0x62e58: bl       #0xab174  ; objc: _CGRectGetMinY
  0x62e5c: mov      x0, x19
  0x62e60: bl       #0xb7360  ; objc: setWidgetAnimationFrom:
  0x62e64: bl       #0xaac94  ; objc: _CACurrentMediaTime
  0x62e68: mov      x0, x19
  0x62e6c: bl       #0xb7380  ; objc: setWidgetAnimationStart:
  0x62e70: mov      x0, x19
  0x62e74: fmov     d0, d8
  0x62e78: bl       #0xb7340  ; objc: setWidgetAnimationDuration:
  0x62e7c: mov      x0, x19
  0x62e80: bl       #0xadb60  ; objc: controller
  0x62e84: mov      x29, x29
  0x62e88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62e8c: mov      x19, x0
  0x62e90: bl       #0x62ebc
  0x62e94: mov      x0, x19
  0x62e98: bl       #0xab994  ; objc: _objc_release
  0x62e9c: ldp      x29, x30, [sp, #0x20]
  0x62ea0: ldp      x20, x19, [sp, #0x10]
  0x62ea4: ldp      d9, d8, [sp], #0x30
  0x62ea8: autibsp  
  0x62eac: eor      x16, x30, x30, lsl #1
  0x62eb0: tbz      x16, #0x3e, #0x62eb8
  0x62eb4: brk      #0xc471
  0x62eb8: b        #0x62da0

// == [inst] gestureRecognizer:shouldReceiveTouch:  types=@"NSString"16@0:8  imp=0x65334 entry=0x6533c
  0x6533c: pacibsp  
  0x65340: stp      d11, d10, [sp, #-0x60]!
  0x65344: stp      d9, d8, [sp, #0x10]
  0x65348: stp      x24, x23, [sp, #0x20]
  0x6534c: stp      x22, x21, [sp, #0x30]
  0x65350: stp      x20, x19, [sp, #0x40]
  0x65354: stp      x29, x30, [sp, #0x50]
  0x65358: add      x29, sp, #0x50
  0x6535c: mov      x20, x2
  0x65360: mov      x21, x0
  0x65364: mov      x0, x3
  0x65368: bl       #0xab9a4  ; objc: _objc_retain
  0x6536c: mov      x19, x0
  0x65370: mov      x0, x20
  0x65374: bl       #0xab9a4  ; objc: _objc_retain
  0x65378: mov      x22, x0
  0x6537c: mov      x0, x21
  0x65380: bl       #0xb95a0  ; objc: widgetTap
  0x65384: mov      x29, x29
  0x65388: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6538c: mov      x20, x0
  0x65390: mov      x0, x22
  0x65394: bl       #0xab994  ; objc: _objc_release
  0x65398: cmp      x20, x22
  0x6539c: b.eq     #0x65414
  0x653a0: mov      x0, x20
  0x653a4: bl       #0xab994  ; objc: _objc_release
  0x653a8: mov      x0, x21
  0x653ac: bl       #0xb95e0  ; objc: widgetsFrame
  0x653b0: fmov     d8, d0
  0x653b4: fmov     d9, d1
  0x653b8: fmov     d10, d2
  0x653bc: fmov     d11, d3
  0x653c0: mov      x0, x21
  0x653c4: bl       #0xadb60  ; objc: controller
  0x653c8: mov      x29, x29
  0x653cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x653d0: mov      x20, x0
  0x653d4: bl       #0xb9240  ; objc: view
  0x653d8: mov      x29, x29
  0x653dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x653e0: mov      x22, x0
  0x653e4: mov      x0, x19
  0x653e8: mov      x2, x22
  0x653ec: bl       #0xb0dc0  ; objc: locationInView:
  0x653f0: fmov     d4, d0
  0x653f4: fmov     d5, d1
  0x653f8: fmov     d0, d8
  0x653fc: fmov     d1, d9
  0x65400: fmov     d2, d10
  0x65404: fmov     d3, d11
  0x65408: bl       #0xab0e4  ; objc: _CGRectContainsPoint
  0x6540c: mov      x21, x0
  0x65410: b        #0x65438
  0x65414: mov      x0, x21
  0x65418: bl       #0xadb60  ; objc: controller
  0x6541c: mov      x29, x29
  0x65420: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65424: mov      x22, x0
  0x65428: bl       #0xaede0  ; objc: focusedComplicationElement
  0x6542c: cmp      x0, #2
  0x65430: b.ne     #0x65470
  0x65434: mov      w21, #0
  0x65438: mov      x0, x22
  0x6543c: bl       #0xab994  ; objc: _objc_release
  0x65440: mov      x0, x20
  0x65444: bl       #0xab994  ; objc: _objc_release
  0x65448: mov      x0, x19
  0x6544c: bl       #0xab994  ; objc: _objc_release
  0x65450: mov      x0, x21
  0x65454: ldp      x29, x30, [sp, #0x50]
  0x65458: ldp      x20, x19, [sp, #0x40]
  0x6545c: ldp      x22, x21, [sp, #0x30]
  0x65460: ldp      x24, x23, [sp, #0x20]
  0x65464: ldp      d9, d8, [sp, #0x10]
  0x65468: ldp      d11, d10, [sp], #0x60
  0x6546c: retab    
  0x65470: mov      x0, x21
  0x65474: bl       #0xadb60  ; objc: controller
  0x65478: mov      x29, x29
  0x6547c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65480: mov      x23, x0
  0x65484: bl       #0xb03a0  ; objc: isPresentingModalViewController
  0x65488: mov      x24, x0
  0x6548c: mov      x0, x23
  0x65490: bl       #0xab994  ; objc: _objc_release
  0x65494: mov      x0, x22
  0x65498: bl       #0xab994  ; objc: _objc_release
  0x6549c: mov      x0, x20
  0x654a0: bl       #0xab994  ; objc: _objc_release
  0x654a4: tbz      w24, #0, #0x653a8
  0x654a8: mov      w21, #0
  0x654ac: b        #0x65448

// == [inst] gestureRecognizerShouldBegin:  types=#16@0:8  imp=0x654a8 entry=0x654b0
  0x654b0: pacibsp  
  0x654b4: stp      d9, d8, [sp, #-0x40]!
  0x654b8: stp      x22, x21, [sp, #0x10]
  0x654bc: stp      x20, x19, [sp, #0x20]
  0x654c0: stp      x29, x30, [sp, #0x30]
  0x654c4: add      x29, sp, #0x30
  0x654c8: mov      x20, x0
  0x654cc: mov      x0, x2
  0x654d0: bl       #0xab9a4  ; objc: _objc_retain
  0x654d4: mov      x19, x0
  0x654d8: mov      x0, x20
  0x654dc: bl       #0xb95a0  ; objc: widgetTap
  0x654e0: mov      x29, x29
  0x654e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x654e8: mov      x21, x0
  0x654ec: bl       #0xab994  ; objc: _objc_release
  0x654f0: mov      x0, x20
  0x654f4: cmp      x21, x19
  0x654f8: b.eq     #0x65560
  0x654fc: bl       #0xadb60  ; objc: controller
  0x65500: mov      x29, x29
  0x65504: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65508: mov      x21, x0
  0x6550c: bl       #0xb9240  ; objc: view
  0x65510: mov      x29, x29
  0x65514: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65518: mov      x22, x0
  0x6551c: mov      x0, x19
  0x65520: mov      x2, x22
  0x65524: bl       #0xb9180  ; objc: velocityInView:
  0x65528: fmov     d8, d0
  0x6552c: fmov     d9, d1
  0x65530: mov      x0, x22
  0x65534: bl       #0xab994  ; objc: _objc_release
  0x65538: mov      x0, x21
  0x6553c: bl       #0xab994  ; objc: _objc_release
  0x65540: mov      x0, x20
  0x65544: bl       #0xb2bc0  ; objc: resizing
  0x65548: fabs     d0, d9
  0x6554c: fabs     d1, d8
  0x65550: fcmp     d0, d1
  0x65554: cset     w8, gt
  0x65558: bic      w20, w8, w0
  0x6555c: b        #0x6557c
  0x65560: bl       #0xb2bc0  ; objc: resizing
  0x65564: tbz      w0, #0, #0x65570
  0x65568: mov      w20, #0
  0x6556c: b        #0x6557c
  0x65570: mov      x0, x20
  0x65574: bl       #0xae740  ; objc: draggingWidgets
  0x65578: eor      w20, w0, #1
  0x6557c: mov      x0, x19
  0x65580: bl       #0xab994  ; objc: _objc_release
  0x65584: mov      x0, x20
  0x65588: ldp      x29, x30, [sp, #0x30]
  0x6558c: ldp      x20, x19, [sp, #0x20]
  0x65590: ldp      x22, x21, [sp, #0x10]
  0x65594: ldp      d9, d8, [sp], #0x40
  0x65598: retab    

// == [inst] tapWidgets:  types=@16@0:8  imp=0x65594 entry=0x6559c
  0x6559c: pacibsp  
  0x655a0: stp      x29, x30, [sp, #-0x10]!
  0x655a4: mov      x29, sp
  0x655a8: mov      x0, x2
  0x655ac: bl       #0xb7b00  ; objc: state
  0x655b0: cmp      x0, #3
  0x655b4: b.ne     #0x655e8
  0x655b8: adrp     x0, #0xe3000
  0x655bc: add      x0, x0, #0xdc8  ; CFSTR "Clock"
  0x655c0: bl       #0x9cf1c  ; -> _lgHostEnabled
  0x655c4: cbz      w0, #0x655e8
  0x655c8: adrp     x0, #0xc2000
  0x655cc: add      x0, x0, #0xbb4  ; "dylv.liquidass.clock.widget-add"
  0x655d0: ldp      x29, x30, [sp], #0x10
  0x655d4: autibsp  
  0x655d8: eor      x16, x30, x30, lsl #1
  0x655dc: tbz      x16, #0x3e, #0x655e4
  0x655e0: brk      #0xc471
  0x655e4: b        #0xab7f4  ; objc: _notify_post
  0x655e8: ldp      x29, x30, [sp], #0x10
  0x655ec: retab    

// == [inst] dragWidgets:  types=@16@0:8  imp=0x655e8 entry=0x655f0
  0x655f0: pacibsp  
  0x655f4: stp      d9, d8, [sp, #-0x50]!
  0x655f8: stp      x24, x23, [sp, #0x10]
  0x655fc: stp      x22, x21, [sp, #0x20]
  0x65600: stp      x20, x19, [sp, #0x30]
  0x65604: stp      x29, x30, [sp, #0x40]
  0x65608: add      x29, sp, #0x40
  0x6560c: mov      x19, x0
  0x65610: mov      x0, x2
  0x65614: bl       #0xab9a4  ; objc: _objc_retain
  0x65618: mov      x20, x0
  0x6561c: bl       #0xb7b00  ; objc: state
  0x65620: mov      x21, x0
  0x65624: mov      x0, x19
  0x65628: bl       #0xadb60  ; objc: controller
  0x6562c: mov      x29, x29
  0x65630: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65634: mov      x22, x0
  0x65638: bl       #0xb9240  ; objc: view
  0x6563c: mov      x29, x29
  0x65640: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65644: mov      x23, x0
  0x65648: mov      x0, x20
  0x6564c: mov      x2, x23
  0x65650: bl       #0xb89e0  ; objc: translationInView:
  0x65654: fmov     d8, d1
  0x65658: mov      x0, x20
  0x6565c: bl       #0xab994  ; objc: _objc_release
  0x65660: mov      x0, x19
  0x65664: mov      x2, x21
  0x65668: fmov     d0, d8
  0x6566c: bl       #0xae700  ; objc: dragWidgetsWithState:translation:
  0x65670: mov      x0, x23
  0x65674: bl       #0xab994  ; objc: _objc_release
  0x65678: mov      x0, x22
  0x6567c: ldp      x29, x30, [sp, #0x40]
  0x65680: ldp      x20, x19, [sp, #0x30]
  0x65684: ldp      x22, x21, [sp, #0x20]
  0x65688: ldp      x24, x23, [sp, #0x10]
  0x6568c: ldp      d9, d8, [sp], #0x50
  0x65690: autibsp  
  0x65694: eor      x16, x30, x30, lsl #1
  0x65698: tbz      x16, #0x3e, #0x656a0
  0x6569c: brk      #0xc471
  0x656a0: b        #0xab994  ; objc: _objc_release

// == [inst] dragWidgetsWithState:translation:  types=None  imp=0x6569c entry=0x656a4
  0x656a4: pacibsp  
  0x656a8: stp      d9, d8, [sp, #-0x40]!
  0x656ac: stp      x22, x21, [sp, #0x10]
  0x656b0: stp      x20, x19, [sp, #0x20]
  0x656b4: stp      x29, x30, [sp, #0x30]
  0x656b8: add      x29, sp, #0x30
  0x656bc: fmov     d8, d0
  0x656c0: mov      x21, x2
  0x656c4: mov      x20, x0
  0x656c8: bl       #0xadb60  ; objc: controller
  0x656cc: mov      x29, x29
  0x656d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x656d4: mov      x19, x0
  0x656d8: cbz      x0, #0x65880
  0x656dc: cmp      x21, #1
  0x656e0: b.ne     #0x65760
  0x656e4: mov      x0, x20
  0x656e8: mov      w2, #1
  0x656ec: bl       #0xb4200  ; objc: setDraggingWidgets:
  0x656f0: mov      x0, x20
  0x656f4: mov      w2, #0
  0x656f8: bl       #0xb7420  ; objc: setWidgetShrankClock:
  0x656fc: mov      x0, x20
  0x65700: bl       #0xb95e0  ; objc: widgetsFrame
  0x65704: bl       #0xab174  ; objc: _CGRectGetMinY
  0x65708: mov      x0, x20
  0x6570c: bl       #0xb7440  ; objc: setWidgetStartTop:
  0x65710: mov      x0, x19
  0x65714: bl       #0xb2e80  ; objc: scrollView
  0x65718: mov      x29, x29
  0x6571c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65720: mov      x22, x0
  0x65724: bl       #0xb03e0  ; objc: isScrollEnabled
  0x65728: mov      x2, x0
  0x6572c: mov      x0, x20
  0x65730: bl       #0xb6360  ; objc: setScrollingEnabled:
  0x65734: mov      x0, x22
  0x65738: bl       #0xab994  ; objc: _objc_release
  0x6573c: mov      x0, x19
  0x65740: bl       #0xb2e80  ; objc: scrollView
  0x65744: mov      x29, x29
  0x65748: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6574c: mov      x22, x0
  0x65750: mov      w2, #0
  0x65754: bl       #0xb6320  ; objc: setScrollEnabled:
  0x65758: mov      x0, x22
  0x6575c: bl       #0xab994  ; objc: _objc_release
  0x65760: mov      x0, x20
  0x65764: bl       #0xb9580  ; objc: widgetStartTop
  0x65768: fadd     d0, d0, d8
  0x6576c: mov      x0, x20
  0x65770: bl       #0xb73c0  ; objc: setWidgetDragTop:
  0x65774: sub      x8, x21, #3
  0x65778: cmp      x8, #1
  0x6577c: b.hi     #0x657f4
  0x65780: cmp      x21, #4
  0x65784: b.eq     #0x657ac
  0x65788: fabs     d0, d8
  0x6578c: mov      x8, #0x4040000000000000
  0x65790: fmov     d1, x8
  0x65794: fcmp     d0, d1
  0x65798: b.lt     #0x657ac
  0x6579c: fcmp     d8, #0.0
  0x657a0: cset     w2, mi
  0x657a4: mov      x0, x20
  0x657a8: bl       #0xb7480  ; objc: setWidgetsAtTop:
  0x657ac: mov      x0, x20
  0x657b0: bl       #0xb12c0  ; objc: modern
  0x657b4: cbz      w0, #0x65800
  0x657b8: mov      x0, x20
  0x657bc: bl       #0xb95c0  ; objc: widgetsAtTop
  0x657c0: cmp      x21, #4
  0x657c4: b.eq     #0x65800
  0x657c8: cbz      w0, #0x65800
  0x657cc: mov      x0, x20
  0x657d0: bl       #0xb23e0  ; objc: progress
  0x657d4: fcmp     d0, #0.0
  0x657d8: b.le     #0x657e4
  0x657dc: mov      x0, x20
  0x657e0: bl       #0xb76e0  ; objc: shrinkClock
  0x657e4: mov      x0, x20
  0x657e8: mov      w2, #1
  0x657ec: bl       #0xb7420  ; objc: setWidgetShrankClock:
  0x657f0: b        #0x65808
  0x657f4: adrp     x8, #0xc6000
  0x657f8: ldr      d0, [x8, #0x470]
  0x657fc: b        #0x65874
  0x65800: cmp      x21, #3
  0x65804: b.ne     #0x6581c
  0x65808: mov      x0, x20
  0x6580c: bl       #0xb7960  ; objc: stageWidgetPosition
  0x65810: mov      x0, x20
  0x65814: bl       #0xb9560  ; objc: widgetShrankClock
  0x65818: b        #0x65828
  0x6581c: mov      x0, x20
  0x65820: bl       #0xb9560  ; objc: widgetShrankClock
  0x65824: cbz      w0, #0x65830
  0x65828: mov      x0, x20
  0x6582c: bl       #0xb1e40  ; objc: persistProgress
  0x65830: mov      x0, x20
  0x65834: mov      w2, #0
  0x65838: bl       #0xb4200  ; objc: setDraggingWidgets:
  0x6583c: mov      x0, x20
  0x65840: bl       #0xb2ea0  ; objc: scrollingEnabled
  0x65844: mov      x21, x0
  0x65848: mov      x0, x19
  0x6584c: bl       #0xb2e80  ; objc: scrollView
  0x65850: mov      x29, x29
  0x65854: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65858: mov      x22, x0
  0x6585c: mov      x2, x21
  0x65860: bl       #0xb6320  ; objc: setScrollEnabled:
  0x65864: mov      x0, x22
  0x65868: bl       #0xab994  ; objc: _objc_release
  0x6586c: adrp     x8, #0xc5000
  0x65870: ldr      d0, [x8, #0xa10]
  0x65874: mov      x0, x20
  0x65878: bl       #0xb07a0  ; objc: layoutWidgetsWithDuration:
  0x6587c: bl       #0x62da0
  0x65880: mov      x0, x19
  0x65884: ldp      x29, x30, [sp, #0x30]
  0x65888: ldp      x20, x19, [sp, #0x20]
  0x6588c: ldp      x22, x21, [sp, #0x10]
  0x65890: ldp      d9, d8, [sp], #0x40
  0x65894: autibsp  
  0x65898: eor      x16, x30, x30, lsl #1
  0x6589c: tbz      x16, #0x3e, #0x658a4
  0x658a0: brk      #0xc471
  0x658a4: b        #0xab994  ; objc: _objc_release

// == [inst] persistProgress  types=v16@0:8  imp=0x658a0 entry=0x658a8
  0x658a8: pacibsp  
  0x658ac: sub      sp, sp, #0x70
  0x658b0: stp      x24, x23, [sp, #0x30]
  0x658b4: stp      x22, x21, [sp, #0x40]
  0x658b8: stp      x20, x19, [sp, #0x50]
  0x658bc: stp      x29, x30, [sp, #0x60]
  0x658c0: add      x29, sp, #0x60
  0x658c4: mov      x21, x0
  0x658c8: bl       #0xb83c0  ; objc: targetConfiguration
  0x658cc: mov      x29, x29
  0x658d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x658d4: mov      x19, x0
  0x658d8: adrp     x8, #0xf8000
  0x658dc: ldr      x1, [x8, #0x3b8]  ; sel "storeUserInfo:error:"
  0x658e0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x658e4: tbz      w0, #0, #0x65a0c
  0x658e8: str      xzr, [sp, #0x28]
  0x658ec: add      x2, sp, #0x28
  0x658f0: mov      x0, x19
  0x658f4: bl       #0xb0ce0  ; objc: loadUserInfoWithError:
  0x658f8: mov      x29, x29
  0x658fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65900: mov      x20, x0
  0x65904: ldr      x0, [sp, #0x28]
  0x65908: bl       #0xab9a4  ; objc: _objc_retain
  0x6590c: mov      x22, x0
  0x65910: cbz      x0, #0x65990
  0x65914: mov      x0, x22
  0x65918: bl       #0xae5c0  ; objc: domain
  0x6591c: mov      x29, x29
  0x65920: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65924: mov      x23, x0
  0x65928: adrp     x8, #0xdc000
  0x6592c: ldr      x8, [x8, #0x7b0]  ; classref _NSCocoaErrorDomain
  0x65930: ldr      x2, [x8]
  0x65934: bl       #0xb01e0  ; objc: isEqualToString:
  0x65938: tbz      w0, #0, #0x65958
  0x6593c: mov      x0, x22
  0x65940: bl       #0xad3e0  ; objc: code
  0x65944: cmp      x0, #0x104
  0x65948: b.ne     #0x65974
  0x6594c: mov      x0, x23
  0x65950: bl       #0xab994  ; objc: _objc_release
  0x65954: b        #0x65990
  0x65958: mov      x0, x23
  0x6595c: bl       #0xab994  ; objc: _objc_release
  0x65960: str      x22, [sp]
  0x65964: adrp     x0, #0xe3000
  0x65968: add      x0, x0, #0xde8  ; CFSTR "[ClockPoster] cannot read target user info: %@"
  0x6596c: bl       #0xa9604  ; -> _LGLog
  0x65970: b        #0x659fc
  0x65974: mov      x0, x22
  0x65978: bl       #0xad3e0  ; objc: code
  0x6597c: mov      x24, x0
  0x65980: mov      x0, x23
  0x65984: bl       #0xab994  ; objc: _objc_release
  0x65988: cmp      x24, #4
  0x6598c: b.ne     #0x65960
  0x65990: cbz      x20, #0x659b0
  0x65994: adrp     x8, #0xf8000
  0x65998: ldr      x0, [x8, #0xd50]  ; classref NSDictionary
  0x6599c: bl       #0xab954  ; objc: _objc_opt_class
  0x659a0: mov      x1, x0
  0x659a4: mov      x0, x20
  0x659a8: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x659ac: tbz      w0, #0, #0x659fc
  0x659b0: str      x22, [sp, #0x20]
  0x659b4: add      x3, sp, #0x20
  0x659b8: mov      x0, x19
  0x659bc: mov      x2, x20
  0x659c0: bl       #0xb7ce0  ; objc: storeUserInfo:error:
  0x659c4: mov      x23, x0
  0x659c8: ldr      x0, [sp, #0x20]
  0x659cc: bl       #0xab9a4  ; objc: _objc_retain
  0x659d0: mov      x24, x0
  0x659d4: mov      x0, x22
  0x659d8: bl       #0xab994  ; objc: _objc_release
  0x659dc: mov      x0, x21
  0x659e0: bl       #0xb23e0  ; objc: progress
  0x659e4: stp      x23, x24, [sp, #8]
  0x659e8: str      d0, [sp]
  0x659ec: adrp     x0, #0xe3000
  0x659f0: add      x0, x0, #0xe08  ; CFSTR "[ClockPoster] staged target progress=%.4f success=%d error=%@"
  0x659f4: bl       #0xa9604  ; -> _LGLog
  0x659f8: mov      x22, x24
  0x659fc: mov      x0, x20
  0x65a00: bl       #0xab994  ; objc: _objc_release
  0x65a04: mov      x0, x22
  0x65a08: bl       #0xab994  ; objc: _objc_release
  0x65a0c: mov      x0, x19
  0x65a10: bl       #0xab994  ; objc: _objc_release
  0x65a14: ldp      x29, x30, [sp, #0x60]
  0x65a18: ldp      x20, x19, [sp, #0x50]
  0x65a1c: ldp      x22, x21, [sp, #0x40]
  0x65a20: ldp      x24, x23, [sp, #0x30]
  0x65a24: add      sp, sp, #0x70
  0x65a28: retab    

// == [inst] stageProgress  types=v16@0:8  imp=0x65a24 entry=0x65a2c
  0x65a2c: pacibsp  
  0x65a30: sub      sp, sp, #0x80
  0x65a34: stp      x24, x23, [sp, #0x40]
  0x65a38: stp      x22, x21, [sp, #0x50]
  0x65a3c: stp      x20, x19, [sp, #0x60]
  0x65a40: stp      x29, x30, [sp, #0x70]
  0x65a44: add      x29, sp, #0x70
  0x65a48: mov      x19, x0
  0x65a4c: adrp     x8, #0xdc000
  0x65a50: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x65a54: ldr      x8, [x8]
  0x65a58: str      x8, [sp, #0x38]
  0x65a5c: bl       #0xb12c0  ; objc: modern
  0x65a60: cbz      w0, #0x65aa8
  0x65a64: mov      x0, x19
  0x65a68: bl       #0xb23e0  ; objc: progress
  0x65a6c: fcmp     d0, #0.0
  0x65a70: b.le     #0x65aa8
  0x65a74: mov      x0, x19
  0x65a78: mov      w2, #0
  0x65a7c: bl       #0xb3840  ; objc: setClockAnimating:
  0x65a80: mov      x0, x19
  0x65a84: bl       #0xb95c0  ; objc: widgetsAtTop
  0x65a88: cbz      w0, #0x65aa8
  0x65a8c: mov      x0, x19
  0x65a90: mov      w2, #0
  0x65a94: bl       #0xb7480  ; objc: setWidgetsAtTop:
  0x65a98: adrp     x8, #0xc5000
  0x65a9c: ldr      d0, [x8, #0xa10]
  0x65aa0: mov      x0, x19
  0x65aa4: bl       #0xb07a0  ; objc: layoutWidgetsWithDuration:
  0x65aa8: mov      x0, x19
  0x65aac: bl       #0xb83c0  ; objc: targetConfiguration
  0x65ab0: mov      x29, x29
  0x65ab4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65ab8: mov      x20, x0
  0x65abc: bl       #0xab994  ; objc: _objc_release
  0x65ac0: cbz      x20, #0x65c54
  0x65ac4: mov      x0, x19
  0x65ac8: bl       #0xb83c0  ; objc: targetConfiguration
  0x65acc: mov      x29, x29
  0x65ad0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65ad4: mov      x20, x0
  0x65ad8: adrp     x8, #0xfb000
  0x65adc: ldr      x21, [x8, #0x178]  ; sel "x�"
  0x65ae0: adrp     x23, #0xf8000
  0x65ae4: ldr      x22, [x23, #0xd08]  ; classref NSNumber
  0x65ae8: mov      x0, x19
  0x65aec: bl       #0xb23e0  ; objc: progress
  0x65af0: mov      x0, x22
  0x65af4: bl       #0xb16a0  ; objc: numberWithDouble:
  0x65af8: mov      x29, x29
  0x65afc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65b00: mov      x22, x0
  0x65b04: mov      x0, x20
  0x65b08: mov      x1, x21
  0x65b0c: mov      x2, x22
  0x65b10: mov      w3, #1
  0x65b14: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x65b18: mov      x0, x22
  0x65b1c: bl       #0xab994  ; objc: _objc_release
  0x65b20: mov      x0, x20
  0x65b24: bl       #0xab994  ; objc: _objc_release
  0x65b28: adrp     x8, #0xe3000
  0x65b2c: add      x8, x8, #0xe28  ; CFSTR "modern"
  0x65b30: str      x8, [sp, #8]
  0x65b34: ldr      x20, [x23, #0xd08]
  0x65b38: mov      x0, x19
  0x65b3c: bl       #0xb12c0  ; objc: modern
  0x65b40: mov      x2, x0
  0x65b44: mov      x0, x20
  0x65b48: bl       #0xb1680  ; objc: numberWithBool:
  0x65b4c: mov      x29, x29
  0x65b50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65b54: mov      x21, x0
  0x65b58: str      x0, [sp, #0x20]
  0x65b5c: adrp     x8, #0xe3000
  0x65b60: add      x8, x8, #0xe48  ; CFSTR "weight"
  0x65b64: str      x8, [sp, #0x10]
  0x65b68: ldr      x20, [x23, #0xd08]
  0x65b6c: mov      x0, x19
  0x65b70: bl       #0xb9380  ; objc: weight
  0x65b74: mov      x0, x20
  0x65b78: bl       #0xb16a0  ; objc: numberWithDouble:
  0x65b7c: mov      x29, x29
  0x65b80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65b84: mov      x22, x0
  0x65b88: str      x0, [sp, #0x28]
  0x65b8c: adrp     x8, #0xe3000
  0x65b90: add      x8, x8, #0xe68  ; CFSTR "softness"
  0x65b94: str      x8, [sp, #0x18]
  0x65b98: ldr      x20, [x23, #0xd08]
  0x65b9c: mov      x0, x19
  0x65ba0: bl       #0xb77a0  ; objc: softness
  0x65ba4: mov      x0, x20
  0x65ba8: bl       #0xb16a0  ; objc: numberWithDouble:
  0x65bac: mov      x29, x29
  0x65bb0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65bb4: mov      x23, x0
  0x65bb8: str      x0, [sp, #0x30]
  0x65bbc: adrp     x8, #0xf8000
  0x65bc0: ldr      x0, [x8, #0xd50]  ; classref NSDictionary
  0x65bc4: add      x2, sp, #0x20
  0x65bc8: add      x3, sp, #8
  0x65bcc: mov      w4, #3
  0x65bd0: bl       #0xae3a0  ; objc: dictionaryWithObjects:forKeys:count:
  0x65bd4: mov      x29, x29
  0x65bd8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65bdc: mov      x20, x0
  0x65be0: mov      x0, x23
  0x65be4: bl       #0xab994  ; objc: _objc_release
  0x65be8: mov      x0, x22
  0x65bec: bl       #0xab994  ; objc: _objc_release
  0x65bf0: mov      x0, x21
  0x65bf4: bl       #0xab994  ; objc: _objc_release
  0x65bf8: mov      x0, x20
  0x65bfc: bl       #0x65c90
  0x65c00: mov      x29, x29
  0x65c04: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65c08: mov      x21, x0
  0x65c0c: bl       #0xab994  ; objc: _objc_release
  0x65c10: cbz      x21, #0x65c84
  0x65c14: mov      x0, x19
  0x65c18: bl       #0xb83c0  ; objc: targetConfiguration
  0x65c1c: mov      x29, x29
  0x65c20: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65c24: mov      x21, x0
  0x65c28: adrp     x8, #0xfb000
  0x65c2c: ldr      x1, [x8, #0x180]
  0x65c30: mov      x2, x20
  0x65c34: mov      w3, #3
  0x65c38: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x65c3c: mov      x0, x21
  0x65c40: bl       #0xab994  ; objc: _objc_release
  0x65c44: mov      x0, x19
  0x65c48: bl       #0xb7960  ; objc: stageWidgetPosition
  0x65c4c: mov      x0, x20
  0x65c50: bl       #0xab994  ; objc: _objc_release
  0x65c54: ldr      x8, [sp, #0x38]
  0x65c58: adrp     x9, #0xdc000
  0x65c5c: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x65c60: ldr      x9, [x9]
  0x65c64: cmp      x9, x8
  0x65c68: b.ne     #0x65c8c
  0x65c6c: ldp      x29, x30, [sp, #0x70]
  0x65c70: ldp      x20, x19, [sp, #0x60]
  0x65c74: ldp      x22, x21, [sp, #0x50]
  0x65c78: ldp      x24, x23, [sp, #0x40]
  0x65c7c: add      sp, sp, #0x80
  0x65c80: retab    
  0x65c84: bl       #0xaa89c
  0x65c88: b        #0x65c14
  0x65c8c: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] stageWidgetPosition  types=v16@0:8  imp=0x65f20 entry=0x65f28
  0x65f28: pacibsp  
  0x65f2c: stp      x22, x21, [sp, #-0x30]!
  0x65f30: stp      x20, x19, [sp, #0x10]
  0x65f34: stp      x29, x30, [sp, #0x20]
  0x65f38: add      x29, sp, #0x20
  0x65f3c: mov      x19, x0
  0x65f40: bl       #0xb83c0  ; objc: targetConfiguration
  0x65f44: mov      x29, x29
  0x65f48: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65f4c: mov      x20, x0
  0x65f50: bl       #0xab994  ; objc: _objc_release
  0x65f54: cbz      x20, #0x66038
  0x65f58: mov      x0, x19
  0x65f5c: bl       #0xb83c0  ; objc: targetConfiguration
  0x65f60: mov      x29, x29
  0x65f64: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65f68: mov      x20, x0
  0x65f6c: adrp     x8, #0xfb000
  0x65f70: ldr      x21, [x8, #0x188]
  0x65f74: adrp     x8, #0xf8000
  0x65f78: ldr      x22, [x8, #0xd08]  ; classref NSNumber
  0x65f7c: mov      x0, x19
  0x65f80: bl       #0xb95c0  ; objc: widgetsAtTop
  0x65f84: mov      x2, x0
  0x65f88: mov      x0, x22
  0x65f8c: bl       #0xb1680  ; objc: numberWithBool:
  0x65f90: mov      x29, x29
  0x65f94: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65f98: mov      x22, x0
  0x65f9c: mov      x0, x20
  0x65fa0: mov      x1, x21
  0x65fa4: mov      x2, x22
  0x65fa8: mov      w3, #1
  0x65fac: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x65fb0: mov      x0, x22
  0x65fb4: bl       #0xab994  ; objc: _objc_release
  0x65fb8: mov      x0, x20
  0x65fbc: bl       #0xab994  ; objc: _objc_release
  0x65fc0: mov      x0, x19
  0x65fc4: bl       #0xadb60  ; objc: controller
  0x65fc8: mov      x29, x29
  0x65fcc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65fd0: mov      x20, x0
  0x65fd4: adrp     x1, #0xc1000
  0x65fd8: add      x1, x1, #0xeb0  ; "_editor"
  0x65fdc: bl       #0x66048
  0x65fe0: mov      x29, x29
  0x65fe4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x65fe8: mov      x19, x0
  0x65fec: mov      x0, x20
  0x65ff0: bl       #0xab994  ; objc: _objc_release
  0x65ff4: adrp     x8, #0xf7000
  0x65ff8: ldr      x1, [x8, #0x6c0]  ; sel "setHasUpdatedLookProperties:"
  0x65ffc: mov      x0, x19
  0x66000: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x66004: tbz      w0, #0, #0x66014
  0x66008: mov      x0, x19
  0x6600c: mov      w2, #1
  0x66010: bl       #0xb4900  ; objc: setHasUpdatedLookProperties:
  0x66014: mov      x0, x19
  0x66018: ldp      x29, x30, [sp, #0x20]
  0x6601c: ldp      x20, x19, [sp, #0x10]
  0x66020: ldp      x22, x21, [sp], #0x30
  0x66024: autibsp  
  0x66028: eor      x16, x30, x30, lsl #1
  0x6602c: tbz      x16, #0x3e, #0x66034
  0x66030: brk      #0xc471
  0x66034: b        #0xab994  ; objc: _objc_release
  0x66038: ldp      x29, x30, [sp, #0x20]
  0x6603c: ldp      x20, x19, [sp, #0x10]
  0x66040: ldp      x22, x21, [sp], #0x30
  0x66044: retab    

// == [inst] drag:  types=@16@0:8  imp=0x660bc entry=0x660c4
  0x660c4: pacibsp  
  0x660c8: stp      d11, d10, [sp, #-0x60]!
  0x660cc: stp      d9, d8, [sp, #0x10]
  0x660d0: stp      x24, x23, [sp, #0x20]
  0x660d4: stp      x22, x21, [sp, #0x30]
  0x660d8: stp      x20, x19, [sp, #0x40]
  0x660dc: stp      x29, x30, [sp, #0x50]
  0x660e0: add      x29, sp, #0x50
  0x660e4: mov      x21, x0
  0x660e8: mov      x0, x2
  0x660ec: bl       #0xab9a4  ; objc: _objc_retain
  0x660f0: mov      x19, x0
  0x660f4: mov      x0, x21
  0x660f8: bl       #0xadb60  ; objc: controller
  0x660fc: mov      x29, x29
  0x66100: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66104: mov      x20, x0
  0x66108: cbz      x0, #0x66294
  0x6610c: mov      x0, x19
  0x66110: bl       #0xb7b00  ; objc: state
  0x66114: cmp      x0, #1
  0x66118: b.ne     #0x661a4
  0x6611c: mov      x0, x21
  0x66120: mov      w2, #1
  0x66124: bl       #0xb61e0  ; objc: setResizing:
  0x66128: mov      x0, x21
  0x6612c: bl       #0xae4c0  ; objc: displayProgress
  0x66130: mov      x0, x21
  0x66134: bl       #0xb5e60  ; objc: setProgress:
  0x66138: mov      x0, x21
  0x6613c: mov      w2, #0
  0x66140: bl       #0xb3840  ; objc: setClockAnimating:
  0x66144: mov      x0, x21
  0x66148: bl       #0xb23e0  ; objc: progress
  0x6614c: mov      x0, x21
  0x66150: bl       #0xb67e0  ; objc: setStartProgress:
  0x66154: mov      x0, x20
  0x66158: bl       #0xb2e80  ; objc: scrollView
  0x6615c: mov      x29, x29
  0x66160: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66164: mov      x22, x0
  0x66168: bl       #0xb03e0  ; objc: isScrollEnabled
  0x6616c: mov      x2, x0
  0x66170: mov      x0, x21
  0x66174: bl       #0xb6360  ; objc: setScrollingEnabled:
  0x66178: mov      x0, x22
  0x6617c: bl       #0xab994  ; objc: _objc_release
  0x66180: mov      x0, x20
  0x66184: bl       #0xb2e80  ; objc: scrollView
  0x66188: mov      x29, x29
  0x6618c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x66190: mov      x22, x0
  0x66194: mov      w2, #0
  0x66198: bl       #0xb6320  ; objc: setScrollEnabled:
  0x6619c: mov      x0, x22
  0x661a0: bl       #0xab994  ; objc: _objc_release
  0x661a4: mov      x0, x20
  0x661a8: bl       #0xb9240  ; objc: view
  0x661ac: mov      x29, x29
  0x661b0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x661b4: mov      x22, x0
  0x661b8: mov      x0, x19
  0x661bc: mov      x2, x22
  0x661c0: bl       #0xb89e0  ; objc: translationInView:
  0x661c4: fmov     d8, d1
  0x661c8: mov      x0, x22
  0x661cc: bl       #0xab994  ; objc: _objc_release
  0x661d0: mov      x0, x21
  0x661d4: bl       #0xb7a40  ; objc: startProgress
  0x661d8: fmov     d9, d0
  0x661dc: mov      x0, x21
  0x661e0: bl       #0xb10a0  ; objc: maximumHeight
  0x661e4: fmov     d10, d0
  0x661e8: mov      x0, x21
  0x661ec: bl       #0xb11e0  ; objc: minimumHeight
  0x661f0: fsub     d0, d10, d0
  0x661f4: fmov     d1, #1.00000000
  0x661f8: fmaxnm   d0, d0, d1
  0x661fc: fdiv     d0, d8, d0
  0x66200: fadd     d0, d9, d0
  0x66204: movi     d2, #0000000000000000
  0x66208: fmaxnm   d0, d0, d2
  0x6620c: fcmp     d0, d1
  0x66210: fcsel    d0, d1, d0, gt
  0x66214: mov      x0, x21
  0x66218: bl       #0xb5e60  ; objc: setProgress:
  0x6621c: mov      x0, x21
  0x66220: bl       #0xb7940  ; objc: stageProgress
  0x66224: mov      x0, x19
  0x66228: bl       #0xb7b00  ; objc: state
  0x6622c: cmp      x0, #3
  0x66230: b.eq     #0x66244
  0x66234: mov      x0, x19
  0x66238: bl       #0xb7b00  ; objc: state
  0x6623c: cmp      x0, #4
  0x66240: b.ne     #0x66288
  0x66244: mov      x0, x21
  0x66248: mov      w2, #0
  0x6624c: bl       #0xb61e0  ; objc: setResizing:
  0x66250: mov      x0, x21
  0x66254: bl       #0xb2ea0  ; objc: scrollingEnabled
  0x66258: mov      x22, x0
  0x6625c: mov      x0, x20
  0x66260: bl       #0xb2e80  ; objc: scrollView
  0x66264: mov      x29, x29
  0x66268: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6626c: mov      x23, x0
  0x66270: mov      x2, x22
  0x66274: bl       #0xb6320  ; objc: setScrollEnabled:
  0x66278: mov      x0, x23
  0x6627c: bl       #0xab994  ; objc: _objc_release
  0x66280: mov      x0, x21
  0x66284: bl       #0xb1e40  ; objc: persistProgress
  0x66288: mov      x0, x20
  0x6628c: bl       #0x62ebc
  0x66290: bl       #0x62da0
  0x66294: mov      x0, x20
  0x66298: bl       #0xab994  ; objc: _objc_release
  0x6629c: mov      x0, x19
  0x662a0: ldp      x29, x30, [sp, #0x50]
  0x662a4: ldp      x20, x19, [sp, #0x40]
  0x662a8: ldp      x22, x21, [sp, #0x30]
  0x662ac: ldp      x24, x23, [sp, #0x20]
  0x662b0: ldp      d9, d8, [sp, #0x10]
  0x662b4: ldp      d11, d10, [sp], #0x60
  0x662b8: autibsp  
  0x662bc: eor      x16, x30, x30, lsl #1
  0x662c0: tbz      x16, #0x3e, #0x662c8
  0x662c4: brk      #0xc471
  0x662c8: b        #0xab994  ; objc: _objc_release

// == [inst] controller  types=@16@0:8  imp=0x662c4 entry=0x662cc
  0x662cc: pacibsp  
  0x662d0: stp      x29, x30, [sp, #-0x10]!
  0x662d4: mov      x29, sp
  0x662d8: add      x0, x0, #0x18
  0x662dc: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x662e0: ldp      x29, x30, [sp], #0x10
  0x662e4: autibsp  
  0x662e8: eor      x16, x30, x30, lsl #1
  0x662ec: tbz      x16, #0x3e, #0x662f4
  0x662f0: brk      #0xc471
  0x662f4: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x662f8: mov      x1, x2
  0x662fc: add      x0, x0, #0x18
  0x66300: b        #0xaba24  ; objc: _objc_storeWeak
  0x66304: ldr      x0, [x0, #0x20]
  0x66308: ret      
  0x6630c: mov      x1, x2
  0x66310: add      x0, x0, #0x20
  0x66314: b        #0xaba14  ; objc: _objc_storeStrong
  0x66318: ldp      d0, d1, [x0, #0xd8]
  0x6631c: ldp      d2, d3, [x0, #0xe8]
  0x66320: ret      
  0x66324: stp      d0, d1, [x0, #0xd8]
  0x66328: stp      d2, d3, [x0, #0xe8]
  0x6632c: ret      
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] setController:  types=@16@0:8  imp=0x662f0 entry=0x662f8
  0x662f8: mov      x1, x2
  0x662fc: add      x0, x0, #0x18
  0x66300: b        #0xaba24  ; objc: _objc_storeWeak
  0x66304: ldr      x0, [x0, #0x20]
  0x66308: ret      
  0x6630c: mov      x1, x2
  0x66310: add      x0, x0, #0x20
  0x66314: b        #0xaba14  ; objc: _objc_storeStrong
  0x66318: ldp      d0, d1, [x0, #0xd8]
  0x6631c: ldp      d2, d3, [x0, #0xe8]
  0x66320: ret      
  0x66324: stp      d0, d1, [x0, #0xd8]
  0x66328: stp      d2, d3, [x0, #0xe8]
  0x6632c: ret      
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] handle  types=@16@0:8  imp=0x662fc entry=0x66304
  0x66304: ldr      x0, [x0, #0x20]
  0x66308: ret      
  0x6630c: mov      x1, x2
  0x66310: add      x0, x0, #0x20
  0x66314: b        #0xaba14  ; objc: _objc_storeStrong
  0x66318: ldp      d0, d1, [x0, #0xd8]
  0x6631c: ldp      d2, d3, [x0, #0xe8]
  0x66320: ret      
  0x66324: stp      d0, d1, [x0, #0xd8]
  0x66328: stp      d2, d3, [x0, #0xe8]
  0x6632c: ret      
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] setHandle:  types=@16@0:8  imp=0x66304 entry=0x6630c
  0x6630c: mov      x1, x2
  0x66310: add      x0, x0, #0x20
  0x66314: b        #0xaba14  ; objc: _objc_storeStrong
  0x66318: ldp      d0, d1, [x0, #0xd8]
  0x6631c: ldp      d2, d3, [x0, #0xe8]
  0x66320: ret      
  0x66324: stp      d0, d1, [x0, #0xd8]
  0x66328: stp      d2, d3, [x0, #0xe8]
  0x6632c: ret      
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] originalTimeFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x66310 entry=0x66318
  0x66318: ldp      d0, d1, [x0, #0xd8]
  0x6631c: ldp      d2, d3, [x0, #0xe8]
  0x66320: ret      
  0x66324: stp      d0, d1, [x0, #0xd8]
  0x66328: stp      d2, d3, [x0, #0xe8]
  0x6632c: ret      
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] setOriginalTimeFrame:  types=v16@0:8  imp=0x6631c entry=0x66324
  0x66324: stp      d0, d1, [x0, #0xd8]
  0x66328: stp      d2, d3, [x0, #0xe8]
  0x6632c: ret      
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] originalInlineFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x66328 entry=0x66330
  0x66330: ldp      d0, d1, [x0, #0xf8]
  0x66334: ldp      d2, d3, [x0, #0x108]
  0x66338: ret      
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] setOriginalInlineFrame:  types=v16@0:8  imp=0x66334 entry=0x6633c
  0x6633c: stp      d0, d1, [x0, #0xf8]
  0x66340: stp      d2, d3, [x0, #0x108]
  0x66344: ret      
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] originalWidgetsFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x66340 entry=0x66348
  0x66348: ldp      d0, d1, [x0, #0x118]
  0x6634c: ldp      d2, d3, [x0, #0x128]
  0x66350: ret      
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] setOriginalWidgetsFrame:  types=v16@0:8  imp=0x6634c entry=0x66354
  0x66354: stp      d0, d1, [x0, #0x118]
  0x66358: stp      d2, d3, [x0, #0x128]
  0x6635c: ret      
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] originalGestureFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x66358 entry=0x66360
  0x66360: ldp      d0, d1, [x0, #0x138]
  0x66364: ldp      d2, d3, [x0, #0x148]
  0x66368: ret      
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] setOriginalGestureFrame:  types=v16@0:8  imp=0x66364 entry=0x6636c
  0x6636c: stp      d0, d1, [x0, #0x138]
  0x66370: stp      d2, d3, [x0, #0x148]
  0x66374: ret      

// == [inst] originalEmptySuperview  types=@16@0:8  imp=0x66370 entry=0x66378
  0x66378: pacibsp  
  0x6637c: stp      x29, x30, [sp, #-0x10]!
  0x66380: mov      x29, sp
  0x66384: add      x0, x0, #0x28
  0x66388: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6638c: ldp      x29, x30, [sp], #0x10
  0x66390: autibsp  
  0x66394: eor      x16, x30, x30, lsl #1
  0x66398: tbz      x16, #0x3e, #0x663a0
  0x6639c: brk      #0xc471
  0x663a0: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x663a4: mov      x1, x2
  0x663a8: add      x0, x0, #0x28
  0x663ac: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] setOriginalEmptySuperview:  types=@16@0:8  imp=0x6639c entry=0x663a4
  0x663a4: mov      x1, x2
  0x663a8: add      x0, x0, #0x28
  0x663ac: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] reticleMaterial  types=@16@0:8  imp=0x663a8 entry=0x663b0
  0x663b0: pacibsp  
  0x663b4: stp      x29, x30, [sp, #-0x10]!
  0x663b8: mov      x29, sp
  0x663bc: add      x0, x0, #0x30
  0x663c0: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x663c4: ldp      x29, x30, [sp], #0x10
  0x663c8: autibsp  
  0x663cc: eor      x16, x30, x30, lsl #1
  0x663d0: tbz      x16, #0x3e, #0x663d8
  0x663d4: brk      #0xc471
  0x663d8: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x663dc: mov      x1, x2
  0x663e0: add      x0, x0, #0x30
  0x663e4: b        #0xaba24  ; objc: _objc_storeWeak
  0x663e8: ldp      d0, d1, [x0, #0x158]
  0x663ec: ldp      d2, d3, [x0, #0x168]
  0x663f0: ret      
  0x663f4: stp      d0, d1, [x0, #0x158]
  0x663f8: stp      d2, d3, [x0, #0x168]
  0x663fc: ret      
  0x66400: ldr      d0, [x0, #0x38]
  0x66404: ret      
  0x66408: str      d0, [x0, #0x38]
  0x6640c: ret      
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] setReticleMaterial:  types=@16@0:8  imp=0x663d4 entry=0x663dc
  0x663dc: mov      x1, x2
  0x663e0: add      x0, x0, #0x30
  0x663e4: b        #0xaba24  ; objc: _objc_storeWeak
  0x663e8: ldp      d0, d1, [x0, #0x158]
  0x663ec: ldp      d2, d3, [x0, #0x168]
  0x663f0: ret      
  0x663f4: stp      d0, d1, [x0, #0x158]
  0x663f8: stp      d2, d3, [x0, #0x168]
  0x663fc: ret      
  0x66400: ldr      d0, [x0, #0x38]
  0x66404: ret      
  0x66408: str      d0, [x0, #0x38]
  0x6640c: ret      
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] originalMaterialFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x663e0 entry=0x663e8
  0x663e8: ldp      d0, d1, [x0, #0x158]
  0x663ec: ldp      d2, d3, [x0, #0x168]
  0x663f0: ret      
  0x663f4: stp      d0, d1, [x0, #0x158]
  0x663f8: stp      d2, d3, [x0, #0x168]
  0x663fc: ret      
  0x66400: ldr      d0, [x0, #0x38]
  0x66404: ret      
  0x66408: str      d0, [x0, #0x38]
  0x6640c: ret      
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] setOriginalMaterialFrame:  types=v16@0:8  imp=0x663ec entry=0x663f4
  0x663f4: stp      d0, d1, [x0, #0x158]
  0x663f8: stp      d2, d3, [x0, #0x168]
  0x663fc: ret      
  0x66400: ldr      d0, [x0, #0x38]
  0x66404: ret      
  0x66408: str      d0, [x0, #0x38]
  0x6640c: ret      
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] leadingInset  types=d16@0:8  imp=0x663f8 entry=0x66400
  0x66400: ldr      d0, [x0, #0x38]
  0x66404: ret      
  0x66408: str      d0, [x0, #0x38]
  0x6640c: ret      
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] setLeadingInset:  types=v24@0:8d16  imp=0x66400 entry=0x66408
  0x66408: str      d0, [x0, #0x38]
  0x6640c: ret      
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] trailingInset  types=d16@0:8  imp=0x66408 entry=0x66410
  0x66410: ldr      d0, [x0, #0x40]
  0x66414: ret      
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] setTrailingInset:  types=d16@0:8  imp=0x66410 entry=0x66418
  0x66418: str      d0, [x0, #0x40]
  0x6641c: ret      

// == [inst] cropHint  types=@16@0:8  imp=0x66418 entry=0x66420
  0x66420: pacibsp  
  0x66424: stp      x29, x30, [sp, #-0x10]!
  0x66428: mov      x29, sp
  0x6642c: add      x0, x0, #0x48
  0x66430: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x66434: ldp      x29, x30, [sp], #0x10
  0x66438: autibsp  
  0x6643c: eor      x16, x30, x30, lsl #1
  0x66440: tbz      x16, #0x3e, #0x66448
  0x66444: brk      #0xc471
  0x66448: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x6644c: mov      x1, x2
  0x66450: add      x0, x0, #0x48
  0x66454: b        #0xaba24  ; objc: _objc_storeWeak
  0x66458: ldp      d0, d1, [x0, #0x178]
  0x6645c: ldp      d2, d3, [x0, #0x188]
  0x66460: ret      
  0x66464: stp      d0, d1, [x0, #0x178]
  0x66468: stp      d2, d3, [x0, #0x188]
  0x6646c: ret      
  0x66470: ldrb     w0, [x0, #8]
  0x66474: ret      
  0x66478: strb     w2, [x0, #8]
  0x6647c: ret      
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setCropHint:  types=@16@0:8  imp=0x66444 entry=0x6644c
  0x6644c: mov      x1, x2
  0x66450: add      x0, x0, #0x48
  0x66454: b        #0xaba24  ; objc: _objc_storeWeak
  0x66458: ldp      d0, d1, [x0, #0x178]
  0x6645c: ldp      d2, d3, [x0, #0x188]
  0x66460: ret      
  0x66464: stp      d0, d1, [x0, #0x178]
  0x66468: stp      d2, d3, [x0, #0x188]
  0x6646c: ret      
  0x66470: ldrb     w0, [x0, #8]
  0x66474: ret      
  0x66478: strb     w2, [x0, #8]
  0x6647c: ret      
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] originalCropHintFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x66450 entry=0x66458
  0x66458: ldp      d0, d1, [x0, #0x178]
  0x6645c: ldp      d2, d3, [x0, #0x188]
  0x66460: ret      
  0x66464: stp      d0, d1, [x0, #0x178]
  0x66468: stp      d2, d3, [x0, #0x188]
  0x6646c: ret      
  0x66470: ldrb     w0, [x0, #8]
  0x66474: ret      
  0x66478: strb     w2, [x0, #8]
  0x6647c: ret      
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setOriginalCropHintFrame:  types=v16@0:8  imp=0x6645c entry=0x66464
  0x66464: stp      d0, d1, [x0, #0x178]
  0x66468: stp      d2, d3, [x0, #0x188]
  0x6646c: ret      
  0x66470: ldrb     w0, [x0, #8]
  0x66474: ret      
  0x66478: strb     w2, [x0, #8]
  0x6647c: ret      
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] installed  types=B16@0:8  imp=0x66468 entry=0x66470
  0x66470: ldrb     w0, [x0, #8]
  0x66474: ret      
  0x66478: strb     w2, [x0, #8]
  0x6647c: ret      
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setInstalled:  types=B16@0:8  imp=0x66470 entry=0x66478
  0x66478: strb     w2, [x0, #8]
  0x6647c: ret      
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] applying  types=B16@0:8  imp=0x66478 entry=0x66480
  0x66480: ldrb     w0, [x0, #9]
  0x66484: ret      
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setApplying:  types=B16@0:8  imp=0x66480 entry=0x66488
  0x66488: strb     w2, [x0, #9]
  0x6648c: ret      
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] scrollingEnabled  types=B16@0:8  imp=0x66488 entry=0x66490
  0x66490: ldrb     w0, [x0, #0xa]
  0x66494: ret      
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setScrollingEnabled:  types=B16@0:8  imp=0x66490 entry=0x66498
  0x66498: strb     w2, [x0, #0xa]
  0x6649c: ret      
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] resizing  types=B16@0:8  imp=0x66498 entry=0x664a0
  0x664a0: ldrb     w0, [x0, #0xb]
  0x664a4: ret      
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setResizing:  types=B16@0:8  imp=0x664a0 entry=0x664a8
  0x664a8: strb     w2, [x0, #0xb]
  0x664ac: ret      
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetPan  types=@16@0:8  imp=0x664a8 entry=0x664b0
  0x664b0: ldr      x0, [x0, #0x50]
  0x664b4: ret      
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetPan:  types=@16@0:8  imp=0x664b0 entry=0x664b8
  0x664b8: mov      x1, x2
  0x664bc: add      x0, x0, #0x50
  0x664c0: b        #0xaba14  ; objc: _objc_storeStrong
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetTap  types=@16@0:8  imp=0x664bc entry=0x664c4
  0x664c4: ldr      x0, [x0, #0x58]
  0x664c8: ret      
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetTap:  types=@16@0:8  imp=0x664c4 entry=0x664cc
  0x664cc: mov      x1, x2
  0x664d0: add      x0, x0, #0x58
  0x664d4: b        #0xaba14  ; objc: _objc_storeStrong
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetsFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x664d0 entry=0x664d8
  0x664d8: ldp      d0, d1, [x0, #0x198]
  0x664dc: ldp      d2, d3, [x0, #0x1a8]
  0x664e0: ret      
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetsFrame:  types=v16@0:8  imp=0x664dc entry=0x664e4
  0x664e4: stp      d0, d1, [x0, #0x198]
  0x664e8: stp      d2, d3, [x0, #0x1a8]
  0x664ec: ret      
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetsAtTop  types=B16@0:8  imp=0x664e8 entry=0x664f0
  0x664f0: ldrb     w0, [x0, #0xc]
  0x664f4: ret      
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetsAtTop:  types=B16@0:8  imp=0x664f0 entry=0x664f8
  0x664f8: strb     w2, [x0, #0xc]
  0x664fc: ret      
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetPickerLayout  types=B16@0:8  imp=0x664f8 entry=0x66500
  0x66500: ldrb     w0, [x0, #0xd]
  0x66504: ret      
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetPickerLayout:  types=B16@0:8  imp=0x66500 entry=0x66508
  0x66508: strb     w2, [x0, #0xd]
  0x6650c: ret      
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] draggingWidgets  types=B16@0:8  imp=0x66508 entry=0x66510
  0x66510: ldrb     w0, [x0, #0xe]
  0x66514: ret      
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setDraggingWidgets:  types=B16@0:8  imp=0x66510 entry=0x66518
  0x66518: strb     w2, [x0, #0xe]
  0x6651c: ret      
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] remoteWidgetDragging  types=B16@0:8  imp=0x66518 entry=0x66520
  0x66520: ldrb     w0, [x0, #0xf]
  0x66524: ret      
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setRemoteWidgetDragging:  types=B16@0:8  imp=0x66520 entry=0x66528
  0x66528: strb     w2, [x0, #0xf]
  0x6652c: ret      
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetDragTop  types=d16@0:8  imp=0x66528 entry=0x66530
  0x66530: ldr      d0, [x0, #0x60]
  0x66534: ret      
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetDragTop:  types=d16@0:8  imp=0x66530 entry=0x66538
  0x66538: str      d0, [x0, #0x60]
  0x6653c: ret      
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetStartTop  types=d16@0:8  imp=0x66538 entry=0x66540
  0x66540: ldr      d0, [x0, #0x68]
  0x66544: ret      
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetStartTop:  types=d16@0:8  imp=0x66540 entry=0x66548
  0x66548: str      d0, [x0, #0x68]
  0x6654c: ret      
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetShrankClock  types=B16@0:8  imp=0x66548 entry=0x66550
  0x66550: ldrb     w0, [x0, #0x10]
  0x66554: ret      
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetShrankClock:  types=B16@0:8  imp=0x66550 entry=0x66558
  0x66558: strb     w2, [x0, #0x10]
  0x6655c: ret      
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetAnimating  types=B16@0:8  imp=0x66558 entry=0x66560
  0x66560: ldrb     w0, [x0, #0x11]
  0x66564: ret      
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetAnimating:  types=B16@0:8  imp=0x66560 entry=0x66568
  0x66568: strb     w2, [x0, #0x11]
  0x6656c: ret      
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetAnimationFrom  types=d16@0:8  imp=0x66568 entry=0x66570
  0x66570: ldr      d0, [x0, #0x70]
  0x66574: ret      
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetAnimationFrom:  types=d16@0:8  imp=0x66570 entry=0x66578
  0x66578: str      d0, [x0, #0x70]
  0x6657c: ret      
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetAnimationTarget  types=d16@0:8  imp=0x66578 entry=0x66580
  0x66580: ldr      d0, [x0, #0x78]
  0x66584: ret      
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetAnimationTarget:  types=d16@0:8  imp=0x66580 entry=0x66588
  0x66588: str      d0, [x0, #0x78]
  0x6658c: ret      
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetAnimationStart  types=d16@0:8  imp=0x66588 entry=0x66590
  0x66590: ldr      d0, [x0, #0x80]
  0x66594: ret      
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetAnimationStart:  types=d16@0:8  imp=0x66590 entry=0x66598
  0x66598: str      d0, [x0, #0x80]
  0x6659c: ret      
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] widgetAnimationDuration  types=d16@0:8  imp=0x66598 entry=0x665a0
  0x665a0: ldr      d0, [x0, #0x88]
  0x665a4: ret      
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setWidgetAnimationDuration:  types=d16@0:8  imp=0x665a0 entry=0x665a8
  0x665a8: str      d0, [x0, #0x88]
  0x665ac: ret      
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] progress  types=d16@0:8  imp=0x665a8 entry=0x665b0
  0x665b0: ldr      d0, [x0, #0x90]
  0x665b4: ret      
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setProgress:  types=d16@0:8  imp=0x665b0 entry=0x665b8
  0x665b8: str      d0, [x0, #0x90]
  0x665bc: ret      
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] clockAnimating  types=B16@0:8  imp=0x665b8 entry=0x665c0
  0x665c0: ldrb     w0, [x0, #0x12]
  0x665c4: ret      
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setClockAnimating:  types=B16@0:8  imp=0x665c0 entry=0x665c8
  0x665c8: strb     w2, [x0, #0x12]
  0x665cc: ret      
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] clockAnimationFrom  types=d16@0:8  imp=0x665c8 entry=0x665d0
  0x665d0: ldr      d0, [x0, #0x98]
  0x665d4: ret      
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setClockAnimationFrom:  types=d16@0:8  imp=0x665d0 entry=0x665d8
  0x665d8: str      d0, [x0, #0x98]
  0x665dc: ret      
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] clockAnimationStart  types=d16@0:8  imp=0x665d8 entry=0x665e0
  0x665e0: ldr      d0, [x0, #0xa0]
  0x665e4: ret      
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setClockAnimationStart:  types=d16@0:8  imp=0x665e0 entry=0x665e8
  0x665e8: str      d0, [x0, #0xa0]
  0x665ec: ret      
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] startProgress  types=d16@0:8  imp=0x665e8 entry=0x665f0
  0x665f0: ldr      d0, [x0, #0xa8]
  0x665f4: ret      
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setStartProgress:  types=d16@0:8  imp=0x665f0 entry=0x665f8
  0x665f8: str      d0, [x0, #0xa8]
  0x665fc: ret      
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] minimumHeight  types=d16@0:8  imp=0x665f8 entry=0x66600
  0x66600: ldr      d0, [x0, #0xb0]
  0x66604: ret      
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setMinimumHeight:  types=d16@0:8  imp=0x66600 entry=0x66608
  0x66608: str      d0, [x0, #0xb0]
  0x6660c: ret      
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] maximumHeight  types=d16@0:8  imp=0x66608 entry=0x66610
  0x66610: ldr      d0, [x0, #0xb8]
  0x66614: ret      
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] setMaximumHeight:  types=d16@0:8  imp=0x66610 entry=0x66618
  0x66618: str      d0, [x0, #0xb8]
  0x6661c: ret      

// == [inst] targetConfiguration  types=@16@0:8  imp=0x66618 entry=0x66620
  0x66620: pacibsp  
  0x66624: stp      x29, x30, [sp, #-0x10]!
  0x66628: mov      x29, sp
  0x6662c: add      x0, x0, #0xc0
  0x66630: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x66634: ldp      x29, x30, [sp], #0x10
  0x66638: autibsp  
  0x6663c: eor      x16, x30, x30, lsl #1
  0x66640: tbz      x16, #0x3e, #0x66648
  0x66644: brk      #0xc471
  0x66648: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x6664c: mov      x1, x2
  0x66650: add      x0, x0, #0xc0
  0x66654: b        #0xaba24  ; objc: _objc_storeWeak
  0x66658: ldrb     w0, [x0, #0x13]
  0x6665c: ret      
  0x66660: strb     w2, [x0, #0x13]
  0x66664: ret      
  0x66668: ldr      d0, [x0, #0xc8]
  0x6666c: ret      
  0x66670: str      d0, [x0, #0xc8]
  0x66674: ret      
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] setTargetConfiguration:  types=@16@0:8  imp=0x66644 entry=0x6664c
  0x6664c: mov      x1, x2
  0x66650: add      x0, x0, #0xc0
  0x66654: b        #0xaba24  ; objc: _objc_storeWeak
  0x66658: ldrb     w0, [x0, #0x13]
  0x6665c: ret      
  0x66660: strb     w2, [x0, #0x13]
  0x66664: ret      
  0x66668: ldr      d0, [x0, #0xc8]
  0x6666c: ret      
  0x66670: str      d0, [x0, #0xc8]
  0x66674: ret      
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] modern  types=B16@0:8  imp=0x66650 entry=0x66658
  0x66658: ldrb     w0, [x0, #0x13]
  0x6665c: ret      
  0x66660: strb     w2, [x0, #0x13]
  0x66664: ret      
  0x66668: ldr      d0, [x0, #0xc8]
  0x6666c: ret      
  0x66670: str      d0, [x0, #0xc8]
  0x66674: ret      
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] setModern:  types=B16@0:8  imp=0x66658 entry=0x66660
  0x66660: strb     w2, [x0, #0x13]
  0x66664: ret      
  0x66668: ldr      d0, [x0, #0xc8]
  0x6666c: ret      
  0x66670: str      d0, [x0, #0xc8]
  0x66674: ret      
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] weight  types=d16@0:8  imp=0x66660 entry=0x66668
  0x66668: ldr      d0, [x0, #0xc8]
  0x6666c: ret      
  0x66670: str      d0, [x0, #0xc8]
  0x66674: ret      
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] setWeight:  types=d16@0:8  imp=0x66668 entry=0x66670
  0x66670: str      d0, [x0, #0xc8]
  0x66674: ret      
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] softness  types=d16@0:8  imp=0x66670 entry=0x66678
  0x66678: ldr      d0, [x0, #0xd0]
  0x6667c: ret      
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] setSoftness:  types=d16@0:8  imp=0x66678 entry=0x66680
  0x66680: str      d0, [x0, #0xd0]
  0x66684: ret      

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x66680 entry=0x66688
  0x66688: pacibsp  
  0x6668c: stp      x20, x19, [sp, #-0x20]!
  0x66690: stp      x29, x30, [sp, #0x10]
  0x66694: add      x29, sp, #0x10
  0x66698: mov      x19, x0
  0x6669c: add      x0, x0, #0xc0
  0x666a0: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x666a4: add      x0, x19, #0x58
  0x666a8: mov      x1, #0
  0x666ac: bl       #0xaba14  ; objc: _objc_storeStrong
  0x666b0: add      x0, x19, #0x50
  0x666b4: mov      x1, #0
  0x666b8: bl       #0xaba14  ; objc: _objc_storeStrong
  0x666bc: add      x0, x19, #0x48
  0x666c0: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x666c4: add      x0, x19, #0x30
  0x666c8: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x666cc: add      x0, x19, #0x28
  0x666d0: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x666d4: add      x0, x19, #0x20
  0x666d8: mov      x1, #0
  0x666dc: bl       #0xaba14  ; objc: _objc_storeStrong
  0x666e0: add      x0, x19, #0x18
  0x666e4: ldp      x29, x30, [sp, #0x10]
  0x666e8: ldp      x20, x19, [sp], #0x20
  0x666ec: autibsp  
  0x666f0: eor      x16, x30, x30, lsl #1
  0x666f4: tbz      x16, #0x3e, #0x666fc
  0x666f8: brk      #0xc471
  0x666fc: b        #0xab8b4  ; objc: _objc_destroyWeak
