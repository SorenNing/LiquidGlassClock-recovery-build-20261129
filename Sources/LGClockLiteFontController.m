// LGClockLiteFontController.m
// Compact "font" page pushed from the clock editor: a translucent backdrop,
// the shared LGClockFontPanel and a foot note under the weight slider.
#import "LGClockLiteFontController.h"
#import "LGClockFontPanel.h"
#import "LGClockLiteState.h"
#import "LGClockSupport.h"

// height of `text` when wrapped to `width` (helper at 0x6f6a8)
static CGFloat LGClockTextHeight(UILabel *label, CGFloat width) {
    NSString *text = label.text;
    if (!text.length) {
        return 0.0;
    }
    CGSize size = [text boundingRectWithSize:CGSizeMake(width, CGFLOAT_MAX)
                                     options:NSStringDrawingUsesLineFragmentOrigin
                                  attributes:@{NSFontAttributeName: label.font}
                                     context:nil].size;
    return ceil(size.height);
}

@implementation LGClockLiteFontController

// original IMP 0x6f1cc
- (void)viewDidLoad {
    [super viewDidLoad];

    self.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;

    UIVisualEffectView *backdrop =
        [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:17]];
    backdrop.frame = self.view.bounds;
    backdrop.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [self.view addSubview:backdrop];

    LGClockFontPanel *panel = [[LGClockFontPanel alloc] initWithPicker:self state:self.state];
    self.panel = panel;
    self.panel.mode.hidden = YES;

    self.additionalSafeAreaInsets = UIEdgeInsetsMake(17.0, 0.0, 0.0, 0.0);

    UILabel *footer = [UILabel new];
    self.footer = footer;
    footer.font = [UIFont systemFontOfSize:13.0 weight:UIFontWeightRegular];
    footer.textColor = [UIColor secondaryLabelColor];
    footer.numberOfLines = 0;
    footer.text = LGLocalized(@"prefs.clock_editor.color_footer");
    [self.view addSubview:footer];
}

// original IMP 0x6f4d8
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];

    [self.panel layout];

    CGRect weightFrame = self.panel.weightPanel.frame;
    CGFloat width = CGRectGetWidth(weightFrame) - 28.0;
    CGFloat x = CGRectGetMinX(weightFrame) + 14.0;
    CGFloat y = CGRectGetMaxY(weightFrame) + 8.0;
    CGFloat height = LGClockTextHeight(self.footer, width);

    self.footer.frame = CGRectMake(x, y, width, height);
}

// original IMPs 0x6f7b4 / 0x6f7c4 / 0x6f7d8 / 0x6f7e8 / 0x6f7fc / 0x6f80c
- (LGClockLiteState *)state {
    return _state;
}

- (void)setState:(LGClockLiteState *)state {
    _state = state;
}

- (LGClockFontPanel *)panel {
    return _panel;
}

- (void)setPanel:(LGClockFontPanel *)panel {
    _panel = panel;
}

- (UILabel *)footer {
    return _footer;
}

- (void)setFooter:(UILabel *)footer {
    _footer = footer;
}

- (void).cxx_destruct {
    _state = nil;
    _panel = nil;
    _footer = nil;
}

@end
