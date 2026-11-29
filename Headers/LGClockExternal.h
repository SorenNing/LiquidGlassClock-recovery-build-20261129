// LGClockExternal.h
// Minimal declarations for the classes this tweak talks to but does not own:
// the LiquidGlass base views (from the host tweak) and the PosterBoard /
// CoverSheet private classes it hooks into. Declared here so the reconstructed
// sources are self-contained and compile against the public SDK.
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#pragma mark - LiquidGlass base views (host tweak)

@class LGVibranceView;

@interface LGLiveBackdropView : UIView
- (instancetype)initWithFrame:(CGRect)frame
                    groupName:(NSString *)groupName
                   filterType:(NSString *)filterType;
@property (nonatomic, copy) NSNumber *lgNativeBlurRadiusOverride;
@property (nonatomic, copy) NSNumber *lgSpecularEnabledOverride;
- (void)lgInvalidateFilterContents;
- (void)applyFilters;
@end

@interface LGButtonView : UIView
@property (nonatomic) UIView *backgroundContainer;
@property (nonatomic) LGVibranceView *innerGlowView;
- (void)updateLayoutWithFrame:(CGRect)frame;
@end

@interface LGBlurView : UIView
- (instancetype)initWithFrame:(CGRect)frame blurRadius:(double)radius;
@property (nonatomic) double blurRadius;
- (void)setBlurRadius:(double)radius;
- (void)applyFilters;
@property (nonatomic) BOOL followsSurfaceLiquidity;
@end

@interface LGVibranceView : UIView
- (instancetype)initWithFrame:(CGRect)frame saturation:(double)saturation contrast:(double)contrast;
@property (nonatomic) double brightness;
@property (nonatomic) double diameter;
@end


#pragma mark - dock protocol used by the notification-list hooks

@protocol LGClockSavedNotificationListDock <NSObject>
- (BOOL)dockVisible;
- (UIView *)dockContainerView;
- (double)dockTopY;
- (double)dockBottomY;
- (double)dockBottomYInCoverSheetView:(UIView *)coverSheetView;
- (double)complicationContainerHeight;
@end

#pragma mark - CoverSheet / PosterBoard (private)

@interface CSCoverSheetViewController : UIViewController
- (id)mainPageContentViewController;
- (UIView *)contentView;
- (UIView *)dockContainerView;
@end

@interface CSProminentLayoutController : NSObject
@property (nonatomic, readonly) double complicationContainerHeight;
@property (nonatomic, readonly) UIView *dateView;
- (CGRect)frameForElements:(id)elements variant:(NSUInteger)variant;
- (CGRect)frameForElements:(id)elements variant:(NSUInteger)variant withBoundingRect:(CGRect)rect;
@end

@interface BSUIVibrancyEffectView : UIView
@end
