@echo off
set "BUCLE_EXE=E:\Pavel\Projects\Programs\buchar\out\build\clang-release-win\bin\Release\bucle.exe"
echo python "%~dp0update_golden.py" %*
python "%~dp0update_golden.py" %*