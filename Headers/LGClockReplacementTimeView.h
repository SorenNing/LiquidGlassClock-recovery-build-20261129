// LGClockReplacementTimeView — reconstructed from binary metadata (instanceSize=136)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockGlassView.h"

@interface LGClockReplacementTimeView : UIView
{
    BOOL _stockHidden; // +0x8 (B)
    BOOL _stockTimeHidden; // +0x9 (B)
    UILabel * _stockLabel; // +0x10 (@"UILabel")
    UIView * _stockTimeView; // +0x18 (@"UIView")
    UIView * _stockDateView; // +0x20 (@"UIView")
    NSString * _renderedText; // +0x28 (@"NSString")
    double _renderedHeight; // +0x30 (d)
    double _renderedMaximumHeight; // +0x38 (d)
    double _renderedWidth; // +0x40 (d)
    double _renderedTop; // +0x48 (d)
    double _renderedWeight; // +0x50 (d)
    double _renderedSoftness; // +0x58 (d)
    LGClockGlassView * _glass; // +0x60 (@"LGClockGlassView")
    CGRect _stockDateFrame; // +0x68 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
}
@property (nonatomic) UILabel * stockLabel; // [T@"UILabel",W,N,V_stockLabel]
@property (nonatomic) BOOL stockHidden; // [TB,N,V_stockHidden]
@property (nonatomic) UIView * stockTimeView; // [T@"UIView",W,N,V_stockTimeView]
@property (nonatomic) BOOL stockTimeHidden; // [TB,N,V_stockTimeHidden]
@property (nonatomic) UIView * stockDateView; // [T@"UIView",W,N,V_stockDateView]
@property (nonatomic) CGRect stockDateFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_stockDateFrame]
@property (nonatomic) NSString * renderedText; // [T@"NSString",C,N,V_renderedText]
@property (nonatomic) double renderedHeight; // [Td,N,V_renderedHeight]
@property (nonatomic) double renderedMaximumHeight; // [Td,N,V_renderedMaximumHeight]
@property (nonatomic) double renderedWidth; // [Td,N,V_renderedWidth]
@property (nonatomic) double renderedTop; // [Td,N,V_renderedTop]
@property (nonatomic) double renderedWeight; // [Td,N,V_renderedWeight]
@property (nonatomic) double renderedSoftness; // [Td,N,V_renderedSoftness]
@property (nonatomic) LGClockGlassView * glass; // [T@"LGClockGlassView",&,N,V_glass]
- (void)restoreStockContent;
- (void)dealloc;
- (UILabel *)stockLabel;
- (void)setStockLabel:(UILabel *)value;
- (BOOL)stockHidden;
- (void)setStockHidden:(BOOL)value;
- (UIView *)stockTimeView;
- (void)setStockTimeView:(UIView *)value;
- (BOOL)stockTimeHidden;
- (void)setStockTimeHidden:(BOOL)value;
- (UIView *)stockDateView;
- (void)setStockDateView:(UIView *)value;
- (CGRect)stockDateFrame;
- (void)setStockDateFrame:(CGRect)value;
- (NSString *)renderedText;
- (void)setRenderedText:(NSString *)value;
- (double)renderedHeight;
- (void)setRenderedHeight:(double)value;
- (double)renderedMaximumHeight;
- (void)setRenderedMaximumHeight:(double)value;
- (double)renderedWidth;
- (void)setRenderedWidth:(double)value;
- (double)renderedTop;
- (void)setRenderedTop:(double)value;
- (double)renderedWeight;
- (void)setRenderedWeight:(double)value;
- (double)renderedSoftness;
- (void)setRenderedSoftness:(double)value;
- (LGClockGlassView *)glass;
- (void)setGlass:(LGClockGlassView *)value;
+ (Class)layerClass;
@end