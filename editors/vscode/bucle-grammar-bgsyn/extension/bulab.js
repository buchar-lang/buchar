// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: MIT

// What the Parse Tree view does with bulab's output, free of the VS Code API so
// that tests/editors/check_bgsyn_extension.py can run it under plain Node.

'use strict';

// A grammar names its sample source in an ordinary comment, relative to the
// grammar's own directory:  // bulab-sample: input.txt
const SAMPLE_COMMENT = /^[ \t]*\/\/[ \t]*bulab-sample:[ \t]*(\S(?:.*\S)?)[ \t]*$/m;

function sampleFromGrammar(text) {
  const match = SAMPLE_COMMENT.exec(text);
  return match ? match[1] : undefined;
}

// bulab's diagnostics: `<file>:<line>:<col>: error: <message>`, then the source
// line and a caret line, then indented notes. Columns count bytes. A message
// with an empty file (a grammar that cannot be opened) has no place to go.
const HEADER = /^(.*?):(\d+):(\d+): (error|warning|note): (.*)$/;
const CARET = /^-*\^\s*$/;

function parseDiagnostics(stderr) {
  const located = [];
  const general = [];
  let current;
  const lines = stderr.split(/\r?\n/);
  for (let i = 0; i < lines.length; ++i) {
    const line = lines[i];
    const header = HEADER.exec(line);
    if (header) {
      // The source line and its caret repeat the position, not the message.
      if (i + 2 < lines.length && CARET.test(lines[i + 2])) {
        lines.splice(i + 1, 2);
      }
      current = {
        file: header[1],
        line: Number(header[2]),
        column: Number(header[3]),
        severity: header[4],
        message: header[5]
      };
      (current.file ? located : general).push(current);
      continue;
    }
    if (current && line.startsWith('  ')) {
      current.message += '\n' + line.trim();
    } else if (!current && line.trim()) {
      general.push({message: line.trim()});
    }
  }
  return {located, general};
}

// The exit-2 refusal a picture view gets from a grammar that builds no tree.
function buildsNoTree(stderr) {
  return /checks syntax only/.test(stderr);
}

// bulab's 1-based line and byte column in `bytes`, the file it parsed, as the
// 0-based line and UTF-16 character VS Code counts. The lexer drops a leading
// byte-order mark before counting columns, and the editor never shows one.
function editorPosition(bytes, line, column) {
  const bom = bytes.length >= 3 && bytes[0] === 0xef && bytes[1] === 0xbb &&
    bytes[2] === 0xbf;
  let start = bom ? 3 : 0;
  for (let l = 1; l < line; ++l) {
    const next = bytes.indexOf(0x0a, start);
    if (next < 0) {
      start = bytes.length;
      break;
    }
    start = next + 1;
  }
  const end = Math.min(bytes.length, start + Math.max(0, column - 1));
  return {line: line - 1, character: bytes.subarray(start, end).toString('utf8').length};
}

function escapeHtml(text) {
  return text.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

// Nothing loads from anywhere; only the scripts carrying the nonce run.
function policy(nonce) {
  const rules = ["default-src 'none'", "style-src 'unsafe-inline'"];
  if (nonce) {
    rules.push(`script-src 'nonce-${nonce}'`);
  }
  return `<meta http-equiv="Content-Security-Policy" content="${rules.join('; ')}">`;
}

// Runs inside the webview beside bulab's own page script. A click or Enter on
// a node sends the extent of the node's tokens; the page's script highlights
// the same tokens in its source pane. Scroll positions survive a re-parse.
const BRIDGE = `(function () {
  var vscode = acquireVsCodeApi();
  var tree = document.querySelector('.pane.tree');
  var code = document.querySelector('.pane.code');
  var state = vscode.getState() || {};
  function restore(pane, at) { if (pane && at) { pane.scrollLeft = at[0]; pane.scrollTop = at[1]; } }
  function at(pane) { return pane ? [pane.scrollLeft, pane.scrollTop] : null; }
  restore(tree, state.tree);
  restore(code, state.code);
  function keep() { vscode.setState({ tree: at(tree), code: at(code) }); }
  if (tree) tree.addEventListener('scroll', keep);
  if (code) code.addEventListener('scroll', keep);
  function reveal(g) {
    if (!g || !g.hasAttribute('data-first')) return;
    var a = document.getElementById('t' + g.getAttribute('data-first'));
    var b = document.getElementById('t' + g.getAttribute('data-last'));
    if (!a || !b) return;
    if (!a.hasAttribute('data-line') || !b.hasAttribute('data-end-line')) {
      vscode.postMessage({ type: 'noPositions' });
      return;
    }
    vscode.postMessage({ type: 'reveal',
      from: [+a.getAttribute('data-line'), +a.getAttribute('data-col')],
      to: [+b.getAttribute('data-end-line'), +b.getAttribute('data-end-col')] });
  }
  var svg = document.getElementById('tree');
  if (!svg) return;
  svg.addEventListener('click', function (e) {
    if (e.target.closest('.toggle')) return;
    reveal(e.target.closest('g.node'));
  });
  svg.addEventListener('keydown', function (e) {
    if (e.key === 'Enter') reveal(e.target.closest('g.node'));
  });
})();`;

const STALE_STYLE = '<style>.bulab-stale { margin: 0; padding: 8px 16px; ' +
  'background: var(--vscode-inputValidation-errorBackground, #5a1d1d); ' +
  'border-bottom: 1px solid var(--vscode-inputValidation-errorBorder, #be1100); ' +
  'color: var(--vscode-foreground, inherit); font: 600 13px/1.4 system-ui, sans-serif; }' +
  '</style>';

// bulab's `--tree html` page, ready for a webview: a content-security policy,
// the nonce on each of the page's scripts, the bridge, and, when the tree is
// no longer current, a banner saying why. Undefined when the page is not the
// shape this extension knows.
function preparePage(html, nonce, stale) {
  if (!html.includes('<head>\n') || !html.includes('<body>\n') ||
      !html.includes('</body>')) {
    return undefined;
  }
  let page = html.replace('<head>\n', `<head>\n${policy(nonce)}\n`);
  page = page.split('<script>').join(`<script nonce="${nonce}">`);
  if (stale) {
    page = page.replace('</head>', `${STALE_STYLE}\n</head>`);
    page = page.replace('<body>\n',
      `<body>\n<p class="bulab-stale" role="alert">${escapeHtml(stale)}</p>\n`);
  }
  const at = page.lastIndexOf('</body>');
  return page.slice(0, at) + `<script nonce="${nonce}">\n${BRIDGE}\n</script>\n` +
    page.slice(at);
}

// A page of text for what is not a tree: a syntax check, an error, a hint.
function messagePage(title, lines) {
  const body = lines.map(line => `<p>${escapeHtml(line)}</p>`).join('\n');
  return `<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
${policy()}
<style>
body { padding: 12px 20px; color: var(--vscode-foreground);
  font-family: var(--vscode-font-family); font-size: var(--vscode-font-size); }
h1 { font-size: 1.2em; font-weight: 600; }
p { white-space: pre-wrap; font-family: var(--vscode-editor-font-family); }
</style>
</head>
<body>
<h1>${escapeHtml(title)}</h1>
${body}
</body>
</html>
`;
}

module.exports = {
  buildsNoTree,
  editorPosition,
  messagePage,
  parseDiagnostics,
  preparePage,
  sampleFromGrammar
};
