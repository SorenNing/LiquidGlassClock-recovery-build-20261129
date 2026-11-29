// LGClockResizeHandle — reconstructed from binary metadata (instanceSize=16)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockExternal.h"

@interface LGClockResizeHandle : LGButtonView
{
    id _adjust; // +0x8 (@?)
}
@property (nonatomic) id adjust; // [T@?,C,N,V_adjust]
- (instancetype)initWithFrame:(CGRect)frame;
- (void)commonInitWithBlurRadius:(double)blurRadius;
- (void)unclipHierarchy;
- (void)updateShapeWithTransform:(CGAffineTransform)transform shiftX:(CGFloat)shiftX shiftY:(CGFloat)shiftY;
- (void)accessibilityIncrement;
- (void)accessibilityDecrement;
- (id)adjust;
- (void)setAdjust:(id)adjust;
@end