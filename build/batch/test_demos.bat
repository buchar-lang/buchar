@echo off
rem set MODE=clang-debug-win
set MODE=clang-release-win

..\%MODE%\demo_ast_factory.exe
..\%MODE%\demo_ast_engine.exe
..\%MODE%\demo_ast_setnode.exe
..\%MODE%\demo_ast_setfield.exe
..\%MODE%\demo_ast_step_by_step.exe
..\%MODE%\demo_ast_placeholders.exe
..\%MODE%\demo_ast_print.exe
