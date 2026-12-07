# totk-homebrew: one library, built against the upstream checkout the app's runtime comes from (its headers only).
UPSTREAM ?= $(HOME)/Developer/MacNativeGames-upstream
COMMIT := $(shell git -C "$(UPSTREAM)" rev-parse --short=7 HEAD 2>/dev/null)
OUT := build/libtotk-homebrew.dylib
SRC := src/core.m src/game_mods.c src/freecam.c src/freecam_input.m src/prompts.m src/triggers.m
CFLAGS := -arch arm64 -O2 -g -Wall -Wextra -Werror -Wno-unused-function -fobjc-arc -mmacosx-version-min=14.0 \
          -I"$(UPSTREAM)/games/totk/runtime" -I"$(UPSTREAM)/shared/runtime" -DHB_UPSTREAM_COMMIT='"$(COMMIT)"'
FRAMEWORKS := -framework Foundation -framework AppKit -framework GameController -framework CoreText -framework CoreGraphics

$(OUT): $(SRC) src/hb.h src/a64.h Makefile
	@test -n "$(COMMIT)" || { echo "no upstream checkout at $(UPSTREAM) (UPSTREAM=...)"; exit 1; }
	@mkdir -p build
	xcrun clang $(CFLAGS) -dynamiclib -install_name @rpath/libtotk-homebrew.dylib $(SRC) $(FRAMEWORKS) -o $@
	codesign -s - -f $@ 2>/dev/null

clean:
	rm -rf build
.PHONY: clean
