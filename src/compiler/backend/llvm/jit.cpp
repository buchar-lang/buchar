// =============================================
// File: src\compiler\backend\llvm\jit.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/compiler/backend/llvm/jit.hpp>

#include <bucle/compiler/backend/llvm/opt_pipeline.hpp>

#include <llvm/ExecutionEngine/Orc/AbsoluteSymbols.h>
#include <llvm/ExecutionEngine/Orc/ExecutionUtils.h>
#include <llvm/ExecutionEngine/Orc/JITTargetMachineBuilder.h>
#include <llvm/ExecutionEngine/Orc/LLJIT.h>
#include <llvm/ExecutionEngine/Orc/ThreadSafeModule.h>
#include <llvm/ADT/SmallVector.h>
#include <llvm/Bitcode/BitcodeReader.h>
#include <llvm/Bitcode/BitcodeWriter.h>
#include <llvm/IR/LLVMContext.h>
#include <llvm/IR/Module.h>
#include <llvm/Linker/Linker.h>
#include <llvm/Support/ConvertUTF.h>
#include <llvm/Support/Error.h>
#include <llvm/Support/MemoryBufferRef.h>
#include <llvm/Support/TargetSelect.h>
#include <llvm/Support/raw_ostream.h>

#include <cstdarg>
#include <cstddef>
#include <cstdio>
#include <memory>
#include <string>
#include <utility>

