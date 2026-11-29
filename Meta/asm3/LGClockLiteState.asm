// LGClockLiteState : LGClockEditorState  instanceSize=440

// == [inst] stageProgress  types=v16@0:8  imp=0x6ec7c entry=0x6ec84
  0x6ec84: pacibsp  
  0x6ec88: sub      sp, sp, #0x70
  0x6ec8c: stp      x22, x21, [sp, #0x40]
  0x6ec90: stp      x20, x19, [sp, #0x50]
  0x6ec94: stp      x29, x30, [sp, #0x60]
  0x6ec98: add      x29, sp, #0x60
  0x6ec9c: mov      x19, x0
  0x6eca0: adrp     x8, #0xdc000
  0x6eca4: ldr      x8, [x8, #0x938]  ; classref ___stack_chk_guard
  0x6eca8: ldr      x8, [x8]
  0x6ecac: stur     x8, [x29, #-0x28]
  0x6ecb0: adrp     x21, #0xf8000
  0x6ecb4: ldr      x20, [x21, #0xd08]  ; classref NSNumber
  0x6ecb8: bl       #0xb23e0  ; objc: progress
  0x6ecbc: movi     d1, #0000000000000000
  0x6ecc0: fmaxnm   d0, d0, d1
  0x6ecc4: fmov     d1, #1.00000000
  0x6ecc8: fcmp     d0, d1
  0x6eccc: fcsel    d0, d1, d0, gt
  0x6ecd0: mov      x0, x20
  0x6ecd4: bl       #0xb16a0  ; objc: numberWithDouble:
  0x6ecd8: mov      x29, x29
  0x6ecdc: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ece0: adrp     x9, #0xfc000
  0x6ece4: ldr      x8, [x9, #0xe0]
  0x6ece8: str      x0, [x9, #0xe0]
  0x6ecec: mov      x0, x8
  0x6ecf0: bl       #0xab994  ; objc: _objc_release
  0x6ecf4: adrp     x8, #0xe3000
  0x6ecf8: add      x8, x8, #0xe28  ; CFSTR "modern"
  0x6ecfc: adrp     x9, #0xdc000
  0x6ed00: ldr      x9, [x9, #0x800]  ; classref ___kCFBooleanTrue
  0x6ed04: str      x9, [sp, #0x20]
  0x6ed08: adrp     x9, #0xe3000
  0x6ed0c: add      x9, x9, #0xe48  ; CFSTR "weight"
  0x6ed10: stp      x8, x9, [sp, #8]
  0x6ed14: ldr      x20, [x21, #0xd08]
  0x6ed18: mov      x0, x19
  0x6ed1c: bl       #0xb9380  ; objc: weight
  0x6ed20: mov      x0, x20
  0x6ed24: bl       #0xb16a0  ; objc: numberWithDouble:
  0x6ed28: mov      x29, x29
  0x6ed2c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ed30: mov      x20, x0
  0x6ed34: str      x0, [sp, #0x28]
  0x6ed38: adrp     x8, #0xe3000
  0x6ed3c: add      x8, x8, #0xe68  ; CFSTR "softness"
  0x6ed40: str      x8, [sp, #0x18]
  0x6ed44: ldr      x21, [x21, #0xd08]
  0x6ed48: mov      x0, x19
  0x6ed4c: bl       #0xb77a0  ; objc: softness
  0x6ed50: mov      x0, x21
  0x6ed54: bl       #0xb16a0  ; objc: numberWithDouble:
  0x6ed58: mov      x29, x29
  0x6ed5c: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ed60: mov      x19, x0
  0x6ed64: str      x0, [sp, #0x30]
  0x6ed68: adrp     x8, #0xf8000
  0x6ed6c: ldr      x0, [x8, #0xd50]  ; classref NSDictionary
  0x6ed70: add      x2, sp, #0x20
  0x6ed74: add      x3, sp, #8
  0x6ed78: mov      w4, #3
  0x6ed7c: bl       #0xae3a0  ; objc: dictionaryWithObjects:forKeys:count:
  0x6ed80: mov      x29, x29
  0x6ed84: bl       #0xab9d4  ; objc: _objc_retainAutoreleasedReturnValue
  0x6ed88: adrp     x9, #0xfc000
  0x6ed8c: ldr      x8, [x9, #0xe8]
  0x6ed90: str      x0, [x9, #0xe8]
  0x6ed94: mov      x0, x8
  0x6ed98: bl       #0xab994  ; objc: _objc_release
  0x6ed9c: mov      x0, x19
  0x6eda0: bl       #0xab994  ; objc: _objc_release
  0x6eda4: mov      x0, x20
  0x6eda8: bl       #0xab994  ; objc: _objc_release
  0x6edac: bl       #0x62da0
  0x6edb0: ldur     x8, [x29, #-0x28]
  0x6edb4: adrp     x9, #0xdc000
  0x6edb8: ldr      x9, [x9, #0x938]  ; classref ___stack_chk_guard
  0x6edbc: ldr      x9, [x9]
  0x6edc0: cmp      x9, x8
  0x6edc4: b.ne     #0x6eddc
  0x6edc8: ldp      x29, x30, [sp, #0x60]
  0x6edcc: ldp      x20, x19, [sp, #0x50]
  0x6edd0: ldp      x22, x21, [sp, #0x40]
  0x6edd4: add      sp, sp, #0x70
  0x6edd8: retab    
  0x6eddc: bl       #0xab484  ; objc: ___stack_chk_fail
  0x6ede0: ret      

// == [inst] persistProgress  types=v16@0:8  imp=0x6edd8 entry=0x6ede0
  0x6ede0: ret      
