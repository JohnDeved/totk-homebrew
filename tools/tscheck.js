#!/usr/bin/env node
// make lint-ts: the TypeScript compiler's checks (tsc --noEmit) over each folder's tsconfig.json, with the TypeScript
// an editor already has (VS Code's lib/typescript.js, or TYPESCRIPT_JS): no npm install.
//   node tools/tscheck.js <typescript.js> <folder>...
"use strict";
const path = require("path");

const [tsPath, ...folders] = process.argv.slice(2);
const ts = require(tsPath);
const host = { getCanonicalFileName: (f) => f, getCurrentDirectory: ts.sys.getCurrentDirectory, getNewLine: () => "\n" };
let errors = 0;
for (const folder of folders) {
  const config = ts.getParsedCommandLineOfConfigFile(path.join(folder, "tsconfig.json"), {}, {
    ...ts.sys,
    onUnRecoverableConfigFileDiagnostic: (d) => {
      console.error(ts.formatDiagnostic(d, host));
      process.exit(2);
    },
  });
  const program = ts.createProgram(config.fileNames, config.options);
  const diagnostics = [...config.errors, ...ts.getPreEmitDiagnostics(program)];
  if (diagnostics.length) {
    console.error(ts.formatDiagnostics(diagnostics, host));
  }
  errors += diagnostics.length;
  console.log(`${folder}: ${config.fileNames.length} files, ${diagnostics.length} errors (TypeScript ${ts.version})`);
}
process.exit(errors ? 1 : 0);
