@echo off
title Mandeep POS — Windows EXE Installer Builder
echo ========================================================
echo   Mandeep Glass ^& Ply POS — Building Windows .EXE
echo ========================================================
echo.

where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERROR] Node.js is not installed on this PC.
    echo Please install Node.js LTS from: https://nodejs.org/
    echo After installing Node.js, double-click this file again.
    echo.
    pause
    exit /b 1
)

echo [1/2] Installing Electron ^& Builder dependencies...
call npm install
if %errorlevel% neq 0 (
    echo [ERROR] npm install failed. Check your internet connection.
    pause
    exit /b 1
)

echo.
echo [2/2] Compiling Windows Setup .EXE ^& Portable .EXE...
call npm run dist
if %errorlevel% neq 0 (
    echo [ERROR] Build failed.
    pause
    exit /b 1
)

echo.
echo ========================================================
echo   SUCCESS! Your .EXE files are inside the "dist" folder:
echo   - Mandeep Glass ^& Ply POS Setup 21.0.0.exe (Installer)
echo   - Mandeep Glass ^& Ply POS 21.0.0.exe (Portable)
echo ========================================================
start "" "%~dp0dist"
pause
