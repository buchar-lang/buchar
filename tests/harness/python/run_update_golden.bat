@echo off
rem The harness discovers bucle.exe from the release presets; set BUCLE to override.
echo For complete reset of golden files, run: python "%~dp0update_golden.py" --force
echo python "%~dp0update_golden.py" %*
python "%~dp0update_golden.py" %*
