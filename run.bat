@echo off
REM ===================================================
REM Автоматическая настройка политики выполнения
REM ===================================================
powershell -NoProfile -Command "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"

REM ===================================================
REM Запуск скрипта добавления префиксов
REM ===================================================
set "SCRIPT_PATH=%~dp0add_genre_prefix_recursive.ps1"

if not exist "%SCRIPT_PATH%" (
    echo Ошибка: файл add_genre_prefix_recursive.ps1 не найден!
    pause
    exit /b
)

powershell -NoProfile -ExecutionPolicy RemoteSigned -File "%SCRIPT_PATH%"

goto END

:END
exit
