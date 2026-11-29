#pragma once
#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

// Source implementation of the backdrop host used by this clock extraction.
// Custom shader availability is reported separately from native blur support.
@interface LGLiveBackdropView : UIView
@property(nonatomic, copy) NSString *lgFilterType;
@property(nonatomic, copy) NSNumber *lgNativeBlurRadiusOverride;
@property(nonatomic, copy) NSNumber *lgSpecularEnabledOverride;
@property(nonatomic, copy) NSNumber *lgSpecularOpacityOverride;
@property(nonatomic) CGRect lgShapeRect;
@property(nonatomic) CGFloat lgShapeCornerRadius;
@property(nonatomic) CGFloat lgBackdropZoom;
@property(nonatomic, readonly) CALayer *lgBackdropLayer;
@property(nonatomic, readonly) BOOL lgFilterAttached;
@property(nonatomic, readonly, copy) NSString *lgFilterFailureReason;
- (instancetype)initWithFrame:(CGRect)frame groupName:(NSString *)groupName;
- (instancetype)initWithFrame:(CGRect)frame groupName:(NSString *)groupName filterType:(NSString *)filterType;
- (NSString *)lgEffectiveFilterType;
- (void)applyFilters;
- (void)lgInvalidateFilterContents;
- (void)reapplyFilterForParameterReload;
- (void)updateNativeBlurOverlayWithRadius:(double)radius;
@end
