@echo off
rem Install the packaged BUCHAR extension when available; otherwise install its source tree.
set "BUCHAR_VSIX=%~dp0extension\buchar-language-bu-0.2.1.vsix"
if exist "%BUCHAR_VSIX%" (
    code --install-extension "%BUCHAR_VSIX%" --force
    exit /b %ERRORLEVEL%
)
xcopy /E /I /Y "%~dp0extension" "%USERPROFILE%\.vscode\extensions\buchar-language-bu-0.2.1"
