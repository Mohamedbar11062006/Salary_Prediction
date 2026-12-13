@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Salary Prediction - Windows setup
pushd "%~dp0" || goto :failed
if not exist "app.py" goto :extract
if not exist "model\salary_pipeline.joblib" goto :extract
if not exist "requirements.txt" goto :extract

echo [1/3] Preparing Python for this project...
set "VENV_PY=.venv\Scripts\python.exe"
if exist "%VENV_PY%" goto :check
for %%V in (3.12 3.11 3.13) do (
    py -%%V -c "import sys; sys.exit(sys.maxsize < 2**32)" >nul 2>&1
    if not errorlevel 1 (
        py -%%V -m venv .venv
        if errorlevel 1 goto :failed
        goto :check
    )
)
for %%V in (312 311 313) do (
    if exist "%LocalAppData%\Programs\Python\Python%%V\python.exe" (
        "%LocalAppData%\Programs\Python\Python%%V\python.exe" -m venv .venv
        if errorlevel 1 goto :failed
        goto :check
    )
)
python -c "import sys; sys.exit(sys.version_info[:2] not in [(3,11),(3,12),(3,13)] or sys.maxsize < 2**32)" >nul 2>&1
if errorlevel 1 goto :missing
python -m venv .venv
if errorlevel 1 goto :failed

:check
"%VENV_PY%" -c "import sys; sys.exit(sys.version_info[:2] not in [(3,11),(3,12),(3,13)] or sys.maxsize < 2**32)"
if errorlevel 1 goto :missing
call :open_ide
echo [3/3] Checking packages. The first run needs internet and may take a few minutes.
"%VENV_PY%" -m pip install --disable-pip-version-check --only-binary=:all: -r requirements.txt
if errorlevel 1 goto :failed
echo Starting the app. Leave this window open while you test it.
"%VENV_PY%" app.py
if errorlevel 1 goto :failed
popd
exit /b 0

:open_ide
echo [2/3] Opening this folder in PyCharm...
set "IDE="
for %%P in (pycharm64.exe pycharm.exe) do if not defined IDE set "IDE=%%~$PATH:P"
for /d %%D in ("%ProgramFiles%\JetBrains\PyCharm*" "%LocalAppData%\Programs\PyCharm*" "%LocalAppData%\JetBrains\Toolbox\apps\PyCharm*") do (
    if not defined IDE if exist "%%~fD\bin\pycharm64.exe" set "IDE=%%~fD\bin\pycharm64.exe"
)
if defined IDE (
    start "" "%IDE%" "%CD%"
    if not errorlevel 1 exit /b 0
)
for %%S in ("%APPDATA%\Microsoft\Windows\Start Menu\Programs\JetBrains\PyCharm*.lnk" "%ProgramData%\Microsoft\Windows\Start Menu\Programs\JetBrains\PyCharm*.lnk") do (
    if exist "%%~fS" (
        start "" "%%~fS" "%CD%"
        if not errorlevel 1 exit /b 0
    )
)
echo PyCharm was not detected. Open PyCharm and choose File - Open, then select this folder:
echo "%CD%"
start "" explorer.exe "%CD%"
exit /b 0

:missing
call :open_ide
echo Python 3.12 64-bit is recommended. Install it, then try this launcher in a freshly extracted folder.
echo You can also open the included offline demo without installing Python.
goto :stop
:extract
echo Choose Extract All on the ZIP. Run this file from the extracted folder beside app.py.
goto :stop
:failed
echo Setup stopped. Take a screenshot of the lines above this message for troubleshooting.
:stop
pause
exit /b 1
