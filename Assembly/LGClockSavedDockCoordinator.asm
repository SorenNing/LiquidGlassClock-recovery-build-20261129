// LGClockSavedDockCoordinator : NSObject  instanceSize=96
//   +0x08 B                                  _enabled
//   +0x09 B                                  _attached
//   +0x0a B                                  _updatingWallpaperDepthSettings
//   +0x10 @"LGClockSavedNotificationList"    _notificationList
//   +0x18 @"CSCoverSheetViewController"      _coverSheetViewController
//   +0x20 @"CSProminentLayoutController"     _layoutController
//   +0x28 @"BSUIVibrancyEffectView"          _hostView
//   +0x30 d                                  _dockTopY
//   +0x38 d                                  _dockBottomY
//   +0x40 @"NSMapTable"                      _depthEligibilityByReplica
//   +0x48 @"NSMapTable"                      _nativeDepthVetoByScene
//   +0x50 @"NSMapTable"                      _depthSceneByReplica
//   +0x58 @"NSHashTable"                     _overriddenDepthScenes

// == [inst] initWithCoverSheetViewController:  types=None  imp=0x746a0 entry=0x746a8
  0x746a8: pacibsp  
  0x746ac: sub      sp, sp, #0x40
  0x746b0: stp      x22, x21, [sp, #0x10]
  0x746b4: stp      x20, x19, [sp, #0x20]
  0x746b8: stp      x29, x30, [sp, #0x30]
  0x746bc: add      x29, sp, #0x30
  0x746c0: mov      x20, x0
  0x746c4: mov      x0, x2
  0x746c8: bl       #0xab9a4  ; objc: _objc_retain
  0x746cc: mov      x19, x0
  0x746d0: adrp     x8, #0xf9000
  0x746d4: ldr      x8, [x8, #0x200]  ; classref LGClockSavedDockCoordinator
  0x746d8: stp      x20, x8, [sp]
  0x746dc: adrp     x8, #0xf5000
  0x746e0: ldr      x1, [x8, #0x168]  ; sel "init"
  0x746e4: mov      x0, sp
  0x746e8: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x746ec: mov      x20, x0
  0x746f0: cbz      x0, #0x74818
  0x746f4: add      x0, x20, #0x18
  0x746f8: mov      x1, x19
  0x746fc: bl       #0xaba24  ; objc: _objc_storeWeak
  0x74700: adrp     x8, #0xf9000
  0x74704: ldr      x0, [x8, #0x50]  ; classref LGClockSavedNotificationList
  0x74708: bl       #0xab834  ; objc: _objc_alloc
  0x7470c: mov      x2, x19
  0x74710: mov      x3, x20
  0x74714: bl       #0xafa80  ; objc: initWithCoverSheetViewController:dock:
  0x74718: ldr      x8, [x20, #0x10]
  0x7471c: str      x0, [x20, #0x10]
  0x74720: mov      x0, x8
  0x74724: bl       #0xab994  ; objc: _objc_release
  0x74728: mov      x8, #0x7ff8000000000000
  0x7472c: dup      v0.2d, x8
  0x74730: str      q0, [x20, #0x30]
  0x74734: adrp     x21, #0xf8000
  0x74738: ldr      x0, [x21, #0xee0]  ; classref NSMapTable
  0x7473c: bl       #0xb9340  ; objc: weakToStrongObjectsMapTable
  0x74740: mov      x29, x29
  0x74744: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74748: ldr      x8, [x20, #0x40]
  0x7474c: str      x0, [x20, #0x40]
  0x74750: mov      x0, x8
  0x74754: bl       #0xab994  ; objc: _objc_release
  0x74758: ldr      x0, [x21, #0xee0]
  0x7475c: bl       #0xb9340  ; objc: weakToStrongObjectsMapTable
  0x74760: mov      x29, x29
  0x74764: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74768: ldr      x8, [x20, #0x48]
  0x7476c: str      x0, [x20, #0x48]
  0x74770: mov      x0, x8
  0x74774: bl       #0xab994  ; objc: _objc_release
  0x74778: ldr      x0, [x21, #0xee0]
  0x7477c: bl       #0xb9360  ; objc: weakToWeakObjectsMapTable
  0x74780: mov      x29, x29
  0x74784: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74788: ldr      x8, [x20, #0x50]
  0x7478c: str      x0, [x20, #0x50]
  0x74790: mov      x0, x8
  0x74794: bl       #0xab994  ; objc: _objc_release
  0x74798: adrp     x8, #0xf8000
  0x7479c: ldr      x0, [x8, #0xcd0]  ; classref NSHashTable
  0x747a0: bl       #0xb9320  ; objc: weakObjectsHashTable
  0x747a4: mov      x29, x29
  0x747a8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x747ac: ldr      x8, [x20, #0x58]
  0x747b0: str      x0, [x20, #0x58]
  0x747b4: mov      x0, x8
  0x747b8: bl       #0xab994  ; objc: _objc_release
  0x747bc: adrp     x8, #0xf8000
  0x747c0: ldr      x0, [x8, #0xf80]  ; classref NSNotificationCenter
  0x747c4: bl       #0xae180  ; objc: defaultCenter
  0x747c8: mov      x29, x29
  0x747cc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x747d0: mov      x21, x0
  0x747d4: adrp     x8, #0xf5000
  0x747d8: ldr      x3, [x8, #0x190]  ; sel "prominentDisplayVibrancyDidChange:"
  0x747dc: adrp     x4, #0xe4000
  0x747e0: add      x4, x4, #0x468  ; CFSTR "LGClockSavedProminentDisplayVibrancyDidChangeNotification"
  0x747e4: mov      x2, x20
  0x747e8: mov      x5, #0
  0x747ec: bl       #0xac220  ; objc: addObserver:selector:name:object:
  0x747f0: adrp     x8, #0xf5000
  0x747f4: ldr      x3, [x8, #0x198]  ; sel "prominentDisplayContentAlphaDidChange:"
  0x747f8: adrp     x4, #0xe4000
  0x747fc: add      x4, x4, #0x488  ; CFSTR "LGClockSavedProminentDisplayContentAlphaDidChangeNotification"
  0x74800: mov      x0, x21
  0x74804: mov      x2, x20
  0x74808: mov      x5, #0
  0x7480c: bl       #0xac220  ; objc: addObserver:selector:name:object:
  0x74810: mov      x0, x21
  0x74814: bl       #0xab994  ; objc: _objc_release
  0x74818: mov      x0, x19
  0x7481c: bl       #0xab994  ; objc: _objc_release
  0x74820: mov      x0, x20
  0x74824: ldp      x29, x30, [sp, #0x30]
  0x74828: ldp      x20, x19, [sp, #0x20]
  0x7482c: ldp      x22, x21, [sp, #0x10]
  0x74830: add      sp, sp, #0x40
  0x74834: retab    

// == [inst] dealloc  types=v16@0:8  imp=0x74830 entry=0x74838
  0x74838: pacibsp  
  0x7483c: sub      sp, sp, #0x30
  0x74840: stp      x20, x19, [sp, #0x10]
  0x74844: stp      x29, x30, [sp, #0x20]
  0x74848: add      x29, sp, #0x20
  0x7484c: mov      x19, x0
  0x74850: adrp     x8, #0xf8000
  0x74854: ldr      x0, [x8, #0xf80]  ; classref NSNotificationCenter
  0x74858: bl       #0xae180  ; objc: defaultCenter
  0x7485c: mov      x29, x29
  0x74860: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74864: mov      x20, x0
  0x74868: mov      x2, x19
  0x7486c: bl       #0xb28c0  ; objc: removeObserver:
  0x74870: mov      x0, x20
  0x74874: bl       #0xab994  ; objc: _objc_release
  0x74878: adrp     x8, #0xf9000
  0x7487c: ldr      x8, [x8, #0x200]  ; classref LGClockSavedDockCoordinator
  0x74880: stp      x19, x8, [sp]
  0x74884: adrp     x8, #0xf5000
  0x74888: ldr      x1, [x8, #0xf0]  ; sel "dealloc"
  0x7488c: mov      x0, sp
  0x74890: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x74894: ldp      x29, x30, [sp, #0x20]
  0x74898: ldp      x20, x19, [sp, #0x10]
  0x7489c: add      sp, sp, #0x30
  0x748a0: retab    

// == [inst] setEnabled:  types=B16@0:8  imp=0x7489c entry=0x748a4
  0x748a4: pacibsp  
  0x748a8: stp      x20, x19, [sp, #-0x20]!
  0x748ac: stp      x29, x30, [sp, #0x10]
  0x748b0: add      x29, sp, #0x10
  0x748b4: mov      x19, x0
  0x748b8: strb     w2, [x0, #8]
  0x748bc: bl       #0xb24a0  ; objc: publishDockGeometry
  0x748c0: mov      x0, x19
  0x748c4: ldp      x29, x30, [sp, #0x10]
  0x748c8: ldp      x20, x19, [sp], #0x20
  0x748cc: autibsp  
  0x748d0: eor      x16, x30, x30, lsl #1
  0x748d4: tbz      x16, #0x3e, #0x748dc
  0x748d8: brk      #0xc471
  0x748dc: b        #0xb25c0  ; objc: refresh

// == [inst] refresh  types=v16@0:8  imp=0x748d8 entry=0x748e0
  0x748e0: pacibsp  
  0x748e4: stp      x22, x21, [sp, #-0x30]!
  0x748e8: stp      x20, x19, [sp, #0x10]
  0x748ec: stp      x29, x30, [sp, #0x20]
  0x748f0: add      x29, sp, #0x20
  0x748f4: mov      x19, x0
  0x748f8: bl       #0xb7660  ; objc: shouldHostDock
  0x748fc: cbz      w0, #0x7490c
  0x74900: mov      x0, x19
  0x74904: bl       #0xaca60  ; objc: attachIfNeeded
  0x74908: b        #0x74914
  0x7490c: mov      x0, x19
  0x74910: bl       #0xae2c0  ; objc: detach
  0x74914: mov      x0, x19
  0x74918: bl       #0xaddc0  ; objc: coverSheetViewController
  0x7491c: mov      x29, x29
  0x74920: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74924: mov      x20, x0
  0x74928: bl       #0xb9280  ; objc: viewIfLoaded
  0x7492c: mov      x29, x29
  0x74930: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74934: mov      x21, x0
  0x74938: bl       #0xb55e0  ; objc: setNeedsLayout
  0x7493c: mov      x0, x21
  0x74940: bl       #0xab994  ; objc: _objc_release
  0x74944: mov      x0, x20
  0x74948: bl       #0xab994  ; objc: _objc_release
  0x7494c: mov      x0, x19
  0x74950: bl       #0xb1500  ; objc: notificationList
  0x74954: mov      x29, x29
  0x74958: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7495c: mov      x20, x0
  0x74960: bl       #0xb8c40  ; objc: updateLayout
  0x74964: mov      x0, x20
  0x74968: bl       #0xab994  ; objc: _objc_release
  0x7496c: mov      x0, x19
  0x74970: ldp      x29, x30, [sp, #0x20]
  0x74974: ldp      x20, x19, [sp, #0x10]
  0x74978: ldp      x22, x21, [sp], #0x30
  0x7497c: autibsp  
  0x74980: eor      x16, x30, x30, lsl #1
  0x74984: tbz      x16, #0x3e, #0x7498c
  0x74988: brk      #0xc471
  0x7498c: b        #0xb8ea0  ; objc: updateWallpaperDepthEffectSource

// == [inst] coverSheetViewDidLayout  types=v16@0:8  imp=0x74988 entry=0x74990
  0x74990: pacibsp  
  0x74994: stp      x20, x19, [sp, #-0x20]!
  0x74998: stp      x29, x30, [sp, #0x10]
  0x7499c: add      x29, sp, #0x10
  0x749a0: mov      x19, x0
  0x749a4: bl       #0xb24a0  ; objc: publishDockGeometry
  0x749a8: mov      x0, x19
  0x749ac: bl       #0xb7660  ; objc: shouldHostDock
  0x749b0: tbz      w0, #0, #0x749f4
  0x749b4: mov      x0, x19
  0x749b8: bl       #0xaca60  ; objc: attachIfNeeded
  0x749bc: mov      x0, x19
  0x749c0: bl       #0xaca80  ; objc: attached
  0x749c4: cbz      w0, #0x74a28
  0x749c8: mov      x0, x19
  0x749cc: bl       #0xb0700  ; objc: layoutDock
  0x749d0: mov      x0, x19
  0x749d4: bl       #0xb1500  ; objc: notificationList
  0x749d8: mov      x29, x29
  0x749dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x749e0: mov      x20, x0
  0x749e4: bl       #0xb8c40  ; objc: updateLayout
  0x749e8: mov      x0, x20
  0x749ec: bl       #0xab994  ; objc: _objc_release
  0x749f0: b        #0x74a08
  0x749f4: mov      x0, x19
  0x749f8: bl       #0xaca80  ; objc: attached
  0x749fc: cbz      w0, #0x74a08
  0x74a00: mov      x0, x19
  0x74a04: bl       #0xb25c0  ; objc: refresh
  0x74a08: mov      x0, x19
  0x74a0c: ldp      x29, x30, [sp, #0x10]
  0x74a10: ldp      x20, x19, [sp], #0x20
  0x74a14: autibsp  
  0x74a18: eor      x16, x30, x30, lsl #1
  0x74a1c: tbz      x16, #0x3e, #0x74a24
  0x74a20: brk      #0xc471
  0x74a24: b        #0xb8ea0  ; objc: updateWallpaperDepthEffectSource
  0x74a28: ldp      x29, x30, [sp, #0x10]
  0x74a2c: ldp      x20, x19, [sp], #0x20
  0x74a30: retab    

// == [inst] allowsWallpaperDepthEffect  types=B16@0:8  imp=0x74a2c entry=0x74a34
  0x74a34: pacibsp  
  0x74a38: stp      x22, x21, [sp, #-0x30]!
  0x74a3c: stp      x20, x19, [sp, #0x10]
  0x74a40: stp      x29, x30, [sp, #0x20]
  0x74a44: add      x29, sp, #0x20
  0x74a48: mov      x20, x0
  0x74a4c: bl       #0xaca80  ; objc: attached
  0x74a50: cbz      w0, #0x74ad0
  0x74a54: mov      x0, x20
  0x74a58: bl       #0xae580  ; objc: dockTopY
  0x74a5c: fcmp     d0, d0
  0x74a60: b.vs     #0x74ad0
  0x74a64: mov      x0, x20
  0x74a68: bl       #0xaf800  ; objc: hostView
  0x74a6c: mov      x29, x29
  0x74a70: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74a74: mov      x19, x0
  0x74a78: bl       #0xb0240  ; objc: isHidden
  0x74a7c: tbnz     w0, #0, #0x74ad8
  0x74a80: mov      x0, x20
  0x74a84: bl       #0xb7660  ; objc: shouldHostDock
  0x74a88: cbz      w0, #0x74ad8
  0x74a8c: mov      x0, x20
  0x74a90: bl       #0xaddc0  ; objc: coverSheetViewController
  0x74a94: mov      x29, x29
  0x74a98: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74a9c: mov      x21, x0
  0x74aa0: bl       #0xb9280  ; objc: viewIfLoaded
  0x74aa4: mov      x29, x29
  0x74aa8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74aac: mov      x22, x0
  0x74ab0: bl       #0xacf00  ; objc: bounds
  0x74ab4: fcmp     d3, d2
  0x74ab8: cset     w20, ge
  0x74abc: mov      x0, x22
  0x74ac0: bl       #0xab994  ; objc: _objc_release
  0x74ac4: mov      x0, x21
  0x74ac8: bl       #0xab994  ; objc: _objc_release
  0x74acc: b        #0x74adc
  0x74ad0: mov      w20, #0
  0x74ad4: b        #0x74ae4
  0x74ad8: mov      w20, #0
  0x74adc: mov      x0, x19
  0x74ae0: bl       #0xab994  ; objc: _objc_release
  0x74ae4: mov      x0, x20
  0x74ae8: ldp      x29, x30, [sp, #0x20]
  0x74aec: ldp      x20, x19, [sp, #0x10]
  0x74af0: ldp      x22, x21, [sp], #0x30
  0x74af4: retab    

// == [inst] updateWallpaperDepthEffectSource  types=v16@0:8  imp=0x74af0 entry=0x74af8
  0x74af8: pacibsp  
  0x74afc: sub      sp, sp, #0x150
  0x74b00: stp      x28, x27, [sp, #0xf0]
  0x74b04: stp      x26, x25, [sp, #0x100]
  0x74b08: stp      x24, x23, [sp, #0x110]
  0x74b0c: stp      x22, x21, [sp, #0x120]
  0x74b10: stp      x20, x19, [sp, #0x130]
  0x74b14: stp      x29, x30, [sp, #0x140]
  0x74b18: add      x29, sp, #0x140
  0x74b1c: mov      x20, x0
  0x74b20: adrp     x8, #0xdc000
  0x74b24: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x74b28: ldr      x8, [x8]
  0x74b2c: stur     x8, [x29, #-0x60]
  0x74b30: bl       #0xb8ec0  ; objc: updateWallpaperDepthSettings
  0x74b34: mov      x0, x20
  0x74b38: bl       #0xaddc0  ; objc: coverSheetViewController
  0x74b3c: mov      x29, x29
  0x74b40: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74b44: mov      x21, x0
  0x74b48: bl       #0xb9280  ; objc: viewIfLoaded
  0x74b4c: mov      x29, x29
  0x74b50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74b54: mov      x19, x0
  0x74b58: mov      x0, x21
  0x74b5c: bl       #0xab994  ; objc: _objc_release
  0x74b60: adrp     x8, #0xf8000
  0x74b64: ldr      x1, [x8, #0x938]  ; sel "wallpaperFloatingLayerContainerView"
  0x74b68: mov      x0, x19
  0x74b6c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x74b70: tbz      w0, #0, #0x74d5c
  0x74b74: adrp     x0, #0xe4000
  0x74b78: add      x0, x0, #0x568  ; CFSTR "PBUIPosterFloatingLayerReplica"
  0x74b7c: bl       #0xab314  ; objc: _NSClassFromString
  0x74b80: cbz      x0, #0x74d5c
  0x74b84: mov      x21, x0
  0x74b88: mov      x0, x20
  0x74b8c: bl       #0xac440  ; objc: allowsWallpaperDepthEffect
  0x74b90: str      w0, [sp, #0x1c]
  0x74b94: movi     v0.2d, #0000000000000000
  0x74b98: stp      q0, q0, [sp, #0x20]
  0x74b9c: stp      q0, q0, [sp, #0x40]
  0x74ba0: str      x19, [sp]
  0x74ba4: mov      x0, x19
  0x74ba8: bl       #0xb92e0  ; objc: wallpaperFloatingLayerContainerView
  0x74bac: mov      x29, x29
  0x74bb0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74bb4: mov      x24, x0
  0x74bb8: bl       #0xb8020  ; objc: subviews
  0x74bbc: mov      x29, x29
  0x74bc0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74bc4: mov      x23, x0
  0x74bc8: mov      x0, x24
  0x74bcc: bl       #0xab994  ; objc: _objc_release
  0x74bd0: add      x2, sp, #0x20
  0x74bd4: add      x3, sp, #0x60
  0x74bd8: mov      x0, x23
  0x74bdc: mov      w4, #0x10
  0x74be0: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x74be4: cbz      x0, #0x74d50
  0x74be8: mov      x24, x0
  0x74bec: ldr      x8, [sp, #0x30]
  0x74bf0: ldr      x19, [x8]
  0x74bf4: mov      x22, #0
  0x74bf8: adrp     x8, #0xf7000
  0x74bfc: ldr      x25, [x8, #0xa00]  ; sel "setNeedsSourceUpdate"
  0x74c00: stp      x24, x25, [sp, #8]
  0x74c04: ldr      x8, [sp, #0x30]
  0x74c08: ldr      x8, [x8]
  0x74c0c: cmp      x8, x19
  0x74c10: b.eq     #0x74c1c
  0x74c14: mov      x0, x23
  0x74c18: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x74c1c: ldr      x8, [sp, #0x28]
  0x74c20: ldr      x26, [x8, x22, lsl #3]
  0x74c24: mov      x0, x26
  0x74c28: mov      x1, x21
  0x74c2c: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x74c30: tbz      w0, #0, #0x74d28
  0x74c34: mov      x0, x26
  0x74c38: mov      x1, x25
  0x74c3c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x74c40: tbz      w0, #0, #0x74d28
  0x74c44: mov      x0, x20
  0x74c48: bl       #0xae220  ; objc: depthEligibilityByReplica
  0x74c4c: mov      x29, x29
  0x74c50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74c54: mov      x28, x0
  0x74c58: mov      x2, x26
  0x74c5c: bl       #0xb1800  ; objc: objectForKey:
  0x74c60: mov      x29, x29
  0x74c64: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74c68: mov      x27, x0
  0x74c6c: mov      x0, x28
  0x74c70: bl       #0xab994  ; objc: _objc_release
  0x74c74: cbz      x27, #0x74c8c
  0x74c78: mov      x0, x27
  0x74c7c: bl       #0xacea0  ; objc: boolValue
  0x74c80: ldr      w8, [sp, #0x1c]
  0x74c84: cmp      w8, w0
  0x74c88: b.eq     #0x74d1c
  0x74c8c: mov      x0, x20
  0x74c90: bl       #0xae220  ; objc: depthEligibilityByReplica
  0x74c94: mov      x29, x29
  0x74c98: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74c9c: mov      x28, x0
  0x74ca0: adrp     x8, #0xf8000
  0x74ca4: ldr      x0, [x8, #0xd08]  ; classref NSNumber
  0x74ca8: ldr      w25, [sp, #0x1c]
  0x74cac: mov      x2, x25
  0x74cb0: bl       #0xb1680  ; objc: numberWithBool:
  0x74cb4: mov      x29, x29
  0x74cb8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74cbc: mov      x24, x19
  0x74cc0: mov      x19, x21
  0x74cc4: mov      x21, x23
  0x74cc8: mov      x23, x20
  0x74ccc: mov      x20, x0
  0x74cd0: mov      x0, x28
  0x74cd4: mov      x2, x20
  0x74cd8: mov      x3, x26
  0x74cdc: bl       #0xb56c0  ; objc: setObject:forKey:
  0x74ce0: mov      x0, x20
  0x74ce4: mov      x20, x23
  0x74ce8: mov      x23, x21
  0x74cec: mov      x21, x19
  0x74cf0: mov      x19, x24
  0x74cf4: ldr      x24, [sp, #8]
  0x74cf8: bl       #0xab994  ; objc: _objc_release
  0x74cfc: mov      x0, x28
  0x74d00: bl       #0xab994  ; objc: _objc_release
  0x74d04: tbnz     w25, #0, #0x74d14
  0x74d08: mov      x0, x27
  0x74d0c: bl       #0xacea0  ; objc: boolValue
  0x74d10: cbz      w0, #0x74d1c
  0x74d14: mov      x0, x26
  0x74d18: bl       #0xb5600  ; objc: setNeedsSourceUpdate
  0x74d1c: mov      x0, x27
  0x74d20: bl       #0xab994  ; objc: _objc_release
  0x74d24: ldr      x25, [sp, #0x10]
  0x74d28: add      x22, x22, #1
  0x74d2c: cmp      x24, x22
  0x74d30: b.ne     #0x74c04
  0x74d34: add      x2, sp, #0x20
  0x74d38: add      x3, sp, #0x60
  0x74d3c: mov      x0, x23
  0x74d40: mov      w4, #0x10
  0x74d44: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x74d48: mov      x24, x0
  0x74d4c: cbnz     x0, #0x74bf4
  0x74d50: mov      x0, x23
  0x74d54: bl       #0xab994  ; objc: _objc_release
  0x74d58: ldr      x19, [sp]
  0x74d5c: mov      x0, x19
  0x74d60: bl       #0xab994  ; objc: _objc_release
  0x74d64: ldur     x8, [x29, #-0x60]
  0x74d68: adrp     x9, #0xdc000
  0x74d6c: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x74d70: ldr      x9, [x9]
  0x74d74: cmp      x9, x8
  0x74d78: b.ne     #0x74d9c
  0x74d7c: ldp      x29, x30, [sp, #0x140]
  0x74d80: ldp      x20, x19, [sp, #0x130]
  0x74d84: ldp      x22, x21, [sp, #0x120]
  0x74d88: ldp      x24, x23, [sp, #0x110]
  0x74d8c: ldp      x26, x25, [sp, #0x100]
  0x74d90: ldp      x28, x27, [sp, #0xf0]
  0x74d94: add      sp, sp, #0x150
  0x74d98: retab    
  0x74d9c: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] registerWallpaperDepthScene:forReplica:  types=@"UIView"16@0:8  imp=0x74d98 entry=0x74da0
  0x74da0: pacibsp  
  0x74da4: sub      sp, sp, #0x80
  0x74da8: stp      x26, x25, [sp, #0x30]
  0x74dac: stp      x24, x23, [sp, #0x40]
  0x74db0: stp      x22, x21, [sp, #0x50]
  0x74db4: stp      x20, x19, [sp, #0x60]
  0x74db8: stp      x29, x30, [sp, #0x70]
  0x74dbc: add      x29, sp, #0x70
  0x74dc0: mov      x20, x3
  0x74dc4: mov      x21, x0
  0x74dc8: mov      x0, x2
  0x74dcc: bl       #0xab9a4  ; objc: _objc_retain
  0x74dd0: mov      x19, x0
  0x74dd4: mov      x0, x20
  0x74dd8: bl       #0xab9a4  ; objc: _objc_retain
  0x74ddc: mov      x20, x0
  0x74de0: cbz      x19, #0x74fc8
  0x74de4: cbz      x20, #0x74fc8
  0x74de8: mov      x0, x19
  0x74dec: bl       #0xb7580  ; objc: settings
  0x74df0: mov      x29, x29
  0x74df4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74df8: mov      x22, x0
  0x74dfc: adrp     x8, #0xf6000
  0x74e00: ldr      x1, [x8, #0xc90]  ; sel "pr_isDepthEffectDisallowed"
  0x74e04: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x74e08: tbz      w0, #0, #0x74fc0
  0x74e0c: adrp     x8, #0xf8000
  0x74e10: ldr      x1, [x8, #0x7f0]  ; sel "updateSettings:withTransitionContext:"
  0x74e14: mov      x0, x19
  0x74e18: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x74e1c: mov      x23, x0
  0x74e20: mov      x0, x22
  0x74e24: bl       #0xab994  ; objc: _objc_release
  0x74e28: tbz      w23, #0, #0x74fc8
  0x74e2c: mov      x0, x21
  0x74e30: bl       #0xae240  ; objc: depthSceneByReplica
  0x74e34: mov      x29, x29
  0x74e38: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74e3c: mov      x22, x0
  0x74e40: mov      x2, x20
  0x74e44: bl       #0xb1800  ; objc: objectForKey:
  0x74e48: mov      x29, x29
  0x74e4c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74e50: mov      x23, x0
  0x74e54: cmp      x0, x19
  0x74e58: b.eq     #0x74ff4
  0x74e5c: mov      x0, x23
  0x74e60: bl       #0xab994  ; objc: _objc_release
  0x74e64: mov      x0, x22
  0x74e68: bl       #0xab994  ; objc: _objc_release
  0x74e6c: mov      x0, x21
  0x74e70: bl       #0xae240  ; objc: depthSceneByReplica
  0x74e74: mov      x29, x29
  0x74e78: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74e7c: mov      x22, x0
  0x74e80: mov      x2, x19
  0x74e84: mov      x3, x20
  0x74e88: bl       #0xb56c0  ; objc: setObject:forKey:
  0x74e8c: mov      x0, x22
  0x74e90: bl       #0xab994  ; objc: _objc_release
  0x74e94: mov      x0, x21
  0x74e98: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x74e9c: mov      x29, x29
  0x74ea0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74ea4: mov      x22, x0
  0x74ea8: mov      x2, x19
  0x74eac: bl       #0xb1800  ; objc: objectForKey:
  0x74eb0: mov      x29, x29
  0x74eb4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74eb8: mov      x23, x0
  0x74ebc: bl       #0xab994  ; objc: _objc_release
  0x74ec0: mov      x0, x22
  0x74ec4: bl       #0xab994  ; objc: _objc_release
  0x74ec8: cbnz     x23, #0x74f40
  0x74ecc: mov      x0, x21
  0x74ed0: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x74ed4: mov      x29, x29
  0x74ed8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74edc: mov      x22, x0
  0x74ee0: adrp     x8, #0xf8000
  0x74ee4: ldr      x23, [x8, #0xd08]  ; classref NSNumber
  0x74ee8: mov      x0, x19
  0x74eec: bl       #0xb7580  ; objc: settings
  0x74ef0: mov      x29, x29
  0x74ef4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74ef8: mov      x24, x0
  0x74efc: bl       #0xb2040  ; objc: pr_isDepthEffectDisallowed
  0x74f00: mov      x2, x0
  0x74f04: mov      x0, x23
  0x74f08: bl       #0xb1680  ; objc: numberWithBool:
  0x74f0c: mov      x29, x29
  0x74f10: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74f14: mov      x23, x0
  0x74f18: mov      x0, x22
  0x74f1c: mov      x2, x23
  0x74f20: mov      x3, x19
  0x74f24: bl       #0xb56c0  ; objc: setObject:forKey:
  0x74f28: mov      x0, x23
  0x74f2c: bl       #0xab994  ; objc: _objc_release
  0x74f30: mov      x0, x24
  0x74f34: bl       #0xab994  ; objc: _objc_release
  0x74f38: mov      x0, x22
  0x74f3c: bl       #0xab994  ; objc: _objc_release
  0x74f40: add      x0, sp, #0x28
  0x74f44: mov      x1, x21
  0x74f48: bl       #0xab914  ; objc: _objc_initWeak
  0x74f4c: mov      x21, sp
  0x74f50: adrp     x16, #0xdc000
  0x74f54: ldr      x16, [x16, #0x930]  ; classref __NSConcreteStackBlock
  0x74f58: mov      x17, x21
  0x74f5c: movk     x17, #0x6ae1, lsl #48
  0x74f60: pacda    x16, x17
  0x74f64: str      x16, [sp]
  0x74f68: adrp     x8, #0xc5000
  0x74f6c: ldr      d0, [x8, #0x8f0]
  0x74f70: str      d0, [sp, #8]
  0x74f74: add      x8, x21, #0x10
  0x74f78: adrp     x16, #0x75000
  0x74f7c: add      x16, x16, #0x40
  0x74f80: pacia    x16, x8
  0x74f84: adrp     x8, #0xdd000
  0x74f88: add      x8, x8, #0x80
  0x74f8c: stp      x16, x8, [sp, #0x10]
  0x74f90: add      x0, x21, #0x20
  0x74f94: add      x1, sp, #0x28
  0x74f98: bl       #0xab8a4  ; objc: _objc_copyWeak
  0x74f9c: adrp     x0, #0xdc000
  0x74fa0: ldr      x0, [x0, #0x940]  ; classref __dispatch_main_q
  0x74fa4: mov      x1, sp
  0x74fa8: bl       #0xab594  ; objc: _dispatch_async
  0x74fac: add      x0, x21, #0x20
  0x74fb0: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x74fb4: add      x0, sp, #0x28
  0x74fb8: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x74fbc: b        #0x74fc8
  0x74fc0: mov      x0, x22
  0x74fc4: bl       #0xab994  ; objc: _objc_release
  0x74fc8: mov      x0, x20
  0x74fcc: bl       #0xab994  ; objc: _objc_release
  0x74fd0: mov      x0, x19
  0x74fd4: bl       #0xab994  ; objc: _objc_release
  0x74fd8: ldp      x29, x30, [sp, #0x70]
  0x74fdc: ldp      x20, x19, [sp, #0x60]
  0x74fe0: ldp      x22, x21, [sp, #0x50]
  0x74fe4: ldp      x24, x23, [sp, #0x40]
  0x74fe8: ldp      x26, x25, [sp, #0x30]
  0x74fec: add      sp, sp, #0x80
  0x74ff0: retab    
  0x74ff4: mov      x0, x21
  0x74ff8: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x74ffc: mov      x29, x29
  0x75000: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75004: mov      x24, x0
  0x75008: mov      x2, x19
  0x7500c: bl       #0xb1800  ; objc: objectForKey:
  0x75010: mov      x29, x29
  0x75014: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75018: mov      x25, x0
  0x7501c: bl       #0xab994  ; objc: _objc_release
  0x75020: mov      x0, x24
  0x75024: bl       #0xab994  ; objc: _objc_release
  0x75028: mov      x0, x23
  0x7502c: bl       #0xab994  ; objc: _objc_release
  0x75030: mov      x0, x22
  0x75034: bl       #0xab994  ; objc: _objc_release
  0x75038: cbnz     x25, #0x74fc8
  0x7503c: b        #0x74e6c

// == [inst] hasWallpaperDepthReplicaForScene:  types=#16@0:8  imp=0x75078 entry=0x75080
  0x75080: pacibsp  
  0x75084: sub      sp, sp, #0x130
  0x75088: stp      x28, x27, [sp, #0xd0]
  0x7508c: stp      x26, x25, [sp, #0xe0]
  0x75090: stp      x24, x23, [sp, #0xf0]
  0x75094: stp      x22, x21, [sp, #0x100]
  0x75098: stp      x20, x19, [sp, #0x110]
  0x7509c: stp      x29, x30, [sp, #0x120]
  0x750a0: add      x29, sp, #0x120
  0x750a4: mov      x21, x0
  0x750a8: adrp     x8, #0xdc000
  0x750ac: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x750b0: ldr      x8, [x8]
  0x750b4: stur     x8, [x29, #-0x58]
  0x750b8: mov      x0, x2
  0x750bc: bl       #0xab9a4  ; objc: _objc_retain
  0x750c0: mov      x19, x0
  0x750c4: mov      x0, x21
  0x750c8: bl       #0xaddc0  ; objc: coverSheetViewController
  0x750cc: mov      x29, x29
  0x750d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x750d4: mov      x22, x0
  0x750d8: bl       #0xb9280  ; objc: viewIfLoaded
  0x750dc: mov      x29, x29
  0x750e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x750e4: mov      x20, x0
  0x750e8: mov      x0, x22
  0x750ec: bl       #0xab994  ; objc: _objc_release
  0x750f0: adrp     x8, #0xf8000
  0x750f4: ldr      x1, [x8, #0x938]  ; sel "wallpaperFloatingLayerContainerView"
  0x750f8: mov      x0, x20
  0x750fc: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x75100: tbz      w0, #0, #0x751f0
  0x75104: movi     v0.2d, #0000000000000000
  0x75108: stp      q0, q0, [sp, #0x20]
  0x7510c: stp      q0, q0, [sp]
  0x75110: mov      x0, x20
  0x75114: bl       #0xb92e0  ; objc: wallpaperFloatingLayerContainerView
  0x75118: mov      x29, x29
  0x7511c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75120: mov      x23, x0
  0x75124: bl       #0xb8020  ; objc: subviews
  0x75128: mov      x29, x29
  0x7512c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75130: mov      x22, x0
  0x75134: mov      x0, x23
  0x75138: bl       #0xab994  ; objc: _objc_release
  0x7513c: mov      x2, sp
  0x75140: add      x3, sp, #0x48
  0x75144: mov      x0, x22
  0x75148: mov      w4, #0x10
  0x7514c: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x75150: cbz      x0, #0x751e8
  0x75154: mov      x23, x0
  0x75158: ldr      x8, [sp, #0x10]
  0x7515c: ldr      x26, [x8]
  0x75160: mov      x27, #0
  0x75164: ldr      x8, [sp, #0x10]
  0x75168: ldr      x8, [x8]
  0x7516c: cmp      x8, x26
  0x75170: b.eq     #0x7517c
  0x75174: mov      x0, x22
  0x75178: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x7517c: ldr      x8, [sp, #8]
  0x75180: ldr      x24, [x8, x27, lsl #3]
  0x75184: mov      x0, x21
  0x75188: bl       #0xae240  ; objc: depthSceneByReplica
  0x7518c: mov      x29, x29
  0x75190: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75194: mov      x25, x0
  0x75198: mov      x2, x24
  0x7519c: bl       #0xb1800  ; objc: objectForKey:
  0x751a0: mov      x29, x29
  0x751a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x751a8: mov      x24, x0
  0x751ac: bl       #0xab994  ; objc: _objc_release
  0x751b0: mov      x0, x25
  0x751b4: bl       #0xab994  ; objc: _objc_release
  0x751b8: cmp      x24, x19
  0x751bc: b.eq     #0x751f8
  0x751c0: add      x27, x27, #1
  0x751c4: cmp      x23, x27
  0x751c8: b.ne     #0x75164
  0x751cc: mov      x2, sp
  0x751d0: add      x3, sp, #0x48
  0x751d4: mov      x0, x22
  0x751d8: mov      w4, #0x10
  0x751dc: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x751e0: mov      x23, x0
  0x751e4: cbnz     x0, #0x75160
  0x751e8: mov      w21, #0
  0x751ec: b        #0x751fc
  0x751f0: mov      w21, #0
  0x751f4: b        #0x75204
  0x751f8: mov      w21, #1
  0x751fc: mov      x0, x22
  0x75200: bl       #0xab994  ; objc: _objc_release
  0x75204: mov      x0, x20
  0x75208: bl       #0xab994  ; objc: _objc_release
  0x7520c: mov      x0, x19
  0x75210: bl       #0xab994  ; objc: _objc_release
  0x75214: ldur     x8, [x29, #-0x58]
  0x75218: adrp     x9, #0xdc000
  0x7521c: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x75220: ldr      x9, [x9]
  0x75224: cmp      x9, x8
  0x75228: b.ne     #0x75250
  0x7522c: mov      x0, x21
  0x75230: ldp      x29, x30, [sp, #0x120]
  0x75234: ldp      x20, x19, [sp, #0x110]
  0x75238: ldp      x22, x21, [sp, #0x100]
  0x7523c: ldp      x24, x23, [sp, #0xf0]
  0x75240: ldp      x26, x25, [sp, #0xe0]
  0x75244: ldp      x28, x27, [sp, #0xd0]
  0x75248: add      sp, sp, #0x130
  0x7524c: retab    
  0x75250: bl       #0xab484  ; objc: ___stack_chk_fail

// == [inst] prepareWallpaperDepthScene:settings:  types=@"UIView"16@0:8  imp=0x7524c entry=0x75254
  0x75254: pacibsp  
  0x75258: stp      x26, x25, [sp, #-0x50]!
  0x7525c: stp      x24, x23, [sp, #0x10]
  0x75260: stp      x22, x21, [sp, #0x20]
  0x75264: stp      x20, x19, [sp, #0x30]
  0x75268: stp      x29, x30, [sp, #0x40]
  0x7526c: add      x29, sp, #0x40
  0x75270: mov      x20, x3
  0x75274: mov      x21, x0
  0x75278: mov      x0, x2
  0x7527c: bl       #0xab9a4  ; objc: _objc_retain
  0x75280: mov      x19, x0
  0x75284: mov      x0, x20
  0x75288: bl       #0xab9a4  ; objc: _objc_retain
  0x7528c: mov      x20, x0
  0x75290: mov      x0, x21
  0x75294: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x75298: mov      x29, x29
  0x7529c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x752a0: mov      x22, x0
  0x752a4: mov      x2, x19
  0x752a8: bl       #0xb1800  ; objc: objectForKey:
  0x752ac: mov      x29, x29
  0x752b0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x752b4: mov      x23, x0
  0x752b8: cbz      x0, #0x752c8
  0x752bc: mov      x0, x21
  0x752c0: bl       #0xb8f00  ; objc: updatingWallpaperDepthSettings
  0x752c4: tbz      w0, #0, #0x7530c
  0x752c8: mov      x0, x23
  0x752cc: bl       #0xab994  ; objc: _objc_release
  0x752d0: mov      x0, x22
  0x752d4: bl       #0xab994  ; objc: _objc_release
  0x752d8: mov      x0, x20
  0x752dc: bl       #0xab994  ; objc: _objc_release
  0x752e0: mov      x0, x19
  0x752e4: ldp      x29, x30, [sp, #0x40]
  0x752e8: ldp      x20, x19, [sp, #0x30]
  0x752ec: ldp      x22, x21, [sp, #0x20]
  0x752f0: ldp      x24, x23, [sp, #0x10]
  0x752f4: ldp      x26, x25, [sp], #0x50
  0x752f8: autibsp  
  0x752fc: eor      x16, x30, x30, lsl #1
  0x75300: tbz      x16, #0x3e, #0x75308
  0x75304: brk      #0xc471
  0x75308: b        #0xab994  ; objc: _objc_release
  0x7530c: adrp     x8, #0xf6000
  0x75310: ldr      x1, [x8, #0xc98]  ; sel "pr_setDepthEffectDisallowed:"
  0x75314: mov      x0, x20
  0x75318: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x7531c: mov      x24, x0
  0x75320: mov      x0, x23
  0x75324: bl       #0xab994  ; objc: _objc_release
  0x75328: mov      x0, x22
  0x7532c: bl       #0xab994  ; objc: _objc_release
  0x75330: tbz      w24, #0, #0x752d8
  0x75334: mov      x0, x20
  0x75338: bl       #0xb2040  ; objc: pr_isDepthEffectDisallowed
  0x7533c: mov      x22, x0
  0x75340: adrp     x8, #0xf6000
  0x75344: ldr      x1, [x8, #0xc88]  ; sel "pr_isComplicationRowConfigured"
  0x75348: mov      x0, x20
  0x7534c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x75350: tbz      w0, #0, #0x75360
  0x75354: mov      x0, x20
  0x75358: bl       #0xb2020  ; objc: pr_isComplicationRowConfigured
  0x7535c: cbz      w0, #0x7538c
  0x75360: mov      x0, x21
  0x75364: bl       #0xac440  ; objc: allowsWallpaperDepthEffect
  0x75368: cbz      w0, #0x75380
  0x7536c: mov      x0, x21
  0x75370: mov      x2, x19
  0x75374: bl       #0xaf660  ; objc: hasWallpaperDepthReplicaForScene:
  0x75378: mov      x23, x0
  0x7537c: b        #0x75384
  0x75380: mov      w23, #0
  0x75384: mov      w26, #1
  0x75388: b        #0x75394
  0x7538c: mov      w26, #0
  0x75390: mov      w23, #0
  0x75394: mov      x0, x21
  0x75398: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x7539c: mov      x29, x29
  0x753a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x753a4: mov      x25, x0
  0x753a8: mov      x2, x19
  0x753ac: bl       #0xad8a0  ; objc: containsObject:
  0x753b0: mov      x24, x0
  0x753b4: mov      x0, x25
  0x753b8: bl       #0xab994  ; objc: _objc_release
  0x753bc: tbz      w26, #0, #0x75404
  0x753c0: orn      w8, w22, w24
  0x753c4: tbnz     w8, #0, #0x7542c
  0x753c8: cbz      w23, #0x75480
  0x753cc: cbz      w22, #0x753f4
  0x753d0: mov      x0, x21
  0x753d4: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x753d8: mov      x29, x29
  0x753dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x753e0: mov      x21, x0
  0x753e4: mov      x2, x19
  0x753e8: bl       #0xac1c0  ; objc: addObject:
  0x753ec: mov      x0, x21
  0x753f0: bl       #0xab994  ; objc: _objc_release
  0x753f4: mov      x0, x20
  0x753f8: mov      w2, #0
  0x753fc: bl       #0xb2060  ; objc: pr_setDepthEffectDisallowed:
  0x75400: b        #0x752d8
  0x75404: mov      x0, x21
  0x75408: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x7540c: mov      x29, x29
  0x75410: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75414: mov      x24, x0
  0x75418: mov      x2, x19
  0x7541c: bl       #0xb2860  ; objc: removeObject:
  0x75420: mov      x0, x24
  0x75424: bl       #0xab994  ; objc: _objc_release
  0x75428: mov      w24, #0
  0x7542c: mov      x0, x21
  0x75430: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x75434: mov      x29, x29
  0x75438: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7543c: mov      x25, x0
  0x75440: adrp     x8, #0xf8000
  0x75444: ldr      x0, [x8, #0xd08]  ; classref NSNumber
  0x75448: mov      x2, x22
  0x7544c: bl       #0xb1680  ; objc: numberWithBool:
  0x75450: mov      x29, x29
  0x75454: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75458: mov      x26, x0
  0x7545c: mov      x0, x25
  0x75460: mov      x2, x26
  0x75464: mov      x3, x19
  0x75468: bl       #0xb56c0  ; objc: setObject:forKey:
  0x7546c: mov      x0, x26
  0x75470: bl       #0xab994  ; objc: _objc_release
  0x75474: mov      x0, x25
  0x75478: bl       #0xab994  ; objc: _objc_release
  0x7547c: cbnz     w23, #0x753cc
  0x75480: cbz      w24, #0x752d8
  0x75484: mov      x0, x21
  0x75488: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x7548c: mov      x29, x29
  0x75490: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75494: mov      x22, x0
  0x75498: mov      x2, x19
  0x7549c: bl       #0xb1800  ; objc: objectForKey:
  0x754a0: mov      x29, x29
  0x754a4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x754a8: mov      x23, x0
  0x754ac: bl       #0xacea0  ; objc: boolValue
  0x754b0: mov      x2, x0
  0x754b4: mov      x0, x20
  0x754b8: bl       #0xb2060  ; objc: pr_setDepthEffectDisallowed:
  0x754bc: mov      x0, x23
  0x754c0: bl       #0xab994  ; objc: _objc_release
  0x754c4: mov      x0, x22
  0x754c8: bl       #0xab994  ; objc: _objc_release
  0x754cc: mov      x0, x21
  0x754d0: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x754d4: mov      x29, x29
  0x754d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x754dc: mov      x21, x0
  0x754e0: mov      x2, x19
  0x754e4: bl       #0xb2860  ; objc: removeObject:
  0x754e8: mov      x0, x21
  0x754ec: b        #0x752d4

// == [inst] updateWallpaperDepthSettings  types=v16@0:8  imp=0x754e8 entry=0x754f0
  0x754f0: pacibsp  
  0x754f4: sub      sp, sp, #0x150
  0x754f8: stp      x28, x27, [sp, #0xf0]
  0x754fc: stp      x26, x25, [sp, #0x100]
  0x75500: stp      x24, x23, [sp, #0x110]
  0x75504: stp      x22, x21, [sp, #0x120]
  0x75508: stp      x20, x19, [sp, #0x130]
  0x7550c: stp      x29, x30, [sp, #0x140]
  0x75510: add      x29, sp, #0x140
  0x75514: mov      x19, x0
  0x75518: adrp     x8, #0xdc000
  0x7551c: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x75520: ldr      x8, [x8]
  0x75524: stur     x8, [x29, #-0x60]
  0x75528: bl       #0xb8f00  ; objc: updatingWallpaperDepthSettings
  0x7552c: tbnz     w0, #0, #0x75864
  0x75530: movi     v0.2d, #0000000000000000
  0x75534: stp      q0, q0, [sp, #0x40]
  0x75538: stp      q0, q0, [sp, #0x20]
  0x7553c: mov      x0, x19
  0x75540: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x75544: mov      x29, x29
  0x75548: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7554c: mov      x21, x0
  0x75550: bl       #0xb04c0  ; objc: keyEnumerator
  0x75554: mov      x29, x29
  0x75558: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7555c: mov      x22, x0
  0x75560: bl       #0xac400  ; objc: allObjects
  0x75564: mov      x29, x29
  0x75568: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7556c: str      x0, [sp, #0x10]
  0x75570: mov      x0, x22
  0x75574: bl       #0xab994  ; objc: _objc_release
  0x75578: mov      x0, x21
  0x7557c: bl       #0xab994  ; objc: _objc_release
  0x75580: add      x2, sp, #0x20
  0x75584: add      x3, sp, #0x60
  0x75588: ldr      x0, [sp, #0x10]
  0x7558c: mov      w4, #0x10
  0x75590: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x75594: mov      x21, x0
  0x75598: cbz      x0, #0x7585c
  0x7559c: ldr      x8, [sp, #0x30]
  0x755a0: ldr      x8, [x8]
  0x755a4: str      x8, [sp, #0x18]
  0x755a8: mov      x23, #0
  0x755ac: adrp     x8, #0xf6000
  0x755b0: ldr      x22, [x8, #0xc88]  ; sel "pr_isComplicationRowConfigured"
  0x755b4: adrp     x8, #0xf6000
  0x755b8: ldr      x8, [x8, #0xc98]  ; sel "pr_setDepthEffectDisallowed:"
  0x755bc: str      x8, [sp, #8]
  0x755c0: ldr      x8, [sp, #0x30]
  0x755c4: ldr      x8, [x8]
  0x755c8: ldr      x9, [sp, #0x18]
  0x755cc: cmp      x8, x9
  0x755d0: b.eq     #0x755dc
  0x755d4: ldr      x0, [sp, #0x10]
  0x755d8: bl       #0xab8d4  ; objc: _objc_enumerationMutation
  0x755dc: ldr      x8, [sp, #0x28]
  0x755e0: ldr      x24, [x8, x23, lsl #3]
  0x755e4: mov      x0, x19
  0x755e8: mov      x2, x24
  0x755ec: bl       #0xaf660  ; objc: hasWallpaperDepthReplicaForScene:
  0x755f0: mov      x25, x0
  0x755f4: mov      x0, x24
  0x755f8: bl       #0xb7580  ; objc: settings
  0x755fc: mov      x29, x29
  0x75600: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75604: mov      x26, x0
  0x75608: mov      x1, x22
  0x7560c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x75610: tbz      w0, #0, #0x75648
  0x75614: mov      x0, x24
  0x75618: bl       #0xb7580  ; objc: settings
  0x7561c: mov      x29, x29
  0x75620: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75624: mov      x28, x0
  0x75628: bl       #0xb2020  ; objc: pr_isComplicationRowConfigured
  0x7562c: mov      x27, x0
  0x75630: mov      x0, x28
  0x75634: bl       #0xab994  ; objc: _objc_release
  0x75638: mov      x0, x26
  0x7563c: bl       #0xab994  ; objc: _objc_release
  0x75640: cbnz     w27, #0x75650
  0x75644: b        #0x7566c
  0x75648: mov      x0, x26
  0x7564c: bl       #0xab994  ; objc: _objc_release
  0x75650: mov      x0, x19
  0x75654: bl       #0xac440  ; objc: allowsWallpaperDepthEffect
  0x75658: and      w8, w0, w25
  0x7565c: tbz      w8, #0, #0x7566c
  0x75660: mov      w27, #0
  0x75664: mov      w20, #1
  0x75668: b        #0x756b0
  0x7566c: mov      x0, x19
  0x75670: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x75674: mov      x29, x29
  0x75678: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7567c: mov      x26, x0
  0x75680: mov      x2, x24
  0x75684: bl       #0xb1800  ; objc: objectForKey:
  0x75688: mov      x29, x29
  0x7568c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75690: mov      x28, x0
  0x75694: bl       #0xacea0  ; objc: boolValue
  0x75698: mov      x27, x0
  0x7569c: mov      x0, x28
  0x756a0: bl       #0xab994  ; objc: _objc_release
  0x756a4: mov      x0, x26
  0x756a8: bl       #0xab994  ; objc: _objc_release
  0x756ac: mov      w20, #0
  0x756b0: mov      x0, x24
  0x756b4: bl       #0xb7580  ; objc: settings
  0x756b8: mov      x29, x29
  0x756bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x756c0: mov      x26, x0
  0x756c4: bl       #0xb2040  ; objc: pr_isDepthEffectDisallowed
  0x756c8: mov      x28, x0
  0x756cc: mov      x0, x26
  0x756d0: bl       #0xab994  ; objc: _objc_release
  0x756d4: eor      w8, w27, w28
  0x756d8: tbz      w8, #0, #0x757c8
  0x756dc: mov      x0, x24
  0x756e0: bl       #0xb7580  ; objc: settings
  0x756e4: mov      x29, x29
  0x756e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x756ec: mov      x28, x0
  0x756f0: bl       #0xb1380  ; objc: mutableCopy
  0x756f4: mov      x26, x0
  0x756f8: mov      x0, x28
  0x756fc: bl       #0xab994  ; objc: _objc_release
  0x75700: mov      x0, x26
  0x75704: ldr      x1, [sp, #8]
  0x75708: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x7570c: tbz      w0, #0, #0x75810
  0x75710: mov      x0, x26
  0x75714: mov      x2, x27
  0x75718: bl       #0xb2060  ; objc: pr_setDepthEffectDisallowed:
  0x7571c: mov      x0, x19
  0x75720: mov      w2, #1
  0x75724: bl       #0xb7100  ; objc: setUpdatingWallpaperDepthSettings:
  0x75728: cbz      w20, #0x75750
  0x7572c: mov      x0, x19
  0x75730: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x75734: mov      x29, x29
  0x75738: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7573c: mov      x27, x0
  0x75740: mov      x2, x24
  0x75744: bl       #0xac1c0  ; objc: addObject:
  0x75748: mov      x0, x27
  0x7574c: bl       #0xab994  ; objc: _objc_release
  0x75750: mov      x0, x24
  0x75754: mov      x2, x26
  0x75758: mov      x3, #0
  0x7575c: bl       #0xb8dc0  ; objc: updateSettings:withTransitionContext:
  0x75760: tbnz     w20, #0, #0x75788
  0x75764: mov      x0, x19
  0x75768: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x7576c: mov      x29, x29
  0x75770: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75774: mov      x27, x0
  0x75778: mov      x2, x24
  0x7577c: bl       #0xb2860  ; objc: removeObject:
  0x75780: mov      x0, x27
  0x75784: bl       #0xab994  ; objc: _objc_release
  0x75788: tbnz     w25, #0, #0x757b0
  0x7578c: mov      x0, x19
  0x75790: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x75794: mov      x29, x29
  0x75798: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7579c: mov      x25, x0
  0x757a0: mov      x2, x24
  0x757a4: bl       #0xb2880  ; objc: removeObjectForKey:
  0x757a8: mov      x0, x25
  0x757ac: bl       #0xab994  ; objc: _objc_release
  0x757b0: mov      w20, #0
  0x757b4: mov      x0, x19
  0x757b8: mov      w2, #0
  0x757bc: bl       #0xb7100  ; objc: setUpdatingWallpaperDepthSettings:
  0x757c0: cbz      w20, #0x75810
  0x757c4: b        #0x7589c
  0x757c8: tbnz     w20, #0, #0x757f0
  0x757cc: mov      x0, x19
  0x757d0: bl       #0xb1c60  ; objc: overriddenDepthScenes
  0x757d4: mov      x29, x29
  0x757d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x757dc: mov      x26, x0
  0x757e0: mov      x2, x24
  0x757e4: bl       #0xb2860  ; objc: removeObject:
  0x757e8: mov      x0, x26
  0x757ec: bl       #0xab994  ; objc: _objc_release
  0x757f0: tbnz     w25, #0, #0x75818
  0x757f4: mov      x0, x19
  0x757f8: bl       #0xb1400  ; objc: nativeDepthVetoByScene
  0x757fc: mov      x29, x29
  0x75800: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75804: mov      x26, x0
  0x75808: mov      x2, x24
  0x7580c: bl       #0xb2880  ; objc: removeObjectForKey:
  0x75810: mov      x0, x26
  0x75814: bl       #0xab994  ; objc: _objc_release
  0x75818: add      x23, x23, #1
  0x7581c: cmp      x21, x23
  0x75820: b.ne     #0x755c0
  0x75824: b        #0x75840
  0x75828: mov      x24, x0
  0x7582c: cbz      w1, #0x758cc
  0x75830: mov      x0, x24
  0x75834: bl       #0xab894  ; objc: _objc_begin_catch
  0x75838: mov      w20, #1
  0x7583c: b        #0x757b4
  0x75840: add      x2, sp, #0x20
  0x75844: add      x3, sp, #0x60
  0x75848: ldr      x0, [sp, #0x10]
  0x7584c: mov      w4, #0x10
  0x75850: bl       #0xadda0  ; objc: countByEnumeratingWithState:objects:count:
  0x75854: mov      x21, x0
  0x75858: cbnz     x0, #0x755a8
  0x7585c: ldr      x0, [sp, #0x10]
  0x75860: bl       #0xab994  ; objc: _objc_release
  0x75864: ldur     x8, [x29, #-0x60]
  0x75868: adrp     x9, #0xdc000
  0x7586c: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x75870: ldr      x9, [x9]
  0x75874: cmp      x9, x8
  0x75878: b.ne     #0x758a4
  0x7587c: ldp      x29, x30, [sp, #0x140]
  0x75880: ldp      x20, x19, [sp, #0x130]
  0x75884: ldp      x22, x21, [sp, #0x120]
  0x75888: ldp      x24, x23, [sp, #0x110]
  0x7588c: ldp      x26, x25, [sp, #0x100]
  0x75890: ldp      x28, x27, [sp, #0xf0]
  0x75894: add      sp, sp, #0x150
  0x75898: retab    
  0x7589c: bl       #0xab8e4  ; objc: _objc_exception_rethrow
  0x758a0: brk      #1
  0x758a4: bl       #0xab484  ; objc: ___stack_chk_fail
  0x758a8: mov      x24, x0
  0x758ac: cbnz     w20, #0x758b8
  0x758b0: b        #0x758cc
  0x758b4: mov      x24, x0
  0x758b8: bl       #0xab8c4  ; objc: _objc_end_catch
  0x758bc: b        #0x758cc
  0x758c0: cbz      w1, #0x758c8
  0x758c4: bl       #0xaba54  ; objc: _objc_terminate
  0x758c8: mov      x24, x0
  0x758cc: mov      x0, x24
  0x758d0: bl       #0xab444  ; objc: __Unwind_Resume

// == [inst] shouldHostDock  types=B16@0:8  imp=0x758cc entry=0x758d4
  0x758d4: pacibsp  
  0x758d8: stp      x22, x21, [sp, #-0x30]!
  0x758dc: stp      x20, x19, [sp, #0x10]
  0x758e0: stp      x29, x30, [sp, #0x20]
  0x758e4: add      x29, sp, #0x20
  0x758e8: mov      x20, x0
  0x758ec: bl       #0xae800  ; objc: enabled
  0x758f0: cbz      w0, #0x75978
  0x758f4: mov      x0, x20
  0x758f8: bl       #0xaddc0  ; objc: coverSheetViewController
  0x758fc: mov      x29, x29
  0x75900: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75904: mov      x21, x0
  0x75908: bl       #0xad680  ; objc: complicationContainerViewController
  0x7590c: mov      x29, x29
  0x75910: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75914: mov      x19, x0
  0x75918: mov      x0, x21
  0x7591c: bl       #0xab994  ; objc: _objc_release
  0x75920: adrp     x8, #0xf8000
  0x75924: ldr      x1, [x8, #0x9b8]  ; sel "widgetDescriptors"
  0x75928: mov      x0, x19
  0x7592c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x75930: tbz      w0, #0, #0x75980
  0x75934: mov      x0, x19
  0x75938: bl       #0xb94e0  ; objc: widgetDescriptors
  0x7593c: mov      x29, x29
  0x75940: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75944: mov      x20, x0
  0x75948: adrp     x8, #0xf8000
  0x7594c: ldr      x0, [x8, #0xde8]  ; classref NSArray
  0x75950: bl       #0xab954  ; objc: _objc_opt_class
  0x75954: mov      x1, x0
  0x75958: mov      x0, x20
  0x7595c: bl       #0xab964  ; objc: _objc_opt_isKindOfClass
  0x75960: tbz      w0, #0, #0x75998
  0x75964: mov      x0, x20
  0x75968: bl       #0xadd80  ; objc: count
  0x7596c: cmp      x0, #0
  0x75970: cset     w21, ne
  0x75974: b        #0x7599c
  0x75978: mov      w21, #0
  0x7597c: b        #0x759b4
  0x75980: cbz      x19, #0x759a8
  0x75984: mov      x0, x20
  0x75988: bl       #0xad660  ; objc: complicationContainerHeight
  0x7598c: fcmp     d0, #0.0
  0x75990: cset     w21, gt
  0x75994: b        #0x759ac
  0x75998: mov      w21, #0
  0x7599c: mov      x0, x20
  0x759a0: bl       #0xab994  ; objc: _objc_release
  0x759a4: b        #0x759ac
  0x759a8: mov      w21, #0
  0x759ac: mov      x0, x19
  0x759b0: bl       #0xab994  ; objc: _objc_release
  0x759b4: mov      x0, x21
  0x759b8: ldp      x29, x30, [sp, #0x20]
  0x759bc: ldp      x20, x19, [sp, #0x10]
  0x759c0: ldp      x22, x21, [sp], #0x30
  0x759c4: retab    

// == [inst] dockVisible  types=B16@0:8  imp=0x759c0 entry=0x759c8
  0x759c8: pacibsp  
  0x759cc: stp      d9, d8, [sp, #-0x40]!
  0x759d0: stp      x22, x21, [sp, #0x10]
  0x759d4: stp      x20, x19, [sp, #0x20]
  0x759d8: stp      x29, x30, [sp, #0x30]
  0x759dc: add      x29, sp, #0x30
  0x759e0: mov      x20, x0
  0x759e4: bl       #0xaca80  ; objc: attached
  0x759e8: cbz      w0, #0x75a88
  0x759ec: mov      x0, x20
  0x759f0: bl       #0xaf800  ; objc: hostView
  0x759f4: mov      x29, x29
  0x759f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x759fc: mov      x19, x0
  0x75a00: bl       #0xb0240  ; objc: isHidden
  0x75a04: tbnz     w0, #0, #0x75a78
  0x75a08: mov      x0, x20
  0x75a0c: bl       #0xae580  ; objc: dockTopY
  0x75a10: fmov     d8, d0
  0x75a14: mov      x0, x19
  0x75a18: bl       #0xab994  ; objc: _objc_release
  0x75a1c: fcmp     d8, d8
  0x75a20: b.vs     #0x75a88
  0x75a24: mov      x0, x20
  0x75a28: bl       #0xaddc0  ; objc: coverSheetViewController
  0x75a2c: mov      x29, x29
  0x75a30: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75a34: mov      x20, x0
  0x75a38: bl       #0xad680  ; objc: complicationContainerViewController
  0x75a3c: mov      x29, x29
  0x75a40: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75a44: mov      x21, x0
  0x75a48: bl       #0xb9280  ; objc: viewIfLoaded
  0x75a4c: mov      x29, x29
  0x75a50: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75a54: mov      x19, x0
  0x75a58: mov      x0, x21
  0x75a5c: bl       #0xab994  ; objc: _objc_release
  0x75a60: mov      x0, x20
  0x75a64: bl       #0xab994  ; objc: _objc_release
  0x75a68: cbz      x19, #0x75a78
  0x75a6c: mov      x0, x19
  0x75a70: bl       #0xb0240  ; objc: isHidden
  0x75a74: tbz      w0, #0, #0x75aa4
  0x75a78: mov      w20, #0
  0x75a7c: mov      x0, x19
  0x75a80: bl       #0xab994  ; objc: _objc_release
  0x75a84: b        #0x75a8c
  0x75a88: mov      w20, #0
  0x75a8c: mov      x0, x20
  0x75a90: ldp      x29, x30, [sp, #0x30]
  0x75a94: ldp      x20, x19, [sp, #0x20]
  0x75a98: ldp      x22, x21, [sp, #0x10]
  0x75a9c: ldp      d9, d8, [sp], #0x40
  0x75aa0: retab    
  0x75aa4: mov      x0, x19
  0x75aa8: bl       #0xac460  ; objc: alpha
  0x75aac: adrp     x8, #0xc5000
  0x75ab0: ldr      d1, [x8, #0x980]
  0x75ab4: fcmp     d0, d1
  0x75ab8: cset     w20, gt
  0x75abc: b        #0x75a7c

// == [inst] dockContainerView  types=@16@0:8  imp=0x75ab8 entry=0x75ac0
  0x75ac0: pacibsp  
  0x75ac4: stp      x20, x19, [sp, #-0x20]!
  0x75ac8: stp      x29, x30, [sp, #0x10]
  0x75acc: add      x29, sp, #0x10
  0x75ad0: bl       #0xaf800  ; objc: hostView
  0x75ad4: mov      x29, x29
  0x75ad8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75adc: mov      x19, x0
  0x75ae0: bl       #0xb8060  ; objc: superview
  0x75ae4: mov      x29, x29
  0x75ae8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75aec: mov      x20, x0
  0x75af0: mov      x0, x19
  0x75af4: bl       #0xab994  ; objc: _objc_release
  0x75af8: mov      x0, x20
  0x75afc: ldp      x29, x30, [sp, #0x10]
  0x75b00: ldp      x20, x19, [sp], #0x20
  0x75b04: autibsp  
  0x75b08: eor      x16, x30, x30, lsl #1
  0x75b0c: tbz      x16, #0x3e, #0x75b14
  0x75b10: brk      #0xc471
  0x75b14: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] complicationContainerHeight  types=d16@0:8  imp=0x75b10 entry=0x75b18
  0x75b18: pacibsp  
  0x75b1c: stp      d9, d8, [sp, #-0x30]!
  0x75b20: stp      x20, x19, [sp, #0x10]
  0x75b24: stp      x29, x30, [sp, #0x20]
  0x75b28: add      x29, sp, #0x20
  0x75b2c: bl       #0xaddc0  ; objc: coverSheetViewController
  0x75b30: mov      x29, x29
  0x75b34: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75b38: mov      x19, x0
  0x75b3c: bl       #0xaba74  ; objc: _object_getClass
  0x75b40: adrp     x20, #0xc2000
  0x75b44: add      x20, x20, #0x457  ; "_portraitComplicationContainerHeight"
  0x75b48: mov      x1, x20
  0x75b4c: bl       #0xab544  ; objc: _class_getInstanceVariable
  0x75b50: adrp     x8, #0xc2000
  0x75b54: add      x8, x8, #0x47c  ; "_complicationContainerHeight"
  0x75b58: cmp      x0, #0
  0x75b5c: csel     x1, x8, x20, eq
  0x75b60: mov      x0, x19
  0x75b64: bl       #0x728e0  ; -> _LGClockSavedIvarDouble
  0x75b68: fmov     d8, d0
  0x75b6c: mov      x0, x19
  0x75b70: bl       #0xab994  ; objc: _objc_release
  0x75b74: fmov     d0, d8
  0x75b78: ldp      x29, x30, [sp, #0x20]
  0x75b7c: ldp      x20, x19, [sp, #0x10]
  0x75b80: ldp      d9, d8, [sp], #0x30
  0x75b84: retab    

// == [inst] contentView  types=@16@0:8  imp=0x75b80 entry=0x75b88
  0x75b88: pacibsp  
  0x75b8c: stp      x22, x21, [sp, #-0x30]!
  0x75b90: stp      x20, x19, [sp, #0x10]
  0x75b94: stp      x29, x30, [sp, #0x20]
  0x75b98: add      x29, sp, #0x20
  0x75b9c: mov      x19, x0
  0x75ba0: bl       #0xaf800  ; objc: hostView
  0x75ba4: mov      x29, x29
  0x75ba8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75bac: mov      x20, x0
  0x75bb0: adrp     x8, #0xf5000
  0x75bb4: ldr      x1, [x8, #0xaf8]  ; sel "contentView"
  0x75bb8: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x75bbc: mov      x21, x0
  0x75bc0: mov      x0, x20
  0x75bc4: bl       #0xab994  ; objc: _objc_release
  0x75bc8: mov      x0, x19
  0x75bcc: bl       #0xaf800  ; objc: hostView
  0x75bd0: mov      x29, x29
  0x75bd4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75bd8: mov      x19, x0
  0x75bdc: tbz      w21, #0, #0x75c00
  0x75be0: mov      x0, x19
  0x75be4: bl       #0xad9e0  ; objc: contentView
  0x75be8: mov      x29, x29
  0x75bec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75bf0: mov      x20, x0
  0x75bf4: mov      x0, x19
  0x75bf8: bl       #0xab994  ; objc: _objc_release
  0x75bfc: mov      x19, x20
  0x75c00: mov      x0, x19
  0x75c04: ldp      x29, x30, [sp, #0x20]
  0x75c08: ldp      x20, x19, [sp, #0x10]
  0x75c0c: ldp      x22, x21, [sp], #0x30
  0x75c10: autibsp  
  0x75c14: eor      x16, x30, x30, lsl #1
  0x75c18: tbz      x16, #0x3e, #0x75c20
  0x75c1c: brk      #0xc471
  0x75c20: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] makeHostView  types=@16@0:8  imp=0x75c1c entry=0x75c24
  0x75c24: pacibsp  
  0x75c28: stp      x20, x19, [sp, #-0x20]!
  0x75c2c: stp      x29, x30, [sp, #0x10]
  0x75c30: add      x29, sp, #0x10
  0x75c34: adrp     x0, #0xe4000
  0x75c38: add      x0, x0, #0x588  ; CFSTR "BSUIVibrancyEffectView"
  0x75c3c: bl       #0xab314  ; objc: _NSClassFromString
  0x75c40: cbnz     x0, #0x75c50
  0x75c44: adrp     x8, #0xf8000
  0x75c48: ldr      x0, [x8, #0xd80]  ; classref UIView
  0x75c4c: bl       #0xab954  ; objc: _objc_opt_class
  0x75c50: bl       #0xab834  ; objc: _objc_alloc
  0x75c54: adrp     x8, #0xdc000
  0x75c58: ldr      x8, [x8, #0x918]  ; classref _CGRectZero
  0x75c5c: ldp      d0, d1, [x8]
  0x75c60: ldp      d2, d3, [x8, #0x10]
  0x75c64: bl       #0xafb40  ; objc: initWithFrame:
  0x75c68: mov      x19, x0
  0x75c6c: mov      w2, #0
  0x75c70: bl       #0xb7120  ; objc: setUserInteractionEnabled:
  0x75c74: mov      x0, x19
  0x75c78: bl       #0xb0680  ; objc: layer
  0x75c7c: mov      x29, x29
  0x75c80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75c84: mov      x20, x0
  0x75c88: adrp     x2, #0xe4000
  0x75c8c: add      x2, x2, #0x5a8  ; CFSTR "LGClockSaved Widget Dock"
  0x75c90: bl       #0xb5500  ; objc: setName:
  0x75c94: mov      x0, x20
  0x75c98: bl       #0xab994  ; objc: _objc_release
  0x75c9c: mov      x0, x19
  0x75ca0: ldp      x29, x30, [sp, #0x10]
  0x75ca4: ldp      x20, x19, [sp], #0x20
  0x75ca8: autibsp  
  0x75cac: eor      x16, x30, x30, lsl #1
  0x75cb0: tbz      x16, #0x3e, #0x75cb8
  0x75cb4: brk      #0xc471
  0x75cb8: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] insertHostViewIfNeeded  types=v16@0:8  imp=0x75cb4 entry=0x75cbc
  0x75cbc: pacibsp  
  0x75cc0: stp      x24, x23, [sp, #-0x40]!
  0x75cc4: stp      x22, x21, [sp, #0x10]
  0x75cc8: stp      x20, x19, [sp, #0x20]
  0x75ccc: stp      x29, x30, [sp, #0x30]
  0x75cd0: add      x29, sp, #0x30
  0x75cd4: mov      x21, x0
  0x75cd8: bl       #0xaddc0  ; objc: coverSheetViewController
  0x75cdc: mov      x29, x29
  0x75ce0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75ce4: mov      x20, x0
  0x75ce8: bl       #0xb9280  ; objc: viewIfLoaded
  0x75cec: mov      x29, x29
  0x75cf0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75cf4: mov      x19, x0
  0x75cf8: mov      x0, x20
  0x75cfc: bl       #0xab994  ; objc: _objc_release
  0x75d00: mov      x0, x19
  0x75d04: bl       #0xb7740  ; objc: slideableContentView
  0x75d08: mov      x29, x29
  0x75d0c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75d10: mov      x20, x0
  0x75d14: mov      x0, x21
  0x75d18: bl       #0xaf800  ; objc: hostView
  0x75d1c: mov      x29, x29
  0x75d20: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75d24: mov      x22, x0
  0x75d28: bl       #0xab994  ; objc: _objc_release
  0x75d2c: cbnz     x22, #0x75d58
  0x75d30: mov      x0, x21
  0x75d34: bl       #0xb0f20  ; objc: makeHostView
  0x75d38: mov      x29, x29
  0x75d3c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75d40: mov      x22, x0
  0x75d44: mov      x0, x21
  0x75d48: mov      x2, x22
  0x75d4c: bl       #0xb4a00  ; objc: setHostView:
  0x75d50: mov      x0, x22
  0x75d54: bl       #0xab994  ; objc: _objc_release
  0x75d58: mov      x0, x21
  0x75d5c: bl       #0xaf800  ; objc: hostView
  0x75d60: mov      x29, x29
  0x75d64: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75d68: mov      x22, x0
  0x75d6c: bl       #0xb8060  ; objc: superview
  0x75d70: mov      x29, x29
  0x75d74: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75d78: mov      x23, x0
  0x75d7c: bl       #0xab994  ; objc: _objc_release
  0x75d80: mov      x0, x22
  0x75d84: bl       #0xab994  ; objc: _objc_release
  0x75d88: cmp      x23, x20
  0x75d8c: b.eq     #0x75e08
  0x75d90: adrp     x1, #0xc2000
  0x75d94: add      x1, x1, #0x4c9  ; "_dateTimeClippingView"
  0x75d98: mov      x0, x19
  0x75d9c: bl       #0x72848  ; -> _LGClockSavedIvarObject
  0x75da0: mov      x29, x29
  0x75da4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75da8: mov      x22, x0
  0x75dac: bl       #0xb8060  ; objc: superview
  0x75db0: mov      x29, x29
  0x75db4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75db8: mov      x23, x0
  0x75dbc: bl       #0xab994  ; objc: _objc_release
  0x75dc0: mov      x0, x21
  0x75dc4: bl       #0xaf800  ; objc: hostView
  0x75dc8: mov      x29, x29
  0x75dcc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75dd0: mov      x21, x0
  0x75dd4: mov      x0, x20
  0x75dd8: mov      x2, x21
  0x75ddc: cmp      x23, x20
  0x75de0: b.eq     #0x75df0
  0x75de4: mov      x3, #0
  0x75de8: bl       #0xafe40  ; objc: insertSubview:atIndex:
  0x75dec: b        #0x75df8
  0x75df0: mov      x3, x22
  0x75df4: bl       #0xafe20  ; objc: insertSubview:aboveSubview:
  0x75df8: mov      x0, x21
  0x75dfc: bl       #0xab994  ; objc: _objc_release
  0x75e00: mov      x0, x22
  0x75e04: bl       #0xab994  ; objc: _objc_release
  0x75e08: mov      x0, x20
  0x75e0c: bl       #0xab994  ; objc: _objc_release
  0x75e10: mov      x0, x19
  0x75e14: ldp      x29, x30, [sp, #0x30]
  0x75e18: ldp      x20, x19, [sp, #0x20]
  0x75e1c: ldp      x22, x21, [sp, #0x10]
  0x75e20: ldp      x24, x23, [sp], #0x40
  0x75e24: autibsp  
  0x75e28: eor      x16, x30, x30, lsl #1
  0x75e2c: tbz      x16, #0x3e, #0x75e34
  0x75e30: brk      #0xc471
  0x75e34: b        #0xab994  ; objc: _objc_release

// == [inst] attachIfNeeded  types=v16@0:8  imp=0x75e30 entry=0x75e38
  0x75e38: pacibsp  
  0x75e3c: stp      d11, d10, [sp, #-0x80]!
  0x75e40: stp      d9, d8, [sp, #0x10]
  0x75e44: stp      x28, x27, [sp, #0x20]
  0x75e48: stp      x26, x25, [sp, #0x30]
  0x75e4c: stp      x24, x23, [sp, #0x40]
  0x75e50: stp      x22, x21, [sp, #0x50]
  0x75e54: stp      x20, x19, [sp, #0x60]
  0x75e58: stp      x29, x30, [sp, #0x70]
  0x75e5c: add      x29, sp, #0x70
  0x75e60: mov      x22, x0
  0x75e64: bl       #0xaddc0  ; objc: coverSheetViewController
  0x75e68: mov      x29, x29
  0x75e6c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75e70: mov      x19, x0
  0x75e74: bl       #0xad680  ; objc: complicationContainerViewController
  0x75e78: mov      x29, x29
  0x75e7c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75e80: mov      x20, x0
  0x75e84: mov      x0, x19
  0x75e88: bl       #0xae120  ; objc: dateViewController
  0x75e8c: mov      x29, x29
  0x75e90: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75e94: mov      x21, x0
  0x75e98: mov      x0, x19
  0x75e9c: bl       #0xb9280  ; objc: viewIfLoaded
  0x75ea0: mov      x29, x29
  0x75ea4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75ea8: mov      x23, x0
  0x75eac: cbz      x20, #0x76074
  0x75eb0: cbz      x21, #0x76074
  0x75eb4: mov      x0, x23
  0x75eb8: bl       #0xb7740  ; objc: slideableContentView
  0x75ebc: mov      x29, x29
  0x75ec0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75ec4: mov      x24, x0
  0x75ec8: bl       #0xab994  ; objc: _objc_release
  0x75ecc: cbz      x24, #0x76074
  0x75ed0: mov      x0, x22
  0x75ed4: bl       #0xafdc0  ; objc: insertHostViewIfNeeded
  0x75ed8: mov      x0, x22
  0x75edc: bl       #0xad9e0  ; objc: contentView
  0x75ee0: mov      x29, x29
  0x75ee4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75ee8: mov      x24, x0
  0x75eec: mov      x0, x20
  0x75ef0: bl       #0xb1ce0  ; objc: parentViewController
  0x75ef4: mov      x29, x29
  0x75ef8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75efc: mov      x25, x0
  0x75f00: cmp      x0, x19
  0x75f04: b.eq     #0x75f14
  0x75f08: mov      x0, x25
  0x75f0c: bl       #0xab994  ; objc: _objc_release
  0x75f10: b        #0x75f54
  0x75f14: mov      x0, x20
  0x75f18: bl       #0xb9280  ; objc: viewIfLoaded
  0x75f1c: mov      x29, x29
  0x75f20: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75f24: mov      x26, x0
  0x75f28: bl       #0xb8060  ; objc: superview
  0x75f2c: mov      x29, x29
  0x75f30: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75f34: mov      x27, x0
  0x75f38: bl       #0xab994  ; objc: _objc_release
  0x75f3c: mov      x0, x26
  0x75f40: bl       #0xab994  ; objc: _objc_release
  0x75f44: mov      x0, x25
  0x75f48: bl       #0xab994  ; objc: _objc_release
  0x75f4c: cmp      x27, x24
  0x75f50: b.eq     #0x760c4
  0x75f54: mov      x0, x21
  0x75f58: bl       #0xad680  ; objc: complicationContainerViewController
  0x75f5c: mov      x29, x29
  0x75f60: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75f64: mov      x25, x0
  0x75f68: bl       #0xab994  ; objc: _objc_release
  0x75f6c: cmp      x25, x20
  0x75f70: b.eq     #0x75fb8
  0x75f74: mov      x0, x20
  0x75f78: bl       #0xb1ce0  ; objc: parentViewController
  0x75f7c: mov      x29, x29
  0x75f80: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75f84: mov      x25, x0
  0x75f88: bl       #0xab994  ; objc: _objc_release
  0x75f8c: cbz      x25, #0x75fc4
  0x75f90: mov      x0, x20
  0x75f94: bl       #0xb1ce0  ; objc: parentViewController
  0x75f98: mov      x29, x29
  0x75f9c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75fa0: mov      x25, x0
  0x75fa4: mov      x2, x20
  0x75fa8: bl       #0xacfa0  ; objc: bs_removeChildViewController:
  0x75fac: mov      x0, x25
  0x75fb0: bl       #0xab994  ; objc: _objc_release
  0x75fb4: b        #0x75fc4
  0x75fb8: mov      x0, x21
  0x75fbc: mov      x2, #0
  0x75fc0: bl       #0xb39c0  ; objc: setComplicationContainerViewController:
  0x75fc4: mov      x0, x19
  0x75fc8: mov      x2, x20
  0x75fcc: mov      x3, x24
  0x75fd0: bl       #0xacf80  ; objc: bs_addChildViewController:withSuperview:
  0x75fd4: mov      x0, x24
  0x75fd8: bl       #0xacf00  ; objc: bounds
  0x75fdc: fmov     d8, d0
  0x75fe0: fmov     d9, d1
  0x75fe4: fmov     d10, d2
  0x75fe8: fmov     d11, d3
  0x75fec: mov      x0, x20
  0x75ff0: bl       #0xb9240  ; objc: view
  0x75ff4: mov      x29, x29
  0x75ff8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x75ffc: mov      x25, x0
  0x76000: fmov     d0, d8
  0x76004: fmov     d1, d9
  0x76008: fmov     d2, d10
  0x7600c: fmov     d3, d11
  0x76010: bl       #0xb4580  ; objc: setFrame:
  0x76014: mov      x0, x25
  0x76018: bl       #0xab994  ; objc: _objc_release
  0x7601c: mov      x0, x20
  0x76020: bl       #0xb9240  ; objc: view
  0x76024: mov      x29, x29
  0x76028: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7602c: mov      x25, x0
  0x76030: mov      w2, #0x12
  0x76034: bl       #0xb3440  ; objc: setAutoresizingMask:
  0x76038: mov      x0, x25
  0x7603c: bl       #0xab994  ; objc: _objc_release
  0x76040: mov      x0, x22
  0x76044: mov      w2, #1
  0x76048: bl       #0xb3400  ; objc: setAttached:
  0x7604c: adrp     x0, #0xfc000
  0x76050: add      x0, x0, #0x118
  0x76054: mov      x1, x22
  0x76058: bl       #0xaba24  ; objc: _objc_storeWeak
  0x7605c: mov      x0, x22
  0x76060: bl       #0xb8100  ; objc: syncVibrancy
  0x76064: mov      x0, x22
  0x76068: bl       #0xb80e0  ; objc: syncRowAlpha
  0x7606c: mov      x0, x24
  0x76070: bl       #0xab994  ; objc: _objc_release
  0x76074: mov      x0, x23
  0x76078: bl       #0xab994  ; objc: _objc_release
  0x7607c: mov      x0, x21
  0x76080: bl       #0xab994  ; objc: _objc_release
  0x76084: mov      x0, x20
  0x76088: bl       #0xab994  ; objc: _objc_release
  0x7608c: mov      x0, x19
  0x76090: ldp      x29, x30, [sp, #0x70]
  0x76094: ldp      x20, x19, [sp, #0x60]
  0x76098: ldp      x22, x21, [sp, #0x50]
  0x7609c: ldp      x24, x23, [sp, #0x40]
  0x760a0: ldp      x26, x25, [sp, #0x30]
  0x760a4: ldp      x28, x27, [sp, #0x20]
  0x760a8: ldp      d9, d8, [sp, #0x10]
  0x760ac: ldp      d11, d10, [sp], #0x80
  0x760b0: autibsp  
  0x760b4: eor      x16, x30, x30, lsl #1
  0x760b8: tbz      x16, #0x3e, #0x760c0
  0x760bc: brk      #0xc471
  0x760c0: b        #0xab994  ; objc: _objc_release
  0x760c4: mov      x0, x22
  0x760c8: mov      w2, #1
  0x760cc: bl       #0xb3400  ; objc: setAttached:
  0x760d0: adrp     x0, #0xfc000
  0x760d4: add      x0, x0, #0x118
  0x760d8: mov      x1, x22
  0x760dc: bl       #0xaba24  ; objc: _objc_storeWeak
  0x760e0: b        #0x7606c

// == [inst] detach  types=v16@0:8  imp=0x760dc entry=0x760e4
  0x760e4: pacibsp  
  0x760e8: stp      d9, d8, [sp, #-0x40]!
  0x760ec: stp      x22, x21, [sp, #0x10]
  0x760f0: stp      x20, x19, [sp, #0x20]
  0x760f4: stp      x29, x30, [sp, #0x30]
  0x760f8: add      x29, sp, #0x30
  0x760fc: mov      x21, x0
  0x76100: bl       #0xaca80  ; objc: attached
  0x76104: cbz      w0, #0x76224
  0x76108: mov      x0, x21
  0x7610c: bl       #0xaddc0  ; objc: coverSheetViewController
  0x76110: mov      x29, x29
  0x76114: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76118: mov      x19, x0
  0x7611c: bl       #0xad680  ; objc: complicationContainerViewController
  0x76120: mov      x29, x29
  0x76124: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76128: mov      x20, x0
  0x7612c: bl       #0xb1ce0  ; objc: parentViewController
  0x76130: mov      x29, x29
  0x76134: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76138: mov      x22, x0
  0x7613c: bl       #0xab994  ; objc: _objc_release
  0x76140: cmp      x22, x19
  0x76144: b.ne     #0x76154
  0x76148: mov      x0, x19
  0x7614c: mov      x2, x20
  0x76150: bl       #0xacfa0  ; objc: bs_removeChildViewController:
  0x76154: mov      x0, x21
  0x76158: bl       #0xaf800  ; objc: hostView
  0x7615c: mov      x29, x29
  0x76160: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76164: mov      x22, x0
  0x76168: bl       #0xb2800  ; objc: removeFromSuperview
  0x7616c: mov      x0, x22
  0x76170: bl       #0xab994  ; objc: _objc_release
  0x76174: mov      x0, x21
  0x76178: mov      w2, #0
  0x7617c: bl       #0xb3400  ; objc: setAttached:
  0x76180: mov      x8, #0x7ff8000000000000
  0x76184: fmov     d8, x8
  0x76188: mov      x0, x21
  0x7618c: fmov     d0, d8
  0x76190: bl       #0xb40e0  ; objc: setDockTopY:
  0x76194: mov      x0, x21
  0x76198: fmov     d0, d8
  0x7619c: bl       #0xb40c0  ; objc: setDockBottomY:
  0x761a0: adrp     x0, #0xfc000
  0x761a4: add      x0, x0, #0x118
  0x761a8: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x761ac: mov      x22, x0
  0x761b0: bl       #0xab994  ; objc: _objc_release
  0x761b4: cmp      x22, x21
  0x761b8: b.ne     #0x761cc
  0x761bc: adrp     x0, #0xfc000
  0x761c0: add      x0, x0, #0x118
  0x761c4: mov      x1, #0
  0x761c8: bl       #0xaba24  ; objc: _objc_storeWeak
  0x761cc: cbz      x20, #0x761f4
  0x761d0: mov      x0, x19
  0x761d4: bl       #0xae120  ; objc: dateViewController
  0x761d8: mov      x29, x29
  0x761dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x761e0: mov      x21, x0
  0x761e4: mov      x2, x20
  0x761e8: bl       #0xb39c0  ; objc: setComplicationContainerViewController:
  0x761ec: mov      x0, x21
  0x761f0: bl       #0xab994  ; objc: _objc_release
  0x761f4: mov      x0, x20
  0x761f8: bl       #0xab994  ; objc: _objc_release
  0x761fc: mov      x0, x19
  0x76200: ldp      x29, x30, [sp, #0x30]
  0x76204: ldp      x20, x19, [sp, #0x20]
  0x76208: ldp      x22, x21, [sp, #0x10]
  0x7620c: ldp      d9, d8, [sp], #0x40
  0x76210: autibsp  
  0x76214: eor      x16, x30, x30, lsl #1
  0x76218: tbz      x16, #0x3e, #0x76220
  0x7621c: brk      #0xc471
  0x76220: b        #0xab994  ; objc: _objc_release
  0x76224: ldp      x29, x30, [sp, #0x30]
  0x76228: ldp      x20, x19, [sp, #0x20]
  0x7622c: ldp      x22, x21, [sp, #0x10]
  0x76230: ldp      d9, d8, [sp], #0x40
  0x76234: retab    

// == [inst] layoutController  types=@16@0:8  imp=0x76230 entry=0x76238
  0x76238: pacibsp  
  0x7623c: stp      x22, x21, [sp, #-0x30]!
  0x76240: stp      x20, x19, [sp, #0x10]
  0x76244: stp      x29, x30, [sp, #0x20]
  0x76248: add      x29, sp, #0x20
  0x7624c: mov      x19, x0
  0x76250: ldr      x0, [x0, #0x20]
  0x76254: cbnz     x0, #0x762c0
  0x76258: adrp     x0, #0xe4000
  0x7625c: add      x0, x0, #0x508  ; CFSTR "CSProminentLayoutController"
  0x76260: bl       #0xab314  ; objc: _NSClassFromString
  0x76264: bl       #0xab834  ; objc: _objc_alloc
  0x76268: mov      x20, x0
  0x7626c: mov      x0, x19
  0x76270: bl       #0xaddc0  ; objc: coverSheetViewController
  0x76274: mov      x29, x29
  0x76278: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7627c: mov      x21, x0
  0x76280: bl       #0xb9240  ; objc: view
  0x76284: mov      x29, x29
  0x76288: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7628c: mov      x22, x0
  0x76290: mov      x0, x20
  0x76294: mov      x2, x22
  0x76298: bl       #0xafd20  ; objc: initWithTraitEnvironment:
  0x7629c: ldr      x8, [x19, #0x20]
  0x762a0: str      x0, [x19, #0x20]
  0x762a4: mov      x0, x8
  0x762a8: bl       #0xab994  ; objc: _objc_release
  0x762ac: mov      x0, x22
  0x762b0: bl       #0xab994  ; objc: _objc_release
  0x762b4: mov      x0, x21
  0x762b8: bl       #0xab994  ; objc: _objc_release
  0x762bc: ldr      x0, [x19, #0x20]
  0x762c0: ldp      x29, x30, [sp, #0x20]
  0x762c4: ldp      x20, x19, [sp, #0x10]
  0x762c8: ldp      x22, x21, [sp], #0x30
  0x762cc: autibsp  
  0x762d0: eor      x16, x30, x30, lsl #1
  0x762d4: tbz      x16, #0x3e, #0x762dc
  0x762d8: brk      #0xc471
  0x762dc: b        #0xab9c4  ; objc: _objc_retainAutoreleaseReturnValue

// == [inst] dockBottomYInCoverSheetView:  types={UIEdgeInsets=dddd}16@0:8  imp=0x762d8 entry=0x762e0
  0x762e0: pacibsp  
  0x762e4: sub      sp, sp, #0x40
  0x762e8: stp      d9, d8, [sp, #0x10]
  0x762ec: stp      x20, x19, [sp, #0x20]
  0x762f0: stp      x29, x30, [sp, #0x30]
  0x762f4: add      x29, sp, #0x30
  0x762f8: mov      x0, x2
  0x762fc: bl       #0xab9a4  ; objc: _objc_retain
  0x76300: mov      x19, x0
  0x76304: add      x1, sp, #8
  0x76308: bl       #0x72ef8  ; -> _LGClockSavedQuickActionButtonCenterY
  0x7630c: cbz      w0, #0x76320
  0x76310: ldr      d0, [sp, #8]
  0x76314: adrp     x8, #0xc6000
  0x76318: ldr      d1, [x8, #0x4f0]  ; classref ___objc_personality_v0
  0x7631c: b        #0x76344
  0x76320: mov      x0, x19
  0x76324: bl       #0xacf00  ; objc: bounds
  0x76328: bl       #0xab114  ; objc: _CGRectGetHeight
  0x7632c: fmov     d8, d0
  0x76330: mov      x0, x19
  0x76334: bl       #0xb2da0  ; objc: safeAreaInsets
  0x76338: fsub     d0, d8, d2
  0x7633c: adrp     x8, #0xc6000
  0x76340: ldr      d1, [x8, #0x4e8]  ; classref ___objc_personality_v0
  0x76344: fadd     d8, d0, d1
  0x76348: mov      x0, x19
  0x7634c: bl       #0xab994  ; objc: _objc_release
  0x76350: fmov     d0, d8
  0x76354: ldp      x29, x30, [sp, #0x30]
  0x76358: ldp      x20, x19, [sp, #0x20]
  0x7635c: ldp      d9, d8, [sp, #0x10]
  0x76360: add      sp, sp, #0x40
  0x76364: retab    

// == [inst] publishDockGeometry  types=v16@0:8  imp=0x76360 entry=0x76368
  0x76368: pacibsp  
  0x7636c: stp      d11, d10, [sp, #-0x50]!
  0x76370: stp      d9, d8, [sp, #0x10]
  0x76374: stp      x22, x21, [sp, #0x20]
  0x76378: stp      x20, x19, [sp, #0x30]
  0x7637c: stp      x29, x30, [sp, #0x40]
  0x76380: add      x29, sp, #0x40
  0x76384: mov      x20, x0
  0x76388: bl       #0xaddc0  ; objc: coverSheetViewController
  0x7638c: mov      x29, x29
  0x76390: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76394: mov      x21, x0
  0x76398: bl       #0xb9280  ; objc: viewIfLoaded
  0x7639c: mov      x29, x29
  0x763a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x763a4: mov      x19, x0
  0x763a8: mov      x0, x21
  0x763ac: bl       #0xab994  ; objc: _objc_release
  0x763b0: mov      x0, x19
  0x763b4: bl       #0xacf00  ; objc: bounds
  0x763b8: fmov     d8, d0
  0x763bc: fmov     d9, d1
  0x763c0: fmov     d10, d2
  0x763c4: fmov     d11, d3
  0x763c8: bl       #0xab114  ; objc: _CGRectGetHeight
  0x763cc: fcmp     d0, #0.0
  0x763d0: fccmp    d11, d10, #8, hi
  0x763d4: b.lt     #0x76404
  0x763d8: fmov     d0, d8
  0x763dc: fmov     d1, d9
  0x763e0: fmov     d2, d10
  0x763e4: fmov     d3, d11
  0x763e8: bl       #0xab114  ; objc: _CGRectGetHeight
  0x763ec: fmov     d8, d0
  0x763f0: mov      x0, x20
  0x763f4: mov      x2, x19
  0x763f8: bl       #0xae540  ; objc: dockBottomYInCoverSheetView:
  0x763fc: fsub     d0, d8, d0
  0x76400: bl       #0x72c3c  ; -> _LGClockSavedDockGeometryPublishBottomInset
  0x76404: mov      x0, x19
  0x76408: ldp      x29, x30, [sp, #0x40]
  0x7640c: ldp      x20, x19, [sp, #0x30]
  0x76410: ldp      x22, x21, [sp, #0x20]
  0x76414: ldp      d9, d8, [sp, #0x10]
  0x76418: ldp      d11, d10, [sp], #0x50
  0x7641c: autibsp  
  0x76420: eor      x16, x30, x30, lsl #1
  0x76424: tbz      x16, #0x3e, #0x7642c
  0x76428: brk      #0xc471
  0x7642c: b        #0xab994  ; objc: _objc_release

// == [inst] layoutDock  types=v16@0:8  imp=0x76428 entry=0x76430
  0x76430: pacibsp  
  0x76434: sub      sp, sp, #0xa0
  0x76438: stp      d13, d12, [sp, #0x30]
  0x7643c: stp      d11, d10, [sp, #0x40]
  0x76440: stp      d9, d8, [sp, #0x50]
  0x76444: stp      x24, x23, [sp, #0x60]
  0x76448: stp      x22, x21, [sp, #0x70]
  0x7644c: stp      x20, x19, [sp, #0x80]
  0x76450: stp      x29, x30, [sp, #0x90]
  0x76454: add      x29, sp, #0x90
  0x76458: mov      x21, x0
  0x7645c: bl       #0xaddc0  ; objc: coverSheetViewController
  0x76460: mov      x29, x29
  0x76464: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76468: mov      x20, x0
  0x7646c: bl       #0xb9280  ; objc: viewIfLoaded
  0x76470: mov      x29, x29
  0x76474: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76478: mov      x19, x0
  0x7647c: mov      x0, x20
  0x76480: bl       #0xab994  ; objc: _objc_release
  0x76484: mov      x0, x21
  0x76488: bl       #0xaf800  ; objc: hostView
  0x7648c: mov      x29, x29
  0x76490: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76494: mov      x20, x0
  0x76498: cbz      x19, #0x766c8
  0x7649c: cbz      x20, #0x766c8
  0x764a0: mov      x0, x19
  0x764a4: bl       #0xacf00  ; objc: bounds
  0x764a8: fcmp     d3, d2
  0x764ac: b.ge     #0x764c4
  0x764b0: adrp     x8, #0xdc000
  0x764b4: ldr      x8, [x8, #0x910]  ; classref _CGRectNull
  0x764b8: ldp      d8, d11, [x8]
  0x764bc: ldp      d9, d10, [x8, #0x10]
  0x764c0: b        #0x76518
  0x764c4: fmov     d8, d0
  0x764c8: fmov     d9, d1
  0x764cc: fmov     d10, d2
  0x764d0: fmov     d11, d3
  0x764d4: mov      x0, x21
  0x764d8: bl       #0xb06c0  ; objc: layoutController
  0x764dc: mov      x29, x29
  0x764e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x764e4: mov      x22, x0
  0x764e8: mov      w2, #8
  0x764ec: fmov     d0, d8
  0x764f0: fmov     d1, d9
  0x764f4: fmov     d2, d10
  0x764f8: fmov     d3, d11
  0x764fc: bl       #0xaefa0  ; objc: frameForElements:withBoundingRect:
  0x76500: fmov     d8, d0
  0x76504: fmov     d11, d1
  0x76508: fmov     d9, d2
  0x7650c: fmov     d10, d3
  0x76510: mov      x0, x22
  0x76514: bl       #0xab994  ; objc: _objc_release
  0x76518: fmov     d0, d8
  0x7651c: fmov     d1, d11
  0x76520: fmov     d2, d9
  0x76524: fmov     d3, d10
  0x76528: bl       #0xab1f4  ; objc: _CGRectIsNull
  0x7652c: tbnz     w0, #0, #0x7669c
  0x76530: fmov     d0, d8
  0x76534: fmov     d1, d11
  0x76538: fmov     d2, d9
  0x7653c: fmov     d3, d10
  0x76540: bl       #0xab114  ; objc: _CGRectGetHeight
  0x76544: fcmp     d0, #0.0
  0x76548: b.ls     #0x7669c
  0x7654c: fmov     d0, d8
  0x76550: fmov     d1, d11
  0x76554: fmov     d2, d9
  0x76558: fmov     d3, d10
  0x7655c: bl       #0xab184  ; objc: _CGRectGetWidth
  0x76560: fcmp     d0, #0.0
  0x76564: b.ls     #0x7669c
  0x76568: mov      x0, x21
  0x7656c: mov      x2, x19
  0x76570: bl       #0xae540  ; objc: dockBottomYInCoverSheetView:
  0x76574: fmov     d12, d0
  0x76578: fmov     d0, d8
  0x7657c: fmov     d1, d11
  0x76580: fmov     d2, d9
  0x76584: fmov     d3, d10
  0x76588: bl       #0xab114  ; objc: _CGRectGetHeight
  0x7658c: fsub     d11, d12, d0
  0x76590: fmov     d0, d8
  0x76594: fmov     d1, d11
  0x76598: fmov     d2, d9
  0x7659c: fmov     d3, d10
  0x765a0: bl       #0xab174  ; objc: _CGRectGetMinY
  0x765a4: mov      x0, x21
  0x765a8: bl       #0xb40e0  ; objc: setDockTopY:
  0x765ac: fmov     d0, d8
  0x765b0: fmov     d1, d11
  0x765b4: fmov     d2, d9
  0x765b8: fmov     d3, d10
  0x765bc: bl       #0xab134  ; objc: _CGRectGetMaxY
  0x765c0: mov      x0, x21
  0x765c4: bl       #0xb40c0  ; objc: setDockBottomY:
  0x765c8: mov      x0, x20
  0x765cc: mov      w2, #0
  0x765d0: bl       #0xb4940  ; objc: setHidden:
  0x765d4: adrp     x8, #0xdc000
  0x765d8: ldr      x8, [x8, #0x900]  ; classref _CGAffineTransformIdentity
  0x765dc: ldp      q0, q1, [x8]
  0x765e0: stp      q0, q1, [sp]
  0x765e4: ldr      q0, [x8, #0x20]
  0x765e8: str      q0, [sp, #0x20]
  0x765ec: mov      x2, sp
  0x765f0: mov      x0, x20
  0x765f4: bl       #0xb7020  ; objc: setTransform:
  0x765f8: mov      x0, x20
  0x765fc: fmov     d0, d8
  0x76600: fmov     d1, d11
  0x76604: fmov     d2, d9
  0x76608: fmov     d3, d10
  0x7660c: bl       #0xb4580  ; objc: setFrame:
  0x76610: mov      x0, x21
  0x76614: mov      x2, x19
  0x76618: bl       #0xac740  ; objc: applyDateViewScale:
  0x7661c: mov      x0, x21
  0x76620: bl       #0xaddc0  ; objc: coverSheetViewController
  0x76624: mov      x29, x29
  0x76628: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7662c: mov      x23, x0
  0x76630: bl       #0xad680  ; objc: complicationContainerViewController
  0x76634: mov      x29, x29
  0x76638: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7663c: mov      x24, x0
  0x76640: bl       #0xb9280  ; objc: viewIfLoaded
  0x76644: mov      x29, x29
  0x76648: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x7664c: mov      x22, x0
  0x76650: mov      x0, x24
  0x76654: bl       #0xab994  ; objc: _objc_release
  0x76658: mov      x0, x23
  0x7665c: bl       #0xab994  ; objc: _objc_release
  0x76660: mov      x0, x21
  0x76664: bl       #0xad9e0  ; objc: contentView
  0x76668: mov      x29, x29
  0x7666c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76670: mov      x21, x0
  0x76674: mov      x0, x22
  0x76678: bl       #0xb8060  ; objc: superview
  0x7667c: mov      x29, x29
  0x76680: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76684: mov      x23, x0
  0x76688: cmp      x0, x21
  0x7668c: b.eq     #0x766fc
  0x76690: mov      x0, x23
  0x76694: bl       #0xab994  ; objc: _objc_release
  0x76698: b        #0x76760
  0x7669c: mov      x0, x20
  0x766a0: mov      w2, #1
  0x766a4: bl       #0xb4940  ; objc: setHidden:
  0x766a8: mov      x8, #0x7ff8000000000000
  0x766ac: fmov     d8, x8
  0x766b0: mov      x0, x21
  0x766b4: fmov     d0, d8
  0x766b8: bl       #0xb40e0  ; objc: setDockTopY:
  0x766bc: mov      x0, x21
  0x766c0: fmov     d0, d8
  0x766c4: bl       #0xb40c0  ; objc: setDockBottomY:
  0x766c8: mov      x0, x20
  0x766cc: bl       #0xab994  ; objc: _objc_release
  0x766d0: mov      x0, x19
  0x766d4: bl       #0xab994  ; objc: _objc_release
  0x766d8: ldp      x29, x30, [sp, #0x90]
  0x766dc: ldp      x20, x19, [sp, #0x80]
  0x766e0: ldp      x22, x21, [sp, #0x70]
  0x766e4: ldp      x24, x23, [sp, #0x60]
  0x766e8: ldp      d9, d8, [sp, #0x50]
  0x766ec: ldp      d11, d10, [sp, #0x40]
  0x766f0: ldp      d13, d12, [sp, #0x30]
  0x766f4: add      sp, sp, #0xa0
  0x766f8: retab    
  0x766fc: mov      x0, x22
  0x76700: bl       #0xaef60  ; objc: frame
  0x76704: fmov     d8, d0
  0x76708: fmov     d9, d1
  0x7670c: fmov     d10, d2
  0x76710: fmov     d11, d3
  0x76714: mov      x0, x21
  0x76718: bl       #0xacf00  ; objc: bounds
  0x7671c: fmov     d4, d0
  0x76720: fmov     d5, d1
  0x76724: fmov     d6, d2
  0x76728: fmov     d7, d3
  0x7672c: fmov     d0, d8
  0x76730: fmov     d1, d9
  0x76734: fmov     d2, d10
  0x76738: fmov     d3, d11
  0x7673c: bl       #0xab104  ; objc: _CGRectEqualToRect
  0x76740: mov      x24, x0
  0x76744: mov      x0, x23
  0x76748: bl       #0xab994  ; objc: _objc_release
  0x7674c: tbnz     w24, #0, #0x76760
  0x76750: mov      x0, x21
  0x76754: bl       #0xacf00  ; objc: bounds
  0x76758: mov      x0, x22
  0x7675c: bl       #0xb4580  ; objc: setFrame:
  0x76760: mov      x0, x21
  0x76764: bl       #0xab994  ; objc: _objc_release
  0x76768: mov      x0, x22
  0x7676c: bl       #0xab994  ; objc: _objc_release
  0x76770: b        #0x766c8

// == [inst] applyDateViewScale:  types=@16@0:8  imp=0x7676c entry=0x76774
  0x76774: pacibsp  
  0x76778: sub      sp, sp, #0x90
  0x7677c: stp      d13, d12, [sp, #0x30]
  0x76780: stp      d11, d10, [sp, #0x40]
  0x76784: stp      d9, d8, [sp, #0x50]
  0x76788: stp      x22, x21, [sp, #0x60]
  0x7678c: stp      x20, x19, [sp, #0x70]
  0x76790: stp      x29, x30, [sp, #0x80]
  0x76794: add      x29, sp, #0x80
  0x76798: mov      x20, x0
  0x7679c: mov      x0, x2
  0x767a0: bl       #0xab9a4  ; objc: _objc_retain
  0x767a4: mov      x19, x0
  0x767a8: adrp     x8, #0xf5000
  0x767ac: ldr      x1, [x8, #0xcd0]  ; sel "dateViewScale"
  0x767b0: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x767b4: fmov     d8, #1.00000000
  0x767b8: tbz      w0, #0, #0x767d0
  0x767bc: mov      x0, x19
  0x767c0: bl       #0xae140  ; objc: dateViewScale
  0x767c4: fmov     d8, d0
  0x767c8: fcmp     d0, #0.0
  0x767cc: b.ls     #0x76898
  0x767d0: fmov     d0, #-1.00000000
  0x767d4: fadd     d0, d8, d0
  0x767d8: fabs     d0, d0
  0x767dc: adrp     x8, #0xc6000
  0x767e0: ldr      d1, [x8, #0x4f8]
  0x767e4: fcmp     d0, d1
  0x767e8: b.ls     #0x76898
  0x767ec: mov      x0, x19
  0x767f0: bl       #0xacf00  ; objc: bounds
  0x767f4: fmov     d9, d0
  0x767f8: fmov     d10, d1
  0x767fc: fmov     d11, d2
  0x76800: fmov     d12, d3
  0x76804: bl       #0xab144  ; objc: _CGRectGetMidX
  0x76808: fmov     d13, d0
  0x7680c: fmov     d0, d9
  0x76810: fmov     d1, d10
  0x76814: fmov     d2, d11
  0x76818: fmov     d3, d12
  0x7681c: bl       #0xab154  ; objc: _CGRectGetMidY
  0x76820: fmov     d9, d0
  0x76824: mov      x0, x20
  0x76828: bl       #0xaf800  ; objc: hostView
  0x7682c: mov      x29, x29
  0x76830: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76834: mov      x21, x0
  0x76838: bl       #0xad1a0  ; objc: center
  0x7683c: fmov     d10, d0
  0x76840: fmov     d11, d1
  0x76844: mov      x0, x21
  0x76848: bl       #0xab994  ; objc: _objc_release
  0x7684c: fsub     d0, d13, d10
  0x76850: fmov     d1, #1.00000000
  0x76854: fsub     d1, d1, d8
  0x76858: fmul     d10, d1, d0
  0x7685c: fsub     d0, d9, d11
  0x76860: fmul     d9, d1, d0
  0x76864: stp      xzr, xzr, [sp, #8]
  0x76868: mov      x0, x20
  0x7686c: bl       #0xaf800  ; objc: hostView
  0x76870: mov      x29, x29
  0x76874: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76878: mov      x20, x0
  0x7687c: str      d8, [sp]
  0x76880: stp      d8, d10, [sp, #0x18]
  0x76884: str      d9, [sp, #0x28]
  0x76888: mov      x2, sp
  0x7688c: bl       #0xb7020  ; objc: setTransform:
  0x76890: mov      x0, x20
  0x76894: bl       #0xab994  ; objc: _objc_release
  0x76898: mov      x0, x19
  0x7689c: bl       #0xab994  ; objc: _objc_release
  0x768a0: ldp      x29, x30, [sp, #0x80]
  0x768a4: ldp      x20, x19, [sp, #0x70]
  0x768a8: ldp      x22, x21, [sp, #0x60]
  0x768ac: ldp      d9, d8, [sp, #0x50]
  0x768b0: ldp      d11, d10, [sp, #0x40]
  0x768b4: ldp      d13, d12, [sp, #0x30]
  0x768b8: add      sp, sp, #0x90
  0x768bc: retab    

// == [inst] prominentDisplayViewController  types=@16@0:8  imp=0x768b8 entry=0x768c0
  0x768c0: pacibsp  
  0x768c4: stp      x22, x21, [sp, #-0x30]!
  0x768c8: stp      x20, x19, [sp, #0x10]
  0x768cc: stp      x29, x30, [sp, #0x20]
  0x768d0: add      x29, sp, #0x20
  0x768d4: bl       #0xaddc0  ; objc: coverSheetViewController
  0x768d8: mov      x29, x29
  0x768dc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x768e0: mov      x19, x0
  0x768e4: bl       #0xae120  ; objc: dateViewController
  0x768e8: mov      x29, x29
  0x768ec: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x768f0: mov      x20, x0
  0x768f4: adrp     x1, #0xc2000
  0x768f8: add      x1, x1, #0x4df  ; "_prominentDisplayViewController"
  0x768fc: bl       #0x72848  ; -> _LGClockSavedIvarObject
  0x76900: mov      x29, x29
  0x76904: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76908: mov      x21, x0
  0x7690c: mov      x0, x20
  0x76910: bl       #0xab994  ; objc: _objc_release
  0x76914: mov      x0, x19
  0x76918: bl       #0xab994  ; objc: _objc_release
  0x7691c: mov      x0, x21
  0x76920: ldp      x29, x30, [sp, #0x20]
  0x76924: ldp      x20, x19, [sp, #0x10]
  0x76928: ldp      x22, x21, [sp], #0x30
  0x7692c: autibsp  
  0x76930: eor      x16, x30, x30, lsl #1
  0x76934: tbz      x16, #0x3e, #0x7693c
  0x76938: brk      #0xc471
  0x7693c: b        #0xab884  ; objc: _objc_autoreleaseReturnValue

// == [inst] syncVibrancy  types=v16@0:8  imp=0x76938 entry=0x76940
  0x76940: pacibsp  
  0x76944: stp      x22, x21, [sp, #-0x30]!
  0x76948: stp      x20, x19, [sp, #0x10]
  0x7694c: stp      x29, x30, [sp, #0x20]
  0x76950: add      x29, sp, #0x20
  0x76954: mov      x21, x0
  0x76958: bl       #0xb2440  ; objc: prominentDisplayViewController
  0x7695c: mov      x29, x29
  0x76960: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76964: mov      x20, x0
  0x76968: bl       #0xb9280  ; objc: viewIfLoaded
  0x7696c: mov      x29, x29
  0x76970: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76974: mov      x19, x0
  0x76978: mov      x0, x20
  0x7697c: bl       #0xab994  ; objc: _objc_release
  0x76980: adrp     x8, #0xf8000
  0x76984: ldr      x1, [x8, #0x908]  ; sel "vibrancyEffectView"
  0x76988: mov      x0, x19
  0x7698c: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x76990: tbz      w0, #0, #0x76a74
  0x76994: mov      x0, x19
  0x76998: bl       #0xb9220  ; objc: vibrancyEffectView
  0x7699c: mov      x29, x29
  0x769a0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x769a4: mov      x20, x0
  0x769a8: mov      x0, x21
  0x769ac: bl       #0xaf800  ; objc: hostView
  0x769b0: mov      x29, x29
  0x769b4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x769b8: mov      x21, x0
  0x769bc: adrp     x8, #0xf5000
  0x769c0: ldr      x1, [x8, #0xa68]  ; sel "configuration"
  0x769c4: mov      x0, x20
  0x769c8: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x769cc: tbz      w0, #0, #0x76a64
  0x769d0: adrp     x8, #0xf7000
  0x769d4: ldr      x1, [x8, #0x308]  ; sel "setConfiguration:"
  0x769d8: mov      x0, x21
  0x769dc: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x769e0: tbz      w0, #0, #0x76a64
  0x769e4: mov      x0, x20
  0x769e8: bl       #0xad7a0  ; objc: configuration
  0x769ec: mov      x29, x29
  0x769f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x769f4: mov      x22, x0
  0x769f8: bl       #0xab994  ; objc: _objc_release
  0x769fc: cbz      x22, #0x76a28
  0x76a00: mov      x0, x20
  0x76a04: bl       #0xad7a0  ; objc: configuration
  0x76a08: mov      x29, x29
  0x76a0c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76a10: mov      x22, x0
  0x76a14: mov      x0, x21
  0x76a18: mov      x2, x22
  0x76a1c: bl       #0xb3a20  ; objc: setConfiguration:
  0x76a20: mov      x0, x22
  0x76a24: bl       #0xab994  ; objc: _objc_release
  0x76a28: adrp     x8, #0xf5000
  0x76a2c: ldr      x1, [x8, #0xaf0]  ; sel "contentType"
  0x76a30: mov      x0, x20
  0x76a34: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x76a38: tbz      w0, #0, #0x76a64
  0x76a3c: adrp     x8, #0xf7000
  0x76a40: ldr      x1, [x8, #0x338]  ; sel "setContentType:"
  0x76a44: mov      x0, x21
  0x76a48: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x76a4c: tbz      w0, #0, #0x76a64
  0x76a50: mov      x0, x20
  0x76a54: bl       #0xad9c0  ; objc: contentType
  0x76a58: mov      x2, x0
  0x76a5c: mov      x0, x21
  0x76a60: bl       #0xb3ae0  ; objc: setContentType:
  0x76a64: mov      x0, x21
  0x76a68: bl       #0xab994  ; objc: _objc_release
  0x76a6c: mov      x0, x20
  0x76a70: bl       #0xab994  ; objc: _objc_release
  0x76a74: mov      x0, x19
  0x76a78: ldp      x29, x30, [sp, #0x20]
  0x76a7c: ldp      x20, x19, [sp, #0x10]
  0x76a80: ldp      x22, x21, [sp], #0x30
  0x76a84: autibsp  
  0x76a88: eor      x16, x30, x30, lsl #1
  0x76a8c: tbz      x16, #0x3e, #0x76a94
  0x76a90: brk      #0xc471
  0x76a94: b        #0xab994  ; objc: _objc_release

// == [inst] syncRowAlpha  types=v16@0:8  imp=0x76a90 entry=0x76a98
  0x76a98: pacibsp  
  0x76a9c: stp      d9, d8, [sp, #-0x40]!
  0x76aa0: stp      x22, x21, [sp, #0x10]
  0x76aa4: stp      x20, x19, [sp, #0x20]
  0x76aa8: stp      x29, x30, [sp, #0x30]
  0x76aac: add      x29, sp, #0x30
  0x76ab0: mov      x20, x0
  0x76ab4: bl       #0xb2440  ; objc: prominentDisplayViewController
  0x76ab8: mov      x29, x29
  0x76abc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76ac0: mov      x19, x0
  0x76ac4: mov      x0, x20
  0x76ac8: bl       #0xaf800  ; objc: hostView
  0x76acc: mov      x29, x29
  0x76ad0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76ad4: cbz      x0, #0x76b2c
  0x76ad8: mov      x21, x0
  0x76adc: adrp     x8, #0xf5000
  0x76ae0: ldr      x1, [x8, #0xa28]  ; sel "complicationRowAlpha"
  0x76ae4: mov      x0, x19
  0x76ae8: bl       #0xab984  ; objc: _objc_opt_respondsToSelector
  0x76aec: mov      x22, x0
  0x76af0: mov      x0, x21
  0x76af4: bl       #0xab994  ; objc: _objc_release
  0x76af8: tbz      w22, #0, #0x76b2c
  0x76afc: mov      x0, x19
  0x76b00: bl       #0xad6a0  ; objc: complicationRowAlpha
  0x76b04: fmov     d8, d0
  0x76b08: mov      x0, x20
  0x76b0c: bl       #0xaf800  ; objc: hostView
  0x76b10: mov      x29, x29
  0x76b14: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76b18: mov      x20, x0
  0x76b1c: fmov     d0, d8
  0x76b20: bl       #0xb32e0  ; objc: setAlpha:
  0x76b24: mov      x0, x20
  0x76b28: bl       #0xab994  ; objc: _objc_release
  0x76b2c: mov      x0, x19
  0x76b30: ldp      x29, x30, [sp, #0x30]
  0x76b34: ldp      x20, x19, [sp, #0x20]
  0x76b38: ldp      x22, x21, [sp, #0x10]
  0x76b3c: ldp      d9, d8, [sp], #0x40
  0x76b40: autibsp  
  0x76b44: eor      x16, x30, x30, lsl #1
  0x76b48: tbz      x16, #0x3e, #0x76b50
  0x76b4c: brk      #0xc471
  0x76b50: b        #0xab994  ; objc: _objc_release

// == [inst] prominentDisplayContentAlphaDidChange:  types=@16@0:8  imp=0x76b4c entry=0x76b54
  0x76b54: pacibsp  
  0x76b58: stp      x22, x21, [sp, #-0x30]!
  0x76b5c: stp      x20, x19, [sp, #0x10]
  0x76b60: stp      x29, x30, [sp, #0x20]
  0x76b64: add      x29, sp, #0x20
  0x76b68: mov      x19, x0
  0x76b6c: mov      x0, x2
  0x76b70: bl       #0xab9a4  ; objc: _objc_retain
  0x76b74: mov      x20, x0
  0x76b78: mov      x0, x19
  0x76b7c: bl       #0xaca80  ; objc: attached
  0x76b80: cbz      w0, #0x76bc8
  0x76b84: mov      x0, x20
  0x76b88: bl       #0xb1780  ; objc: object
  0x76b8c: mov      x29, x29
  0x76b90: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76b94: mov      x21, x0
  0x76b98: mov      x0, x19
  0x76b9c: bl       #0xb2440  ; objc: prominentDisplayViewController
  0x76ba0: mov      x29, x29
  0x76ba4: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76ba8: mov      x22, x0
  0x76bac: bl       #0xab994  ; objc: _objc_release
  0x76bb0: mov      x0, x21
  0x76bb4: bl       #0xab994  ; objc: _objc_release
  0x76bb8: cmp      x21, x22
  0x76bbc: b.ne     #0x76bc8
  0x76bc0: mov      x0, x19
  0x76bc4: bl       #0xb80e0  ; objc: syncRowAlpha
  0x76bc8: mov      x0, x20
  0x76bcc: ldp      x29, x30, [sp, #0x20]
  0x76bd0: ldp      x20, x19, [sp, #0x10]
  0x76bd4: ldp      x22, x21, [sp], #0x30
  0x76bd8: autibsp  
  0x76bdc: eor      x16, x30, x30, lsl #1
  0x76be0: tbz      x16, #0x3e, #0x76be8
  0x76be4: brk      #0xc471
  0x76be8: b        #0xab994  ; objc: _objc_release

// == [inst] prominentDisplayVibrancyDidChange:  types=@16@0:8  imp=0x76be4 entry=0x76bec
  0x76bec: pacibsp  
  0x76bf0: stp      x22, x21, [sp, #-0x30]!
  0x76bf4: stp      x20, x19, [sp, #0x10]
  0x76bf8: stp      x29, x30, [sp, #0x20]
  0x76bfc: add      x29, sp, #0x20
  0x76c00: mov      x19, x0
  0x76c04: mov      x0, x2
  0x76c08: bl       #0xab9a4  ; objc: _objc_retain
  0x76c0c: mov      x20, x0
  0x76c10: mov      x0, x19
  0x76c14: bl       #0xaca80  ; objc: attached
  0x76c18: cbz      w0, #0x76c60
  0x76c1c: mov      x0, x20
  0x76c20: bl       #0xb1780  ; objc: object
  0x76c24: mov      x29, x29
  0x76c28: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76c2c: mov      x21, x0
  0x76c30: mov      x0, x19
  0x76c34: bl       #0xb2440  ; objc: prominentDisplayViewController
  0x76c38: mov      x29, x29
  0x76c3c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x76c40: mov      x22, x0
  0x76c44: bl       #0xab994  ; objc: _objc_release
  0x76c48: mov      x0, x21
  0x76c4c: bl       #0xab994  ; objc: _objc_release
  0x76c50: cmp      x21, x22
  0x76c54: b.ne     #0x76c60
  0x76c58: mov      x0, x19
  0x76c5c: bl       #0xb8100  ; objc: syncVibrancy
  0x76c60: mov      x0, x20
  0x76c64: ldp      x29, x30, [sp, #0x20]
  0x76c68: ldp      x20, x19, [sp, #0x10]
  0x76c6c: ldp      x22, x21, [sp], #0x30
  0x76c70: autibsp  
  0x76c74: eor      x16, x30, x30, lsl #1
  0x76c78: tbz      x16, #0x3e, #0x76c80
  0x76c7c: brk      #0xc471
  0x76c80: b        #0xab994  ; objc: _objc_release
  0x76c84: ldr      x0, [x0, #0x10]
  0x76c88: ret      
  0x76c8c: mov      x1, x2
  0x76c90: add      x0, x0, #0x10
  0x76c94: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] notificationList  types=@16@0:8  imp=0x76c7c entry=0x76c84
  0x76c84: ldr      x0, [x0, #0x10]
  0x76c88: ret      
  0x76c8c: mov      x1, x2
  0x76c90: add      x0, x0, #0x10
  0x76c94: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setNotificationList:  types=@16@0:8  imp=0x76c84 entry=0x76c8c
  0x76c8c: mov      x1, x2
  0x76c90: add      x0, x0, #0x10
  0x76c94: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] coverSheetViewController  types=@16@0:8  imp=0x76c90 entry=0x76c98
  0x76c98: pacibsp  
  0x76c9c: stp      x29, x30, [sp, #-0x10]!
  0x76ca0: mov      x29, sp
  0x76ca4: add      x0, x0, #0x18
  0x76ca8: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x76cac: ldp      x29, x30, [sp], #0x10
  0x76cb0: autibsp  
  0x76cb4: eor      x16, x30, x30, lsl #1
  0x76cb8: tbz      x16, #0x3e, #0x76cc0
  0x76cbc: brk      #0xc471
  0x76cc0: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x76cc4: mov      x1, x2
  0x76cc8: add      x0, x0, #0x18
  0x76ccc: b        #0xaba24  ; objc: _objc_storeWeak
  0x76cd0: mov      x1, x2
  0x76cd4: add      x0, x0, #0x20
  0x76cd8: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cdc: ldr      x0, [x0, #0x28]
  0x76ce0: ret      
  0x76ce4: mov      x1, x2
  0x76ce8: add      x0, x0, #0x28
  0x76cec: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cf0: ldrb     w0, [x0, #8]
  0x76cf4: ret      
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setCoverSheetViewController:  types=@16@0:8  imp=0x76cbc entry=0x76cc4
  0x76cc4: mov      x1, x2
  0x76cc8: add      x0, x0, #0x18
  0x76ccc: b        #0xaba24  ; objc: _objc_storeWeak
  0x76cd0: mov      x1, x2
  0x76cd4: add      x0, x0, #0x20
  0x76cd8: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cdc: ldr      x0, [x0, #0x28]
  0x76ce0: ret      
  0x76ce4: mov      x1, x2
  0x76ce8: add      x0, x0, #0x28
  0x76cec: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cf0: ldrb     w0, [x0, #8]
  0x76cf4: ret      
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setLayoutController:  types=v24@0:8@16  imp=0x76cc8 entry=0x76cd0
  0x76cd0: mov      x1, x2
  0x76cd4: add      x0, x0, #0x20
  0x76cd8: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cdc: ldr      x0, [x0, #0x28]
  0x76ce0: ret      
  0x76ce4: mov      x1, x2
  0x76ce8: add      x0, x0, #0x28
  0x76cec: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cf0: ldrb     w0, [x0, #8]
  0x76cf4: ret      
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] hostView  types=@16@0:8  imp=0x76cd4 entry=0x76cdc
  0x76cdc: ldr      x0, [x0, #0x28]
  0x76ce0: ret      
  0x76ce4: mov      x1, x2
  0x76ce8: add      x0, x0, #0x28
  0x76cec: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cf0: ldrb     w0, [x0, #8]
  0x76cf4: ret      
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setHostView:  types=@16@0:8  imp=0x76cdc entry=0x76ce4
  0x76ce4: mov      x1, x2
  0x76ce8: add      x0, x0, #0x28
  0x76cec: b        #0xaba14  ; objc: _objc_storeStrong
  0x76cf0: ldrb     w0, [x0, #8]
  0x76cf4: ret      
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] enabled  types=B16@0:8  imp=0x76ce8 entry=0x76cf0
  0x76cf0: ldrb     w0, [x0, #8]
  0x76cf4: ret      
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] attached  types=B16@0:8  imp=0x76cf0 entry=0x76cf8
  0x76cf8: ldrb     w0, [x0, #9]
  0x76cfc: ret      
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setAttached:  types=B16@0:8  imp=0x76cf8 entry=0x76d00
  0x76d00: strb     w2, [x0, #9]
  0x76d04: ret      
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] dockTopY  types=d16@0:8  imp=0x76d00 entry=0x76d08
  0x76d08: ldr      d0, [x0, #0x30]
  0x76d0c: ret      
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setDockTopY:  types=d16@0:8  imp=0x76d08 entry=0x76d10
  0x76d10: str      d0, [x0, #0x30]
  0x76d14: ret      
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] dockBottomY  types=d16@0:8  imp=0x76d10 entry=0x76d18
  0x76d18: ldr      d0, [x0, #0x38]
  0x76d1c: ret      
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setDockBottomY:  types=d16@0:8  imp=0x76d18 entry=0x76d20
  0x76d20: str      d0, [x0, #0x38]
  0x76d24: ret      
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] depthEligibilityByReplica  types=@16@0:8  imp=0x76d20 entry=0x76d28
  0x76d28: ldr      x0, [x0, #0x40]
  0x76d2c: ret      
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setDepthEligibilityByReplica:  types=@16@0:8  imp=0x76d28 entry=0x76d30
  0x76d30: mov      x1, x2
  0x76d34: add      x0, x0, #0x40
  0x76d38: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] nativeDepthVetoByScene  types=@16@0:8  imp=0x76d34 entry=0x76d3c
  0x76d3c: ldr      x0, [x0, #0x48]
  0x76d40: ret      
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setNativeDepthVetoByScene:  types=@16@0:8  imp=0x76d3c entry=0x76d44
  0x76d44: mov      x1, x2
  0x76d48: add      x0, x0, #0x48
  0x76d4c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] depthSceneByReplica  types=@16@0:8  imp=0x76d48 entry=0x76d50
  0x76d50: ldr      x0, [x0, #0x50]
  0x76d54: ret      
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setDepthSceneByReplica:  types=@16@0:8  imp=0x76d50 entry=0x76d58
  0x76d58: mov      x1, x2
  0x76d5c: add      x0, x0, #0x50
  0x76d60: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] overriddenDepthScenes  types=@16@0:8  imp=0x76d5c entry=0x76d64
  0x76d64: ldr      x0, [x0, #0x58]
  0x76d68: ret      
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setOverriddenDepthScenes:  types=@16@0:8  imp=0x76d64 entry=0x76d6c
  0x76d6c: mov      x1, x2
  0x76d70: add      x0, x0, #0x58
  0x76d74: b        #0xaba14  ; objc: _objc_storeStrong
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] updatingWallpaperDepthSettings  types=B16@0:8  imp=0x76d70 entry=0x76d78
  0x76d78: ldrb     w0, [x0, #0xa]
  0x76d7c: ret      
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] setUpdatingWallpaperDepthSettings:  types=B16@0:8  imp=0x76d78 entry=0x76d80
  0x76d80: strb     w2, [x0, #0xa]
  0x76d84: ret      

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x76d80 entry=0x76d88
  0x76d88: pacibsp  
  0x76d8c: stp      x20, x19, [sp, #-0x20]!
  0x76d90: stp      x29, x30, [sp, #0x10]
  0x76d94: add      x29, sp, #0x10
  0x76d98: mov      x19, x0
  0x76d9c: add      x0, x0, #0x58
  0x76da0: mov      x1, #0
  0x76da4: bl       #0xaba14  ; objc: _objc_storeStrong
  0x76da8: add      x0, x19, #0x50
  0x76dac: mov      x1, #0
  0x76db0: bl       #0xaba14  ; objc: _objc_storeStrong
  0x76db4: add      x0, x19, #0x48
  0x76db8: mov      x1, #0
  0x76dbc: bl       #0xaba14  ; objc: _objc_storeStrong
  0x76dc0: add      x0, x19, #0x40
  0x76dc4: mov      x1, #0
  0x76dc8: bl       #0xaba14  ; objc: _objc_storeStrong
  0x76dcc: add      x0, x19, #0x28
  0x76dd0: mov      x1, #0
  0x76dd4: bl       #0xaba14  ; objc: _objc_storeStrong
  0x76dd8: add      x0, x19, #0x20
  0x76ddc: mov      x1, #0
  0x76de0: bl       #0xaba14  ; objc: _objc_storeStrong
  0x76de4: add      x0, x19, #0x18
  0x76de8: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x76dec: add      x0, x19, #0x10
  0x76df0: mov      x1, #0
  0x76df4: ldp      x29, x30, [sp, #0x10]
  0x76df8: ldp      x20, x19, [sp], #0x20
  0x76dfc: autibsp  
  0x76e00: eor      x16, x30, x30, lsl #1
  0x76e04: tbz      x16, #0x3e, #0x76e0c
  0x76e08: brk      #0xc471
  0x76e0c: b        #0xaba14  ; objc: _objc_storeStrong
  0x76e10: ldr      x0, [x0, #8]
  0x76e14: ret      
  0x76e18: mov      x1, x2
  0x76e1c: add      x0, x0, #8
  0x76e20: b        #0xaba14  ; objc: _objc_storeStrong
  0x76e24: add      x0, x0, #8
  0x76e28: mov      x1, #0
  0x76e2c: b        #0xaba14  ; objc: _objc_storeStrong

// == [class] isSupported  types=B16@0:8  imp=0x7437c entry=0x74384
  0x74384: pacibsp  
  0x74388: stp      x24, x23, [sp, #-0x40]!
  0x7438c: stp      x22, x21, [sp, #0x10]
  0x74390: stp      x20, x19, [sp, #0x20]
  0x74394: stp      x29, x30, [sp, #0x30]
  0x74398: add      x29, sp, #0x30
  0x7439c: adrp     x0, #0xe4000
  0x743a0: add      x0, x0, #0x4a8  ; CFSTR "CSCoverSheetViewController"
  0x743a4: bl       #0xab314  ; objc: _NSClassFromString
  0x743a8: mov      x23, x0
  0x743ac: adrp     x0, #0xe4000
  0x743b0: add      x0, x0, #0x4c8  ; CFSTR "setComplicationContainerUsesBottomPosition:"
  0x743b4: bl       #0xab344  ; objc: _NSSelectorFromString
  0x743b8: mov      x2, x0
  0x743bc: mov      x0, x23
  0x743c0: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x743c4: tbnz     w0, #0, #0x74530
  0x743c8: adrp     x0, #0xe4000
  0x743cc: add      x0, x0, #0x4e8  ; CFSTR "SBFLockScreenDateViewController"
  0x743d0: bl       #0xab314  ; objc: _NSClassFromString
  0x743d4: mov      x22, x0
  0x743d8: adrp     x0, #0xe4000
  0x743dc: add      x0, x0, #0x508  ; CFSTR "CSProminentLayoutController"
  0x743e0: bl       #0xab314  ; objc: _NSClassFromString
  0x743e4: mov      x21, x0
  0x743e8: adrp     x0, #0xe2000
  0x743ec: add      x0, x0, #0xd48  ; CFSTR "NCNotificationListView"
  0x743f0: bl       #0xab314  ; objc: _NSClassFromString
  0x743f4: mov      x19, x0
  0x743f8: adrp     x0, #0xe4000
  0x743fc: add      x0, x0, #0x528  ; CFSTR "NCNotificationStructuredListViewController"
  0x74400: bl       #0xab314  ; objc: _NSClassFromString
  0x74404: mov      x24, x0
  0x74408: adrp     x0, #0xe4000
  0x7440c: add      x0, x0, #0x548  ; CFSTR "NCNotificationStructuredListView"
  0x74410: bl       #0xab314  ; objc: _NSClassFromString
  0x74414: mov      x20, x0
  0x74418: adrp     x8, #0xf7000
  0x7441c: ldr      x2, [x8, #0xb18]  ; sel "setOverlayFooterViewEdgeInsets:"
  0x74420: mov      x0, x19
  0x74424: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x74428: mov      x19, x0
  0x7442c: adrp     x8, #0xf5000
  0x74430: ldr      x2, [x8, #0x428]
  0x74434: mov      x0, x24
  0x74438: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x7443c: cbz      w0, #0x74458
  0x74440: adrp     x8, #0xf6000
  0x74444: ldr      x2, [x8, #0x40]  ; sel "footerInsets"
  0x74448: mov      x0, x20
  0x7444c: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x74450: mov      x20, x0
  0x74454: b        #0x7445c
  0x74458: mov      w20, #0
  0x7445c: adrp     x8, #0xf5000
  0x74460: ldr      x2, [x8, #0xa20]  ; sel "complicationContainerViewController"
  0x74464: mov      x0, x23
  0x74468: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x7446c: cbz      w0, #0x744cc
  0x74470: adrp     x8, #0xf5000
  0x74474: ldr      x2, [x8, #0xcc8]  ; sel "dateViewController"
  0x74478: mov      x0, x23
  0x7447c: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x74480: cbz      w0, #0x744cc
  0x74484: adrp     x8, #0xf6000
  0x74488: ldr      x2, [x8, #0x828]  ; sel "mainPageContentViewController"
  0x7448c: mov      x0, x23
  0x74490: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x74494: cbz      w0, #0x744cc
  0x74498: adrp     x0, #0xe1000
  0x7449c: add      x0, x0, #0xbe8  ; CFSTR "CSCoverSheetView"
  0x744a0: bl       #0xab314  ; objc: _NSClassFromString
  0x744a4: adrp     x8, #0xf8000
  0x744a8: ldr      x2, [x8, #0x250]  ; sel "slideableContentView"
  0x744ac: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x744b0: cbz      w0, #0x744cc
  0x744b4: adrp     x8, #0xf7000
  0x744b8: ldr      x2, [x8, #0x2f0]  ; sel "setComplicationContainerViewController:"
  0x744bc: mov      x0, x22
  0x744c0: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x744c4: eor      w22, w0, #1
  0x744c8: b        #0x744d0
  0x744cc: mov      w22, #1
  0x744d0: adrp     x8, #0xf6000
  0x744d4: ldr      x2, [x8, #0x3c8]  ; sel "initWithTraitEnvironment:"
  0x744d8: mov      x0, x21
  0x744dc: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x744e0: cbz      w0, #0x744fc
  0x744e4: adrp     x8, #0xf6000
  0x744e8: ldr      x2, [x8, #0x68]  ; sel "frameForElements:withBoundingRect:"
  0x744ec: mov      x0, x21
  0x744f0: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x744f4: eor      w21, w0, #1
  0x744f8: b        #0x74500
  0x744fc: mov      w21, #1
  0x74500: adrp     x23, #0xf8000
  0x74504: ldr      x0, [x23, #0xe20]  ; classref UIViewController
  0x74508: adrp     x8, #0xf5000
  0x7450c: ldr      x2, [x8, #0x860]  ; sel "bs_addChildViewController:withSuperview:"
  0x74510: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x74514: cbz      w0, #0x74528
  0x74518: ldr      x0, [x23, #0xe20]
  0x7451c: adrp     x8, #0xf5000
  0x74520: ldr      x2, [x8, #0x868]  ; sel "bs_removeChildViewController:"
  0x74524: bl       #0xafea0  ; objc: instancesRespondToSelector:
  0x74528: orr      w8, w22, w21
  0x7452c: tbz      w8, #0, #0x74538
  0x74530: mov      w0, #0
  0x74534: b        #0x74540
  0x74538: orr      w8, w19, w20
  0x7453c: and      w0, w0, w8
  0x74540: ldp      x29, x30, [sp, #0x30]
  0x74544: ldp      x20, x19, [sp, #0x20]
  0x74548: ldp      x22, x21, [sp, #0x10]
  0x7454c: ldp      x24, x23, [sp], #0x40
  0x74550: retab    

// == [class] coordinatorForCoverSheetViewController:  types=None  imp=0x7454c entry=0x74554
  0x74554: pacibsp  
  0x74558: stp      x22, x21, [sp, #-0x30]!
  0x7455c: stp      x20, x19, [sp, #0x10]
  0x74560: stp      x29, x30, [sp, #0x20]
  0x74564: add      x29, sp, #0x20
  0x74568: mov      x0, x2
  0x7456c: bl       #0xab9a4  ; objc: _objc_retain
  0x74570: mov      x19, x0
  0x74574: cbz      x0, #0x745f4
  0x74578: adrp     x22, #0xfb000
  0x7457c: ldr      x1, [x22, #0x1b0]  ; classref �����_J��
  0x74580: mov      x0, x19
  0x74584: bl       #0xab8f4  ; objc: _objc_getAssociatedObject
  0x74588: mov      x29, x29
  0x7458c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x74590: mov      x20, x0
  0x74594: cbnz     x0, #0x745f8
  0x74598: adrp     x8, #0xf9000
  0x7459c: ldr      x0, [x8, #0x48]  ; classref LGClockSavedDockCoordinator
  0x745a0: bl       #0xab834  ; objc: _objc_alloc
  0x745a4: mov      x2, x19
  0x745a8: bl       #0xafa60  ; objc: initWithCoverSheetViewController:
  0x745ac: mov      x20, x0
  0x745b0: ldr      x1, [x22, #0x1b0]
  0x745b4: mov      x0, x19
  0x745b8: mov      x2, x20
  0x745bc: mov      w3, #1
  0x745c0: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x745c4: mov      x0, x19
  0x745c8: bl       #0xb9240  ; objc: view
  0x745cc: mov      x29, x29
  0x745d0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x745d4: mov      x21, x0
  0x745d8: ldr      x1, [x22, #0x1b0]
  0x745dc: mov      x2, x20
  0x745e0: mov      w3, #1
  0x745e4: bl       #0xab9f4  ; objc: _objc_setAssociatedObject
  0x745e8: mov      x0, x21
  0x745ec: bl       #0xab994  ; objc: _objc_release
  0x745f0: b        #0x745f8
  0x745f4: mov      x20, #0
  0x745f8: mov      x0, x19
  0x745fc: bl       #0xab994  ; objc: _objc_release
  0x74600: mov      x0, x20
  0x74604: ldp      x29, x30, [sp, #0x20]
  0x74608: ldp      x20, x19, [sp, #0x10]
  0x7460c: ldp      x22, x21, [sp], #0x30
  0x74610: autibsp  
  0x74614: eor      x16, x30, x30, lsl #1
  0x74618: tbz      x16, #0x3e, #0x74620
  0x7461c: brk      #0xc471
  0x74620: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x74624: cbz      x2, #0x74664

// == [class] coordinatorForCoverSheetView:  types=None  imp=0x7461c entry=0x74624
  0x74624: cbz      x2, #0x74664

// == [class] activeCoordinator  types=@16@0:8  imp=0x74670 entry=0x74678
  0x74678: pacibsp  
  0x7467c: stp      x29, x30, [sp, #-0x10]!
  0x74680: mov      x29, sp
  0x74684: adrp     x0, #0xfc000
  0x74688: add      x0, x0, #0x118
  0x7468c: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x74690: ldp      x29, x30, [sp], #0x10
  0x74694: autibsp  
  0x74698: eor      x16, x30, x30, lsl #1
  0x7469c: tbz      x16, #0x3e, #0x746a4
  0x746a0: brk      #0xc471
  0x746a4: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
