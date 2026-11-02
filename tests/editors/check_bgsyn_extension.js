// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

// The Parse Tree view's helpers against what bulab really writes. Run by
// check_bgsyn_extension.py:  node check_bgsyn_extension.js <bulab> <repo> <scratch>

'use strict';

const childProcess = require('child_process');
const fs = require('fs');
const path = require('path');

const [bulab, repo, scratch] = process.argv.slice(2);
const lab = require(path.join(repo, 'editors', 'vscode', 'bucle-grammar-bgsyn',
  'extension', 'bulab.js'));

let failures = 0;
let checks = 0;

function check(name, ok, detail) {
  ++checks;
  if (ok) {
    console.log(`[OK]   ${name}`);
  } else {
    ++failures;
    console.log(`[FAIL] ${name}${detail ? `: ${detail}` : ''}`);
  }
}

function run(args, cwd) {
  const result = childProcess.spawnSync(bulab, args, {cwd, windowsHide: true});
  return {
    code: result.status,
    stdout: result.stdout.toString('utf8').replace(/\r\n/g, '\n'),
    stderr: result.stderr.toString('utf8')
  };
}

function unescape(text) {
  return text.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'").replace(/&amp;/g, '&');
}

// The editor's view of a file: no byte-order mark, lines split at CRLF or LF.
function editorText(bytes) {
  return bytes.toString('utf8').replace(/^﻿/, '');
}

function offsetIn(text, position) {
  const lines = text.split('\n');
  let offset = 0;
  for (let l = 0; l < position.line; ++l) {
    offset += lines[l].length + 1;
  }
  return offset + position.character;
}

// Every source token of a page, with the range its positions select.
function tokens(page, bytes) {
  const text = editorText(bytes);
  const span = /<span id="t(\d+)" data-line="(\d+)" data-col="(\d+)" data-end-line="(\d+)" data-end-col="(\d+)">([^<]*)<\/span>/g;
  const found = [];
  let match;
  while ((match = span.exec(page))) {
    const from = lab.editorPosition(bytes, +match[2], +match[3]);
    const to = lab.editorPosition(bytes, +match[4], +match[5]);
    found.push({
      index: +match[1],
      shown: unescape(match[6]),
      selected: text.slice(offsetIn(text, from), offsetIn(text, to))
    });
  }
  return found;
}

// The pairing comment.
const starters = path.join(repo, 'examples', 'bulab');
for (const starter of fs.readdirSync(starters)) {
  const directory = path.join(starters, starter);
  if (!fs.statSync(directory).isDirectory()) {
    continue;
  }
  for (const grammar of fs.readdirSync(directory).filter(f => f.endsWith('.bgsyn'))) {
    const named = lab.sampleFromGrammar(fs.readFileSync(path.join(directory, grammar), 'utf8'));
    check(`starter ${starter}/${grammar} names input.txt`, named === 'input.txt', named);
  }
}
check('a sample name keeps inner spaces',
  lab.sampleFromGrammar('<a> = $ ;\r\n  //bulab-sample:  my input.txt  \r\n') === 'my input.txt');
check('a grammar without the comment names nothing',
  lab.sampleFromGrammar('// sample: input.txt\n<a> = $ ;\n') === undefined);

// Diagnostics, from bulab's own refusals with absolute paths.
const cases = path.join(repo, 'tests', 'bulab', 'cases');
const grammarError = run(['parse', path.join(cases, 'grammar_error', 'grammar.bgsyn'),
  path.join(cases, 'grammar_error', 'input.txt')], cases);
let parsed = lab.parseDiagnostics(grammarError.stderr);
check('a grammar error is exit 3', grammarError.code === 3, String(grammarError.code));
check('a grammar error is located at its file, line and column',
  parsed.located.length === 1 &&
  parsed.located[0].file === path.join(cases, 'grammar_error', 'grammar.bgsyn') &&
  parsed.located[0].line === 11 && parsed.located[0].column === 23 &&
  parsed.located[0].message === "Undefined symbol 'value'",
  JSON.stringify(parsed.located));

const sourceError = run(['parse', path.join(cases, 'calc_tree_text', 'grammar.bgsyn'),
  path.join(cases, 'source_syntax_error', 'input.txt'), '--tree', 'html'], cases);
parsed = lab.parseDiagnostics(sourceError.stderr);
check('a source error is exit 4', sourceError.code === 4, String(sourceError.code));
check('a source error keeps its indented notes',
  parsed.located.length === 1 && parsed.located[0].line === 9 &&
  parsed.located[0].column === 5 && /\ngot token: /.test(parsed.located[0].message),
  JSON.stringify(parsed.located));
