
#import "LGClockFontPanel.h"
#import "LGClockSupport.h"

@implementation LGClockFontPanel
// original IMP 0x6c4b4
- (instancetype)initWithPicker:(id)picker {
    return [self initWithPicker:picker state:[[LGClockLiteState alloc] init]];
}
// original IMP 0x6c574
- (instancetype)initWithPicker:(id)picker state:(id)state {
    self = [super init];
    if (!self) {
        return nil;
    }

    self.picker = picker;
    self.state = state;

    UISegmentedControl *mode = [[UISegmentedControl alloc] initWithItems:@[@"Native", @"Modern"]];
    self.mode = mode;
    [mode setSelectedSegmentIndex:self.state.modern ? 1 : 0];
    [mode addTarget:self action:@selector(changeMode:) forControlEvents:UIControlEventValueChanged];
    [[picker view] addSubview:mode];

    UIView *weightPanel = [UIView new];
    self.weightPanel = weightPanel;
    weightPanel.layer.cornerRadius = 23.25;
    if ([weightPanel.layer respondsToSelector:@selector(setCornerCurve:)]) {
        weightPanel.layer.cornerCurve = kCACornerCurveContinuous;
    }
    weightPanel.clipsToBounds = YES;

    LGVibranceView *vibrancy = [[LGVibranceView alloc] initWithFrame:weightPanel.bounds
                                                         saturation:kLGClockVibranceSaturation
                                                           contrast:kLGClockVibranceBrightness];
    [vibrancy setBrightness:kLGClockTintAlphaBase];
    vibrancy.userInteractionEnabled = NO;
    vibrancy.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [weightPanel addSubview:vibrancy];

    UILabel *label = [UILabel new];
    self.label = label;
    label.font = [UIFont systemFontOfSize:17.0 weight:UIFontWeightRegular];
    label.textColor = [UIColor labelColor];
    label.text = @"Weight";
    [weightPanel addSubview:label];

    UIButton *valueButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.valueButton = valueButton;
    [weightPanel addSubview:valueButton];

    UISlider *slider = [[UISlider alloc] init];
    self.slider = slider;
    slider.minimumValue = 0.0;
    slider.maximumValue = 1.0;
    [slider addTarget:self action:@selector(changeWeight:) forControlEvents:UIControlEventValueChanged];
    [slider addTarget:self action:@selector(saveWeight:) forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside];
    [weightPanel addSubview:slider];

    return self;
}
// original IMP 0x6d390
- (void)layout {
    UIView *pickerView = [self.picker view];
    UIView *modeContainer = nil;
    if ([self.picker respondsToSelector:@selector(modeContainer)]) {
        modeContainer = [self.picker modeContainer];
    }

    if (self.componentStack) {
        if (modeContainer) {
            modeContainer.hidden = NO;
        }
    } else {
        if (modeContainer) {
            [modeContainer setHidden:self.state.modern];
        }
    }

    self.nativeFontController.view.hidden = self.state.modern;
    self.weightContainer.hidden = self.state.modern;
    self.weightPanel.hidden = !self.state.modern;

    CGRect bounds = pickerView.bounds;
    UIEdgeInsets insets = pickerView.safeAreaInsets;
    CGFloat width = CGRectGetWidth(bounds);

    if (!self.componentStack) {
        self.mode.frame = CGRectMake(insets.left + 16.0, insets.top + 8.0,
                                     width - insets.left - insets.right - 32.0, 32.0);
    }

    CGFloat panelY = CGRectGetMaxY(self.mode.frame) + 12.0;
    self.weightPanel.frame = CGRectMake(insets.left + 16.0, panelY,
                                        width - insets.left - insets.right - 32.0, 72.0);

    if (self.componentStack) {
        self.mode.frame = CGRectMake(insets.left + 16.0, insets.top + 8.0,
                                     width - insets.left - insets.right - 32.0, 32.0);
        self.weightPanel.frame = CGRectMake(insets.left + 16.0, CGRectGetMaxY(self.mode.frame) + 12.0,
                                            width - insets.left - insets.right - 32.0, 72.0);
    }

    CGRect panelBounds = self.weightPanel.bounds;
    id backdrop = self.weightPanel.subviews.firstObject;
    if ([backdrop isKindOfClass:[UIView class]]) {
        [(UIView *)backdrop setFrame:panelBounds];
    }

    self.label.frame = CGRectMake(14.0, 8.0, 120.0, 24.0);
    self.valueButton.frame = CGRectMake(panelBounds.size.width - 74.0, 8.0, 60.0, 24.0);

    NSString *title = [NSString stringWithFormat:@"%.0f", self.state.weight];
    if (![self.valueButton.currentTitle isEqualToString:title]) {
        [UIView performWithoutAnimation:^{
            [self.valueButton setTitle:title forState:UIControlStateNormal];
        }];
    }

    self.slider.frame = CGRectMake(14.0, 40.0, panelBounds.size.width - 28.0, 28.0);
}
// original IMP 0x6dca4 — type an exact value instead of dragging the slider
- (void)editWeight:(UIButton *)sender {
    UISlider *slider = (sender == self.softnessValueButton) ? self.softnessSlider : self.slider;
    if (!slider) {
        return;
    }

    NSString *message = [NSString stringWithFormat:@"Enter a value from %.0f to %.0f.",
                         slider.minimumValue, slider.maximumValue];
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Weight"
                                                                  message:message
                                                           preferredStyle:UIAlertControllerStyleAlert];
    __weak typeof(self) weakSelf = self;
    __weak UISlider *weakSlider = slider;
    [alert addTextFieldWithConfigurationHandler:^(UITextField *field) {
        field.keyboardType = UIKeyboardTypeDecimalPad;
        field.text = [NSString stringWithFormat:@"%.0f", weakSlider.value];
    }];

    [alert addAction:[UIAlertAction actionWithTitle:@"Cancel"
                                              style:UIAlertActionStyleCancel
                                            handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"Apply"
                                              style:UIAlertActionStyleDefault
                                            handler:^(UIAlertAction *action) {
        double value = [alert.textFields.firstObject.text doubleValue];
        weakSlider.value = value;
        [weakSelf changeWeight:weakSlider];
        [weakSelf saveWeight:weakSlider];
    }]];

    [[self.picker view] presentViewController:alert animated:YES completion:nil];
}
// original IMP 0x6e2b8
- (void)changeMode:(UISegmentedControl *)sender {
    self.state.modern = (sender.selectedSegmentIndex == 1);
    [self.state stageProgress];
    [self.state persistProgress];

    id controller = self.state.controller;
    if ([controller respondsToSelector:@selector(updateDetents)]) {
        [controller updateDetents];
    }
    [self layout];
}
// original IMP 0x6e3ac
- (double)desiredDetentFromNative:(double)native {
    double height = [self.nativeFontController estimatedHeight];
    if (height <= 0.0) {
        height = native;
    }
    if (self.state.modern) {
        height = MAX(height, 220.0);
    }
    return height;
}
// original IMP 0x6e444 — refresh the sheet detent when the mode changes
- (void)updateDetents {
    UIViewController *picker = (UIViewController *)self.picker;
    UINavigationController *navigation = [picker navigationController];
    if (!navigation) {
        navigation = (UINavigationController *)picker;
    }

    UISheetPresentationController *sheet = [navigation sheetPresentationController];
    if (!sheet) {
        return;
    }

    __weak typeof(self) weakSelf = self;
    UISheetPresentationControllerDetent *detent =
        [UISheetPresentationControllerDetent customDetentWithIdentifier:@"LGClockLiteFont"
                                                               resolver:^CGFloat(id<UISheetPresentationControllerDetentResolutionContext> context) {
            return [weakSelf desiredDetentFromNative:context.maximumDetentValue];
        }];
    [UIView performWithoutAnimation:^{
        sheet.detents = @[detent];
        [sheet animateChanges];
    }];
}
// original IMP 0x6e8a0
- (void)changeWeight:(UISlider *)sender {
    BOOL isSoftness = (sender == self.softnessSlider);
    if (isSoftness) {
        self.state.softness = sender.value;
    } else {
        self.state.weight = sender.value;
    }

    sender.accessibilityValue = [NSString stringWithFormat:@"%.0f", sender.value];
    [self.state stageProgress];
    [self layout];
}
// original IMP 0x6e9cc
- (void)saveWeight:(UISlider *)sender {
    [self.state persistProgress];
}
// original IMP 0x6ea10
- (UIViewController *)picker {
    return _picker;
}
// original IMP 0x6ea3c
- (void)setPicker:(UIViewController *)value {
    _picker = value;
}
// original IMP 0x6ea48
- (LGClockEditorState *)state {
    return _state;
}
// original IMP 0x6ea74
- (void)setState:(LGClockEditorState *)value {
    _state = value;
}
// original IMP 0x6ea80
- (UISegmentedControl *)mode {
    return _mode;
}
// original IMP 0x6ea88
- (void)setMode:(UISegmentedControl *)value {
    _mode = value;
}
// original IMP 0x6ea94
- (UIView *)weightPanel {
    return _weightPanel;
}
// original IMP 0x6ea9c
- (void)setWeightPanel:(UIView *)value {
    _weightPanel = value;
}
// original IMP 0x6eaa8
- (UISlider *)slider {
    return _slider;
}
// original IMP 0x6eab0
- (void)setSlider:(UISlider *)value {
    _slider = value;
}
// original IMP 0x6eabc
- (UILabel *)label {
    return _label;
}
// original IMP 0x6eac4
- (void)setLabel:(UILabel *)value {
    _label = value;
}
// original IMP 0x6ead0
- (UIButton *)valueButton {
    return _valueButton;
}
// original IMP 0x6ead8
- (void)setValueButton:(UIButton *)value {
    _valueButton = value;
}
// original IMP 0x6eae4
- (UISlider *)softnessSlider {
    return _softnessSlider;
}
// original IMP 0x6eaec
- (void)setSoftnessSlider:(UISlider *)value {
    _softnessSlider = value;
}
// original IMP 0x6eaf8
- (UILabel *)softnessLabel {
    return _softnessLabel;
}
// original IMP 0x6eb00
- (void)setSoftnessLabel:(UILabel *)value {
    _softnessLabel = value;
}
// original IMP 0x6eb0c
- (UIButton *)softnessValueButton {
    return _softnessValueButton;
}
// original IMP 0x6eb14
- (void)setSoftnessValueButton:(UIButton *)value {
    _softnessValueButton = value;
}
// original IMP 0x6eb20
- (UIStackView *)componentStack {
    return _componentStack;
}
// original IMP 0x6eb4c
- (void)setComponentStack:(UIStackView *)value {
    _componentStack = value;
}
// original IMP 0x6eb58
- (UIViewController *)nativeFontController {
    return _nativeFontController;
}
// original IMP 0x6eb84
- (void)setNativeFontController:(UIViewController *)value {
    _nativeFontController = value;
}
// original IMP 0x6eb90
- (UIView *)modeContainer {
    return _modeContainer;
}
// original IMP 0x6eb98
- (void)setModeContainer:(UIView *)value {
    _modeContainer = value;
}
// original IMP 0x6eba4
- (UIView *)weightContainer {
    return _weightContainer;
}
// original IMP 0x6ebac
- (void)setWeightContainer:(UIView *)value {
    _weightContainer = value;
}



- (void).cxx_destruct {
    _picker = nil;
    _state = nil;
    _mode = nil;
    _weightPanel = nil;
    _slider = nil;
    _label = nil;
    _valueButton = nil;
    _softnessSlider = nil;
    _softnessLabel = nil;
    _softnessValueButton = nil;
    _componentStack = nil;
    _nativeFontController = nil;
    _modeContainer = nil;
    _weightContainer = nil;
}
@end