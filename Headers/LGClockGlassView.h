// LGClockGlassView — reconstructed from binary metadata (instanceSize=216)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockExternal.h"

@interface LGClockGlassView : UIView
{
    void * _mapping; // +0x8 (^{?=IIQQQQIIffI})
    unsigned long long _producer; // +0x10 (Q)
    unsigned long long _firstGeneration; // +0x18 (Q)
    CGPathRef _pendingPath; // +0x20 (^{CGPath=})
    CGSize _pendingSize; // +0x28 ({CGSize="width"d"height"d})
    BOOL _pendingDeferred; // +0x38 (B)
    unsigned long long _fieldEpoch; // +0x40 (Q)
    BOOL _busy; // +0x48 (B)
    BOOL _invalidated; // +0x49 (B)
    unsigned long long _publishedCount; // +0x50 (Q)
    LGVibranceView * _vibrance; // +0x58 (@"LGVibranceView")
    UIView * _material; // +0x60 (@"UIView")
    UIView * _colorTint; // +0x68 (@"UIView")
    double _lastGeometryTrace; // +0x70 (d)
    unsigned long long _geometryTraceCount; // +0x78 (Q)
    CAShapeLayer * _glyphMask; // +0x80 (@"CAShapeLayer")
    LGBlurView * _blur; // +0x88 (@"LGBlurView")
    LGLiveBackdropView * _glass; // +0x90 (@"LGLiveBackdropView")
    BOOL _editor; // +0x98 (B)
    long long _posterSlot; // +0xa0 (q)
    CAShapeLayer * _clockSpecular; // +0xa8 (@"CAShapeLayer")
    LGVibranceView * _specularVibrance; // +0xb0 (@"LGVibranceView")
    NSArray * _digitPaths; // +0xb8 (@"NSArray")
    NSString * _digitText; // +0xc0 (@"NSString")
    unsigned long long _digitTransition; // +0xc8 (Q)
    UIColor * _clockColor; // +0xd0 (@"UIColor")
}
@property (nonatomic) BOOL fieldReady; // [TB,R,N]
@property (nonatomic, readonly) BOOL clockRendererReady;
@property (nonatomic) UIColor * clockColor; // [T@"UIColor",&,N,V_clockColor]
- (instancetype)initWithFrame:(CGRect)frame;
- (float)ensureFieldOwnership;
- (void)logClockGeometry:(NSString *)reason;
- (void)layoutSubviews;
- (float)updateFieldOrientation;
- (void)setClockColor:(UIColor *)color;
- (float)refreshAppearance;
- (BOOL)fieldReady;
- (float)invalidateField;
- (void)dealloc;
- (void)setGlyphPath:(CGPathRef)path canvasSize:(CGSize)canvasSize deferRendering:(BOOL)defer;
- (void)transitionDigits:(NSArray *)digits text:(NSString *)text animated:(BOOL)animated;
- (float)publishPendingField;
- (UIColor *)clockColor;
@end