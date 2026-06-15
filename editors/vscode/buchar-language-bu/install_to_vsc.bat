rem Batch script to install the BUCHAR VS Code extension
rem Usage: Run this script from the command line
xcopy /E /I /Y "%~dp0extension" "%USERPROFILE%\.vscode\extensions\buchar-language-bu-0.1.0"