check('an indented source line is not a note',
  JSON.stringify(lab.parseDiagnostics('g.bgsyn:3:5: error: Undefined symbol \'x\'\r\n' +
    '    ;\r\n----^\r\nbulab: the grammar \'g.bgsyn\' has errors\r\n').located) ===
  JSON.stringify([{file: 'g.bgsyn', line: 3, column: 5, severity: 'error',
    message: 'Undefined symbol \'x\''}]));

const unreadable = run(['parse', path.join(scratch, 'absent.bgsyn'), 'x.txt'], scratch);
parsed = lab.parseDiagnostics(unreadable.stderr);
check('an unreadable grammar has no location',
  parsed.located.length === 0 && parsed.general.length >= 1, JSON.stringify(parsed));

const syntaxOnly = path.join(cases, 'syntax_check_only');
const noTree = run(['parse', path.join(syntaxOnly, 'grammar.bgsyn'),
  path.join(syntaxOnly, 'input.txt'), '--tree', 'html'], syntaxOnly);
check('a grammar that builds no tree is recognised',
  noTree.code === 2 && lab.buildsNoTree(noTree.stderr), noTree.stderr);

// Positions: what a node click selects is the token the page shows.
const json = path.join(starters, '03_json', 'json.bgsyn');
fs.writeFileSync(path.join(scratch, 'crlf.txt'),
  '{\r\n  "jméno": "čšž",\t"n": [1, 22]\r\n}\r\n', 'utf8');
fs.writeFileSync(path.join(scratch, 'bom.txt'),
  Buffer.concat([Buffer.from([0xef, 0xbb, 0xbf]),
    Buffer.from('{"name": "čšž", "n": 12}\n', 'utf8')]));

for (const name of ['crlf.txt', 'bom.txt']) {
  const source = path.join(scratch, name);
  const bytes = fs.readFileSync(source);
  const result = run(['parse', json, source, '--tree', 'html'], scratch);
  check(`${name} parses`, result.code === 0, result.stderr);
  const found = tokens(result.stdout, bytes);
  const real = found.slice(0, -1);
  check(`${name}: every token states its positions`,
    found.length > 1 && found.every((t, i) => t.index === i), String(found.length));
  check(`${name}: the end-of-file token selects nothing`,
    found.length > 0 && found[found.length - 1].selected === '');
  const joined = real.map(t => t.selected).join('');
  check(`${name}: the tokens select the source without its white space`,
    joined === '{"jméno":"čšž","n":[1,22]}' || joined === '{"name":"čšž","n":12}', joined);
  if (name === 'crlf.txt') {
    const differ = real.filter(t => t.selected !== t.shown);
    check(`${name}: each selection is the text the page shows`, differ.length === 0,
      JSON.stringify(differ.slice(0, 3)));
  }
}

// The page made ready for a webview.
const pageResult = run(['parse', path.join(cases, 'calc_tree_text', 'grammar.bgsyn'),
  path.join(cases, 'calc_tree_text', 'input.txt'), '--tree', 'html'], cases);
const page = lab.preparePage(pageResult.stdout, 'NONCE');
check('the page is accepted', page !== undefined);
if (page) {
  const scripts = page.match(/<script[^>]*>/g) || [];
  check('a content-security policy opens the head',
    page.includes('<head>\n<meta http-equiv="Content-Security-Policy" content="default-src ' +
      "'none'; style-src 'unsafe-inline'; script-src 'nonce-NONCE'\">"));
  check('every script carries the nonce', scripts.length === 2 &&
    scripts.every(s => s === '<script nonce="NONCE">'), scripts.join(' '));
  check('the bridge closes the body',
    /acquireVsCodeApi[\s\S]*<\/script>\n<\/body>\n<\/html>\n$/.test(page));
}
const stale = lab.preparePage(pageResult.stdout, 'NONCE', 'The grammar has <errors>');
check('a stale tree says why, escaped', stale !== undefined &&
  stale.includes('<body>\n<p class="bulab-stale" role="alert">The grammar has &lt;errors&gt;</p>'));
check('a page of another shape is refused', lab.preparePage('<html></html>', 'N') === undefined);
check('a message page runs no script', !/<script/.test(lab.messagePage('t', ['<b>'])) &&
  lab.messagePage('t', ['<b>']).includes('<p>&lt;b&gt;</p>'));

console.log(failures ? `FAIL: ${failures} of ${checks} checks` : `OK: ${checks} checks`);
process.exit(failures ? 1 : 0);
