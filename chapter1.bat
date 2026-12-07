@echo off
chcp 65001 >nul
title Модуль 1: Выбор текстового редактора
set score_sublime=0
set score_atom=0
set score_notepad=0

echo ========================================
echo МОДУЛЬ 1: Выбор текстового редактора
echo ========================================
echo.
echo Вопрос 1: Какой у команды бюджет?
echo 1. Строго ограничен (нужно бесплатное)
echo 2. Средний (готовы платить за удобство)
echo 3. Не ограничен
choice /c 123 /n
if errorlevel==3 set /a score_sublime+=10
if errorlevel==2 set /a score_atom+=10
if errorlevel==1 set /a score_notepad+=15

echo.
echo Вопрос 2: Насколько важна кастомизация и плагины?
echo 1. Критически важна (сложные проекты)
echo 2. Средняя (базовые функции)
echo 3. Не важна (просто печатать текст)
choice /c 123 /n
if errorlevel==1 set /a score_sublime+=15
if errorlevel==2 set /a score_atom+=10
if errorlevel==3 set /a score_notepad+=10

echo.
echo Вопрос 3: Опыт команды в разработке?
echo 1. Высокий (любят настраивать всё под себя)
echo 2. Средний
echo 3. Низкий (нужен простой интерфейс)
choice /c 123 /n
if errorlevel==1 set /a score_sublime+=10
if errorlevel==2 set /a score_atom+=10
if errorlevel==3 set /a score_notepad+=15

echo.
echo ========================================
echo РЕКОМЕНДАЦИЯ:
if %score_sublime% gtr %score_atom% if %score_sublime% gtr %score_notepad% (
    echo Вам идеально подходит Sublime Text! Он быстрый и имеет огромное количество плагинов.
    set REC1=Sublime Text
) else if %score_atom% gtr %score_notepad% (
    echo Вам подойдет Atom! Он отлично кастомизируется.
    set REC1=Atom
) else (
    echo Вам подойдет Notepad++! Он простой, легкий и бесплатный.
    set REC1=Notepad++
)
echo ========================================
echo %REC1% > result1.txt
pause