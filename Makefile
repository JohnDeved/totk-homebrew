# totk-homebrew: the loader (injected at start) and one library per mod file (each reloaded on its own while the game runs).
# Warnings, all errors: -Wall -Wextra and each further one that finds bugs in C and Objective-C (not -Weverything: its
# padding, C89 and C++ compatibility warnings are noise here, and every new clang would add more).
WARN := -Wall -Wextra -Werror \
  -Wshadow-all -Wmissing-prototypes -Wstrict-prototypes -Wmissing-variable-declarations -Wmissing-noreturn \
  -Wconversion -Wenum-float-conversion -Wdouble-promotion -Wcast-qual -Wpointer-arith -Wvla \
  -Wformat=2 -Wcstring-format-directive -Wundef -Wunused-macros -Wreserved-identifier \
  -Wimplicit-fallthrough -Wcomma -Wunreachable-code-aggressive -Wconditional-uninitialized -Wloop-analysis \
  -Wshift-sign-overflow -Wassign-enum -Wnewline-eof -Wextra-semi-stmt -Wgnu-conditional-omitted-operand \
  -Wundeclared-selector -Wstrict-selector-match -Wimplicit-atomic-properties -Wobjc-messaging-id \
  -Wnullable-to-nonnull-conversion
CFLAGS := -arch arm64 -O2 $(WARN) -mmacosx-version-min=14.0
OUT ?= build
LIBS := $(patsubst src/mods/%.c,$(OUT)/mods/%.dylib,$(wildcard src/mods/*.c)) $(OUT)/mods/sdk.dylib $(OUT)/mods/scripts.dylib
all: $(OUT)/libtotk-homebrew.dylib $(LIBS) $(OUT)/hb-re
$(OUT)/libtotk-homebrew.dylib: src/loader.m src/ui.m src/dev.m src/hook.c src/scan.c src/watchpoint.c src/profile.c src/mods/lib/layout.c src/hook.h src/scan.h src/watchpoint.h src/profile.h src/mods/lib/layout.h src/hb.h src/loader.h Makefile
	@mkdir -p $(OUT)
	xcrun clang $(CFLAGS) -g -fobjc-arc -dynamiclib -install_name @rpath/libtotk-homebrew.dylib src/loader.m src/ui.m src/dev.m src/hook.c src/scan.c src/watchpoint.c src/profile.c src/mods/lib/layout.c \
	  -framework Foundation -framework AppKit -framework GameController -o $@ && codesign -s - -f $@ 2>/dev/null
# a library: its file and the shared code; no -g, so the same source gives the same build (the loader skips an unchanged one)
$(OUT)/mods/bow_fuse.dylib: MOD_LDFLAGS := -framework CoreFoundation -framework CoreGraphics -framework ImageIO  # its captured icons
$(OUT)/mods/%.dylib: src/mods/%.c $(wildcard src/mods/lib/*) src/sdk/game.h src/sdk/game_enums.h src/hb.h Makefile
	@mkdir -p $(OUT)/mods
	xcrun clang $(CFLAGS) -DHB_LIB='"$*"' -fvisibility=hidden -dynamiclib -Wl,-dead_strip -install_name @rpath/$*.dylib $< $(wildcard src/mods/lib/*.c) $(MOD_LDFLAGS) -o $@ && codesign -s - -f $@ 2>/dev/null
# the SDK: the game's natives and script nodes for the other libraries (the surface "sdk"; src/sdk/sdk.h)
$(OUT)/mods/sdk.dylib: $(wildcard src/sdk/*) $(wildcard src/mods/lib/*) src/hb.h Makefile
	@mkdir -p $(OUT)/mods
	xcrun clang $(CFLAGS) -DHB_LIB='"sdk"' -fvisibility=hidden -dynamiclib -Wl,-dead_strip -install_name @rpath/sdk.dylib $(wildcard src/sdk/*.c) $(wildcard src/mods/lib/*.c) -o $@ && codesign -s - -f $@ 2>/dev/null
# JavaScript mods (<data>/homebrew/scripts/*.js) through JavaScriptCore, on the SDK
$(OUT)/mods/scripts.dylib: $(wildcard src/scripts/*) $(wildcard src/sdk/*.h) src/sdk/natives.def $(wildcard src/mods/lib/*) src/hb.h Makefile
	@mkdir -p $(OUT)/mods
	xcrun clang $(CFLAGS) -DHB_LIB='"scripts"' -fobjc-arc -fvisibility=hidden -dynamiclib -Wl,-dead_strip -install_name @rpath/scripts.dylib $(wildcard src/scripts/*.m) $(wildcard src/mods/lib/*.c) -framework Foundation -framework JavaScriptCore -o $@ && codesign -s - -f $@ 2>/dev/null
# the SDK's reference: build/docs/natives.md, build/docs/nodes.md (from the installed nodes.txt), build/docs/enums.md
docs:
	python3 tools/docs.py
	python3.14 tools/enums.py docs -o $(OUT)/docs/enums.md
# src/sdk/game_enums.h again from tools/enums.txt and the game (its enum lists, its game data list)
enums:
	python3.14 tools/enums.py header
# the running game: the libraries built, then swapped in as one batch (an unchanged one skipped; FORCE=1: all)
reload: $(LIBS)
	@tools/hb reload$(if $(FORCE),!) $(abspath $(LIBS))
# ---- the game's main without the game (tools/hb's static commands; offsets are main's) ----
APP ?= /Applications/Tears of the Kingdom.app
MAIN := $(APP)/Contents/Resources/totk/rewritten/v143/main.patched.bin
# main's code as an object (once), for tools/hb dis --static
$(OUT)/main.o:
	@mkdir -p $(OUT)
	printf '.section __TEXT,__text,regular,pure_instructions\n.incbin "%s"\n' "$(MAIN)" > $(OUT)/main.s
	xcrun clang -c -target arm64-apple-macos14 $(OUT)/main.s -o $@
# hb-re: strings, xref --static, callers, func, scan --static
$(OUT)/hb-re: src/re.c src/scan.c src/scan.h Makefile
	@mkdir -p $(OUT)
	xcrun clang $(CFLAGS) src/re.c src/scan.c -o $@
# main in Ghidra for tools/hb decomp (Ghidra 12: analyzeHeadless and the ghidra CLI on the PATH): imported raw at 0, cut
# into its segments, a function at every bl target, the imports and tools/names.txt named. make ghidra: that alone (a
# few minutes); make ghidra-analyze: Ghidra's own analysis too (hours) in a second project that replaces the first
# when done (hb decomp uses the first meanwhile)
GHIDRA := $(OUT)/ghidra
GHIDRA_IMPORT = GHIDRA_HEADLESS_MAXMEM=10G analyzeHeadless $(abspath $(1)) totk -import "$(MAIN)" \
  -processor AARCH64:LE:64:v8A -cspec default -loader BinaryLoader -loader-baseAddr 0 -scriptPath $(CURDIR)/tools/ghidra
$(GHIDRA)/totk.gpr:
	@mkdir -p $(GHIDRA)
	$(call GHIDRA_IMPORT,$(GHIDRA)) -noanalysis -postScript TotkSetup.java $(CURDIR)/tools/names.txt \
	  > $(GHIDRA)/setup.log 2>&1
ghidra: $(GHIDRA)/totk.gpr
ghidra-analyze:
	rm -rf $(GHIDRA)-full && mkdir -p $(GHIDRA)-full
	$(call GHIDRA_IMPORT,$(GHIDRA)-full) -preScript TotkSetup.java $(CURDIR)/tools/names.txt -max-cpu 6 \
	  > $(GHIDRA)-full/analyze.log 2>&1
	-ghidra stop --projects-dir $(abspath $(GHIDRA)) --project totk > /dev/null 2>&1
	rm -rf $(GHIDRA) && mv $(GHIDRA)-full $(GHIDRA)

# the tests: the hook relocator under the address and undefined-behaviour sanitizers, a hook swapped while its site
# runs under the thread sanitizer, the hardware watchpoints (no sanitizer: they take the breakpoint exceptions)
TESTS := $(patsubst tests/%.c,$(OUT)/tests/%,$(wildcard tests/*.c))
SAN_hook_test := -fsanitize=address,undefined -fno-sanitize-recover=all
SAN_race_test := -fsanitize=thread
SAN_sdk_test := -fsanitize=address,undefined -fno-sanitize-recover=all
SAN_hb_test := -fsanitize=thread
SRC_hook_test := src/hook.c
SRC_race_test := src/hook.c
SRC_watch_test := src/watchpoint.c
SRC_sdk_test := src/sdk/nodes.c src/sdk/store.c src/sdk/enums.c
test: $(TESTS)
	@for t in $(TESTS); do echo "== $$t"; $$t || exit 1; done
$(OUT)/tests/%: tests/%.c src/hook.c src/hook.h src/hb.h src/watchpoint.c src/watchpoint.h $(wildcard src/sdk/*) Makefile
	@mkdir -p $(OUT)/tests
	xcrun clang $(CFLAGS) -g $(SAN_$*) $< $(SRC_$*) -o $@

# ---- development: make format, make lint (the tools: brew install llvm shellcheck shfmt; make dev-tools) ----
LLVM := $(shell brew --prefix llvm 2>/dev/null)/bin
VENV := .venv/bin
SDK := $(shell xcrun --show-sdk-path)
PY := tools/hb.py tools/romfs.py tools/nodes.py tools/gdnames.py tools/enums.py tools/docs.py
STYLED := $(wildcard src/*.[chm] src/mods/*.c src/mods/lib/*.[ch] src/sdk/*.[ch] src/scripts/*.[chm] tests/*.c tests/mods/*.c)
CODE := $(filter %.c %.m,$(STYLED))
# mypy: --strict, unreachable code, and the optional error codes
MYPY := --strict --python-version 3.9 --warn-unreachable $(addprefix --enable-error-code=,ignore-without-code \
  redundant-expr redundant-self truthy-bool truthy-iterable possibly-undefined explicit-override mutable-override \
  narrowed-type-not-subtype exhaustive-match unused-awaitable deprecated)
dev-tools:
	python3.14 -m venv .venv && $(VENV)/pip install -q -r tools/requirements-dev.txt
	@test -x $(LLVM)/clang-tidy && command -v shellcheck shfmt >/dev/null || echo "also: brew install llvm shellcheck shfmt"
format:
	$(LLVM)/clang-format -i $(STYLED)
	$(VENV)/ruff format -q $(PY) && $(VENV)/ruff check -q --fix $(PY)
	shfmt -w -i 2 -ci -bn -sr tools/hb
lint: lint-format lint-c lint-py lint-sh lint-size deadcode
lint-format:
	$(LLVM)/clang-format --dry-run --Werror $(STYLED)
	$(VENV)/ruff format --check -q $(PY)
	shfmt -d -i 2 -ci -bn -sr tools/hb
lint-c: $(OUT)/compile_commands.json
	$(LLVM)/clang-tidy -p $(OUT) --quiet $(CODE)
lint-py:
	$(VENV)/ruff check -q $(PY)
	$(VENV)/mypy $(MYPY) tools/hb.py tools/docs.py
	$(VENV)/mypy $(subst 3.9,3.14,$(MYPY)) tools/romfs.py tools/nodes.py tools/gdnames.py tools/enums.py
	$(VENV)/vulture --min-confidence 60 --ignore-names find_clock $(PY)
lint-sh:
	shellcheck tools/hb
# complexity <= 15, <= 80 lines, <= 7 parameters (a "#lizard forgives" with the reason exempts one); no duplicate blocks
lint-size:
	$(VENV)/lizard -C 15 -L 80 -a 7 -w -l cpp -l objectivec -l python src tests $(PY)
	@! $(VENV)/lizard -Eduplicate -l cpp -l objectivec -l python src tests $(PY) | grep -A12 '^Duplicate block'
# a global symbol defined in one object and referenced by none (the libraries' API and Objective-C metadata aside)
deadcode:
	@mkdir -p $(OUT)/obj
	@for f in $(filter src/%,$(CODE)); do xcrun clang $(CFLAGS) $$(test "$${f##*.}" = m && echo -fobjc-arc) -c $$f \
	  -o $(OUT)/obj/$$(echo $$f | tr / _).o || exit 1; done
	@nm -g -j --defined-only $(OUT)/obj/*.o | sort -u > $(OUT)/obj/defined
	@nm -u -j $(OUT)/obj/*.o | sort -u > $(OUT)/obj/used
	@comm -23 $(OUT)/obj/defined $(OUT)/obj/used | grep -vE '^_(hb_abi|hb_module|hb_stop|main)$$|^_+OBJC_|^___(copy|destroy)_helper_block|^___block_descriptor|^ltmp' > $(OUT)/obj/unused || true
	@if [ -s $(OUT)/obj/unused ]; then echo "defined, used nowhere:"; cat $(OUT)/obj/unused; exit 1; fi
# clang-tidy's flags: the build's own
$(OUT)/compile_commands.json: Makefile
	@mkdir -p $(OUT)
	@{ printf '['; sep=''; for f in $(CODE); do case $$f in *.m) x=-fobjc-arc;; *) x=;; esac; \
	  printf '%s\n{"directory": "%s", "file": "%s", "command": "clang %s %s -isysroot %s -c %s"}' \
	    "$$sep" "$(CURDIR)" "$$f" "$(CFLAGS)" "$$x" "$(SDK)" "$$f"; sep=','; done; printf '\n]\n'; } > $@
.PHONY: all reload docs enums test ghidra ghidra-analyze dev-tools format lint lint-format lint-c lint-py lint-sh lint-size deadcode
