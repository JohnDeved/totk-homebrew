/* The loader's UI. The reload note (as upstream's screenshot note). The Homebrew menu: per library its generation and
   whether it runs its start version or a dev build, its mods (on / off / out and why, new this session), its live
   values as sliders and its actions; the recent reloads. The in-game panel with the same in pages (Mods, Values,
   History): key 9 or holding the touchpad a second opens it; the d-pad or the stick, A, B, L / R (the game's own
   controller state, so the player's layout), or the arrows, Return, Escape, Tab. While it is open the game and the mods
   get a pad at rest; a touchpad tap (shorter than the hold) is what the mods see as the touchpad. */
#include "loader.h"
#import <AppKit/AppKit.h>
#import <GameController/GameController.h>
#include <dlfcn.h>
#include <math.h>
#include <stdatomic.h>
#include <time.h>

static NSWindow *game_window(void) {
    Class game = NSClassFromString(@"TOTKInputView");
    for (NSWindow *w in NSApp.windows)
        if (game && [w.contentView isKindOfClass:game]) return w;
    return nil;
}
static NSString *hhmm(long t) {
    char b[16];
    const time_t tt = (time_t)t;
    strftime(b, sizeof b, "%H:%M", localtime(&tt));
    return @(b);
}
static NSString *number(double v) {
    return fabs(v) >= 10 ? [NSString stringWithFormat:@"%.1f", v] : [NSString stringWithFormat:@"%.2f", v];
}
static NSColor *green(void) { return [NSColor colorWithCalibratedRed:80 / 255.0 green:1 blue:120 / 255.0 alpha:1]; }
static NSColor *red(void) { return [NSColor colorWithCalibratedRed:1 green:0.45 blue:0.4 alpha:1]; }
static HBState *snapshot(void) {
    static HBState s;
    hb_state(&s);
    return &s;
} /* main thread */

/* ---- the note: bottom centre, green, red when something is out or refused, fading after 3 s; a newer one replaces it
 * ---- */
void ui_note(NSString *text, BOOL bad, int tries) {
    dispatch_async(dispatch_get_main_queue(), ^{
        static NSView *shown;
        NSWindow *w = game_window();
        if (!w || !w.visible) { /* at start: the game window comes later */
            if (tries > 0)
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(),
                               ^{ ui_note(text, bad, tries - 1); });
            return;
        }
        [shown removeFromSuperview];
        NSTextField *line = [NSTextField labelWithString:text];
        line.font = [NSFont monospacedSystemFontOfSize:12 weight:NSFontWeightMedium];
        line.lineBreakMode = bad ? NSLineBreakByWordWrapping : NSLineBreakByTruncatingMiddle;
        line.maximumNumberOfLines = bad ? 3 : 1;
        line.textColor = bad ? red() : green();
        NSView *content = w.contentView;
        const CGFloat room = fmax(160, content.bounds.size.width - 40);
        const NSSize want = [line sizeThatFits:NSMakeSize(bad ? room - 28 : CGFLOAT_MAX, CGFLOAT_MAX)];
        const CGFloat width = fmin(ceil(want.width) + 28, room), height = ceil(want.height) + 14;
        NSView *box = [[NSView alloc]
            initWithFrame:NSMakeRect(floor((content.bounds.size.width - width) / 2), 24, width, height)];
        box.wantsLayer = YES;
        box.autoresizingMask = NSViewMinXMargin | NSViewMaxXMargin | NSViewMaxYMargin;
        box.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0.04 alpha:0.78].CGColor;
        box.layer.cornerRadius = 8;
        box.layer.borderWidth = 1;
        box.layer.borderColor = [NSColor colorWithCalibratedWhite:1 alpha:0.14].CGColor;
        line.frame = NSMakeRect(14, 7, width - 28, ceil(want.height));
        [box addSubview:line];
        [content addSubview:box positioned:NSWindowAbove relativeTo:nil];
        shown = box;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC), dispatch_get_main_queue(), ^{
            [NSAnimationContext
                runAnimationGroup:^(NSAnimationContext *c) {
                    c.duration = 0.4;
                    box.animator.alphaValue = 0;
                }
                completionHandler:^{ [box removeFromSuperview]; }];
        });
    });
}

