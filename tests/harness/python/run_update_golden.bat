@echo off
set "ROOT=%~dp0..\..\.."
set "BUCLE=%ROOT%\out\build\clang-release-win\bin\Release\bucle.exe"
echo For complete reset of golden files, run: python "%~dp0update_golden.py" --force
echo python "%~dp0update_golden.py" %*
python "%~dp0update_golden.py" %*
