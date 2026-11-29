// LGClockLiteFontController — reconstructed from binary metadata (instanceSize=32)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockLiteState.h"
#import "LGClockFontPanel.h"

@interface LGClockLiteFontController : UIViewController
{
    LGClockLiteState * _state; // +0x8 (@"LGClockLiteState")
    LGClockFontPanel * _panel; // +0x10 (@"LGClockFontPanel")
    UILabel * _footer; // +0x18 (@"UILabel")
}
@property (nonatomic) LGClockLiteState * state; // [T@"LGClockLiteState",&,N,V_state]
@property (nonatomic) LGClockFontPanel * panel; // [T@"LGClockFontPanel",&,N,V_panel]
@property (nonatomic) UILabel * footer; // [T@"UILabel",&,N,V_footer]
- (void)viewDidLoad;
- (void)viewDidLayoutSubviews;
- (LGClockLiteState *)state;
- (void)setState:(LGClockLiteState *)state;
- (LGClockFontPanel *)panel;
- (void)setPanel:(LGClockFontPanel *)panel;
- (UILabel *)footer;
- (void)setFooter:(UILabel *)footer;
@end