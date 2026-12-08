@echo off
setlocal
cd /d "%~dp0"

if not exist "zcryoto\app.py" goto no_source

set "PY=py -3"
%PY% -c "import sys; sys.exit(sys.version_info < (3, 9))" >nul 2>&1
if not errorlevel 1 goto have_python
set "PY=python"
%PY% -c "import sys; sys.exit(sys.version_info < (3, 9))" >nul 2>&1
if errorlevel 1 goto no_python

:have_python
%PY% -c "import tkinter" >nul 2>&1
if errorlevel 1 goto no_tkinter

%PY% -c "import cryptography, PIL" >nul 2>&1
if not errorlevel 1 goto run
echo Installing required packages...
%PY% -m pip install -r requirements.txt
if errorlevel 1 goto no_packages

:run
%PY% run_zcryoto.py
if errorlevel 1 goto crashed
exit /b 0

:no_source
echo The file zcryoto\app.py was not found next to this launcher.
echo Extract the whole ZIP first, and check that the "zcryoto" folder
echo is in the same folder as RUN_ZCryoto.bat.
goto fail

:no_python
echo Python 3.9 or newer was not found.
echo Install it from https://www.python.org/downloads
echo and tick "Add python.exe to PATH" during setup.
goto fail

:no_tkinter
echo Python is installed, but tkinter is missing.
echo Run the Python installer again, choose Modify, and enable "tcl/tk and IDLE".
goto fail

:no_packages
echo Package installation failed. Check your internet connection and the messages above.
goto fail

:crashed
echo.
echo ZCryoto stopped with an error. The details are shown above.

:fail
echo.
pause
exit /b 1
