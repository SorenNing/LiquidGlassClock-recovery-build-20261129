// LGClockFontPanel — reconstructed from binary metadata (instanceSize=120)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockEditorState.h"
#import "LGClockLiteState.h"
#import "LGClockExternal.h"

@interface LGClockFontPanel : NSObject
{
    UIViewController * _picker; // +0x8 (@"UIViewController")
    LGClockEditorState * _state; // +0x10 (@"LGClockEditorState")
    UISegmentedControl * _mode; // +0x18 (@"UISegmentedControl")
    UIView * _weightPanel; // +0x20 (@"UIView")
    UISlider * _slider; // +0x28 (@"UISlider")
    UILabel * _label; // +0x30 (@"UILabel")
    UIButton * _valueButton; // +0x38 (@"UIButton")
    UISlider * _softnessSlider; // +0x40 (@"UISlider")
    UILabel * _softnessLabel; // +0x48 (@"UILabel")
    UIButton * _softnessValueButton; // +0x50 (@"UIButton")
    UIStackView * _componentStack; // +0x58 (@"UIStackView")
    UIViewController * _nativeFontController; // +0x60 (@"UIViewController")
    UIView * _modeContainer; // +0x68 (@"UIView")
    UIView * _weightContainer; // +0x70 (@"UIView")
}
@property (nonatomic) UIViewController * picker; // [T@"UIViewController",W,N,V_picker]
@property (nonatomic) LGClockEditorState * state; // [T@"LGClockEditorState",W,N,V_state]
@property (nonatomic) UISegmentedControl * mode; // [T@"UISegmentedControl",&,N,V_mode]
@property (nonatomic) UIView * weightPanel; // [T@"UIView",&,N,V_weightPanel]
@property (nonatomic) UISlider * slider; // [T@"UISlider",&,N,V_slider]
@property (nonatomic) UILabel * label; // [T@"UILabel",&,N,V_label]
@property (nonatomic) UIButton * valueButton; // [T@"UIButton",&,N,V_valueButton]
@property (nonatomic) UISlider * softnessSlider; // [T@"UISlider",&,N,V_softnessSlider]
@property (nonatomic) UILabel * softnessLabel; // [T@"UILabel",&,N,V_softnessLabel]
@property (nonatomic) UIButton * softnessValueButton; // [T@"UIButton",&,N,V_softnessValueButton]
@property (nonatomic) UIStackView * componentStack; // [T@"UIStackView",W,N,V_componentStack]
@property (nonatomic) UIViewController * nativeFontController; // [T@"UIViewController",W,N,V_nativeFontController]
@property (nonatomic) UIView * modeContainer; // [T@"UIView",&,N,V_modeContainer]
@property (nonatomic) UIView * weightContainer; // [T@"UIView",&,N,V_weightContainer]
- (instancetype)initWithPicker:(id)picker;
- (instancetype)initWithPicker:(id)picker state:(id)state;
- (void)layout;
- (void)editWeight:(UIButton *)sender;
- (void)changeMode:(UISegmentedControl *)sender;
- (double)desiredDetentFromNative:(double)native;
- (void)updateDetents;
- (void)changeWeight:(UISlider *)sender;
- (void)saveWeight:(UISlider *)sender;
- (UIViewController *)picker;
- (void)setPicker:(UIViewController *)value;
- (LGClockEditorState *)state;
- (void)setState:(LGClockEditorState *)value;
- (UISegmentedControl *)mode;
- (void)setMode:(UISegmentedControl *)value;
- (UIView *)weightPanel;
- (void)setWeightPanel:(UIView *)value;
- (UISlider *)slider;
- (void)setSlider:(UISlider *)value;
- (UILabel *)label;
- (void)setLabel:(UILabel *)value;
- (UIButton *)valueButton;
- (void)setValueButton:(UIButton *)value;
- (UISlider *)softnessSlider;
- (void)setSoftnessSlider:(UISlider *)value;
- (UILabel *)softnessLabel;
- (void)setSoftnessLabel:(UILabel *)value;
- (UIButton *)softnessValueButton;
- (void)setSoftnessValueButton:(UIButton *)value;
- (UIStackView *)componentStack;
- (void)setComponentStack:(UIStackView *)value;
- (UIViewController *)nativeFontController;
- (void)setNativeFontController:(UIViewController *)value;
- (UIView *)modeContainer;
- (void)setModeContainer:(UIView *)value;
- (UIView *)weightContainer;
- (void)setWeightContainer:(UIView *)value;
@end