/* ---- rows: a library's mods and actions, the values, the recent reloads (the panel's pages; the menu's items) ---- */
typedef NS_ENUM(int, RowKind) { R_HEAD, R_MOD, R_ACTION, R_VALUE, R_EVENT };
@interface HBRow : NSObject
@property RowKind kind;
@property(copy) NSString *text, *right, *detail, *key, *command;
@property BOOL enabled, bad, child, fresh, want;
@property double lo, hi, v;
@end
@implementation HBRow
+ (instancetype)kind:(RowKind)k text:(NSString *)t {
    HBRow *r = [HBRow new];
    r.kind = k;
    r.text = t;
    r.enabled = k != R_HEAD && k != R_EVENT;
    return r;
}
@end
static NSString *lib_status(const HBLibState *l) {
    return l->unloaded ? @"unloaded"
                       : [NSString stringWithFormat:@"gen %d · %@ · %@", l->gen, hhmm(l->at),
                                                    l->start ? @"start version" : @"dev build"];
}
static NSArray<HBRow *> *lib_actions(const HBLibState *l) {
    NSMutableArray *a = [NSMutableArray array];
    NSString *n = @(l->name);
    if (!strcmp(l->name, "developer")) return a; /* traces come and go with tools/hb */
    void (^add)(NSString *, NSString *) = ^(NSString *t, NSString *c) {
        HBRow *r = [HBRow kind:R_ACTION text:t];
        r.command = [NSString stringWithFormat:@"%@ %@", c, n];
        [a addObject:r];
    };
    if (!l->unloaded && !l->start) add(@"Keep as start version", @"keep");
    if (l->can_start) add(l->unloaded ? @"Load the start version" : @"Back to start version", @"start");
    if (l->can_latest) add(l->unloaded ? @"Load the latest build" : @"Use the latest build", @"latest");
    if (!l->unloaded) add(@"Unload (this session)", @"unload");
    return a;
}
static NSArray<HBRow *> *mod_rows(const HBLibState *l) {
    NSMutableArray *a = [NSMutableArray array];
    int parent_on = 1;
    for (int m = 0; m < l->nmods; m++) {
        const HBModState *x = &l->mods[m];
        HBRow *r = [HBRow kind:R_MOD text:@(x->title)];
        if (!x->child) parent_on = x->on;
        r.key = @(x->key);
        r.want = x->want;
        r.child = x->child;
        r.fresh = x->fresh;
        r.bad = !x->in;
        r.enabled = x->in && (!x->child || parent_on) && strcmp(l->name, "developer");
        r.right = !x->in ? @"Out" : x->want ? @"On" : @"Off";
        r.detail = !x->in ? [NSString stringWithFormat:@"Out: %@", @(x->why)] : x->fresh ? @"New this session" : nil;
        [a addObject:r];
    }
    return a;
}
static NSArray<HBRow *> *page_rows(int page, const HBState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    if (page == 0) {
        int dev = 0;
        for (int l = 0; l < s->nlibs; l++) {
            const HBLibState *x = &s->libs[l];
            HBRow *h = [HBRow kind:R_HEAD text:@(x->title)];
            h.right = lib_status(x);
            [rows addObject:h];
            if (!x->unloaded) [rows addObjectsFromArray:mod_rows(x)];
            [rows addObjectsFromArray:lib_actions(x)];
            dev |= !x->unloaded && !x->start;
        }
        [rows addObject:[HBRow kind:R_HEAD text:@"All libraries"]];
        HBRow *r = [HBRow kind:R_ACTION text:@"Back to the start versions"];
        r.command = @"start all";
        [rows addObject:r];
        if (dev) {
            r = [HBRow kind:R_ACTION text:@"Keep all as start versions"];
            r.command = @"keep all";
            [rows addObject:r];
        }
    } else if (page == 1) {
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
        if (!s->nvalues) [rows addObject:[HBRow kind:R_EVENT text:@"No mod has live values."]];
    } else {
        for (int i = 0; i < s->nevents; i++) {
            HBRow *r = [HBRow kind:R_EVENT
                              text:[NSString stringWithFormat:@"%@  %@", hhmm(s->events[i].at), @(s->events[i].text)]];
            r.bad = s->events[i].bad;
            [rows addObject:r];
        }
        if (!s->nevents) [rows addObject:[HBRow kind:R_EVENT text:@"No reloads yet."]];
    }
    return rows;
}
static double step_of(const HBRow *r) { /* about a fortieth of the range, on 1 / 2 / 5 */
    const double raw = (r.hi - r.lo) / 40, mag = pow(10, floor(log10(raw))), f = raw / mag;
    return (f < 2 ? 1 : f < 5 ? 2 : 5) * mag;
}

