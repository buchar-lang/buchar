// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: MIT

'use strict';

const childProcess = require('child_process');
const crypto = require('crypto');
const fs = require('fs');
const os = require('os');
const path = require('path');
const vscode = require('vscode');
const lab = require('./bulab');

const LANGUAGE_ID = 'bucle-grammar';
const SAMPLES_KEY = 'bulab.samples';

function executableName() {
  return process.platform === 'win32' ? 'bulab.exe' : 'bulab';
}

// A file system path as a comparable key: Windows paths ignore case.
function keyOf(file) {
  const resolved = path.resolve(file);
  return process.platform === 'win32' ? resolved.toLowerCase() : resolved;
}

async function isExecutable(candidate) {
  try {
    await fs.promises.access(candidate, fs.constants.X_OK);
    return (await fs.promises.stat(candidate)).isFile();
  } catch (_) {
    return false;
  }
}

async function isFile(candidate) {
  try {
    return (await fs.promises.stat(candidate)).isFile();
  } catch (_) {
    return false;
  }
}

// bulab.path, then PATH, then the bulab installation (DG-BUCLE-LAB-3-A as
// amended by DG-BUCLE-LAB-5-A: bulab installs on its own, not with BUCHAR).
async function resolveBulab() {
  const configured = vscode.workspace.getConfiguration('bulab')
    .get('path', '').trim();
  const searched = [];

  if (configured) {
    const expanded = path.resolve(configured.replace(/^~(?=$|[\\/])/, os.homedir()));
    searched.push(`bulab.path: ${expanded}`);
    if (await isExecutable(expanded)) {
      return {executable: expanded};
    }
  }

  const pathEntries = (process.env.PATH || '').split(path.delimiter).filter(Boolean);
  searched.push(`PATH (${pathEntries.length} directories)`);
  for (const entry of pathEntries) {
    const candidate = path.join(entry.replace(/^"|"$/g, ''), executableName());
    if (await isExecutable(candidate)) {
      return {executable: candidate};
    }
  }

  if (process.platform === 'win32' && process.env.LOCALAPPDATA) {
    const installed = path.join(process.env.LOCALAPPDATA, 'Programs', 'BUCLE',
      'bulab', 'bulab.exe');
    searched.push(`default install: ${installed}`);
    if (await isExecutable(installed)) {
      return {executable: installed};
    }
  } else {
    searched.push('default install: unavailable on this platform');
  }
  return {searched};
}

function runProcess(executable, args, options = {}) {
  return new Promise((resolve, reject) => {
    const child = childProcess.spawn(executable, args, {
      cwd: options.cwd,
      windowsHide: true,
      shell: false
    });
    const stdout = [];
    const stderr = [];
    child.stdout.on('data', chunk => stdout.push(chunk));
    child.stderr.on('data', chunk => stderr.push(chunk));
    child.on('error', reject);
    child.on('close', code => resolve({
      code,
      stdout: Buffer.concat(stdout).toString('utf8'),
      stderr: Buffer.concat(stderr).toString('utf8')
    }));
  });
}

function activeGrammar() {
  const editor = vscode.window.activeTextEditor;
  if (!editor || editor.document.languageId !== LANGUAGE_ID) {
    vscode.window.showErrorMessage('Open a BUCLE grammar (.bgsyn) before running this command.');
    return undefined;
  }
  if (editor.document.isUntitled) {
    vscode.window.showErrorMessage('Save the grammar before showing its parse tree.');
    return undefined;
  }
  return editor.document;
}

class ParseTreeView {
  constructor(context) {
    this.context = context;
    this.panels = new Map();   // grammar key -> {grammar, source, panel, page, ...}
    this.diagnostics = vscode.languages.createDiagnosticCollection('bulab');
    this.diagnosed = new Set();
    context.subscriptions.push(this.diagnostics);
  }

  // The grammar's own `// bulab-sample:` comment wins; else the pick remembered
  // for this workspace; else, when `ask`, a new pick.
  async sampleFor(grammar, ask) {
    let text;
    try {
      text = await fs.promises.readFile(grammar, 'utf8');
    } catch (_) {
      return undefined;
    }
    const named = lab.sampleFromGrammar(text);
    if (named) {
      const sample = path.resolve(path.dirname(grammar), named);
      return {source: sample, fromComment: true};
    }
    const remembered = this.context.workspaceState.get(SAMPLES_KEY, {})[keyOf(grammar)];
    if (remembered && await isFile(remembered)) {
      return {source: remembered, fromComment: false};
    }
    return ask ? this.pickSample(grammar) : undefined;
  }

  async pickSample(grammar) {
    const picked = await vscode.window.showOpenDialog({
      title: `Sample source for ${path.basename(grammar)}`,
      defaultUri: vscode.Uri.file(path.dirname(grammar)),
      canSelectFiles: true,
      canSelectFolders: false,
      canSelectMany: false,
      openLabel: 'Use as Sample'
    });
    if (!picked || !picked.length) {
      return undefined;
    }
    const source = picked[0].fsPath;
    const samples = Object.assign({}, this.context.workspaceState.get(SAMPLES_KEY, {}));
    samples[keyOf(grammar)] = source;
    await this.context.workspaceState.update(SAMPLES_KEY, samples);
    return {source, fromComment: false};
  }

