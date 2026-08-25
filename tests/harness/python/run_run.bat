@echo off
rem The harness discovers bucle.exe from the release presets; set BUCLE to override.
echo python "%~dp0run.py" %*
python "%~dp0run.py" %*
