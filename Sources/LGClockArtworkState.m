
#import "LGClockArtworkState.h"
#import "LGClockSupport.h"
#import <QuartzCore/QuartzCore.h>

@implementation LGClockArtworkState
// original IMP 0x666f8 — remember where the date label naturally sits so the
// morph animation has a target to return to.
- (void)captureRestGeometryIfNeeded {
    if (self.hasDateRestGeometry) return;
    if (self.compact) return;
    if (self.animating) return;

    UIView *subtitle = self.subtitle;
    if (!subtitle) return;

    CGAffineTransform transform = subtitle.transform;
    if (!CGAffineTransformIsIdentity(transform) &&
        !CGAffineTransformEqualToTransform(transform, self.dateTransform)) {
        return;
    }

    self.dateRestBounds = subtitle.bounds;
    self.dateRestCenter = subtitle.center;

    if (!CGAffineTransformIsIdentity(transform)) {
        self.dateTransform = transform;
    }
    self.hasDateRestGeometry = YES;
}
// original IMP 0x6687c
- (void)captureRestMinXInOwner:(double)minX {
    if (self.hasDateRestMinXInOwner) return;
    if (self.compact) return;

    self.dateRestMinXInOwner = minX;
    if (!self.animating) {
        self.hasDateRestMinXInOwner = YES;
    }
}
// original IMP 0x668fc
- (void)restoreDate {
    UIView *subtitle = self.subtitle;
    if (!subtitle) return;

    [UIView performWithoutAnimation:^{
        subtitle.bounds = self.dateRestBounds;
        subtitle.center = self.dateRestCenter;
        subtitle.transform = self.dateTransform;
    }];
}
// original IMP 0x66a84 — drives the compact <-> expanded artwork morph.
// The animator reads from{Root,Shape,Date} and interpolates to the live
// root/shape/date values; this only flips the state and stamps the start.
- (void)update:(BOOL)update {
    CACurrentMediaTime();

    if (self.animating) {
        // a transition is in flight; the animator owns the values now
        return;
    }

    BOOL targetCompact = update ? !self.compact : self.compact;
    if (targetCompact == self.compact) {
        return;
    }

    [self captureRestGeometryIfNeeded];

    self.fromRoot  = self.root;
    self.fromShape = self.shape;
    self.fromDate  = self.date;

    self.compact = targetCompact;
    self.dateTransition = (unsigned long long)(CACurrentMediaTime() * 1000.0);
    self.lastDateLogTime = 0.0;
    self.dateLogCount = 0;
    self.dateLoggedFinal = NO;
    self.began = CACurrentMediaTime();
    self.animating = YES;

    LGLog(@"[ClockArtworkDate] transition-start #%llu %@ from={root=%.3f shape=%.3f date=%.3f} subtitle=%p transform=%@",
         self.dateTransition,
         targetCompact ? @"compact" : @"expanded",
         self.fromRoot, self.fromShape, self.fromDate,
         self.subtitle,
         NSStringFromCGAffineTransform(self.subtitle.transform));

    if (UIAccessibilityIsReduceMotionEnabled()) {
        self.animating = NO;
        self.dateLoggedFinal = YES;
    }
}