/* ---- the Homebrew menu ---- */
static int menu_open, menu_dirty;
static void menu_build(void);
@interface HBMenuTarget : NSObject <NSMenuDelegate>
@end
@implementation HBMenuTarget
- (void)toggle:(NSMenuItem *)i {
    NSArray *a = i.representedObject;
    hb_switch([a[0] UTF8String], ![a[1] boolValue]);
}
- (void)act:(NSMenuItem *)i {
    hb_post([i.representedObject UTF8String]);
}
- (void)slide:(NSSlider *)s {
    const double step = [s.cell representedObject] ? [[s.cell representedObject] doubleValue] : 0,
                 v = step > 0 ? round(s.doubleValue / step) * step : s.doubleValue;
    hb_value_set(s.identifier.UTF8String, v);
    ((NSTextField *)[s.superview viewWithTag:1]).stringValue =
        [NSString stringWithFormat:@"%@: %@", s.toolTip, number(v)];
}
- (void)showLog:(id)sender {
    (void)sender;
    [NSWorkspace.sharedWorkspace openURL:[NSURL fileURLWithPath:@(hb_log_path())]];
}
- (void)menuWillOpen:(NSMenu *)m {
    (void)m;
    menu_open = 1;
}
- (void)menuDidClose:(NSMenu *)m {
    (void)m;
    menu_open = 0;
    if (menu_dirty) dispatch_async(dispatch_get_main_queue(), ^{ menu_build(); });
}
@end
static HBMenuTarget *target;
static NSMenuItem *item(NSString *title, SEL action, id object) {
    NSMenuItem *i = [[NSMenuItem alloc] initWithTitle:title action:action keyEquivalent:@""];
    i.target = target;
    i.representedObject = object;
    return i;
}
static NSMenuItem *slider(const HBValueState *v) { /* a value: its title and number over a slider */
    NSView *box = [[NSView alloc] initWithFrame:NSMakeRect(0, 0, 280, 46)];
    NSTextField *label = [NSTextField labelWithString:[NSString stringWithFormat:@"%@: %@", @(v->title), number(v->v)]];
    label.tag = 1;
    label.frame = NSMakeRect(20, 24, 250, 18);
    label.font = [NSFont menuFontOfSize:12];
    [box addSubview:label];
    NSSlider *s = [NSSlider sliderWithValue:v->v minValue:v->lo maxValue:v->hi target:target action:@selector(slide:)];
    HBRow *r = [HBRow new];
    r.lo = v->lo;
    r.hi = v->hi;
    [s.cell setRepresentedObject:@(step_of(r))];
    s.frame = NSMakeRect(18, 2, 250, 20);
    s.continuous = YES;
    s.identifier = @(v->key);
    s.toolTip = @(v->title);
    [box addSubview:s];
    NSMenuItem *i = [NSMenuItem new];
    i.view = box;
    return i;
}
static void menu_build(void) {
    static NSMenuItem *top;
    if (!NSApp.mainMenu) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, NSEC_PER_SEC), dispatch_get_main_queue(), ^{ menu_build(); });
        return;
    }
    if (menu_open) {
        menu_dirty = 1;
        return;
    } /* not under the pointer: when it closes */
    menu_dirty = 0;
    if (!target) {
        target = [HBMenuTarget new];
        top = [[NSMenuItem alloc] initWithTitle:@"Homebrew" action:nil keyEquivalent:@""];
        [NSApp.mainMenu addItem:top];
    }
    const HBState *s = snapshot();
    NSMenu *menu = [[NSMenu alloc] initWithTitle:@"Homebrew"];
    menu.autoenablesItems = NO;
    menu.delegate = target;
    int dev = 0;
    for (int l = 0; l < s->nlibs; l++) {
        const HBLibState *x = &s->libs[l];
        if (l) [menu addItem:NSMenuItem.separatorItem];
        [menu addItem:[NSMenuItem sectionHeaderWithTitle:@(x->title)]];
        for (HBRow *r in x->unloaded ? @[] : mod_rows(x)) {
            NSMenuItem *i = item(r.text, @selector(toggle:), @[ r.key, @(r.want) ]);
            i.state = r.want ? NSControlStateValueOn : NSControlStateValueOff;
            i.enabled = r.enabled;
            i.indentationLevel = r.child;
            if (r.bad) {
                i.badge = [[NSMenuItemBadge alloc] initWithString:@"out"];
                i.toolTip = r.detail;
                if (@available(macOS 14.4, *)) i.subtitle = r.detail;
            } else if (r.fresh)
                i.badge = [[NSMenuItemBadge alloc] initWithString:@"new"];
            [menu addItem:i];
        }
        NSMenu *values = [[NSMenu alloc] initWithTitle:@"Values"];
        for (int v = 0; v < s->nvalues; v++)
            for (int m = 0; m < x->nmods; m++)
                if (!strcmp(s->values[v].owner, x->mods[m].title)) [values addItem:slider(&s->values[v])];
        if (values.numberOfItems) {
            NSMenuItem *i = item(@"Values", nil, nil);
            i.submenu = values;
            [menu addItem:i];
        }
        NSMenu *actions = [[NSMenu alloc] initWithTitle:@"Library"];
        actions.autoenablesItems = NO;
        for (HBRow *r in lib_actions(x)) [actions addItem:item(r.text, @selector(act:), r.command)];
        NSMenuItem *g =
            item(x->unloaded ? @"Unloaded" : [NSString stringWithFormat:@"Generation %d · %@", x->gen, hhmm(x->at)],
                 nil, nil);
        g.submenu = actions;
        g.badge = [[NSMenuItemBadge alloc] initWithString:x->unloaded ? @"off" : x->start ? @"start" : @"dev"];
        [menu addItem:g];
        dev |= !x->unloaded && !x->start;
    }
    [menu addItem:NSMenuItem.separatorItem];
    NSMenu *recent = [[NSMenu alloc] initWithTitle:@"Recent reloads"];
    recent.autoenablesItems = NO;
    for (int i = 0; i < s->nevents; i++) {
        NSMenuItem *e =
            item([NSString stringWithFormat:@"%@  %@", hhmm(s->events[i].at), @(s->events[i].text)], nil, nil);
        e.enabled = NO;
        if (s->events[i].bad) e.badge = [NSMenuItemBadge alertsWithCount:1];
        [recent addItem:e];
    }
    if (!s->nevents) {
        NSMenuItem *e = item(@"None yet", nil, nil);
        e.enabled = NO;
        [recent addItem:e];
    }
    NSMenuItem *r = item(@"Recent reloads", nil, nil);
    r.submenu = recent;
    [menu addItem:r];
    [menu addItem:item(@"Back to the start versions", @selector(act:), @"start all")];
    NSMenuItem *k = item(@"Keep all as start versions", @selector(act:), @"keep all");
    k.enabled = dev;
    [menu addItem:k];
    [menu addItem:item(@"Show the log", @selector(showLog:), nil)];
    [menu addItem:item(@"In game: key 9 or hold the touchpad", nil, nil)];
    menu.itemArray.lastObject.enabled = NO;
    top.submenu = menu;
}

