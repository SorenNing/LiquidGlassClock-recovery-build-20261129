// LGClockLiteEditorController — reconstructed from binary metadata (instanceSize=104)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockExternal.h"
#import "LGClockLiteState.h"
#import "LGClockResizeHandle.h"

@interface LGClockLiteEditorController : UIViewController
{
    BOOL _closing; // +0x8 (B)
    UIView * _timeView; // +0x10 (@"UIView")
    LGClockLiteState * _state; // +0x18 (@"LGClockLiteState")
    NSDictionary * _previousStyle; // +0x20 (@"NSDictionary")
    NSNumber * _previousProgress; // +0x28 (@"NSNumber")
    UIButton * _box; // +0x30 (@"UIButton")
    LGClockResizeHandle * _handle; // +0x38 (@"LGClockResizeHandle")
    LGButtonView * _cancelButton; // +0x40 (@"LGButtonView")
    LGButtonView * _doneButton; // +0x48 (@"LGButtonView")
    NSMapTable * _hiddenViews; // +0x50 (@"NSMapTable")
    NSMapTable * _gestures; // +0x58 (@"NSMapTable")
    double _scrollTravel; // +0x60 (d)
}
@property (nonatomic) UIView * timeView; // [T@"UIView",W,N,V_timeView]
@property (nonatomic) LGClockLiteState * state; // [T@"LGClockLiteState",&,N,V_state]
@property (nonatomic) NSDictionary * previousStyle; // [T@"NSDictionary",C,N,V_previousStyle]
@property (nonatomic) NSNumber * previousProgress; // [T@"NSNumber",&,N,V_previousProgress]
@property (nonatomic) UIButton * box; // [T@"UIButton",&,N,V_box]
@property (nonatomic) LGClockResizeHandle * handle; // [T@"LGClockResizeHandle",&,N,V_handle]
@property (nonatomic) LGButtonView * cancelButton; // [T@"LGButtonView",&,N,V_cancelButton]
@property (nonatomic) LGButtonView * doneButton; // [T@"LGButtonView",&,N,V_doneButton]
@property (nonatomic) NSMapTable * hiddenViews; // [T@"NSMapTable",&,N,V_hiddenViews]
@property (nonatomic) NSMapTable * gestures; // [T@"NSMapTable",&,N,V_gestures]
@property (nonatomic) double scrollTravel; // [Td,N,V_scrollTravel]
@property (nonatomic) BOOL closing; // [TB,N,V_closing]
- (void)hideView:(UIView *)view;
- (void)viewDidLoad;
- (void)viewDidLayoutSubviews;
- (void)updateClockBox;
- (void)resize:(UIPanGestureRecognizer *)recognizer;
- (void)showFontPanel;
- (void)done;
- (void)cancel;
- (void)finish;
- (UIView *)timeView;
- (void)setTimeView:(UIView *)value;
- (LGClockLiteState *)state;
- (void)setState:(LGClockLiteState *)value;
- (NSDictionary *)previousStyle;
- (void)setPreviousStyle:(NSDictionary *)value;
- (NSNumber *)previousProgress;
- (void)setPreviousProgress:(NSNumber *)value;
- (UIButton *)box;
- (void)setBox:(UIButton *)value;
- (LGClockResizeHandle *)handle;
- (void)setHandle:(LGClockResizeHandle *)value;
- (LGButtonView *)cancelButton;
- (void)setCancelButton:(LGButtonView *)value;
- (LGButtonView *)doneButton;
- (void)setDoneButton:(LGButtonView *)value;
- (NSMapTable *)hiddenViews;
- (void)setHiddenViews:(NSMapTable *)value;
- (NSMapTable *)gestures;
- (void)setGestures:(NSMapTable *)value;
- (double)scrollTravel;
- (void)setScrollTravel:(double)value;
- (BOOL)closing;
- (void)setClosing:(BOOL)value;
@end