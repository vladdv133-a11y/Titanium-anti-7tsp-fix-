@echo off
chcp 1251 >nul
title Titanium System Info
color 0b
cls

echo ==================================================
echo           TITANIUM SYSTEM INFORMATION
echo ==================================================
echo.
echo [ USER: %USERNAME% ]
echo [ OS: ]
systeminfo | findstr /B /C:"OS Name" /C:"OS Version"
echo [ HARDWARE: ]
wmic cpu get name | findstr /V "Name"
echo.
echo ==================================================
echo Developed by EndX133
echo This info helps to troubleshoot 7tsp issues.
echo ==================================================
pause