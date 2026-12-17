@echo off
REM Per-machine setting: set the CLI_ANALYZER_PATH environment variable to your
REM cli-code-analyzer checkout. The path below is only the default when it is not set.
if not defined CLI_ANALYZER_PATH set "CLI_ANALYZER_PATH=D:\GIT\BenjaminKobjolke\cli-code-analyzer"
set LANGUAGE=python

if exist "%CLI_ANALYZER_PATH%\venv\Scripts\python.exe" exit /b 0
echo ERROR: cli-code-analyzer not found at "%CLI_ANALYZER_PATH%".
echo Set the CLI_ANALYZER_PATH environment variable to its checkout folder and run its install.bat.
exit /b 1
