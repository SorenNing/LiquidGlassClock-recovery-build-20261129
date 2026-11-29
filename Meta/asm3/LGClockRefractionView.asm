// LGClockRefractionView : LGLiveBackdropView  instanceSize=8

// == [class] layerClass  types=#16@0:8  imp=0x8c16c entry=0x8c174
  0x8c174: pacibsp  
  0x8c178: stp      x29, x30, [sp, #-0x10]!
  0x8c17c: mov      x29, sp
  0x8c180: adrp     x0, #0xe1000
  0x8c184: add      x0, x0, #0xc8  ; CFSTR "CABackdropLayer"
  0x8c188: bl       #0xab314  ; objc: _NSClassFromString
  0x8c18c: cbnz     x0, #0x8c19c
  0x8c190: adrp     x8, #0xf8000
  0x8c194: ldr      x0, [x8, #0xcf8]  ; classref CALayer
  0x8c198: bl       #0xab954  ; objc: _objc_opt_class
  0x8c19c: ldp      x29, x30, [sp], #0x10
  0x8c1a0: autibsp  
  0x8c1a4: eor      x16, x30, x30, lsl #1
  0x8c1a8: tbz      x16, #0x3e, #0x8c1b0
  0x8c1ac: brk      #0xc471
  0x8c1b0: b        #0xab9c4  ; objc: _objc_retainAutoreleaseReturnValue
