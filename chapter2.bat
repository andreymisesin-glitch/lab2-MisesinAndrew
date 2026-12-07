@echo off
chcp 65001 >nul
title Модуль 2: Инспекция кода (Трекер задач)
set correct=0
set total=3

echo ========================================
echo МОДУЛЬ 2: Инспекция кода
echo ========================================
echo.

echo Фрагмент 1 (создание задачи через API):
echo 1: def create_issue(title, project_id):
echo 2:     token = "secret_token_123"
echo 3:     headers = {"Authorization": token}
echo 4:     return requests.post("api/issues", headers=headers, data={"title": title})
echo.
echo Какой дефект здесь скрыт?
echo 1. Мёртвое присваивание
echo 2. Магическая строка (хардкод токена)
echo 3. Утечка ресурса
choice /c 123 /n
if errorlevel 3 goto f1_wrong
if errorlevel 2 goto f1_correct
if errorlevel 1 goto f1_wrong

:f1_correct
echo Верно! Токен доступа нельзя хранить прямо в коде.
set /a correct+=1
goto f2

:f1_wrong
echo Неверно. Правильный ответ: 2
goto f2

:f2
echo.
echo Фрагмент 2 (получение списка задач):
echo 10: def get_tasks(project):
echo 11:     response = api.get_tasks(project)
echo 12:     tasks = response.json()
echo 13:     return tasks
echo 14:     print("Задачи загружены")
echo.
echo Какой дефект здесь скрыт?
echo 1. Недостижимый код после return
echo 2. Неинициализированная переменная
echo 3. Отсутствие обработки ошибок
choice /c 123 /n
if errorlevel 3 goto f2_wrong
if errorlevel 2 goto f2_wrong
if errorlevel 1 goto f2_correct

:f2_correct
echo Верно! Строка 14 никогда не выполнится.
set /a correct+=1
goto f3

:f2_wrong
echo Неверно. Правильный ответ: 1
goto f3

:f3
echo.
echo Фрагмент 3 (запись лога изменений задачи):
echo 20: def log_issue_change(issue_id, status):
echo 21:     file = open("tracker.log", "a")
echo 22:     file.write(f"Task {issue_id} changed to {status}")
echo.
echo Какой дефект здесь скрыт?
echo 1. Мертвое присваивание
echo 2. Утечка ресурса (файл не закрыт)
echo 3. Магическое число
choice /c 123 /n
if errorlevel 3 goto f3_wrong
if errorlevel 2 goto f3_correct
if errorlevel 1 goto f3_wrong

:f3_correct
echo Верно! Файл открыт, но не закрыт через file.close().
set /a correct+=1
goto report

:f3_wrong
echo Неверно. Правильный ответ: 2
goto report

:report
echo.
echo ========================================
echo ИТОГОВЫЙ ОТЧЕТ:
echo Правильных ответов: %correct% из %total%
set /a percentage=correct*100/total
echo Точность: %percentage%%%
if %percentage% geq 80 (
    echo Уровень: Senior Reviewer
    echo Senior > result2.txt
) else if %percentage% geq 50 (
    echo Уровень: Middle Reviewer
    echo Middle > result2.txt
) else (
    echo Уровень: Junior Reviewer
    echo Junior > result2.txt
)
echo ========================================
pause