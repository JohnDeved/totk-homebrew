/* The menu bar's item and the in-game panel. */

#include "loader/ui/ui_int.h"

@interface ZNMenuTarget : NSObject
@end

@implementation ZNMenuTarget

- (void)open:(id)sender {
    (void)sender;
    if (zn_game_input()) {
        panel_show(1);
    }
}

@end

void menu_build(void) {
    static ZNMenuTarget *target;
    if (target) {
        return;
    }
    if (!NSApp.mainMenu) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{
            menu_build();
        });
        return;
    }
    target = [ZNMenuTarget new];
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"Zonai Hook"];
    NSMenuItem *open = [[NSMenuItem alloc] initWithTitle:@"Open the panel (9)"
                                                  action:@selector(open:)
                                           keyEquivalent:@""];
    open.target = target;
    [menu addItem:open];
    NSMenuItem *top = [[NSMenuItem alloc] initWithTitle:@"Zonai Hook" action:nil keyEquivalent:@""];
    top.submenu = menu;
    [NSApp.mainMenu addItem:top];
}

/* ---- the in-game panel ---- */
static const char *const PAGES[3] = {"Mods", "Values", "History"};

static const CGFloat ROW_H = 26;

ZNPanel *panel;

_Atomic int panel_open, fresh_open;

/* upstream's panel ground: the system's glass, dark, black at 0.22 over it */
static NSView *glass(NSRect frame) {
    Class c = NSClassFromString(@"NSGlassEffectView");
    NSView *dark = [[NSView alloc] initWithFrame:NSMakeRect(0, 0, frame.size.width, frame.size.height)];
    dark.wantsLayer = YES;
    dark.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
    dark.layer.cornerRadius = 20;
    if (!c) {
        dark.frame = frame;
        dark.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0.06 alpha:0.9].CGColor;
        return dark;
    }
    NSView *g = [(NSView *)[c alloc] initWithFrame:frame];
    [g setValue:@0 forKey:@"style"];
    g.appearance = [NSAppearance appearanceNamed:NSAppearanceNameDarkAqua];
    [g setValue:@20 forKey:@"cornerRadius"];
    dark.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0 alpha:0.22].CGColor;
    [g setValue:dark forKey:@"contentView"];
    return g;
}

static NSTextField *
label(NSString *t, CGFloat size, NSFontWeight weight, NSColor *color, NSRect frame, NSTextAlignment align) {
    NSTextField *l = [NSTextField labelWithString:t ? t : @""];
    l.font = [NSFont systemFontOfSize:size weight:weight];
    l.textColor = color;
    l.frame = frame;
    l.alignment = align;
    l.lineBreakMode = NSLineBreakByTruncatingTail;
    return l;
}

static NSColor *right_color(ZNRow *r) {
    if (r.kind == R_HEAD) {
        return dim();
    }
    if (r.bad) {
        return red();
    }
    return [r.right isEqual:@"On"] ? green() : white();
}

@implementation ZNPanel

/* row i, or nil */
- (ZNRow *)rowAt:(int)i {
    return i >= 0 && i < (int)self.rows.count ? self.rows[(NSUInteger)i] : nil;
}

/* the selected row, if it can be chosen */
- (ZNRow *)chosen {
    return [self selectable:self.sel] ? [self rowAt:self.sel] : nil;
}

- (BOOL)selectable:(int)i {
    return [self rowAt:i].enabled;
}

/* on a row that can be chosen: the next one, else the one before */
- (void)settleSelection {
    if ([self selectable:self.sel]) {
        return;
    }
    int i = self.sel;
    while (i < (int)self.rows.count && ![self selectable:i]) {
        i++;
    }
    if (i == (int)self.rows.count) {
        i = self.sel;
        while (i >= 0 && ![self selectable:i]) {
            i--;
        }
    }
    self.sel = i;
}

/* the title, the pages on the right */
- (void)drawHeader:(NSView *)b width:(CGFloat)w height:(CGFloat)h {
    [b addSubview:label(
                      @"Zonai Hook",
                      17,
                      NSFontWeightSemibold,
                      white(),
                      NSMakeRect(24, h - 44, 200, 24),
                      NSTextAlignmentLeft
                  )];
    CGFloat x = w - 24;
    for (int p = 2; p >= 0; p--) {
        const BOOL on = p == self.page;
        NSTextField *t = label(
            @(PAGES[p]),
            13,
            on ? NSFontWeightSemibold : NSFontWeightRegular,
            on ? white() : dim(),
            NSZeroRect,
            NSTextAlignmentRight
        );
        [t sizeToFit];
        x -= t.frame.size.width;
        t.frame = NSMakeRect(x, h - 41, t.frame.size.width, 18);
        x -= 18;
        [b addSubview:t];
    }
}

/* the chosen row in view */
- (void)scrollTo:(int)visible {
    if (self.sel >= 0 && self.sel < self.top) {
        self.top = self.sel;
    }
    if (self.sel >= self.top + visible) {
        self.top = self.sel - visible + 1;
    }
    if (self.top > (int)self.rows.count - visible) {
        self.top = (int)self.rows.count - visible;
    }
    if (self.top < 0) {
        self.top = 0;
    }
}