// original IMP 0x66f08
- (void)dealloc {
    [self restoreDate];
}
// original IMP 0x66f50
- (UIView *)subtitle {
    return _subtitle;
}
// original IMP 0x66f7c
- (void)setSubtitle:(UIView *)value {
    _subtitle = value;
}
// original IMP 0x66f88
- (CGAffineTransform)dateTransform {
    return _dateTransform;
}
// original IMP 0x66fa0
- (void)setDateTransform:(CGAffineTransform)value {
    _dateTransform = value;
}
// original IMP 0x66fb8
- (CGRect)dateRestBounds {
    return _dateRestBounds;
}
// original IMP 0x66fc4
- (void)setDateRestBounds:(CGRect)value {
    _dateRestBounds = value;
}
// original IMP 0x66fd0
- (CGPoint)dateRestCenter {
    return _dateRestCenter;
}
// original IMP 0x66fd8
- (void)setDateRestCenter:(CGPoint)value {
    _dateRestCenter = value;
}
// original IMP 0x66fe0
- (BOOL)hasDateRestGeometry {
    return _hasDateRestGeometry;
}
// original IMP 0x66fe8
- (void)setHasDateRestGeometry:(BOOL)value {
    _hasDateRestGeometry = value;
}
// original IMP 0x66ff0
- (double)dateRestMinXInOwner {
    return _dateRestMinXInOwner;
}
// original IMP 0x66ff8
- (void)setDateRestMinXInOwner:(double)value {
    _dateRestMinXInOwner = value;
}
// original IMP 0x67000
- (BOOL)hasDateRestMinXInOwner {
    return _hasDateRestMinXInOwner;
}
// original IMP 0x67008
- (void)setHasDateRestMinXInOwner:(BOOL)value {
    _hasDateRestMinXInOwner = value;
}
// original IMP 0x67010
- (double)expandedHeight {
    return _expandedHeight;
}
// original IMP 0x67018
- (void)setExpandedHeight:(double)value {
    _expandedHeight = value;
}
// original IMP 0x67020
- (double)root {
    return _root;
}
// original IMP 0x67028
- (void)setRoot:(double)value {
    _root = value;
}
// original IMP 0x67030
- (double)shape {
    return _shape;
}
// original IMP 0x67038
- (void)setShape:(double)value {
    _shape = value;
}
// original IMP 0x67040
- (double)date {
    return _date;
}
// original IMP 0x67048
- (void)setDate:(double)value {
    _date = value;
}
// original IMP 0x67050
- (double)fromRoot {
    return _fromRoot;
}
// original IMP 0x67058
- (void)setFromRoot:(double)value {
    _fromRoot = value;
}
// original IMP 0x67060
- (double)fromShape {
    return _fromShape;
}
// original IMP 0x67068
- (void)setFromShape:(double)value {
    _fromShape = value;
}
// original IMP 0x67070
- (double)fromDate {
    return _fromDate;
}
// original IMP 0x67078
- (void)setFromDate:(double)value {
    _fromDate = value;
}
// original IMP 0x67080
- (double)began {
    return _began;
}
// original IMP 0x67088
- (void)setBegan:(double)value {
    _began = value;
}
// original IMP 0x67090
- (BOOL)compact {
    return _compact;
}
// original IMP 0x67098
- (void)setCompact:(BOOL)value {
    _compact = value;
}
// original IMP 0x670a0
- (BOOL)animating {
    return _animating;
}
// original IMP 0x670a8
- (void)setAnimating:(BOOL)value {
    _animating = value;
}
// original IMP 0x670b0
- (BOOL)solidApplied {
    return _solidApplied;
}
// original IMP 0x670b8
- (void)setSolidApplied:(BOOL)value {
    _solidApplied = value;
}
// original IMP 0x670c0
- (double)lastDateLogTime {
    return _lastDateLogTime;
}
// original IMP 0x670c8
- (void)setLastDateLogTime:(double)value {
    _lastDateLogTime = value;
}
// original IMP 0x670d0
- (unsigned long long)dateLogCount {
    return _dateLogCount;
}
// original IMP 0x670d8
- (void)setDateLogCount:(unsigned long long)value {
    _dateLogCount = value;
}
// original IMP 0x670e0
- (unsigned long long)dateTransition {
    return _dateTransition;
}
// original IMP 0x670e8
- (void)setDateTransition:(unsigned long long)value {
    _dateTransition = value;
}
// original IMP 0x670f0
- (BOOL)dateLoggedFinal {
    return _dateLoggedFinal;
}
// original IMP 0x670f8
- (void)setDateLoggedFinal:(BOOL)value {
    _dateLoggedFinal = value;
}



- (void).cxx_destruct {
    _subtitle = nil;
}
@end