/* ---- the in-game panel ---- */
static const char *const PAGES[3] = {"Mods", "Values", "History"};
@interface HBPanel : NSView
@property int page, sel, top;
@property(strong) NSArray<HBRow *> *rows;
@property(strong) NSView *body;
@end
static HBPanel *panel;
static _Atomic int panel_open, fresh_open;
static NSView *glass(NSRect frame) { /* upstream's panel ground: the system's glass, dark, black at 0.22 over it */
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
    NSView *g = [[c alloc] initWithFrame:frame];
    [g setValue:@0 forKey:@"style"];
    g.appearance = [NSAppearance appearanceNamed:NSAppearanceNameDarkAqua];
    [g setValue:@20 forKey:@"cornerRadius"];
    dark.layer.backgroundColor = [NSColor colorWithCalibratedWhite:0 alpha:0.22].CGColor;
    [g setValue:dark forKey:@"contentView"];
    return g;
}
static NSTextField *label(NSString *t, CGFloat size, NSFontWeight weight, NSColor *color, NSRect frame,
                          NSTextAlignment align) {
    NSTextField *l = [NSTextField labelWithString:t ? t : @""];
    l.font = [NSFont systemFontOfSize:size weight:weight];
    l.textColor = color;
    l.frame = frame;
    l.alignment = align;
    l.lineBreakMode = NSLineBreakByTruncatingTail;
    return l;
}
@implementation HBPanel
- (BOOL)selectable:(int)i {
    return i >= 0 && i < (int)self.rows.count && self.rows[i].enabled;
}
- (void)refresh {
    self.rows = page_rows(self.page, snapshot());
    if (![self selectable:self.sel]) {
        int i = self.sel;
        while (i < (int)self.rows.count && ![self selectable:i]) i++;
        if (i == (int)self.rows.count) {
            i = self.sel;
            while (i >= 0 && ![self selectable:i]) i--;
        }
        self.sel = i;
    }
    NSView *window = self.superview;
    const CGFloat W = fmin(600, window.bounds.size.width - 40), H = fmin(500, window.bounds.size.height - 60);
    self.frame =
        NSMakeRect(floor((window.bounds.size.width - W) / 2), floor((window.bounds.size.height - H) / 2), W, H);
    [self.body removeFromSuperview];
    NSView *b = [[NSView alloc] initWithFrame:self.bounds];
    self.body = b;
    [self addSubview:b];
    NSColor *white = [NSColor colorWithCalibratedWhite:1 alpha:0.95], *dim = [NSColor colorWithCalibratedWhite:1
                                                                                                         alpha:0.5];
    [b addSubview:label(@"Homebrew", 17, NSFontWeightSemibold, white, NSMakeRect(24, H - 44, 200, 24),
                        NSTextAlignmentLeft)];
    for (int p = 2, x = (int)W - 24; p >= 0; p--) {
        NSTextField *t = label(@(PAGES[p]), 13, p == self.page ? NSFontWeightSemibold : NSFontWeightRegular,
                               p == self.page ? white : dim, NSZeroRect, NSTextAlignmentRight);
        [t sizeToFit];
        x -= (int)t.frame.size.width;
        t.frame = NSMakeRect(x, H - 41, t.frame.size.width, 18);
        x -= 18;
        [b addSubview:t];
    }
    const int rowh = 26, visible = (int)((H - 64 - 70) / rowh);
    if (self.sel >= 0 && self.sel < self.top) self.top = self.sel;
    if (self.sel >= self.top + visible) self.top = self.sel - visible + 1;
    if (self.top > (int)self.rows.count - visible) self.top = (int)self.rows.count - visible;
    if (self.top < 0) self.top = 0;
    for (int i = self.top, y = (int)H - 64 - rowh; i < (int)self.rows.count && i < self.top + visible; i++, y -= rowh) {
        HBRow *r = self.rows[i];
        const BOOL head = r.kind == R_HEAD;
        if (i == self.sel) {
            NSView *hl = [[NSView alloc] initWithFrame:NSMakeRect(12, y, W - 24, rowh)];
            hl.wantsLayer = YES;
            hl.layer.cornerRadius = 8;
            hl.layer.backgroundColor = [NSColor colorWithCalibratedWhite:1 alpha:0.14].CGColor;
            [b addSubview:hl];
        }
        const CGFloat indent = head ? 24 : r.child ? 56 : 40;
        NSColor *c = head ? dim : r.bad ? red() : r.enabled || r.kind == R_EVENT ? white : dim;
        NSString *text = r.fresh ? [r.text stringByAppendingString:@"  · new"] : r.text;
        [b addSubview:label(text, head ? 12 : 13, head ? NSFontWeightSemibold : NSFontWeightRegular, c,
                            NSMakeRect(indent, y + 4, W * 0.62 - indent, 18), NSTextAlignmentLeft)];
        if (r.right)
            [b addSubview:label(r.right, head ? 11 : 13, NSFontWeightRegular,
                                head                      ? dim
                                : r.bad                   ? red()
                                : [r.right isEqual:@"On"] ? green()
                                                          : white,
                                NSMakeRect(W * 0.62, y + 4, W * 0.38 - 28, 18), NSTextAlignmentRight)];
    }
    HBRow *cur = [self selectable:self.sel] ? self.rows[self.sel] : nil;
    NSTextField *detail = label(cur.detail, 12, NSFontWeightRegular, cur.bad ? red() : dim,
                                NSMakeRect(24, 30, W - 48, 32), NSTextAlignmentLeft);
    detail.maximumNumberOfLines = 2;
    detail.lineBreakMode = NSLineBreakByWordWrapping;
    [b addSubview:detail];
    [b addSubview:label(@"A choose · ←/→ change · L/R pages · B close      keys: arrows · Return · Tab · 9 or Esc", 11,
                        NSFontWeightRegular, dim, NSMakeRect(24, 10, W - 48, 16), NSTextAlignmentLeft)];
}
- (void)move:(int)d {
    int i = self.sel + d;
    while (i >= 0 && i < (int)self.rows.count && ![self selectable:i]) i += d;
    if ([self selectable:i]) self.sel = i;
    [self refresh];
}
- (void)turn:(int)d {
    self.page = (self.page + 3 + d) % 3;
    self.sel = 0;
    self.top = 0;
    [self refresh];
}
- (void)press {
    HBRow *r = [self selectable:self.sel] ? self.rows[self.sel] : nil;
    if (r.kind == R_MOD)
        hb_switch(r.key.UTF8String, !r.want);
    else if (r.kind == R_ACTION)
        hb_post(r.command.UTF8String);
}
- (void)change:(int)d {
    HBRow *r = [self selectable:self.sel] ? self.rows[self.sel] : nil;
    if (r.kind == R_VALUE) {
        const double step = step_of(r);
        hb_value_set(r.key.UTF8String, round((r.v + d * step) / step) * step);
    } else if (r.kind == R_MOD && r.want != (d > 0))
        hb_switch(r.key.UTF8String, d > 0);
    else if (r.kind != R_MOD)
        [self turn:d];
}
@end
static void panel_log(void) {
    if (!panel) {
        hb_say("panel: closed");
        return;
    }
    HBRow *r = panel.sel >= 0 && panel.sel < (int)panel.rows.count ? panel.rows[panel.sel] : nil;
    hb_say("panel: open, page %s, row %d of %d: %s%s%s", PAGES[panel.page], panel.sel + 1, (int)panel.rows.count,
           r.text.UTF8String ?: "-", r.right ? " | " : "", r.right.UTF8String ?: "");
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
        menu_build();
        [panel refresh];
    });
}

