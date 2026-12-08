/* The loader's UI. The reload note (as upstream's screenshot note). The in-game Homebrew panel, in pages: Mods (per
   library its generation, start version or dev build, its mods on / off / out and why, new this session, its actions),
   Values (the live numbers), History (the recent reloads). Key 9, holding the touchpad a second or the menu bar's one
   item opens it; the d-pad or the stick, A, B, L / R (the game's own controller state, so the player's layout), or the
   arrows, Return, Escape, Tab. While it is open the game and the mods get a pad at rest; a touchpad tap (shorter than
   the hold) is what the mods see as the touchpad. */
#include "loader.h"

#import <AppKit/AppKit.h>
#import <GameController/GameController.h>

#include <dlfcn.h>
#include <math.h>
#include <stdatomic.h>
#include <time.h>

static NSWindow *game_window(void) {
    Class game = NSClassFromString(@"TOTKInputView");
    for (NSWindow *w in NSApp.windows) {
        if (game && [w.contentView isKindOfClass:game]) {
            return w;
        }
    }
    return nil;
}

static NSString *hhmm(long t) {
    char b[16] = "";
    const time_t tt = (time_t)t;
    struct tm tm = {0};
    localtime_r(&tt, &tm);
    (void)strftime(b, sizeof b, "%H:%M", &tm); /* it fits */
    return @(b);
}

static NSString *number(double v) {
    return fabs(v) >= 10 ? [NSString stringWithFormat:@"%.1f", v] : [NSString stringWithFormat:@"%.2f", v];
}

static NSColor *green(void) {
    return [NSColor colorWithCalibratedRed:80 / 255.0 green:1 blue:120 / 255.0 alpha:1];
}

static NSColor *red(void) {
    return [NSColor colorWithCalibratedRed:1 green:0.45 blue:0.4 alpha:1];
}

static NSColor *white(void) {
    return [NSColor colorWithCalibratedWhite:1 alpha:0.95];
}

static NSColor *dim(void) {
    return [NSColor colorWithCalibratedWhite:1 alpha:0.5];
}

/* main thread */
static HBState *snapshot(void) {
    static HBState s;
    hb_state(&s);
    return &s;
}

static int is_developer(const HBLibState *l) {
    return strcmp(l->name, "developer") == 0;
}

/* ---- the note: bottom centre, green, red when something is out or refused, fading after 3 s; a newer one replaces
   it ---- */
static NSView *note_box(NSView *content, NSString *text, BOOL bad) {
    NSTextField *line = [NSTextField labelWithString:text];
    line.font = [NSFont monospacedSystemFontOfSize:12 weight:NSFontWeightMedium];
    line.lineBreakMode = bad ? NSLineBreakByWordWrapping : NSLineBreakByTruncatingMiddle;
    line.maximumNumberOfLines = bad ? 3 : 1;
    line.textColor = bad ? red() : green();
    const CGFloat room = fmax(160, content.bounds.size.width - 40);
    const NSSize want = [line sizeThatFits:NSMakeSize(bad ? room - 28 : CGFLOAT_MAX, CGFLOAT_MAX)];
    const CGFloat width = fmin(ceil(want.width) + 28, room);
    const CGFloat height = ceil(want.height) + 14;
    NSView *box =
        [[NSView alloc] initWithFrame:NSMakeRect(floor((content.bounds.size.width - width) / 2), 24, width, height)];
    box.wantsLayer = YES;
    box.autoresizingMask = NSViewMinXMargin | NSViewMaxXMargin | NSViewMaxYMargin;
    box.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0.04 alpha:0.78].CGColor;
    box.layer.cornerRadius = 8;
    box.layer.borderWidth = 1;
    box.layer.borderColor = [NSColor colorWithCalibratedWhite:1 alpha:0.14].CGColor;
    line.frame = NSMakeRect(14, 7, width - 28, ceil(want.height));
    [box addSubview:line];
    return box;
}

/* the note gone after three seconds, fading */
static void note_fade(NSView *box) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
        [NSAnimationContext
            runAnimationGroup:^(NSAnimationContext *c) {
                c.duration = 0.4;
                box.animator.alphaValue = 0;
            }
            completionHandler:^{
                [box removeFromSuperview];
            }];
    });
}

