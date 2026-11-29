#import "LGClockBaseBackdrop.h"
#import "LGClockBaseBlur.h"
#import "LGClockSupport.h"
#import <objc/message.h>
#import <unistd.h>
#import <math.h>

// Evidence: init 0xa1258; applyFilters 0xa4ca8; invalidation 0xa5918.
// This implements the clock host, not the original multi-surface shader registry.
static BOOL LGBackdropSet(id object, NSString *key, id value) {
    if (!object) return NO;
    @try { [object setValue:value forKey:key]; return YES; }
    @catch (NSException *exception) { return NO; }
}
static id LGBackdropGet(id object, NSString *key) {
    @try { return [object valueForKey:key]; }
    @catch (NSException *exception) { return nil; }
}
static id LGBackdropNewFilter(NSString *type) {
    Class cls = NSClassFromString(@"CAFilter");
    SEL selector = NSSelectorFromString(@"filterWithType:");
    if (!cls || ![cls respondsToSelector:selector]) return nil;
    @try { return ((id (*)(id, SEL, id))objc_msgSend)(cls, selector, type); }
    @catch (NSException *exception) { return nil; }
}

@interface LGLiveBackdropView ()
@property(nonatomic, strong) CALayer *refractionLayer;
@property(nonatomic, strong) LGBlurView *nativeBlurView;
@property(nonatomic, copy) NSString *groupName;
@property(nonatomic, copy) NSString *uniqueGroupName;
@property(nonatomic, strong) id attachedFilter;
@property(nonatomic, readwrite) BOOL lgFilterAttached;
@property(nonatomic, readwrite, copy) NSString *lgFilterFailureReason;
@property(nonatomic) BOOL refreshing;
@property(nonatomic) BOOL parameterRefreshVariant;
@property(nonatomic, strong) CAShapeLayer *specularEdge;
@end

