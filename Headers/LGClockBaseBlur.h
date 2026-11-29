#pragma once
#import <UIKit/UIKit.h>

/// Reconstructed from the original arm64e LGBlurView, not UIVisualEffectView.
@interface LGBlurView : UIView
- (instancetype)initWithFrame:(CGRect)frame blurRadius:(double)radius;
@property (nonatomic) double blurRadius;
@property (nonatomic) BOOL followsSurfaceLiquidity;
@property (nonatomic) double cornerRadius;
/// Original stored-only properties; applyFilters does not consume these values.
@property (nonatomic) double qualityScale;
@property (nonatomic) BOOL capturesAppIcon;
- (void)applyFilters;
@end