/* main thread: the note over the game, in place of the one before */
static void note_now(NSString *text, BOOL bad, int tries) {
    static NSView *shown;
    NSWindow *w = game_window();
    /* at start: the game window comes later */
    if (!w || !w.visible) {
        if (tries > 0) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{
                note_now(text, bad, tries - 1);
            });
        }
        return;
    }
    [shown removeFromSuperview];
    NSView *box = note_box(w.contentView, text, bad);
    [w.contentView addSubview:box positioned:NSWindowAbove relativeTo:nil];
    shown = box;
    note_fade(box);
}

void ui_note(NSString *text, BOOL bad, int tries) {
    dispatch_async(dispatch_get_main_queue(), ^{
        note_now(text, bad, tries);
    });
}

/* ---- rows: a library's mods and actions, the values, the recent reloads (the panel's pages; the menu's items) ---- */
typedef NS_ENUM(int, RowKind) {
    R_HEAD,
    R_MOD,
    R_ACTION,
    R_VALUE,
    R_EVENT
};
@interface HBRow : NSObject
@property(nonatomic) RowKind kind;
@property(nonatomic, copy) NSString *text, *right, *detail, *key, *command;
@property(nonatomic) BOOL enabled, bad, child, fresh, want;
@property(nonatomic) double lo, hi, v;
@end
@implementation HBRow

+ (instancetype)kind:(RowKind)k text:(NSString *)t {
    HBRow *r = [HBRow new];
    r.kind = k;
    r.text = t;
    r.enabled = k != R_HEAD && k != R_EVENT;
    return r;
}

+ (instancetype)action:(NSString *)t command:(NSString *)c {
    HBRow *r = [HBRow kind:R_ACTION text:t];
    r.command = c;
    return r;
}

@end

static NSString *lib_status(const HBLibState *l) {
    if (l->unloaded) {
        return @"unloaded";
    }
    return [NSString
        stringWithFormat:@"gen %d · %@ · %@", l->gen, hhmm(l->at), l->start ? @"start version" : @"dev build"];
}

static NSArray<HBRow *> *lib_actions(const HBLibState *l) {
    NSMutableArray *a = [NSMutableArray array];
    /* traces come and go with tools/hb */
    if (is_developer(l)) {
        return a;
    }
    void (^add)(NSString *, NSString *) = ^(NSString *t, NSString *verb) {
        [a addObject:[HBRow action:t command:[NSString stringWithFormat:@"%@ %@", verb, @(l->name)]]];
    };
    if (!l->unloaded && !l->start) {
        add(@"Keep as start version", @"keep");
    }
    if (l->can_start) {
        add(l->unloaded ? @"Load the start version" : @"Back to start version", @"start");
    }
    if (l->can_latest) {
        add(l->unloaded ? @"Load the latest build" : @"Use the latest build", @"latest");
    }
    if (!l->unloaded) {
        add(@"Unload (this session)", @"unload");
    }
    return a;
}

static HBRow *mod_row(const HBLibState *l, const HBModState *x, int parent_on) {
    HBRow *r = [HBRow kind:R_MOD text:@(x->title)];
    r.key = @(x->key);
    r.want = x->want;
    r.child = x->child;
    r.fresh = x->fresh;
    r.bad = !x->in;
    r.enabled = x->in && (!x->child || parent_on) && !is_developer(l);
    r.right = x->want ? @"On" : @"Off";
    if (!x->in) {
        r.right = @"Out";
        r.detail = [NSString stringWithFormat:@"Out: %@", @(x->why)];
    } else if (x->fresh) {
        r.detail = @"New this session";
    }
    return r;
}

static NSArray<HBRow *> *mod_rows(const HBLibState *l) {
    NSMutableArray *a = [NSMutableArray array];
    int parent_on = 1; /* a child's parent: the mod before it that is none */
    for (int m = 0; m < l->nmods; m++) {
        if (!l->mods[m].child) {
            parent_on = l->mods[m].on;
        }
        [a addObject:mod_row(l, &l->mods[m], parent_on)];
    }
    return a;
}

/* a library running a build that is not its start version */
static int any_dev(const HBState *s) {
    for (int l = 0; l < s->nlibs; l++) {
        if (!s->libs[l].unloaded && !s->libs[l].start) {
            return 1;
        }
    }
    return 0;
}