namespace bucle::llvmutil {

InMemoryModule::InMemoryModule() = default;

InMemoryModule::InMemoryModule(std::unique_ptr<llvm::LLVMContext> context,
                               std::unique_ptr<llvm::Module> module)
    : context(std::move(context)), module(std::move(module)) {}

InMemoryModule::InMemoryModule(InMemoryModule&& other) noexcept = default;

InMemoryModule& InMemoryModule::operator=(InMemoryModule&& other) noexcept {
  if (this == &other) return *this;
  // Destroy/move the module before its owning context. This mirrors ORC's
  // ThreadSafeModule ownership order and keeps LLVM values from outliving C.
  module = std::move(other.module);
  context = std::move(other.context);
  return *this;
}

InMemoryModule::~InMemoryModule() = default;

namespace {

llvm::CodeGenOptLevel mapOptLevel(OptLevel optLevel) {
  switch (optLevel) {
    case OptLevel::O0: return llvm::CodeGenOptLevel::None;
    case OptLevel::O1: return llvm::CodeGenOptLevel::Less;
    case OptLevel::O2: return llvm::CodeGenOptLevel::Default;
    case OptLevel::O3: return llvm::CodeGenOptLevel::Aggressive;
  }
  return llvm::CodeGenOptLevel::Default;
}

void initializeNativeTargetOnce() {
  static const bool initialized = [] {
    llvm::InitializeNativeTarget();
    llvm::InitializeNativeTargetAsmPrinter();
    llvm::InitializeNativeTargetAsmParser();
    return true;
  }();
  (void)initialized;
}

JITExecutionResult failure(llvm::Error error) {
  JITExecutionResult result;
  result.error = llvm::toString(std::move(error));
  return result;
}

int hostPrintf(const char* format, ...) {
  std::va_list args;
  va_start(args, format);
  const int result = std::vprintf(format, args);
  va_end(args);
  return result;
}

int hostScanf(const char* format, ...) {
  std::va_list args;
  va_start(args, format);
  const int result = std::vscanf(format, args);
  va_end(args);
  return result;
}

int hostPutchar(int character) { return std::putchar(character); }

int hostPuts(const char* text) { return std::puts(text); }

int hostSnprintf(char* buffer, std::size_t size, const char* format, ...) {
  std::va_list args;
  va_start(args, format);
  const int result = std::vsnprintf(buffer, size, format, args);
  va_end(args);
  return result;
}

#if defined(_WIN32)
// BUCLE/CMDLN-ARGS-1 (DG-CMDLN-A): the program's command line, answered for the
// JIT.
//
// bucle_args_rt reads the platform's wide command line and splits it itself.
// Ahead of time that line is the executable's. Here the process is the
// compiler, so the platform's answer would be `bucle run ...` - which is why the
// name is defined in the hand-defined table below rather than left to the
// kernel32 search: a JITDylib's own definitions are found before any generator.
//
// The line lives in the compiler, not in the program's runtime module, so P5's
// one-runtime rule is untouched and the program still owns no argument state.
// It is function-local rather than a namespace-scope static to avoid global
// construction, and it starts empty, which is a valid command line with no
// program name and no arguments - the answer resolveSymbolsInJIT's JIT gives if
// anything ever called it there.
std::wstring& programCommandLine() {
  static std::wstring line;
  return line;
}

wchar_t* hostGetCommandLineW() { return programCommandLine().data(); }

// One argument, quoted so the C runtime's splitter - reproduced in
// bucle_args_rt.c - recovers it exactly. An argument with no space, tab,
// newline or quote needs nothing: a backslash is literal unless a quote follows
// it, and none can. Otherwise it is wrapped in quotes, a backslash run before a
// quote is doubled and the quote escaped, and a trailing backslash run is
// doubled so it cannot escape the closing quote. The empty argument is `""`.
void appendQuotedArgument(std::string& line, const std::string& argument) {
  if (!argument.empty() &&
      argument.find_first_of(" \t\n\v\"") == std::string::npos) {
    line += argument;
    return;
  }
  line += '"';
  std::size_t backslashes = 0;
  for (const char c : argument) {
    if (c == '\\') {
      ++backslashes;
      continue;
    }
    line.append(c == '"' ? backslashes * 2 + 1 : backslashes, '\\');
    backslashes = 0;
    line += c;
  }
  line.append(backslashes * 2, '\\');
  line += '"';
}

// Compose the line. The program name has a rule of its own in the splitter -
// quotes are dropped and backslashes are literal - so it is quoted whole, and a
// quote inside it, which no Windows path can contain, is dropped rather than
// escaped.
bool setProgramCommandLine(const ProgramCommandLine& commandLine,
                           std::string& error) {
  std::string line = "\"";
  for (const char c : commandLine.programName)
    if (c != '"') line += c;
  line += '"';
  for (const std::string& argument : commandLine.arguments) {
    line += ' ';
    appendQuotedArgument(line, argument);
  }
  std::wstring wide;
  if (!llvm::ConvertUTF8toWide(line, wide)) {
    error = "a program argument is not valid UTF-8";
    return false;
  }
  programCommandLine() = std::move(wide);
  return true;
}
#endif

// BUCLE/TOOLCHAIN (T5): the MinGW entry-point convention, answered for the JIT.
//
// LLVM's code generator inserts a call to `__main` at the top of any function
// literally named `main` when the module's triple is `*-windows-gnu`. It is a
// property of the name and the target, not of anything BUCLE emits: the symbol
// appears in no module this compiler writes, and a two-function module run
// through llc shows `main` acquiring the call while `bucle_main` beside it does
// not. An `--emit exe` link answers it from libmingw32; the JIT has no such
// library, so without this every JIT-executed program failed to materialize
// with `Symbols not found: [ __main ]`.
//
// The empty body is the whole answer rather than a stub standing in for one.
// MinGW's `__main` exists to walk the `.ctors` section that crtbegin builds,
// and nothing in the JIT domain has such a section: a module reaches the JIT as
// IR, and the constructors a BUCLE program can carry - `--heaptrc-trace`'s
// function-table registration is the only one that exists - are
// `llvm.global_ctors` entries, which LLJIT's platform support runs from
// `jit->initialize()` before `main` is entered. Ahead of time the same entry
// becomes a `.ctors` section and the real `__main` runs it. Both routes run the
// constructor; only the ahead-of-time one runs it through `__main`.
//
// What that rests on, stated so it can be checked: an object or archive
// carrying a real `.ctors` section must not be added to this JIT, because
// `__main` was the only thing that would have run it and this definition is now
// what answers. Runtime fragments do not violate it - they are embedded bitcode
// linked into the module before code generation, so their initializers, if they
// ever had any, would arrive as `llvm.global_ctors` like everything else.
void mingwMainConstructorHook() {}

#if defined(__MINGW32__)
// The second half of the same convention, and the opposite answer.
//
// A function whose frame is larger than a page cannot simply move the stack
// pointer past it: Windows grows a thread's stack by trapping on a guard page,
// so a frame that steps over one reaches unmapped memory instead. The code
// generator therefore emits a call to `___chkstk_ms`, which walks the new frame
// a page at a time and touches each. Only a handful of programs have a frame
// that large - a fixed-string local, a linear-algebra vector, a record built in
// place - which is why this arrived four cases at a time rather than all at
// once.
//
// `__main`'s work does not exist in the JIT, so a no-op is the honest answer
// there. This one's work does exist, and a no-op would be a stack overflow
// waiting for a large enough frame, so the honest answer is the real routine.
// The compiler is built by the same toolchain it targets, so compiler-rt's
// `___chkstk_ms` is already linked into this process; declaring it is what
// makes the linker keep it and what gives the JIT its address. It is not
// callable from C++ - it takes its size in `rax` and preserves every register -
// and it is never called from here. Only its address is taken.
extern "C" void ___chkstk_ms(void);
#endif

// The Windows UCRT declares printf/scanf/snprintf as inline shims over
// __stdio_common_* rather than exporting them, so no amount of process searching
// finds them and they are supplied by hand. Definitions in a JITDylib are found
// before its generators run, so these keep winning over the process search added
// below.
//
// putchar and puts are here for a second reason, and it is the stronger one: a
// program never calls them, the optimizer does. LLVM's library-call simplifier
// rewrites printf("\n") into putchar(10) and printf("text\n") into
// puts("text"), so PASCALLI's write_newline - an IRBuilder body that emits one
// printf - reaches the JIT as a putchar. Leaving that one to the process search
// gave the program two stdouts: the searched putchar wrote through a buffer the
// hand-defined printf did not, so `write(1); write(2); writeln(3)` printed its
// digits in one flush and its newline in another, and a case whose output was
// correct ahead of time came out reordered under the JIT. Every route to
// standard output has to end in the same C runtime, so the two the simplifier
// can introduce are named here beside the three it cannot.

llvm::Error defineHostRuntimeSymbols(llvm::orc::LLJIT& jit) {
  llvm::orc::SymbolMap symbols;
  symbols[jit.mangleAndIntern("__main")] = {
      llvm::orc::ExecutorAddr::fromPtr(&mingwMainConstructorHook),
      llvm::JITSymbolFlags::Exported};
#if defined(__MINGW32__)
  symbols[jit.mangleAndIntern("___chkstk_ms")] = {
      llvm::orc::ExecutorAddr::fromPtr(&___chkstk_ms),
      llvm::JITSymbolFlags::Exported};
#endif
  symbols[jit.mangleAndIntern("printf")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostPrintf),
      llvm::JITSymbolFlags::Exported};
  symbols[jit.mangleAndIntern("scanf")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostScanf),
      llvm::JITSymbolFlags::Exported};
  symbols[jit.mangleAndIntern("putchar")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostPutchar),
      llvm::JITSymbolFlags::Exported};
  symbols[jit.mangleAndIntern("puts")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostPuts),
      llvm::JITSymbolFlags::Exported};
  symbols[jit.mangleAndIntern("snprintf")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostSnprintf),
      llvm::JITSymbolFlags::Exported};
