# totk-homebrew: one library; it needs nothing of upstream's source to build (about a second).
OUT := build/libtotk-homebrew.dylib
$(OUT): src/hb.m src/mods.c src/host.m src/hb.h Makefile
	@mkdir -p $(dir $(OUT))
	xcrun clang -arch arm64 -O2 -g -Wall -Wextra -Werror -fobjc-arc -mmacosx-version-min=14.0 -dynamiclib -install_name @rpath/libtotk-homebrew.dylib \
	  src/hb.m src/mods.c src/host.m -framework Foundation -framework AppKit -framework GameController -o $@ && codesign -s - -f $@ 2>/dev/null
