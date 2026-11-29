// LGClockEditorState — reconstructed from binary metadata (instanceSize=440)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "LGClockResizeHandle.h"

@interface LGClockEditorState : NSObject
{
    BOOL _installed; // +0x8 (B)
    BOOL _applying; // +0x9 (B)
    BOOL _scrollingEnabled; // +0xa (B)
    BOOL _resizing; // +0xb (B)
    BOOL _widgetsAtTop; // +0xc (B)
    BOOL _widgetPickerLayout; // +0xd (B)
    BOOL _draggingWidgets; // +0xe (B)
    BOOL _remoteWidgetDragging; // +0xf (B)
    BOOL _widgetShrankClock; // +0x10 (B)
    BOOL _widgetAnimating; // +0x11 (B)
    BOOL _clockAnimating; // +0x12 (B)
    BOOL _modern; // +0x13 (B)
    UIViewController * _controller; // +0x18 (@"UIViewController")
    LGClockResizeHandle * _handle; // +0x20 (@"LGClockResizeHandle")
    UIView * _originalEmptySuperview; // +0x28 (@"UIView")
    UIView * _reticleMaterial; // +0x30 (@"UIView")
    double _leadingInset; // +0x38 (d)
    double _trailingInset; // +0x40 (d)
    UILabel * _cropHint; // +0x48 (@"UILabel")
    UIPanGestureRecognizer * _widgetPan; // +0x50 (@"UIPanGestureRecognizer")
    UITapGestureRecognizer * _widgetTap; // +0x58 (@"UITapGestureRecognizer")
    double _widgetDragTop; // +0x60 (d)
    double _widgetStartTop; // +0x68 (d)
    double _widgetAnimationFrom; // +0x70 (d)
    double _widgetAnimationTarget; // +0x78 (d)
    double _widgetAnimationStart; // +0x80 (d)
    double _widgetAnimationDuration; // +0x88 (d)
    double _progress; // +0x90 (d)
    double _clockAnimationFrom; // +0x98 (d)
    double _clockAnimationStart; // +0xa0 (d)
    double _startProgress; // +0xa8 (d)
    double _minimumHeight; // +0xb0 (d)
    double _maximumHeight; // +0xb8 (d)
    id _targetConfiguration; // +0xc0 (@)
    double _weight; // +0xc8 (d)
    double _softness; // +0xd0 (d)
    CGRect _originalTimeFrame; // +0xd8 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGRect _originalInlineFrame; // +0xf8 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGRect _originalWidgetsFrame; // +0x118 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGRect _originalGestureFrame; // +0x138 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGRect _originalMaterialFrame; // +0x158 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGRect _originalCropHintFrame; // +0x178 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGRect _widgetsFrame; // +0x198 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
}
@property (nonatomic) UIViewController * controller; // [T@"UIViewController",W,N,V_controller]
@property (nonatomic) LGClockResizeHandle * handle; // [T@"LGClockResizeHandle",&,N,V_handle]
@property (nonatomic) CGRect originalTimeFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_originalTimeFrame]
@property (nonatomic) CGRect originalInlineFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_originalInlineFrame]
@property (nonatomic) CGRect originalWidgetsFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_originalWidgetsFrame]
@property (nonatomic) CGRect originalGestureFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_originalGestureFrame]
@property (nonatomic) UIView * originalEmptySuperview; // [T@"UIView",W,N,V_originalEmptySuperview]
@property (nonatomic) UIView * reticleMaterial; // [T@"UIView",W,N,V_reticleMaterial]
@property (nonatomic) CGRect originalMaterialFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_originalMaterialFrame]
@property (nonatomic) double leadingInset; // [Td,N,V_leadingInset]
@property (nonatomic) double trailingInset; // [Td,N,V_trailingInset]
@property (nonatomic) UILabel * cropHint; // [T@"UILabel",W,N,V_cropHint]
@property (nonatomic) CGRect originalCropHintFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_originalCropHintFrame]
@property (nonatomic) BOOL installed; // [TB,N,V_installed]
@property (nonatomic) BOOL applying; // [TB,N,V_applying]
@property (nonatomic) BOOL scrollingEnabled; // [TB,N,V_scrollingEnabled]
@property (nonatomic) BOOL resizing; // [TB,N,V_resizing]
@property (nonatomic) UIPanGestureRecognizer * widgetPan; // [T@"UIPanGestureRecognizer",&,N,V_widgetPan]
@property (nonatomic) UITapGestureRecognizer * widgetTap; // [T@"UITapGestureRecognizer",&,N,V_widgetTap]
@property (nonatomic) CGRect widgetsFrame; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_widgetsFrame]
@property (nonatomic) BOOL widgetsAtTop; // [TB,N,V_widgetsAtTop]
@property (nonatomic) BOOL widgetPickerLayout; // [TB,N,V_widgetPickerLayout]
@property (nonatomic) BOOL draggingWidgets; // [TB,N,V_draggingWidgets]
@property (nonatomic) BOOL remoteWidgetDragging; // [TB,N,V_remoteWidgetDragging]
@property (nonatomic) double widgetDragTop; // [Td,N,V_widgetDragTop]
@property (nonatomic) double widgetStartTop; // [Td,N,V_widgetStartTop]
@property (nonatomic) BOOL widgetShrankClock; // [TB,N,V_widgetShrankClock]
@property (nonatomic) BOOL widgetAnimating; // [TB,N,V_widgetAnimating]
@property (nonatomic) double widgetAnimationFrom; // [Td,N,V_widgetAnimationFrom]
@property (nonatomic) double widgetAnimationTarget; // [Td,N,V_widgetAnimationTarget]
@property (nonatomic) double widgetAnimationStart; // [Td,N,V_widgetAnimationStart]
@property (nonatomic) double widgetAnimationDuration; // [Td,N,V_widgetAnimationDuration]
@property (nonatomic) double progress; // [Td,N,V_progress]
@property (nonatomic) BOOL clockAnimating; // [TB,N,V_clockAnimating]
@property (nonatomic) double clockAnimationFrom; // [Td,N,V_clockAnimationFrom]
@property (nonatomic) double clockAnimationStart; // [Td,N,V_clockAnimationStart]
@property (nonatomic) double startProgress; // [Td,N,V_startProgress]
@property (nonatomic) double minimumHeight; // [Td,N,V_minimumHeight]
@property (nonatomic) double maximumHeight; // [Td,N,V_maximumHeight]
@property (nonatomic) id targetConfiguration; // [T@,W,N,V_targetConfiguration]
@property (nonatomic) BOOL modern; // [TB,N,V_modern]
@property (nonatomic) double weight; // [Td,N,V_weight]
@property (nonatomic) double softness; // [Td,N,V_softness]
@property (nonatomic) unsigned long long hash; // [TQ,R]
@property (nonatomic) Class superclass; // [T#,R]
@property (nonatomic) NSString * description; // [T@"NSString",R,C]
@property (nonatomic) NSString * debugDescription; // [T@"NSString",?,R,C]
- (double)displayProgress;
- (void)shrinkClock;
- (void)layoutWidgetsWithDuration:(double)duration;
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)recognizer shouldReceiveTouch:(UITouch *)touch;
- (BOOL)gestureRecognizerShouldBegin:(UIGestureRecognizer *)recognizer;
- (void)tapWidgets:(UITapGestureRecognizer *)recognizer;
- (void)dragWidgets:(UIPanGestureRecognizer *)recognizer;
- (void)dragWidgetsWithState:(UIGestureRecognizerState)state translation:(CGPoint)translation;
- (void)persistProgress;
- (void)stageProgress;
- (void)stageWidgetPosition;
- (void)drag:(UIPanGestureRecognizer *)recognizer;
- (UIViewController *)controller;
- (void)setController:(UIViewController *)value;
- (LGClockResizeHandle *)handle;
- (void)setHandle:(LGClockResizeHandle *)value;
- (CGRect)originalTimeFrame;
- (void)setOriginalTimeFrame:(CGRect)value;
- (CGRect)originalInlineFrame;
- (void)setOriginalInlineFrame:(CGRect)value;
- (CGRect)originalWidgetsFrame;
- (void)setOriginalWidgetsFrame:(CGRect)value;
- (CGRect)originalGestureFrame;
- (void)setOriginalGestureFrame:(CGRect)value;
- (UIView *)originalEmptySuperview;
- (void)setOriginalEmptySuperview:(UIView *)value;
- (UIView *)reticleMaterial;
- (void)setReticleMaterial:(UIView *)value;
- (CGRect)originalMaterialFrame;
- (void)setOriginalMaterialFrame:(CGRect)value;
- (double)leadingInset;
- (void)setLeadingInset:(double)value;
- (double)trailingInset;
- (void)setTrailingInset:(double)value;
- (UILabel *)cropHint;
- (void)setCropHint:(UILabel *)value;
- (CGRect)originalCropHintFrame;
- (void)setOriginalCropHintFrame:(CGRect)value;
- (BOOL)installed;
- (void)setInstalled:(BOOL)value;
- (BOOL)applying;
- (void)setApplying:(BOOL)value;
- (BOOL)scrollingEnabled;
- (void)setScrollingEnabled:(BOOL)value;
- (BOOL)resizing;
- (void)setResizing:(BOOL)value;
- (UIPanGestureRecognizer *)widgetPan;
- (void)setWidgetPan:(UIPanGestureRecognizer *)value;
- (UITapGestureRecognizer *)widgetTap;
- (void)setWidgetTap:(UITapGestureRecognizer *)value;
- (CGRect)widgetsFrame;
- (void)setWidgetsFrame:(CGRect)value;
- (BOOL)widgetsAtTop;
- (void)setWidgetsAtTop:(BOOL)value;
- (BOOL)widgetPickerLayout;
- (void)setWidgetPickerLayout:(BOOL)value;
- (BOOL)draggingWidgets;
- (void)setDraggingWidgets:(BOOL)value;
- (BOOL)remoteWidgetDragging;
- (void)setRemoteWidgetDragging:(BOOL)value;
- (double)widgetDragTop;
- (void)setWidgetDragTop:(double)value;
- (double)widgetStartTop;
- (void)setWidgetStartTop:(double)value;
- (BOOL)widgetShrankClock;
- (void)setWidgetShrankClock:(BOOL)value;
- (BOOL)widgetAnimating;
- (void)setWidgetAnimating:(BOOL)value;
- (double)widgetAnimationFrom;
- (void)setWidgetAnimationFrom:(double)value;
- (double)widgetAnimationTarget;
- (void)setWidgetAnimationTarget:(double)value;
- (double)widgetAnimationStart;
- (void)setWidgetAnimationStart:(double)value;
- (double)widgetAnimationDuration;
- (void)setWidgetAnimationDuration:(double)value;
- (double)progress;
- (void)setProgress:(double)value;
- (BOOL)clockAnimating;
- (void)setClockAnimating:(BOOL)value;
- (double)clockAnimationFrom;
- (void)setClockAnimationFrom:(double)value;
- (double)clockAnimationStart;
- (void)setClockAnimationStart:(double)value;
- (double)startProgress;
- (void)setStartProgress:(double)value;
- (double)minimumHeight;
- (void)setMinimumHeight:(double)value;
- (double)maximumHeight;
- (void)setMaximumHeight:(double)value;
- (id)targetConfiguration;
- (void)setTargetConfiguration:(id)value;
- (BOOL)modern;
- (void)setModern:(BOOL)value;
- (double)weight;
- (void)setWeight:(double)value;
- (double)softness;
- (void)setSoftness:(double)value;
@end