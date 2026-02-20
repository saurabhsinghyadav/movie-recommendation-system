@echo off
setlocal EnableExtensions EnableDelayedExpansion

:: Set custom UV cache location
set UV_CACHE_DIR=%TEMP%\uv-cache

:: --------- CONFIGURATION ---------
set "PROJECT_PATH=%~dp0"
set "UV_INSTALL_DIR=%PROJECT_PATH%"

echo ==========================================
echo Movie Recommendation System Setup
echo Installing using uv in: %PROJECT_PATH%
echo ==========================================

:: Install uv if missing
if not exist "%PROJECT_PATH%uv.exe" (
    echo Installing uv into project folder...

    powershell -ExecutionPolicy Bypass -NoProfile ^
      -Command "$env:UV_INSTALL_DIR='%PROJECT_PATH%'; $env:UV_NO_UPDATE_NOTIFICATIONS='1'; irm https://astral.sh/uv/install.ps1 | iex"
) else (
    echo uv.exe already exists. Skipping install.
)

:: ---- CLEANUP ----
echo Cleaning up extra uv binaries (uvx, uvw)...

if exist "%PROJECT_PATH%uvx.exe" del /f /q "%PROJECT_PATH%uvx.exe"
if exist "%PROJECT_PATH%uvw.exe" del /f /q "%PROJECT_PATH%uvw.exe"

:: Verify uv exists before proceeding
if not exist "%PROJECT_PATH%uv.exe" (
    echo.
    echo ERROR: uv.exe was not installed!
    echo Please check your internet connection and try again.
    pause
    exit /b 1
)

:: Create venv if missing
if not exist "%PROJECT_PATH%.venv" (
    echo Creating virtual environment...
    "%PROJECT_PATH%uv.exe" venv --python 3.11
) else (
    echo Virtual environment already exists. Skipping creation.
)

:: Activate venv
echo Activating virtual environment...
call "%PROJECT_PATH%.venv\Scripts\activate.bat"

:: Install dependencies
echo Installing project dependencies...
"%PROJECT_PATH%uv.exe" sync

echo.
echo Using Python:
"%PROJECT_PATH%.venv\Scripts\python.exe" --version
echo.

:: -------- CHECK IF ALL PREPROCESSED FILES EXIST --------
if exist "%PROJECT_PATH%similarity.pkl" (
    if exist "%PROJECT_PATH%movies.pkl" (
        if exist "%PROJECT_PATH%movies_dict.pkl" (
            echo All preprocessed files found. Skipping preprocessing...
            goto RUN_APP
        )
    )
)

echo One or more preprocessed files missing.
echo Starting Data Preprocessing...
"%PROJECT_PATH%.venv\Scripts\python.exe" preprocess.py

:RUN_APP
echo.
echo Launching Movie Recommendation System (Streamlit)...
echo.
"%PROJECT_PATH%.venv\Scripts\streamlit.exe" run app.py

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ App exited with error code %ERRORLEVEL%
    pause
)

endlocal
exit