# Пара 6 — Стек и подпрограммы (NASM, x86-64 SysV AMD64)

Репозиторий содержит:
- **Обязательную практику**: 3 функции (`sum_range`, `triple`, `fib_iter`), пошаговую отладку в GDB и ответ на вопрос с последнего слайда.
- **Домашнее задание (по выбору, на дополнительные баллы к экзамену)**: рекурсивный `fib(n)` и схему состояния стека для `n = 4`.

## Структура проекта

```text
arch-lab-06/
├── README.md
├── Makefile
├── .gitignore
├── docs/
│   ├── gdb_and_question.md      # Инструкция GDB + ответ на вопрос с последнего слайда
│   └── stack_diagram_fib4.md    # Схема стека для fib(4) + глубина рекурсии
└── src/
    ├── prac06.asm               # Практика: sum_range(1,5), triple(7), fib_iter(10)
    └── fib.asm                  # ДЗ: рекурсивный fib(n)
```

## Сборка и запуск

```bash
make all       # сборка prac06 и fib
make run       # запуск обеих программ
make gdb       # запуск GDB с точкой останова на sum_range
```

Ожидаемый вывод:
- `prac06`:
  - `sum_range(1, 5) = 15`
  - `triple(7) = 22`
  - `fib_iter(10) = 55`
- `fib`:
  - `fib(4) = 3`
  - `fib(10) = 55`

## Публикация в GitHub

```bash
git init
git add .
git commit -m "feat: add lab 06 stack, subroutines, GDB notes, and recursive fib"
git branch -M main
git remote add origin <URL_ВАШЕГО_РЕПОЗИТОРИЯ>
git push -u origin main
```
