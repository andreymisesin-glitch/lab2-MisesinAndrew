@echo off
chcp 65001 >nul
title Главная система моделирования
:menu
cls
echo ========================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo ========================================
echo.
echo 1. Модуль выбора технологий (Chapter 1)
echo 2. Модуль инспекции кода (Chapter 2)
echo 3. Модуль сравнительного анализа (Chapter 3)
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
set /p choice="Ваш выбор: "

if "%choice%"=="1" call chapter1.bat
if "%choice%"=="2" call chapter2.bat
if "%choice%"=="3" call chapter3.bat

if "%choice%"=="4" (
    call chapter1.bat
    call chapter2.bat
    call chapter3.bat
    
    echo Формирование итогового отчета...
    type result1.txt > report.txt
    type result2.txt >> report.txt
    type result3.txt >> report.txt
    
    cls
    echo ========================================
    echo ИТОГОВЫЙ ОТЧЕТ СИСТЕМЫ
    echo ========================================
    echo.
    echo Модуль 1: Рекомендация - 
    type result1.txt
    echo Модуль 2: Уровень ревьюера - 
    type result2.txt
    echo Модуль 3: Победитель - 
    type result3.txt
    echo.
    echo (Все результаты сохранены в файл report.txt)
    pause
)

if "%choice%"=="5" exit
goto menu