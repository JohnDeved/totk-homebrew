/* The panel's rows: a library's mods and actions, the values, the recent reloads (the panel's pages, the menu's
   items); the colours and the state's snapshot they are drawn from. */

#include "loader/ui/ui_int.h"

/* The loader's UI. The reload note (as upstream's screenshot note). The in-game Zonai Hook panel, in pages: Mods (per
   library its generation, start version or dev build, its mods on / off / out and why, new this session, its actions),
   Values (the live numbers), History (the recent reloads). Key 9, holding the touchpad a second or the menu bar's one
   item opens it; the d-pad or the stick, A, B, L / R (the game's own controller state, so the player's layout), or the
   arrows, Return, Escape, Tab. While it is open the game and the mods get a pad at rest; a touchpad tap (shorter than
   the hold) is what the mods see as the touchpad. */

NSWindow *game_window(void) {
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

NSColor *green(void) {
    return [NSColor colorWithCalibratedRed:80 / 255.0 green:1 blue:120 / 255.0 alpha:1];
}

NSColor *red(void) {
    return [NSColor colorWithCalibratedRed:1 green:0.45 blue:0.4 alpha:1];
}

NSColor *white(void) {
    return [NSColor colorWithCalibratedWhite:1 alpha:0.95];
}

NSColor *dim(void) {
    return [NSColor colorWithCalibratedWhite:1 alpha:0.5];
}

/* main thread */
ZNState *snapshot(void) {
    static ZNState s;
    zn_state(&s);
    return &s;
}

static int is_developer(const ZNLibState *l) {
    return strcmp(l->name, "developer") == 0;
}

@implementation ZNRow

+ (instancetype)kind:(RowKind)k text:(NSString *)t {
    ZNRow *r = [ZNRow new];
    r.kind = k;
    r.text = t;
    r.enabled = k != R_HEAD && k != R_EVENT;
    return r;
}

+ (instancetype)action:(NSString *)t command:(NSString *)c {
    ZNRow *r = [ZNRow kind:R_ACTION text:t];
    r.command = c;
    return r;
}

@end

static NSString *lib_status(const ZNLibState *l) {
    if (l->unloaded) {
        return @"unloaded";
    }
    return [NSString
        stringWithFormat:@"gen %d · %@ · %@", l->gen, hhmm(l->at), l->start ? @"start version" : @"dev build"];
}

static NSArray<ZNRow *> *lib_actions(const ZNLibState *l) {
    NSMutableArray *a = [NSMutableArray array];
    /* traces come and go with tools/zn */
    if (is_developer(l)) {
        return a;
    }
    void (^add)(NSString *, NSString *) = ^(NSString *t, NSString *verb) {
        [a addObject:[ZNRow action:t command:[NSString stringWithFormat:@"%@ %@", verb, @(l->name)]]];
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

static ZNRow *mod_row(const ZNLibState *l, const ZNModState *x, int parent_on) {
    ZNRow *r = [ZNRow kind:R_MOD text:@(x->title)];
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

static NSArray<ZNRow *> *mod_rows(const ZNLibState *l) {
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
static int any_dev(const ZNState *s) {
    for (int l = 0; l < s->nlibs; l++) {
        if (!s->libs[l].unloaded && !s->libs[l].start) {
            return 1;
        }
    }
    return 0;
}

static NSArray<ZNRow *> *mods_page(const ZNState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    for (int l = 0; l < s->nlibs; l++) {
        const ZNLibState *x = &s->libs[l];
        ZNRow *h = [ZNRow kind:R_HEAD text:@(x->title)];
        h.right = lib_status(x);
        [rows addObject:h];
        if (!x->unloaded) {
            [rows addObjectsFromArray:mod_rows(x)];
        }
        [rows addObjectsFromArray:lib_actions(x)];
    }
    [rows addObject:[ZNRow kind:R_HEAD text:@"All libraries"]];
    [rows addObject:[ZNRow action:@"Back to the start versions" command:@"start all"]];
    if (any_dev(s)) {
        [rows addObject:[ZNRow action:@"Keep all as start versions" command:@"keep all"]];
    }
    return rows;
}

static NSArray<ZNRow *> *values_page(const ZNState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    NSString *owner = nil;
    for (int i = 0; i < s->nvalues; i++) {
        const ZNValueState *v = &s->values[i];
        if (![owner isEqual:@(v->owner)]) {
            owner = @(v->owner);
            [rows addObject:[ZNRow kind:R_HEAD text:owner]];
        }
        ZNRow *r = [ZNRow kind:R_VALUE text:@(v->title)];
        r.key = @(v->key);
        r.lo = v->lo;
        r.hi = v->hi;
        r.v = v->v;
        r.right = [NSString stringWithFormat:@"◀ %@ ▶", number(v->v)];
        r.detail = [NSString stringWithFormat:@"%@ to %@ · left / right change it", number(v->lo), number(v->hi)];
        [rows addObject:r];
    }
    if (!s->nvalues) {
        [rows addObject:[ZNRow kind:R_EVENT text:@"No mod has live values."]];
    }
    return rows;
}

static NSArray<ZNRow *> *history_page(const ZNState *s) {
    NSMutableArray *rows = [NSMutableArray array];
    for (int i = 0; i < s->nevents; i++) {
        NSString *t = [NSString stringWithFormat:@"%@  %@", hhmm(s->events[i].at), @(s->events[i].text)];
        ZNRow *r = [ZNRow kind:R_EVENT text:t];
        r.bad = s->events[i].bad;
        [rows addObject:r];
    }
    if (!s->nevents) {
        [rows addObject:[ZNRow kind:R_EVENT text:@"No reloads yet."]];
    }
    return rows;
}

NSArray<ZNRow *> *page_rows(int page, const ZNState *s) {
    if (page == 0) {
        return mods_page(s);
    }
    if (page == 1) {
        return values_page(s);
    }
    return history_page(s);
}

/* about a fortieth of the range, on 1 / 2 / 5 */
double step_of(double lo, double hi) {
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

CGFloat row_indent(ZNRow *r) {
    if (r.kind == R_HEAD) {
        return 24;
    }
    return r.child ? 56 : 40;
}

/* headings dim, a mod out red, what can be chosen (and the history) white */
NSColor *row_color(ZNRow *r) {
    if (r.kind == R_HEAD) {
        return dim();
    }
    if (r.bad) {
        return red();
    }
    return r.enabled || r.kind == R_EVENT ? white() : dim();
}
