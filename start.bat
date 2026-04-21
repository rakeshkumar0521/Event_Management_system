@echo off
setlocal

:: Get the directory of this script
set "ROOT_DIR=%~dp0"
set "LOCAL_MVN=%ROOT_DIR%maven\apache-maven-3.9.14\bin\mvn.cmd"

echo ==========================================
echo    Starting Eventrix Project
echo ==========================================

:: Check for system-wide mvn
where mvn >nul 2>nul
if %errorlevel% equ 0 (
    set "MVN_COMMAND=mvn"
) else (
    :: Check for local mvn
    if exist "%LOCAL_MVN%" (
        echo [INFO] System Maven not found, using local Maven...
        set "MVN_COMMAND=%LOCAL_MVN%"
    ) else (
        echo [ERROR] Maven not found.
        pause
        exit /b 1
    )
)

:: Check for npm
where npm >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] npm not found. Please install Node.js/npm to start the frontend.
    pause
    exit /b 1
)

:: Start Backend
echo Starting Backend (Spring Boot) in a new window...
start "Backend - Eventrix" cmd /k "cd /d "%ROOT_DIR%backend" && "%MVN_COMMAND%" spring-boot:run"

:: Start Frontend
echo Starting Frontend (Vite/React) in a new window...
start "Frontend - Eventrix" cmd /k "cd /d "%ROOT_DIR%" && npm run dev"

echo.
echo Both services are starting...
echo Check the new windows for progress.
echo.
pause
