@echo off
chcp 1251 >nul
title Titanium Restore Point Creator
color 0b
cls

echo ==================================================
echo       TITANIUM EMERGENCY RESTORE POINT
echo ==================================================
echo.

:: Перевірка прав адміністратора
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0c
    echo [FAIL] PLEASE RUN AS ADMINISTRATOR!
    pause
    exit
)

echo Creating System Restore Point... please wait...
powershell -Command "Checkpoint-Computer -Description 'Before Titanium Fix' -RestorePointType 'MODIFY_SETTINGS'" >nul 2>&1

if %errorLevel% == 0 (
    color 0a
    echo [ OK ] Restore Point created successfully!
    echo Now you are 100%% safe to run Titanium Fix.
) else (
    color 0c
    echo [FAIL] Could not create Restore Point. 
    echo Make sure System Protection is ENABLED in Windows settings.
)

echo.
echo ==================================================
echo Developed by EndX133
echo ==================================================
pause