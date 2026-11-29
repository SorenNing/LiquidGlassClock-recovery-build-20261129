// LGClockWidgetDragRelay — reconstructed from binary metadata (instanceSize=24)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface LGClockWidgetDragRelay : NSObject
{
    UIViewController * _controller; // +0x8 (@"UIViewController")
    UIPanGestureRecognizer * _pan; // +0x10 (@"UIPanGestureRecognizer")
}
@property (nonatomic) UIViewController * controller; // [T@"UIViewController",W,N,V_controller]
@property (nonatomic) UIPanGestureRecognizer * pan; // [T@"UIPanGestureRecognizer",&,N,V_pan]
@property (nonatomic) unsigned long long hash; // [TQ,R]
@property (nonatomic) Class superclass; // [T#,R]
@property (nonatomic) NSString * description; // [T@"NSString",R,C]
@property (nonatomic) NSString * debugDescription; // [T@"NSString",?,R,C]
- (BOOL)gestureRecognizerShouldBegin:(UIPanGestureRecognizer *)gesture;
- (void)drag:(UIPanGestureRecognizer *)gesture;
- (UIViewController *)controller;
- (void)setController:(UIViewController *)controller;
- (UIPanGestureRecognizer *)pan;
- (void)setPan:(UIPanGestureRecognizer *)pan;
@end