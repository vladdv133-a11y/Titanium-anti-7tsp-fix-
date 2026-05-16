@echo off
chcp 1251 >nul
title Titanium anti-7tsp Professional - EndX133
setlocal enabledelayedexpansion
color 0b
cls

:: --- СУВОРА ПЕРЕВІРКА ПРАВ (SYSTEM REQUIREMENT) ---
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0c
    echo ==================================================
    echo [ERROR] ADMINISTRATIVE PRIVILEGES REQUIRED
    echo ==================================================
    echo.
    echo Цей засіб вимагає повного доступу до системних файлів.
    echo Будь ласка, запустіть файл від імені адміністратора.
    echo.
    echo pls open .bat on administrator!!! or program exit
    echo ==================================================
    pause
    exit
)

:language_select
cls
echo ==================================================
echo           SELECT INTERFACE LANGUAGE
echo ==================================================
echo  1. Українська
echo  2. English
echo  3. Русский
echo ==================================================
set /p lang=">>> "

if "%lang%"=="1" (
    set "msg_warn=Цей програмний засіб вносить зміни в системний реєстр. Використовуючи його, ви підтверджуєте повну відмову від претензій до розробника (EndX133) у разі виникнення несправностей."
    set "msg_confirm=Введіть YES для підтвердження ліцензійної угоди: "
    set "msg_exit=Скасування операції..."
    set "msg_backup=Ініціалізація Emergency Backup 100... Зачекайте."
    set "msg_crit=КРИТИЧНА ПОМИЛКА: Ініціюю протокол відновлення системи..."
    set "msg_done=ОПЕРАЦІЮ ЗАВЕРШЕНО: Система стабілізована."
    set "msg_antivirus=Додаю програму у виключення антивірусу..."
    goto disclaimer
)
if "%lang%"=="2" (
    set "msg_warn=This software modifies system files. By proceeding, you accept the full disclaimer and release the developer (EndX133) from any liability."
    set "msg_confirm=Type YES to accept the License Agreement: "
    set "msg_exit=Operation cancelled..."
    set "msg_backup=Initializing Emergency Backup 100... Please wait."
    set "msg_crit=CRITICAL ERROR: Initiating System Restore protocol..."
    set "msg_done=OPERATION COMPLETE: System stabilized."
    set "msg_antivirus=Adding program to antivirus exclusions..."
    goto disclaimer
)
if "%lang%"=="3" (
    set "msg_warn=Данное ПО вносит изменения в систему. Используя его, вы подтверждаете полный отказ от претензий к разработчику (EndX133) при возникновении сбоев."
    set "msg_confirm=Введите YES для подтверждения лицензии: "
    set "msg_exit=Отмена операции..."
    set "msg_backup=Инициализация Emergency Backup 100... Подождите."
    set "msg_crit=КРИТИЧЕСКАЯ ОШИБКА: Запуск протокола восстановления..."
    set "msg_done=ОПЕРАЦИЯ ЗАВЕРШЕНА: Система стабилизирована."
    set "msg_antivirus=Добавляю программу в исключения антивируса..."
    goto disclaimer
)
goto language_select

:disclaimer
cls
color 0e
echo ==================================================
echo               LICENSE AGREEMENT (EULA)
echo ==================================================
echo %msg_warn%
echo ==================================================
echo.
:: ФІКС ТУТ: Викликаємо змінну через знаки оклику, щоб delayed expansion спрацював ідеально
set /p conf="!msg_confirm!"

if /i "%conf%" neq "YES" (
    color 0c
    echo.
    echo %msg_exit%
    timeout /t 3
    exit
)

:: --- ДОДАВАННЯ У ВИКЛЮЧЕННЯ DEFENDER ---
cls
echo [Titanium Log] %msg_antivirus%
powershell -Command "Add-MpPreference -ExclusionPath '%~dp0'" >nul 2>&1
timeout /t 1 >nul

color 0b
:menu
cls
echo ==================================================
echo       Titanium anti-7tsp - EMERGENCY MODE 100
echo ==================================================
echo   1. FULL RECOVERY (Backup 100 + Fix + Surgeon)
echo   2. Icon Fixer (Deep Cache Clean)
echo   3. Association Guard (Registry Repair)
echo   4. Create Manual Restore Point
echo   5. Execute System Restore (rstrui)
echo   6. EXIT
echo ==================================================
echo Software ID: Titanium-Anti-7tsp - Developer: EndX133
echo ==================================================
set /p choice=">>> "

if "%choice%"=="1" goto full
if "%choice%"=="2" goto iconfix
if "%choice%"=="3" goto assoc
if "%choice%"=="4" goto backup
if "%choice%"=="5" start rstrui.exe & goto menu
if "%choice%"=="6" exit
goto menu

:backup
cls
echo %msg_backup%
powershell -Command "Enable-ComputerRestore -Drive 'C:\'" >nul 2>&1
powershell -Command "Checkpoint-Computer -Description 'Emergency Backup 100' -RestorePointType 'MODIFY_SETTINGS'"
if %errorLevel% neq 0 goto CRITICAL_FAIL
echo %msg_done%
pause
goto menu

:full
cls
echo [1/3] %msg_backup%
powershell -Command "Enable-ComputerRestore -Drive 'C:\'" >nul 2>&1
powershell -Command "Checkpoint-Computer -Description 'Emergency Backup 100' -RestorePointType 'MODIFY_SETTINGS'"
if %errorLevel% neq 0 goto CRITICAL_FAIL
echo [2/3] Fixing Icons...
call :icon_logic
echo [3/3] System Surgeon...
call :surgeon_logic
echo %msg_done%
pause
goto menu

:iconfix
call :icon_logic
echo %msg_done%
pause
goto menu

:icon_logic
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 >nul
del /f /s /q "%localappdata%\IconCache.db" >nul 2>&1
del /f /s /q "%localappdata%\Microsoft\Windows\Explorer\*.db" >nul 2>&1
reg add "HKCR\pngfile\DefaultIcon" /ve /t REG_SZ /d "imageres.dll,-71" /f >nul
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\Explorer" /f >nul 2>&1
start explorer.exe
if %errorLevel% neq 0 (
    echo.
    echo %msg_crit%
    start rstrui.exe
    exit
)
goto :eof

:assoc
reg add "HKCR\.png" /ve /t REG_SZ /d "pngfile" /f >nul
reg add "HKCR\.exe" /ve /t REG_SZ /d "exefile" /f >nul
reg add "HKCR\.lnk" /ve /t REG_SZ /d "lnkfile" /f >nul
echo %msg_done%
pause
goto menu

:surgeon_logic
DISM /Online /Cleanup-Image /RestoreHealth
sfc /scannow
if %errorLevel% neq 0 goto CRITICAL_FAIL
goto :eof

:CRITICAL_FAIL
color 0c
cls
echo ==================================================
echo %msg_crit%
echo System state: UNSTABLE
echo ==================================================
timeout /t 5
start rstrui.exe
exit