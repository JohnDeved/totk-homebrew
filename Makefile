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
LIBS := $(patsubst src/mods/%.c,$(OUT)/mods/%.dylib,$(wildcard src/mods/*.c))
all: $(OUT)/libtotk-homebrew.dylib $(LIBS)
$(OUT)/libtotk-homebrew.dylib: src/loader.m src/ui.m src/dev.m src/hook.c src/hook.h src/hb.h src/loader.h Makefile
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

# the hook engine's tests: the relocator under the address and undefined-behaviour sanitizers, a swap while its site
# runs under the thread sanitizer
TESTS := $(patsubst tests/%.c,$(OUT)/tests/%,$(wildcard tests/*.c))
SAN_hook_test := -fsanitize=address,undefined -fno-sanitize-recover=all
SAN_race_test := -fsanitize=thread
test: $(TESTS)
	@for t in $(TESTS); do echo "== $$t"; $$t || exit 1; done
$(OUT)/tests/%: tests/%.c src/hook.c src/hook.h src/hb.h Makefile
	@mkdir -p $(OUT)/tests
	xcrun clang $(CFLAGS) -g $(SAN_$*) $< src/hook.c -o $@

# ---- development: make format, make lint (the tools: brew install llvm shellcheck shfmt; make dev-tools) ----
LLVM := $(shell brew --prefix llvm 2>/dev/null)/bin
VENV := .venv/bin
SDK := $(shell xcrun --show-sdk-path)
STYLED := $(wildcard src/*.[chm] src/mods/*.c src/mods/lib/*.[ch] tests/*.c)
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
	$(VENV)/ruff format -q tools/hb.py && $(VENV)/ruff check -q --fix tools/hb.py
	shfmt -w -i 2 -ci -bn -sr tools/hb
lint: lint-format lint-c lint-py lint-sh lint-size deadcode
lint-format:
	$(LLVM)/clang-format --dry-run --Werror $(STYLED)
	$(VENV)/ruff format --check -q tools/hb.py
	shfmt -d -i 2 -ci -bn -sr tools/hb
lint-c: $(OUT)/compile_commands.json
	$(LLVM)/clang-tidy -p $(OUT) --quiet $(CODE)
lint-py:
	$(VENV)/ruff check -q tools/hb.py
	$(VENV)/mypy $(MYPY) tools/hb.py
	$(VENV)/vulture --min-confidence 60 --ignore-names find_clock tools/hb.py
lint-sh:
	shellcheck tools/hb
# complexity <= 15, <= 80 lines, <= 7 parameters (a "#lizard forgives" with the reason exempts one); no duplicate blocks
lint-size:
	$(VENV)/lizard -C 15 -L 80 -a 7 -w -l cpp -l objectivec -l python src tests tools/hb.py
	@! $(VENV)/lizard -Eduplicate -l cpp -l objectivec -l python src tests tools/hb.py | grep -A12 '^Duplicate block'
# a global symbol defined in one object and referenced by none (the libraries' API and Objective-C metadata aside)
deadcode:
	@mkdir -p $(OUT)/obj
	@for f in $(filter src/%,$(CODE)); do xcrun clang $(CFLAGS) $$(test "$${f##*.}" = m && echo -fobjc-arc) -c $$f \
	  -o $(OUT)/obj/$$(echo $$f | tr / _).o || exit 1; done
	@nm -g -j --defined-only $(OUT)/obj/*.o | sort -u > $(OUT)/obj/defined
	@nm -u -j $(OUT)/obj/*.o | sort -u > $(OUT)/obj/used
	@comm -23 $(OUT)/obj/defined $(OUT)/obj/used | grep -vE '^_(hb_abi|hb_module|hb_stop)$$|^_+OBJC_|^___(copy|destroy)_helper_block|^___block_descriptor|^ltmp' > $(OUT)/obj/unused || true
	@if [ -s $(OUT)/obj/unused ]; then echo "defined, used nowhere:"; cat $(OUT)/obj/unused; exit 1; fi
# clang-tidy's flags: the build's own
$(OUT)/compile_commands.json: Makefile
	@mkdir -p $(OUT)
	@{ printf '['; sep=''; for f in $(CODE); do case $$f in *.m) x=-fobjc-arc;; *) x=;; esac; \
	  printf '%s\n{"directory": "%s", "file": "%s", "command": "clang %s %s -isysroot %s -c %s"}' \
	    "$$sep" "$(CURDIR)" "$$f" "$(CFLAGS)" "$$x" "$(SDK)" "$$f"; sep=','; done; printf '\n]\n'; } > $@
.PHONY: all reload test dev-tools format lint lint-format lint-c lint-py lint-sh lint-size deadcode