static NSArray<HBRow *> *mods_page(const HBState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    for (int l = 0; l < s->nlibs; l++) {
        const HBLibState *x = &s->libs[l];
        HBRow *h = [HBRow kind:R_HEAD text:@(x->title)];
        h.right = lib_status(x);
        [rows addObject:h];
        if (!x->unloaded) {
            [rows addObjectsFromArray:mod_rows(x)];
        }
        [rows addObjectsFromArray:lib_actions(x)];
    }
    [rows addObject:[HBRow kind:R_HEAD text:@"All libraries"]];
    [rows addObject:[HBRow action:@"Back to the start versions" command:@"start all"]];
    if (any_dev(s)) {
        [rows addObject:[HBRow action:@"Keep all as start versions" command:@"keep all"]];
    }
    return rows;
}

static NSArray<HBRow *> *values_page(const HBState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    NSString *owner = nil;
    for (int i = 0; i < s->nvalues; i++) {
        const HBValueState *v = &s->values[i];
        if (![owner isEqual:@(v->owner)]) {
            owner = @(v->owner);
            [rows addObject:[HBRow kind:R_HEAD text:owner]];
        }
        HBRow *r = [HBRow kind:R_VALUE text:@(v->title)];
        r.key = @(v->key);
        r.lo = v->lo;
        r.hi = v->hi;
        r.v = v->v;
        r.right = [NSString stringWithFormat:@"◀ %@ ▶", number(v->v)];
        r.detail = [NSString stringWithFormat:@"%@ to %@ · left / right change it", number(v->lo), number(v->hi)];
        [rows addObject:r];
    }
    if (!s->nvalues) {
        [rows addObject:[HBRow kind:R_EVENT text:@"No mod has live values."]];
    }
    return rows;
}

static NSArray<HBRow *> *history_page(const HBState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    for (int i = 0; i < s->nevents; i++) {
        NSString *t = [NSString stringWithFormat:@"%@  %@", hhmm(s->events[i].at), @(s->events[i].text)];
        HBRow *r = [HBRow kind:R_EVENT text:t];
        r.bad = s->events[i].bad;
        [rows addObject:r];
    }
    if (!s->nevents) {
        [rows addObject:[HBRow kind:R_EVENT text:@"No reloads yet."]];
    }
    return rows;
}

static NSArray<HBRow *> *page_rows(int page, const HBState *s) {
    if (page == 0) {
        return mods_page(s);
    }
    if (page == 1) {
        return values_page(s);
    }
    return history_page(s);
}

/* about a fortieth of the range, on 1 / 2 / 5 */
static double step_of(double lo, double hi) {
    const double raw = (hi - lo) / 40;
    const double mag = pow(10, floor(log10(raw)));
    const double f = raw / mag;
    if (f < 2) {
        return mag;
    }
    if (f < 5) {
        return 2 * mag;
    }
    return 5 * mag;
}

static CGFloat row_indent(HBRow *r) {
    if (r.kind == R_HEAD) {
        return 24;
    }
    return r.child ? 56 : 40;
}

/* headings dim, a mod out red, what can be chosen (and the history) white */
static NSColor *row_color(HBRow *r) {
    if (r.kind == R_HEAD) {
        return dim();
    }
    if (r.bad) {
        return red();
    }
    return r.enabled || r.kind == R_EVENT ? white() : dim();
}

/* ---- the menu bar: one item, the panel (everything is there; this is for the mouse, and to find it) ---- */
static void panel_show(int open);
@interface HBMenuTarget : NSObject
@end
@implementation HBMenuTarget

- (void)open:(id)sender {
    (void)sender;
    if (hb_game_input()) {
        panel_show(1);
    }
}

@end

static void menu_build(void) {
    static HBMenuTarget *target;
    if (target) {
        return;
    }
    if (!NSApp.mainMenu) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{
            menu_build();
        });
        return;
    }
    target = [HBMenuTarget new];
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"Homebrew"];
    NSMenuItem *open = [[NSMenuItem alloc] initWithTitle:@"Open the panel (9)"
                                                  action:@selector(open:)
                                           keyEquivalent:@""];
    open.target = target;
    [menu addItem:open];
    NSMenuItem *top = [[NSMenuItem alloc] initWithTitle:@"Homebrew" action:nil keyEquivalent:@""];
    top.submenu = menu;
    [NSApp.mainMenu addItem:top];
}

/* ---- the in-game panel ---- */
static const char *const PAGES[3] = {"Mods", "Values", "History"};

static const CGFloat ROW_H = 26;

@interface HBPanel : NSView
@property(nonatomic) int page, sel, top;
@property(nonatomic, strong) NSArray<HBRow *> *rows;
@property(nonatomic, strong) NSView *body;
- (HBRow *)rowAt:(int)i;
@end
static HBPanel *panel;
static _Atomic int panel_open, fresh_open;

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

