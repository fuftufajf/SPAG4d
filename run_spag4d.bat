@echo off
setlocal EnableExtensions
title SPAG4d Launcher
set "APP_EXIT=0"
set "INSTALL_MARKER=.install-complete"

cd /d "%~dp0"

echo ========================================
echo   SPAG4d - 3DGS Workspace Launcher
echo ========================================
echo.

if not exist "run.bat" goto :missing_run
if not exist "install.bat" goto :missing_install

if not exist "%INSTALL_MARKER%" goto :install_first

if exist ".venv\Scripts\python.exe" goto :run_app
if exist "python_embed\python.exe" goto :run_app

:install_first

echo [INFO] SPAG4d is not installed yet in this folder.
echo [INFO] Starting upstream installer first...
echo.

call "install.bat"
set "APP_EXIT=%ERRORLEVEL%"

if exist ".venv\Scripts\python.exe" goto :run_app
if exist "python_embed\python.exe" goto :run_app

echo.
echo [ERROR] Installation finished but no Python runtime was found.
echo [ERROR] Check the installer output above.
if "%APP_EXIT%"=="0" set "APP_EXIT=1"
goto :end

:run_app
echo.
echo [INFO] Launching SPAG4d...
call "run.bat" %*
set "APP_EXIT=%ERRORLEVEL%"
goto :end

:missing_run
echo.
echo [ERROR] Missing upstream launcher: %CD%\run.bat
set "APP_EXIT=1"
goto :end

:missing_install
echo.
echo [ERROR] Missing upstream installer: %CD%\install.bat
set "APP_EXIT=1"
goto :end

:end
if not "%APP_EXIT%"=="0" (
    echo.
    echo [ERROR] SPAG4d launcher finished with exit code %APP_EXIT%.
    pause
)
endlocal & exit /b %APP_EXIT%
