/* The scripts' own thread: every line of JavaScript runs on it (a thread of its own that runs nothing else: not a
   GCD queue, whose pooled threads go on to run other work), never on one of the game's threads.
   JavaScriptCore keeps each thread that ran JavaScript, and its collector scans that thread's stack from where the
   thread is now to its start; upstream runs the game's threads (its main thread too) on stacks of their own at times,
   and such a scan stops the game. So the game's main thread hands its JavaScript (handlers, a patch) to this thread
   and, while it waits, makes the game calls that JavaScript asks for (natives, nodes: the game's code on the game's
   thread); a patch that fires inside one of those calls runs here too, while the JavaScript that asked waits. The
   game's other threads (a patch on one of them, the DualSense's) only wait. */
#include "scripts/scripts_int.h"

enum {
    JS_THREAD_STACK = 8 << 20,
};

static pthread_t js_thread;
static pthread_mutex_t jobs_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t jobs_cond = PTHREAD_COND_INITIALIZER;
static NSMutableArray *jobs;        /* blocks for the thread, in order */
static _Atomic uintptr_t game_main; /* the game's main thread (frame), as pthread_self */

/* the two waits' mailboxes: the game's main thread makes main_call for the JavaScript; this thread runs js_call (a
   patch the game's main thread hit inside that call) for the game's main thread */
static dispatch_semaphore_t to_main, to_js, js_done;
static void (^main_call)(void);
static void (^js_call)(void);
static _Atomic int in_game_call; /* the game's main thread makes a game call for the JavaScript now */

int game_calls;

void scripts_game_thread(void) {
    atomic_store(&game_main, (uintptr_t)pthread_self());
}

static void *js_main(void *arg) {
    (void)arg;
    pthread_setname_np("zonai scripts");
    for (;;) {
        pthread_mutex_lock(&jobs_lock);
        while (!jobs.count) {
            pthread_cond_wait(&jobs_cond, &jobs_lock);
        }
        void (^job)(void) = jobs.firstObject;
        [jobs removeObjectAtIndex:0];
        pthread_mutex_unlock(&jobs_lock);
        @autoreleasepool {
            job();
        }
    }
}

static void post(void (^job)(void)) {
    pthread_mutex_lock(&jobs_lock);
    [jobs addObject:[job copy]];
    pthread_cond_signal(&jobs_cond);
    pthread_mutex_unlock(&jobs_lock);
}

static void setup(void) {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        jobs = [NSMutableArray array];
        to_main = dispatch_semaphore_create(0);
        to_js = dispatch_semaphore_create(0);
        js_done = dispatch_semaphore_create(0);
        pthread_attr_t attr;
        pthread_attr_init(&attr);
        pthread_attr_setstacksize(&attr, JS_THREAD_STACK);
        pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED);
        if (pthread_create(&js_thread, &attr, js_main, NULL) != 0) {
            host->log("scripts: no thread of their own: no scripts");
        }
        pthread_attr_destroy(&attr);
    });
}

static void wait_on(dispatch_semaphore_t s) {
    (void)dispatch_semaphore_wait(s, DISPATCH_TIME_FOREVER);
}

/* one of the game's other threads (or the loader's): run there, this thread waiting */
static void wait_for(void (^run)(void)) {
    dispatch_semaphore_t done = dispatch_semaphore_create(0);
    post(^{
        run();
        dispatch_semaphore_signal(done);
    });
    wait_on(done);
}

/* the game's main thread: run there, making its game calls meanwhile (calls: it may make them) */
static void serve(void (^run)(void), int calls) {
    __block int finished = 0;
    post(^{
        game_calls = calls;
        run();
        game_calls = 0;
        finished = 1;
        dispatch_semaphore_signal(to_main);
    });
    for (;;) {
        wait_on(to_main);
        if (finished) {
            return;
        }
        void (^call)(void) = main_call;
        main_call = nil;
        atomic_store(&in_game_call, 1);
        call();
        atomic_store(&in_game_call, 0);
        dispatch_semaphore_signal(to_js);
    }
}

void scripts_run(void (^run)(void), int calls) {
    setup();
    const int game_main_thread = atomic_load(&game_main) == (uintptr_t)pthread_self();
    if (pthread_equal(pthread_self(), js_thread)) {
        run();
    } else if (game_main_thread && atomic_load(&in_game_call)) { /* a patch inside a game call the JavaScript made */
        js_call = run;
        dispatch_semaphore_signal(to_js);
        wait_on(js_done);
    } else if (game_main_thread) {
        serve(run, calls);
    } else {
        wait_for(run);
    }
}

void scripts_game_call(void (^call)(void)) {
    main_call = call;
    dispatch_semaphore_signal(to_main);
    for (;;) {
        wait_on(to_js);
        void (^nested)(void) = js_call;
        if (!nested) {
            return; /* made */
        }
        js_call = nil;
        const int calls = game_calls;
        game_calls = 0; /* a patch: the game's main thread is busy with this call */
        nested();
        game_calls = calls;
        dispatch_semaphore_signal(js_done);
    }
}
