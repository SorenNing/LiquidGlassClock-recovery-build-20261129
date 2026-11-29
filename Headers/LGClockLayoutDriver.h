// LGClockLayoutDriver — reconstructed from binary metadata (instanceSize=24)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface LGClockLayoutDriver : NSObject
{
    CADisplayLink * _displayLink; // +0x8 (@"CADisplayLink")
    double _deadline; // +0x10 (d)
}
@property (nonatomic) CADisplayLink * displayLink; // [T@"CADisplayLink",&,N,V_displayLink]
@property (nonatomic) double deadline; // [Td,N,V_deadline]
- (float)start;
- (void)tick:(CADisplayLink *)link;
- (CADisplayLink *)displayLink;
- (void)setDisplayLink:(CADisplayLink *)link;
- (double)deadline;
- (void)setDeadline:(double)deadline;
@end