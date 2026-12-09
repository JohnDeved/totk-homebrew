/* The note: bottom centre, green, red when something is out or refused, fading after 3 s. */

#include "loader/ui/ui_int.h"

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
