#pragma once
#import <UIKit/UIKit.h>
#import "LGClockBaseBackdrop.h"

@class LGVibranceView;

NS_ASSUME_NONNULL_BEGIN
// The original glow is a wrapper, not an LGVibranceView subclass.
// Clock-only implementation lives in LGClockBaseButton.m to keep two new files.
@interface LGVibranceGlowView : UIView
@property(nonatomic) double brightness;
@property(nonatomic) double diameter;
@property(nonatomic, readonly) CGPoint glowPoint;
- (void)moveToPoint:(CGPoint)point;
- (void)showAtPoint:(CGPoint)point;
- (void)hideGlow;
- (void)stopGlow;
@end

// Independent, clock-facing subset of the original LGButtonView : UIControl.
// Not an ABI/ivar-layout replacement for objects allocated by liquidass.dylib.
@interface LGButtonView : UIControl
@property(nonatomic, strong, nullable) UIView *backgroundContainer;
@property(nonatomic, strong, nullable) LGVibranceGlowView *innerGlowView;
@property(nonatomic, strong, nullable) LGLiveBackdropView *lgView;
@property(nonatomic) BOOL isPressed;
@property(nonatomic) BOOL stretchActive;
@property(nonatomic) CGPoint touchStartPoint;
@property(nonatomic) CFTimeInterval touchDownTime;
@property(nonatomic) NSUInteger touchCycleId;
@property(nonatomic, copy, nullable) void (^actionHandler)(void);

- (instancetype)initWithFrame:(CGRect)frame;
- (instancetype)initWithFrame:(CGRect)frame blurRadius:(double)blurRadius;
// Called exactly once, by dynamic dispatch, on each initializer path.
// LGClockResizeHandle overrides this without calling super.
- (void)commonInitWithBlurRadius:(double)blurRadius;
- (void)updateLayoutWithFrame:(CGRect)frame;
- (void)refreshGlass;
- (void)unclipHierarchy;
- (void)updateShapeWithTransform:(CGAffineTransform)transform
                        shiftX:(CGFloat)shiftX shiftY:(CGFloat)shiftY;
- (void)updateGlowPositionWithTouchPoint:(CGPoint)point
                                shiftX:(CGFloat)shiftX shiftY:(CGFloat)shiftY;
- (void)handleTouchDownAtPoint:(CGPoint)point;
- (void)handleTouchMovedToPoint:(CGPoint)point;
- (void)handleTouchEnded;
- (void)handleTouchCancelled;
@end
NS_ASSUME_NONNULL_END