static NSColor *right_color(HBRow *r) {
    if (r.kind == R_HEAD) {
        return dim();
    }
    if (r.bad) {
        return red();
    }
    return [r.right isEqual:@"On"] ? green() : white();
}

@implementation HBPanel

/* row i, or nil */
- (HBRow *)rowAt:(int)i {
    return i >= 0 && i < (int)self.rows.count ? self.rows[(NSUInteger)i] : nil;
}

/* the selected row, if it can be chosen */
- (HBRow *)chosen {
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
                      @"Homebrew",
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

- (void)drawRow:(HBRow *)r chosen:(BOOL)chosen into:(NSView *)b at:(CGFloat)y width:(CGFloat)w {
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
    HBRow *cur = [self chosen];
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
    HBRow *r = [self chosen];
    if (r.kind == R_MOD) {
        hb_switch(r.key.UTF8String, !r.want);
    } else if (r.kind == R_ACTION) {
        hb_post(r.command.UTF8String);
    }
}

- (void)change:(int)d {
    HBRow *r = [self chosen];
    if (r.kind == R_VALUE) {
        const double step = step_of(r.lo, r.hi);
        hb_value_set(r.key.UTF8String, round((r.v + (d * step)) / step) * step);
    } else if (r.kind == R_MOD) {
        if ((int)r.want != (d > 0)) {
            hb_switch(r.key.UTF8String, d > 0);
        }
    } else {
        [self turn:d];
    }
}

@end

static void panel_log(void) {
    if (!panel) {
        hb_say("panel: closed");
        return;
    }
    HBRow *r = [panel rowAt:panel.sel];
    hb_say(
        "panel: open, page %s, row %d of %d: %s%s%s",
        PAGES[panel.page],
        panel.sel + 1,
        (int)panel.rows.count,
        r ? r.text.UTF8String : "-",
        r.right ? " | " : "",
        r.right ? r.right.UTF8String : ""
    );
}

static void panel_show(int open) {
    if (open && !panel) {
        NSWindow *w = game_window();
        if (!w) {
            hb_say("panel: no game window");
            return;
        }
        panel = [[HBPanel alloc] initWithFrame:NSMakeRect(0, 0, 600, 500)];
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

/* ---- input: the game thread's pad (ui_pad), the main thread's keys and tick ---- */
static _Atomic uint64_t pad_buttons;
static _Atomic int32_t pad_lx, pad_ly;
static _Atomic int was_open[5];
static _Atomic uint64_t held_mask[5];

void ui_pad(int style, int n, HBNpad *o) {
    if (n <= 0 || !o || style < 0 || style > 4 || !(o[0].attributes & 1)) {
        return;
    }
    if (atomic_load(&panel_open)) {
        atomic_store(&pad_buttons, o[0].buttons);
        atomic_store(&pad_lx, o[0].lx);
        atomic_store(&pad_ly, o[0].ly);
        for (int k = 0; k < n; k++) {
            o[k].buttons = 0;
            o[k].lx = o[k].ly = o[k].rx = o[k].ry = 0;
        }
        atomic_store(&was_open[style], 1);
        /* buttons held as it closed stay away from the game until let go */
    } else {
        if (atomic_exchange(&was_open[style], 0)) {
            atomic_store(&held_mask[style], o[0].buttons);
        }
        const uint64_t mask = atomic_fetch_and(&held_mask[style], o[0].buttons) & o[0].buttons;
        for (int k = 0; mask && k < n; k++) {
            o[k].buttons &= ~mask;
        }
    }
}

/* An input named in one of the player's layout files: controls.txt (a physical input driving a button) or
   keyboard.txt (a key listed for an action). */
static int bound(const char *file, const char *input) {
    const char *c = hb_env("TOTK_CONTROLS");
    char path[1200];
    if (!c || !*c) {
        return 0;
    }
    snprintf(path, sizeof path, "%s", c);
    char *slash = strrchr(path, '/');
    if (slash) {
        snprintf(slash + 1, sizeof path - (size_t)(slash + 1 - path), "%s", file);
    }
    NSString *t = [NSString stringWithContentsOfFile:hb_string(path) encoding:NSUTF8StringEncoding error:nil];
    NSCharacterSet *space = NSCharacterSet.whitespaceCharacterSet;
    const BOOL pad = strcmp(file, "controls.txt") == 0;
    for (NSString *line in [t componentsSeparatedByString:@"\n"]) {
        NSArray<NSString *> *kv = [[line componentsSeparatedByString:@"#"][0] componentsSeparatedByString:@"="];
        if (kv.count != 2) {
            continue;
        }
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:space];
        NSString *v = [kv[1] stringByTrimmingCharactersInSet:space];
        if (pad) {
            if ([k caseInsensitiveCompare:hb_string(input)] == NSOrderedSame
                && ![[v componentsSeparatedByString:@" "][0] isEqual:@"none"]) {
                return 1;
            }
            continue;
        }
        for (NSString *w in [v componentsSeparatedByCharactersInSet:space]) {
            if ([w caseInsensitiveCompare:hb_string(input)] == NSOrderedSame) {
                return 1;
            }
        }
    }
    return 0;
}

/* the touchpad's hold is ours unless it is the settings button or drives a game button */
static int hold_opens(void) {
    static int (*settings_button)(void);
    if (!settings_button) {
        settings_button = dlsym(RTLD_DEFAULT, "runtime_gamepad_settings_button");
    }
    return hb_game_input() && !(settings_button && settings_button() == 16) && !bound("controls.txt", "touchpad");
}

static void panel_key(unsigned short code, BOOL shift) {
    switch (code) {
        case 126:
            [panel move:-1];
            break;
        case 125:
            [panel move:1];
            break;
        case 123:
            [panel change:-1];
            break;
        case 124:
            [panel change:1];
            break;
        case 36: /* Return */
        case 76: /* Enter */
        case 49: /* Space */
            [panel press];
            break;
        case 48:
            [panel turn:shift ? -1 : 1];
            break; /* Tab */
        case 53:   /* Escape */
        case 25:   /* 9 */
            panel_show(0);
            break;
        default:
            break;
    }
}

/* The panel's controller: the game's own state (A 1, B 2, L 1 << 6, R 1 << 7, the d-pad 1 << 12..15, the stick). */
/* B closes, A chooses, L / R turn the pages */
static void pad_buttons_pressed(uint64_t edge) {
    if (edge & 2) {
        panel_show(0);
        return;
    }
    if (edge & 1) {
        [panel press];
    }
    if (edge & (1U << 6)) {
        [panel turn:-1];
    }
    if (edge & (1U << 7)) {
        [panel turn:1];
    }
}

/* Direction d held: 1 at once, then again after 0.4 s every 0.09 s. */
static int direction_due(int d, int held, double now) {
    static double since[4];
    static double last[4];
    if (!held) {
        since[d] = 0;
        return 0;
    }
    if (since[d] == 0) {
        since[d] = last[d] = now;
        return 1;
    }
    if (now - since[d] > 0.4 && now - last[d] > 0.09) {
        last[d] = now;
        return 1;
    }
    return 0;
}

/* up, down: the selection; left, right: its value */
static void panel_direction(int d) {
    if (d < 2) {
        [panel move:d ? 1 : -1];
    } else {
        [panel change:d == 2 ? -1 : 1];
    }
}

/* moving: at once, then repeating */
static void pad_directions(uint64_t b, int32_t lx, int32_t ly, double now) {
    const int dir[4] = {
        (b & (1U << 13)) || ly > 16000,
        (b & (1U << 15)) || ly < -16000,
        (b & (1U << 12)) || lx < -16000,
        (b & (1U << 14)) || lx > 16000,
    };
    for (int d = 0; d < 4 && panel; d++) {
        if (direction_due(d, dir[d], now)) {
            panel_direction(d);
        }
    }
}

static void pad_input(double now) {
    static uint64_t prev;
    const uint64_t b = atomic_load(&pad_buttons);
    /* a button held as it opens is no press */
    if (atomic_exchange(&fresh_open, 0)) {
        prev = b;
        return;
    }
    const uint64_t edge = b & ~prev;
    prev = b;
    pad_buttons_pressed(edge);
    if (panel) {
        pad_directions(b, atomic_load(&pad_lx), atomic_load(&pad_ly), now);
    }
}

/* The touchpad of a controller: a hold of a second opens (or closes) the panel, a shorter press is a tap. */
typedef struct {
    const void *id;
    int down, used;
    double at;
} Touch;

static int touch_tap(Touch *t, const void *id, int raw, double now) {
    /* another controller in this slot: a press already down is no tap */
    if (t->id != id) {
        t->id = id;
        t->down = raw;
        t->used = 1;
    }
    if (raw && !t->down) {
        t->down = 1;
        t->at = now;
        t->used = 0;
    }
    if (raw && !t->used && now - t->at >= 1.0) {
        t->used = 1;
        if (panel || hold_opens()) {
            panel_show(!panel);
        }
    }
    if (raw || !t->down) {
        return 0;
    }
    t->down = 0;
    if (t->used) {
        return 0;
    }
    if (!panel) {
        return 1;
    }
    panel_show(0); /* a tap with the panel open closes it */
    return 0;
}

static GCControllerButtonInput *touchpad_of(GCExtendedGamepad *p) {
    if ([p isKindOfClass:GCDualSenseGamepad.class]) {
        return ((GCDualSenseGamepad *)p).touchpadButton;
    }
    if ([p isKindOfClass:GCDualShockGamepad.class]) {
        return ((GCDualShockGamepad *)p).touchpadButton;
    }
    return nil;
}

/* 120 Hz: the controllers to the mods (their taps), or to the panel */
static void tick(void) {
    static Touch touch[8];
    HBPad pads[8];
    int n = 0;
    const double now = CFAbsoluteTimeGetCurrent();
    /* upstream's settings panel came up */
    if (panel && !hb_game_input()) {
        panel_show(0);
    }
    for (GCController *c in GCController.controllers) {
        GCExtendedGamepad *p = c.extendedGamepad;
        if (!p || n == 8) {
            continue;
        }
        GCControllerButtonInput *tb = touchpad_of(p);
        const int tap = touch_tap(&touch[n], (__bridge const void *)c, tb ? (int)tb.isPressed : 0, now);
        pads[n] = (HBPad){(__bridge const void *)c, tb ? tap : -1, p.leftTrigger.value, p.rightTrigger.value};
        n++;
    }
    if (panel) {
        pad_input(now);
    } else {
        hb_tick(pads, n);
    }
}

/* the panel's keys while it is open; key 9 opens it; the mods' keys */
static NSEvent *key_down(NSEvent *ev) {
    if ([NSApp.keyWindow.firstResponder isKindOfClass:NSText.class]
        || (ev.modifierFlags & NSEventModifierFlagCommand)) {
        return ev;
    }
    if (panel) {
        panel_key(ev.keyCode, (ev.modifierFlags & NSEventModifierFlagShift) != 0);
        return nil;
    }
    if (ev.keyCode == 25 && !ev.ARepeat && hb_game_input() && !bound("keyboard.txt", "9")) {
        panel_show(1);
        return nil;
    }
    if (!ev.ARepeat) {
        hb_key(ev.keyCode);
    }
    return ev;
}

void ui_start(void) {
    menu_build();
    const char *ignore = hb_env("TOTK_IGNORE_USER_INPUT");
    /* scripted sessions: the command file ("panel ...") */
    if (ignore && strtol(ignore, NULL, 10) != 0) {
        return;
    }
    [NSEvent addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown
                                          handler:^NSEvent *(NSEvent *ev) {
                                              return key_down(ev);
                                          }];
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 120
                                    repeats:YES
                                      block:^(NSTimer *t) {
                                          (void)t;
                                          tick();
                                      }];
}

/* ---- the command file's panel commands (tests) ---- */
/* panel open | close | up | down | left | right | press | page <n> */
static void panel_command(NSArray<NSString *> *w) {
    NSString *verb = w.count > 1 ? w[1] : @"";
    if ([verb isEqual:@"open"] || [verb isEqual:@"close"]) {
        panel_show((int)[verb isEqual:@"open"]);
        return;
    }
    if (!panel) {
        hb_say("panel: closed");
        return;
    }
    if ([verb isEqual:@"up"] || [verb isEqual:@"down"]) {
        [panel move:[verb isEqual:@"up"] ? -1 : 1];
    }
    if ([verb isEqual:@"left"] || [verb isEqual:@"right"]) {
        [panel change:[verb isEqual:@"left"] ? -1 : 1];
    }
    if ([verb isEqual:@"press"]) {
        [panel press];
    }
    if ([verb isEqual:@"page"] && w.count > 2) {
        panel.page = [w[2] intValue] % 3;
        panel.sel = 0;
        panel.top = 0;
        [panel refresh];
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 200 * NSEC_PER_MSEC), dispatch_get_main_queue(), ^{
        panel_log();
    });
}

void ui_command(const char *line) {
    NSString *l = @(line);
    dispatch_async(dispatch_get_main_queue(), ^{
        panel_command([l componentsSeparatedByString:@" "]);
    });
}
