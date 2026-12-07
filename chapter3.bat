@echo off
chcp 65001 >nul
title Модуль 3: Сравнительный анализ (WSM)
echo ========================================
echo МОДУЛЬ 3: Сравнительный анализ трекеров
echo ========================================
echo.
echo Назначьте веса критериям (сумма должна быть 100):
set /p w1="Вес критерия 1 (Удобство интерфейса): "
set /p w2="Вес критерия 2 (Гибкость настройки): "
set /p w3="Вес критерия 3 (Стоимость владения): "

set /a total_weight=w1+w2+w3
if %total_weight% neq 100 (
    echo.
    echo ОШИБКА: Сумма весов должна быть равна 100! Вы ввели %total_weight%.
    pause
    exit
)

echo.
echo Оцените альтернативы по шкале 1-5:
echo --- YouTrack ---
set /p y_1="Оценка по критерию 1: "
set /p y_2="Оценка по критерию 2: "
set /p y_3="Оценка по критерию 3: "

echo --- Redmine ---
set /p r_1="Оценка по критерию 1: "
set /p r_2="Оценка по критерию 2: "
set /p r_3="Оценка по критерию 3: "

echo --- Taiga ---
set /p t_1="Оценка по критерию 1: "
set /p t_2="Оценка по критерию 2: "
set /p t_3="Оценка по критерию 3: "

set /a score_y=y_1*w1+y_2*w2+y_3*w3
set /a score_r=r_1*w1+r_2*w2+r_3*w3
set /a score_t=t_1*w1+t_2*w2+t_3*w3

echo.
echo ========================================
echo МАТРИЦА РЕШЕНИЙ
echo ========================================
echo Критерий              ^| Вес ^| YouTrack ^| Redmine ^| Taiga
echo Удобство интерфейса   ^| %w1%  ^| %y_1%      ^| %r_1%    ^| %t_1%
echo Гибкость настройки    ^| %w2%  ^| %y_2%      ^| %r_2%    ^| %t_2%
echo Стоимость владения    ^| %w3%  ^| %y_3%      ^| %r_3%    ^| %t_3%
echo ========================================
echo ИТОГО (взвеш. балл)   ^|      ^| %score_y%     ^| %score_r%    ^| %score_t%
echo ========================================
echo.

if %score_y% gtr %score_r% if %score_y% gtr %score_t% (
    echo ПОБЕДИТЕЛЬ: YouTrack
    echo YouTrack > result3.txt
) else if %score_r% gtr %score_y% if %score_r% gtr %score_t% (
    echo ПОБЕДИТЕЛЬ: Redmine
    echo Redmine > result3.txt
) else if %score_t% gtr %score_y% if %score_t% gtr %score_r% (
    echo ПОБЕДИТЕЛЬ: Taiga
    echo Taiga > result3.txt
) else (
    echo НИЧЬЯ! Несколько систем набрали одинаковое количество баллов.
    echo Nichia > result3.txt
)
pause