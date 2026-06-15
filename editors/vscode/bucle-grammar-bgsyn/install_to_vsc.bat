rem Batch script to install the BUCLE Grammar BGSYN VS Code extension
rem Usage: Run this script from the command line
xcopy /E /I /Y "%~dp0extension" "%USERPROFILE%\.vscode\extensions\bucle-grammar-bgsyn-0.2.1"
