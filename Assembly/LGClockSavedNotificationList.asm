// LGClockSavedNotificationList : NSObject  instanceSize=80
//   +0x08 @"CSCoverSheetViewController"      _coverSheetViewController
//   +0x10 @"<LGClockSavedNotificationListDock>" _dock
//   +0x18 @"UIView"                          _adjustedListView
//   +0x20 d                                  _footerCenterDistanceFromListBottom
//   +0x28 d                                  _appliedListMinYAdjustment
//   +0x30 {UIEdgeInsets="top"d"left"d"bottom"d"right"d} _originalInsets

// == [inst] initWithCoverSheetViewController:dock:  types=None  imp=0x73190 entry=0x73198
  0x73198: pacibsp  
  0x7319c: sub      sp, sp, #0x40
  0x731a0: stp      x22, x21, [sp, #0x10]
  0x731a4: stp      x20, x19, [sp, #0x20]
  0x731a8: stp      x29, x30, [sp, #0x30]
  0x731ac: add      x29, sp, #0x30
  0x731b0: mov      x20, x3
  0x731b4: mov      x21, x0
  0x731b8: mov      x0, x2
  0x731bc: bl       #0xab9a4  ; objc: _objc_retain
  0x731c0: mov      x19, x0
  0x731c4: mov      x0, x20
  0x731c8: bl       #0xab9a4  ; objc: _objc_retain
  0x731cc: mov      x20, x0
  0x731d0: adrp     x8, #0xf9000
  0x731d4: ldr      x8, [x8, #0x1f8]  ; classref LGClockSavedNotificationList
  0x731d8: stp      x21, x8, [sp]
  0x731dc: adrp     x8, #0xf5000
  0x731e0: ldr      x1, [x8, #0x168]  ; sel "init"
  0x731e4: mov      x0, sp
  0x731e8: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x731ec: mov      x21, x0
  0x731f0: cbz      x0, #0x73214
  0x731f4: add      x0, x21, #8
  0x731f8: mov      x1, x19
  0x731fc: bl       #0xaba24  ; objc: _objc_storeWeak
  0x73200: add      x0, x21, #0x10
  0x73204: mov      x1, x20
  0x73208: bl       #0xaba24  ; objc: _objc_storeWeak
  0x7320c: mov      x8, #0x7ff8000000000000
  0x73210: str      x8, [x21, #0x20]
  0x73214: mov      x0, x20
  0x73218: bl       #0xab994  ; objc: _objc_release
  0x7321c: mov      x0, x19
  0x73220: bl       #0xab994  ; objc: _objc_release
  0x73224: mov      x0, x21
  0x73228: ldp      x29, x30, [sp, #0x30]
  0x7322c: ldp      x20, x19, [sp, #0x20]
  0x73230: ldp      x22, x21, [sp, #0x10]
  0x73234: add      sp, sp, #0x40
  0x73238: retab    

// == [inst] combinedListViewController  types=@16@0:8  imp=0x73234 entry=0x7323c
  0x7323c: pacibsp  
  0x73240: stp      x22, x21, [sp, #-0x30]!
  0x73244: stp      x20, x19, [sp, #0x10]
  0x73248: stp      x29, x30, [sp, #0x20]
  0x7324c: add      x29, sp, #0x20
  0x73250: bl       #0xaddc0  ; objc: coverSheetViewController
  0x73254: mov      x29, x29
  0x73258: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7325c: mov      x19, x0
  0x73260: bl       #0xb0ea0  ; objc: mainPageContentViewController
  0x73264: mov      x29, x29
  0x73268: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7326c: mov      x20, x0
  0x73270: bl       #0xad580  ; objc: combinedListViewController
  0x73274: mov      x29, x29
  0x73278: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7327c: mov      x21, x0
  0x73280: mov      x0, x20
  0x73284: bl       #0xab994  ; objc: _objc_release
  0x73288: mov      x0, x19
  0x7328c: bl       #0xab994  ; objc: _objc_release
  0x73290: mov      x0, x21
  0x73294: ldp      x29, x30, [sp, #0x20]
  0x73298: ldp      x20, x19, [sp, #0x10]
  0x7329c: ldp      x22, x21, [sp], #0x30
  0x732a0: autibsp  
  0x732a4: eor      x16, x30, x30, lsl #1
  0x732a8: tbz      x16, #0x3e, #0x732b0
  0x732ac: brk      #0xc471
  0x732b0: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x732b4: mov      x0, x2
  0x732b8: adrp     x1, #0xc2000
  0x732bc: add      x1, x1, #0x2d3  ; "_structuredListViewController"
  0x732c0: b        #0x72848  ; -> _LGClockSavedIvarObject

// == [inst] structuredListViewControllerForCombinedListViewController:  types=None  imp=0x732ac entry=0x732b4
  0x732b4: mov      x0, x2
  0x732b8: adrp     x1, #0xc2000
  0x732bc: add      x1, x1, #0x2d3  ; "_structuredListViewController"
  0x732c0: b        #0x72848  ; -> _LGClockSavedIvarObject

// == [inst] listViewForStructuredListViewController:  types=None  imp=0x732bc entry=0x732c4
  0x732c4: pacibsp  
  0x732c8: stp      x20, x19, [sp, #-0x20]!
  0x732cc: stp      x29, x30, [sp, #0x10]
  0x732d0: add      x29, sp, #0x10
  0x732d4: mov      x0, x2
  0x732d8: bl       #0xab9a4  ; objc: _objc_retain
  0x732dc: mov      x19, x0
  0x732e0: adrp     x8, #0xf6000
  0x732e4: ldr      x1, [x8, #0x880]  ; sel "masterListView"
  0x732e8: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x732ec: tbz      w0, #0, #0x73308
  0x732f0: mov      x0, x19
  0x732f4: bl       #0xb1000  ; objc: masterListView
  0x732f8: mov      x29, x29
  0x732fc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73300: mov      x20, x0
  0x73304: cbnz     x0, #0x73338
  0x73308: adrp     x8, #0xf7000
  0x7330c: ldr      x1, [x8, #0x20]  ; sel "scrollView"
  0x73310: mov      x0, x19
  0x73314: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73318: tbz      w0, #0, #0x73334
  0x7331c: mov      x0, x19
  0x73320: bl       #0xb2e80  ; objc: scrollView
  0x73324: mov      x29, x29
  0x73328: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7332c: mov      x20, x0
  0x73330: b        #0x73338
  0x73334: mov      x20, #0
  0x73338: mov      x0, x19
  0x7333c: bl       #0xab994  ; objc: _objc_release
  0x73340: mov      x0, x20
  0x73344: ldp      x29, x30, [sp, #0x10]
  0x73348: ldp      x20, x19, [sp], #0x20
  0x7334c: autibsp  
  0x73350: eor      x16, x30, x30, lsl #1
  0x73354: tbz      x16, #0x3e, #0x7335c
  0x73358: brk      #0xc471
  0x7335c: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] listModelForStructuredListViewController:  types=None  imp=0x73358 entry=0x73360
  0x73360: pacibsp  
  0x73364: stp      x20, x19, [sp, #-0x20]!
  0x73368: stp      x29, x30, [sp, #0x10]
  0x7336c: add      x29, sp, #0x10
  0x73370: mov      x0, x2
  0x73374: bl       #0xab9a4  ; objc: _objc_retain
  0x73378: mov      x19, x0
  0x7337c: adrp     x8, #0xf6000
  0x73380: ldr      x1, [x8, #0x878]  ; sel "masterList"
  0x73384: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73388: tbz      w0, #0, #0x733a4
  0x7338c: mov      x0, x19
  0x73390: bl       #0xb0fe0  ; objc: masterList
  0x73394: mov      x29, x29
  0x73398: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7339c: mov      x20, x0
  0x733a0: cbnz     x0, #0x733d4
  0x733a4: adrp     x8, #0xf6000
  0x733a8: ldr      x1, [x8, #0x7a0]  ; sel "listModel"
  0x733ac: mov      x0, x19
  0x733b0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x733b4: tbz      w0, #0, #0x733d0
  0x733b8: mov      x0, x19
  0x733bc: bl       #0xb0c80  ; objc: listModel
  0x733c0: mov      x29, x29
  0x733c4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x733c8: mov      x20, x0
  0x733cc: b        #0x733d4
  0x733d0: mov      x20, #0
  0x733d4: mov      x0, x19
  0x733d8: bl       #0xab994  ; objc: _objc_release
  0x733dc: mov      x0, x20
  0x733e0: ldp      x29, x30, [sp, #0x10]
  0x733e4: ldp      x20, x19, [sp], #0x20
  0x733e8: autibsp  
  0x733ec: eor      x16, x30, x30, lsl #1
  0x733f0: tbz      x16, #0x3e, #0x733f8
  0x733f4: brk      #0xc471
  0x733f8: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] containerForStructuredListViewController:  types=None  imp=0x733f4 entry=0x733fc
  0x733fc: pacibsp  
  0x73400: stp      x22, x21, [sp, #-0x30]!
  0x73404: stp      x20, x19, [sp, #0x10]
  0x73408: stp      x29, x30, [sp, #0x20]
  0x7340c: add      x29, sp, #0x20
  0x73410: mov      x0, x2
  0x73414: bl       #0xab9a4  ; objc: _objc_retain
  0x73418: mov      x19, x0
  0x7341c: adrp     x8, #0xf5000
  0x73420: ldr      x1, [x8, #0x428]
  0x73424: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73428: tbz      w0, #0, #0x73468
  0x7342c: mov      x0, x19
  0x73430: bl       #0xb9280  ; objc: viewIfLoaded
  0x73434: mov      x29, x29
  0x73438: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7343c: mov      x21, x0
  0x73440: adrp     x8, #0xf6000
  0x73444: ldr      x1, [x8, #0x40]  ; sel "footerInsets"
  0x73448: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x7344c: tst      w0, #1
  0x73450: csel     x0, x21, xzr, ne
  0x73454: bl       #0xab9a4  ; objc: _objc_retain
  0x73458: mov      x20, x0
  0x7345c: mov      x0, x21
  0x73460: bl       #0xab994  ; objc: _objc_release
  0x73464: b        #0x7346c
  0x73468: mov      x20, #0
  0x7346c: mov      x0, x19
  0x73470: bl       #0xab994  ; objc: _objc_release
  0x73474: mov      x0, x20
  0x73478: ldp      x29, x30, [sp, #0x20]
  0x7347c: ldp      x20, x19, [sp, #0x10]
  0x73480: ldp      x22, x21, [sp], #0x30
  0x73484: autibsp  
  0x73488: eor      x16, x30, x30, lsl #1
  0x7348c: tbz      x16, #0x3e, #0x73494
  0x73490: brk      #0xc471
  0x73494: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] listMinYByAdjustingListMinY:  types=d16@0:8  imp=0x73490 entry=0x73498
  0x73498: pacibsp  
  0x7349c: stp      d9, d8, [sp, #-0x40]!
  0x734a0: stp      x22, x21, [sp, #0x10]
  0x734a4: stp      x20, x19, [sp, #0x20]
  0x734a8: stp      x29, x30, [sp, #0x30]
  0x734ac: add      x29, sp, #0x30
  0x734b0: fmov     d8, d0
  0x734b4: mov      x19, x0
  0x734b8: bl       #0xae500  ; objc: dock
  0x734bc: mov      x29, x29
  0x734c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x734c4: mov      x20, x0
  0x734c8: bl       #0xae5a0  ; objc: dockVisible
  0x734cc: mov      x21, x0
  0x734d0: mov      x0, x20
  0x734d4: bl       #0xab994  ; objc: _objc_release
  0x734d8: cbz      w21, #0x73508
  0x734dc: mov      x0, x19
  0x734e0: bl       #0xae500  ; objc: dock
  0x734e4: mov      x29, x29
  0x734e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x734ec: mov      x19, x0
  0x734f0: bl       #0xad660  ; objc: complicationContainerHeight
  0x734f4: fsub     d8, d8, d0
  0x734f8: mov      x0, x19
  0x734fc: bl       #0xab994  ; objc: _objc_release
  0x73500: movi     d0, #0000000000000000
  0x73504: fmaxnm   d8, d8, d0
  0x73508: fmov     d0, d8
  0x7350c: ldp      x29, x30, [sp, #0x30]
  0x73510: ldp      x20, x19, [sp, #0x20]
  0x73514: ldp      x22, x21, [sp, #0x10]
  0x73518: ldp      d9, d8, [sp], #0x40
  0x7351c: retab    

// == [inst] footerInsetsByAdjustingInsets:forCombinedListViewController:  types=None  imp=0x73518 entry=0x73520
  0x73520: pacibsp  
  0x73524: stp      d13, d12, [sp, #-0x80]!
  0x73528: stp      d11, d10, [sp, #0x10]
  0x7352c: stp      d9, d8, [sp, #0x20]
  0x73530: stp      x26, x25, [sp, #0x30]
  0x73534: stp      x24, x23, [sp, #0x40]
  0x73538: stp      x22, x21, [sp, #0x50]
  0x7353c: stp      x20, x19, [sp, #0x60]
  0x73540: stp      x29, x30, [sp, #0x70]
  0x73544: add      x29, sp, #0x70
  0x73548: fmov     d8, d3
  0x7354c: fmov     d9, d2
  0x73550: fmov     d10, d1
  0x73554: fmov     d11, d0
  0x73558: mov      x21, x0
  0x7355c: mov      x0, x2
  0x73560: bl       #0xab9a4  ; objc: _objc_retain
  0x73564: mov      x19, x0
  0x73568: mov      x0, x21
  0x7356c: fmov     d0, d11
  0x73570: fmov     d1, d10
  0x73574: fmov     d2, d9
  0x73578: fmov     d3, d8
  0x7357c: bl       #0xb58c0  ; objc: setOriginalInsets:
  0x73580: mov      x0, x21
  0x73584: bl       #0xae500  ; objc: dock
  0x73588: mov      x29, x29
  0x7358c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73590: mov      x20, x0
  0x73594: bl       #0xae5a0  ; objc: dockVisible
  0x73598: mov      x22, x0
  0x7359c: mov      x0, x20
  0x735a0: bl       #0xab994  ; objc: _objc_release
  0x735a4: cbz      w22, #0x736fc
  0x735a8: mov      x0, x21
  0x735ac: mov      x2, x19
  0x735b0: bl       #0xb7f60  ; objc: structuredListViewControllerForCombinedListViewController:
  0x735b4: mov      x29, x29
  0x735b8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x735bc: mov      x20, x0
  0x735c0: mov      x0, x21
  0x735c4: mov      x2, x20
  0x735c8: bl       #0xb0cc0  ; objc: listViewForStructuredListViewController:
  0x735cc: mov      x29, x29
  0x735d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x735d4: mov      x22, x0
  0x735d8: mov      x0, x21
  0x735dc: bl       #0xae500  ; objc: dock
  0x735e0: mov      x29, x29
  0x735e4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x735e8: mov      x24, x0
  0x735ec: bl       #0xae560  ; objc: dockContainerView
  0x735f0: mov      x29, x29
  0x735f4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x735f8: mov      x23, x0
  0x735fc: mov      x0, x24
  0x73600: bl       #0xab994  ; objc: _objc_release
  0x73604: mov      x0, x22
  0x73608: bl       #0xb8060  ; objc: superview
  0x7360c: mov      x29, x29
  0x73610: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73614: mov      x24, x0
  0x73618: bl       #0xab994  ; objc: _objc_release
  0x7361c: cbz      x24, #0x736e4
  0x73620: cbz      x23, #0x736e4
  0x73624: mov      x0, x21
  0x73628: bl       #0xae500  ; objc: dock
  0x7362c: mov      x29, x29
  0x73630: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73634: mov      x24, x0
  0x73638: bl       #0xae580  ; objc: dockTopY
  0x7363c: fmov     d12, d0
  0x73640: mov      x0, x22
  0x73644: bl       #0xb8060  ; objc: superview
  0x73648: mov      x29, x29
  0x7364c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73650: mov      x25, x0
  0x73654: movi     d13, #0000000000000000
  0x73658: movi     d0, #0000000000000000
  0x7365c: mov      x0, x23
  0x73660: fmov     d1, d12
  0x73664: mov      x2, x25
  0x73668: bl       #0xadbe0  ; objc: convertPoint:toView:
  0x7366c: fmov     d12, d1
  0x73670: mov      x0, x25
  0x73674: bl       #0xab994  ; objc: _objc_release
  0x73678: mov      x0, x24
  0x7367c: bl       #0xab994  ; objc: _objc_release
  0x73680: mov      x0, x22
  0x73684: bl       #0xaef60  ; objc: frame
  0x73688: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x7368c: fsub     d0, d0, d12
  0x73690: fmov     d1, #10.00000000
  0x73694: fadd     d12, d0, d1
  0x73698: mov      x0, x21
  0x7369c: mov      x2, x20
  0x736a0: bl       #0xad880  ; objc: containerForStructuredListViewController:
  0x736a4: mov      x29, x29
  0x736a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x736ac: mov      x21, x0
  0x736b0: bl       #0xab994  ; objc: _objc_release
  0x736b4: fmov     d0, #-20.00000000
  0x736b8: fadd     d0, d12, d0
  0x736bc: cbz      x21, #0x736d4
  0x736c0: fsub     d0, d0, d11
  0x736c4: fmaxnm   d0, d0, d13
  0x736c8: fadd     d11, d11, d0
  0x736cc: fadd     d9, d9, d0
  0x736d0: b        #0x736e4
  0x736d4: fcmp     d11, d0
  0x736d8: fcsel    d11, d0, d11, mi
  0x736dc: fcmp     d9, d12
  0x736e0: fcsel    d9, d12, d9, mi
  0x736e4: mov      x0, x23
  0x736e8: bl       #0xab994  ; objc: _objc_release
  0x736ec: mov      x0, x22
  0x736f0: bl       #0xab994  ; objc: _objc_release
  0x736f4: mov      x0, x20
  0x736f8: bl       #0xab994  ; objc: _objc_release
  0x736fc: mov      x0, x19
  0x73700: bl       #0xab994  ; objc: _objc_release
  0x73704: fmov     d0, d11
  0x73708: fmov     d1, d10
  0x7370c: fmov     d2, d9
  0x73710: fmov     d3, d8
  0x73714: ldp      x29, x30, [sp, #0x70]
  0x73718: ldp      x20, x19, [sp, #0x60]
  0x7371c: ldp      x22, x21, [sp, #0x50]
  0x73720: ldp      x24, x23, [sp, #0x40]
  0x73724: ldp      x26, x25, [sp, #0x30]
  0x73728: ldp      d9, d8, [sp, #0x20]
  0x7372c: ldp      d11, d10, [sp, #0x10]
  0x73730: ldp      d13, d12, [sp], #0x80
  0x73734: retab    

// == [inst] requestedInsetsForCombinedListViewController:structuredListViewController:  types={UIEdgeInsets=dddd}16@0:8  imp=0x73730 entry=0x73738
  0x73738: pacibsp  
  0x7373c: stp      d11, d10, [sp, #-0x50]!
  0x73740: stp      d9, d8, [sp, #0x10]
  0x73744: stp      x22, x21, [sp, #0x20]
  0x73748: stp      x20, x19, [sp, #0x30]
  0x7374c: stp      x29, x30, [sp, #0x40]
  0x73750: add      x29, sp, #0x40
  0x73754: mov      x20, x3
  0x73758: mov      x0, x2
  0x7375c: bl       #0xab9a4  ; objc: _objc_retain
  0x73760: mov      x19, x0
  0x73764: mov      x0, x20
  0x73768: bl       #0xab9a4  ; objc: _objc_retain
  0x7376c: mov      x20, x0
  0x73770: adrp     x8, #0xf6000
  0x73774: ldr      x1, [x8, #0x9e0]
  0x73778: mov      x0, x19
  0x7377c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73780: tbz      w0, #0, #0x737c4
  0x73784: mov      x0, x19
  0x73788: bl       #0xb9280  ; objc: viewIfLoaded
  0x7378c: mov      x29, x29
  0x73790: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73794: mov      x21, x0
  0x73798: bl       #0xacf00  ; objc: bounds
  0x7379c: fcmp     d3, d2
  0x737a0: mov      w8, #3
  0x737a4: csinc    x22, x8, xzr, lt
  0x737a8: mov      x0, x21
  0x737ac: bl       #0xab994  ; objc: _objc_release
  0x737b0: mov      x0, x19
  0x737b4: mov      x2, x20
  0x737b8: mov      x3, x22
  0x737bc: bl       #0xb1580  ; objc: notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:forOrientation:
  0x737c0: b        #0x737d0
  0x737c4: mov      x0, x19
  0x737c8: mov      x2, x20
  0x737cc: bl       #0xb1560  ; objc: notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:
  0x737d0: fmov     d8, d0
  0x737d4: fmov     d9, d1
  0x737d8: fmov     d10, d2
  0x737dc: fmov     d11, d3
  0x737e0: mov      x0, x20
  0x737e4: bl       #0xab994  ; objc: _objc_release
  0x737e8: mov      x0, x19
  0x737ec: bl       #0xab994  ; objc: _objc_release
  0x737f0: fmov     d0, d8
  0x737f4: fmov     d1, d9
  0x737f8: fmov     d2, d10
  0x737fc: fmov     d3, d11
  0x73800: ldp      x29, x30, [sp, #0x40]
  0x73804: ldp      x20, x19, [sp, #0x30]
  0x73808: ldp      x22, x21, [sp, #0x20]
  0x7380c: ldp      d9, d8, [sp, #0x10]
  0x73810: ldp      d11, d10, [sp], #0x50
  0x73814: retab    

// == [inst] getFooterCenterY:forListView:  types={UIEdgeInsets=dddd}16@0:8  imp=0x73810 entry=0x73818
  0x73818: pacibsp  
  0x7381c: stp      d9, d8, [sp, #-0x50]!
  0x73820: stp      x24, x23, [sp, #0x10]
  0x73824: stp      x22, x21, [sp, #0x20]
  0x73828: stp      x20, x19, [sp, #0x30]
  0x7382c: stp      x29, x30, [sp, #0x40]
  0x73830: add      x29, sp, #0x40
  0x73834: mov      x20, x2
  0x73838: mov      x21, x0
  0x7383c: mov      x0, x3
  0x73840: bl       #0xab9a4  ; objc: _objc_retain
  0x73844: mov      x19, x0
  0x73848: cbz      x0, #0x738a8
  0x7384c: mov      x0, x21
  0x73850: bl       #0xac360  ; objc: adjustedListView
  0x73854: mov      x29, x29
  0x73858: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7385c: mov      x22, x0
  0x73860: bl       #0xab994  ; objc: _objc_release
  0x73864: mov      x0, x21
  0x73868: cmp      x22, x19
  0x7386c: b.eq     #0x738b0
  0x73870: bl       #0xae500  ; objc: dock
  0x73874: mov      x29, x29
  0x73878: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7387c: mov      x22, x0
  0x73880: bl       #0xae5a0  ; objc: dockVisible
  0x73884: mov      x23, x0
  0x73888: mov      x0, x22
  0x7388c: bl       #0xab994  ; objc: _objc_release
  0x73890: tbz      w23, #0, #0x738a8
  0x73894: mov      x0, x21
  0x73898: mov      x2, x19
  0x7389c: bl       #0xaeec0  ; objc: footerCenterDistanceFromBottomOfListView:
  0x738a0: fcmp     d0, d0
  0x738a4: b.vc     #0x738c0
  0x738a8: mov      w20, #0
  0x738ac: b        #0x738e0
  0x738b0: mov      x2, x19
  0x738b4: bl       #0xaeec0  ; objc: footerCenterDistanceFromBottomOfListView:
  0x738b8: fcmp     d0, d0
  0x738bc: b.vs     #0x73904
  0x738c0: fmov     d8, d0
  0x738c4: mov      x0, x19
  0x738c8: bl       #0xacf00  ; objc: bounds
  0x738cc: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x738d0: fsub     d0, d0, d8
  0x738d4: cbz      x20, #0x738dc
  0x738d8: str      d0, [x20]
  0x738dc: mov      w20, #1
  0x738e0: mov      x0, x19
  0x738e4: bl       #0xab994  ; objc: _objc_release
  0x738e8: mov      x0, x20
  0x738ec: ldp      x29, x30, [sp, #0x40]
  0x738f0: ldp      x20, x19, [sp, #0x30]
  0x738f4: ldp      x22, x21, [sp, #0x20]
  0x738f8: ldp      x24, x23, [sp, #0x10]
  0x738fc: ldp      d9, d8, [sp], #0x50
  0x73900: retab    
  0x73904: adrp     x8, #0xf8000
  0x73908: ldr      x1, [x8, #0x930]  ; sel "visibleRect"
  0x7390c: mov      x0, x19
  0x73910: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73914: tbz      w0, #0, #0x73924
  0x73918: mov      x0, x19
  0x7391c: bl       #0xb92c0  ; objc: visibleRect
  0x73920: b        #0x7392c
  0x73924: mov      x0, x19
  0x73928: bl       #0xacf00  ; objc: bounds
  0x7392c: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x73930: fmov     d8, d0
  0x73934: mov      x0, x21
  0x73938: bl       #0xb1a60  ; objc: originalInsets
  0x7393c: fmov     d9, d0
  0x73940: mov      x0, x21
  0x73944: bl       #0xb1a60  ; objc: originalInsets
  0x73948: fadd     d0, d9, d2
  0x7394c: fmov     d1, #-0.50000000
  0x73950: fmul     d0, d0, d1
  0x73954: fadd     d0, d8, d0
  0x73958: cbnz     x20, #0x738d8
  0x7395c: b        #0x738dc

// == [inst] getFooterTargetY:inCoverSheetView:  types={UIEdgeInsets=dddd}16@0:8  imp=0x73958 entry=0x73960
  0x73960: pacibsp  
  0x73964: stp      d9, d8, [sp, #-0x50]!
  0x73968: stp      x24, x23, [sp, #0x10]
  0x7396c: stp      x22, x21, [sp, #0x20]
  0x73970: stp      x20, x19, [sp, #0x30]
  0x73974: stp      x29, x30, [sp, #0x40]
  0x73978: add      x29, sp, #0x40
  0x7397c: mov      x20, x2
  0x73980: mov      x23, x0
  0x73984: mov      x0, x3
  0x73988: bl       #0xab9a4  ; objc: _objc_retain
  0x7398c: mov      x19, x0
  0x73990: mov      x1, x20
  0x73994: bl       #0x72ef8  ; -> _LGClockSavedQuickActionButtonCenterY
  0x73998: tbz      w0, #0, #0x739a4
  0x7399c: mov      w21, #1
  0x739a0: b        #0x73a48
  0x739a4: bl       #0x72e98  ; -> _LGClockSavedQuickActionButtonsSupported
  0x739a8: tbz      w0, #0, #0x739b4
  0x739ac: mov      w21, #0
  0x739b0: b        #0x73a48
  0x739b4: mov      x0, x23
  0x739b8: bl       #0xae500  ; objc: dock
  0x739bc: mov      x29, x29
  0x739c0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x739c4: mov      x22, x0
  0x739c8: bl       #0xae5a0  ; objc: dockVisible
  0x739cc: mov      x21, x0
  0x739d0: cbz      w0, #0x73a40
  0x739d4: mov      x0, x23
  0x739d8: bl       #0xae500  ; objc: dock
  0x739dc: mov      x29, x29
  0x739e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x739e4: mov      x24, x0
  0x739e8: bl       #0xae520  ; objc: dockBottomY
  0x739ec: fmov     d8, d0
  0x739f0: mov      x0, x24
  0x739f4: bl       #0xab994  ; objc: _objc_release
  0x739f8: mov      x0, x22
  0x739fc: bl       #0xab994  ; objc: _objc_release
  0x73a00: fcmp     d8, d8
  0x73a04: b.vs     #0x739ac
  0x73a08: mov      x0, x23
  0x73a0c: bl       #0xae500  ; objc: dock
  0x73a10: mov      x29, x29
  0x73a14: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73a18: mov      x22, x0
  0x73a1c: bl       #0xae520  ; objc: dockBottomY
  0x73a20: fmov     d8, d0
  0x73a24: mov      x0, x19
  0x73a28: bl       #0xacf00  ; objc: bounds
  0x73a2c: bl       #0xab114  ; objc: _CGRectGetHeight
  0x73a30: fadd     d0, d8, d0
  0x73a34: fmov     d1, #0.50000000
  0x73a38: fmul     d0, d0, d1
  0x73a3c: str      d0, [x20]
  0x73a40: mov      x0, x22
  0x73a44: bl       #0xab994  ; objc: _objc_release
  0x73a48: mov      x0, x19
  0x73a4c: bl       #0xab994  ; objc: _objc_release
  0x73a50: mov      x0, x21
  0x73a54: ldp      x29, x30, [sp, #0x40]
  0x73a58: ldp      x20, x19, [sp, #0x30]
  0x73a5c: ldp      x22, x21, [sp, #0x20]
  0x73a60: ldp      x24, x23, [sp, #0x10]
  0x73a64: ldp      d9, d8, [sp], #0x50
  0x73a68: retab    

// == [inst] footerCenterDistanceFromBottomOfListView:  types={UIEdgeInsets=dddd}16@0:8  imp=0x73a64 entry=0x73a6c
  0x73a6c: pacibsp  
  0x73a70: sub      sp, sp, #0x70
  0x73a74: stp      d11, d10, [sp, #0x10]
  0x73a78: stp      d9, d8, [sp, #0x20]
  0x73a7c: stp      x24, x23, [sp, #0x30]
  0x73a80: stp      x22, x21, [sp, #0x40]
  0x73a84: stp      x20, x19, [sp, #0x50]
  0x73a88: stp      x29, x30, [sp, #0x60]
  0x73a8c: add      x29, sp, #0x60
  0x73a90: mov      x21, x0
  0x73a94: mov      x0, x2
  0x73a98: bl       #0xab9a4  ; objc: _objc_retain
  0x73a9c: mov      x19, x0
  0x73aa0: mov      x0, x21
  0x73aa4: bl       #0xaddc0  ; objc: coverSheetViewController
  0x73aa8: mov      x29, x29
  0x73aac: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73ab0: mov      x22, x0
  0x73ab4: bl       #0xb9280  ; objc: viewIfLoaded
  0x73ab8: mov      x29, x29
  0x73abc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73ac0: mov      x20, x0
  0x73ac4: mov      x0, x22
  0x73ac8: bl       #0xab994  ; objc: _objc_release
  0x73acc: cbz      x20, #0x73ba8
  0x73ad0: add      x2, sp, #8
  0x73ad4: mov      x0, x21
  0x73ad8: mov      x3, x20
  0x73adc: bl       #0xaf1c0  ; objc: getFooterTargetY:inCoverSheetView:
  0x73ae0: tbz      w0, #0, #0x73ba8
  0x73ae4: mov      x0, x19
  0x73ae8: bl       #0xab9a4  ; objc: _objc_retain
  0x73aec: mov      x22, x0
  0x73af0: movi     d10, #0000000000000000
  0x73af4: mov      x23, x0
  0x73af8: cbz      x0, #0x73b84
  0x73afc: cmp      x20, x22
  0x73b00: b.eq     #0x73b84
  0x73b04: mov      x23, x22
  0x73b08: mov      x24, x23
  0x73b0c: mov      x0, x23
  0x73b10: bl       #0xad1a0  ; objc: center
  0x73b14: fmov     d8, d1
  0x73b18: mov      x0, x23
  0x73b1c: bl       #0xacf00  ; objc: bounds
  0x73b20: bl       #0xab114  ; objc: _CGRectGetHeight
  0x73b24: fmov     d9, d0
  0x73b28: mov      x0, x23
  0x73b2c: bl       #0xb0680  ; objc: layer
  0x73b30: mov      x29, x29
  0x73b34: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73b38: mov      x23, x0
  0x73b3c: bl       #0xac4a0  ; objc: anchorPoint
  0x73b40: fmsub    d8, d9, d1, d8
  0x73b44: mov      x0, x23
  0x73b48: bl       #0xab994  ; objc: _objc_release
  0x73b4c: mov      x0, x24
  0x73b50: bl       #0xacf00  ; objc: bounds
  0x73b54: fsub     d0, d8, d1
  0x73b58: fadd     d10, d10, d0
  0x73b5c: mov      x0, x24
  0x73b60: bl       #0xb8060  ; objc: superview
  0x73b64: mov      x29, x29
  0x73b68: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73b6c: mov      x23, x0
  0x73b70: mov      x0, x24
  0x73b74: bl       #0xab994  ; objc: _objc_release
  0x73b78: cbz      x23, #0x73b84
  0x73b7c: cmp      x23, x20
  0x73b80: b.ne     #0x73b08
  0x73b84: ldr      d1, [sp, #8]
  0x73b88: cmp      x23, x20
  0x73b8c: b.eq     #0x73bb8
  0x73b90: movi     d0, #0000000000000000
  0x73b94: mov      x0, x22
  0x73b98: mov      x2, x20
  0x73b9c: bl       #0xadba0  ; objc: convertPoint:fromView:
  0x73ba0: fmov     d8, d1
  0x73ba4: b        #0x73bbc
  0x73ba8: mov      x0, x21
  0x73bac: bl       #0xaeee0  ; objc: footerCenterDistanceFromListBottom
  0x73bb0: fmov     d8, d0
  0x73bb4: b        #0x73be8
  0x73bb8: fsub     d8, d1, d10
  0x73bbc: mov      x0, x22
  0x73bc0: bl       #0xacf00  ; objc: bounds
  0x73bc4: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x73bc8: fsub     d0, d0, d8
  0x73bcc: mov      x0, x21
  0x73bd0: bl       #0xb4560  ; objc: setFooterCenterDistanceFromListBottom:
  0x73bd4: mov      x0, x21
  0x73bd8: bl       #0xaeee0  ; objc: footerCenterDistanceFromListBottom
  0x73bdc: fmov     d8, d0
  0x73be0: mov      x0, x23
  0x73be4: bl       #0xab994  ; objc: _objc_release
  0x73be8: mov      x0, x20
  0x73bec: bl       #0xab994  ; objc: _objc_release
  0x73bf0: mov      x0, x19
  0x73bf4: bl       #0xab994  ; objc: _objc_release
  0x73bf8: fmov     d0, d8
  0x73bfc: ldp      x29, x30, [sp, #0x60]
  0x73c00: ldp      x20, x19, [sp, #0x50]
  0x73c04: ldp      x22, x21, [sp, #0x40]
  0x73c08: ldp      x24, x23, [sp, #0x30]
  0x73c0c: ldp      d9, d8, [sp, #0x20]
  0x73c10: ldp      d11, d10, [sp, #0x10]
  0x73c14: add      sp, sp, #0x70
  0x73c18: retab    

// == [inst] updateLayout  types=v16@0:8  imp=0x73c14 entry=0x73c1c
  0x73c1c: pacibsp  
  0x73c20: stp      x24, x23, [sp, #-0x40]!
  0x73c24: stp      x22, x21, [sp, #0x10]
  0x73c28: stp      x20, x19, [sp, #0x20]
  0x73c2c: stp      x29, x30, [sp, #0x30]
  0x73c30: add      x29, sp, #0x30
  0x73c34: mov      x21, x0
  0x73c38: bl       #0xad580  ; objc: combinedListViewController
  0x73c3c: mov      x29, x29
  0x73c40: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73c44: mov      x19, x0
  0x73c48: mov      x0, x21
  0x73c4c: mov      x2, x19
  0x73c50: bl       #0xb7f60  ; objc: structuredListViewControllerForCombinedListViewController:
  0x73c54: mov      x29, x29
  0x73c58: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73c5c: mov      x20, x0
  0x73c60: mov      x0, x21
  0x73c64: mov      x2, x20
  0x73c68: bl       #0xb0cc0  ; objc: listViewForStructuredListViewController:
  0x73c6c: mov      x29, x29
  0x73c70: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73c74: mov      x22, x0
  0x73c78: mov      x0, x21
  0x73c7c: mov      x2, x20
  0x73c80: bl       #0xad880  ; objc: containerForStructuredListViewController:
  0x73c84: mov      x29, x29
  0x73c88: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x73c8c: mov      x23, x0
  0x73c90: cbz      x22, #0x73cc8
  0x73c94: cbz      x23, #0x73cc8
  0x73c98: adrp     x8, #0xf6000
  0x73c9c: ldr      x1, [x8, #0x9e0]
  0x73ca0: mov      x0, x19
  0x73ca4: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73ca8: tbz      w0, #0, #0x73cc8
  0x73cac: mov      x0, x21
  0x73cb0: mov      x2, x23
  0x73cb4: mov      x3, x22
  0x73cb8: mov      x4, x19
  0x73cbc: mov      x5, x20
  0x73cc0: bl       #0xb8b40  ; objc: updateContainer:list:combinedListViewController:structuredListViewController:
  0x73cc4: b        #0x73cf8
  0x73cc8: cbz      x20, #0x73d00
  0x73ccc: cbz      x22, #0x73d00
  0x73cd0: mov      x0, x21
  0x73cd4: mov      x2, x22
  0x73cd8: mov      x3, x19
  0x73cdc: bl       #0xad0a0  ; objc: canUpdateListView:combinedListViewController:
  0x73ce0: cbz      w0, #0x73d00
  0x73ce4: mov      x0, x21
  0x73ce8: mov      x2, x22
  0x73cec: mov      x3, x19
  0x73cf0: mov      x4, x20
  0x73cf4: bl       #0xb8cc0  ; objc: updateListView:combinedListViewController:structuredListViewController:
  0x73cf8: mov      x24, x0
  0x73cfc: b        #0x73d10
  0x73d00: mov      x0, x21
  0x73d04: mov      x2, #0
  0x73d08: bl       #0xb3260  ; objc: setAdjustedListView:
  0x73d0c: mov      w24, #0
  0x73d10: mov      x0, x21
  0x73d14: mov      x2, x19
  0x73d18: bl       #0xb8ca0  ; objc: updateListMinYForCombinedListViewController:
  0x73d1c: tbnz     w0, #0, #0x73d24
  0x73d20: cbz      w24, #0x73d38
  0x73d24: mov      x0, x21
  0x73d28: mov      x2, x22
  0x73d2c: mov      x3, x23
  0x73d30: mov      x4, x20
  0x73d34: bl       #0xb2620  ; objc: refreshVisibleRectForList:container:structuredListViewController:
  0x73d38: mov      x0, x23
  0x73d3c: bl       #0xab994  ; objc: _objc_release
  0x73d40: mov      x0, x22
  0x73d44: bl       #0xab994  ; objc: _objc_release
  0x73d48: mov      x0, x20
  0x73d4c: bl       #0xab994  ; objc: _objc_release
  0x73d50: mov      x0, x19
  0x73d54: ldp      x29, x30, [sp, #0x30]
  0x73d58: ldp      x20, x19, [sp, #0x20]
  0x73d5c: ldp      x22, x21, [sp, #0x10]
  0x73d60: ldp      x24, x23, [sp], #0x40
  0x73d64: autibsp  
  0x73d68: eor      x16, x30, x30, lsl #1
  0x73d6c: tbz      x16, #0x3e, #0x73d74
  0x73d70: brk      #0xc471
  0x73d74: b        #0xab994  ; objc: _objc_release

// == [inst] canUpdateListView:combinedListViewController:  types=@"NSString"16@0:8  imp=0x73d70 entry=0x73d78
  0x73d78: pacibsp  
  0x73d7c: stp      x22, x21, [sp, #-0x30]!
  0x73d80: stp      x20, x19, [sp, #0x10]
  0x73d84: stp      x29, x30, [sp, #0x20]
  0x73d88: add      x29, sp, #0x20
  0x73d8c: mov      x20, x3
  0x73d90: mov      x0, x2
  0x73d94: bl       #0xab9a4  ; objc: _objc_retain
  0x73d98: mov      x19, x0
  0x73d9c: mov      x0, x20
  0x73da0: bl       #0xab9a4  ; objc: _objc_retain
  0x73da4: mov      x20, x0
  0x73da8: adrp     x8, #0xf6000
  0x73dac: ldr      x1, [x8, #0x9e0]
  0x73db0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73db4: tbz      w0, #0, #0x73dc0
  0x73db8: mov      w21, #1
  0x73dbc: b        #0x73dd4
  0x73dc0: adrp     x8, #0xf6000
  0x73dc4: ldr      x1, [x8, #0x9d8]  ; sel "notificationStructuredListViewControllerRequestsEdgeInsetsForOverlayFooterView:"
  0x73dc8: mov      x0, x20
  0x73dcc: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73dd0: mov      x21, x0
  0x73dd4: adrp     x8, #0xf6000
  0x73dd8: ldr      x1, [x8, #0xb88]  ; sel "overlayFooterViewEdgeInsets"
  0x73ddc: mov      x0, x19
  0x73de0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73de4: tbz      w0, #0, #0x73dfc
  0x73de8: adrp     x8, #0xf7000
  0x73dec: ldr      x1, [x8, #0xb18]  ; sel "setOverlayFooterViewEdgeInsets:"
  0x73df0: mov      x0, x19
  0x73df4: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x73df8: b        #0x73e00
  0x73dfc: mov      w0, #0
  0x73e00: and      w21, w21, w0
  0x73e04: mov      x0, x20
  0x73e08: bl       #0xab994  ; objc: _objc_release
  0x73e0c: mov      x0, x19
  0x73e10: bl       #0xab994  ; objc: _objc_release
  0x73e14: and      w0, w21, #1
  0x73e18: ldp      x29, x30, [sp, #0x20]
  0x73e1c: ldp      x20, x19, [sp, #0x10]
  0x73e20: ldp      x22, x21, [sp], #0x30
  0x73e24: retab    

// == [inst] updateContainer:list:combinedListViewController:structuredListViewController:  types={UIEdgeInsets=dddd}16@0:8  imp=0x73e20 entry=0x73e28
  0x73e28: pacibsp  
  0x73e2c: stp      d11, d10, [sp, #-0x60]!
  0x73e30: stp      d9, d8, [sp, #0x10]
  0x73e34: stp      x24, x23, [sp, #0x20]
  0x73e38: stp      x22, x21, [sp, #0x30]
  0x73e3c: stp      x20, x19, [sp, #0x40]
  0x73e40: stp      x29, x30, [sp, #0x50]
  0x73e44: add      x29, sp, #0x50
  0x73e48: mov      x21, x5
  0x73e4c: mov      x22, x4
  0x73e50: mov      x20, x3
  0x73e54: mov      x23, x0
  0x73e58: mov      x0, x2
  0x73e5c: bl       #0xab9a4  ; objc: _objc_retain
  0x73e60: mov      x19, x0
  0x73e64: mov      x0, x20
  0x73e68: bl       #0xab9a4  ; objc: _objc_retain
  0x73e6c: mov      x20, x0
  0x73e70: mov      x0, x21
  0x73e74: bl       #0xab9a4  ; objc: _objc_retain
  0x73e78: mov      x21, x0
  0x73e7c: mov      x0, x23
  0x73e80: mov      x2, x22
  0x73e84: mov      x3, x21
  0x73e88: bl       #0xb2b40  ; objc: requestedInsetsForCombinedListViewController:structuredListViewController:
  0x73e8c: fmov     d8, d0
  0x73e90: fmov     d9, d1
  0x73e94: fmov     d10, d2
  0x73e98: fmov     d11, d3
  0x73e9c: mov      x0, x23
  0x73ea0: bl       #0xb1a60  ; objc: originalInsets
  0x73ea4: fcmp     d11, d3
  0x73ea8: fccmp    d8, d0, #0, eq
  0x73eac: fccmp    d9, d1, #0, eq
  0x73eb0: fccmp    d10, d2, #0, eq
  0x73eb4: csel     x2, xzr, x19, eq
  0x73eb8: mov      x0, x23
  0x73ebc: bl       #0xb3260  ; objc: setAdjustedListView:
  0x73ec0: mov      x0, x19
  0x73ec4: bl       #0xaef00  ; objc: footerInsets
  0x73ec8: fcmp     d9, d1
  0x73ecc: cset     w8, ne
  0x73ed0: fcmp     d8, d0
  0x73ed4: csinc    w8, w8, wzr, eq
  0x73ed8: fcmp     d11, d3
  0x73edc: csinc    w8, w8, wzr, eq
  0x73ee0: fcmp     d10, d2
  0x73ee4: csinc    w22, w8, wzr, eq
  0x73ee8: cmp      w22, #1
  0x73eec: b.ne     #0x73f10
  0x73ef0: mov      x0, x20
  0x73ef4: bl       #0xaef60  ; objc: frame
  0x73ef8: fmov     d0, d2
  0x73efc: fmov     d1, d3
  0x73f00: mov      x0, x21
  0x73f04: bl       #0xabea0  ; objc: _updateListEdgeInsetsForSize:
  0x73f08: mov      x0, x19
  0x73f0c: bl       #0xb55e0  ; objc: setNeedsLayout
  0x73f10: mov      x0, x21
  0x73f14: bl       #0xab994  ; objc: _objc_release
  0x73f18: mov      x0, x20
  0x73f1c: bl       #0xab994  ; objc: _objc_release
  0x73f20: mov      x0, x19
  0x73f24: bl       #0xab994  ; objc: _objc_release
  0x73f28: mov      x0, x22
  0x73f2c: ldp      x29, x30, [sp, #0x50]
  0x73f30: ldp      x20, x19, [sp, #0x40]
  0x73f34: ldp      x22, x21, [sp, #0x30]
  0x73f38: ldp      x24, x23, [sp, #0x20]
  0x73f3c: ldp      d9, d8, [sp, #0x10]
  0x73f40: ldp      d11, d10, [sp], #0x60
  0x73f44: retab    

// == [inst] updateListView:combinedListViewController:structuredListViewController:  types={UIEdgeInsets=dddd}16@0:8  imp=0x73f40 entry=0x73f48
  0x73f48: pacibsp  
  0x73f4c: stp      d11, d10, [sp, #-0x50]!
  0x73f50: stp      d9, d8, [sp, #0x10]
  0x73f54: stp      x22, x21, [sp, #0x20]
  0x73f58: stp      x20, x19, [sp, #0x30]
  0x73f5c: stp      x29, x30, [sp, #0x40]
  0x73f60: add      x29, sp, #0x40
  0x73f64: mov      x20, x4
  0x73f68: mov      x21, x3
  0x73f6c: mov      x22, x0
  0x73f70: mov      x0, x2
  0x73f74: bl       #0xab9a4  ; objc: _objc_retain
  0x73f78: mov      x19, x0
  0x73f7c: mov      x0, x22
  0x73f80: mov      x2, x21
  0x73f84: mov      x3, x20
  0x73f88: bl       #0xb2b40  ; objc: requestedInsetsForCombinedListViewController:structuredListViewController:
  0x73f8c: fmov     d8, d0
  0x73f90: fmov     d9, d1
  0x73f94: fmov     d10, d2
  0x73f98: fmov     d11, d3
  0x73f9c: mov      x0, x22
  0x73fa0: bl       #0xb1a60  ; objc: originalInsets
  0x73fa4: fcmp     d11, d3
  0x73fa8: fccmp    d8, d0, #0, eq
  0x73fac: fccmp    d9, d1, #0, eq
  0x73fb0: fccmp    d10, d2, #0, eq
  0x73fb4: csel     x2, xzr, x19, eq
  0x73fb8: mov      x0, x22
  0x73fbc: bl       #0xb3260  ; objc: setAdjustedListView:
  0x73fc0: mov      x0, x19
  0x73fc4: bl       #0xb1c20  ; objc: overlayFooterViewEdgeInsets
  0x73fc8: fcmp     d9, d1
  0x73fcc: cset     w8, ne
  0x73fd0: fcmp     d8, d0
  0x73fd4: csinc    w8, w8, wzr, eq
  0x73fd8: fcmp     d11, d3
  0x73fdc: csinc    w8, w8, wzr, eq
  0x73fe0: fcmp     d10, d2
  0x73fe4: csinc    w20, w8, wzr, eq
  0x73fe8: cmp      w20, #1
  0x73fec: b.ne     #0x74010
  0x73ff0: mov      x0, x19
  0x73ff4: fmov     d0, d8
  0x73ff8: fmov     d1, d9
  0x73ffc: fmov     d2, d10
  0x74000: fmov     d3, d11
  0x74004: bl       #0xb5a60  ; objc: setOverlayFooterViewEdgeInsets:
  0x74008: mov      x0, x19
  0x7400c: bl       #0xb55e0  ; objc: setNeedsLayout
  0x74010: mov      x0, x19
  0x74014: bl       #0xab994  ; objc: _objc_release
  0x74018: mov      x0, x20
  0x7401c: ldp      x29, x30, [sp, #0x40]
  0x74020: ldp      x20, x19, [sp, #0x30]
  0x74024: ldp      x22, x21, [sp, #0x20]
  0x74028: ldp      d9, d8, [sp, #0x10]
  0x7402c: ldp      d11, d10, [sp], #0x50
  0x74030: retab    

// == [inst] updateListMinYForCombinedListViewController:  types=#16@0:8  imp=0x7402c entry=0x74034
  0x74034: pacibsp  
  0x74038: stp      d9, d8, [sp, #-0x40]!
  0x7403c: stp      x22, x21, [sp, #0x10]
  0x74040: stp      x20, x19, [sp, #0x20]
  0x74044: stp      x29, x30, [sp, #0x30]
  0x74048: add      x29, sp, #0x30
  0x7404c: mov      x20, x0
  0x74050: mov      x0, x2
  0x74054: bl       #0xab9a4  ; objc: _objc_retain
  0x74058: mov      x19, x0
  0x7405c: mov      x0, x20
  0x74060: bl       #0xae500  ; objc: dock
  0x74064: mov      x29, x29
  0x74068: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7406c: mov      x21, x0
  0x74070: bl       #0xae5a0  ; objc: dockVisible
  0x74074: movi     d8, #0000000000000000
  0x74078: cbz      w0, #0x740a0
  0x7407c: mov      x0, x20
  0x74080: bl       #0xae500  ; objc: dock
  0x74084: mov      x29, x29
  0x74088: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7408c: mov      x22, x0
  0x74090: bl       #0xad660  ; objc: complicationContainerHeight
  0x74094: fmov     d8, d0
  0x74098: mov      x0, x22
  0x7409c: bl       #0xab994  ; objc: _objc_release
  0x740a0: mov      x0, x21
  0x740a4: bl       #0xab994  ; objc: _objc_release
  0x740a8: mov      x0, x20
  0x740ac: bl       #0xac6e0  ; objc: appliedListMinYAdjustment
  0x740b0: fabd     d0, d8, d0
  0x740b4: fmov     d1, #0.50000000
  0x740b8: fcmp     d0, d1
  0x740bc: b.ls     #0x740f0
  0x740c0: adrp     x8, #0xf6000
  0x740c4: ldr      x1, [x8, #0x650]  ; sel "layoutListView"
  0x740c8: mov      x0, x19
  0x740cc: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x740d0: tbz      w0, #0, #0x740f0
  0x740d4: mov      x0, x20
  0x740d8: fmov     d0, d8
  0x740dc: bl       #0xb33a0  ; objc: setAppliedListMinYAdjustment:
  0x740e0: mov      x0, x19
  0x740e4: bl       #0xb0740  ; objc: layoutListView
  0x740e8: mov      w20, #1
  0x740ec: b        #0x740f4
  0x740f0: mov      w20, #0
  0x740f4: mov      x0, x19
  0x740f8: bl       #0xab994  ; objc: _objc_release
  0x740fc: mov      x0, x20
  0x74100: ldp      x29, x30, [sp, #0x30]
  0x74104: ldp      x20, x19, [sp, #0x20]
  0x74108: ldp      x22, x21, [sp, #0x10]
  0x7410c: ldp      d9, d8, [sp], #0x40
  0x74110: retab    

// == [inst] refreshVisibleRectForList:container:structuredListViewController:  types={UIEdgeInsets=dddd}16@0:8  imp=0x7410c entry=0x74114
  0x74114: pacibsp  
  0x74118: stp      x22, x21, [sp, #-0x30]!
  0x7411c: stp      x20, x19, [sp, #0x10]
  0x74120: stp      x29, x30, [sp, #0x20]
  0x74124: add      x29, sp, #0x20
  0x74128: mov      x21, x4
  0x7412c: mov      x20, x3
  0x74130: mov      x22, x0
  0x74134: mov      x0, x2
  0x74138: bl       #0xab9a4  ; objc: _objc_retain
  0x7413c: mov      x19, x0
  0x74140: mov      x0, x20
  0x74144: bl       #0xab9a4  ; objc: _objc_retain
  0x74148: mov      x20, x0
  0x7414c: mov      x0, x22
  0x74150: mov      x2, x21
  0x74154: bl       #0xb0ca0  ; objc: listModelForStructuredListViewController:
  0x74158: mov      x29, x29
  0x7415c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74160: mov      x21, x0
  0x74164: adrp     x8, #0xf8000
  0x74168: ldr      x1, [x8, #0x7c0]  ; sel "updateListViewVisibleRectForSize:"
  0x7416c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x74170: tbz      w0, #0, #0x741c4
  0x74174: mov      x0, x19
  0x74178: bl       #0xaef60  ; objc: frame
  0x7417c: fmov     d0, d2
  0x74180: fmov     d1, d3
  0x74184: mov      x0, x21
  0x74188: bl       #0xb8d00  ; objc: updateListViewVisibleRectForSize:
  0x7418c: mov      x0, x19
  0x74190: bl       #0xb0720  ; objc: layoutIfNeeded
  0x74194: mov      x0, x20
  0x74198: bl       #0xb0720  ; objc: layoutIfNeeded
  0x7419c: adrp     x8, #0xf6000
  0x741a0: ldr      x1, [x8, #0x540]  ; sel "isNotificationHistoryRevealed"
  0x741a4: mov      x0, x21
  0x741a8: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x741ac: tbz      w0, #0, #0x741ec
  0x741b0: mov      x0, x21
  0x741b4: bl       #0xb0300  ; objc: isNotificationHistoryRevealed
  0x741b8: mov      x22, x0
  0x741bc: cbnz     x20, #0x741f4
  0x741c0: b        #0x7422c
  0x741c4: adrp     x8, #0xf8000
  0x741c8: ldr      x1, [x8, #0x7b8]  ; sel "updateListViewVisibleRect"
  0x741cc: mov      x0, x21
  0x741d0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x741d4: tbz      w0, #0, #0x7422c
  0x741d8: mov      x0, x21
  0x741dc: bl       #0xb8ce0  ; objc: updateListViewVisibleRect
  0x741e0: mov      x0, x19
  0x741e4: bl       #0xb0720  ; objc: layoutIfNeeded
  0x741e8: b        #0x7422c
  0x741ec: mov      w22, #0
  0x741f0: cbz      x20, #0x7422c
  0x741f4: adrp     x8, #0xf5000
  0x741f8: ldr      x1, [x8, #0x410]
  0x741fc: mov      x0, x21
  0x74200: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x74204: orn      w8, w22, w0
  0x74208: tbnz     w8, #0, #0x7422c
  0x7420c: mov      x0, x19
  0x74210: bl       #0xb0420  ; objc: isTracking
  0x74214: tbnz     w0, #0, #0x7422c
  0x74218: mov      x0, x19
  0x7421c: bl       #0xb00a0  ; objc: isDecelerating
  0x74220: tbnz     w0, #0, #0x7422c
  0x74224: mov      x0, x21
  0x74228: bl       #0xabe40  ; objc: _scrollToSystemPreferredPageTypeIfPossible
  0x7422c: mov      x0, x21
  0x74230: bl       #0xab994  ; objc: _objc_release
  0x74234: mov      x0, x20
  0x74238: bl       #0xab994  ; objc: _objc_release
  0x7423c: mov      x0, x19
  0x74240: ldp      x29, x30, [sp, #0x20]
  0x74244: ldp      x20, x19, [sp, #0x10]
  0x74248: ldp      x22, x21, [sp], #0x30
  0x7424c: autibsp  
  0x74250: eor      x16, x30, x30, lsl #1
  0x74254: tbz      x16, #0x3e, #0x7425c
  0x74258: brk      #0xc471
  0x7425c: b        #0xab994  ; objc: _objc_release

// == [inst] coverSheetViewController  types=@16@0:8  imp=0x74258 entry=0x74260
  0x74260: pacibsp  
  0x74264: stp      x29, x30, [sp, #-0x10]!
  0x74268: mov      x29, sp
  0x7426c: add      x0, x0, #8
  0x74270: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x74274: ldp      x29, x30, [sp], #0x10
  0x74278: autibsp  
  0x7427c: eor      x16, x30, x30, lsl #1
  0x74280: tbz      x16, #0x3e, #0x74288
  0x74284: brk      #0xc471
  0x74288: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x7428c: mov      x1, x2
  0x74290: add      x0, x0, #8
  0x74294: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] setCoverSheetViewController:  types=@16@0:8  imp=0x74284 entry=0x7428c
  0x7428c: mov      x1, x2
  0x74290: add      x0, x0, #8
  0x74294: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] dock  types=@16@0:8  imp=0x74290 entry=0x74298
  0x74298: pacibsp  
  0x7429c: stp      x29, x30, [sp, #-0x10]!
  0x742a0: mov      x29, sp
  0x742a4: add      x0, x0, #0x10
  0x742a8: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x742ac: ldp      x29, x30, [sp], #0x10
  0x742b0: autibsp  
  0x742b4: eor      x16, x30, x30, lsl #1
  0x742b8: tbz      x16, #0x3e, #0x742c0
  0x742bc: brk      #0xc471
  0x742c0: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x742c4: mov      x1, x2
  0x742c8: add      x0, x0, #0x10
  0x742cc: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] setDock:  types=@16@0:8  imp=0x742bc entry=0x742c4
  0x742c4: mov      x1, x2
  0x742c8: add      x0, x0, #0x10
  0x742cc: b        #0xaba24  ; objc: _objc_storeWeak

// == [inst] adjustedListView  types=@16@0:8  imp=0x742c8 entry=0x742d0
  0x742d0: pacibsp  
  0x742d4: stp      x29, x30, [sp, #-0x10]!
  0x742d8: mov      x29, sp
  0x742dc: add      x0, x0, #0x18
  0x742e0: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x742e4: ldp      x29, x30, [sp], #0x10
  0x742e8: autibsp  
  0x742ec: eor      x16, x30, x30, lsl #1
  0x742f0: tbz      x16, #0x3e, #0x742f8
  0x742f4: brk      #0xc471
  0x742f8: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x742fc: mov      x1, x2
  0x74300: add      x0, x0, #0x18
  0x74304: b        #0xaba24  ; objc: _objc_storeWeak
  0x74308: ldp      d0, d1, [x0, #0x30]
  0x7430c: ldp      d2, d3, [x0, #0x40]
  0x74310: ret      
  0x74314: stp      d0, d1, [x0, #0x30]
  0x74318: stp      d2, d3, [x0, #0x40]
  0x7431c: ret      
  0x74320: ldr      d0, [x0, #0x20]
  0x74324: ret      
  0x74328: str      d0, [x0, #0x20]
  0x7432c: ret      
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] setAdjustedListView:  types=@16@0:8  imp=0x742f4 entry=0x742fc
  0x742fc: mov      x1, x2
  0x74300: add      x0, x0, #0x18
  0x74304: b        #0xaba24  ; objc: _objc_storeWeak
  0x74308: ldp      d0, d1, [x0, #0x30]
  0x7430c: ldp      d2, d3, [x0, #0x40]
  0x74310: ret      
  0x74314: stp      d0, d1, [x0, #0x30]
  0x74318: stp      d2, d3, [x0, #0x40]
  0x7431c: ret      
  0x74320: ldr      d0, [x0, #0x20]
  0x74324: ret      
  0x74328: str      d0, [x0, #0x20]
  0x7432c: ret      
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] originalInsets  types={UIEdgeInsets=dddd}16@0:8  imp=0x74300 entry=0x74308
  0x74308: ldp      d0, d1, [x0, #0x30]
  0x7430c: ldp      d2, d3, [x0, #0x40]
  0x74310: ret      
  0x74314: stp      d0, d1, [x0, #0x30]
  0x74318: stp      d2, d3, [x0, #0x40]
  0x7431c: ret      
  0x74320: ldr      d0, [x0, #0x20]
  0x74324: ret      
  0x74328: str      d0, [x0, #0x20]
  0x7432c: ret      
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] setOriginalInsets:  types={UIEdgeInsets=dddd}16@0:8  imp=0x7430c entry=0x74314
  0x74314: stp      d0, d1, [x0, #0x30]
  0x74318: stp      d2, d3, [x0, #0x40]
  0x7431c: ret      
  0x74320: ldr      d0, [x0, #0x20]
  0x74324: ret      
  0x74328: str      d0, [x0, #0x20]
  0x7432c: ret      
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] footerCenterDistanceFromListBottom  types=d16@0:8  imp=0x74318 entry=0x74320
  0x74320: ldr      d0, [x0, #0x20]
  0x74324: ret      
  0x74328: str      d0, [x0, #0x20]
  0x7432c: ret      
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] setFooterCenterDistanceFromListBottom:  types=d16@0:8  imp=0x74320 entry=0x74328
  0x74328: str      d0, [x0, #0x20]
  0x7432c: ret      
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] appliedListMinYAdjustment  types=d16@0:8  imp=0x74328 entry=0x74330
  0x74330: ldr      d0, [x0, #0x28]
  0x74334: ret      
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] setAppliedListMinYAdjustment:  types=d16@0:8  imp=0x74330 entry=0x74338
  0x74338: str      d0, [x0, #0x28]
  0x7433c: ret      

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x74338 entry=0x74340
  0x74340: pacibsp  
  0x74344: stp      x20, x19, [sp, #-0x20]!
  0x74348: stp      x29, x30, [sp, #0x10]
  0x7434c: add      x29, sp, #0x10
  0x74350: mov      x19, x0
  0x74354: add      x0, x0, #0x18
  0x74358: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x7435c: add      x0, x19, #0x10
  0x74360: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x74364: add      x0, x19, #8
  0x74368: ldp      x29, x30, [sp, #0x10]
  0x7436c: ldp      x20, x19, [sp], #0x20
  0x74370: autibsp  
  0x74374: eor      x16, x30, x30, lsl #1
  0x74378: tbz      x16, #0x3e, #0x74380
  0x7437c: brk      #0xc471
  0x74380: b        #0xab8b4  ; objc: _objc_destroyWeak