#if defined(_WIN32)
  // BUCLE/CMDLN-ARGS-1: the program's command line rather than the compiler's.
  // Defined in every JIT this file builds, including resolveSymbolsInJIT's, so
  // the fragment audit resolves the same name a running program does.
  symbols[jit.mangleAndIntern("GetCommandLineW")] = {
      llvm::orc::ExecutorAddr::fromPtr(&hostGetCommandLineW),
      llvm::JITSymbolFlags::Exported};
#endif
  return jit.getMainJITDylib().define(
      llvm::orc::absoluteSymbols(std::move(symbols)));
}

#if defined(_WIN32)
// BUCLE/RUNTIME-11, DG-RT-O: name the C runtime a JIT'd program is linked
// against, instead of letting a search order decide it per symbol.
//
// This process has two C runtimes mapped into it. `ucrtbase.dll` is the
// compiler's own, reached through its import table; `msvcrt.dll` is the legacy
// one, pulled in by `ADVAPI32.dll`, which the compiler imports. Both export
// most of the C library, and each carries its own stdout buffer, its own heap,
// its own errno and its own libm.
//
// The process generator below reaches sys::DynamicLibrary's search, which tries
// the executable and then walks every other loaded module in REVERSE load
// order. LLVM's comment at that loop names this exact hazard and picks reverse
// order to avoid it - but the heuristic assumes the UCRT loads last, and here it
// does not: measured in a live `bucle run`, ucrtbase.dll sits at index 5 and
// msvcrt.dll at 16, behind ADVAPI32 at 15. Reverse order therefore reached the
// LEGACY runtime first and every process-searched symbol resolved to it, which
// is precisely the outcome that comment says reverse order prevents.
//
// The consequence was that `bucle run` and `--emit exe` linked different C
// libraries for the same program. An executable is bound at link time by lld
// against the sysroot import libraries, so every entry point in it goes to
// ucrtbase; under the JIT the heap, `exit`, libm, the string family and the
// whole bucle_rt_platform.h file-I/O door set came from msvcrt. It was not
// theoretical: a chaotic map amplifying one ULP - x = sin(x*1000) + cos(x*7),
// 600 iterations from 0.5 - settled to 0.317402 under the JIT and 1.56844
// ahead of time, each matching its own runtime's libm exactly.
//
// Naming the library is the whole fix. ORC tries a JITDylib's generators in the
// order they are added, so with this one ahead of the process search every
// symbol the UCRT exports resolves to the UCRT, and only what it genuinely
// lacks reaches the process at all. That is what makes the JIT agree with the
// link line by construction rather than by enumeration: correctness here does
// not depend on a list of names being complete, which is the property the
// hand-defined table above cannot have.
//
// The hand-defined symbols still win over this generator, because a JITDylib's
// own definitions are found before any generator runs. That ordering is load
// bearing for putchar and puts, which the UCRT does export: taking them from
// ucrtbase.dll would be correct for the runtime but would bypass the compiler's
// own stdout, and every route to standard output has to end in one FILE.
//
// Windows-only by construction. A Linux or macOS host has one libc and no
// ambiguity for this to resolve.
llvm::Error addUcrtSymbolGenerator(llvm::orc::LLJIT& jit) {
  auto generator = llvm::orc::DynamicLibrarySearchGenerator::Load(
      "ucrtbase.dll", jit.getDataLayout().getGlobalPrefix());
  if (!generator) return generator.takeError();
  jit.getMainJITDylib().addGenerator(std::move(*generator));
  return llvm::Error::success();
}

