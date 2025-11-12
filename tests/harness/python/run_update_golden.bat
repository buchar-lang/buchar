@echo off
set "BUCLE_EXE=E:\Pavel\Projects\Programs\buchar\out\build\clang-release-win\bin\Release\bucle.exe"
echo For complete reset of golden files, run: "%BUCLE_EXE%"  --write-missing --force
echo python "%~dp0update_golden.py" %*
python "%~dp0update_golden.py" %*