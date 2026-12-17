@echo off
if not exist "%~dp0analyze_code_config.bat" (
    echo ERROR: analyze_code_config.bat not found.
    exit /b 1
)
call "%~dp0analyze_code_config.bat" || exit /b 1
cd /d "%~dp0.."

"%CLI_ANALYZER_PATH%\venv\Scripts\python.exe" "%CLI_ANALYZER_PATH%\main.py" --language %LANGUAGE% --path "." --only-changed --fail-on-warnings --verbosity minimal --output "code_analysis_results" --rules "code_analysis_rules.json"
set TESTRESULT=%ERRORLEVEL%

cd /d "%~dp0"
exit /b %TESTRESULT%
