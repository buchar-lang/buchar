@echo off
rem Install the packaged BGSYN extension when available; otherwise install its source tree.
set "BGSYN_VSIX=%~dp0extension\bucle-grammar-bgsyn-0.3.0.vsix"
if exist "%BGSYN_VSIX%" (
    code --install-extension "%BGSYN_VSIX%" --force
    exit /b %ERRORLEVEL%
)
xcopy /E /I /Y "%~dp0extension" "%USERPROFILE%\.vscode\extensions\bucle-grammar-bgsyn-0.3.0"
