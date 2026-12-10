/* The HUD: rows the libraries keep over the game, in a box at its bottom left (hud): each a label, a bar (a value 0..1)
   and a text, in a colour. A row is its library's by the owner it was set with (a string literal of the library's:
   its image), so two libraries' keys never meet, and a library's rows go once it is out (hud_drop_stale, at the
   commit). Set from any thread; the box is rebuilt on the Mac's main thread, the latest spec of a row winning. */

#include "loader/internal.h"
#include "loader/ui/ui_int.h"

enum {
    HUD_ROWS = 16,
    HUD_TEXT = 24, /* a label's or a text's characters at most */
};

static const CGFloat ROW_H = 18, LABEL_W = 70, BAR_W = 96, BAR_H = 7, TEXT_W = 54, PAD = 10;

@interface ZNHudRow : NSObject
@property(nonatomic, copy) NSString *key, *label, *text;
@property(nonatomic, strong) NSColor *color;
@property(nonatomic) double value; /* < 0: no bar */
@property(nonatomic) const void *image;
@end

@implementation ZNHudRow
@end

static NSMutableArray<ZNHudRow *> *rows; /* Mac main thread */
static NSView *box;

static BOOL is_a(id v, Class c) {
    return [(NSObject *)v isKindOfClass:c];
}

static NSString *clipped(id v) {
    NSString *s = is_a(v, NSString.class) ? v : @"";
    return s.length > HUD_TEXT ? [s substringToIndex:HUD_TEXT] : s;
}

/* "#rrggbb", or a name: green (the default), red, yellow, blue, white */
static NSColor *colour(id v) {
    NSString *s = is_a(v, NSString.class) ? [(NSString *)v lowercaseString] : @"";
    unsigned rgb = 0;
    if (s.length == 7 && [s hasPrefix:@"#"] &&
        [[NSScanner scannerWithString:[s substringFromIndex:1]] scanHexInt:&rgb]) {
        return [NSColor colorWithCalibratedRed:((rgb >> 16) & 0xff) / 255.0
                                         green:((rgb >> 8) & 0xff) / 255.0
                                          blue:(rgb & 0xff) / 255.0
                                         alpha:1];
    }
    NSDictionary<NSString *, NSColor *> *named = @{
        @"red" : red(),
        @"white" : white(),
        @"yellow" : [NSColor colorWithCalibratedRed:0.95 green:0.8 blue:0.3 alpha:1],
        @"blue" : [NSColor colorWithCalibratedRed:0.4 green:0.7 blue:1 alpha:1],
    };
    return named[s] ? named[s] : green();
}

static NSTextField *label_of(NSString *text, NSColor *c, NSRect at, NSTextAlignment align) {
    NSTextField *f = [NSTextField labelWithString:text];
    f.font = [NSFont monospacedSystemFontOfSize:11 weight:NSFontWeightMedium];
    f.textColor = c;
    f.alignment = align;
    f.lineBreakMode = NSLineBreakByTruncatingTail;
    f.frame = at;
    return f;
}

static NSView *bar_of(double value, NSColor *c, CGFloat x, CGFloat y) {
    NSView *track = [[NSView alloc] initWithFrame:NSMakeRect(x, y, BAR_W, BAR_H)];
    track.wantsLayer = YES;
    track.layer.backgroundColor = [NSColor colorWithCalibratedWhite:1 alpha:0.12].CGColor;
    track.layer.cornerRadius = BAR_H / 2;
    const CGFloat filled = floor(BAR_W * fmin(fmax(value, 0), 1));
    NSView *fill = [[NSView alloc] initWithFrame:NSMakeRect(0, 0, filled, BAR_H)];
    fill.wantsLayer = YES;
    fill.layer.backgroundColor = c.CGColor;
    fill.layer.cornerRadius = BAR_H / 2;
    [track addSubview:fill];
    return track;
}

