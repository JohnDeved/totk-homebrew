# totk-homebrew: the loader (injected at start) and one library per mod file (each reloaded on its own while the game runs).
CFLAGS := -arch arm64 -O2 -Wall -Wextra -Werror -mmacosx-version-min=14.0
OUT ?= build
LIBS := $(patsubst src/mods/%.c,$(OUT)/mods/%.dylib,$(wildcard src/mods/*.c))
all: $(OUT)/libtotk-homebrew.dylib $(LIBS)
$(OUT)/libtotk-homebrew.dylib: src/loader.m src/ui.m src/hook.c src/hb.h src/loader.h Makefile
	@mkdir -p $(OUT)
	xcrun clang $(CFLAGS) -g -fobjc-arc -dynamiclib -install_name @rpath/libtotk-homebrew.dylib src/loader.m src/ui.m src/hook.c \
	  -framework Foundation -framework AppKit -framework GameController -o $@ && codesign -s - -f $@ 2>/dev/null
# a library: its file and the shared code; no -g, so the same source gives the same build (the loader skips an unchanged one)
$(OUT)/mods/%.dylib: src/mods/%.c $(wildcard src/mods/lib/*) src/hb.h Makefile
	@mkdir -p $(OUT)/mods
	xcrun clang $(CFLAGS) -fvisibility=hidden -dynamiclib -Wl,-dead_strip -install_name @rpath/$*.dylib $< $(wildcard src/mods/lib/*.c) -o $@ && codesign -s - -f $@ 2>/dev/null
.PHONY: all
