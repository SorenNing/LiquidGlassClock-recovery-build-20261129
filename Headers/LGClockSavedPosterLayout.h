// LGClockSavedPosterLayout — reconstructed from binary metadata (instanceSize=8)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface LGClockSavedPosterLayout : NSObject
{
}
+ (void)clearDepthMaskForPosterCell:(UIView *)cell;
+ (void)updateDepthMaskForPosterCell:(UIView *)cell;
+ (BOOL)isSupported;
+ (BOOL)layoutControllerUsesBottomLayout:(id)layoutController;
+ (CGRect)frameByAdjustingFrame:(CGRect)frame forElement:(id)element boundingRect:(CGRect)boundingRect variant:(NSUInteger)variant layoutController:(id)layoutController;
+ (void)registerComplicationContainerViewController:(UIViewController *)controller;
+ (void)relayoutAnimated:(BOOL)animated;
@end