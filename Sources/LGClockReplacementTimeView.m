
#import "LGClockReplacementTimeView.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>

@implementation LGClockReplacementTimeView
// original IMP 0x62150 — put the stock clock UI back into its saved state
- (void)restoreStockContent {
    self.stockLabel.hidden = self.stockHidden;
    self.stockTimeView.hidden = self.stockTimeHidden;
    self.stockDateView.frame = self.stockDateFrame;
}
// original IMP 0x62238
- (void)dealloc {
    [self.glass invalidateField];
    [self.glass removeFromSuperview];
    [self restoreStockContent];
}
// original IMP 0x622c0
- (UILabel *)stockLabel {
    return _stockLabel;
}
// original IMP 0x622f4
- (void)setStockLabel:(UILabel *)value {
    _stockLabel = value;
}
// original IMP 0x62308
- (BOOL)stockHidden {
    return _stockHidden;
}
// original IMP 0x62318
- (void)setStockHidden:(BOOL)value {
    _stockHidden = value;
}
// original IMP 0x62328
- (UIView *)stockTimeView {
    return _stockTimeView;
}
// original IMP 0x6235c
- (void)setStockTimeView:(UIView *)value {
    _stockTimeView = value;
}
// original IMP 0x62370
- (BOOL)stockTimeHidden {
    return _stockTimeHidden;
}
// original IMP 0x62380
- (void)setStockTimeHidden:(BOOL)value {
    _stockTimeHidden = value;
}
// original IMP 0x62390
- (UIView *)stockDateView {
    return _stockDateView;
}
// original IMP 0x623c4
- (void)setStockDateView:(UIView *)value {
    _stockDateView = value;
}
// original IMP 0x623d8
- (CGRect)stockDateFrame {
    return _stockDateFrame;
}
// original IMP 0x623f0
- (void)setStockDateFrame:(CGRect)value {
    _stockDateFrame = value;
}
// original IMP 0x62408
- (NSString *)renderedText {
    return _renderedText;
}
// original IMP 0x62418
- (void)setRenderedText:(NSString *)value {
    _renderedText = value;
}
// original IMP 0x62424
- (double)renderedHeight {
    return _renderedHeight;
}
// original IMP 0x62434
- (void)setRenderedHeight:(double)value {
    _renderedHeight = value;
}
// original IMP 0x62444
- (double)renderedMaximumHeight {
    return _renderedMaximumHeight;
}
// original IMP 0x62454
- (void)setRenderedMaximumHeight:(double)value {
    _renderedMaximumHeight = value;
}
// original IMP 0x62464
- (double)renderedWidth {
    return _renderedWidth;
}
// original IMP 0x62474
- (void)setRenderedWidth:(double)value {
    _renderedWidth = value;
}
// original IMP 0x62484
- (double)renderedTop {
    return _renderedTop;
}
// original IMP 0x62494
- (void)setRenderedTop:(double)value {
    _renderedTop = value;
}
// original IMP 0x624a4
- (double)renderedWeight {
    return _renderedWeight;
}
// original IMP 0x624b4
- (void)setRenderedWeight:(double)value {
    _renderedWeight = value;
}
// original IMP 0x624c4
- (double)renderedSoftness {
    return _renderedSoftness;
}
// original IMP 0x624d4
- (void)setRenderedSoftness:(double)value {
    _renderedSoftness = value;
}
// original IMP 0x624e4
- (LGClockGlassView *)glass {
    return _glass;
}
// original IMP 0x624f4
- (void)setGlass:(LGClockGlassView *)value {
    _glass = value;
}

// original IMP 0x62144
+ (Class)layerClass {
    return [CAShapeLayer class];
}


- (void).cxx_destruct {
    _stockLabel = nil;
    _stockTimeView = nil;
    _stockDateView = nil;
    _renderedText = nil;
    _glass = nil;
}
@end