  async show() {
    const document = activeGrammar();
    if (!document) {
      return;
    }
    if (document.isDirty && !await document.save()) {
      vscode.window.showErrorMessage('The grammar could not be saved.');
      return;
    }
    const grammar = document.fileName;
    const sample = await this.sampleFor(grammar, true);
    if (!sample) {
      return;
    }
    let entry = this.panels.get(keyOf(grammar));
    if (entry) {
      entry.panel.reveal(undefined, true);
    } else {
      entry = this.open(grammar);
    }
    entry.source = sample.source;
    await this.refresh(entry);
  }

  async chooseSample() {
    const document = activeGrammar();
    if (!document) {
      return;
    }
    const grammar = document.fileName;
    const named = lab.sampleFromGrammar(document.getText());
    if (named) {
      vscode.window.showInformationMessage(
        `${path.basename(grammar)} names its sample in a comment ` +
        `(// bulab-sample: ${named}); edit that line to change it.`);
      return;
    }
    const sample = await this.pickSample(grammar);
    const entry = this.panels.get(keyOf(grammar));
    if (sample && entry) {
      entry.source = sample.source;
      await this.refresh(entry);
    }
  }

  open(grammar) {
    const panel = vscode.window.createWebviewPanel(
      'bulab.parseTree', `Parse Tree: ${path.basename(grammar)}`,
      {viewColumn: vscode.ViewColumn.Beside, preserveFocus: true},
      {enableScripts: true, localResourceRoots: []});
    const entry = {grammar, source: undefined, panel, page: undefined,
      running: false, again: false, disposed: false};
    this.panels.set(keyOf(grammar), entry);
    panel.onDidDispose(() => {
      entry.disposed = true;
      this.panels.delete(keyOf(grammar));
    }, null, this.context.subscriptions);
    panel.webview.onDidReceiveMessage(message => this.reveal(entry, message), null,
      this.context.subscriptions);
    return entry;
  }

  // Every open view whose grammar or sample was saved, and every view when a
  // grammar it may include was.
  onSaved(document) {
    const key = keyOf(document.fileName);
    const grammarSaved = document.languageId === LANGUAGE_ID;
    for (const entry of this.panels.values()) {
      if (grammarSaved || keyOf(entry.grammar) === key ||
          (entry.source && keyOf(entry.source) === key)) {
        this.refresh(entry);
      }
    }
  }

  async refresh(entry) {
    if (entry.running) {
      entry.again = true;
      return;
    }
    entry.running = true;
    try {
      do {
        entry.again = false;
        await this.parse(entry);
      } while (entry.again);
    } finally {
      entry.running = false;
    }
  }

  async parse(entry) {
    // A panel closed while bulab ran takes no page.
    const webview = {set html(page) { if (!entry.disposed) entry.panel.webview.html = page; }};
    const found = await resolveBulab();
    if (!found.executable) {
      webview.html = lab.messagePage('bulab was not found', [
        `Looked in ${found.searched.join('; ')}.`,
        'Install bulab with its own installer, or set bulab.path to bulab.exe.'
      ]);
      return;
    }
    // The comment may have been added, changed or removed since the last save.
    const sample = await this.sampleFor(entry.grammar, false);
    if (sample) {
      entry.source = sample.source;
    }
    if (!entry.source || !await isFile(entry.source)) {
      await this.publish([]);
      webview.html = lab.messagePage('No sample source', [
        entry.source ? `The sample ${entry.source} does not exist.`
          : 'This grammar has no sample source.',
        'Name one in the grammar with a line such as  // bulab-sample: input.txt  ' +
        'or run BUCLE Grammar: Choose Sample Source.'
      ]);
      return;
    }

    const cwd = path.dirname(entry.grammar);
    let result;
    try {
      result = await runProcess(found.executable,
        ['parse', entry.grammar, entry.source, '--tree', 'html'], {cwd});
      if (result.code === 2 && lab.buildsNoTree(result.stderr)) {
        result = await runProcess(found.executable,
          ['parse', entry.grammar, entry.source], {cwd});
        result.syntaxOnly = true;
      }
    } catch (error) {
      webview.html = lab.messagePage('bulab could not be started', [error.message]);
      return;
    }

    const parsed = lab.parseDiagnostics(result.stderr);
    await this.publish(parsed.located.map(d => Object.assign(d, {
      file: path.resolve(cwd, d.file)
    })));
    const general = parsed.general.map(d => d.message);

    if (result.code === 0 && result.syntaxOnly) {
      entry.page = undefined;
      webview.html = lab.messagePage(`${path.basename(entry.grammar)} builds no tree`, [
        result.stdout.trim(),
        'The grammar has no assembler snippets, so bulab checks syntax only.'
      ]);
      return;
    }
    if (result.code === 0) {
      // bulab writes standard output in text mode, so a Windows pipe turned each
      // newline into CRLF; undoing exactly that restores the page's bytes.
      const html = result.stdout.replace(/\r\n/g, '\n');
      const page = lab.preparePage(html, nonce());
      if (!page) {
        webview.html = lab.messagePage('Unexpected output from bulab', [
          `${found.executable} did not write the page this extension reads; ` +
          'update bulab or the extension.'
        ]);
        return;
      }
      entry.page = html;
      webview.html = page;
      return;
    }

    const what = result.code === 3 ? 'The grammar has errors'
      : result.code === 4 ? 'The sample source does not parse'
      : `bulab exited with code ${result.code}`;
    const where = parsed.located.length ? ' (see Problems)' : '';
    if (entry.page) {
      const page = lab.preparePage(entry.page, nonce(),
        `${what}${where}; this is the last tree that parsed.` +
        (general.length ? ` ${general.join(' ')}` : ''));
      if (page) {
        webview.html = page;
        return;
      }
    }
    webview.html = lab.messagePage(`${what}${where}`,
      general.concat(parsed.located.map(d =>
        `${path.basename(d.file)}:${d.line}:${d.column}: ${d.message}`)));
  }

