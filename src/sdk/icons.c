/* Captured icons, as the game makes them for fused weapons: a base icon with an overlay in its lower right corner,
   written as <profile>/cache/0/icon/<Category>_<number>.png, where the pause menu loads the icon of an item's
   attachment SerialNumber. The sources are the game's icons the install decodes (<data>/zonai/icons/<actor>.png).
   icon.compose answers the number at once (a free one: neither reserved here nor a file there) and makes the file on a
   queue of its own, so no picture work runs on a game thread or under a mod's lock; icon.drop takes one away on the
   same queue, after it. The numbers handed out stay reserved (kept across the SDK's reloads) until dropped. */
#include "sdk_int.h"

#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <ImageIO/ImageIO.h>
#include <dispatch/dispatch.h>
#include <os/lock.h>
#include <sys/stat.h>
#include <unistd.h>

enum {
    CATS = 12,
    NUMBERS = 1000, /* <Category>_000 .. _999 */
    ICON_PX = 144,
    PATH = 1200,
};

typedef struct {
    os_unfair_lock lock;
    int next[CATS];                  /* the next number tried */
    uint8_t reserved[CATS][NUMBERS]; /* handed out, not dropped */
} Numbers;

static Numbers *numbers;
static dispatch_queue_t queue;
static char src_dir[1100], dest_dir[1100];

static void source_path(const char *actor, char *out) {
    snprintf(out, PATH, "%s/%s.png", src_dir, actor);
}

/* <Category>_<number>.png's path: 1, or 0 for a category the enums do not name */
static int icon_path(int category, int number, char *out) {
    char cat[SDK_NAME];
    if (!sdk_category_name(category, cat)) {
        return 0;
    }
    snprintf(out, PATH, "%s/%s_%03d.png", dest_dir, cat, number);
    return 1;
}

static int exists(const char *path) {
    struct stat st;
    return stat(path, &st) == 0;
}

/* ---- the picture (on the queue) ---- */
static CGImageRef create_png(const char *path) { /* +1 ("Create": the caller releases it) */
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, (CFIndex)strlen(path), 0);
    CGImageSourceRef src = url ? CGImageSourceCreateWithURL(url, NULL) : NULL;
    CGImageRef img = src ? CGImageSourceCreateImageAtIndex(src, 0, NULL) : NULL;
    if (src) {
        CFRelease(src);
    }
    if (url) {
        CFRelease(url);
    }
    return img;
}

static int write_png(CGImageRef img, const char *path) {
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, (CFIndex)strlen(path), 0);
    CGImageDestinationRef dst = url ? CGImageDestinationCreateWithURL(url, CFSTR("public.png"), 1, NULL) : NULL;
    int ok = 0;
    if (dst) {
        CGImageDestinationAddImage(dst, img, NULL);
        ok = CGImageDestinationFinalize(dst);
        CFRelease(dst);
    }
    if (url) {
        CFRelease(url);
    }
    return ok;
}

/* base_png with overlay_png in its lower right corner (55 %), written to out_png: 1 when done */
static int compose(const char *base_png, const char *overlay_png, const char *out_png) {
    CGImageRef b = create_png(base_png);
    CGImageRef m = create_png(overlay_png);
    CGColorSpaceRef rgb = CGColorSpaceCreateDeviceRGB();
    CGContextRef cx = CGBitmapContextCreate(
        NULL,
        ICON_PX,
        ICON_PX,
        8,
        (size_t)ICON_PX * 4,
        rgb,
        (uint32_t)kCGImageAlphaPremultipliedLast
    );
    int ok = 0;
    if (b && m && cx) {
        const CGFloat full = ICON_PX;
        const CGFloat part = full * 0.55;
        CGContextSetInterpolationQuality(cx, kCGInterpolationHigh);
        CGContextDrawImage(cx, CGRectMake(0, 0, full, full), b);
        CGContextDrawImage(cx, CGRectMake(full - part, 0, part, part), m);
        CGImageRef out = CGBitmapContextCreateImage(cx);
        ok = out && write_png(out, out_png);
        if (out) {
            CGImageRelease(out);
        }
    }
    if (cx) {
        CGContextRelease(cx);
    }
    CGColorSpaceRelease(rgb);
    if (b) {
        CGImageRelease(b);
    }
    if (m) {
        CGImageRelease(m);
    }
    return ok;
}

/* ---- the numbers ---- */
/* a free number of the category, reserved: -1 when all are taken (the lock held) */
static int pick_locked(int category) {
    char path[PATH];
    for (int tries = 0; tries < NUMBERS; tries++) {
        const int n = numbers->next[category];
        numbers->next[category] = (n + 1) % NUMBERS;
        if (!numbers->reserved[category][n] && icon_path(category, n, path) && !exists(path)) {
            numbers->reserved[category][n] = 1;
            return n;
        }
    }
    return -1;
}

int sdk_icon_compose(const char *base, const char *overlay, int category, int number) {
    char b[PATH];
    char m[PATH];
    char path[PATH];
    if (!numbers || !base || !overlay || category < 0 || category >= CATS || number >= NUMBERS) {
        return -1;
    }
    source_path(base, b);
    source_path(overlay, m);
    if (!exists(b) || !exists(m)) {
        ZN_LOG("icon: no source for %s or %s in %s (zn.py install decodes them)", base, overlay, src_dir);
        return -1;
    }
    os_unfair_lock_lock(&numbers->lock);
    if (number >= 0) {
        numbers->reserved[category][number] = 1; /* again: a load's fuse, its number kept */
    } else {
        number = pick_locked(category);
    }
    os_unfair_lock_unlock(&numbers->lock);
    if (number < 0 || !icon_path(category, number, path)) {
        return -1;
    }
    char *job = NULL;
    if (asprintf(&job, "%s\n%s\n%s", b, m, path) < 0 || !job) {
        return -1;
    }
    dispatch_async(queue, ^{
        char *base_png = job;
        char *overlay_png = strchr(base_png, '\n');
        *overlay_png++ = 0;
        char *out_png = strchr(overlay_png, '\n');
        *out_png++ = 0;
        if (!compose(base_png, overlay_png, out_png)) {
            ZN_LOG("icon: %s not made", out_png);
        }
        free(job);
    });
    return number;
}

int sdk_icon_drop(int category, int number) {
    char path[PATH];
    if (!numbers || category < 0 || category >= CATS || number < 0 || number >= NUMBERS
        || !icon_path(category, number, path)) {
        return 0;
    }
    os_unfair_lock_lock(&numbers->lock);
    const int was = numbers->reserved[category][number];
    numbers->reserved[category][number] = 0;
    os_unfair_lock_unlock(&numbers->lock);
    char *job = strdup(path);
    if (job) {
        dispatch_async(queue, ^{
            (void)unlink(job);
            free(job);
        });
    }
    return was;
}

int icons_init(const ZNHost *h) {
    numbers = h->keep("sdk.icons", sizeof *numbers);
    if (!queue) {
        queue = dispatch_queue_create("zonai.icons", DISPATCH_QUEUE_SERIAL);
    }
    (void)h->path(ZN_DIR_USER, "zonai/icons", src_dir, sizeof src_dir);
    (void)h->path(ZN_DIR_PROFILE, "cache/0/icon", dest_dir, sizeof dest_dir);
    return numbers && queue;
}
