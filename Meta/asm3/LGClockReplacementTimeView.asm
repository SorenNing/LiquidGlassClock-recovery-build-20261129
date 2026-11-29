// LGClockReplacementTimeView : UIView  instanceSize=136
//   +0x08 B                                  _stockHidden
//   +0x09 B                                  _stockTimeHidden
//   +0x10 @"UILabel"                         _stockLabel
//   +0x18 @"UIView"                          _stockTimeView
//   +0x20 @"UIView"                          _stockDateView
//   +0x28 @"NSString"                        _renderedText
//   +0x30 d                                  _renderedHeight
//   +0x38 d                                  _renderedMaximumHeight
//   +0x40 d                                  _renderedWidth
//   +0x48 d                                  _renderedTop
//   +0x50 d                                  _renderedWeight
//   +0x58 d                                  _renderedSoftness
//   +0x60 @"LGClockGlassView"                _glass
//   +0x68 {CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}} _stockDateFrame

// == [inst] restoreStockContent  types=v16@0:8  imp=0x62150 entry=0x62158
  0x62158: pacibsp  
  0x6215c: stp      d11, d10, [sp, #-0x50]!
  0x62160: stp      d9, d8, [sp, #0x10]
  0x62164: stp      x22, x21, [sp, #0x20]
  0x62168: stp      x20, x19, [sp, #0x30]
  0x6216c: stp      x29, x30, [sp, #0x40]
  0x62170: add      x29, sp, #0x40
  0x62174: mov      x19, x0
  0x62178: bl       #0xb7b80  ; objc: stockHidden
  0x6217c: mov      x20, x0
  0x62180: mov      x0, x19
  0x62184: bl       #0xb7ba0  ; objc: stockLabel
  0x62188: mov      x29, x29
  0x6218c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62190: mov      x21, x0
  0x62194: mov      x2, x20
  0x62198: bl       #0xb4940  ; objc: setHidden:
  0x6219c: mov      x0, x21
  0x621a0: bl       #0xab994  ; objc: _objc_release
  0x621a4: mov      x0, x19
  0x621a8: bl       #0xb7bc0  ; objc: stockTimeHidden
  0x621ac: mov      x20, x0
  0x621b0: mov      x0, x19
  0x621b4: bl       #0xb7be0  ; objc: stockTimeView
  0x621b8: mov      x29, x29
  0x621bc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x621c0: mov      x21, x0
  0x621c4: mov      x2, x20
  0x621c8: bl       #0xb4940  ; objc: setHidden:
  0x621cc: mov      x0, x21
  0x621d0: bl       #0xab994  ; objc: _objc_release
  0x621d4: mov      x0, x19
  0x621d8: bl       #0xb7b40  ; objc: stockDateFrame
  0x621dc: fmov     d8, d0
  0x621e0: fmov     d9, d1
  0x621e4: fmov     d10, d2
  0x621e8: fmov     d11, d3
  0x621ec: mov      x0, x19
  0x621f0: bl       #0xb7b60  ; objc: stockDateView
  0x621f4: mov      x29, x29
  0x621f8: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x621fc: mov      x19, x0
  0x62200: fmov     d0, d8
  0x62204: fmov     d1, d9
  0x62208: fmov     d2, d10
  0x6220c: fmov     d3, d11
  0x62210: bl       #0xb4580  ; objc: setFrame:
  0x62214: mov      x0, x19
  0x62218: ldp      x29, x30, [sp, #0x40]
  0x6221c: ldp      x20, x19, [sp, #0x30]
  0x62220: ldp      x22, x21, [sp, #0x20]
  0x62224: ldp      d9, d8, [sp, #0x10]
  0x62228: ldp      d11, d10, [sp], #0x50
  0x6222c: autibsp  
  0x62230: eor      x16, x30, x30, lsl #1
  0x62234: tbz      x16, #0x3e, #0x6223c
  0x62238: brk      #0xc471
  0x6223c: b        #0xab994  ; objc: _objc_release

// == [inst] dealloc  types=v16@0:8  imp=0x62238 entry=0x62240
  0x62240: pacibsp  
  0x62244: sub      sp, sp, #0x30
  0x62248: stp      x20, x19, [sp, #0x10]
  0x6224c: stp      x29, x30, [sp, #0x20]
  0x62250: add      x29, sp, #0x20
  0x62254: mov      x19, x0
  0x62258: bl       #0xaf260  ; objc: glass
  0x6225c: mov      x29, x29
  0x62260: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62264: mov      x20, x0
  0x62268: bl       #0xaffa0  ; objc: invalidateField
  0x6226c: mov      x0, x20
  0x62270: bl       #0xab994  ; objc: _objc_release
  0x62274: mov      x0, x19
  0x62278: bl       #0xaf260  ; objc: glass
  0x6227c: mov      x29, x29
  0x62280: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x62284: mov      x20, x0
  0x62288: bl       #0xb2800  ; objc: removeFromSuperview
  0x6228c: mov      x0, x20
  0x62290: bl       #0xab994  ; objc: _objc_release
  0x62294: mov      x0, x19
  0x62298: bl       #0xb2c80  ; objc: restoreStockContent
  0x6229c: adrp     x8, #0xf9000
  0x622a0: ldr      x8, [x8, #0x1c8]  ; classref LGClockReplacementTimeView
  0x622a4: stp      x19, x8, [sp]
  0x622a8: adrp     x8, #0xf5000
  0x622ac: ldr      x1, [x8, #0xf0]  ; sel "dealloc"
  0x622b0: mov      x0, sp
  0x622b4: bl       #0xab944  ; objc: _objc_msgSendSuper2
  0x622b8: ldp      x29, x30, [sp, #0x20]
  0x622bc: ldp      x20, x19, [sp, #0x10]
  0x622c0: add      sp, sp, #0x30
  0x622c4: retab    

// == [inst] stockLabel  types=@16@0:8  imp=0x622c0 entry=0x622c8
  0x622c8: pacibsp  
  0x622cc: stp      x29, x30, [sp, #-0x10]!
  0x622d0: mov      x29, sp
  0x622d4: adrp     x8, #0xf9000
  0x622d8: ldrsw    x8, [x8, #0x4d4]
  0x622dc: add      x0, x0, x8
  0x622e0: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x622e4: ldp      x29, x30, [sp], #0x10
  0x622e8: autibsp  
  0x622ec: eor      x16, x30, x30, lsl #1
  0x622f0: tbz      x16, #0x3e, #0x622f8
  0x622f4: brk      #0xc471
  0x622f8: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x622fc: mov      x1, x2
  0x62300: adrp     x8, #0xf9000
  0x62304: ldrsw    x8, [x8, #0x4d4]
  0x62308: add      x0, x0, x8
  0x6230c: b        #0xaba24  ; objc: _objc_storeWeak
  0x62310: adrp     x8, #0xf9000
  0x62314: ldrsw    x8, [x8, #0x4d8]
  0x62318: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x6231c: ret      
  0x62320: adrp     x8, #0xf9000
  0x62324: ldrsw    x8, [x8, #0x4d8]
  0x62328: strb     w2, [x0, x8]
  0x6232c: ret      

// == [inst] setStockLabel:  types=@16@0:8  imp=0x622f4 entry=0x622fc
  0x622fc: mov      x1, x2
  0x62300: adrp     x8, #0xf9000
  0x62304: ldrsw    x8, [x8, #0x4d4]
  0x62308: add      x0, x0, x8
  0x6230c: b        #0xaba24  ; objc: _objc_storeWeak
  0x62310: adrp     x8, #0xf9000
  0x62314: ldrsw    x8, [x8, #0x4d8]
  0x62318: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x6231c: ret      
  0x62320: adrp     x8, #0xf9000
  0x62324: ldrsw    x8, [x8, #0x4d8]
  0x62328: strb     w2, [x0, x8]
  0x6232c: ret      

// == [inst] stockHidden  types=B16@0:8  imp=0x62308 entry=0x62310
  0x62310: adrp     x8, #0xf9000
  0x62314: ldrsw    x8, [x8, #0x4d8]
  0x62318: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x6231c: ret      
  0x62320: adrp     x8, #0xf9000
  0x62324: ldrsw    x8, [x8, #0x4d8]
  0x62328: strb     w2, [x0, x8]
  0x6232c: ret      

// == [inst] setStockHidden:  types=B16@0:8  imp=0x62318 entry=0x62320
  0x62320: adrp     x8, #0xf9000
  0x62324: ldrsw    x8, [x8, #0x4d8]
  0x62328: strb     w2, [x0, x8]
  0x6232c: ret      

// == [inst] stockTimeView  types=@16@0:8  imp=0x62328 entry=0x62330
  0x62330: pacibsp  
  0x62334: stp      x29, x30, [sp, #-0x10]!
  0x62338: mov      x29, sp
  0x6233c: adrp     x8, #0xf9000
  0x62340: ldrsw    x8, [x8, #0x4dc]
  0x62344: add      x0, x0, x8
  0x62348: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x6234c: ldp      x29, x30, [sp], #0x10
  0x62350: autibsp  
  0x62354: eor      x16, x30, x30, lsl #1
  0x62358: tbz      x16, #0x3e, #0x62360
  0x6235c: brk      #0xc471
  0x62360: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x62364: mov      x1, x2
  0x62368: adrp     x8, #0xf9000
  0x6236c: ldrsw    x8, [x8, #0x4dc]
  0x62370: add      x0, x0, x8
  0x62374: b        #0xaba24  ; objc: _objc_storeWeak
  0x62378: adrp     x8, #0xf9000
  0x6237c: ldrsw    x8, [x8, #0x4e0]
  0x62380: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x62384: ret      
  0x62388: adrp     x8, #0xf9000
  0x6238c: ldrsw    x8, [x8, #0x4e0]
  0x62390: strb     w2, [x0, x8]
  0x62394: ret      

// == [inst] setStockTimeView:  types=@16@0:8  imp=0x6235c entry=0x62364
  0x62364: mov      x1, x2
  0x62368: adrp     x8, #0xf9000
  0x6236c: ldrsw    x8, [x8, #0x4dc]
  0x62370: add      x0, x0, x8
  0x62374: b        #0xaba24  ; objc: _objc_storeWeak
  0x62378: adrp     x8, #0xf9000
  0x6237c: ldrsw    x8, [x8, #0x4e0]
  0x62380: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x62384: ret      
  0x62388: adrp     x8, #0xf9000
  0x6238c: ldrsw    x8, [x8, #0x4e0]
  0x62390: strb     w2, [x0, x8]
  0x62394: ret      

// == [inst] stockTimeHidden  types=B16@0:8  imp=0x62370 entry=0x62378
  0x62378: adrp     x8, #0xf9000
  0x6237c: ldrsw    x8, [x8, #0x4e0]
  0x62380: ldrb     w0, [x0, x8]  ; classref NSNumberFormatter
  0x62384: ret      
  0x62388: adrp     x8, #0xf9000
  0x6238c: ldrsw    x8, [x8, #0x4e0]
  0x62390: strb     w2, [x0, x8]
  0x62394: ret      

// == [inst] setStockTimeHidden:  types=B16@0:8  imp=0x62380 entry=0x62388
  0x62388: adrp     x8, #0xf9000
  0x6238c: ldrsw    x8, [x8, #0x4e0]
  0x62390: strb     w2, [x0, x8]
  0x62394: ret      

// == [inst] stockDateView  types=@16@0:8  imp=0x62390 entry=0x62398
  0x62398: pacibsp  
  0x6239c: stp      x29, x30, [sp, #-0x10]!
  0x623a0: mov      x29, sp
  0x623a4: adrp     x8, #0xf9000
  0x623a8: ldrsw    x8, [x8, #0x4e4]
  0x623ac: add      x0, x0, x8
  0x623b0: bl       #0xab924  ; objc: _objc_loadWeakRetained
  0x623b4: ldp      x29, x30, [sp], #0x10
  0x623b8: autibsp  
  0x623bc: eor      x16, x30, x30, lsl #1
  0x623c0: tbz      x16, #0x3e, #0x623c8
  0x623c4: brk      #0xc471
  0x623c8: b        #0xab884  ; objc: _objc_autoreleaseReturnValue
  0x623cc: mov      x1, x2
  0x623d0: adrp     x8, #0xf9000
  0x623d4: ldrsw    x8, [x8, #0x4e4]
  0x623d8: add      x0, x0, x8
  0x623dc: b        #0xaba24  ; objc: _objc_storeWeak
  0x623e0: adrp     x8, #0xf9000
  0x623e4: ldrsw    x8, [x8, #0x4e8]
  0x623e8: add      x8, x0, x8
  0x623ec: ldp      d0, d1, [x8]
  0x623f0: ldp      d2, d3, [x8, #0x10]
  0x623f4: ret      
  0x623f8: adrp     x8, #0xf9000
  0x623fc: ldrsw    x8, [x8, #0x4e8]
  0x62400: add      x8, x0, x8
  0x62404: stp      d0, d1, [x8]
  0x62408: stp      d2, d3, [x8, #0x10]
  0x6240c: ret      
  0x62410: adrp     x8, #0xf9000
  0x62414: ldrsw    x8, [x8, #0x4ec]
  0x62418: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6241c: ret      
  0x62420: adrp     x8, #0xf9000
  0x62424: ldrsw    x3, [x8, #0x4ec]
  0x62428: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setStockDateView:  types=@16@0:8  imp=0x623c4 entry=0x623cc
  0x623cc: mov      x1, x2
  0x623d0: adrp     x8, #0xf9000
  0x623d4: ldrsw    x8, [x8, #0x4e4]
  0x623d8: add      x0, x0, x8
  0x623dc: b        #0xaba24  ; objc: _objc_storeWeak
  0x623e0: adrp     x8, #0xf9000
  0x623e4: ldrsw    x8, [x8, #0x4e8]
  0x623e8: add      x8, x0, x8
  0x623ec: ldp      d0, d1, [x8]
  0x623f0: ldp      d2, d3, [x8, #0x10]
  0x623f4: ret      
  0x623f8: adrp     x8, #0xf9000
  0x623fc: ldrsw    x8, [x8, #0x4e8]
  0x62400: add      x8, x0, x8
  0x62404: stp      d0, d1, [x8]
  0x62408: stp      d2, d3, [x8, #0x10]
  0x6240c: ret      
  0x62410: adrp     x8, #0xf9000
  0x62414: ldrsw    x8, [x8, #0x4ec]
  0x62418: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6241c: ret      
  0x62420: adrp     x8, #0xf9000
  0x62424: ldrsw    x3, [x8, #0x4ec]
  0x62428: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] stockDateFrame  types={CGRect={CGPoint=dd}{CGSize=dd}}16@0:8  imp=0x623d8 entry=0x623e0
  0x623e0: adrp     x8, #0xf9000
  0x623e4: ldrsw    x8, [x8, #0x4e8]
  0x623e8: add      x8, x0, x8
  0x623ec: ldp      d0, d1, [x8]
  0x623f0: ldp      d2, d3, [x8, #0x10]
  0x623f4: ret      
  0x623f8: adrp     x8, #0xf9000
  0x623fc: ldrsw    x8, [x8, #0x4e8]
  0x62400: add      x8, x0, x8
  0x62404: stp      d0, d1, [x8]
  0x62408: stp      d2, d3, [x8, #0x10]
  0x6240c: ret      
  0x62410: adrp     x8, #0xf9000
  0x62414: ldrsw    x8, [x8, #0x4ec]
  0x62418: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6241c: ret      
  0x62420: adrp     x8, #0xf9000
  0x62424: ldrsw    x3, [x8, #0x4ec]
  0x62428: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setStockDateFrame:  types=v16@0:8  imp=0x623f0 entry=0x623f8
  0x623f8: adrp     x8, #0xf9000
  0x623fc: ldrsw    x8, [x8, #0x4e8]
  0x62400: add      x8, x0, x8
  0x62404: stp      d0, d1, [x8]
  0x62408: stp      d2, d3, [x8, #0x10]
  0x6240c: ret      
  0x62410: adrp     x8, #0xf9000
  0x62414: ldrsw    x8, [x8, #0x4ec]
  0x62418: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6241c: ret      
  0x62420: adrp     x8, #0xf9000
  0x62424: ldrsw    x3, [x8, #0x4ec]
  0x62428: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedText  types=@16@0:8  imp=0x62408 entry=0x62410
  0x62410: adrp     x8, #0xf9000
  0x62414: ldrsw    x8, [x8, #0x4ec]
  0x62418: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x6241c: ret      
  0x62420: adrp     x8, #0xf9000
  0x62424: ldrsw    x3, [x8, #0x4ec]
  0x62428: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedText:  types=@16@0:8  imp=0x62418 entry=0x62420
  0x62420: adrp     x8, #0xf9000
  0x62424: ldrsw    x3, [x8, #0x4ec]
  0x62428: b        #0xaba04  ; objc: _objc_setProperty_nonatomic_copy
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedHeight  types=d16@0:8  imp=0x62424 entry=0x6242c
  0x6242c: adrp     x8, #0xf9000
  0x62430: ldrsw    x8, [x8, #0x4f0]
  0x62434: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62438: ret      
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedHeight:  types=d16@0:8  imp=0x62434 entry=0x6243c
  0x6243c: adrp     x8, #0xf9000
  0x62440: ldrsw    x8, [x8, #0x4f0]
  0x62444: str      d0, [x0, x8]
  0x62448: ret      
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedMaximumHeight  types=d16@0:8  imp=0x62444 entry=0x6244c
  0x6244c: adrp     x8, #0xf9000
  0x62450: ldrsw    x8, [x8, #0x4f4]
  0x62454: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62458: ret      
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedMaximumHeight:  types=d16@0:8  imp=0x62454 entry=0x6245c
  0x6245c: adrp     x8, #0xf9000
  0x62460: ldrsw    x8, [x8, #0x4f4]
  0x62464: str      d0, [x0, x8]
  0x62468: ret      
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedWidth  types=d16@0:8  imp=0x62464 entry=0x6246c
  0x6246c: adrp     x8, #0xf9000
  0x62470: ldrsw    x8, [x8, #0x4f8]
  0x62474: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62478: ret      
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedWidth:  types=d16@0:8  imp=0x62474 entry=0x6247c
  0x6247c: adrp     x8, #0xf9000
  0x62480: ldrsw    x8, [x8, #0x4f8]
  0x62484: str      d0, [x0, x8]
  0x62488: ret      
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedTop  types=d16@0:8  imp=0x62484 entry=0x6248c
  0x6248c: adrp     x8, #0xf9000
  0x62490: ldrsw    x8, [x8, #0x4fc]
  0x62494: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x62498: ret      
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedTop:  types=d16@0:8  imp=0x62494 entry=0x6249c
  0x6249c: adrp     x8, #0xf9000
  0x624a0: ldrsw    x8, [x8, #0x4fc]
  0x624a4: str      d0, [x0, x8]
  0x624a8: ret      
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedWeight  types=d16@0:8  imp=0x624a4 entry=0x624ac
  0x624ac: adrp     x8, #0xf9000
  0x624b0: ldrsw    x8, [x8, #0x500]
  0x624b4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624b8: ret      
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedWeight:  types=d16@0:8  imp=0x624b4 entry=0x624bc
  0x624bc: adrp     x8, #0xf9000
  0x624c0: ldrsw    x8, [x8, #0x500]
  0x624c4: str      d0, [x0, x8]
  0x624c8: ret      
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] renderedSoftness  types=d16@0:8  imp=0x624c4 entry=0x624cc
  0x624cc: adrp     x8, #0xf9000
  0x624d0: ldrsw    x8, [x8, #0x504]
  0x624d4: ldr      d0, [x0, x8]  ; classref NSNumberFormatter
  0x624d8: ret      
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setRenderedSoftness:  types=d16@0:8  imp=0x624d4 entry=0x624dc
  0x624dc: adrp     x8, #0xf9000
  0x624e0: ldrsw    x8, [x8, #0x504]
  0x624e4: str      d0, [x0, x8]
  0x624e8: ret      
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] glass  types=@16@0:8  imp=0x624e4 entry=0x624ec
  0x624ec: adrp     x8, #0xf9000
  0x624f0: ldrsw    x8, [x8, #0x508]
  0x624f4: ldr      x0, [x0, x8]  ; classref NSNumberFormatter
  0x624f8: ret      
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] setGlass:  types=@16@0:8  imp=0x624f4 entry=0x624fc
  0x624fc: mov      x1, x2
  0x62500: adrp     x8, #0xf9000
  0x62504: ldrsw    x8, [x8, #0x508]
  0x62508: add      x0, x0, x8
  0x6250c: b        #0xaba14  ; objc: _objc_storeStrong

// == [inst] .cxx_destruct  types=v16@0:8  imp=0x62508 entry=0x62510
  0x62510: pacibsp  
  0x62514: stp      x20, x19, [sp, #-0x20]!
  0x62518: stp      x29, x30, [sp, #0x10]
  0x6251c: add      x29, sp, #0x10
  0x62520: mov      x19, x0
  0x62524: adrp     x8, #0xf9000
  0x62528: ldrsw    x8, [x8, #0x508]
  0x6252c: add      x0, x0, x8
  0x62530: mov      x1, #0
  0x62534: bl       #0xaba14  ; objc: _objc_storeStrong
  0x62538: adrp     x8, #0xf9000
  0x6253c: ldrsw    x8, [x8, #0x4ec]
  0x62540: add      x0, x19, x8
  0x62544: mov      x1, #0
  0x62548: bl       #0xaba14  ; objc: _objc_storeStrong
  0x6254c: adrp     x8, #0xf9000
  0x62550: ldrsw    x8, [x8, #0x4e4]
  0x62554: add      x0, x19, x8
  0x62558: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6255c: adrp     x8, #0xf9000
  0x62560: ldrsw    x8, [x8, #0x4dc]
  0x62564: add      x0, x19, x8
  0x62568: bl       #0xab8b4  ; objc: _objc_destroyWeak
  0x6256c: adrp     x8, #0xf9000
  0x62570: ldrsw    x8, [x8, #0x4d4]
  0x62574: add      x0, x19, x8
  0x62578: ldp      x29, x30, [sp, #0x10]
  0x6257c: ldp      x20, x19, [sp], #0x20
  0x62580: autibsp  
  0x62584: eor      x16, x30, x30, lsl #1
  0x62588: tbz      x16, #0x3e, #0x62590
  0x6258c: brk      #0xc471
  0x62590: b        #0xab8b4  ; objc: _objc_destroyWeak

// == [class] layerClass  types=#16@0:8  imp=0x62144 entry=0x6214c
  0x6214c: adrp     x8, #0xf8000
  0x62150: ldr      x0, [x8, #0xcf0]  ; classref CAShapeLayer
  0x62154: b        #0xab954  ; objc: _objc_opt_class
