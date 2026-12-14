#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>

static char kFaceIDLegacyBadgeKey;

@interface FaceIDLegacyBadge : UIView
@end

@implementation FaceIDLegacyBadge

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (!self) return nil;

    self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.62];
    self.layer.cornerRadius = 12.0;
    self.userInteractionEnabled = NO;
    self.isAccessibilityElement = YES;
    self.accessibilityLabel = @"Face ID Legacy visual demo only. It does not authenticate or unlock the device.";

    UIView *ring = [[UIView alloc] initWithFrame:CGRectMake(12.0, 10.0, 38.0, 38.0)];
    ring.backgroundColor = [UIColor clearColor];
    ring.layer.cornerRadius = 19.0;
    ring.layer.borderWidth = 2.0;
    ring.layer.borderColor = [UIColor colorWithRed:0.20 green:0.78 blue:1.0 alpha:1.0].CGColor;
    [self addSubview:ring];

    UILabel *face = [[UILabel alloc] initWithFrame:ring.bounds];
    face.text = @"◉";
    face.textAlignment = NSTextAlignmentCenter;
    face.font = [UIFont systemFontOfSize:22.0];
    face.textColor = [UIColor colorWithRed:0.20 green:0.78 blue:1.0 alpha:1.0];
    [ring addSubview:face];

    UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(60.0, 8.0, 180.0, 23.0)];
    title.text = @"FACE ID LEGACY";
    title.font = [UIFont boldSystemFontOfSize:13.0];
    title.textColor = [UIColor whiteColor];
    [self addSubview:title];

    UILabel *subtitle = [[UILabel alloc] initWithFrame:CGRectMake(60.0, 29.0, 180.0, 20.0)];
    subtitle.text = @"VISUAL DEMO • NO UNLOCK";
    subtitle.font = [UIFont systemFontOfSize:10.0];
    subtitle.textColor = [UIColor colorWithWhite:0.86 alpha:1.0];
    [self addSubview:subtitle];

    return self;
}

@end

%hook SBLockScreenView

- (void)didMoveToWindow {
    %orig;
    if (self.window == nil) return;

    FaceIDLegacyBadge *badge = objc_getAssociatedObject(self, &kFaceIDLegacyBadgeKey);
    if (badge != nil) return;

    CGFloat width = 252.0;
    CGFloat height = 58.0;
    CGFloat x = (CGRectGetWidth(self.bounds) - width) / 2.0;
    CGFloat y = MAX(210.0, CGRectGetHeight(self.bounds) - 154.0);

    badge = [[FaceIDLegacyBadge alloc] initWithFrame:CGRectMake(x, y, width, height)];
    badge.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin;
    [self addSubview:badge];

    objc_setAssociatedObject(self, &kFaceIDLegacyBadgeKey, badge, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

%end
