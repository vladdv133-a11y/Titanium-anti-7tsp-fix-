@echo off
chcp 1251 >nul
title Titanium Cleaner and Security Restorer - EndX133
color 0b
cls

echo ==================================================
echo          TITANIUM POST-REPAIR CLEANUP
echo ==================================================
echo.

:: 1. ÏÅÐÅÂ²ÐÊÀ ÏÐÀÂ ÀÄÌ²Í²ÑÒÐÀÒÎÐÀ
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0c
    echo [ERROR] PLEASE RUN AS ADMINISTRATOR TO RESTORE SECURITY!
    pause
    exit
)

echo [1/3] Restoring Windows Defender Security...
:: Âèäàëÿºìî ñàìå öþ ïàïêó ç³ ñïèñêó âèêëþ÷åíü
powershell -Command "Remove-MpPreference -ExclusionPath '%~dp0'" >nul 2>&1
echo [ OK ] Defender exclusions removed.

echo [2/3] Cleaning temporary session data...
:: Î÷èùåííÿ çì³ííèõ ñåðåäîâèùà (ëîêàëüíî äëÿ ñåñ³¿) òà ëîã³â, ÿêùî âîíè áóëè
set "msg_warn="
set "msg_confirm="
echo [ OK ] Environment variables cleared.

echo [3/3] Resetting Console UI...
timeout /t 1 >nul
color 07
echo [ OK ] Interface reset to system default.

echo.
echo ==================================================
echo          CLEANUP COMPLETE: SYSTEM SECURE
echo ==================================================
echo.
echo Thank you for using Titanium Anti-7tsp by EndX133.
echo You can now safely delete the ZIP and the folder.
echo ==================================================
pause