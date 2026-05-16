@echo off
chcp 1251 >nul
title Titanium Setup Check - EndX133
color 0b
cls

echo ==================================================
echo          TITANIUM SYSTEM READINESS CHECK
echo ==================================================
echo.

:: Readiness variable (1 - ready, 0 - issues found)
set "ready=1"

:: 1. CHECK FOR ADMINISTRATIVE PRIVILEGES
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [ OK ] Administrative Privileges:   ACTIVE
) else (
    echo [FAIL] Administrative Privileges:   MISSING
    set "ready=0"
)

:: 2. CHECK FOR SYSTEM RESTORE SERVICE (VSS)
:: Required for "Emergency Backup 100"
sc query VSS | findstr /I "STATE" | findstr "RUNNING" >nul
if %errorLevel% == 0 (
    echo [ OK ] System Restore Service:     RUNNING
) else (
    sc query VSS >nul 2>&1
    if %errorLevel% == 0 (
        echo [ OK ] System Restore Service:     AVAILABLE
    ) else (
        echo [FAIL] System Restore Service:     DISABLED/MISSING
        set "ready=0"
    )
)

:: 3. CHECK MAIN SCRIPT INTEGRITY
:: ФІКС ТУТ: Змінено назву на правильну з твого білду (з трійкою)
if exist "%~dp03.Titanium anti-7tsp.bat" (
    echo [ OK ] Main Script Integrity:      FOUND
) else (
    echo [FAIL] Main Script Integrity:      NOT FOUND IN FOLDER
    set "ready=0"
)

echo.
echo ==================================================

if "%ready%"=="1" (
    :: Turn green if everything is good
    color 0a
    echo RESULT: SYSTEM READY FOR TESTING
    echo Everything looks good. You can start the repair!
) else (
    :: Turn red if there are errors
    color 0c
    echo RESULT: SYSTEM NOT READY
    echo Please fix the issues marked as [FAIL] above.
)

echo ==================================================
pause