// BUCLE/NETWORKING, DG-NET-C's JIT half: name Winsock for the same reason the
// UCRT is named above, plus one this phase is the first to meet.
//
// Every platform entry point the runtime reached before this phase was a
// kernel32 export, and the comment on addProcessSymbolGenerator below says why
// that needed nothing: kernel32.dll is mapped into every Windows process before
// any BUCLE code runs, and only kernel32 exports kernel32's entry points, so
// the process search reaches the right module by construction. Neither half of
// that holds for ws2_32.
//
// PRESENCE is the new problem. The process search can only find a module that
// is loaded, and ws2_32.dll is loaded into this process only if something
// happened to pull it in - which is a property of the compiler's own dependency
// graph, not of the program being run. `Load` both maps the library and names
// it, so `bucle run` on a program that opens a socket stops depending on
// whether the compiler already had Winsock mapped for unrelated reasons.
//
// Loading it unconditionally rather than on demand is deliberate. The
// alternative is to inspect the program's runtime module for socket symbols and
// add the generator only then, which puts a runtime-domain question inside the
// JIT's setup and would have to be kept in step with the fragment registry by
// hand - the second statement of one fact that DG-NET-C's link-line half exists
// to avoid. Mapping a system DLL the loader already has in its cache costs a
// page table update, and only for `bucle run`.
//
// Ordering against ucrtbase.dll does not matter: the two libraries' exports do
// not overlap. It sits after it so the file reads in the order the policy was
// written.
llvm::Error addWinsockSymbolGenerator(llvm::orc::LLJIT& jit) {
  auto generator = llvm::orc::DynamicLibrarySearchGenerator::Load(
      "ws2_32.dll", jit.getDataLayout().getGlobalPrefix());
  if (!generator) return generator.takeError();
  jit.getMainJITDylib().addGenerator(std::move(*generator));
  return llvm::Error::success();
}
#endif