  // Replaces every diagnostic bulab reported before. Columns are bytes in the
  // file as bulab read it.
  async publish(diagnostics) {
    for (const uri of this.diagnosed) {
      this.diagnostics.delete(vscode.Uri.parse(uri));
    }
    this.diagnosed.clear();
    const byFile = new Map();
    for (const d of diagnostics) {
      if (!byFile.has(d.file)) {
        byFile.set(d.file, []);
      }
      byFile.get(d.file).push(d);
    }
    for (const [file, items] of byFile) {
      let bytes;
      try {
        bytes = await fs.promises.readFile(file);
      } catch (_) {
        bytes = Buffer.alloc(0);
      }
      const uri = vscode.Uri.file(file);
      this.diagnostics.set(uri, items.map(d => {
        const diagnostic = new vscode.Diagnostic(wordRange(bytes, d.line, d.column),
          d.message, d.severity === 'error' ? vscode.DiagnosticSeverity.Error
            : d.severity === 'warning' ? vscode.DiagnosticSeverity.Warning
              : vscode.DiagnosticSeverity.Information);
        diagnostic.source = 'bulab';
        return diagnostic;
      }));
      this.diagnosed.add(uri.toString());
    }
  }

  // Selects the source a clicked node was built from.
  async reveal(entry, message) {
    if (message.type === 'noPositions') {
      vscode.window.showWarningMessage(
        'This bulab does not state source positions in its page; update bulab ' +
        'to reveal a node in the editor.');
      return;
    }
    if (message.type !== 'reveal' || !entry.source) {
      return;
    }
    let bytes;
    try {
      bytes = await fs.promises.readFile(entry.source);
    } catch (_) {
      return;
    }
    const from = lab.editorPosition(bytes, message.from[0], message.from[1]);
    const to = lab.editorPosition(bytes, message.to[0], message.to[1]);
    const range = new vscode.Range(from.line, from.character, to.line, to.character);
    const key = keyOf(entry.source);
    const visible = vscode.window.visibleTextEditors
      .find(editor => keyOf(editor.document.fileName) === key);
    const grammarEditor = vscode.window.visibleTextEditors
      .find(editor => keyOf(editor.document.fileName) === keyOf(entry.grammar));
    const column = visible ? visible.viewColumn
      : grammarEditor ? grammarEditor.viewColumn : vscode.ViewColumn.One;
    const editor = await vscode.window.showTextDocument(vscode.Uri.file(entry.source),
      {viewColumn: column, preserveFocus: true, preview: true});
    editor.selection = new vscode.Selection(range.start, range.end);
    editor.revealRange(range, vscode.TextEditorRevealType.InCenterIfOutsideViewport);
  }
}

// From a diagnostic's position to the end of the word there, or one character.
function wordRange(bytes, line, column) {
  const start = lab.editorPosition(bytes, line, column);
  const word = /\w+|\S/y;
  word.lastIndex = start.character;
  const match = word.exec(lineText(bytes, line));
  const length = match ? match[0].length : 1;
  return new vscode.Range(start.line, start.character, start.line,
    start.character + length);
}

function lineText(bytes, line) {
  const lines = bytes.toString('utf8').split('\n');
  return (lines[line - 1] || '').replace(/\r$/, '').replace(/^﻿/, '');
}

function nonce() {
  return crypto.randomBytes(16).toString('base64');
}

function activate(context) {
  const view = new ParseTreeView(context);
  context.subscriptions.push(vscode.commands.registerCommand(
    'bulab.showParseTree', () => view.show()));
  context.subscriptions.push(vscode.commands.registerCommand(
    'bulab.chooseSample', () => view.chooseSample()));
  context.subscriptions.push(vscode.workspace.onDidSaveTextDocument(
    document => view.onSaved(document)));
}

function deactivate() {}

module.exports = {activate, deactivate};
