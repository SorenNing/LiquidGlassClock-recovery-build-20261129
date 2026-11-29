// LGClockExternal.h
// Minimal declarations for the classes this tweak talks to but does not own:
// the LiquidGlass base views (from the host tweak) and the PosterBoard /
// CoverSheet private classes it hooks into. Declared here so the reconstructed
// sources are self-contained and compile against the public SDK.
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

#pragma mark - Independent source implementations of clock base views
#import "LGClockBaseBackdrop.h"
#import "LGClockBaseBlur.h"
#import "LGClockBaseVibrance.h"
#import "LGClockBaseButton.h"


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
