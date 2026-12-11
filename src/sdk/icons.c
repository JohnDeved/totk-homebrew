/* Captured icons, as the game makes them for fused weapons: a base icon with an overlay in its lower right corner,
   written as <profile>/cache/0/icon/<Category>_<number>.png, where the pause menu loads the icon of an item's
   attachment SerialNumber. The sources are the game's icons the install decodes (<data>/zonai/icons/<actor>.png).
   icon.compose answers the number at once (a free one: neither reserved here nor a file there) and makes the file on a
   queue of its own, so no picture work runs on a game thread or under a mod's lock; icon.drop takes one away on the
   same queue, after it. The numbers handed out stay reserved (kept across the SDK's reloads) until dropped.
   icon.texture: an item's own icon as a texture, for a mod's picture pane (bow_fuse's corner icons): loaded as the
   pause menu's cells load their items' (res_load through a resource binder, kept with its path in kept memory: the
   loader may hold both), each item's once, kept loaded. */
#include "sdk_int.h"

#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <ImageIO/ImageIO.h>
#include <dispatch/dispatch.h>
#include <os/lock.h>
#include <sys/stat.h>
#include <unistd.h>

#define PLACES(X, F)                                                     \
    X(res_load_arg_vtable)                                               \
    F(res_load, int, (void *binder, void *path, void *arg, int *status)) \
    F(res_get, uint64_t, (void *binder))
ZN_PLACES(res, PLACES)

enum {
    CATS = 12,
    NUMBERS = 1000, /* <Category>_000 .. _999 */
    ICON_PX = 144,
    PATH = 1200,
    TEXTURES = 128, /* items' icons loaded as textures */
};

typedef struct {
    char actor[SDK_NAME];
    char path[SDK_NAME + 24];                     /* UI/Tex/Icon/<actor>.bntx */
    _Alignas(16) uint8_t binder[RES_BINDER_SIZE]; /* the game's loader writes it */
    int ready;                                    /* seen loaded (logged once) */
} Texture;

typedef struct {
    char tag[32]; /* the loads' tag, the cells' own */
    int n;
    Texture t[TEXTURES];
} Textures; /* kept across the SDK's reloads */

typedef struct {
    os_unfair_lock lock;
    int next[CATS];                  /* the next number tried */
    uint8_t reserved[CATS][NUMBERS]; /* handed out, not dropped */
} Numbers;

static Numbers *numbers;
static Textures *textures;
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

/* ---- items' icons as textures (the game's main thread) ---- */
/* an item's texture, its load asked for when new: NULL when the table is full */
static Texture *texture_of(const char *actor) {
    for (int i = 0; i < textures->n; i++) {
        if (strcmp(textures->t[i].actor, actor) == 0) {
            return &textures->t[i];
        }
    }
    if (textures->n >= TEXTURES || !res.res_load || !res.at.res_load_arg_vtable) {
        return NULL;
    }
    Texture *t = &textures->t[textures->n++];
    memset(t, 0, sizeof *t);
    snprintf(t->actor, sizeof t->actor, "%s", actor);
    snprintf(t->path, sizeof t->path, "UI/Tex/Icon/%s.bntx", actor);

    struct {
        char *path;
        int32_t size;
    } path = {t->path, (int32_t)sizeof t->path};

    struct {
        uint64_t vtable;
        uint8_t kind[8];
        uint64_t tag, path, zero;
    } arg = {
        AT(zn_host, res.at.res_load_arg_vtable),
        {2, 2, 1},
        (uint64_t)(uintptr_t)textures->tag,
        (uint64_t)(uintptr_t)t->path,
        0,
    };

    _Static_assert(sizeof arg == RES_LOAD_ARG_SIZE, "res_load's argument");
    (void)res.res_load(t->binder, &path, &arg, NULL);
    return t;
}

uint64_t sdk_icon_texture(const char *actor) {
    Texture *t = textures && actor && *actor && strlen(actor) < SDK_NAME ? texture_of(actor) : NULL;
    const uint64_t loaded = t && res.res_get ? res.res_get(t->binder) : 0;
    const uint64_t tex = loaded ? loaded + RES_TEXTURE : 0;
    const uint64_t vtable = tex ? game_u64(tex) : 0;
    const uint64_t ready = vtable ? game_u64(vtable + TEXTURE_READY) : 0;
    if (!ready || !(((uint64_t (*)(uint64_t))(uintptr_t)ready)(tex) & 1)) {
        return 0;
    }
    if (!t->ready) {
        t->ready = 1;
        ZN_LOG("icon: %s's texture loaded", t->actor);
    }
    return tex;
}

int icons_init(const ZNHost *h) {
    numbers = h->keep("sdk.icons", sizeof *numbers);
    textures = h->keep("sdk.icon_textures", sizeof *textures);
    if (textures) {
        snprintf(textures->tag, sizeof textures->tag, "Pouch::IconCapture_bntx");
    }
    (void)res_resolve();
    if (!queue) {
        queue = dispatch_queue_create("zonai.icons", DISPATCH_QUEUE_SERIAL);
    }
    (void)h->path(ZN_DIR_USER, "zonai/icons", src_dir, sizeof src_dir);
    (void)h->path(ZN_DIR_PROFILE, "cache/0/icon", dest_dir, sizeof dest_dir);
    return numbers && textures && queue;
}
