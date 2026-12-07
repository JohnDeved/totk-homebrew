# totk-homebrew: one library. It needs nothing of upstream's source to build: third_party/macnativegames has fixed copies
# of the three header-only layout files it reads controls.txt with.
OUT := build/libtotk-homebrew.dylib
SRC := src/core.m src/game_mods.c src/freecam.c src/freecam_input.m src/layout.c src/prompts.m src/triggers.m
CFLAGS := -arch arm64 -O2 -g -Wall -Wextra -Werror -Wno-unused-function -fobjc-arc -mmacosx-version-min=14.0 \
          -Ithird_party/macnativegames
FRAMEWORKS := -framework Foundation -framework AppKit -framework GameController -framework CoreText -framework CoreGraphics

$(OUT): $(SRC) src/hb.h src/a64.h src/layout.h $(wildcard third_party/macnativegames/*.h) Makefile
	@mkdir -p $(dir $(OUT))
	xcrun clang $(CFLAGS) -dynamiclib -install_name @rpath/libtotk-homebrew.dylib $(SRC) $(FRAMEWORKS) -o $@
	codesign -s - -f $@ 2>/dev/null

clean:
	rm -rf build
.PHONY: clean
