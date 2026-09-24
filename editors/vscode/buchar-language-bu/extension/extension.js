// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: MIT

'use strict';

const childProcess = require('child_process');
const fs = require('fs');
const os = require('os');
const path = require('path');
const vscode = require('vscode');

const TASK_TYPE = 'buchar';
const LANGUAGE_ID = 'buchar';

function executableName() {
  return process.platform === 'win32' ? 'buchar.exe' : 'buchar';
}

async function isExecutable(candidate) {
  try {
    await fs.promises.access(candidate, fs.constants.X_OK);
    return (await fs.promises.stat(candidate)).isFile();
  } catch (_) {
    return false;
  }
}

async function resolveCompiler(reportMissing = true) {
  const configured = vscode.workspace.getConfiguration('buchar')
    .get('path', '').trim();
  const searched = [];

  if (configured) {
    const expanded = path.resolve(configured.replace(/^~(?=$|[\\/])/, os.homedir()));
    searched.push(`buchar.path: ${expanded}`);
    if (await isExecutable(expanded)) {
      return expanded;
    }
  }

  const pathEntries = (process.env.PATH || '').split(path.delimiter).filter(Boolean);
  searched.push(`PATH (${pathEntries.length} directories)`);
  for (const entry of pathEntries) {
    const candidate = path.join(entry.replace(/^"|"$/g, ''), executableName());
    if (await isExecutable(candidate)) {
      return candidate;
    }
  }

  if (process.platform === 'win32' && process.env.LOCALAPPDATA) {
    const installed = path.join(process.env.LOCALAPPDATA, 'Programs', 'Buchar',
      'buchar.exe');
    searched.push(`default install: ${installed}`);
    if (await isExecutable(installed)) {
      return installed;
    }
  } else {
    searched.push('default install: unavailable on this platform');
  }

  if (reportMissing) {
    vscode.window.showErrorMessage(
      `BUCHAR compiler not found. Looked in ${searched.join('; ')}. ` +
      'Set buchar.path to the compiler executable.');
  }
  return undefined;
}

function activeBucharDocument(reportMissing = true) {
  const editor = vscode.window.activeTextEditor;
  if (!editor || editor.document.languageId !== LANGUAGE_ID) {
    if (reportMissing) {
      vscode.window.showErrorMessage('Open a BUCHAR file before running this command.');
    }
    return undefined;
  }
  if (editor.document.isUntitled) {
    if (reportMissing) {
      vscode.window.showErrorMessage(
        'Save the BUCHAR file before compiling or running it.');
    }
    return undefined;
  }
  return editor.document;
}

function taskScopeFor(document) {
  return vscode.workspace.getWorkspaceFolder(document.uri) || vscode.TaskScope.Global;
}

function defaultOutputDirectory(document) {
  const folder = vscode.workspace.getWorkspaceFolder(document.uri);
  const root = folder ? folder.uri.fsPath : path.dirname(document.fileName);
  return path.join(root, 'out', 'buchar');
}

function makeTask(definition, compiler, sourceFile, outputDirectory, scope) {
  let label;
  let args;
  switch (definition.command) {
    case 'compile':
      label = 'Compile active file (LLVM IR)';
      args = ['compile', '--emit', 'll', '-o', outputDirectory, sourceFile];
      break;
    case 'build':
      label = 'Build active file executable';
      args = ['compile', '--emit', 'exe', '-o', outputDirectory, sourceFile];
      break;
    case 'run':
      label = 'Run active file';
      args = ['run', sourceFile];
      break;
    default:
      return undefined;
  }

  const workingDirectory = sourceFile.includes('${')
    ? '${workspaceFolder}'
    : path.dirname(sourceFile);
  const execution = new vscode.ProcessExecution(compiler, args, {
    cwd: workingDirectory
  });
  const task = new vscode.Task(definition, scope, label, 'BUCHAR', execution,
    ['$buchar']);
  task.group = definition.command === 'run'
    ? vscode.TaskGroup.Test
    : vscode.TaskGroup.Build;
  return task;
}

class BucharTaskProvider {
  async provideTasks() {
    const document = activeBucharDocument(false);
    if (!document) {
      return [];
    }
    const compiler = await resolveCompiler();
    if (!compiler) {
      return [];
    }
    const outputDirectory = defaultOutputDirectory(document);
    const scope = taskScopeFor(document);
    return ['compile', 'build', 'run'].map(command => makeTask(
      {type: TASK_TYPE, command}, compiler, document.fileName,
      outputDirectory, scope));
  }

