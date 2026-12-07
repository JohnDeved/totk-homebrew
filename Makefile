# totk-homebrew: the loader (injected at start) and one library per mod file (each reloaded on its own while the game runs).
CFLAGS := -arch arm64 -O2 -Wall -Wextra -Werror -mmacosx-version-min=14.0
OUT ?= build
LIBS := $(patsubst src/mods/%.c,$(OUT)/mods/%.dylib,$(wildcard src/mods/*.c))
all: $(OUT)/libtotk-homebrew.dylib $(LIBS)
$(OUT)/libtotk-homebrew.dylib: src/loader.m src/ui.m src/dev.m src/hook.c src/hb.h src/loader.h Makefile
	@mkdir -p $(OUT)
	xcrun clang $(CFLAGS) -g -fobjc-arc -dynamiclib -install_name @rpath/libtotk-homebrew.dylib src/loader.m src/ui.m src/dev.m src/hook.c \
	  -framework Foundation -framework AppKit -framework GameController -o $@ && codesign -s - -f $@ 2>/dev/null
# a library: its file and the shared code; no -g, so the same source gives the same build (the loader skips an unchanged one)
$(OUT)/mods/%.dylib: src/mods/%.c $(wildcard src/mods/lib/*) src/hb.h Makefile
	@mkdir -p $(OUT)/mods
	xcrun clang $(CFLAGS) -fvisibility=hidden -dynamiclib -Wl,-dead_strip -install_name @rpath/$*.dylib $< $(wildcard src/mods/lib/*.c) -o $@ && codesign -s - -f $@ 2>/dev/null
# the running game: the libraries built, then swapped in as one batch (an unchanged one skipped; FORCE=1: all)
reload: $(LIBS)
	@tools/hb reload$(if $(FORCE),!) $(abspath $(LIBS))
# main's code as an object (once), for tools/hb dis --static: offsets are main's
APP ?= /Applications/Tears of the Kingdom.app
$(OUT)/main.o:
	@mkdir -p $(OUT)
	printf '.section __TEXT,__text,regular,pure_instructions\n.incbin "%s"\n' "$(APP)/Contents/Resources/totk/rewritten/v143/main.patched.bin" > $(OUT)/main.s
	xcrun clang -c -target arm64-apple-macos14 $(OUT)/main.s -o $@
.PHONY: all reload
