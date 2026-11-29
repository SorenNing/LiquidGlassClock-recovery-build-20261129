// LGButtonView : UIControl
// Raw method type decoding may be unreliable; verify ABI against instructions/properties.
// ivar {"name": "_isPressed", "type": "B", "offset": 8, "size": 1}
// ivar {"name": "_stretchActive", "type": "B", "offset": 9, "size": 1}
// ivar {"name": "_backgroundContainer", "type": "@\"UIView\"", "offset": 16, "size": 8}
// ivar {"name": "_shadowPlate", "type": "@\"UIView\"", "offset": 24, "size": 8}
// ivar {"name": "_lgView", "type": "@\"LGLiveBackdropView\"", "offset": 32, "size": 8}
// ivar {"name": "_darkTintView", "type": "@\"UIView\"", "offset": 40, "size": 8}
// ivar {"name": "_innerGlowView", "type": "@\"LGVibranceGlowView\"", "offset": 48, "size": 8}
// ivar {"name": "_glyphImageView", "type": "@\"UIImageView\"", "offset": 56, "size": 8}
// ivar {"name": "_titleLabel", "type": "@\"UILabel\"", "offset": 64, "size": 8}
// ivar {"name": "_actionHandler", "type": "@?", "offset": 72, "size": 8}
// ivar {"name": "_navigationController", "type": "@\"UINavigationController\"", "offset": 80, "size": 8}
// ivar {"name": "_primaryMenu", "type": "@\"UIMenu\"", "offset": 88, "size": 8}
// ivar {"name": "_menuAnchorButton", "type": "@\"UIButton\"", "offset": 96, "size": 8}
// ivar {"name": "_touchDownTime", "type": "d", "offset": 104, "size": 8}
// ivar {"name": "_touchCycleId", "type": "Q", "offset": 112, "size": 8}
// ivar {"name": "_touchStartPoint", "type": "{CGPoint=\"x\"d\"y\"d}", "offset": 120, "size": 16}