  async resolveTask(task) {
    const compiler = await resolveCompiler();
    if (!compiler) {
      return undefined;
    }
    const document = activeBucharDocument();
    const sourceFile = task.definition.file || (document && document.fileName);
    if (!sourceFile) {
      vscode.window.showErrorMessage(
        'A BUCHAR task needs a file property or an active BUCHAR editor.');
      return undefined;
    }
    const outputDirectory = task.definition.outputDir ||
      (document ? defaultOutputDirectory(document) : '${workspaceFolder}/out/buchar');
    return makeTask(task.definition, compiler, sourceFile, outputDirectory,
      task.scope || vscode.TaskScope.Workspace);
  }
}

function runProcess(executable, args, options = {}) {
  return new Promise((resolve, reject) => {
    const child = childProcess.spawn(executable, args, {
      cwd: options.cwd,
      windowsHide: true,
      shell: false
    });
    let stdout = '';
    let stderr = '';
    child.stdout.on('data', chunk => {
      const text = chunk.toString();
      stdout += text;
      if (options.onStdout) {
        options.onStdout(text);
      }
    });
    child.stderr.on('data', chunk => {
      const text = chunk.toString();
      stderr += text;
      if (options.onStderr) {
        options.onStderr(text);
      }
    });
    child.on('error', reject);
    child.on('close', code => resolve({code, stdout, stderr}));
  });
}

async function runFile(output) {
  const document = activeBucharDocument();
  if (!document) {
    return;
  }
  if (document.isDirty && !await document.save()) {
    vscode.window.showErrorMessage('The BUCHAR file could not be saved.');
    return;
  }
  const compiler = await resolveCompiler();
  if (!compiler) {
    return;
  }

  output.clear();
  output.show(true);
  output.appendLine(`> ${compiler} run ${document.fileName}`);
  try {
    const result = await runProcess(compiler, ['run', document.fileName], {
      cwd: path.dirname(document.fileName),
      onStdout: text => output.append(text),
      onStderr: text => output.append(text)
    });
    if (result.code) {
      output.appendLine(`\nBUCHAR exited with code ${result.code}.`);
    }
  } catch (error) {
    output.appendLine(`\nFailed to start BUCHAR: ${error.message}`);
    vscode.window.showErrorMessage(`Failed to start BUCHAR: ${error.message}`);
  }
}

async function formatDocument(document) {
  const compiler = await resolveCompiler();
  if (!compiler) {
    return [];
  }

  const temporaryDirectory = await fs.promises.mkdtemp(
    path.join(os.tmpdir(), 'buchar-format-'));
  const sourceName = document.isUntitled
    ? 'untitled.bu'
    : path.basename(document.fileName);
  const temporarySource = path.join(temporaryDirectory, sourceName);
  try {
    await fs.promises.writeFile(temporarySource, document.getText(), 'utf8');
    const result = await runProcess(
      compiler, ['fmt', '--in-place', temporarySource],
      {cwd: temporaryDirectory});
    if (result.code) {
      const detail = (result.stderr || result.stdout).trim();
      vscode.window.showErrorMessage(
        `BUCHAR formatter failed${detail ? `: ${detail}` : '.'}`);
      return [];
    }
    const parseResult = await runProcess(
      compiler, ['parse', '--print-ast=false', temporarySource],
      {cwd: temporaryDirectory});
    if (parseResult.code) {
      const detail = (parseResult.stderr || parseResult.stdout).trim();
      vscode.window.showErrorMessage(
        'BUCHAR formatter produced source the compiler cannot parse; ' +
        `the document was left unchanged${detail ? `: ${detail}` : '.'}`);
      return [];
    }
    const formatted = await fs.promises.readFile(temporarySource, 'utf8');
    if (formatted === document.getText()) {
      return [];
    }
    const entireDocument = new vscode.Range(
      document.positionAt(0), document.positionAt(document.getText().length));
    return [vscode.TextEdit.replace(entireDocument, formatted)];
  } finally {
    await fs.promises.rm(temporaryDirectory, {recursive: true, force: true});
  }
}

function activate(context) {
  const output = vscode.window.createOutputChannel('BUCHAR');
  context.subscriptions.push(output);
  context.subscriptions.push(
    vscode.tasks.registerTaskProvider(TASK_TYPE, new BucharTaskProvider()));
  context.subscriptions.push(vscode.commands.registerCommand(
    'buchar.runFile', () => runFile(output)));
  context.subscriptions.push(vscode.languages.registerDocumentFormattingEditProvider(
    {language: LANGUAGE_ID}, {provideDocumentFormattingEdits: formatDocument}));
}

function deactivate() {}

module.exports = {activate, deactivate};
