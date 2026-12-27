; Домашнее задание (по выбору, на дополнительные баллы к экзамену)
; Задача 1: рекурсивная функция Фибоначчи fib(n) по схеме слайда 10
;           с сохранением callee-saved регистра RBX и базовым случаем n <= 1.
;
; Сборка:
;   nasm -f elf64 -g -F dwarf src/fib.asm -o build/fib.o
;   gcc -no-pie build/fib.o -o build/fib
;   ./build/fib

global main
global fib
extern printf

section .data
    fmt db "fib(%d) = %d", 0x0A, 0

section .text

; int fib(int n) — n в RDI, результат в EAX
fib:
    push rbp
    mov rbp, rsp
    push rbx                ; callee-saved: сохраняем RBX
    push rdi                ; сохраняем n на стеке

    cmp rdi, 1
    jle .base               ; базовый случай: n <= 1 -> EAX = n

    dec rdi                 ; n - 1
    call fib                ; кадр fib(n-1)
    mov ebx, eax            ; сохраняем fib(n-1) в callee-saved RBX

    mov rdi, [rsp]          ; восстанавливаем n с вершины стека
    sub rdi, 2              ; n - 2
    call fib                ; кадр fib(n-2)

    add eax, ebx            ; eax = fib(n-2) + fib(n-1)

    pop rdi
    pop rbx
    pop rbp
    ret

.base:
    mov eax, edi
    pop rdi
    pop rbx
    pop rbp
    ret

main:
    push rbp
    mov rbp, rsp

    ; Проверка для n = 4 (ожидается 3)
    mov rdi, 4
    call fib
    mov esi, 4
    mov edx, eax
    lea rdi, [rel fmt]
    xor eax, eax
    call printf

    ; Проверка для n = 10 (ожидается 55)
    mov rdi, 10
    call fib
    mov esi, 10
    mov edx, eax
    lea rdi, [rel fmt]
    xor eax, eax
    call printf

    xor eax, eax
    pop rbp
    ret
