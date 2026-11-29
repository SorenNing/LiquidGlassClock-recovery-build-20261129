// LGClockLiteEntry — reconstructed from binary metadata (instanceSize=16)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

@interface LGClockLiteEntry : NSObject
{
    UIWindow * _window; // +0x8 (@"UIWindow")
}
@property (nonatomic) UIWindow * window; // [T@"UIWindow",W,N,V_window]
@property (nonatomic) unsigned long long hash; // [TQ,R]
@property (nonatomic) Class superclass; // [T#,R]
@property (nonatomic) NSString * description; // [T@"NSString",R,C]
@property (nonatomic) NSString * debugDescription; // [T@"NSString",?,R,C]
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)recognizer shouldReceiveTouch:(UITouch *)touch;
- (void)hold:(UILongPressGestureRecognizer *)recognizer;
- (UIWindow *)window;
- (void)setWindow:(UIWindow *)window;
@end