// LGClockArtworkState — reconstructed from binary metadata (instanceSize=216)
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface LGClockArtworkState : NSObject
{
    BOOL _hasDateRestGeometry; // +0x8 (B)
    BOOL _hasDateRestMinXInOwner; // +0x9 (B)
    BOOL _compact; // +0xa (B)
    BOOL _animating; // +0xb (B)
    BOOL _solidApplied; // +0xc (B)
    BOOL _dateLoggedFinal; // +0xd (B)
    UIView * _subtitle; // +0x10 (@"UIView")
    double _dateRestMinXInOwner; // +0x18 (d)
    double _expandedHeight; // +0x20 (d)
    double _root; // +0x28 (d)
    double _shape; // +0x30 (d)
    double _date; // +0x38 (d)
    double _fromRoot; // +0x40 (d)
    double _fromShape; // +0x48 (d)
    double _fromDate; // +0x50 (d)
    double _began; // +0x58 (d)
    double _lastDateLogTime; // +0x60 (d)
    unsigned long long _dateLogCount; // +0x68 (Q)
    unsigned long long _dateTransition; // +0x70 (Q)
    CGPoint _dateRestCenter; // +0x78 ({CGPoint="x"d"y"d})
    CGRect _dateRestBounds; // +0x88 ({CGRect="origin"{CGPoint="x"d"y"d}"size"{CGSize="width"d"height"d}})
    CGAffineTransform _dateTransform; // +0xa8 ({CGAffineTransform="a"d"b"d"c"d"d"d"tx"d"ty"d})
}
@property (nonatomic) UIView * subtitle; // [T@"UIView",W,N,V_subtitle]
@property (nonatomic) CGAffineTransform dateTransform; // [T{CGAffineTransform=dddddd},N,V_dateTransform]
@property (nonatomic) CGRect dateRestBounds; // [T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_dateRestBounds]
@property (nonatomic) CGPoint dateRestCenter; // [T{CGPoint=dd},N,V_dateRestCenter]
@property (nonatomic) BOOL hasDateRestGeometry; // [TB,N,V_hasDateRestGeometry]
@property (nonatomic) double dateRestMinXInOwner; // [Td,N,V_dateRestMinXInOwner]
@property (nonatomic) BOOL hasDateRestMinXInOwner; // [TB,N,V_hasDateRestMinXInOwner]
@property (nonatomic) double expandedHeight; // [Td,N,V_expandedHeight]
@property (nonatomic) double root; // [Td,N,V_root]
@property (nonatomic) double shape; // [Td,N,V_shape]
@property (nonatomic) double date; // [Td,N,V_date]
@property (nonatomic) double fromRoot; // [Td,N,V_fromRoot]
@property (nonatomic) double fromShape; // [Td,N,V_fromShape]
@property (nonatomic) double fromDate; // [Td,N,V_fromDate]
@property (nonatomic) double began; // [Td,N,V_began]
@property (nonatomic) BOOL compact; // [TB,N,V_compact]
@property (nonatomic) BOOL animating; // [TB,N,V_animating]
@property (nonatomic) BOOL solidApplied; // [TB,N,V_solidApplied]
@property (nonatomic) double lastDateLogTime; // [Td,N,V_lastDateLogTime]
@property (nonatomic) unsigned long long dateLogCount; // [TQ,N,V_dateLogCount]
@property (nonatomic) unsigned long long dateTransition; // [TQ,N,V_dateTransition]
@property (nonatomic) BOOL dateLoggedFinal; // [TB,N,V_dateLoggedFinal]
- (void)captureRestGeometryIfNeeded;
- (void)captureRestMinXInOwner:(double)minX;
- (void)restoreDate;
- (void)update:(BOOL)update;
- (void)dealloc;
- (UIView *)subtitle;
- (void)setSubtitle:(UIView *)value;
- (CGAffineTransform)dateTransform;
- (void)setDateTransform:(CGAffineTransform)value;
- (CGRect)dateRestBounds;
- (void)setDateRestBounds:(CGRect)value;
- (CGPoint)dateRestCenter;
- (void)setDateRestCenter:(CGPoint)value;
- (BOOL)hasDateRestGeometry;
- (void)setHasDateRestGeometry:(BOOL)value;
- (double)dateRestMinXInOwner;
- (void)setDateRestMinXInOwner:(double)value;
- (BOOL)hasDateRestMinXInOwner;
- (void)setHasDateRestMinXInOwner:(BOOL)value;
- (double)expandedHeight;
- (void)setExpandedHeight:(double)value;
- (double)root;
- (void)setRoot:(double)value;
- (double)shape;
- (void)setShape:(double)value;
- (double)date;
- (void)setDate:(double)value;
- (double)fromRoot;
- (void)setFromRoot:(double)value;
- (double)fromShape;
- (void)setFromShape:(double)value;
- (double)fromDate;
- (void)setFromDate:(double)value;
- (double)began;
- (void)setBegan:(double)value;
- (BOOL)compact;
- (void)setCompact:(BOOL)value;
- (BOOL)animating;
- (void)setAnimating:(BOOL)value;
- (BOOL)solidApplied;
- (void)setSolidApplied:(BOOL)value;
- (double)lastDateLogTime;
- (void)setLastDateLogTime:(double)value;
- (unsigned long long)dateLogCount;
- (void)setDateLogCount:(unsigned long long)value;
- (unsigned long long)dateTransition;
- (void)setDateTransition:(unsigned long long)value;
- (BOOL)dateLoggedFinal;
- (void)setDateLoggedFinal:(BOOL)value;
@end