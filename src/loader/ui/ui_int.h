/* The loader's UI, shared between its files: the note, the panel's rows, the panel, its input. */

#pragma once

#include "loader/loader.h"
#include <zonai/layout.h>

#import <AppKit/AppKit.h>
#import <GameController/GameController.h>

#include <dlfcn.h>
#include <math.h>
#include <stdatomic.h>
#include <time.h>

/* ---- rows: a library's mods and actions, the values, the recent reloads (the panel's pages; the menu's items) ---- */
typedef NS_ENUM(int, RowKind) {
    R_HEAD,
    R_MOD,
    R_ACTION,
    R_VALUE,
    R_EVENT
};

@interface ZNRow : NSObject
@property(nonatomic) RowKind kind;
@property(nonatomic, copy) NSString *text, *right, *detail, *key, *command;
@property(nonatomic) BOOL enabled, bad, child, fresh, want;
@property(nonatomic) double lo, hi, v;
@end

@interface ZNPanel : NSView
@property(nonatomic) int page, sel, top;
@property(nonatomic, strong) NSArray<ZNRow *> *rows;
@property(nonatomic, strong) NSView *body;
- (ZNRow *)rowAt:(int)i;
- (void)refresh;
- (void)move:(int)d;
- (void)turn:(int)d;
- (void)press;
- (void)change:(int)d;
@end

/* ---- shared state (defined in the file named) ---- */

/* panel.m */

extern ZNPanel *panel;

extern _Atomic int panel_open, fresh_open;

/* ---- shared functions ---- */

/* rows.m */

NSWindow *game_window(void);

NSColor *green(void);

NSColor *red(void);

NSColor *white(void);

NSColor *dim(void);

ZNState *snapshot(void);

NSArray<ZNRow *> *page_rows(int page, const ZNState *s);

double step_of(double lo, double hi);

CGFloat row_indent(ZNRow *r);

NSColor *row_color(ZNRow *r);

/* panel.m */

void menu_build(void);

void panel_log(void);

void panel_show(int open);
