@echo off
set "ROOT=%~dp0..\..\.."
set "BUCLE=%ROOT%\out\build\clang-release-win\bin\Release\bucle.exe"
echo python "%~dp0run.py" %*
python "%~dp0run.py" %*