- (void)drawRow:(ZNRow *)r chosen:(BOOL)chosen into:(NSView *)b at:(CGFloat)y width:(CGFloat)w {
    const BOOL head = r.kind == R_HEAD;
    if (chosen) {
        NSView *hl = [[NSView alloc] initWithFrame:NSMakeRect(12, y, w - 24, ROW_H)];
        hl.wantsLayer = YES;
        hl.layer.cornerRadius = 8;
        hl.layer.backgroundColor = [NSColor colorWithCalibratedWhite:1 alpha:0.14].CGColor;
        [b addSubview:hl];
    }
    const CGFloat indent = row_indent(r);
    NSColor *c = row_color(r);
    NSString *text = r.fresh ? [r.text stringByAppendingString:@"  · new"] : r.text;
    [b addSubview:label(
                      text,
                      head ? 12 : 13,
                      head ? NSFontWeightSemibold : NSFontWeightRegular,
                      c,
                      NSMakeRect(indent, y + 4, (w * 0.62) - indent, 18),
                      NSTextAlignmentLeft
                  )];
    if (r.right) {
        [b addSubview:label(
                          r.right,
                          head ? 11 : 13,
                          NSFontWeightRegular,
                          right_color(r),
                          NSMakeRect(w * 0.62, y + 4, (w * 0.38) - 28, 18),
                          NSTextAlignmentRight
                      )];
    }
}

/* the chosen row's detail, the controls */
- (void)drawFooter:(NSView *)b width:(CGFloat)w {
    ZNRow *cur = [self chosen];
    NSTextField *detail = label(
        cur.detail,
        12,
        NSFontWeightRegular,
        cur.bad ? red() : dim(),
        NSMakeRect(24, 30, w - 48, 32),
        NSTextAlignmentLeft
    );
    detail.maximumNumberOfLines = 2;
    detail.lineBreakMode = NSLineBreakByWordWrapping;
    [b addSubview:detail];
    [b addSubview:label(
                      @"A choose · ←/→ change · L/R pages · B close      keys: arrows · Return · Tab · 9 or Esc",
                      11,
                      NSFontWeightRegular,
                      dim(),
                      NSMakeRect(24, 10, w - 48, 16),
                      NSTextAlignmentLeft
                  )];
}

- (void)refresh {
    self.rows = page_rows(self.page, snapshot());
    [self settleSelection];
    NSView *window = self.superview;
    const CGFloat width = fmin(600, window.bounds.size.width - 40);
    const CGFloat height = fmin(500, window.bounds.size.height - 60);
    self.frame = NSMakeRect(
        floor((window.bounds.size.width - width) / 2),
        floor((window.bounds.size.height - height) / 2),
        width,
        height
    );
    [self.body removeFromSuperview];
    NSView *b = [[NSView alloc] initWithFrame:self.bounds];
    self.body = b;
    [self addSubview:b];
    [self drawHeader:b width:width height:height];
    const int visible = (int)((height - 64 - 70) / ROW_H);
    [self scrollTo:visible];
    CGFloat y = height - 64 - ROW_H;
    for (int i = self.top; i < (int)self.rows.count && i < self.top + visible; i++, y -= ROW_H) {
        [self drawRow:[self rowAt:i] chosen:i == self.sel into:b at:y width:width];
    }
    [self drawFooter:b width:width];
}

- (void)move:(int)d {
    int i = self.sel + d;
    while (i >= 0 && i < (int)self.rows.count && ![self selectable:i]) {
        i += d;
    }
    if ([self selectable:i]) {
        self.sel = i;
    }
    [self refresh];
}

- (void)turn:(int)d {
    self.page = (self.page + 3 + d) % 3;
    self.sel = 0;
    self.top = 0;
    [self refresh];
}

- (void)press {
    ZNRow *r = [self chosen];
    if (r.kind == R_MOD) {
        zn_switch(r.key.UTF8String, !r.want);
    } else if (r.kind == R_ACTION) {
        zn_post(r.command.UTF8String);
    }
}

- (void)change:(int)d {
    ZNRow *r = [self chosen];
    if (r.kind == R_VALUE) {
        const double step = step_of(r.lo, r.hi);
        zn_value_set(r.key.UTF8String, round((r.v + (d * step)) / step) * step);
    } else if (r.kind == R_MOD) {
        if ((int)r.want != (d > 0)) {
            zn_switch(r.key.UTF8String, d > 0);
        }
    } else {
        [self turn:d];
    }
}

@end

void panel_log(void) {
    if (!panel) {
        zn_say("panel: closed");
        return;
    }
    ZNRow *r = [panel rowAt:panel.sel];
    zn_say(
        "panel: open, page %s, row %d of %d: %s%s%s",
        PAGES[panel.page],
        panel.sel + 1,
        (int)panel.rows.count,
        r ? r.text.UTF8String : "-",
        r.right ? " | " : "",
        r.right ? r.right.UTF8String : ""
    );
}

void panel_show(int open) {
    if (open && !panel) {
        NSWindow *w = game_window();
        if (!w) {
            zn_say("panel: no game window");
            return;
        }
        panel = [[ZNPanel alloc] initWithFrame:NSMakeRect(0, 0, 600, 500)];
        panel.autoresizingMask = NSViewMinXMargin | NSViewMaxXMargin | NSViewMinYMargin | NSViewMaxYMargin;
        NSView *g = glass(panel.bounds);
        g.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
        [panel addSubview:g];
        [w.contentView addSubview:panel positioned:NSWindowAbove relativeTo:nil];
        atomic_store(&fresh_open, 1);
        atomic_store(&panel_open, 1);
        [panel refresh];
    } else if (!open && panel) {
        atomic_store(&panel_open, 0);
        [panel removeFromSuperview];
        panel = nil;
    }
    panel_log();
}

void ui_changed(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        [panel refresh];
    });
}
