#!/bin/bash
# third_party/sucrase/sucrase.min.js again: Sucrase (MIT), the TypeScript transpiler scripts.dylib embeds, bundled for
# JavaScriptCore (no Node APIs) by esbuild, from npm in a temp folder. For whoever updates it: users never need Node.
#   tools/vendor-sucrase.sh [version]   (default: third_party/sucrase/VERSION)
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
dest=$root/third_party/sucrase
version=${1:-$(cat "$dest/VERSION")}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
(
  cd "$work"
  npm init -y > /dev/null
  npm install --silent --no-audit --no-fund --ignore-scripts "sucrase@$version" esbuild@0.25.12
  echo 'export {transform} from "sucrase";' > entry.js
  ./node_modules/.bin/esbuild entry.js --bundle --minify --format=iife --global-name=Sucrase --platform=neutral \
    --main-fields=main,module --target=es2020 --log-level=warning --metafile=meta.json --outfile=sucrase.js
)
{
  printf '/* Sucrase %s (https://github.com/alangpierce/sucrase) and the packages it uses, bundled by\n' "$version"
  printf '   tools/vendor-sucrase.sh; their licenses: LICENSE beside this file. Not edited by hand. */\n'
  cat "$work/sucrase.js"
} > "$dest/sucrase.min.js"
# every bundled package's license (Sucrase's MIT, ts-interface-checker's Apache-2.0, ...)
python3 - "$work" > "$dest/LICENSE" << 'PY'
import json, re, sys
from pathlib import Path
work = Path(sys.argv[1])
inputs = json.loads((work / "meta.json").read_text())["inputs"]
for name in sorted({m.group(1) for k in inputs if (m := re.match(r"node_modules/((?:@[^/]+/)?[^/]+)/", k))}):
    pkg = work / "node_modules" / name
    meta = json.loads((pkg / "package.json").read_text())
    text = next((f.read_text() for f in sorted(pkg.glob("LICEN[CS]E*"))), meta.get("license", ""))
    print(f"==== {name} {meta['version']} ({meta.get('license')}) ====\n\n{text.strip()}\n")
PY
echo "$version" > "$dest/VERSION"
echo "sucrase $version: $(wc -c < "$dest/sucrase.min.js") bytes -> $dest/sucrase.min.js"
