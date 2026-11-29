// LGClockWidgetDragRelay : NSObject  instanceSize=24
//   +0x08 @"UIViewController"                _controller
//   +0x10 @"UIPanGestureRecognizer"          _pan

// == [inst] gestureRecognizerShouldBegin:  types=#16@0:8  imp=0x7257c entry=0x72584
  0x72584: pacibsp  
  0x72588: stp      d9, d8, [sp, #-0x50]!
  0x7258c: stp      x24, x23, [sp, #0x10]
  0x72590: stp      x22, x21, [sp, #0x20]
  0x72594: stp      x20, x19, [sp, #0x30]
  0x72598: stp      x29, x30, [sp, #0x40]
  0x7259c: add      x29, sp, #0x40
  0x725a0: mov      x20, x0
  0x725a4: mov      x0, x2
  0x725a8: bl       #0xab9a4  ; objc: _objc_retain
  0x725ac: mov      x19, x0
  0x725b0: mov      x0, x20
  0x725b4: bl       #0xadb60  ; objc: controller
  0x725b8: mov      x29, x29
  0x725bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x725c0: mov      x20, x0
  0x725c4: cbz      x0, #0x72658
  0x725c8: mov      x0, x20
  0x725cc: bl       #0xb0200  ; objc: isFocused
  0x725d0: tbnz     w0, #0, #0x72658
  0x725d4: mov      x0, x20
  0x725d8: bl       #0xb9240  ; objc: view
  0x725dc: mov      x29, x29
  0x725e0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x725e4: mov      x21, x0
  0x725e8: bl       #0xb8020  ; objc: subviews
  0x725ec: mov      x29, x29
  0x725f0: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x725f4: mov      x22, x0
  0x725f8: bl       #0xadd80  ; objc: count
  0x725fc: mov      x23, x0
  0x72600: mov      x0, x22
  0x72604: bl       #0xab994  ; objc: _objc_release
  0x72608: mov      x0, x21
  0x7260c: bl       #0xab994  ; objc: _objc_release
  0x72610: cbz      x23, #0x72658
  0x72614: mov      x0, x20
  0x72618: bl       #0xb9240  ; objc: view
  0x7261c: mov      x29, x29
  0x72620: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x72624: mov      x21, x0
  0x72628: mov      x0, x19
  0x7262c: mov      x2, x21
  0x72630: bl       #0xb9180  ; objc: velocityInView:
  0x72634: fmov     d8, d0
  0x72638: fmov     d9, d1
  0x7263c: mov      x0, x21
  0x72640: bl       #0xab994  ; objc: _objc_release
  0x72644: fabs     d0, d9
  0x72648: fabs     d1, d8
  0x7264c: fcmp     d0, d1
  0x72650: cset     w21, gt
  0x72654: b        #0x7265c
  0x72658: mov      w21, #0
  0x7265c: mov      x0, x20
  0x72660: bl       #0xab994  ; objc: _objc_release
  0x72664: mov      x0, x19
  0x72668: bl       #0xab994  ; objc: _objc_release
  0x7266c: mov      x0, x21
  0x72670: ldp      x29, x30, [sp, #0x40]
  0x72674: ldp      x20, x19, [sp, #0x30]
  0x72678: ldp      x22, x21, [sp, #0x20]
  0x7267c: ldp      x24, x23, [sp, #0x10]
  0x72680: ldp      d9, d8, [sp], #0x50
  0x72684: retab    

// == [inst] drag:  types=@16@0:8  imp=0x72680 entry=0x72688
  0x72688: pacibsp  
  0x7268c: stp      d9, d8, [sp, #-0x50]!
  0x72690: stp      x24, x23, [sp, #0x10]
  0x72694: stp      x22, x21, [sp, #0x20]
  0x72698: stp      x20, x19, [sp, #0x30]
  0x7269c: stp      x29, x30, [sp, #0x40]
  0x726a0: add      x29, sp, #0x40
  0x726a4: mov      x20, x0
  0x726a8: mov      x0, x2
  0x726ac: bl       #0xab9a4  ; objc: _objc_retain
  0x726b0: mov      x21, x0
  0x726b4: bl       #0xb7b00  ; objc: state
  0x726b8: mov      x19, x0
  0x726bc: mov      x0, x20
  0x726c0: bl       #0xadb60  ; objc: controller
  0x726c4: mov      x29, x29
  0x726c8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x726cc: mov      x20, x0
  0x726d0: bl       #0xb1ce0  ; objc: parentViewController
  0x726d4: mov      x29, x29
  0x726d8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x726dc: mov      x22, x0
  0x726e0: bl       #0xb9240  ; objc: view
  0x726e4: mov      x29, x29
  0x726e8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x726ec: mov      x23, x0
  0x726f0: mov      x0, x21
  0x726f4: mov      x2, x23
  0x726f8: bl       #0xb89e0  ; objc: translationInView:
  0x726fc: fmov     d8, d1
  0x72700: mov      x0, x21
  0x72704: bl       #0xab994  ; objc: _objc_release
  0x72708: mov      x0, x23
  0x7270c: bl       #0xab994  ; objc: _objc_release
  0x72710: mov      x0, x22
  0x72714: bl       #0xab994  ; objc: _objc_release
  0x72718: mov      x0, x20
  0x7271c: bl       #0xab994  ; objc: _objc_release
  0x72720: adrp     x8, #0xfb000
  0x72724: ldr      w0, [x8, #0x1a0]
  0x72728: tbnz     w0, #0x1f, #0x7275c
  0x7272c: fmov     x8, d8
  0x72730: and      x8, x8, #0x7fffffffffffffff
  0x72734: mov      x9, #0x7fefffffffffffff
  0x72738: cmp      x8, x9
  0x7273c: b.gt     #0x7275c
  0x72740: fabs     d0, d8
  0x72744: sub      x8, x19, #5
  0x72748: adrp     x9, #0xc6000
  0x7274c: ldr      d1, [x9, #0x4e0]  ; classref ___objc_personality_v0
  0x72750: fcmp     d0, d1
  0x72754: ccmn     x8, #4, #0, le
  0x72758: b.hs     #0x72774
  0x7275c: ldp      x29, x30, [sp, #0x40]
  0x72760: ldp      x20, x19, [sp, #0x30]
  0x72764: ldp      x22, x21, [sp, #0x20]
  0x72768: ldp      x24, x23, [sp, #0x10]
  0x7276c: ldp      d9, d8, [sp], #0x50
  0x72770: retab    
  0x72774: fmov     d0, #16.00000000
  0x72778: fmul     d0, d8, d0
  0x7277c: fcvtas   x8, d0
  0x72780: mov      w8, w8
  0x72784: orr      x1, x8, x19, lsl #32
  0x72788: bl       #0xab824  ; objc: _notify_set_state
  0x7278c: adrp     x0, #0xc3000
  0x72790: add      x0, x0, #0x8ac  ; "dylv.liquidass.clock.widget-drag"
  0x72794: ldp      x29, x30, [sp, #0x40]
  0x72798: ldp      x20, x19, [sp, #0x30]
  0x7279c: ldp      x22, x21, [sp, #0x20]
  0x727a0: ldp      x24, x23, [sp, #0x10]
  0x727a4: ldp      d9, d8, [sp], #0x50
  0x727a8: autibsp  
  0x727ac: eor      x16, x30, x30, lsl #1
  0x727b0: tbz      x16, #0x3e, #0x727b8
  0x727b4: brk      #0xc471
  0x727b8: b        #0xab7f4  ; objc: _notify_post

// == [inst] controller  types=@16@0:8  imp=0x727b4 entry=0x727bc
  0x727bc: pacibsp  
  0x727c0: stp      x29, x30, [sp, #-0x10]!
  0x727c4: mov      x29, sp
  0x727c8: add      x0, x0, #8
  0x727cc: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x727d0: ldp      x29, x30, [sp], #0x10
  0x727d4: autibsp  
  0x727d8: eor      x16, x30, x30, lsl #1
  0x727dc: tbz      x16, #0x3e, #0x727e4
  0x727e0: brk      #0xc471
  0x727e4: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x727e8: mov      x1, x2
  0x727ec: add      x0, x0, #8
  0x727f0: b        #0xaba24  ; objc: _objc_storeWeak
  0x727f4: ldr      x0, [x0, #0x10]
  0x727f8: ret      
  0x727fc: mov      x1, x2
  0x72800: add      x0, x0, #0x10
  0x72804: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setController:  types=@16@0:8  imp=0x727e0 entry=0x727e8
  0x727e8: mov      x1, x2
  0x727ec: add      x0, x0, #8
  0x727f0: b        #0xaba24  ; objc: _objc_storeWeak
  0x727f4: ldr      x0, [x0, #0x10]
  0x727f8: ret      
  0x727fc: mov      x1, x2
  0x72800: add      x0, x0, #0x10
  0x72804: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] pan  types=@16@0:8  imp=0x727ec entry=0x727f4
  0x727f4: ldr      x0, [x0, #0x10]
  0x727f8: ret      
  0x727fc: mov      x1, x2
  0x72800: add      x0, x0, #0x10
  0x72804: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setPan:  types=@16@0:8  imp=0x727f4 entry=0x727fc
  0x727fc: mov      x1, x2
  0x72800: add      x0, x0, #0x10
  0x72804: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x72800 entry=0x72808
  0x72808: pacibsp  
  0x7280c: stp      x20, x19, [sp, #-0x20]!
  0x72810: stp      x29, x30, [sp, #0x10]
  0x72814: add      x29, sp, #0x10
  0x72818: mov      x19, x0
  0x7281c: add      x0, x0, #0x10
  0x72820: mov      x1, #0
  0x72824: bl       #0xaba14  ; objc: _objc_storeStrong
  0x72828: add      x0, x19, #8
  0x7282c: ldp      x29, x30, [sp, #0x10]
  0x72830: ldp      x20, x19, [sp], #0x20
  0x72834: autibsp  
  0x72838: eor      x16, x30, x30, lsl #1
  0x7283c: tbz      x16, #0x3e, #0x72844
  0x72840: brk      #0xc471
  0x72844: b        #0xab8b4  ; objc: _objc_destroyWeak