// BUCLE/RUNTIME-2: everything else the runtime reaches - malloc, free, memset,
// memcpy, pow, exit, atof, strcmp - is an ordinary export of the CRT the
// compiler is itself linked against, so the process is the right place to look
// for it.
//
// This is not a repair of a broken path: the object linking layer's memory
// manager already falls back to an in-process search while it links an object,
// which is why programs ran before this existed even though the JIT defined
// only three symbols by hand. It states the policy instead of inheriting it
// from an object-layer default - and, unlike that fallback, it answers a bare
// `lookup`, which is what lets resolveSymbolsInJIT below check a fragment's
// externals without executing anything that happens to call them.
//
// BUCLE/RUNTIME-11 narrowed what reaches it on Windows rather than removing it.
// What is left for it there is what the UCRT does not export: the operating
// system itself, which is unambiguous because only kernel32.dll exports
// kernel32's entry points, and compiler-rt support the compiler carries in its
// own image. Replacing it with an ordered chain of named libraries - so that an
// unlisted external becomes `Symbols not found` at materialization instead of a
// silent binding - is DG-RT-O's option (c) and is queued as its own slice.
llvm::Error addProcessSymbolGenerator(llvm::orc::LLJIT& jit) {
  auto generator = llvm::orc::DynamicLibrarySearchGenerator::GetForCurrentProcess(
      jit.getDataLayout().getGlobalPrefix());
  if (!generator) return generator.takeError();
  jit.getMainJITDylib().addGenerator(std::move(*generator));
  return llvm::Error::success();
}

// One LLJIT with the symbol resolution both consumers share.
llvm::Expected<std::unique_ptr<llvm::orc::LLJIT>> makeJIT(OptLevel optLevel) {
  initializeNativeTargetOnce();

  auto targetBuilder = llvm::orc::JITTargetMachineBuilder::detectHost();
  if (!targetBuilder) return targetBuilder.takeError();
  targetBuilder->setCodeGenOptLevel(mapOptLevel(optLevel));

  auto jit = llvm::orc::LLJITBuilder()
                 .setJITTargetMachineBuilder(std::move(*targetBuilder))
                 .create();
  if (!jit) return jit.takeError();
  if (llvm::Error error = defineHostRuntimeSymbols(**jit))
    return std::move(error);
#if defined(_WIN32)
  // Ahead of the process search, and the order is the policy: see DG-RT-O.
  if (llvm::Error error = addUcrtSymbolGenerator(**jit))
    return std::move(error);
  // BUCLE/NETWORKING: the platform's socket library, named for the same reason
  // and additionally so that it is loaded at all.
  if (llvm::Error error = addWinsockSymbolGenerator(**jit))
    return std::move(error);
#endif
  if (llvm::Error error = addProcessSymbolGenerator(**jit))
    return std::move(error);
  return jit;
}

} // namespace

