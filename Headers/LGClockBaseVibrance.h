#pragma once
#import <UIKit/UIKit.h>

/// Independent backdrop color filters reconstructed from arm64e LGVibranceView.
/// diameter is NOT an LGVibranceView property. The original LGVibranceGlowView
/// is a separate UIView subclass containing an LGVibranceView and radial mask,
/// plus touch/release/display-link behavior; it is not implemented by this base.
@interface LGVibranceView : UIView
- (instancetype)initWithFrame:(CGRect)frame saturation:(double)saturation contrast:(double)contrast;
@property (nonatomic) double brightness;
@property (nonatomic) double captureScale;
- (void)applyFilters;
- (void)updateShapeForBounds:(CGRect)frame;
- (void)updateShapeWithScale:(double)scale stretchX:(double)stretchX stretchY:(double)stretchY shiftX:(double)shiftX shiftY:(double)shiftY;
@end