/* the box of the rows, its first row on top */
static NSView *box_of(NSArray<ZNHudRow *> *list) {
    const CGFloat width = (PAD * 2) + LABEL_W + BAR_W + 8 + TEXT_W;
    const CGFloat height = PAD + (ROW_H * (CGFloat)list.count);
    NSView *b = [[NSView alloc] initWithFrame:NSMakeRect(24, 24, width, height)];
    b.wantsLayer = YES;
    b.autoresizingMask = NSViewMaxXMargin | NSViewMaxYMargin;
    b.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0.04 alpha:0.62].CGColor;
    b.layer.cornerRadius = 8;
    b.layer.borderWidth = 1;
    b.layer.borderColor = [NSColor colorWithCalibratedWhite:1 alpha:0.12].CGColor;
    for (NSUInteger i = 0; i < list.count; i++) {
        ZNHudRow *r = list[i];
        const CGFloat y = height - (PAD / 2) - (ROW_H * (CGFloat)(i + 1));
        [b addSubview:label_of(r.label, white(), NSMakeRect(PAD, y + 1, LABEL_W, ROW_H - 3), NSTextAlignmentLeft)];
        if (r.value >= 0) {
            [b addSubview:bar_of(r.value, r.color, PAD + LABEL_W, y + ((ROW_H - BAR_H) / 2))];
        }
        const CGFloat tx = PAD + LABEL_W + (r.value >= 0 ? BAR_W + 8 : 0);
        const CGFloat tw = width - tx - PAD;
        [b addSubview:label_of(r.text, r.color, NSMakeRect(tx, y + 1, tw, ROW_H - 3), NSTextAlignmentRight)];
    }
    return b;
}

/* main thread: the box drawn again (gone without rows) */
static void redraw(void) {
    [box removeFromSuperview];
    box = nil;
    NSWindow *w = game_window();
    if (!rows.count || !w) {
        return;
    }
    box = box_of(rows);
    [w.contentView addSubview:box positioned:NSWindowAbove relativeTo:nil];
}

static NSUInteger index_of(const void *image, NSString *key) {
    return [rows indexOfObjectPassingTest:^BOOL(ZNHudRow *r, NSUInteger i, BOOL *stop) {
        (void)i;
        (void)stop;
        return r.image == image && [r.key isEqualToString:key];
    }];
}

/* main thread: a row set from its spec (a new one while there is room) */
static void hud_put(const void *image, NSString *key, NSDictionary *spec) {
    const NSUInteger at = index_of(image, key);
    if (at == NSNotFound && rows.count >= HUD_ROWS) {
        zn_say("hud: %s: 16 rows for all, all in use", key.UTF8String);
        return;
    }
    ZNHudRow *r = at != NSNotFound ? rows[at] : [ZNHudRow new];
    r.key = key;
    r.image = image;
    r.label = clipped(spec[@"label"]);
    r.text = clipped(spec[@"text"]);
    r.color = colour(spec[@"color"]);
    id v = spec[@"value"];
    r.value = is_a(v, NSNumber.class) ? [(NSNumber *)v doubleValue] : -1;
    if (at == NSNotFound) {
        [rows addObject:r];
    }
}

/* main thread: a row taken out, or all of image's (key nil) */
static void hud_take(const void *image, NSString *key) {
    [rows filterUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(ZNHudRow *r, NSDictionary *b) {
              (void)b;
              return r.image != image || (key && ![r.key isEqualToString:key]);
          }]];
}

/* main thread: a row set from its spec, or taken out (spec nil), or all of image's (key nil) */
static void hud_apply(const void *image, NSString *key, NSDictionary *spec) {
    if (!rows) {
        rows = [NSMutableArray array];
    }
    if (key && spec) {
        hud_put(image, key, spec);
    } else {
        hud_take(image, key);
    }
    redraw();
}

void h_hud(const char *owner, const char *key, const char *spec) {
    const void *image = owner ? image_of(owner) : NULL;
    if (!image) {
        zn_say("hud: an owner that is a string of the library's own (ZN_LIB)");
        return;
    }
    NSString *k = key ? zn_string(key) : nil;
    NSDictionary *parsed = nil;
    if (key && spec && *spec) {
        NSData *json = [NSData dataWithBytes:spec length:strlen(spec)];
        id v = [NSJSONSerialization JSONObjectWithData:json options:0 error:nil];
        if (!is_a(v, NSDictionary.class)) {
            zn_say("hud: %s: not a JSON object: %s", key, spec);
            return;
        }
        parsed = v;
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        hud_apply(image, k, parsed);
    });
}

/* the command "hud": each row a line in the log (its label, value, text), from the Mac's main thread */
void hud_say(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!rows.count) {
            zn_say("hud: no rows");
        }
        for (ZNHudRow *r in rows) {
            zn_say(
                "hud: %s %s %s",
                r.label.UTF8String,
                r.value >= 0 ? [NSString stringWithFormat:@"%.2f", r.value].UTF8String : "-",
                r.text.UTF8String
            );
        }
    });
}

/* at a commit: the rows of libraries no longer in */
void hud_drop_stale(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        const NSUInteger was = rows.count;
        [rows filterUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(ZNHudRow *r, NSDictionary *b) {
                  (void)b;
                  return image_in(r.image);
              }]];
        if (rows.count != was) {
            redraw();
        }
    });
}