/* ---- input: the game thread's pad (ui_pad), the main thread's keys and tick ---- */
static _Atomic uint64_t pad_buttons;
static _Atomic int32_t pad_lx, pad_ly;
static _Atomic int was_open[5];
static _Atomic uint64_t held_mask[5];
void ui_pad(int style, int n, HBNpad *o) {
    if (n <= 0 || !o || style < 0 || style > 4 || !(o[0].attributes & 1)) return;
    if (atomic_load(&panel_open)) {
        atomic_store(&pad_buttons, o[0].buttons);
        atomic_store(&pad_lx, o[0].lx);
        atomic_store(&pad_ly, o[0].ly);
        for (int k = 0; k < n; k++) {
            o[k].buttons = 0;
            o[k].lx = o[k].ly = o[k].rx = o[k].ry = 0;
        }
        atomic_store(&was_open[style], 1);
    } else { /* buttons held as it closed stay away from the game until let go */
        if (atomic_exchange(&was_open[style], 0)) atomic_store(&held_mask[style], o[0].buttons);
        const uint64_t mask = atomic_fetch_and(&held_mask[style], o[0].buttons) & o[0].buttons;
        for (int k = 0; mask && k < n; k++) o[k].buttons &= ~mask;
    }
}
static int bound(const char *file,
                 const char *input) { /* an input named in the player's layout file (controls.txt / keyboard.txt) */
    const char *c = getenv("TOTK_CONTROLS");
    char path[1200];
    if (!c || !*c) return 0;
    snprintf(path, sizeof path, "%s", c);
    char *slash = strrchr(path, '/');
    if (slash) snprintf(slash + 1, sizeof path - (size_t)(slash + 1 - path), "%s", file);
    NSString *t = [NSString stringWithContentsOfFile:@(path) encoding:NSUTF8StringEncoding error:nil];
    const BOOL pad = !strcmp(file, "controls.txt");
    for (NSString *line in [t componentsSeparatedByString:@"\n"]) {
        NSString *l = [line componentsSeparatedByString:@"#"][0];
        NSArray *kv = [l componentsSeparatedByString:@"="];
        if (kv.count != 2) continue;
        NSString *k = [kv[0] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet],
                 *v = [kv[1] stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceCharacterSet];
        if (pad && [k caseInsensitiveCompare:@(input)] == NSOrderedSame &&
            ![[v componentsSeparatedByString:@" "][0] isEqual:@"none"])
            return 1;
        if (!pad)
            for (NSString *w in [v componentsSeparatedByCharactersInSet:NSCharacterSet.whitespaceCharacterSet])
                if ([w caseInsensitiveCompare:@(input)] == NSOrderedSame) return 1;
    }
    return 0;
}
static int hold_opens(void) { /* the touchpad's hold is ours unless it is the settings button or drives a game button */
    static int (*settings_button)(void);
    if (!settings_button) settings_button = dlsym(RTLD_DEFAULT, "runtime_gamepad_settings_button");
    return hb_game_input() && !(settings_button && settings_button() == 16) && !bound("controls.txt", "touchpad");
}
static void panel_key(unsigned short code, BOOL shift) {
    switch (code) {
        case 126: [panel move:-1]; break;
        case 125: [panel move:1]; break;
        case 123: [panel change:-1]; break;
        case 124: [panel change:1]; break;
        case 36:
        case 76:
        case 49: [panel press]; break;
        case 48: [panel turn:shift ? -1 : 1]; break;
        case 53:
        case 25: panel_show(0); break;
    }
}
static void pad_input(void) { /* the panel's controller: edges and repeats from the game's own state */
    static uint64_t prev;
    static double since[4], last[4];
    const double now = CFAbsoluteTimeGetCurrent();
    const uint64_t b = atomic_load(&pad_buttons);
    const int32_t lx = atomic_load(&pad_lx), ly = atomic_load(&pad_ly);
    if (atomic_exchange(&fresh_open, 0)) {
        prev = b;
        return;
    }
    const uint64_t edge = b & ~prev;
    prev = b;
    /* B closes, A chooses, L / R turn the pages */
    if (edge & 2) {
        panel_show(0);
        return;
    }
    if (edge & 1) [panel press];
    if (edge & (1u << 6)) [panel turn:-1];
    if (edge & (1u << 7)) [panel turn:1];
    const int dir[4] = {(b & (1u << 13)) || ly > 16000, (b & (1u << 15)) || ly < -16000,
                        (b & (1u << 12)) || lx < -16000, (b & (1u << 14)) || lx > 16000};
    for (int d = 0; d < 4; d++) {
        if (!dir[d]) {
            since[d] = 0;
            continue;
        }
        const int first = since[d] == 0;
        if (first) since[d] = last[d] = now;
        if (!first && !(now - since[d] > 0.4 && now - last[d] > 0.09)) continue;
        last[d] = now;
        if (d < 2)
            [panel move:d ? 1 : -1];
        else
            [panel change:d == 2 ? -1 : 1];
    }
}
void ui_start(void) {
    menu_build();
    const char *ignore = getenv("TOTK_IGNORE_USER_INPUT");
    if (ignore && atoi(ignore)) return; /* scripted sessions: the command file ("panel ...") */
    [NSEvent
        addLocalMonitorForEventsMatchingMask:NSEventMaskKeyDown
                                     handler:^NSEvent *(NSEvent *ev) {
                                         if ([NSApp.keyWindow.firstResponder isKindOfClass:NSText.class] ||
                                             (ev.modifierFlags & NSEventModifierFlagCommand))
                                             return ev;
                                         if (panel) {
                                             panel_key(ev.keyCode, (ev.modifierFlags & NSEventModifierFlagShift) != 0);
                                             return nil;
                                         }
                                         if (ev.keyCode == 25 && !ev.ARepeat && hb_game_input() &&
                                             !bound("keyboard.txt", "9")) {
                                             panel_show(1);
                                             return nil;
                                         }
                                         if (!ev.ARepeat) hb_key(ev.keyCode);
                                         return ev;
                                     }];
    [NSTimer scheduledTimerWithTimeInterval:1.0 / 120
                                    repeats:YES
                                      block:^(NSTimer *t) {
                                          static struct {
                                              const void *id;
                                              int down, used;
                                              double at;
                                          } touch[8];
                                          HBPad pads[8];
                                          int n = 0;
                                          const double now = CFAbsoluteTimeGetCurrent();
                                          (void)t;
                                          if (panel && !hb_game_input())
                                              panel_show(0); /* upstream's settings panel came up */
                                          for (GCController *c in GCController.controllers) {
                                              GCExtendedGamepad *p = c.extendedGamepad;
                                              if (!p || n == 8) continue;
                                              GCControllerButtonInput *tb =
                                                  [p isKindOfClass:GCDualSenseGamepad.class]
                                                      ? ((GCDualSenseGamepad *)p).touchpadButton
                                                  : [p isKindOfClass:GCDualShockGamepad.class]
                                                      ? ((GCDualShockGamepad *)p).touchpadButton
                                                      : nil;
                                              int tap = 0;
                                              const int raw = tb ? tb.isPressed : 0;
                                              if (touch[n].id != (__bridge const void *)c) {
                                                  touch[n].id = (__bridge const void *)c;
                                                  touch[n].down = raw;
                                                  touch[n].used = 1;
                                              }
                                              if (raw && !touch[n].down) {
                                                  touch[n].down = 1;
                                                  touch[n].at = now;
                                                  touch[n].used = 0;
                                              }
                                              if (raw && !touch[n].used && now - touch[n].at >= 1.0) {
                                                  touch[n].used = 1;
                                                  if (panel || hold_opens()) panel_show(!panel);
                                              }
                                              if (!raw && touch[n].down) {
                                                  touch[n].down = 0;
                                                  tap = !touch[n].used;
                                              }
                                              if (tap && panel) {
                                                  panel_show(0);
                                                  tap = 0;
                                              }
                                              pads[n] = (HBPad){(__bridge const void *)c, tb ? tap : -1,
                                                                p.leftTrigger.value, p.rightTrigger.value};
                                              n++;
                                          }
                                          if (panel)
                                              pad_input();
                                          else
                                              hb_tick(pads, n);
                                      }];
}

