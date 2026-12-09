/* TypeScript and modules for the scripts: Sucrase (third_party/sucrase, embedded) turns a .ts file into JavaScript, and
   import / export (in a .ts file, or a .js file that uses them) into require / exports, every line where it was, so an
   error's line is the file's own. It runs in a context of its own, made on first use (only when there is a .ts file
   or a module). Types are only taken out, not checked: the editor checks them (tsconfig.json, game.d.ts). */
#include "scripts/scripts_int.h"

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wc23-extensions"
static const char SUCRASE[] = {
#embed "../../third_party/sucrase/sucrase.min.js"
    ,
    0,
};
#pragma clang diagnostic pop

static JSContext *ts_cx;
static JSValue *transform;
static JSValue *ts_error;

/* Sucrase's transform, its context made the first time */
static JSValue *sucrase(void) {
    if (!transform) {
        ts_cx = [[JSContext alloc] initWithVirtualMachine:vm];
        ts_cx.exceptionHandler = ^(JSContext *c, JSValue *e) {
            (void)c;
            ts_error = e;
        };
        [ts_cx evaluateScript:@(SUCRASE) withSourceURL:[NSURL URLWithString:@"sucrase.min.js"]];
        transform = ts_cx[@"Sucrase"][@"transform"];
        if (transform.isUndefined) {
            host->log("scripts: Sucrase did not load (third_party/sucrase/sucrase.min.js)");
        }
    }
    return transform;
}

/* import / export at a line's start (not import(...)): the file is a module */
static BOOL uses_modules(NSString *code) {
    static NSRegularExpression *re;
    if (!re) {
        re = [NSRegularExpression regularExpressionWithPattern:@"^[ \\t]*(import|export)\\b(?![ \\t]*\\()"
                                                       options:NSRegularExpressionAnchorsMatchLines
                                                         error:nil];
    }
    return [re firstMatchInString:code options:0 range:NSMakeRange(0, code.length)] != nil;
}

NSString *scripts_compile(NSString *code, NSString *file, NSString **why) {
    const BOOL ts = [file hasSuffix:@".ts"];
    if (!ts && !uses_modules(code)) {
        return code; /* plain JavaScript runs as it is */
    }
    JSValue *fn = sucrase();
    if (fn.isUndefined) {
        *why = [NSString stringWithFormat:@"%@: no TypeScript (Sucrase did not load)", file];
        return nil;
    }
    NSArray *transforms = ts ? @[ @"typescript", @"imports" ] : @[ @"imports" ];
    NSDictionary *options = @{@"transforms" : transforms, @"disableESTransforms" : @YES, @"filePath" : file};
    ts_error = nil;
    JSValue *out = [fn callWithArguments:@[ code, options ]];
    if (ts_error) {
        JSValue *loc = ts_error[@"loc"];
        NSString *line = loc.isObject ? [loc[@"line"] toString] : @"1";
        NSString *message = [ts_error[@"message"] toString];
        NSString *prefix = [NSString stringWithFormat:@"Error transforming %@: ", file];
        if ([message hasPrefix:prefix]) {
            message = [message substringFromIndex:prefix.length];
        }
        *why = [NSString stringWithFormat:@"%@:%@: %@", file, line, message];
        ts_error = nil;
        return nil;
    }
    return [out[@"code"] toString];
}