// methods commonInitWithBlurRadius: entry=0x991c4
0x991c4: pacibsp   
0x991c8: stp       d13, d12, [sp, #-0x90]!
0x991cc: stp       d11, d10, [sp, #0x10]
0x991d0: stp       d9, d8, [sp, #0x20]
0x991d4: stp       x28, x27, [sp, #0x30]
0x991d8: stp       x26, x25, [sp, #0x40]
0x991dc: stp       x24, x23, [sp, #0x50]
0x991e0: stp       x22, x21, [sp, #0x60]
0x991e4: stp       x20, x19, [sp, #0x70]
0x991e8: stp       x29, x30, [sp, #0x80]
0x991ec: add       x29, sp, #0x80
0x991f0: mov       x19, x0
0x991f4: mov       w2, #0
0x991f8: bl        #0xb3820 ; setClipsToBounds:
0x991fc: mov       x0, x19
0x99200: bl        #0xb0680 ; layer
0x99204: mov       x29, x29
0x99208: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9920c: mov       x20, x0
0x99210: mov       w2, #0
0x99214: bl        #0xb5200 ; setMasksToBounds:
0x99218: mov       x0, x20
0x9921c: bl        #0xab994 ; _objc_release
0x99220: adrp      x26, #0xf8000
0x99224: ldr       x0, [x26, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x99228: bl        #0xad2e0 ; clearColor
0x9922c: mov       x29, x29
0x99230: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99234: mov       x20, x0
0x99238: mov       x0, x19
0x9923c: mov       x2, x20
0x99240: bl        #0xb34e0 ; setBackgroundColor:
0x99244: mov       x0, x20
0x99248: bl        #0xab994 ; _objc_release
0x9924c: mov       x0, x19
0x99250: bl        #0xacf00 ; bounds
0x99254: fmov      d8, d2
0x99258: mov       x0, x19
0x9925c: bl        #0xacf00 ; bounds
0x99260: fabd      d9, d8, d3
0x99264: mov       x0, x19
0x99268: bl        #0xacf00 ; bounds
0x9926c: fmov      d8, d2
0x99270: mov       x0, x19
0x99274: bl        #0xacf00 ; bounds
0x99278: fcmp      d8, d3
0x9927c: fcsel     d0, d8, d3, mi
0x99280: fmov      d1, #0.50000000
0x99284: fmul      d8, d0, d1
0x99288: adrp      x8, #0xdc000
0x9928c: ldr       x8, [x8, #0x888] ; ('sym', '_kCACornerCurveCircular')
0x99290: adrp      x9, #0xdc000
0x99294: ldr       x9, [x9, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0x99298: fmov      d10, #1.00000000
0x9929c: fcmp      d9, d10
0x992a0: csel      x8, x8, x9, mi
0x992a4: ldr       x0, [x8]
0x992a8: bl        #0xab9a4 ; _objc_retain
0x992ac: mov       x20, x0
0x992b0: adrp      x27, #0xf8000
0x992b4: ldr       x0, [x27, #0xd80] ; ('sym', '_OBJC_CLASS_$_UIView')
0x992b8: bl        #0xab834 ; _objc_alloc
0x992bc: mov       x21, x0
0x992c0: mov       x0, x19
0x992c4: bl        #0xacf00 ; bounds
0x992c8: mov       x0, x21
0x992cc: bl        #0xafb40 ; initWithFrame:
0x992d0: mov       x21, x0
0x992d4: mov       x0, x19
0x992d8: mov       x2, x21
0x992dc: bl        #0xb3500 ; setBackgroundContainer:
0x992e0: mov       x0, x21
0x992e4: bl        #0xab994 ; _objc_release
0x992e8: mov       x0, x19
0x992ec: bl        #0xacc00 ; backgroundContainer
0x992f0: mov       x29, x29
0x992f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x992f8: mov       x21, x0
0x992fc: mov       w2, #0
0x99300: bl        #0xb3820 ; setClipsToBounds:
0x99304: mov       x0, x21
0x99308: bl        #0xab994 ; _objc_release
0x9930c: mov       x0, x19
0x99310: bl        #0xacc00 ; backgroundContainer
0x99314: mov       x29, x29
0x99318: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9931c: mov       x21, x0
0x99320: bl        #0xb0680 ; layer
0x99324: mov       x29, x29
0x99328: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9932c: mov       x22, x0
0x99330: fmov      d0, d8
0x99334: bl        #0xb3ca0 ; setCornerRadius:
0x99338: mov       x0, x22
0x9933c: bl        #0xab994 ; _objc_release
0x99340: mov       x0, x21
0x99344: bl        #0xab994 ; _objc_release
0x99348: mov       x0, x19
0x9934c: bl        #0xacc00 ; backgroundContainer
0x99350: mov       x29, x29
0x99354: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99358: mov       x21, x0
0x9935c: bl        #0xb0680 ; layer
0x99360: mov       x29, x29
0x99364: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99368: mov       x22, x0
0x9936c: mov       x2, x20
0x99370: bl        #0xb3c80 ; setCornerCurve:
0x99374: mov       x0, x22
0x99378: bl        #0xab994 ; _objc_release
0x9937c: mov       x0, x21
0x99380: bl        #0xab994 ; _objc_release
0x99384: ldr       x0, [x26, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x99388: adrp      x8, #0xc6000
0x9938c: ldr       d1, [x8, #0x4d8]
0x99390: fmov      d0, #1.00000000
0x99394: bl        #0xad560 ; colorWithWhite:alpha:
0x99398: mov       x29, x29
0x9939c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x993a0: mov       x21, x0
0x993a4: mov       x0, x19
0x993a8: bl        #0xacc00 ; backgroundContainer
0x993ac: mov       x29, x29
0x993b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x993b4: mov       x22, x0
0x993b8: mov       x2, x21
0x993bc: bl        #0xb34e0 ; setBackgroundColor:
0x993c0: mov       x0, x22
0x993c4: bl        #0xab994 ; _objc_release
0x993c8: mov       x0, x21
0x993cc: bl        #0xab994 ; _objc_release
0x993d0: mov       x0, x19
0x993d4: bl        #0xacc00 ; backgroundContainer
0x993d8: mov       x29, x29
0x993dc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x993e0: mov       x21, x0
0x993e4: mov       w2, #0
0x993e8: bl        #0xb7120 ; setUserInteractionEnabled:
0x993ec: mov       x0, x21
0x993f0: bl        #0xab994 ; _objc_release
0x993f4: mov       x0, x19
0x993f8: bl        #0xacc00 ; backgroundContainer
0x993fc: mov       x29, x29
0x99400: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99404: mov       x21, x0
0x99408: mov       x0, x19
0x9940c: mov       x2, x21
0x99410: bl        #0xac280 ; addSubview:
0x99414: mov       x0, x21
0x99418: bl        #0xab994 ; _objc_release
0x9941c: adrp      x8, #0xf8000
0x99420: ldr       x0, [x8, #0xcf0] ; ('sym', '_OBJC_CLASS_$_CAShapeLayer')
0x99424: bl        #0xb0680 ; layer
0x99428: mov       x29, x29
0x9942c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99430: mov       x21, x0
0x99434: adrp      x8, #0xf8000
0x99438: ldr       x22, [x8, #0xcd8] ; ('sym', '_OBJC_CLASS_$_UIBezierPath')
0x9943c: mov       x0, x19
0x99440: bl        #0xacc00 ; backgroundContainer
0x99444: mov       x29, x29
0x99448: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9944c: mov       x23, x0
0x99450: bl        #0xacf00 ; bounds
0x99454: mov       x0, x22
0x99458: fcmp      d9, d10
0x9945c: b.pl      #0x99470
0x99460: bl        #0xacd60 ; bezierPathWithOvalInRect:
0x99464: mov       x29, x29
0x99468: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9946c: b         #0x99480
0x99470: fmov      d4, d8
0x99474: bl        #0xacdc0 ; bezierPathWithRoundedRect:cornerRadius:
0x99478: mov       x29, x29
0x9947c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99480: mov       x22, x0
0x99484: mov       x0, x23
0x99488: bl        #0xab994 ; _objc_release
0x9948c: mov       x0, x22
0x99490: bl        #0xab9b4 ; _objc_retainAutorelease
0x99494: bl        #0xabc60 ; CGPath
0x99498: mov       x2, x0
0x9949c: mov       x0, x21
0x994a0: bl        #0xb5b00 ; setPath:
0x994a4: mov       x0, x19
0x994a8: bl        #0xacc00 ; backgroundContainer
0x994ac: mov       x29, x29
0x994b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x994b4: mov       x23, x0
0x994b8: bl        #0xb0680 ; layer
0x994bc: mov       x29, x29
0x994c0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x994c4: mov       x24, x0
0x994c8: mov       x2, x21
0x994cc: bl        #0xb51a0 ; setMask:
0x994d0: mov       x0, x24
0x994d4: bl        #0xab994 ; _objc_release
0x994d8: mov       x0, x23
0x994dc: bl        #0xab994 ; _objc_release
0x994e0: ldr       x0, [x27, #0xd80] ; ('sym', '_OBJC_CLASS_$_UIView')
0x994e4: bl        #0xab834 ; _objc_alloc
0x994e8: mov       x23, x0
0x994ec: mov       x0, x19
0x994f0: bl        #0xacf00 ; bounds
0x994f4: mov       x0, x23
0x994f8: bl        #0xafb40 ; initWithFrame:
0x994fc: mov       x23, x0
0x99500: mov       x0, x19
0x99504: mov       x2, x23
0x99508: bl        #0xb64a0 ; setShadowPlate:
0x9950c: mov       x0, x23
0x99510: bl        #0xab994 ; _objc_release
0x99514: mov       x0, x19
0x99518: bl        #0xb75a0 ; shadowPlate
0x9951c: mov       x29, x29
0x99520: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99524: mov       x23, x0
0x99528: mov       w2, #0
0x9952c: bl        #0xb7120 ; setUserInteractionEnabled:
0x99530: mov       x0, x23
0x99534: bl        #0xab994 ; _objc_release
0x99538: ldr       x0, [x26, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x9953c: bl        #0xad2e0 ; clearColor
0x99540: mov       x29, x29
0x99544: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99548: mov       x23, x0
0x9954c: mov       x0, x19
0x99550: bl        #0xb75a0 ; shadowPlate
0x99554: mov       x29, x29
0x99558: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9955c: mov       x24, x0
0x99560: mov       x2, x23
0x99564: bl        #0xb34e0 ; setBackgroundColor:
0x99568: mov       x0, x24
0x9956c: bl        #0xab994 ; _objc_release
0x99570: mov       x0, x23
0x99574: bl        #0xab994 ; _objc_release
0x99578: mov       x0, x19
0x9957c: bl        #0xb75a0 ; shadowPlate
0x99580: mov       x29, x29
0x99584: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99588: mov       x23, x0
0x9958c: mov       w2, #0
0x99590: bl        #0xb3820 ; setClipsToBounds:
0x99594: mov       x0, x23
0x99598: bl        #0xab994 ; _objc_release
0x9959c: mov       x0, x19
0x995a0: bl        #0xb75a0 ; shadowPlate
0x995a4: mov       x29, x29
0x995a8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x995ac: mov       x23, x0
0x995b0: mov       x0, x19
0x995b4: mov       x2, x23
0x995b8: mov       x3, #0
0x995bc: bl        #0xafe40 ; insertSubview:atIndex:
0x995c0: mov       x0, x23
0x995c4: bl        #0xab994 ; _objc_release
0x995c8: mov       x0, x19
0x995cc: bl        #0xacf00 ; bounds
0x995d0: mov       x0, x19
0x995d4: mov       x1, x22
0x995d8: bl        #0x99a88
0x995dc: adrp      x8, #0xf8000
0x995e0: ldr       x0, [x8, #0xdc8] ; class LGLiveBackdropView
0x995e4: bl        #0xab834 ; _objc_alloc
0x995e8: mov       x23, x0
0x995ec: mov       x0, x19
0x995f0: bl        #0xacc00 ; backgroundContainer
0x995f4: mov       x29, x29
0x995f8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x995fc: mov       x24, x0
0x99600: bl        #0xacf00 ; bounds
0x99604: fmov      d9, d0
0x99608: fmov      d10, d1
0x9960c: fmov      d11, d2
0x99610: fmov      d12, d3
0x99614: adrp      x0, #0xe1000
0x99618: add       x0, x0, #0x328 ; CFSTR 'PrefsButton'
0x9961c: bl        #0xa017c ; _LGFilterTypeForHostPrefix
0x99620: mov       x29, x29
0x99624: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99628: mov       x25, x0
0x9962c: mov       x0, x23
0x99630: fmov      d0, d9
0x99634: fmov      d1, d10
0x99638: fmov      d2, d11
0x9963c: fmov      d3, d12
0x99640: mov       x2, #0
0x99644: mov       x3, x25
0x99648: bl        #0xafba0 ; initWithFrame:groupName:filterType:
0x9964c: mov       x23, x0
0x99650: mov       x0, x19
0x99654: mov       x2, x23
0x99658: bl        #0xb5040 ; setLgView:
0x9965c: mov       x0, x23
0x99660: bl        #0xab994 ; _objc_release
0x99664: mov       x0, x25
0x99668: bl        #0xab994 ; _objc_release
0x9966c: mov       x0, x24
0x99670: bl        #0xab994 ; _objc_release
0x99674: mov       x0, x19
0x99678: bl        #0xb0a80 ; lgView
0x9967c: mov       x29, x29
0x99680: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99684: mov       x23, x0
0x99688: mov       w2, #0
0x9968c: bl        #0xb3820 ; setClipsToBounds:
0x99690: mov       x0, x23
0x99694: bl        #0xab994 ; _objc_release
0x99698: mov       x0, x19
0x9969c: bl        #0xb0a80 ; lgView
0x996a0: mov       x29, x29
0x996a4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x996a8: mov       x23, x0
0x996ac: bl        #0xb0680 ; layer
0x996b0: mov       x29, x29
0x996b4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x996b8: mov       x24, x0
0x996bc: fmov      d0, d8
0x996c0: bl        #0xb3ca0 ; setCornerRadius:
0x996c4: mov       x0, x24
0x996c8: bl        #0xab994 ; _objc_release
0x996cc: mov       x0, x23
0x996d0: bl        #0xab994 ; _objc_release
0x996d4: mov       x0, x19
0x996d8: bl        #0xb0a80 ; lgView
0x996dc: mov       x29, x29
0x996e0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x996e4: mov       x23, x0
0x996e8: bl        #0xb0680 ; layer
0x996ec: mov       x29, x29
0x996f0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x996f4: mov       x24, x0
0x996f8: mov       x2, x20
0x996fc: bl        #0xb3c80 ; setCornerCurve:
0x99700: mov       x0, x24
0x99704: bl        #0xab994 ; _objc_release
0x99708: mov       x0, x23
0x9970c: bl        #0xab994 ; _objc_release
0x99710: mov       x0, x19
0x99714: bl        #0xb0a80 ; lgView
0x99718: mov       x29, x29
0x9971c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99720: mov       x23, x0
0x99724: mov       w2, #0x3e6
0x99728: bl        #0xb6a40 ; setTag:
0x9972c: mov       x0, x23
0x99730: bl        #0xab994 ; _objc_release
0x99734: mov       x0, x19
0x99738: bl        #0xacc00 ; backgroundContainer
0x9973c: mov       x29, x29
0x99740: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99744: mov       x23, x0
0x99748: mov       x0, x19
0x9974c: bl        #0xb0a80 ; lgView
0x99750: mov       x29, x29
0x99754: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99758: mov       x24, x0
0x9975c: mov       x0, x23
0x99760: mov       x2, x24
0x99764: bl        #0xac280 ; addSubview:
0x99768: mov       x0, x24
0x9976c: bl        #0xab994 ; _objc_release
0x99770: mov       x0, x23
0x99774: bl        #0xab994 ; _objc_release
0x99778: ldr       x0, [x27, #0xd80] ; ('sym', '_OBJC_CLASS_$_UIView')
0x9977c: bl        #0xab834 ; _objc_alloc
0x99780: mov       x23, x0
0x99784: mov       x0, x19
0x99788: bl        #0xacc00 ; backgroundContainer
0x9978c: mov       x29, x29
0x99790: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99794: mov       x24, x0
0x99798: bl        #0xacf00 ; bounds
0x9979c: mov       x0, x23
0x997a0: bl        #0xafb40 ; initWithFrame:
0x997a4: mov       x23, x0
0x997a8: mov       x0, x19
0x997ac: mov       x2, x23
0x997b0: bl        #0xb3d80 ; setDarkTintView:
0x997b4: mov       x0, x23
0x997b8: bl        #0xab994 ; _objc_release
0x997bc: mov       x0, x24
0x997c0: bl        #0xab994 ; _objc_release
0x997c4: mov       x0, x19
0x997c8: bl        #0xadf80 ; darkTintView
0x997cc: mov       x29, x29
0x997d0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x997d4: mov       x23, x0
0x997d8: mov       w2, #0
0x997dc: bl        #0xb7120 ; setUserInteractionEnabled:
0x997e0: mov       x0, x23
0x997e4: bl        #0xab994 ; _objc_release
0x997e8: mov       x0, x19
0x997ec: bl        #0xadf80 ; darkTintView
0x997f0: mov       x29, x29
0x997f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x997f8: mov       x23, x0
0x997fc: mov       w2, #0
0x99800: bl        #0xb3820 ; setClipsToBounds:
0x99804: mov       x0, x23
0x99808: bl        #0xab994 ; _objc_release
0x9980c: mov       x0, x19
0x99810: bl        #0xadf80 ; darkTintView
0x99814: mov       x29, x29
0x99818: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9981c: mov       x23, x0
0x99820: bl        #0xb0680 ; layer
0x99824: mov       x29, x29
0x99828: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9982c: mov       x24, x0
0x99830: fmov      d0, d8
0x99834: bl        #0xb3ca0 ; setCornerRadius:
0x99838: mov       x0, x24
0x9983c: bl        #0xab994 ; _objc_release
0x99840: mov       x0, x23
0x99844: bl        #0xab994 ; _objc_release
0x99848: mov       x0, x19
0x9984c: bl        #0xadf80 ; darkTintView
0x99850: mov       x29, x29
0x99854: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99858: mov       x23, x0
0x9985c: bl        #0xb0680 ; layer
0x99860: mov       x29, x29
0x99864: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99868: mov       x24, x0
0x9986c: mov       x2, x20
0x99870: bl        #0xb3c80 ; setCornerCurve:
0x99874: mov       x0, x24
0x99878: bl        #0xab994 ; _objc_release
0x9987c: mov       x0, x23
0x99880: bl        #0xab994 ; _objc_release
0x99884: ldr       x0, [x26, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x99888: adrp      x2, #0xde000
0x9988c: add       x2, x2, #0x2f8
0x99890: bl        #0xad520 ; colorWithDynamicProvider:
0x99894: mov       x29, x29
0x99898: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9989c: mov       x23, x0
0x998a0: mov       x0, x19
0x998a4: bl        #0xadf80 ; darkTintView
0x998a8: mov       x29, x29
0x998ac: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x998b0: mov       x24, x0
0x998b4: mov       x2, x23
0x998b8: bl        #0xb34e0 ; setBackgroundColor:
0x998bc: mov       x0, x24
0x998c0: bl        #0xab994 ; _objc_release
0x998c4: mov       x0, x23
0x998c8: bl        #0xab994 ; _objc_release
0x998cc: mov       x0, x19
0x998d0: bl        #0xacc00 ; backgroundContainer
0x998d4: mov       x29, x29
0x998d8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x998dc: mov       x23, x0
0x998e0: mov       x0, x19
0x998e4: bl        #0xadf80 ; darkTintView
0x998e8: mov       x29, x29
0x998ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x998f0: mov       x24, x0
0x998f4: mov       x0, x23
0x998f8: mov       x2, x24
0x998fc: bl        #0xac280 ; addSubview:
0x99900: mov       x0, x24
0x99904: bl        #0xab994 ; _objc_release
0x99908: mov       x0, x23
0x9990c: bl        #0xab994 ; _objc_release
0x99910: adrp      x8, #0xf8000
0x99914: ldr       x0, [x8, #0xdc0] ; class LGVibranceGlowView
0x99918: bl        #0xab834 ; _objc_alloc
0x9991c: mov       x23, x0
0x99920: mov       x0, x19
0x99924: bl        #0xacc00 ; backgroundContainer
0x99928: mov       x29, x29
0x9992c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99930: mov       x24, x0
0x99934: bl        #0xacf00 ; bounds
0x99938: mov       x0, x23
0x9993c: bl        #0xafb40 ; initWithFrame:
0x99940: mov       x23, x0
0x99944: mov       x0, x19
0x99948: mov       x2, x23
0x9994c: bl        #0xb4b60 ; setInnerGlowView:
0x99950: mov       x0, x23
0x99954: bl        #0xab994 ; _objc_release
0x99958: mov       x0, x24
0x9995c: bl        #0xab994 ; _objc_release
0x99960: mov       x0, x19
0x99964: bl        #0xafd80 ; innerGlowView
0x99968: mov       x29, x29
0x9996c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99970: mov       x23, x0
0x99974: adrp      x8, #0xc5000
0x99978: ldr       d0, [x8, #0xa48]
0x9997c: bl        #0xb3700 ; setBrightness:
0x99980: mov       x0, x23
0x99984: bl        #0xab994 ; _objc_release
0x99988: mov       x0, x19
0x9998c: bl        #0xacf00 ; bounds
0x99990: fmov      d8, d2
0x99994: mov       x0, x19
0x99998: bl        #0xacf00 ; bounds
0x9999c: fcmp      d8, d3
0x999a0: fcsel     d0, d3, d8, mi
0x999a4: adrp      x8, #0xc7000
0x999a8: ldr       d1, [x8, #0x8c0]
0x999ac: fmul      d8, d0, d1
0x999b0: mov       x0, x19
0x999b4: bl        #0xafd80 ; innerGlowView
0x999b8: mov       x29, x29
0x999bc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x999c0: mov       x23, x0
0x999c4: fmov      d0, d8
0x999c8: bl        #0xb3fe0 ; setDiameter:
0x999cc: mov       x0, x23
0x999d0: bl        #0xab994 ; _objc_release
0x999d4: mov       x0, x19
0x999d8: bl        #0xafd80 ; innerGlowView
0x999dc: mov       x29, x29
0x999e0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x999e4: mov       x23, x0
0x999e8: mov       w2, #0x12
0x999ec: bl        #0xb3440 ; setAutoresizingMask:
0x999f0: mov       x0, x23
0x999f4: bl        #0xab994 ; _objc_release
0x999f8: mov       x0, x19
0x999fc: bl        #0xacc00 ; backgroundContainer
0x99a00: mov       x29, x29
0x99a04: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99a08: mov       x23, x0
0x99a0c: mov       x0, x19
0x99a10: bl        #0xafd80 ; innerGlowView
0x99a14: mov       x29, x29
0x99a18: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99a1c: mov       x19, x0
0x99a20: mov       x0, x23
0x99a24: mov       x2, x19
0x99a28: bl        #0xac280 ; addSubview:
0x99a2c: mov       x0, x19
0x99a30: bl        #0xab994 ; _objc_release
0x99a34: mov       x0, x23
0x99a38: bl        #0xab994 ; _objc_release
0x99a3c: mov       x0, x22
0x99a40: bl        #0xab994 ; _objc_release
0x99a44: mov       x0, x21
0x99a48: bl        #0xab994 ; _objc_release
0x99a4c: mov       x0, x20
0x99a50: ldp       x29, x30, [sp, #0x80]
0x99a54: ldp       x20, x19, [sp, #0x70]
0x99a58: ldp       x22, x21, [sp, #0x60]
0x99a5c: ldp       x24, x23, [sp, #0x50]
0x99a60: ldp       x26, x25, [sp, #0x40]
0x99a64: ldp       x28, x27, [sp, #0x30]
0x99a68: ldp       d9, d8, [sp, #0x20]
0x99a6c: ldp       d11, d10, [sp, #0x10]
0x99a70: ldp       d13, d12, [sp], #0x90
0x99a74: autibsp   
0x99a78: eor       x16, x30, x30, lsl #1
0x99a7c: tbz       x16, #0x3e, #0x99a84
0x99a80: brk       #0xc471
0x99a84: b         #0xab994 ; _objc_release

// methods initWithFrame:symbolName:blurRadius: entry=0x99e10
0x99e10: pacibsp   
0x99e14: sub       sp, sp, #0x80
0x99e18: stp       d13, d12, [sp, #0x10]
0x99e1c: stp       d11, d10, [sp, #0x20]
0x99e20: stp       d9, d8, [sp, #0x30]
0x99e24: stp       x24, x23, [sp, #0x40]
0x99e28: stp       x22, x21, [sp, #0x50]
0x99e2c: stp       x20, x19, [sp, #0x60]
0x99e30: stp       x29, x30, [sp, #0x70]
0x99e34: add       x29, sp, #0x70
0x99e38: fmov      d8, d4
0x99e3c: fmov      d9, d3
0x99e40: fmov      d10, d2
0x99e44: fmov      d11, d1
0x99e48: fmov      d12, d0
0x99e4c: mov       x20, x0
0x99e50: mov       x0, x2
0x99e54: bl        #0xab9a4 ; _objc_retain
0x99e58: mov       x19, x0
0x99e5c: adrp      x8, #0xf9000
0x99e60: ldr       x8, [x8, #0x258] ; class LGButtonView
0x99e64: stp       x20, x8, [sp]
0x99e68: adrp      x8, #0xf6000
0x99e6c: ldr       x1, [x8, #0x350] ; ref 'initWithFrame:'
0x99e70: mov       x0, sp
0x99e74: fmov      d0, d12
0x99e78: fmov      d1, d11
0x99e7c: fmov      d2, d10
0x99e80: fmov      d3, d9
0x99e84: bl        #0xab944 ; _objc_msgSendSuper2
0x99e88: mov       x20, x0
0x99e8c: cbz       x0, #0x9a01c
0x99e90: mov       x0, x20
0x99e94: fmov      d0, d8
0x99e98: bl        #0xad5e0 ; commonInitWithBlurRadius:
0x99e9c: adrp      x8, #0xf8000
0x99ea0: ldr       x0, [x8, #0xef0] ; ('sym', '_OBJC_CLASS_$_UIImageSymbolConfiguration')
0x99ea4: fmov      d0, #21.00000000
0x99ea8: mov       w2, #6
0x99eac: bl        #0xad7c0 ; configurationWithPointSize:weight:
0x99eb0: mov       x29, x29
0x99eb4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99eb8: mov       x21, x0
0x99ebc: adrp      x8, #0xf8000
0x99ec0: ldr       x0, [x8, #0xde0] ; ('sym', '_OBJC_CLASS_$_UIImageView')
0x99ec4: bl        #0xab834 ; _objc_alloc
0x99ec8: mov       x22, x0
0x99ecc: adrp      x8, #0xf8000
0x99ed0: ldr       x0, [x8, #0xee8] ; ('sym', '_OBJC_CLASS_$_UIImage')
0x99ed4: mov       x2, x19
0x99ed8: mov       x3, x21
0x99edc: bl        #0xb8200 ; systemImageNamed:withConfiguration:
0x99ee0: mov       x29, x29
0x99ee4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99ee8: mov       x23, x0
0x99eec: mov       x0, x22
0x99ef0: mov       x2, x23
0x99ef4: bl        #0xafc00 ; initWithImage:
0x99ef8: mov       x22, x0
0x99efc: mov       x0, x20
0x99f00: mov       x2, x22
0x99f04: bl        #0xb4780 ; setGlyphImageView:
0x99f08: mov       x0, x22
0x99f0c: bl        #0xab994 ; _objc_release
0x99f10: mov       x0, x23
0x99f14: bl        #0xab994 ; _objc_release
0x99f18: mov       x0, x20
0x99f1c: bl        #0xaf360 ; glyphImageView
0x99f20: mov       x29, x29
0x99f24: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99f28: mov       x22, x0
0x99f2c: mov       w2, #4
0x99f30: bl        #0xb3aa0 ; setContentMode:
0x99f34: mov       x0, x22
0x99f38: bl        #0xab994 ; _objc_release
0x99f3c: adrp      x8, #0xf8000
0x99f40: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x99f44: bl        #0xb0520 ; labelColor
0x99f48: mov       x29, x29
0x99f4c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99f50: mov       x22, x0
0x99f54: mov       x0, x20
0x99f58: bl        #0xaf360 ; glyphImageView
0x99f5c: mov       x29, x29
0x99f60: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99f64: mov       x23, x0
0x99f68: mov       x2, x22
0x99f6c: bl        #0xb6de0 ; setTintColor:
0x99f70: mov       x0, x23
0x99f74: bl        #0xab994 ; _objc_release
0x99f78: mov       x0, x22
0x99f7c: bl        #0xab994 ; _objc_release
0x99f80: mov       x0, x20
0x99f84: bl        #0xacf00 ; bounds
0x99f88: fmov      d8, d0
0x99f8c: fmov      d9, d1
0x99f90: fmov      d10, d2
0x99f94: fmov      d11, d3
0x99f98: mov       x0, x20
0x99f9c: bl        #0xaf360 ; glyphImageView
0x99fa0: mov       x29, x29
0x99fa4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99fa8: mov       x22, x0
0x99fac: fmov      d0, d8
0x99fb0: fmov      d1, d9
0x99fb4: fmov      d2, d10
0x99fb8: fmov      d3, d11
0x99fbc: bl        #0xb4580 ; setFrame:
0x99fc0: mov       x0, x22
0x99fc4: bl        #0xab994 ; _objc_release
0x99fc8: mov       x0, x20
0x99fcc: bl        #0xaf360 ; glyphImageView
0x99fd0: mov       x29, x29
0x99fd4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99fd8: mov       x22, x0
0x99fdc: mov       w2, #0
0x99fe0: bl        #0xb7120 ; setUserInteractionEnabled:
0x99fe4: mov       x0, x22
0x99fe8: bl        #0xab994 ; _objc_release
0x99fec: mov       x0, x20
0x99ff0: bl        #0xaf360 ; glyphImageView
0x99ff4: mov       x29, x29
0x99ff8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x99ffc: mov       x22, x0
0x9a000: mov       x0, x20
0x9a004: mov       x2, x22
0x9a008: bl        #0xac280 ; addSubview:
0x9a00c: mov       x0, x22
0x9a010: bl        #0xab994 ; _objc_release
0x9a014: mov       x0, x21
0x9a018: bl        #0xab994 ; _objc_release
0x9a01c: mov       x0, x19
0x9a020: bl        #0xab994 ; _objc_release
0x9a024: mov       x0, x20
0x9a028: ldp       x29, x30, [sp, #0x70]
0x9a02c: ldp       x20, x19, [sp, #0x60]
0x9a030: ldp       x22, x21, [sp, #0x50]
0x9a034: ldp       x24, x23, [sp, #0x40]
0x9a038: ldp       d9, d8, [sp, #0x30]
0x9a03c: ldp       d11, d10, [sp, #0x20]
0x9a040: ldp       d13, d12, [sp, #0x10]
0x9a044: add       sp, sp, #0x80
0x9a048: retab     

// methods initWithFrame:title:blurRadius: entry=0x9a04c
0x9a04c: pacibsp   
0x9a050: sub       sp, sp, #0x70
0x9a054: stp       d13, d12, [sp, #0x10]
0x9a058: stp       d11, d10, [sp, #0x20]
0x9a05c: stp       d9, d8, [sp, #0x30]
0x9a060: stp       x22, x21, [sp, #0x40]
0x9a064: stp       x20, x19, [sp, #0x50]
0x9a068: stp       x29, x30, [sp, #0x60]
0x9a06c: add       x29, sp, #0x60
0x9a070: fmov      d8, d4
0x9a074: fmov      d9, d3
0x9a078: fmov      d10, d2
0x9a07c: fmov      d11, d1
0x9a080: fmov      d12, d0
0x9a084: mov       x20, x0
0x9a088: mov       x0, x2
0x9a08c: bl        #0xab9a4 ; _objc_retain
0x9a090: mov       x19, x0
0x9a094: adrp      x8, #0xf9000
0x9a098: ldr       x8, [x8, #0x258] ; class LGButtonView
0x9a09c: stp       x20, x8, [sp]
0x9a0a0: adrp      x8, #0xf6000
0x9a0a4: ldr       x1, [x8, #0x350] ; ref 'initWithFrame:'
0x9a0a8: mov       x0, sp
0x9a0ac: fmov      d0, d12
0x9a0b0: fmov      d1, d11
0x9a0b4: fmov      d2, d10
0x9a0b8: fmov      d3, d9
0x9a0bc: bl        #0xab944 ; _objc_msgSendSuper2
0x9a0c0: mov       x20, x0
0x9a0c4: cbz       x0, #0x9a25c
0x9a0c8: mov       x0, x20
0x9a0cc: fmov      d0, d8
0x9a0d0: bl        #0xad5e0 ; commonInitWithBlurRadius:
0x9a0d4: adrp      x8, #0xf8000
0x9a0d8: ldr       x0, [x8, #0xd88] ; ('sym', '_OBJC_CLASS_$_UILabel')
0x9a0dc: bl        #0xab834 ; _objc_alloc
0x9a0e0: mov       x21, x0
0x9a0e4: mov       x0, x20
0x9a0e8: bl        #0xacf00 ; bounds
0x9a0ec: mov       x0, x21
0x9a0f0: bl        #0xafb40 ; initWithFrame:
0x9a0f4: mov       x21, x0
0x9a0f8: mov       x0, x20
0x9a0fc: mov       x2, x21
0x9a100: bl        #0xb6e40 ; setTitleLabel:
0x9a104: mov       x0, x21
0x9a108: bl        #0xab994 ; _objc_release
0x9a10c: adrp      x8, #0xf8000
0x9a110: ldr       x0, [x8, #0xda8] ; ('sym', '_OBJC_CLASS_$_UIFont')
0x9a114: adrp      x8, #0xdc000
0x9a118: ldr       x8, [x8, #0x840] ; ('sym', '_UIFontWeightMedium')
0x9a11c: ldr       d1, [x8]
0x9a120: fmov      d0, #13.00000000
0x9a124: bl        #0xb8180 ; systemFontOfSize:weight:
0x9a128: mov       x29, x29
0x9a12c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a130: mov       x21, x0
0x9a134: mov       x0, x20
0x9a138: bl        #0xb86e0 ; titleLabel
0x9a13c: mov       x29, x29
0x9a140: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a144: mov       x22, x0
0x9a148: mov       x2, x21
0x9a14c: bl        #0xb4520 ; setFont:
0x9a150: mov       x0, x22
0x9a154: bl        #0xab994 ; _objc_release
0x9a158: mov       x0, x21
0x9a15c: bl        #0xab994 ; _objc_release
0x9a160: adrp      x8, #0xf8000
0x9a164: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x9a168: bl        #0xb0520 ; labelColor
0x9a16c: mov       x29, x29
0x9a170: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a174: mov       x21, x0
0x9a178: mov       x0, x20
0x9a17c: bl        #0xb86e0 ; titleLabel
0x9a180: mov       x29, x29
0x9a184: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a188: mov       x22, x0
0x9a18c: mov       x2, x21
0x9a190: bl        #0xb6ca0 ; setTextColor:
0x9a194: mov       x0, x22
0x9a198: bl        #0xab994 ; _objc_release
0x9a19c: mov       x0, x21
0x9a1a0: bl        #0xab994 ; _objc_release
0x9a1a4: mov       x0, x20
0x9a1a8: bl        #0xb86e0 ; titleLabel
0x9a1ac: mov       x29, x29
0x9a1b0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a1b4: mov       x21, x0
0x9a1b8: mov       w2, #1
0x9a1bc: bl        #0xb6c80 ; setTextAlignment:
0x9a1c0: mov       x0, x21
0x9a1c4: bl        #0xab994 ; _objc_release
0x9a1c8: mov       x0, x20
0x9a1cc: bl        #0xb86e0 ; titleLabel
0x9a1d0: mov       x29, x29
0x9a1d4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a1d8: mov       x21, x0
0x9a1dc: mov       x2, x19
0x9a1e0: bl        #0xb6c60 ; setText:
0x9a1e4: mov       x0, x21
0x9a1e8: bl        #0xab994 ; _objc_release
0x9a1ec: mov       x0, x20
0x9a1f0: bl        #0xb86e0 ; titleLabel
0x9a1f4: mov       x29, x29
0x9a1f8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a1fc: mov       x21, x0
0x9a200: mov       w2, #0x3e5
0x9a204: bl        #0xb6a40 ; setTag:
0x9a208: mov       x0, x21
0x9a20c: bl        #0xab994 ; _objc_release
0x9a210: mov       x0, x20
0x9a214: bl        #0xb86e0 ; titleLabel
0x9a218: mov       x29, x29
0x9a21c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a220: mov       x21, x0
0x9a224: mov       w2, #0
0x9a228: bl        #0xb7120 ; setUserInteractionEnabled:
0x9a22c: mov       x0, x21
0x9a230: bl        #0xab994 ; _objc_release
0x9a234: mov       x0, x20
0x9a238: bl        #0xb86e0 ; titleLabel
0x9a23c: mov       x29, x29
0x9a240: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a244: mov       x21, x0
0x9a248: mov       x0, x20
0x9a24c: mov       x2, x21
0x9a250: bl        #0xac280 ; addSubview:
0x9a254: mov       x0, x21
0x9a258: bl        #0xab994 ; _objc_release
0x9a25c: mov       x0, x19
0x9a260: bl        #0xab994 ; _objc_release
0x9a264: mov       x0, x20
0x9a268: ldp       x29, x30, [sp, #0x60]
0x9a26c: ldp       x20, x19, [sp, #0x50]
0x9a270: ldp       x22, x21, [sp, #0x40]
0x9a274: ldp       d9, d8, [sp, #0x30]
0x9a278: ldp       d11, d10, [sp, #0x20]
0x9a27c: ldp       d13, d12, [sp, #0x10]
0x9a280: add       sp, sp, #0x70
0x9a284: retab     

// methods updateLayoutWithFrame: entry=0x9a288
0x9a288: pacibsp   
0x9a28c: sub       sp, sp, #0x90
0x9a290: stp       d11, d10, [sp, #0x30]
0x9a294: stp       d9, d8, [sp, #0x40]
0x9a298: stp       x24, x23, [sp, #0x50]
0x9a29c: stp       x22, x21, [sp, #0x60]
0x9a2a0: stp       x20, x19, [sp, #0x70]
0x9a2a4: stp       x29, x30, [sp, #0x80]
0x9a2a8: add       x29, sp, #0x80
0x9a2ac: mov       x19, x0
0x9a2b0: bl        #0xb4580 ; setFrame:
0x9a2b4: mov       x0, x19
0x9a2b8: bl        #0xb03c0 ; isPressed
0x9a2bc: tbnz      w0, #0, #0x9a344
0x9a2c0: mov       x0, x19
0x9a2c4: bl        #0xacc00 ; backgroundContainer
0x9a2c8: mov       x29, x29
0x9a2cc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a2d0: mov       x20, x0
0x9a2d4: bl        #0xb0680 ; layer
0x9a2d8: mov       x29, x29
0x9a2dc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a2e0: mov       x21, x0
0x9a2e4: bl        #0xac5a0 ; animationKeys
0x9a2e8: mov       x29, x29
0x9a2ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a2f0: mov       x22, x0
0x9a2f4: bl        #0xadd80 ; count
0x9a2f8: mov       x23, x0
0x9a2fc: mov       x0, x22
0x9a300: bl        #0xab994 ; _objc_release
0x9a304: mov       x0, x21
0x9a308: bl        #0xab994 ; _objc_release
0x9a30c: mov       x0, x20
0x9a310: bl        #0xab994 ; _objc_release
0x9a314: cbnz      x23, #0x9a344
0x9a318: adrp      x8, #0xdc000
0x9a31c: ldr       x8, [x8, #0x900] ; ('sym', '_CGAffineTransformIdentity')
0x9a320: ldp       q0, q1, [x8]
0x9a324: stp       q0, q1, [sp]
0x9a328: ldr       q0, [x8, #0x20]
0x9a32c: str       q0, [sp, #0x20]
0x9a330: mov       x2, sp
0x9a334: movi      d0, #0000000000000000
0x9a338: movi      d1, #0000000000000000
0x9a33c: mov       x0, x19
0x9a340: bl        #0xb8e20 ; updateShapeWithTransform:shiftX:shiftY:
0x9a344: mov       x0, x19
0x9a348: bl        #0xb86e0 ; titleLabel
0x9a34c: mov       x29, x29
0x9a350: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a354: mov       x20, x0
0x9a358: bl        #0xab994 ; _objc_release
0x9a35c: cbz       x20, #0x9a3a8
0x9a360: mov       x0, x19
0x9a364: bl        #0xacf00 ; bounds
0x9a368: fmov      d8, d0
0x9a36c: fmov      d9, d1
0x9a370: fmov      d10, d2
0x9a374: fmov      d11, d3
0x9a378: mov       x0, x19
0x9a37c: bl        #0xb86e0 ; titleLabel
0x9a380: mov       x29, x29
0x9a384: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a388: mov       x20, x0
0x9a38c: fmov      d0, d8
0x9a390: fmov      d1, d9
0x9a394: fmov      d2, d10
0x9a398: fmov      d3, d11
0x9a39c: bl        #0xb4580 ; setFrame:
0x9a3a0: mov       x0, x20
0x9a3a4: bl        #0xab994 ; _objc_release
0x9a3a8: mov       x0, x19
0x9a3ac: bl        #0xaf360 ; glyphImageView
0x9a3b0: mov       x29, x29
0x9a3b4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a3b8: mov       x20, x0
0x9a3bc: bl        #0xab994 ; _objc_release
0x9a3c0: cbz       x20, #0x9a40c
0x9a3c4: mov       x0, x19
0x9a3c8: bl        #0xacf00 ; bounds
0x9a3cc: fmov      d8, d0
0x9a3d0: fmov      d9, d1
0x9a3d4: fmov      d10, d2
0x9a3d8: fmov      d11, d3
0x9a3dc: mov       x0, x19
0x9a3e0: bl        #0xaf360 ; glyphImageView
0x9a3e4: mov       x29, x29
0x9a3e8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a3ec: mov       x20, x0
0x9a3f0: fmov      d0, d8
0x9a3f4: fmov      d1, d9
0x9a3f8: fmov      d2, d10
0x9a3fc: fmov      d3, d11
0x9a400: bl        #0xb4580 ; setFrame:
0x9a404: mov       x0, x20
0x9a408: bl        #0xab994 ; _objc_release
0x9a40c: mov       x0, x19
0x9a410: bl        #0xb11a0 ; menuAnchorButton
0x9a414: mov       x29, x29
0x9a418: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a41c: mov       x20, x0
0x9a420: bl        #0xab994 ; _objc_release
0x9a424: cbz       x20, #0x9a470
0x9a428: mov       x0, x19
0x9a42c: bl        #0xacf00 ; bounds
0x9a430: fmov      d8, d0
0x9a434: fmov      d9, d1
0x9a438: fmov      d10, d2
0x9a43c: fmov      d11, d3
0x9a440: mov       x0, x19
0x9a444: bl        #0xb11a0 ; menuAnchorButton
0x9a448: mov       x29, x29
0x9a44c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a450: mov       x19, x0
0x9a454: fmov      d0, d8
0x9a458: fmov      d1, d9
0x9a45c: fmov      d2, d10
0x9a460: fmov      d3, d11
0x9a464: bl        #0xb4580 ; setFrame:
0x9a468: mov       x0, x19
0x9a46c: bl        #0xab994 ; _objc_release
0x9a470: ldp       x29, x30, [sp, #0x80]
0x9a474: ldp       x20, x19, [sp, #0x70]
0x9a478: ldp       x22, x21, [sp, #0x60]
0x9a47c: ldp       x24, x23, [sp, #0x50]
0x9a480: ldp       d9, d8, [sp, #0x40]
0x9a484: ldp       d11, d10, [sp, #0x30]
0x9a488: add       sp, sp, #0x90
0x9a48c: retab     

// methods intrinsicContentSize entry=0x9a490
0x9a490: pacibsp   
0x9a494: stp       x20, x19, [sp, #-0x20]!
0x9a498: stp       x29, x30, [sp, #0x10]
0x9a49c: add       x29, sp, #0x10
0x9a4a0: mov       x19, x0
0x9a4a4: bl        #0xacf00 ; bounds
0x9a4a8: fcmp      d2, #0.0
0x9a4ac: b.le      #0x9a4c4
0x9a4b0: mov       x0, x19
0x9a4b4: bl        #0xacf00 ; bounds
0x9a4b8: fmov      d0, d2
0x9a4bc: fmov      d1, d3
0x9a4c0: b         #0x9a4d0
0x9a4c4: mov       x8, #0x4046000000000000
0x9a4c8: fmov      d0, x8
0x9a4cc: fmov      d1, d0
0x9a4d0: ldp       x29, x30, [sp, #0x10]
0x9a4d4: ldp       x20, x19, [sp], #0x20
0x9a4d8: retab     

// methods refreshGlass entry=0x9a4dc
0x9a4dc: pacibsp   
0x9a4e0: stp       x20, x19, [sp, #-0x20]!
0x9a4e4: stp       x29, x30, [sp, #0x10]
0x9a4e8: add       x29, sp, #0x10
0x9a4ec: bl        #0xb0a80 ; lgView
0x9a4f0: mov       x29, x29
0x9a4f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a4f8: mov       x19, x0
0x9a4fc: bl        #0xac760 ; applyFilters
0x9a500: mov       x0, x19
0x9a504: ldp       x29, x30, [sp, #0x10]
0x9a508: ldp       x20, x19, [sp], #0x20
0x9a50c: autibsp   
0x9a510: eor       x16, x30, x30, lsl #1
0x9a514: tbz       x16, #0x3e, #0x9a51c
0x9a518: brk       #0xc471
0x9a51c: b         #0xab994 ; _objc_release

// methods didMoveToSuperview entry=0x9a520
0x9a520: pacibsp   
0x9a524: sub       sp, sp, #0x30
0x9a528: stp       x20, x19, [sp, #0x10]
0x9a52c: stp       x29, x30, [sp, #0x20]
0x9a530: add       x29, sp, #0x20
0x9a534: mov       x19, x0
0x9a538: adrp      x8, #0xf9000
0x9a53c: ldr       x8, [x8, #0x258] ; class LGButtonView
0x9a540: stp       x0, x8, [sp]
0x9a544: adrp      x8, #0xf4000
0x9a548: ldr       x1, [x8, #0xdf0] ; ref 'didMoveToSuperview'
0x9a54c: mov       x0, sp
0x9a550: bl        #0xab944 ; _objc_msgSendSuper2
0x9a554: mov       x0, x19
0x9a558: bl        #0xb8a20 ; unclipHierarchy
0x9a55c: ldp       x29, x30, [sp, #0x20]
0x9a560: ldp       x20, x19, [sp, #0x10]
0x9a564: add       sp, sp, #0x30
0x9a568: retab     

// methods didMoveToWindow entry=0x9a56c
0x9a56c: pacibsp   
0x9a570: sub       sp, sp, #0x30
0x9a574: stp       x20, x19, [sp, #0x10]
0x9a578: stp       x29, x30, [sp, #0x20]
0x9a57c: add       x29, sp, #0x20
0x9a580: mov       x19, x0
0x9a584: adrp      x8, #0xf9000
0x9a588: ldr       x8, [x8, #0x258] ; class LGButtonView
0x9a58c: stp       x0, x8, [sp]
0x9a590: adrp      x8, #0xf4000
0x9a594: ldr       x1, [x8, #0xe08] ; ref 'didMoveToWindow'
0x9a598: mov       x0, sp
0x9a59c: bl        #0xab944 ; _objc_msgSendSuper2
0x9a5a0: mov       x0, x19
0x9a5a4: bl        #0xb8a20 ; unclipHierarchy
0x9a5a8: ldp       x29, x30, [sp, #0x20]
0x9a5ac: ldp       x20, x19, [sp, #0x10]
0x9a5b0: add       sp, sp, #0x30
0x9a5b4: retab     

// methods layoutSubviews entry=0x9a5b8
0x9a5b8: pacibsp   
0x9a5bc: sub       sp, sp, #0xb0
0x9a5c0: stp       d15, d14, [sp, #0x10]
0x9a5c4: stp       d13, d12, [sp, #0x20]
0x9a5c8: stp       d11, d10, [sp, #0x30]
0x9a5cc: stp       d9, d8, [sp, #0x40]
0x9a5d0: stp       x28, x27, [sp, #0x50]
0x9a5d4: stp       x26, x25, [sp, #0x60]
0x9a5d8: stp       x24, x23, [sp, #0x70]
0x9a5dc: stp       x22, x21, [sp, #0x80]
0x9a5e0: stp       x20, x19, [sp, #0x90]
0x9a5e4: stp       x29, x30, [sp, #0xa0]
0x9a5e8: add       x29, sp, #0xa0
0x9a5ec: mov       x19, x0
0x9a5f0: adrp      x8, #0xf9000
0x9a5f4: ldr       x8, [x8, #0x258] ; class LGButtonView
0x9a5f8: stp       x0, x8, [sp]
0x9a5fc: adrp      x8, #0xf4000
0x9a600: ldr       x1, [x8, #0xda8] ; ref 'layoutSubviews'
0x9a604: mov       x0, sp
0x9a608: bl        #0xab944 ; _objc_msgSendSuper2
0x9a60c: mov       x0, x19
0x9a610: bl        #0xb8a20 ; unclipHierarchy
0x9a614: mov       x0, x19
0x9a618: bl        #0xacf00 ; bounds
0x9a61c: fmov      d8, d2
0x9a620: mov       x0, x19
0x9a624: bl        #0xacf00 ; bounds
0x9a628: fabd      d13, d8, d3
0x9a62c: mov       x0, x19
0x9a630: bl        #0xacf00 ; bounds
0x9a634: fmov      d8, d2
0x9a638: mov       x0, x19
0x9a63c: bl        #0xacf00 ; bounds
0x9a640: fcmp      d8, d3
0x9a644: fcsel     d0, d8, d3, mi
0x9a648: fmov      d1, #0.50000000
0x9a64c: fmul      d8, d0, d1
0x9a650: adrp      x8, #0xdc000
0x9a654: ldr       x8, [x8, #0x888] ; ('sym', '_kCACornerCurveCircular')
0x9a658: adrp      x9, #0xdc000
0x9a65c: ldr       x9, [x9, #0x890] ; ('sym', '_kCACornerCurveContinuous')
0x9a660: fmov      d14, #1.00000000
0x9a664: fcmp      d13, d14
0x9a668: csel      x8, x8, x9, mi
0x9a66c: ldr       x0, [x8]
0x9a670: bl        #0xab9a4 ; _objc_retain
0x9a674: mov       x20, x0
0x9a678: mov       x0, x19
0x9a67c: bl        #0xacc00 ; backgroundContainer
0x9a680: mov       x29, x29
0x9a684: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a688: cbz       x0, #0x9a950
0x9a68c: mov       x21, x0
0x9a690: mov       x0, x19
0x9a694: bl        #0xacc00 ; backgroundContainer
0x9a698: mov       x29, x29
0x9a69c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a6a0: mov       x22, x0
0x9a6a4: bl        #0xacf00 ; bounds
0x9a6a8: fmov      d11, d2
0x9a6ac: fmov      d9, d3
0x9a6b0: mov       x0, x19
0x9a6b4: bl        #0xacf00 ; bounds
0x9a6b8: fmov      d12, d2
0x9a6bc: fmov      d10, d3
0x9a6c0: mov       x0, x22
0x9a6c4: bl        #0xab994 ; _objc_release
0x9a6c8: mov       x0, x21
0x9a6cc: bl        #0xab994 ; _objc_release
0x9a6d0: fcmp      d11, d12
0x9a6d4: b.ne      #0x9a6e0
0x9a6d8: fcmp      d9, d10
0x9a6dc: b.eq      #0x9a950
0x9a6e0: mov       x0, x19
0x9a6e4: bl        #0xacf00 ; bounds
0x9a6e8: fmov      d9, d0
0x9a6ec: fmov      d10, d1
0x9a6f0: fmov      d11, d2
0x9a6f4: fmov      d12, d3
0x9a6f8: mov       x0, x19
0x9a6fc: bl        #0xacc00 ; backgroundContainer
0x9a700: mov       x29, x29
0x9a704: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a708: mov       x21, x0
0x9a70c: fmov      d0, d9
0x9a710: fmov      d1, d10
0x9a714: fmov      d2, d11
0x9a718: fmov      d3, d12
0x9a71c: bl        #0xb4580 ; setFrame:
0x9a720: mov       x0, x21
0x9a724: bl        #0xab994 ; _objc_release
0x9a728: mov       x0, x19
0x9a72c: bl        #0xacc00 ; backgroundContainer
0x9a730: mov       x29, x29
0x9a734: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a738: mov       x21, x0
0x9a73c: bl        #0xacf00 ; bounds
0x9a740: fmov      d9, d0
0x9a744: fmov      d10, d1
0x9a748: fmov      d11, d2
0x9a74c: fmov      d12, d3
0x9a750: mov       x0, x19
0x9a754: bl        #0xb0a80 ; lgView
0x9a758: mov       x29, x29
0x9a75c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a760: mov       x22, x0
0x9a764: fmov      d0, d9
0x9a768: fmov      d1, d10
0x9a76c: fmov      d2, d11
0x9a770: fmov      d3, d12
0x9a774: bl        #0xb4580 ; setFrame:
0x9a778: mov       x0, x22
0x9a77c: bl        #0xab994 ; _objc_release
0x9a780: mov       x0, x21
0x9a784: bl        #0xab994 ; _objc_release
0x9a788: mov       x0, x19
0x9a78c: bl        #0xacc00 ; backgroundContainer
0x9a790: mov       x29, x29
0x9a794: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a798: mov       x21, x0
0x9a79c: bl        #0xacf00 ; bounds
0x9a7a0: fmov      d9, d0
0x9a7a4: fmov      d10, d1
0x9a7a8: fmov      d11, d2
0x9a7ac: fmov      d12, d3
0x9a7b0: mov       x0, x19
0x9a7b4: bl        #0xadf80 ; darkTintView
0x9a7b8: mov       x29, x29
0x9a7bc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a7c0: mov       x22, x0
0x9a7c4: fmov      d0, d9
0x9a7c8: fmov      d1, d10
0x9a7cc: fmov      d2, d11
0x9a7d0: fmov      d3, d12
0x9a7d4: bl        #0xb4580 ; setFrame:
0x9a7d8: mov       x0, x22
0x9a7dc: bl        #0xab994 ; _objc_release
0x9a7e0: mov       x0, x21
0x9a7e4: bl        #0xab994 ; _objc_release
0x9a7e8: mov       x0, x19
0x9a7ec: bl        #0xacc00 ; backgroundContainer
0x9a7f0: mov       x29, x29
0x9a7f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a7f8: mov       x21, x0
0x9a7fc: bl        #0xb0680 ; layer
0x9a800: mov       x29, x29
0x9a804: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a808: mov       x22, x0
0x9a80c: fmov      d0, d8
0x9a810: bl        #0xb3ca0 ; setCornerRadius:
0x9a814: mov       x0, x22
0x9a818: bl        #0xab994 ; _objc_release
0x9a81c: mov       x0, x21
0x9a820: bl        #0xab994 ; _objc_release
0x9a824: mov       x0, x19
0x9a828: bl        #0xacc00 ; backgroundContainer
0x9a82c: mov       x29, x29
0x9a830: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a834: mov       x21, x0
0x9a838: bl        #0xb0680 ; layer
0x9a83c: mov       x29, x29
0x9a840: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a844: mov       x22, x0
0x9a848: mov       x2, x20
0x9a84c: bl        #0xb3c80 ; setCornerCurve:
0x9a850: mov       x0, x22
0x9a854: bl        #0xab994 ; _objc_release
0x9a858: mov       x0, x21
0x9a85c: bl        #0xab994 ; _objc_release
0x9a860: mov       x0, x19
0x9a864: bl        #0xb0a80 ; lgView
0x9a868: mov       x29, x29
0x9a86c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a870: mov       x21, x0
0x9a874: bl        #0xb0680 ; layer
0x9a878: mov       x29, x29
0x9a87c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a880: mov       x22, x0
0x9a884: fmov      d0, d8
0x9a888: bl        #0xb3ca0 ; setCornerRadius:
0x9a88c: mov       x0, x22
0x9a890: bl        #0xab994 ; _objc_release
0x9a894: mov       x0, x21
0x9a898: bl        #0xab994 ; _objc_release
0x9a89c: mov       x0, x19
0x9a8a0: bl        #0xb0a80 ; lgView
0x9a8a4: mov       x29, x29
0x9a8a8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a8ac: mov       x21, x0
0x9a8b0: bl        #0xb0680 ; layer
0x9a8b4: mov       x29, x29
0x9a8b8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a8bc: mov       x22, x0
0x9a8c0: mov       x2, x20
0x9a8c4: bl        #0xb3c80 ; setCornerCurve:
0x9a8c8: mov       x0, x22
0x9a8cc: bl        #0xab994 ; _objc_release
0x9a8d0: mov       x0, x21
0x9a8d4: bl        #0xab994 ; _objc_release
0x9a8d8: mov       x0, x19
0x9a8dc: bl        #0xadf80 ; darkTintView
0x9a8e0: mov       x29, x29
0x9a8e4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a8e8: mov       x21, x0
0x9a8ec: bl        #0xb0680 ; layer
0x9a8f0: mov       x29, x29
0x9a8f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a8f8: mov       x22, x0
0x9a8fc: fmov      d0, d8
0x9a900: bl        #0xb3ca0 ; setCornerRadius:
0x9a904: mov       x0, x22
0x9a908: bl        #0xab994 ; _objc_release
0x9a90c: mov       x0, x21
0x9a910: bl        #0xab994 ; _objc_release
0x9a914: mov       x0, x19
0x9a918: bl        #0xadf80 ; darkTintView
0x9a91c: mov       x29, x29
0x9a920: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a924: mov       x21, x0
0x9a928: bl        #0xb0680 ; layer
0x9a92c: mov       x29, x29
0x9a930: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a934: mov       x22, x0
0x9a938: mov       x2, x20
0x9a93c: bl        #0xb3c80 ; setCornerCurve:
0x9a940: mov       x0, x22
0x9a944: bl        #0xab994 ; _objc_release
0x9a948: mov       x0, x21
0x9a94c: bl        #0xab994 ; _objc_release
0x9a950: adrp      x8, #0xf8000
0x9a954: ldr       x21, [x8, #0xcd8] ; ('sym', '_OBJC_CLASS_$_UIBezierPath')
0x9a958: mov       x0, x19
0x9a95c: bl        #0xacc00 ; backgroundContainer
0x9a960: mov       x29, x29
0x9a964: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a968: mov       x22, x0
0x9a96c: bl        #0xacf00 ; bounds
0x9a970: mov       x0, x21
0x9a974: fcmp      d13, d14
0x9a978: b.pl      #0x9a98c
0x9a97c: bl        #0xacd60 ; bezierPathWithOvalInRect:
0x9a980: mov       x29, x29
0x9a984: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a988: b         #0x9a99c
0x9a98c: fmov      d4, d8
0x9a990: bl        #0xacdc0 ; bezierPathWithRoundedRect:cornerRadius:
0x9a994: mov       x29, x29
0x9a998: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a99c: mov       x21, x0
0x9a9a0: mov       x0, x22
0x9a9a4: bl        #0xab994 ; _objc_release
0x9a9a8: mov       x0, x19
0x9a9ac: bl        #0xacc00 ; backgroundContainer
0x9a9b0: mov       x29, x29
0x9a9b4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a9b8: mov       x22, x0
0x9a9bc: bl        #0xb0680 ; layer
0x9a9c0: mov       x29, x29
0x9a9c4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a9c8: mov       x23, x0
0x9a9cc: bl        #0xb0f60 ; mask
0x9a9d0: mov       x29, x29
0x9a9d4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a9d8: cbz       x0, #0x9aab8
0x9a9dc: mov       x24, x0
0x9a9e0: mov       x0, x19
0x9a9e4: bl        #0xacc00 ; backgroundContainer
0x9a9e8: mov       x29, x29
0x9a9ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9a9f0: mov       x25, x0
0x9a9f4: bl        #0xb0680 ; layer
0x9a9f8: mov       x29, x29
0x9a9fc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aa00: mov       x26, x0
0x9aa04: bl        #0xb0f60 ; mask
0x9aa08: mov       x29, x29
0x9aa0c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aa10: mov       x27, x0
0x9aa14: adrp      x8, #0xf8000
0x9aa18: ldr       x0, [x8, #0xcf0] ; ('sym', '_OBJC_CLASS_$_CAShapeLayer')
0x9aa1c: bl        #0xab954 ; _objc_opt_class
0x9aa20: mov       x1, x0
0x9aa24: mov       x0, x27
0x9aa28: bl        #0xab964 ; _objc_opt_isKindOfClass
0x9aa2c: mov       x28, x0
0x9aa30: mov       x0, x27
0x9aa34: bl        #0xab994 ; _objc_release
0x9aa38: mov       x0, x26
0x9aa3c: bl        #0xab994 ; _objc_release
0x9aa40: mov       x0, x25
0x9aa44: bl        #0xab994 ; _objc_release
0x9aa48: mov       x0, x24
0x9aa4c: bl        #0xab994 ; _objc_release
0x9aa50: mov       x0, x23
0x9aa54: bl        #0xab994 ; _objc_release
0x9aa58: mov       x0, x22
0x9aa5c: bl        #0xab994 ; _objc_release
0x9aa60: tbz       w28, #0, #0x9aac8
0x9aa64: mov       x0, x21
0x9aa68: bl        #0xab9b4 ; _objc_retainAutorelease
0x9aa6c: bl        #0xabc60 ; CGPath
0x9aa70: mov       x24, x0
0x9aa74: mov       x0, x19
0x9aa78: bl        #0xacc00 ; backgroundContainer
0x9aa7c: mov       x29, x29
0x9aa80: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aa84: mov       x22, x0
0x9aa88: bl        #0xb0680 ; layer
0x9aa8c: mov       x29, x29
0x9aa90: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aa94: mov       x23, x0
0x9aa98: bl        #0xb0f60 ; mask
0x9aa9c: mov       x29, x29
0x9aaa0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aaa4: mov       x25, x0
0x9aaa8: mov       x2, x24
0x9aaac: bl        #0xb5b00 ; setPath:
0x9aab0: mov       x0, x25
0x9aab4: bl        #0xab994 ; _objc_release
0x9aab8: mov       x0, x23
0x9aabc: bl        #0xab994 ; _objc_release
0x9aac0: mov       x0, x22
0x9aac4: bl        #0xab994 ; _objc_release
0x9aac8: mov       x0, x19
0x9aacc: bl        #0xacf00 ; bounds
0x9aad0: mov       x0, x19
0x9aad4: mov       x1, x21
0x9aad8: bl        #0x99a88
0x9aadc: mov       x0, x19
0x9aae0: bl        #0xb11a0 ; menuAnchorButton
0x9aae4: mov       x29, x29
0x9aae8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aaec: mov       x22, x0
0x9aaf0: bl        #0xab994 ; _objc_release
0x9aaf4: cbz       x22, #0x9ab40
0x9aaf8: mov       x0, x19
0x9aafc: bl        #0xacf00 ; bounds
0x9ab00: fmov      d8, d0
0x9ab04: fmov      d9, d1
0x9ab08: fmov      d10, d2
0x9ab0c: fmov      d11, d3
0x9ab10: mov       x0, x19
0x9ab14: bl        #0xb11a0 ; menuAnchorButton
0x9ab18: mov       x29, x29
0x9ab1c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ab20: mov       x19, x0
0x9ab24: fmov      d0, d8
0x9ab28: fmov      d1, d9
0x9ab2c: fmov      d2, d10
0x9ab30: fmov      d3, d11
0x9ab34: bl        #0xb4580 ; setFrame:
0x9ab38: mov       x0, x19
0x9ab3c: bl        #0xab994 ; _objc_release
0x9ab40: mov       x0, x21
0x9ab44: bl        #0xab994 ; _objc_release
0x9ab48: mov       x0, x20
0x9ab4c: bl        #0xab994 ; _objc_release
0x9ab50: ldp       x29, x30, [sp, #0xa0]
0x9ab54: ldp       x20, x19, [sp, #0x90]
0x9ab58: ldp       x22, x21, [sp, #0x80]
0x9ab5c: ldp       x24, x23, [sp, #0x70]
0x9ab60: ldp       x26, x25, [sp, #0x60]
0x9ab64: ldp       x28, x27, [sp, #0x50]
0x9ab68: ldp       d9, d8, [sp, #0x40]
0x9ab6c: ldp       d11, d10, [sp, #0x30]
0x9ab70: ldp       d13, d12, [sp, #0x20]
0x9ab74: ldp       d15, d14, [sp, #0x10]
0x9ab78: add       sp, sp, #0xb0
0x9ab7c: retab     

// methods unclipHierarchy entry=0x9ab80
0x9ab80: pacibsp   
0x9ab84: stp       x20, x19, [sp, #-0x20]!
0x9ab88: stp       x29, x30, [sp, #0x10]
0x9ab8c: add       x29, sp, #0x10
0x9ab90: mov       x19, x0
0x9ab94: mov       w2, #0
0x9ab98: bl        #0xb3820 ; setClipsToBounds:
0x9ab9c: mov       x0, x19
0x9aba0: bl        #0xb0680 ; layer
0x9aba4: mov       x29, x29
0x9aba8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9abac: mov       x20, x0
0x9abb0: mov       w2, #0
0x9abb4: bl        #0xb5200 ; setMasksToBounds:
0x9abb8: mov       x0, x20
0x9abbc: bl        #0xab994 ; _objc_release
0x9abc0: mov       x0, x19
0x9abc4: bl        #0xb0680 ; layer
0x9abc8: mov       x29, x29
0x9abcc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9abd0: mov       x20, x0
0x9abd4: adrp      x8, #0xc7000
0x9abd8: ldr       d0, [x8, #0x8c8] ; ('sym', '___objc_personality_v0')
0x9abdc: bl        #0xb7540 ; setZPosition:
0x9abe0: mov       x0, x20
0x9abe4: bl        #0xab994 ; _objc_release
0x9abe8: mov       x0, x19
0x9abec: bl        #0xb8060 ; superview
0x9abf0: mov       x29, x29
0x9abf4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9abf8: cbz       x0, #0x9ac54
0x9abfc: mov       x19, x0
0x9ac00: mov       x0, x19
0x9ac04: mov       w2, #0
0x9ac08: bl        #0xb3820 ; setClipsToBounds:
0x9ac0c: mov       x0, x19
0x9ac10: bl        #0xb0680 ; layer
0x9ac14: mov       x29, x29
0x9ac18: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ac1c: mov       x20, x0
0x9ac20: mov       w2, #0
0x9ac24: bl        #0xb5200 ; setMasksToBounds:
0x9ac28: mov       x0, x20
0x9ac2c: bl        #0xab994 ; _objc_release
0x9ac30: mov       x0, x19
0x9ac34: bl        #0xb8060 ; superview
0x9ac38: mov       x29, x29
0x9ac3c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ac40: mov       x20, x0
0x9ac44: mov       x0, x19
0x9ac48: bl        #0xab994 ; _objc_release
0x9ac4c: mov       x19, x20
0x9ac50: cbnz      x20, #0x9ac00
0x9ac54: ldp       x29, x30, [sp, #0x10]
0x9ac58: ldp       x20, x19, [sp], #0x20
0x9ac5c: retab     

// methods updateShapeWithTransform:shiftX:shiftY: entry=0x9ac60
0x9ac60: pacibsp   
0x9ac64: sub       sp, sp, #0xf0
0x9ac68: stp       x22, x21, [sp, #0xc0]
0x9ac6c: stp       x20, x19, [sp, #0xd0]
0x9ac70: stp       x29, x30, [sp, #0xe0]
0x9ac74: add       x29, sp, #0xe0
0x9ac78: mov       x20, x2
0x9ac7c: mov       x19, x0
0x9ac80: ldp       q0, q1, [x2]
0x9ac84: stp       q0, q1, [x29, #-0x50]
0x9ac88: ldr       q0, [x2, #0x20]
0x9ac8c: stur      q0, [x29, #-0x30]
0x9ac90: bl        #0xacc00 ; backgroundContainer
0x9ac94: mov       x29, x29
0x9ac98: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ac9c: mov       x21, x0
0x9aca0: sub       x2, x29, #0x50
0x9aca4: bl        #0xb7020 ; setTransform:
0x9aca8: mov       x0, x21
0x9acac: bl        #0xab994 ; _objc_release
0x9acb0: mov       x0, x19
0x9acb4: bl        #0xb75a0 ; shadowPlate
0x9acb8: mov       x29, x29
0x9acbc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9acc0: mov       x21, x0
0x9acc4: bl        #0xab994 ; _objc_release
0x9acc8: cbz       x21, #0x9ad10
0x9accc: ldp       q0, q1, [x20]
0x9acd0: stp       q0, q1, [sp, #0x60]
0x9acd4: ldr       q0, [x20, #0x20]
0x9acd8: str       q0, [sp, #0x80]
0x9acdc: mov       x0, x19
0x9ace0: bl        #0xb75a0 ; shadowPlate
0x9ace4: mov       x29, x29
0x9ace8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9acec: mov       x21, x0
0x9acf0: ldp       q0, q1, [sp, #0x60]
0x9acf4: stp       q0, q1, [x29, #-0x50]
0x9acf8: ldr       q0, [sp, #0x80]
0x9acfc: stur      q0, [x29, #-0x30]
0x9ad00: sub       x2, x29, #0x50
0x9ad04: bl        #0xb7020 ; setTransform:
0x9ad08: mov       x0, x21
0x9ad0c: bl        #0xab994 ; _objc_release
0x9ad10: mov       x0, x19
0x9ad14: bl        #0xaf360 ; glyphImageView
0x9ad18: mov       x29, x29
0x9ad1c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ad20: mov       x21, x0
0x9ad24: bl        #0xab994 ; _objc_release
0x9ad28: cbz       x21, #0x9ad70
0x9ad2c: ldp       q0, q1, [x20]
0x9ad30: stp       q0, q1, [sp, #0x30]
0x9ad34: ldr       q0, [x20, #0x20]
0x9ad38: str       q0, [sp, #0x50]
0x9ad3c: mov       x0, x19
0x9ad40: bl        #0xaf360 ; glyphImageView
0x9ad44: mov       x29, x29
0x9ad48: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ad4c: mov       x21, x0
0x9ad50: ldp       q0, q1, [sp, #0x30]
0x9ad54: stp       q0, q1, [x29, #-0x50]
0x9ad58: ldr       q0, [sp, #0x50]
0x9ad5c: stur      q0, [x29, #-0x30]
0x9ad60: sub       x2, x29, #0x50
0x9ad64: bl        #0xb7020 ; setTransform:
0x9ad68: mov       x0, x21
0x9ad6c: bl        #0xab994 ; _objc_release
0x9ad70: mov       x0, x19
0x9ad74: bl        #0xb86e0 ; titleLabel
0x9ad78: mov       x29, x29
0x9ad7c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9ad80: mov       x21, x0
0x9ad84: bl        #0xab994 ; _objc_release
0x9ad88: cbz       x21, #0x9add0
0x9ad8c: ldp       q0, q1, [x20]
0x9ad90: stp       q0, q1, [sp]
0x9ad94: ldr       q0, [x20, #0x20]
0x9ad98: str       q0, [sp, #0x20]
0x9ad9c: mov       x0, x19
0x9ada0: bl        #0xb86e0 ; titleLabel
0x9ada4: mov       x29, x29
0x9ada8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9adac: mov       x19, x0
0x9adb0: ldp       q0, q1, [sp]
0x9adb4: stp       q0, q1, [x29, #-0x50]
0x9adb8: ldr       q0, [sp, #0x20]
0x9adbc: stur      q0, [x29, #-0x30]
0x9adc0: sub       x2, x29, #0x50
0x9adc4: bl        #0xb7020 ; setTransform:
0x9adc8: mov       x0, x19
0x9adcc: bl        #0xab994 ; _objc_release
0x9add0: ldp       x29, x30, [sp, #0xe0]
0x9add4: ldp       x20, x19, [sp, #0xd0]
0x9add8: ldp       x22, x21, [sp, #0xc0]
0x9addc: add       sp, sp, #0xf0
0x9ade0: retab     

// methods updateGlowPositionWithTouchPoint:shiftX:shiftY: entry=0x9ade4
0x9ade4: pacibsp   
0x9ade8: stp       d15, d14, [sp, #-0x60]!
0x9adec: stp       d13, d12, [sp, #0x10]
0x9adf0: stp       d11, d10, [sp, #0x20]
0x9adf4: stp       d9, d8, [sp, #0x30]
0x9adf8: stp       x20, x19, [sp, #0x40]
0x9adfc: stp       x29, x30, [sp, #0x50]
0x9ae00: add       x29, sp, #0x50
0x9ae04: fmov      d8, d3
0x9ae08: fmov      d9, d2
0x9ae0c: fmov      d10, d1
0x9ae10: fmov      d11, d0
0x9ae14: mov       x19, x0
0x9ae18: bl        #0xacf00 ; bounds
0x9ae1c: fmov      d14, #0.50000000
0x9ae20: fmul      d12, d2, d14
0x9ae24: mov       x0, x19
0x9ae28: bl        #0xacf00 ; bounds
0x9ae2c: fmul      d13, d3, d14
0x9ae30: fadd      d0, d12, d9
0x9ae34: fsub      d9, d11, d0
0x9ae38: fadd      d0, d13, d8
0x9ae3c: fsub      d10, d10, d0
0x9ae40: mov       x0, x19
0x9ae44: bl        #0xacf00 ; bounds
0x9ae48: fmov      d8, d2
0x9ae4c: mov       x0, x19
0x9ae50: bl        #0xacf00 ; bounds
0x9ae54: fcmp      d8, d3
0x9ae58: fcsel     d0, d3, d8, mi
0x9ae5c: fmul      d0, d0, d14
0x9ae60: fmul      d1, d10, d10
0x9ae64: fmadd     d1, d9, d9, d1
0x9ae68: fsqrt     d1, d1
0x9ae6c: fcmp      d1, d0
0x9ae70: b.le      #0x9ae94
0x9ae74: adrp      x8, #0xc5000
0x9ae78: ldr       d2, [x8, #0x968]
0x9ae7c: fcmp      d1, d2
0x9ae80: b.le      #0x9ae94
0x9ae84: fdiv      d2, d9, d1
0x9ae88: fmul      d9, d0, d2
0x9ae8c: fdiv      d1, d10, d1
0x9ae90: fmul      d10, d0, d1
0x9ae94: mov       x0, x19
0x9ae98: bl        #0xafd80 ; innerGlowView
0x9ae9c: mov       x29, x29
0x9aea0: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aea4: mov       x19, x0
0x9aea8: fadd      d0, d12, d9
0x9aeac: fadd      d1, d13, d10
0x9aeb0: bl        #0xb1340 ; moveToPoint:
0x9aeb4: mov       x0, x19
0x9aeb8: ldp       x29, x30, [sp, #0x50]
0x9aebc: ldp       x20, x19, [sp, #0x40]
0x9aec0: ldp       d9, d8, [sp, #0x30]
0x9aec4: ldp       d11, d10, [sp, #0x20]
0x9aec8: ldp       d13, d12, [sp, #0x10]
0x9aecc: ldp       d15, d14, [sp], #0x60
0x9aed0: autibsp   
0x9aed4: eor       x16, x30, x30, lsl #1
0x9aed8: tbz       x16, #0x3e, #0x9aee0
0x9aedc: brk       #0xc471
0x9aee0: b         #0xab994 ; _objc_release

// methods setPrimaryMenu: entry=0x9aee4
0x9aee4: pacibsp   
0x9aee8: stp       d11, d10, [sp, #-0x50]!
0x9aeec: stp       d9, d8, [sp, #0x10]
0x9aef0: stp       x22, x21, [sp, #0x20]
0x9aef4: stp       x20, x19, [sp, #0x30]
0x9aef8: stp       x29, x30, [sp, #0x40]
0x9aefc: add       x29, sp, #0x40
0x9af00: mov       x21, x2
0x9af04: mov       x20, x0
0x9af08: mov       x0, x2
0x9af0c: bl        #0xab9a4 ; _objc_retain
0x9af10: mov       x19, x0
0x9af14: adrp      x8, #0xf9000
0x9af18: ldrsw     x8, [x8, #0x9d0]
0x9af1c: add       x0, x20, x8
0x9af20: mov       x1, x21
0x9af24: bl        #0xaba14 ; _objc_storeStrong
0x9af28: mov       x0, x20
0x9af2c: bl        #0xb11a0 ; menuAnchorButton
0x9af30: mov       x29, x29
0x9af34: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9af38: mov       x21, x0
0x9af3c: cbz       x19, #0x9b190
0x9af40: bl        #0xab994 ; _objc_release
0x9af44: cbnz      x21, #0x9b168
0x9af48: adrp      x8, #0xf8000
0x9af4c: ldr       x0, [x8, #0xea0] ; ('sym', '_OBJC_CLASS_$_UIButton')
0x9af50: mov       x2, #0
0x9af54: bl        #0xad020 ; buttonWithType:
0x9af58: mov       x29, x29
0x9af5c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9af60: mov       x21, x0
0x9af64: mov       x0, x20
0x9af68: mov       x2, x21
0x9af6c: bl        #0xb53a0 ; setMenuAnchorButton:
0x9af70: mov       x0, x21
0x9af74: bl        #0xab994 ; _objc_release
0x9af78: mov       x0, x20
0x9af7c: bl        #0xacf00 ; bounds
0x9af80: fmov      d8, d0
0x9af84: fmov      d9, d1
0x9af88: fmov      d10, d2
0x9af8c: fmov      d11, d3
0x9af90: mov       x0, x20
0x9af94: bl        #0xb11a0 ; menuAnchorButton
0x9af98: mov       x29, x29
0x9af9c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9afa0: mov       x21, x0
0x9afa4: fmov      d0, d8
0x9afa8: fmov      d1, d9
0x9afac: fmov      d2, d10
0x9afb0: fmov      d3, d11
0x9afb4: bl        #0xb4580 ; setFrame:
0x9afb8: mov       x0, x21
0x9afbc: bl        #0xab994 ; _objc_release
0x9afc0: mov       x0, x20
0x9afc4: bl        #0xb11a0 ; menuAnchorButton
0x9afc8: mov       x29, x29
0x9afcc: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9afd0: mov       x21, x0
0x9afd4: mov       w2, #0x12
0x9afd8: bl        #0xb3440 ; setAutoresizingMask:
0x9afdc: mov       x0, x21
0x9afe0: bl        #0xab994 ; _objc_release
0x9afe4: adrp      x8, #0xf8000
0x9afe8: ldr       x0, [x8, #0xd00] ; ('sym', '_OBJC_CLASS_$_UIColor')
0x9afec: bl        #0xad2e0 ; clearColor
0x9aff0: mov       x29, x29
0x9aff4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9aff8: mov       x21, x0
0x9affc: mov       x0, x20
0x9b000: bl        #0xb11a0 ; menuAnchorButton
0x9b004: mov       x29, x29
0x9b008: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b00c: mov       x22, x0
0x9b010: mov       x2, x21
0x9b014: bl        #0xb34e0 ; setBackgroundColor:
0x9b018: mov       x0, x22
0x9b01c: bl        #0xab994 ; _objc_release
0x9b020: mov       x0, x21
0x9b024: bl        #0xab994 ; _objc_release
0x9b028: mov       x0, x20
0x9b02c: bl        #0xb11a0 ; menuAnchorButton
0x9b030: mov       x29, x29
0x9b034: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b038: mov       x21, x0
0x9b03c: mov       w2, #0
0x9b040: bl        #0xb3820 ; setClipsToBounds:
0x9b044: mov       x0, x21
0x9b048: bl        #0xab994 ; _objc_release
0x9b04c: mov       x0, x20
0x9b050: bl        #0xb11a0 ; menuAnchorButton
0x9b054: mov       x29, x29
0x9b058: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b05c: mov       x21, x0
0x9b060: bl        #0xb0680 ; layer
0x9b064: mov       x29, x29
0x9b068: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b06c: mov       x22, x0
0x9b070: mov       w2, #0
0x9b074: bl        #0xb5200 ; setMasksToBounds:
0x9b078: mov       x0, x22
0x9b07c: bl        #0xab994 ; _objc_release
0x9b080: mov       x0, x21
0x9b084: bl        #0xab994 ; _objc_release
0x9b088: mov       x0, x20
0x9b08c: bl        #0xb11a0 ; menuAnchorButton
0x9b090: mov       x29, x29
0x9b094: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b098: mov       x21, x0
0x9b09c: adrp      x8, #0xf5000
0x9b0a0: ldr       x3, [x8, #0x350] ; ref 'lg_menuButtonTouchDown'
0x9b0a4: mov       x2, x20
0x9b0a8: mov       w4, #1
0x9b0ac: bl        #0xac2c0 ; addTarget:action:forControlEvents:
0x9b0b0: mov       x0, x21
0x9b0b4: bl        #0xab994 ; _objc_release
0x9b0b8: mov       x0, x20
0x9b0bc: bl        #0xb11a0 ; menuAnchorButton
0x9b0c0: mov       x29, x29
0x9b0c4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b0c8: mov       x21, x0
0x9b0cc: adrp      x8, #0xf5000
0x9b0d0: ldr       x3, [x8, #0x358] ; ref 'lg_menuButtonTouchUp'
0x9b0d4: mov       x2, x20
0x9b0d8: mov       w4, #0x1c0
0x9b0dc: bl        #0xac2c0 ; addTarget:action:forControlEvents:
0x9b0e0: mov       x0, x21
0x9b0e4: bl        #0xab994 ; _objc_release
0x9b0e8: mov       x0, x20
0x9b0ec: bl        #0xb11a0 ; menuAnchorButton
0x9b0f0: mov       x29, x29
0x9b0f4: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b0f8: mov       x21, x0
0x9b0fc: adrp      x8, #0xf5000
0x9b100: ldr       x3, [x8, #0x360] ; ref 'lg_menuButtonTouchMoved:forEvent:'
0x9b104: mov       x2, x20
0x9b108: mov       w4, #0xc
0x9b10c: bl        #0xac2c0 ; addTarget:action:forControlEvents:
0x9b110: mov       x0, x21
0x9b114: bl        #0xab994 ; _objc_release
0x9b118: mov       x0, x20
0x9b11c: bl        #0xb11a0 ; menuAnchorButton
0x9b120: mov       x29, x29
0x9b124: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b128: mov       x21, x0
0x9b12c: mov       x0, x20
0x9b130: mov       x2, x21
0x9b134: bl        #0xac280 ; addSubview:
0x9b138: mov       x0, x21
0x9b13c: bl        #0xab994 ; _objc_release
0x9b140: mov       x0, x20
0x9b144: bl        #0xb11a0 ; menuAnchorButton
0x9b148: mov       x29, x29
0x9b14c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b150: mov       x21, x0
0x9b154: mov       x0, x20
0x9b158: mov       x2, x21
0x9b15c: bl        #0xacf60 ; bringSubviewToFront:
0x9b160: mov       x0, x21
0x9b164: bl        #0xab994 ; _objc_release
0x9b168: mov       x0, x20
0x9b16c: bl        #0xb11a0 ; menuAnchorButton
0x9b170: mov       x29, x29
0x9b174: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b178: mov       x20, x0
0x9b17c: mov       x1, x19
0x9b180: bl        #0x95968 ; _LGSetButtonPrimaryMenu
0x9b184: mov       x0, x20
0x9b188: bl        #0xab994 ; _objc_release
0x9b18c: b         #0x9b1a8
0x9b190: bl        #0xb2800 ; removeFromSuperview
0x9b194: mov       x0, x21
0x9b198: bl        #0xab994 ; _objc_release
0x9b19c: mov       x0, x20
0x9b1a0: mov       x2, #0
0x9b1a4: bl        #0xb53a0 ; setMenuAnchorButton:
0x9b1a8: mov       x0, x19
0x9b1ac: ldp       x29, x30, [sp, #0x40]
0x9b1b0: ldp       x20, x19, [sp, #0x30]
0x9b1b4: ldp       x22, x21, [sp, #0x20]
0x9b1b8: ldp       d9, d8, [sp, #0x10]
0x9b1bc: ldp       d11, d10, [sp], #0x50
0x9b1c0: autibsp   
0x9b1c4: eor       x16, x30, x30, lsl #1
0x9b1c8: tbz       x16, #0x3e, #0x9b1d0
0x9b1cc: brk       #0xc471
0x9b1d0: b         #0xab994 ; _objc_release

// methods lg_menuButtonTouchDown entry=0x9b1d4
0x9b1d4: pacibsp   
0x9b1d8: sub       sp, sp, #0x60
0x9b1dc: stp       d9, d8, [sp, #0x30]
0x9b1e0: stp       x20, x19, [sp, #0x40]
0x9b1e4: stp       x29, x30, [sp, #0x50]
0x9b1e8: add       x29, sp, #0x50
0x9b1ec: mov       x19, x0
0x9b1f0: bl        #0xacf00 ; bounds
0x9b1f4: fmov      d9, #0.50000000
0x9b1f8: fmul      d8, d2, d9
0x9b1fc: mov       x0, x19
0x9b200: bl        #0xacf00 ; bounds
0x9b204: fmul      d1, d3, d9
0x9b208: mov       x0, x19
0x9b20c: fmov      d0, d8
0x9b210: bl        #0xaf4a0 ; handleTouchDownAtPoint:
0x9b214: mov       x0, x19
0x9b218: bl        #0xb8780 ; touchCycleId
0x9b21c: mov       x20, x0
0x9b220: mov       x0, #0
0x9b224: mov       w1, #0xef00
0x9b228: movk      w1, #0xd1c, lsl #16
0x9b22c: bl        #0xab5f4 ; _dispatch_time
0x9b230: mov       x8, sp
0x9b234: adrp      x16, #0xdc000
0x9b238: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x9b23c: mov       x17, x8
0x9b240: movk      x17, #0x6ae1, lsl #48
0x9b244: pacda     x16, x17
0x9b248: str       x16, [sp]
0x9b24c: adrp      x9, #0xc5000
0x9b250: ldr       d0, [x9, #0x8f0]
0x9b254: str       d0, [sp, #8]
0x9b258: add       x8, x8, #0x10
0x9b25c: adrp      x9, #0xdd000
0x9b260: add       x9, x9, #0xb0
0x9b264: adrp      x16, #0x9b000
0x9b268: add       x16, x16, #0x29c
0x9b26c: pacia     x16, x8
0x9b270: stp       x16, x9, [sp, #0x10]
0x9b274: stp       x19, x20, [sp, #0x20]
0x9b278: adrp      x1, #0xdc000
0x9b27c: ldr       x1, [x1, #0x940] ; ('sym', '__dispatch_main_q')
0x9b280: mov       x2, sp
0x9b284: bl        #0xab574 ; _dispatch_after
0x9b288: ldp       x29, x30, [sp, #0x50]
0x9b28c: ldp       x20, x19, [sp, #0x40]
0x9b290: ldp       d9, d8, [sp, #0x30]
0x9b294: add       sp, sp, #0x60
0x9b298: retab     

// methods lg_menuButtonTouchUp entry=0x9b2fc
0x9b2fc: b         #0xaf4c0 ; handleTouchEnded

// methods lg_menuButtonTouchMoved:forEvent: entry=0x9b300
0x9b300: pacibsp   
0x9b304: stp       x22, x21, [sp, #-0x30]!
0x9b308: stp       x20, x19, [sp, #0x10]
0x9b30c: stp       x29, x30, [sp, #0x20]
0x9b310: add       x29, sp, #0x20
0x9b314: mov       x19, x0
0x9b318: mov       x0, x3
0x9b31c: bl        #0xac420 ; allTouches
0x9b320: mov       x29, x29
0x9b324: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b328: mov       x21, x0
0x9b32c: bl        #0xac600 ; anyObject
0x9b330: mov       x29, x29
0x9b334: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b338: mov       x20, x0
0x9b33c: mov       x0, x21
0x9b340: bl        #0xab994 ; _objc_release
0x9b344: cbz       x20, #0x9b35c
0x9b348: mov       x0, x20
0x9b34c: mov       x2, x19
0x9b350: bl        #0xb0dc0 ; locationInView:
0x9b354: mov       x0, x19
0x9b358: bl        #0xaf4e0 ; handleTouchMovedToPoint:
0x9b35c: mov       x0, x20
0x9b360: ldp       x29, x30, [sp, #0x20]
0x9b364: ldp       x20, x19, [sp, #0x10]
0x9b368: ldp       x22, x21, [sp], #0x30
0x9b36c: autibsp   
0x9b370: eor       x16, x30, x30, lsl #1
0x9b374: tbz       x16, #0x3e, #0x9b37c
0x9b378: brk       #0xc471
0x9b37c: b         #0xab994 ; _objc_release

// methods presentMenu entry=0x9b380
0x9b380: pacibsp   
0x9b384: stp       x20, x19, [sp, #-0x20]!
0x9b388: stp       x29, x30, [sp, #0x10]
0x9b38c: add       x29, sp, #0x10
0x9b390: mov       x19, x0
0x9b394: bl        #0xb2360 ; primaryMenu
0x9b398: mov       x29, x29
0x9b39c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b3a0: mov       x20, x0
0x9b3a4: bl        #0xab994 ; _objc_release
0x9b3a8: cbz       x20, #0x9b3e4
0x9b3ac: mov       x0, x19
0x9b3b0: bl        #0xb11a0 ; menuAnchorButton
0x9b3b4: mov       x29, x29
0x9b3b8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b3bc: mov       x19, x0
0x9b3c0: bl        #0x959c8 ; _LGPresentButtonPrimaryMenu
0x9b3c4: mov       x0, x19
0x9b3c8: ldp       x29, x30, [sp, #0x10]
0x9b3cc: ldp       x20, x19, [sp], #0x20
0x9b3d0: autibsp   
0x9b3d4: eor       x16, x30, x30, lsl #1
0x9b3d8: tbz       x16, #0x3e, #0x9b3e0
0x9b3dc: brk       #0xc471
0x9b3e0: b         #0xab994 ; _objc_release
0x9b3e4: ldp       x29, x30, [sp, #0x10]
0x9b3e8: ldp       x20, x19, [sp], #0x20
0x9b3ec: retab     

// methods beginTrackingWithTouch:withEvent: entry=0x9b3f0
0x9b3f0: pacibsp   
0x9b3f4: stp       x20, x19, [sp, #-0x20]!
0x9b3f8: stp       x29, x30, [sp, #0x10]
0x9b3fc: add       x29, sp, #0x10
0x9b400: mov       x19, x0
0x9b404: mov       x0, x2
0x9b408: mov       x2, x19
0x9b40c: bl        #0xb0dc0 ; locationInView:
0x9b410: mov       x0, x19
0x9b414: bl        #0xaf4a0 ; handleTouchDownAtPoint:
0x9b418: mov       w0, #1
0x9b41c: ldp       x29, x30, [sp, #0x10]
0x9b420: ldp       x20, x19, [sp], #0x20
0x9b424: retab     

// methods continueTrackingWithTouch:withEvent: entry=0x9b428
0x9b428: pacibsp   
0x9b42c: stp       x20, x19, [sp, #-0x20]!
0x9b430: stp       x29, x30, [sp, #0x10]
0x9b434: add       x29, sp, #0x10
0x9b438: mov       x19, x0
0x9b43c: mov       x0, x2
0x9b440: mov       x2, x19
0x9b444: bl        #0xb0dc0 ; locationInView:
0x9b448: mov       x0, x19
0x9b44c: bl        #0xaf4e0 ; handleTouchMovedToPoint:
0x9b450: mov       w0, #1
0x9b454: ldp       x29, x30, [sp, #0x10]
0x9b458: ldp       x20, x19, [sp], #0x20
0x9b45c: retab     

// methods endTrackingWithTouch:withEvent: entry=0x9b460
0x9b460: pacibsp   
0x9b464: sub       sp, sp, #0x70
0x9b468: stp       d9, d8, [sp, #0x30]
0x9b46c: stp       x22, x21, [sp, #0x40]
0x9b470: stp       x20, x19, [sp, #0x50]
0x9b474: stp       x29, x30, [sp, #0x60]
0x9b478: add       x29, sp, #0x60
0x9b47c: mov       x21, x2
0x9b480: mov       x20, x0
0x9b484: mov       x0, x3
0x9b488: bl        #0xab9a4 ; _objc_retain
0x9b48c: mov       x19, x0
0x9b490: mov       x0, x21
0x9b494: mov       x2, x20
0x9b498: bl        #0xb0dc0 ; locationInView:
0x9b49c: fmov      d8, d0
0x9b4a0: fmov      d9, d1
0x9b4a4: mov       x0, x20
0x9b4a8: bl        #0xb8800 ; touchStartPoint
0x9b4ac: fsub      d8, d8, d0
0x9b4b0: mov       x0, x20
0x9b4b4: bl        #0xb8800 ; touchStartPoint
0x9b4b8: fsub      d0, d9, d1
0x9b4bc: fmul      d0, d0, d0
0x9b4c0: fmadd     d0, d8, d8, d0
0x9b4c4: fsqrt     d8, d0
0x9b4c8: mov       x0, x20
0x9b4cc: bl        #0xaf4c0 ; handleTouchEnded
0x9b4d0: adrp      x8, #0xc7000
0x9b4d4: ldr       d0, [x8, #0x8d0] ; ('sym', '___objc_personality_v0')
0x9b4d8: fcmp      d8, d0
0x9b4dc: b.pl      #0x9b54c
0x9b4e0: mov       x0, #0
0x9b4e4: mov       w1, #0x8700
0x9b4e8: movk      w1, #0x393, lsl #16
0x9b4ec: bl        #0xab5f4 ; _dispatch_time
0x9b4f0: add       x8, sp, #8
0x9b4f4: adrp      x16, #0xdc000
0x9b4f8: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x9b4fc: mov       x17, x8
0x9b500: movk      x17, #0x6ae1, lsl #48
0x9b504: pacda     x16, x17
0x9b508: str       x16, [sp, #8]
0x9b50c: adrp      x9, #0xc5000
0x9b510: ldr       d0, [x9, #0x8f0]
0x9b514: str       d0, [sp, #0x10]
0x9b518: add       x8, x8, #0x10
0x9b51c: adrp      x16, #0x9b000
0x9b520: add       x16, x16, #0x578
0x9b524: pacia     x16, x8
0x9b528: adrp      x8, #0xdc000
0x9b52c: add       x8, x8, #0xb00
0x9b530: stp       x16, x8, [sp, #0x18]
0x9b534: str       x20, [sp, #0x28]
0x9b538: adrp      x1, #0xdc000
0x9b53c: ldr       x1, [x1, #0x940] ; ('sym', '__dispatch_main_q')
0x9b540: add       x2, sp, #8
0x9b544: bl        #0xab574 ; _dispatch_after
0x9b548: b         #0x9b558
0x9b54c: mov       x0, x20
0x9b550: mov       x2, x19
0x9b554: bl        #0xad120 ; cancelTrackingWithEvent:
0x9b558: mov       x0, x19
0x9b55c: bl        #0xab994 ; _objc_release
0x9b560: ldp       x29, x30, [sp, #0x60]
0x9b564: ldp       x20, x19, [sp, #0x50]
0x9b568: ldp       x22, x21, [sp, #0x40]
0x9b56c: ldp       d9, d8, [sp, #0x30]
0x9b570: add       sp, sp, #0x70
0x9b574: retab     

// methods cancelTrackingWithEvent: entry=0x9b640
0x9b640: b         #0xaf480 ; handleTouchCancelled

// methods pointInside:withEvent: entry=0x9b644
0x9b644: pacibsp   
0x9b648: sub       sp, sp, #0x40
0x9b64c: stp       d9, d8, [sp, #0x10]
0x9b650: stp       x20, x19, [sp, #0x20]
0x9b654: stp       x29, x30, [sp, #0x30]
0x9b658: add       x29, sp, #0x30
0x9b65c: fmov      d8, d1
0x9b660: fmov      d9, d0
0x9b664: mov       x20, x0
0x9b668: mov       x0, x2
0x9b66c: bl        #0xab9a4 ; _objc_retain
0x9b670: mov       x19, x0
0x9b674: mov       x0, x20
0x9b678: bl        #0xb03c0 ; isPressed
0x9b67c: cbz       w0, #0x9b6a8
0x9b680: mov       x0, x20
0x9b684: bl        #0xacf00 ; bounds
0x9b688: adrp      x8, #0xc7000
0x9b68c: ldr       d4, [x8, #0x8d8] ; ('sym', '___objc_personality_v0')
0x9b690: fmov      d5, d4
0x9b694: bl        #0xab194 ; _CGRectInset
0x9b698: fmov      d4, d9
0x9b69c: fmov      d5, d8
0x9b6a0: bl        #0xab0e4 ; _CGRectContainsPoint
0x9b6a4: b         #0x9b6d0
0x9b6a8: adrp      x8, #0xf9000
0x9b6ac: ldr       x8, [x8, #0x258] ; class LGButtonView
0x9b6b0: stp       x20, x8, [sp]
0x9b6b4: adrp      x8, #0xf5000
0x9b6b8: ldr       x1, [x8, #0xf8] ; ref 'pointInside:withEvent:'
0x9b6bc: mov       x0, sp
0x9b6c0: fmov      d0, d9
0x9b6c4: fmov      d1, d8
0x9b6c8: mov       x2, x19
0x9b6cc: bl        #0xab944 ; _objc_msgSendSuper2
0x9b6d0: mov       x20, x0
0x9b6d4: mov       x0, x19
0x9b6d8: bl        #0xab994 ; _objc_release
0x9b6dc: mov       x0, x20
0x9b6e0: ldp       x29, x30, [sp, #0x30]
0x9b6e4: ldp       x20, x19, [sp, #0x20]
0x9b6e8: ldp       d9, d8, [sp, #0x10]
0x9b6ec: add       sp, sp, #0x40
0x9b6f0: retab     

// methods handleTouchDownAtPoint: entry=0x9b6f4
0x9b6f4: pacibsp   
0x9b6f8: sub       sp, sp, #0xe0
0x9b6fc: stp       d11, d10, [sp, #0x80]
0x9b700: stp       d9, d8, [sp, #0x90]
0x9b704: stp       x24, x23, [sp, #0xa0]
0x9b708: stp       x22, x21, [sp, #0xb0]
0x9b70c: stp       x20, x19, [sp, #0xc0]
0x9b710: stp       x29, x30, [sp, #0xd0]
0x9b714: add       x29, sp, #0xd0
0x9b718: fmov      d8, d1
0x9b71c: fmov      d9, d0
0x9b720: mov       x19, x0
0x9b724: adrp      x8, #0xf8000
0x9b728: ldr       x20, [x8, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0x9b72c: bl        #0xb03c0 ; isPressed
0x9b730: mov       x21, x0
0x9b734: mov       x0, x19
0x9b738: bl        #0xb8780 ; touchCycleId
0x9b73c: mov       x22, x0
0x9b740: fmov      d0, d9
0x9b744: fmov      d1, d8
0x9b748: bl        #0xab364 ; _NSStringFromCGPoint
0x9b74c: mov       x29, x29
0x9b750: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b754: mov       x23, x0
0x9b758: stp       x22, x0, [sp, #8]
0x9b75c: str       x21, [sp]
0x9b760: adrp      x2, #0xe5000
0x9b764: add       x2, x2, #0xc28 ; CFSTR 'pressed=%d cycle=%llu point=%@'
0x9b768: mov       x0, x20
0x9b76c: bl        #0xb7ea0 ; stringWithFormat:
0x9b770: mov       x29, x29
0x9b774: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b778: mov       x20, x0
0x9b77c: adrp      x1, #0xe5000
0x9b780: add       x1, x1, #0xc08 ; CFSTR 'button-down'
0x9b784: mov       x0, x19
0x9b788: mov       x2, x20
0x9b78c: bl        #0x91b2c
0x9b790: mov       x0, x20
0x9b794: bl        #0xab994 ; _objc_release
0x9b798: mov       x0, x23
0x9b79c: bl        #0xab994 ; _objc_release
0x9b7a0: mov       x0, x19
0x9b7a4: bl        #0xb03c0 ; isPressed
0x9b7a8: tbnz      w0, #0, #0x9ba10
0x9b7ac: mov       x0, x19
0x9b7b0: mov       w2, #1
0x9b7b4: bl        #0xb4c20 ; setIsPressed:
0x9b7b8: mov       x0, x19
0x9b7bc: mov       w2, #0
0x9b7c0: bl        #0xb6980 ; setStretchActive:
0x9b7c4: mov       x0, x19
0x9b7c8: fmov      d0, d9
0x9b7cc: fmov      d1, d8
0x9b7d0: bl        #0xb6f40 ; setTouchStartPoint:
0x9b7d4: bl        #0xaac94 ; _CACurrentMediaTime
0x9b7d8: mov       x0, x19
0x9b7dc: bl        #0xb6ee0 ; setTouchDownTime:
0x9b7e0: mov       x0, x19
0x9b7e4: bl        #0xb8780 ; touchCycleId
0x9b7e8: add       x2, x0, #1
0x9b7ec: mov       x0, x19
0x9b7f0: bl        #0xb6ec0 ; setTouchCycleId:
0x9b7f4: mov       x0, x19
0x9b7f8: bl        #0xb8a20 ; unclipHierarchy
0x9b7fc: mov       x0, x19
0x9b800: bl        #0xb1460 ; navigationController
0x9b804: mov       x29, x29
0x9b808: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b80c: cbz       x0, #0x9b88c
0x9b810: mov       x20, x0
0x9b814: mov       x0, x19
0x9b818: bl        #0xb1460 ; navigationController
0x9b81c: mov       x29, x29
0x9b820: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b824: mov       x21, x0
0x9b828: bl        #0xaff00 ; interactivePopGestureRecognizer
0x9b82c: mov       x29, x29
0x9b830: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b834: mov       x22, x0
0x9b838: bl        #0xab994 ; _objc_release
0x9b83c: mov       x0, x21
0x9b840: bl        #0xab994 ; _objc_release
0x9b844: mov       x0, x20
0x9b848: bl        #0xab994 ; _objc_release
0x9b84c: cbz       x22, #0x9b88c
0x9b850: mov       x0, x19
0x9b854: bl        #0xb1460 ; navigationController
0x9b858: mov       x29, x29
0x9b85c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b860: mov       x20, x0
0x9b864: bl        #0xaff00 ; interactivePopGestureRecognizer
0x9b868: mov       x29, x29
0x9b86c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b870: mov       x21, x0
0x9b874: mov       w2, #0
0x9b878: bl        #0xb4240 ; setEnabled:
0x9b87c: mov       x0, x21
0x9b880: bl        #0xab994 ; _objc_release
0x9b884: mov       x0, x20
0x9b888: bl        #0xab994 ; _objc_release
0x9b88c: adrp      x8, #0xf9000
0x9b890: ldr       x0, [x8, #0xc0] ; ('sym', '_OBJC_CLASS_$_UIImpactFeedbackGenerator')
0x9b894: bl        #0xab834 ; _objc_alloc
0x9b898: mov       w2, #3
0x9b89c: bl        #0xafce0 ; initWithStyle:
0x9b8a0: mov       x20, x0
0x9b8a4: bl        #0xb2120 ; prepare
0x9b8a8: mov       x0, x20
0x9b8ac: bl        #0xaf960 ; impactOccurred
0x9b8b0: mov       x0, x20
0x9b8b4: bl        #0xab994 ; _objc_release
0x9b8b8: mov       x0, x19
0x9b8bc: bl        #0xacf00 ; bounds
0x9b8c0: fmov      d10, d2
0x9b8c4: mov       x0, x19
0x9b8c8: bl        #0xacf00 ; bounds
0x9b8cc: fcmp      d10, d3
0x9b8d0: fcsel     d0, d3, d10, mi
0x9b8d4: adrp      x8, #0xc7000
0x9b8d8: ldr       d1, [x8, #0x8c0]
0x9b8dc: fmul      d10, d0, d1
0x9b8e0: mov       x0, x19
0x9b8e4: bl        #0xafd80 ; innerGlowView
0x9b8e8: mov       x29, x29
0x9b8ec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b8f0: mov       x20, x0
0x9b8f4: fmov      d0, d10
0x9b8f8: bl        #0xb3fe0 ; setDiameter:
0x9b8fc: mov       x0, x20
0x9b900: bl        #0xab994 ; _objc_release
0x9b904: movi      d2, #0000000000000000
0x9b908: movi      d3, #0000000000000000
0x9b90c: mov       x0, x19
0x9b910: fmov      d0, d9
0x9b914: fmov      d1, d8
0x9b918: bl        #0xb8c20 ; updateGlowPositionWithTouchPoint:shiftX:shiftY:
0x9b91c: mov       x0, x19
0x9b920: bl        #0xafd80 ; innerGlowView
0x9b924: mov       x29, x29
0x9b928: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b92c: mov       x20, x0
0x9b930: adrp      x8, #0xdc000
0x9b934: ldr       x8, [x8, #0x900] ; ('sym', '_CGAffineTransformIdentity')
0x9b938: ldp       q0, q1, [x8]
0x9b93c: stp       q0, q1, [sp, #0x50]
0x9b940: ldr       q0, [x8, #0x20]
0x9b944: str       q0, [sp, #0x70]
0x9b948: add       x2, sp, #0x50
0x9b94c: bl        #0xb7020 ; setTransform:
0x9b950: mov       x0, x20
0x9b954: bl        #0xab994 ; _objc_release
0x9b958: mov       x0, x19
0x9b95c: bl        #0xafd80 ; innerGlowView
0x9b960: mov       x29, x29
0x9b964: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b968: mov       x20, x0
0x9b96c: mov       x0, x19
0x9b970: bl        #0xafd80 ; innerGlowView
0x9b974: mov       x29, x29
0x9b978: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9b97c: mov       x21, x0
0x9b980: bl        #0xaf340 ; glowPoint
0x9b984: mov       x0, x20
0x9b988: bl        #0xb76a0 ; showAtPoint:
0x9b98c: mov       x0, x21
0x9b990: bl        #0xab994 ; _objc_release
0x9b994: mov       x0, x20
0x9b998: bl        #0xab994 ; _objc_release
0x9b99c: mov       x0, x19
0x9b9a0: bl        #0xb8780 ; touchCycleId
0x9b9a4: mov       x20, x0
0x9b9a8: mov       x0, #0
0x9b9ac: mov       w1, #0xf080
0x9b9b0: movk      w1, #0x2fa, lsl #16
0x9b9b4: bl        #0xab5f4 ; _dispatch_time
0x9b9b8: add       x8, sp, #0x20
0x9b9bc: adrp      x16, #0xdc000
0x9b9c0: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x9b9c4: mov       x17, x8
0x9b9c8: movk      x17, #0x6ae1, lsl #48
0x9b9cc: pacda     x16, x17
0x9b9d0: str       x16, [sp, #0x20]
0x9b9d4: adrp      x9, #0xc5000
0x9b9d8: ldr       d0, [x9, #0x8f0]
0x9b9dc: str       d0, [sp, #0x28]
0x9b9e0: add       x8, x8, #0x10
0x9b9e4: adrp      x9, #0xdd000
0x9b9e8: add       x9, x9, #0xb0
0x9b9ec: adrp      x16, #0x9b000
0x9b9f0: add       x16, x16, #0xa30
0x9b9f4: pacia     x16, x8
0x9b9f8: stp       x16, x9, [sp, #0x30]
0x9b9fc: stp       x19, x20, [sp, #0x40]
0x9ba00: adrp      x1, #0xdc000
0x9ba04: ldr       x1, [x1, #0x940] ; ('sym', '__dispatch_main_q')
0x9ba08: add       x2, sp, #0x20
0x9ba0c: bl        #0xab574 ; _dispatch_after
0x9ba10: ldp       x29, x30, [sp, #0xd0]
0x9ba14: ldp       x20, x19, [sp, #0xc0]
0x9ba18: ldp       x22, x21, [sp, #0xb0]
0x9ba1c: ldp       x24, x23, [sp, #0xa0]
0x9ba20: ldp       d9, d8, [sp, #0x90]
0x9ba24: ldp       d11, d10, [sp, #0x80]
0x9ba28: add       sp, sp, #0xe0
0x9ba2c: retab     

// methods handleTouchMovedToPoint: entry=0x9baa8
0x9baa8: pacibsp   
0x9baac: sub       sp, sp, #0x130
0x9bab0: stp       d13, d12, [sp, #0xd0]
0x9bab4: stp       d11, d10, [sp, #0xe0]
0x9bab8: stp       d9, d8, [sp, #0xf0]
0x9babc: stp       x22, x21, [sp, #0x100]
0x9bac0: stp       x20, x19, [sp, #0x110]
0x9bac4: stp       x29, x30, [sp, #0x120]
0x9bac8: add       x29, sp, #0x120
0x9bacc: fmov      d8, d1
0x9bad0: fmov      d9, d0
0x9bad4: mov       x19, x0
0x9bad8: bl        #0xb03c0 ; isPressed
0x9badc: tbnz      w0, #0, #0x9baf0
0x9bae0: mov       x0, x19
0x9bae4: fmov      d0, d9
0x9bae8: fmov      d1, d8
0x9baec: bl        #0xaf4a0 ; handleTouchDownAtPoint:
0x9baf0: mov       x0, x19
0x9baf4: bl        #0xb8a20 ; unclipHierarchy
0x9baf8: mov       x0, x19
0x9bafc: bl        #0xb8800 ; touchStartPoint
0x9bb00: fsub      d10, d9, d0
0x9bb04: mov       x0, x19
0x9bb08: bl        #0xb8800 ; touchStartPoint
0x9bb0c: fsub      d11, d8, d1
0x9bb10: fmul      d0, d11, d11
0x9bb14: fmadd     d0, d10, d10, d0
0x9bb18: fsqrt     d13, d0
0x9bb1c: mov       x0, x19
0x9bb20: bl        #0xb7d00 ; stretchActive
0x9bb24: mov       x20, x0
0x9bb28: tbnz      w0, #0, #0x9bb80
0x9bb2c: movi      d2, #0000000000000000
0x9bb30: movi      d3, #0000000000000000
0x9bb34: mov       x0, x19
0x9bb38: fmov      d0, d9
0x9bb3c: fmov      d1, d8
0x9bb40: bl        #0xb8c20 ; updateGlowPositionWithTouchPoint:shiftX:shiftY:
0x9bb44: fmov      d0, #2.00000000
0x9bb48: fcmp      d13, d0
0x9bb4c: b.pl      #0x9bb74
0x9bb50: bl        #0xaac94 ; _CACurrentMediaTime
0x9bb54: fmov      d12, d0
0x9bb58: mov       x0, x19
0x9bb5c: bl        #0xb87a0 ; touchDownTime
0x9bb60: fsub      d0, d12, d0
0x9bb64: adrp      x8, #0xc5000
0x9bb68: ldr       d1, [x8, #0xb78]
0x9bb6c: fcmp      d0, d1
0x9bb70: b.mi      #0x9bd48
0x9bb74: mov       x0, x19
0x9bb78: mov       w2, #1
0x9bb7c: bl        #0xb6980 ; setStretchActive:
0x9bb80: mov       x0, x19
0x9bb84: bl        #0xacf00 ; bounds
0x9bb88: sub       x8, x29, #0x80
0x9bb8c: fmov      d0, d10
0x9bb90: fmov      d1, d11
0x9bb94: bl        #0x90bcc ; _LGButtonDragTransform
0x9bb98: ldp       d10, d11, [x29, #-0x60]
0x9bb9c: tbz       w20, #0, #0x9bbc8
0x9bba0: ldp       q0, q1, [x29, #-0x80]
0x9bba4: stp       q0, q1, [sp]
0x9bba8: ldur      q0, [x29, #-0x60]
0x9bbac: str       q0, [sp, #0x20]
0x9bbb0: mov       x2, sp
0x9bbb4: mov       x0, x19
0x9bbb8: fmov      d0, d10
0x9bbbc: fmov      d1, d11
0x9bbc0: bl        #0xb8e20 ; updateShapeWithTransform:shiftX:shiftY:
0x9bbc4: b         #0x9bc58
0x9bbc8: adrp      x8, #0xf8000
0x9bbcc: ldr       x0, [x8, #0xd80] ; ('sym', '_OBJC_CLASS_$_UIView')
0x9bbd0: add       x8, sp, #0x38
0x9bbd4: adrp      x16, #0xdc000
0x9bbd8: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x9bbdc: mov       x17, x8
0x9bbe0: movk      x17, #0x6ae1, lsl #48
0x9bbe4: pacda     x16, x17
0x9bbe8: str       x16, [sp, #0x38]
0x9bbec: adrp      x9, #0xc5000
0x9bbf0: ldr       d0, [x9, #0x8f0]
0x9bbf4: str       d0, [sp, #0x40]
0x9bbf8: add       x8, x8, #0x10
0x9bbfc: adrp      x16, #0x9b000
0x9bc00: add       x16, x16, #0xd68
0x9bc04: pacia     x16, x8
0x9bc08: ldp       q0, q1, [x29, #-0x80]
0x9bc0c: stp       q0, q1, [sp, #0x60]
0x9bc10: adrp      x8, #0xde000
0x9bc14: add       x8, x8, #0x318
0x9bc18: stp       x16, x8, [sp, #0x48]
0x9bc1c: str       x19, [sp, #0x58]
0x9bc20: ldur      q0, [x29, #-0x60]
0x9bc24: stur      q0, [sp, #0x80]
0x9bc28: stp       d10, d11, [sp, #0x90]
0x9bc2c: adrp      x8, #0xc5000
0x9bc30: ldr       d0, [x8, #0x9f0]
0x9bc34: adrp      x8, #0xc5000
0x9bc38: ldr       d2, [x8, #0x9c8]
0x9bc3c: adrp      x8, #0xc7000
0x9bc40: ldr       d3, [x8, #0x790]
0x9bc44: movi      d1, #0000000000000000
0x9bc48: add       x3, sp, #0x38
0x9bc4c: mov       w2, #6
0x9bc50: mov       x4, #0
0x9bc54: bl        #0xac520 ; animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:
0x9bc58: mov       x0, x19
0x9bc5c: fmov      d0, d9
0x9bc60: fmov      d1, d8
0x9bc64: fmov      d2, d10
0x9bc68: fmov      d3, d11
0x9bc6c: bl        #0xb8c20 ; updateGlowPositionWithTouchPoint:shiftX:shiftY:
0x9bc70: adrp      x8, #0xc7000
0x9bc74: ldr       d0, [x8, #0x8e0]
0x9bc78: fmul      d0, d13, d0
0x9bc7c: adrp      x8, #0xc5000
0x9bc80: ldr       d1, [x8, #0xa30]
0x9bc84: fminnm    d0, d0, d1
0x9bc88: fmov      d1, #1.00000000
0x9bc8c: fadd      d9, d0, d1
0x9bc90: mov       x0, x19
0x9bc94: bl        #0xacf00 ; bounds
0x9bc98: fmov      d8, d2
0x9bc9c: mov       x0, x19
0x9bca0: bl        #0xacf00 ; bounds
0x9bca4: fcmp      d8, d3
0x9bca8: fcsel     d0, d3, d8, mi
0x9bcac: adrp      x8, #0xc7000
0x9bcb0: ldr       d1, [x8, #0x8c0]
0x9bcb4: fmul      d0, d0, d1
0x9bcb8: fmul      d8, d9, d0
0x9bcbc: mov       x0, x19
0x9bcc0: bl        #0xafd80 ; innerGlowView
0x9bcc4: mov       x29, x29
0x9bcc8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9bccc: mov       x20, x0
0x9bcd0: fmov      d0, d8
0x9bcd4: bl        #0xb3fe0 ; setDiameter:
0x9bcd8: mov       x0, x20
0x9bcdc: bl        #0xab994 ; _objc_release
0x9bce0: mov       x0, x19
0x9bce4: bl        #0xafd80 ; innerGlowView
0x9bce8: mov       x29, x29
0x9bcec: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9bcf0: mov       x20, x0
0x9bcf4: mov       x0, x19
0x9bcf8: bl        #0xafd80 ; innerGlowView
0x9bcfc: mov       x29, x29
0x9bd00: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9bd04: mov       x21, x0
0x9bd08: bl        #0xaf340 ; glowPoint
0x9bd0c: mov       x0, x20
0x9bd10: bl        #0xb1340 ; moveToPoint:
0x9bd14: mov       x0, x21
0x9bd18: bl        #0xab994 ; _objc_release
0x9bd1c: mov       x0, x20
0x9bd20: bl        #0xab994 ; _objc_release
0x9bd24: mov       x0, x19
0x9bd28: bl        #0xafd80 ; innerGlowView
0x9bd2c: mov       x29, x29
0x9bd30: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9bd34: mov       x19, x0
0x9bd38: fmov      d0, #1.00000000
0x9bd3c: bl        #0xb32e0 ; setAlpha:
0x9bd40: mov       x0, x19
0x9bd44: bl        #0xab994 ; _objc_release
0x9bd48: ldp       x29, x30, [sp, #0x120]
0x9bd4c: ldp       x20, x19, [sp, #0x110]
0x9bd50: ldp       x22, x21, [sp, #0x100]
0x9bd54: ldp       d9, d8, [sp, #0xf0]
0x9bd58: ldp       d11, d10, [sp, #0xe0]
0x9bd5c: ldp       d13, d12, [sp, #0xd0]
0x9bd60: add       sp, sp, #0x130
0x9bd64: retab     

// methods handleTouchEnded entry=0x9bdac
0x9bdac: pacibsp   
0x9bdb0: sub       sp, sp, #0x90
0x9bdb4: stp       d9, d8, [sp, #0x50]
0x9bdb8: stp       x22, x21, [sp, #0x60]
0x9bdbc: stp       x20, x19, [sp, #0x70]
0x9bdc0: stp       x29, x30, [sp, #0x80]
0x9bdc4: add       x29, sp, #0x80
0x9bdc8: mov       x19, x0
0x9bdcc: adrp      x8, #0xf8000
0x9bdd0: ldr       x20, [x8, #0xd38] ; ('sym', '_OBJC_CLASS_$_NSString')
0x9bdd4: bl        #0xb03c0 ; isPressed
0x9bdd8: mov       x21, x0
0x9bddc: mov       x0, x19
0x9bde0: bl        #0xb7d00 ; stretchActive
0x9bde4: mov       x22, x0
0x9bde8: mov       x0, x19
0x9bdec: bl        #0xb8780 ; touchCycleId
0x9bdf0: stp       x22, x0, [sp, #8]
0x9bdf4: str       x21, [sp]
0x9bdf8: adrp      x2, #0xe5000
0x9bdfc: add       x2, x2, #0xc68 ; CFSTR 'pressed=%d stretch=%d cycle=%llu'
0x9be00: mov       x0, x20
0x9be04: bl        #0xb7ea0 ; stringWithFormat:
0x9be08: mov       x29, x29
0x9be0c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9be10: mov       x20, x0
0x9be14: adrp      x1, #0xe5000
0x9be18: add       x1, x1, #0xc48 ; CFSTR 'button-end'
0x9be1c: mov       x0, x19
0x9be20: mov       x2, x20
0x9be24: bl        #0x91b2c
0x9be28: mov       x0, x20
0x9be2c: bl        #0xab994 ; _objc_release
0x9be30: mov       x0, x19
0x9be34: bl        #0xb03c0 ; isPressed
0x9be38: cbz       w0, #0x9bfd8
0x9be3c: mov       x0, x19
0x9be40: mov       w2, #0
0x9be44: bl        #0xb4c20 ; setIsPressed:
0x9be48: mov       x0, x19
0x9be4c: bl        #0xafd80 ; innerGlowView
0x9be50: mov       x29, x29
0x9be54: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9be58: mov       x20, x0
0x9be5c: bl        #0xaf700 ; hideGlow
0x9be60: mov       x0, x20
0x9be64: bl        #0xab994 ; _objc_release
0x9be68: mov       x0, x19
0x9be6c: bl        #0xb1460 ; navigationController
0x9be70: mov       x29, x29
0x9be74: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9be78: cbz       x0, #0x9bef8
0x9be7c: mov       x20, x0
0x9be80: mov       x0, x19
0x9be84: bl        #0xb1460 ; navigationController
0x9be88: mov       x29, x29
0x9be8c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9be90: mov       x21, x0
0x9be94: bl        #0xaff00 ; interactivePopGestureRecognizer
0x9be98: mov       x29, x29
0x9be9c: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9bea0: mov       x22, x0
0x9bea4: bl        #0xab994 ; _objc_release
0x9bea8: mov       x0, x21
0x9beac: bl        #0xab994 ; _objc_release
0x9beb0: mov       x0, x20
0x9beb4: bl        #0xab994 ; _objc_release
0x9beb8: cbz       x22, #0x9bef8
0x9bebc: mov       x0, x19
0x9bec0: bl        #0xb1460 ; navigationController
0x9bec4: mov       x29, x29
0x9bec8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9becc: mov       x20, x0
0x9bed0: bl        #0xaff00 ; interactivePopGestureRecognizer
0x9bed4: mov       x29, x29
0x9bed8: bl        #0xab9d4 ; _objc_retainAutoreleasedReturnValue
0x9bedc: mov       x21, x0
0x9bee0: mov       w2, #1
0x9bee4: bl        #0xb4240 ; setEnabled:
0x9bee8: mov       x0, x21
0x9beec: bl        #0xab994 ; _objc_release
0x9bef0: mov       x0, x20
0x9bef4: bl        #0xab994 ; _objc_release
0x9bef8: bl        #0xaac94 ; _CACurrentMediaTime
0x9befc: fmov      d8, d0
0x9bf00: mov       x0, x19
0x9bf04: bl        #0xb87a0 ; touchDownTime
0x9bf08: fsub      d0, d8, d0
0x9bf0c: adrp      x8, #0xc5000
0x9bf10: ldr       d1, [x8, #0x9c0]
0x9bf14: fsub      d2, d1, d0
0x9bf18: fcmp      d0, d1
0x9bf1c: movi      d0, #0000000000000000
0x9bf20: fcsel     d8, d2, d0, mi
0x9bf24: mov       x0, x19
0x9bf28: bl        #0xb8780 ; touchCycleId
0x9bf2c: add       x8, sp, #0x18
0x9bf30: adrp      x16, #0xdc000
0x9bf34: ldr       x16, [x16, #0x930] ; ('sym', '__NSConcreteStackBlock')
0x9bf38: mov       x17, x8
0x9bf3c: movk      x17, #0x6ae1, lsl #48
0x9bf40: pacda     x16, x17
0x9bf44: str       x16, [sp, #0x18]
0x9bf48: adrp      x9, #0xc5000
0x9bf4c: ldr       d0, [x9, #0x8f0]
0x9bf50: str       d0, [sp, #0x20]
0x9bf54: add       x8, x8, #0x10 ; ' refreshing %lu live filters'
0x9bf58: adrp      x16, #0x9b000
0x9bf5c: add       x16, x16, #0xff0
0x9bf60: pacia     x16, x8
0x9bf64: adrp      x8, #0xdd000
0x9bf68: add       x8, x8, #0xd18
0x9bf6c: stp       x16, x8, [sp, #0x28]
0x9bf70: stp       x19, x0, [sp, #0x38]
0x9bf74: str       d8, [sp, #0x48]
0x9bf78: add       x0, sp, #0x18
0x9bf7c: bl        #0xab9e4 ; _objc_retainBlock
0x9bf80: mov       x19, x0
0x9bf84: adrp      x8, #0xc5000
0x9bf88: ldr       d0, [x8, #0x968]
0x9bf8c: fcmp      d8, d0
0x9bf90: b.le      #0x9bfc0
0x9bf94: adrp      x8, #0xc5000
0x9bf98: ldr       d0, [x8, #0x9a8] ; ('sym', '___objc_personality_v0')
0x9bf9c: fmul      d0, d8, d0
0x9bfa0: fcvtzs    x1, d0
0x9bfa4: mov       x0, #0
0x9bfa8: bl        #0xab5f4 ; _dispatch_time
0x9bfac: adrp      x1, #0xdc000
0x9bfb0: ldr       x1, [x1, #0x940] ; ('sym', '__dispatch_main_q')
0x9bfb4: mov       x2, x19
0x9bfb8: bl        #0xab574 ; _dispatch_after
0x9bfbc: b         #0x9bfd0
0x9bfc0: mov       x8, x19
0x9bfc4: ldr       x9, [x8, #0x10]!
0x9bfc8: mov       x0, x19
0x9bfcc: blraa     x9, x8
0x9bfd0: mov       x0, x19
0x9bfd4: bl        #0xab994 ; _objc_release
0x9bfd8: ldp       x29, x30, [sp, #0x80]
0x9bfdc: ldp       x20, x19, [sp, #0x70]
0x9bfe0: ldp       x22, x21, [sp, #0x60]
0x9bfe4: ldp       d9, d8, [sp, #0x50]
0x9bfe8: add       sp, sp, #0x90
0x9bfec: retab     

// methods handleTouchCancelled entry=0x9c2b0
0x9c2b0: b         #0xaf4c0 ; handleTouchEnded

// methods backgroundContainer entry=0x9c2b4
0x9c2b4: adrp      x8, #0xf9000
0x9c2b8: ldrsw     x8, [x8, #0x9d4]
0x9c2bc: ldr       x0, [x0, x8]
0x9c2c0: ret       

// methods setBackgroundContainer: entry=0x9c2c4
0x9c2c4: mov       x1, x2
0x9c2c8: adrp      x8, #0xf9000
0x9c2cc: ldrsw     x8, [x8, #0x9d4]
0x9c2d0: add       x0, x0, x8
0x9c2d4: b         #0xaba14 ; _objc_storeStrong

// methods shadowPlate entry=0x9c2d8
0x9c2d8: adrp      x8, #0xf9000
0x9c2dc: ldrsw     x8, [x8, #0x9d8]
0x9c2e0: ldr       x0, [x0, x8]
0x9c2e4: ret       

// methods setShadowPlate: entry=0x9c2e8
0x9c2e8: mov       x1, x2
0x9c2ec: adrp      x8, #0xf9000
0x9c2f0: ldrsw     x8, [x8, #0x9d8]
0x9c2f4: add       x0, x0, x8
0x9c2f8: b         #0xaba14 ; _objc_storeStrong

// methods lgView entry=0x9c2fc
0x9c2fc: adrp      x8, #0xf9000
0x9c300: ldrsw     x8, [x8, #0x9dc]
0x9c304: ldr       x0, [x0, x8]
0x9c308: ret       

// methods setLgView: entry=0x9c30c
0x9c30c: mov       x1, x2
0x9c310: adrp      x8, #0xf9000
0x9c314: ldrsw     x8, [x8, #0x9dc]
0x9c318: add       x0, x0, x8
0x9c31c: b         #0xaba14 ; _objc_storeStrong

// methods darkTintView entry=0x9c320
0x9c320: adrp      x8, #0xf9000
0x9c324: ldrsw     x8, [x8, #0x9e0] ; ref '__TEXT'
0x9c328: ldr       x0, [x0, x8]
0x9c32c: ret       

// methods setDarkTintView: entry=0x9c330
0x9c330: mov       x1, x2
0x9c334: adrp      x8, #0xf9000
0x9c338: ldrsw     x8, [x8, #0x9e0] ; ref '__TEXT'
0x9c33c: add       x0, x0, x8
0x9c340: b         #0xaba14 ; _objc_storeStrong

// methods innerGlowView entry=0x9c344
0x9c344: adrp      x8, #0xf9000
0x9c348: ldrsw     x8, [x8, #0x9e4]
0x9c34c: ldr       x0, [x0, x8]
0x9c350: ret       

// methods setInnerGlowView: entry=0x9c354
0x9c354: mov       x1, x2
0x9c358: adrp      x8, #0xf9000
0x9c35c: ldrsw     x8, [x8, #0x9e4]
0x9c360: add       x0, x0, x8
0x9c364: b         #0xaba14 ; _objc_storeStrong

// methods glyphImageView entry=0x9c368
0x9c368: adrp      x8, #0xf9000
0x9c36c: ldrsw     x8, [x8, #0x9e8]
0x9c370: ldr       x0, [x0, x8]
0x9c374: ret       

// methods setGlyphImageView: entry=0x9c378
0x9c378: mov       x1, x2
0x9c37c: adrp      x8, #0xf9000
0x9c380: ldrsw     x8, [x8, #0x9e8]
0x9c384: add       x0, x0, x8
0x9c388: b         #0xaba14 ; _objc_storeStrong

// methods titleLabel entry=0x9c38c
0x9c38c: adrp      x8, #0xf9000
0x9c390: ldrsw     x8, [x8, #0x9ec]
0x9c394: ldr       x0, [x0, x8]
0x9c398: ret       

// methods setTitleLabel: entry=0x9c39c
0x9c39c: mov       x1, x2
0x9c3a0: adrp      x8, #0xf9000
0x9c3a4: ldrsw     x8, [x8, #0x9ec]
0x9c3a8: add       x0, x0, x8
0x9c3ac: b         #0xaba14 ; _objc_storeStrong

// methods isPressed entry=0x9c3b0
0x9c3b0: adrp      x8, #0xf9000
0x9c3b4: ldrsw     x8, [x8, #0x9f0]
0x9c3b8: ldrb      w0, [x0, x8]
0x9c3bc: ret       

// methods setIsPressed: entry=0x9c3c0
0x9c3c0: adrp      x8, #0xf9000
0x9c3c4: ldrsw     x8, [x8, #0x9f0]
0x9c3c8: strb      w2, [x0, x8]
0x9c3cc: ret       

// methods touchStartPoint entry=0x9c3d0
0x9c3d0: adrp      x8, #0xf9000
0x9c3d4: ldrsw     x8, [x8, #0x9f4] ; ref '__TEXT'
0x9c3d8: add       x8, x0, x8
0x9c3dc: ldp       d0, d1, [x8]
0x9c3e0: ret       

// methods setTouchStartPoint: entry=0x9c3e4
0x9c3e4: adrp      x8, #0xf9000
0x9c3e8: ldrsw     x8, [x8, #0x9f4] ; ref '__TEXT'
0x9c3ec: add       x8, x0, x8
0x9c3f0: stp       d0, d1, [x8]
0x9c3f4: ret       

// methods actionHandler entry=0x9c3f8
0x9c3f8: adrp      x8, #0xf9000
0x9c3fc: ldrsw     x8, [x8, #0x9f8]
0x9c400: ldr       x0, [x0, x8]
0x9c404: ret       

// methods setActionHandler: entry=0x9c408
0x9c408: adrp      x8, #0xf9000
0x9c40c: ldrsw     x3, [x8, #0x9f8]
0x9c410: b         #0xaba04 ; _objc_setProperty_nonatomic_copy

// methods navigationController entry=0x9c414
0x9c414: pacibsp   
0x9c418: stp       x29, x30, [sp, #-0x10]!
0x9c41c: mov       x29, sp
0x9c420: adrp      x8, #0xf9000
0x9c424: ldrsw     x8, [x8, #0x9fc]
0x9c428: add       x0, x0, x8
0x9c42c: bl        #0xab924 ; _objc_loadWeakRetained
0x9c430: ldp       x29, x30, [sp], #0x10
0x9c434: autibsp   
0x9c438: eor       x16, x30, x30, lsl #1
0x9c43c: tbz       x16, #0x3e, #0x9c444
0x9c440: brk       #0xc471
0x9c444: b         #0xab884 ; _objc_autoreleaseReturnValue

// methods setNavigationController: entry=0x9c448
0x9c448: mov       x1, x2
0x9c44c: adrp      x8, #0xf9000
0x9c450: ldrsw     x8, [x8, #0x9fc]
0x9c454: add       x0, x0, x8
0x9c458: b         #0xaba24 ; _objc_storeWeak

// methods primaryMenu entry=0x9c45c
0x9c45c: adrp      x8, #0xf9000
0x9c460: ldrsw     x8, [x8, #0x9d0]
0x9c464: ldr       x0, [x0, x8]
0x9c468: ret       

// methods menuAnchorButton entry=0x9c46c
0x9c46c: adrp      x8, #0xf9000
0x9c470: ldrsw     x8, [x8, #0xa00]
0x9c474: ldr       x0, [x0, x8]
0x9c478: ret       

// methods setMenuAnchorButton: entry=0x9c47c
0x9c47c: mov       x1, x2
0x9c480: adrp      x8, #0xf9000
0x9c484: ldrsw     x8, [x8, #0xa00]
0x9c488: add       x0, x0, x8
0x9c48c: b         #0xaba14 ; _objc_storeStrong

// methods touchDownTime entry=0x9c490
0x9c490: adrp      x8, #0xf9000
0x9c494: ldrsw     x8, [x8, #0xa04] ; ref '__text'
0x9c498: ldr       d0, [x0, x8]
0x9c49c: ret       

// methods setTouchDownTime: entry=0x9c4a0
0x9c4a0: adrp      x8, #0xf9000
0x9c4a4: ldrsw     x8, [x8, #0xa04] ; ref '__text'
0x9c4a8: str       d0, [x0, x8]
0x9c4ac: ret       

// methods touchCycleId entry=0x9c4b0
0x9c4b0: adrp      x8, #0xf9000
0x9c4b4: ldrsw     x8, [x8, #0xa08]
0x9c4b8: ldr       x0, [x0, x8]
0x9c4bc: ret       

// methods setTouchCycleId: entry=0x9c4c0
0x9c4c0: adrp      x8, #0xf9000
0x9c4c4: ldrsw     x8, [x8, #0xa08]
0x9c4c8: str       x2, [x0, x8]
0x9c4cc: ret       

// methods stretchActive entry=0x9c4d0
0x9c4d0: adrp      x8, #0xf9000
0x9c4d4: ldrsw     x8, [x8, #0xa0c]
0x9c4d8: ldrb      w0, [x0, x8]
0x9c4dc: ret       

// methods setStretchActive: entry=0x9c4e0
0x9c4e0: adrp      x8, #0xf9000
0x9c4e4: ldrsw     x8, [x8, #0xa0c]
0x9c4e8: strb      w2, [x0, x8]
0x9c4ec: ret       

// methods .cxx_destruct entry=0x9c4f0
0x9c4f0: pacibsp   
0x9c4f4: stp       x20, x19, [sp, #-0x20]!
0x9c4f8: stp       x29, x30, [sp, #0x10]
0x9c4fc: add       x29, sp, #0x10
0x9c500: mov       x19, x0
0x9c504: adrp      x8, #0xf9000
0x9c508: ldrsw     x8, [x8, #0xa00]
0x9c50c: add       x0, x0, x8
0x9c510: mov       x1, #0
0x9c514: bl        #0xaba14 ; _objc_storeStrong
0x9c518: adrp      x8, #0xf9000
0x9c51c: ldrsw     x8, [x8, #0x9d0]
0x9c520: add       x0, x19, x8
0x9c524: mov       x1, #0
0x9c528: bl        #0xaba14 ; _objc_storeStrong
0x9c52c: adrp      x8, #0xf9000
0x9c530: ldrsw     x8, [x8, #0x9fc]
0x9c534: add       x0, x19, x8
0x9c538: bl        #0xab8b4 ; _objc_destroyWeak
0x9c53c: adrp      x8, #0xf9000
0x9c540: ldrsw     x8, [x8, #0x9f8]
0x9c544: add       x0, x19, x8
0x9c548: mov       x1, #0
0x9c54c: bl        #0xaba14 ; _objc_storeStrong
0x9c550: adrp      x8, #0xf9000
0x9c554: ldrsw     x8, [x8, #0x9ec]
0x9c558: add       x0, x19, x8
0x9c55c: mov       x1, #0
0x9c560: bl        #0xaba14 ; _objc_storeStrong
0x9c564: adrp      x8, #0xf9000
0x9c568: ldrsw     x8, [x8, #0x9e8]
0x9c56c: add       x0, x19, x8
0x9c570: mov       x1, #0
0x9c574: bl        #0xaba14 ; _objc_storeStrong
0x9c578: adrp      x8, #0xf9000
0x9c57c: ldrsw     x8, [x8, #0x9e4]
0x9c580: add       x0, x19, x8
0x9c584: mov       x1, #0
0x9c588: bl        #0xaba14 ; _objc_storeStrong
0x9c58c: adrp      x8, #0xf9000
0x9c590: ldrsw     x8, [x8, #0x9e0] ; ref '__TEXT'
0x9c594: add       x0, x19, x8
0x9c598: mov       x1, #0
0x9c59c: bl        #0xaba14 ; _objc_storeStrong
0x9c5a0: adrp      x8, #0xf9000
0x9c5a4: ldrsw     x8, [x8, #0x9dc]
0x9c5a8: add       x0, x19, x8
0x9c5ac: mov       x1, #0
0x9c5b0: bl        #0xaba14 ; _objc_storeStrong
0x9c5b4: adrp      x8, #0xf9000
0x9c5b8: ldrsw     x8, [x8, #0x9d8]
0x9c5bc: add       x0, x19, x8
0x9c5c0: mov       x1, #0
0x9c5c4: bl        #0xaba14 ; _objc_storeStrong
0x9c5c8: adrp      x8, #0xf9000
0x9c5cc: ldrsw     x8, [x8, #0x9d4]
0x9c5d0: add       x0, x19, x8
0x9c5d4: mov       x1, #0
0x9c5d8: ldp       x29, x30, [sp, #0x10]
0x9c5dc: ldp       x20, x19, [sp], #0x20
0x9c5e0: autibsp   
0x9c5e4: eor       x16, x30, x30, lsl #1
0x9c5e8: tbz       x16, #0x3e, #0x9c5f0
0x9c5ec: brk       #0xc471
0x9c5f0: b         #0xaba14 ; _objc_storeStrong