/* ---- the command file's panel and menu commands (tests) ---- */
void ui_command(const char *line) {
    NSString *l = @(line);
    dispatch_async(dispatch_get_main_queue(), ^{
        NSArray *w = [l componentsSeparatedByString:@" "];
        if ([w[0] isEqual:@"menu"]) {
            menu_build();
            for (NSMenuItem *i in [NSApp.mainMenu itemWithTitle:@"Homebrew"].submenu.itemArray) {
                NSString *t = i.view              ? [(NSTextField *)[i.view viewWithTag:1] stringValue]
                              : i.isSeparatorItem ? @"----"
                                                  : i.title;
                hb_say(
                    "menu: %s%s%s%s%s", i.indentationLevel ? "  " : "", i.state == NSControlStateValueOn ? "[x] " : "",
                    t.UTF8String, i.badge ? [[NSString stringWithFormat:@" (%@)", i.badge.stringValue] UTF8String] : "",
                    i.submenu ? [[NSString stringWithFormat:@" > %ld items", (long)i.submenu.numberOfItems] UTF8String]
                              : "");
            }
            return;
        }
        NSString *verb = w.count > 1 ? w[1] : @"";
        if ([verb isEqual:@"open"]) {
            panel_show(1);
            return;
        }
        if ([verb isEqual:@"close"]) {
            panel_show(0);
            return;
        }
        if (!panel) {
            hb_say("panel: closed");
            return;
        }
        if ([verb isEqual:@"up"])
            [panel move:-1];
        else if ([verb isEqual:@"down"])
            [panel move:1];
        else if ([verb isEqual:@"left"])
            [panel change:-1];
        else if ([verb isEqual:@"right"])
            [panel change:1];
        else if ([verb isEqual:@"press"])
            [panel press];
        else if ([verb isEqual:@"page"] && w.count > 2) {
            panel.page = [w[2] intValue] % 3;
            panel.sel = 0;
            panel.top = 0;
            [panel refresh];
        }
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 200 * NSEC_PER_MSEC), dispatch_get_main_queue(),
                       ^{ panel_log(); });
    });
}
