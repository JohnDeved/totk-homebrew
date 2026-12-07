# totk-homebrew: the loader (injected at start) and the mods module (reloaded while the game runs); about a second each.
CFLAGS := -arch arm64 -O2 -g -Wall -Wextra -Werror -mmacosx-version-min=14.0
OUT ?= build
all: $(OUT)/libtotk-homebrew.dylib $(OUT)/libtotk-homebrew-mods.dylib
$(OUT)/libtotk-homebrew.dylib: src/loader.m src/hook.c src/hb.h Makefile
	@mkdir -p $(OUT)
	xcrun clang $(CFLAGS) -fobjc-arc -dynamiclib -install_name @rpath/libtotk-homebrew.dylib src/loader.m src/hook.c \
	  -framework Foundation -framework AppKit -framework GameController -o $@ && codesign -s - -f $@ 2>/dev/null
$(OUT)/libtotk-homebrew-mods.dylib: $(wildcard src/mods/*.c src/mods/*.h) src/hb.h Makefile
	@mkdir -p $(OUT)
	xcrun clang $(CFLAGS) -fvisibility=hidden -dynamiclib -install_name @rpath/libtotk-homebrew-mods.dylib $(wildcard src/mods/*.c) -o $@ && codesign -s - -f $@ 2>/dev/null
.PHONY: all