namespace {

// BUCLE/RUNTIME-14 (DG-RT14-A). The program's modules were lowered each in its
// own context, and llvm::Linker joins modules of one context only, so each
// module crosses into a fresh context as bitcode - the same representation an
// `--lto` link hands LLD - and is linked into the first. Every input is released
// as soon as it has been serialized.
llvm::Expected<InMemoryModule> mergeProgram(std::vector<InMemoryModule>& modules) {
  auto context = std::make_unique<llvm::LLVMContext>();
  std::unique_ptr<llvm::Module> merged;
  for (InMemoryModule& input : modules) {
    if (!input.context || !input.module)
      return llvm::createStringError(llvm::inconvertibleErrorCode(),
                                     "an empty LLVM module was supplied for execution");
    llvm::SmallVector<char, 0> buffer;
    {
      llvm::raw_svector_ostream stream(buffer);
      llvm::WriteBitcodeToFile(*input.module, stream);
    }
    input.module.reset();
    input.context.reset();

    auto parsed = llvm::parseBitcodeFile(
        llvm::MemoryBufferRef(llvm::StringRef(buffer.data(), buffer.size()),
                              "program-module"),
        *context);
    if (!parsed) return parsed.takeError();
    if (!merged) {
      merged = std::move(*parsed);
      continue;
    }
    if (llvm::Linker::linkModules(*merged, std::move(*parsed)))
      return llvm::createStringError(llvm::inconvertibleErrorCode(),
                                     "linking the program's modules into one failed");
  }
  return InMemoryModule(std::move(context), std::move(merged));
}

} // namespace

JITExecutionResult executeInMemory(std::vector<InMemoryModule> modules,
                                   OptLevel optLevel,
                                   bool wholeProgram,
                                   const ProgramCommandLine& commandLine) {
  if (modules.empty()) {
    JITExecutionResult result;
    result.error = "no LLVM modules were supplied for execution";
    return result;
  }

  if (wholeProgram && modules.size() > 1) {
    auto merged = mergeProgram(modules);
    if (!merged) return failure(merged.takeError());
    modules.clear();
    modules.push_back(std::move(*merged));
  }

  auto jitExpected = makeJIT(optLevel);
  if (!jitExpected) return failure(jitExpected.takeError());
  std::unique_ptr<llvm::orc::LLJIT> jit = std::move(*jitExpected);

  for (auto& input : modules) {
    if (!input.context || !input.module) {
      JITExecutionResult result;
      result.error = "an empty LLVM module was supplied for execution";
      return result;
    }
    input.module->setTargetTriple(jit->getTargetTriple());
    input.module->setDataLayout(jit->getDataLayout());
    // Same middle end as ahead-of-time emission, run after the data layout is
    // in place and tuned for the same baseline CPU, so `bucle run` and
    // `bucle compile` optimise identically (DG-OPT-2-B).
    requireUnwindTables(*input.module);
    if (!runMiddleEndPipeline(*input.module, optLevel,
                              programCpuName(/*cpuNative=*/false))) {
      JITExecutionResult result;
      result.error = "the middle end could not create a target machine";
      return result;
    }
    llvm::orc::ThreadSafeModule module(std::move(input.module),
                                       std::move(input.context));
    if (llvm::Error error = jit->addIRModule(std::move(module)))
      return failure(std::move(error));
  }

  llvm::orc::JITDylib& mainDylib = jit->getMainJITDylib();
  if (llvm::Error error = jit->initialize(mainDylib))
    return failure(std::move(error));

  auto mainSymbol = jit->lookup("main");
  if (!mainSymbol) return failure(mainSymbol.takeError());

#if defined(_WIN32)
  std::string commandLineError;
  if (!setProgramCommandLine(commandLine, commandLineError)) {
    JITExecutionResult result;
    result.error = commandLineError;
    return result;
  }
#else
  (void)commandLine;
#endif

  using MainFn = int (*)();
  MainFn mainFn = mainSymbol->toPtr<MainFn>();
  const int exitCode = mainFn();

  if (llvm::Error error = jit->deinitialize(mainDylib))
    return failure(std::move(error));

  JITExecutionResult result;
  result.ok = true;
  result.exitCode = exitCode;
  return result;
}

JITSymbolResolution resolveSymbolsInJIT(const std::vector<std::string>& symbols) {
  JITSymbolResolution result;

  auto jitExpected = makeJIT(OptLevel::O0);
  if (!jitExpected) {
    result.error = llvm::toString(jitExpected.takeError());
    return result;
  }
  std::unique_ptr<llvm::orc::LLJIT> jit = std::move(*jitExpected);

  for (const std::string& symbol : symbols) {
    auto found = jit->lookup(symbol);
    if (found) continue;
    llvm::consumeError(found.takeError());
    result.unresolved.push_back(symbol);
  }
  result.ok = true;
  return result;
}

} // namespace bucle::llvmutil