@implementation LGLiveBackdropView
// Original +layerClass 0xa1228 returns CALayer. The refraction subclass uses CABackdropLayer.
+ (Class)layerClass { return CALayer.class; }
- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame groupName:nil filterType:nil];
}
- (instancetype)initWithFrame:(CGRect)frame groupName:(NSString *)groupName {
    return [self initWithFrame:frame groupName:groupName filterType:nil];
}
- (instancetype)initWithFrame:(CGRect)frame groupName:(NSString *)groupName filterType:(NSString *)filterType {
    self = [super initWithFrame:frame];
    if (!self) return nil;
    _lgFilterType = [filterType copy];
    _groupName = [groupName copy];
    _uniqueGroupName = [NSString stringWithFormat:@"dylv.liquidglass.p%d.%@", getpid(), NSUUID.UUID.UUIDString];
    _lgShapeRect = CGRectNull;
    _lgBackdropZoom = 1;
    self.backgroundColor = UIColor.clearColor;
    self.userInteractionEnabled = NO;
    self.opaque = NO;
    self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    Class backdrop = NSClassFromString(@"CABackdropLayer");
    if (backdrop && [self.layer isKindOfClass:backdrop]) _refractionLayer = self.layer;
    else if (backdrop) {
        _refractionLayer = [backdrop layer];
        _refractionLayer.frame = self.bounds;
        [self.layer addSublayer:_refractionLayer];
    }
    // Local preference notifications run on main; Darwin preferences are handled by tweak entry.
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(clockParametersChanged:)
                                                 name:kLGClockPrefsChangedNotification object:nil];
    [self applyFilters];
    return self;
}
- (void)dealloc { [[NSNotificationCenter defaultCenter] removeObserver:self]; }
- (CALayer *)lgBackdropLayer { return self.refractionLayer; }
- (NSString *)lgEffectiveFilterType {
    return self.lgFilterType.length ? self.lgFilterType : @"dylv.liquidglass.refraction";
}
- (void)clockParametersChanged:(NSNotification *)notification {
    if (!NSThread.isMainThread) {
        __weak typeof(self) weakSelf = self;
        dispatch_async(dispatch_get_main_queue(), ^{ [weakSelf reapplyFilterForParameterReload]; });
        return;
    }
    [self reapplyFilterForParameterReload];
}
- (void)didMoveToWindow { [super didMoveToWindow]; [self applyFilters]; }
- (void)traitCollectionDidChange:(UITraitCollection *)previous {
    [super traitCollectionDidChange:previous];
    [self reapplyFilterForParameterReload];
}
- (void)setLgFilterType:(NSString *)type {
    if ([_lgFilterType isEqualToString:type]) return;
    _lgFilterType = [type copy]; self.attachedFilter = nil;
    [self applyFilters];
}
- (void)setLgNativeBlurRadiusOverride:(NSNumber *)radius {
    if ([_lgNativeBlurRadiusOverride isEqual:radius]) return;
    _lgNativeBlurRadiusOverride = [radius copy]; [self applyFilters];
}
- (void)setLgSpecularEnabledOverride:(NSNumber *)value {
    _lgSpecularEnabledOverride = [value copy]; [self setNeedsLayout];
}
- (void)setLgSpecularOpacityOverride:(NSNumber *)value {
    _lgSpecularOpacityOverride = [value copy]; [self setNeedsLayout];
}
- (void)setLgBackdropZoom:(CGFloat)zoom {
    _lgBackdropZoom = isfinite(zoom) && zoom > 0 ? zoom : 1;
    [self applyFilters];
}
- (void)setLgShapeRect:(CGRect)rect { _lgShapeRect = rect; [self setNeedsLayout]; }
- (void)setLgShapeCornerRadius:(CGFloat)radius {
    _lgShapeCornerRadius = isfinite(radius) ? MAX(radius, 0) : 0;
    [self setNeedsLayout];
}
- (void)layoutSubviews {
    [super layoutSubviews];
    [CATransaction begin]; [CATransaction setDisableActions:YES];
    self.refractionLayer.frame = self.bounds;
    self.refractionLayer.cornerRadius = self.layer.cornerRadius;
    self.refractionLayer.cornerCurve = self.layer.cornerCurve;
    self.refractionLayer.masksToBounds = self.layer.masksToBounds;
    self.nativeBlurView.frame = self.bounds;
    self.nativeBlurView.layer.cornerRadius = self.layer.cornerRadius;
    self.nativeBlurView.layer.cornerCurve = self.layer.cornerCurve;
    [CATransaction commit];
    [self applyFilters];
}
- (void)updateNativeBlurOverlayWithRadius:(double)radius {
    if (!isfinite(radius)) radius = 0;
    radius = MAX(0, radius);
    // Original suppresses overlay when the view itself is backdrop-backed.
    if (self.refractionLayer == self.layer) radius = 0;
    if (radius <= 0) { [self.nativeBlurView removeFromSuperview]; self.nativeBlurView = nil; return; }
    if (!self.nativeBlurView) {
        self.nativeBlurView = [[LGBlurView alloc] initWithFrame:self.bounds blurRadius:radius];
        self.nativeBlurView.userInteractionEnabled = NO;
        self.nativeBlurView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self insertSubview:self.nativeBlurView atIndex:0];
    }
    self.nativeBlurView.blurRadius = radius;
    self.nativeBlurView.followsSurfaceLiquidity = YES;
    [self.nativeBlurView applyFilters];
}
- (void)applyFilters {
    if (self.refreshing) return;
    self.refreshing = YES;
    @try {
        CALayer *backdrop = self.refractionLayer;
        if (!backdrop) {
            self.lgFilterAttached = NO;
            self.lgFilterFailureReason = @"CABackdropLayer is unavailable";
            return;
        }
        [CATransaction begin]; [CATransaction setDisableActions:YES];
        LGBackdropSet(backdrop, @"layerUsesCoreImageFilters", @NO);
        LGBackdropSet(backdrop, @"windowServerAware", @NO);
        LGBackdropSet(backdrop, @"groupName", self.groupName.length ? self.groupName : self.uniqueGroupName);
        LGBackdropSet(backdrop, @"groupNamespace", @"dylv.liquidglass");
        LGBackdropSet(backdrop, @"ignoresScreenClip", @YES);
        LGBackdropSet(backdrop, @"zoom", @(self.lgBackdropZoom));
        double scale = LG_prefFloat(@"Global.ScaleBudget", 0.75);
        if (!isfinite(scale)) scale = 0.75;
        LGBackdropSet(backdrop, @"scale", @(fmin(1.5, fmax(0.25, scale))));
        [CATransaction commit];
        double blur = self.lgNativeBlurRadiusOverride ? self.lgNativeBlurRadiusOverride.doubleValue : LG_prefFloat(@"Clock.Blur", 6);
        [self updateNativeBlurOverlayWithRadius:blur];
        NSString *type = [self lgEffectiveFilterType];
        NSString *attachedType = LGBackdropGet(self.attachedFilter, @"type");
        BOOL sameType = [attachedType isKindOfClass:NSString.class] && [attachedType isEqualToString:type];
        if (!sameType || ![backdrop.filters containsObject:self.attachedFilter]) {
            id filter = LGBackdropNewFilter(type);
            if (!filter) {
                // In particular, no built-in gaussian filter is mislabeled as the
                // original custom clock refraction shader when registration is absent.
                if (self.attachedFilter) {
                    NSMutableArray *filters = [backdrop.filters mutableCopy];
                    [filters removeObjectIdenticalTo:self.attachedFilter];
                    backdrop.filters = filters;
                }
                self.attachedFilter = nil;
                self.lgFilterAttached = NO;
                self.lgFilterFailureReason = [NSString stringWithFormat:@"CAFilter type %@ is not registered; clock shader registration is required", type];
            } else {
                NSMutableArray *filters = [backdrop.filters mutableCopy] ?: NSMutableArray.new;
                if (self.attachedFilter) [filters removeObjectIdenticalTo:self.attachedFilter];
                [filters addObject:filter];
                backdrop.filters = filters;
                self.attachedFilter = filter;
                self.lgFilterAttached = [backdrop.filters containsObject:filter];
                self.lgFilterFailureReason = self.lgFilterAttached ? nil : @"Core Animation did not retain the requested filter";
                if (self.lgFilterAttached) {
                    [[NSNotificationCenter defaultCenter] postNotificationName:@"LGLiveBackdropViewFilterDidAttach" object:self];
                }
            }
        } else {
            self.lgFilterAttached = YES;
            self.lgFilterFailureReason = nil;
        }
        // The original specular/rim pipeline is not represented by this host.
        // It remains a separately tracked renderer dependency.
    } @finally { self.refreshing = NO; }
}
- (void)lgInvalidateFilterContents {
    self.parameterRefreshVariant = !self.parameterRefreshVariant;
    self.lgFilterAttached = NO;
    if (self.attachedFilter) {
        NSMutableArray *filters = [self.refractionLayer.filters mutableCopy];
        [filters removeObjectIdenticalTo:self.attachedFilter];
        self.refractionLayer.filters = filters;
        self.attachedFilter = nil;
    }
    [self applyFilters];
    [self.refractionLayer setNeedsDisplay];
    [self.layer setNeedsDisplay];
}
- (void)reapplyFilterForParameterReload { [self lgInvalidateFilterContents]; }
@end
