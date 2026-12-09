/* The scripts' own thread: every line of JavaScript runs on it (a thread of its own that runs nothing else: not a
   GCD queue, whose pooled threads go on to run other work), never on one of the game's threads.
   JavaScriptCore keeps each thread that ran JavaScript, and its collector scans that thread's stack from where the
   thread is now to its start; upstream runs the game's threads (its main thread too) on stacks of their own at times,
   and such a scan stops the game. So a thread with JavaScript to run (a handler on the game's main thread, a patch on
   whatever thread hit it) hands it to this thread and, while it waits, makes the game calls that JavaScript asks for
   (natives, nodes: the game's code on the game's own thread). Each wait has a box: the JavaScript running now sends
   its game calls to the box of the thread it runs for; a patch that thread hits inside such a call is handed over
   through the same box and runs here while the JavaScript that asked waits, its own calls going to a box of its own.
   game_calls: what the JavaScript running may call there (GAME_CALLS_MAIN: everything, a handler on the game's main
   thread; GAME_CALLS_GAME: natives marked "(the game's threads)", a patch on the game's thread that hit it). */
#include "scripts/scripts_int.h"

enum {
    JS_THREAD_STACK = 8 << 20,
};

typedef struct Box {
    dispatch_semaphore_t to_server; /* a call to make, or the JavaScript finished */
    dispatch_semaphore_t to_js;     /* the call made, or a patch it hit to run */
    void (^call)(void);             /* the game call to make */
    void (^nested)(void);           /* JavaScript the call hit (a patch) */
    int finished;
    _Atomic int in_call; /* the server is making a call now */
} Box;

static pthread_t js_thread;
static pthread_mutex_t jobs_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t jobs_cond = PTHREAD_COND_INITIALIZER;
static NSMutableArray *jobs;        /* blocks for the thread, in order */
static _Atomic uintptr_t game_main; /* the game's main thread (frame), as pthread_self */
static Box *current;                /* the box of the JavaScript running now (this thread's) */
static __thread Box *serving;       /* the box this thread serves (a waiting thread's) */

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
        pthread_attr_t attr;
        pthread_attr_init(&attr);
        pthread_attr_setstacksize(&attr, JS_THREAD_STACK);
        pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED);
        if (pthread_create(&js_thread, &attr, js_main, NULL) != 0) {
            ZN_LOG("no thread of their own: no scripts");
        }
        pthread_attr_destroy(&attr);
    });
}

static void wait_on(dispatch_semaphore_t s) {
    (void)dispatch_semaphore_wait(s, DISPATCH_TIME_FOREVER);
}

/* run handed to the scripts' thread (outer: through the box whose call this thread hit it in, else the queue), this
   thread serving the game calls it makes till it is done */
static void serve(void (^run)(void), int calls, Box *outer) {
    Box box = {dispatch_semaphore_create(0), dispatch_semaphore_create(0), nil, nil, 0, 0};
    Box *b = &box;
    Box *was_serving = serving;
    void (^job)(void) = ^{
        Box *was = current;
        const int was_calls = game_calls;
        current = b;
        game_calls = calls;
        run();
        game_calls = was_calls;
        current = was;
        b->finished = 1;
        dispatch_semaphore_signal(b->to_server);
    };
    serving = b;
    if (outer) {
        outer->nested = job;
        dispatch_semaphore_signal(outer->to_js);
    } else {
        post(job);
    }
    for (;;) {
        wait_on(b->to_server);
        if (b->finished) {
            break;
        }
        void (^call)(void) = b->call;
        b->call = nil;
        atomic_store(&b->in_call, 1);
        call();
        atomic_store(&b->in_call, 0);
        dispatch_semaphore_signal(b->to_js);
    }
    serving = was_serving;
}

void scripts_run(void (^run)(void), int calls) {
    setup();
    if (pthread_equal(pthread_self(), js_thread)) {
        run();
        return;
    }
    Box *mine = serving; /* a patch this thread hit inside a game call it makes for the JavaScript: handed over there */
    serve(run, calls, mine && atomic_load(&mine->in_call) ? mine : NULL);
}

void scripts_game_call(void (^call)(void)) {
    Box *b = current;
    if (!b) {
        call(); /* no thread waits for this JavaScript (cannot be: all of it runs for one) */
        return;
    }
    b->call = call;
    dispatch_semaphore_signal(b->to_server);
    for (;;) {
        wait_on(b->to_js);
        void (^nested)(void) = b->nested;
        if (!nested) {
            return; /* made */
        }
        b->nested = nil;
        nested(); /* a box of its own: its calls go there */
    }
}
