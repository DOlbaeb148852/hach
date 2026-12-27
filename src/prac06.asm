; Практика (Пара 6): Стек и подпрограммы (SysV AMD64 ABI, Linux)
; Три функции в одном файле:
;   1) sum_range(1, 5) = 15   (параметры в RDI, RSI, возврат в EAX/RAX)
;   2) triple(7) = 22         (f(x) = 3x + 1 через lea + inc)
;   3) fib_iter(10) = 55      (итеративный Фибоначчи)
;
; Сборка:
;   nasm -f elf64 -g -F dwarf src/prac06.asm -o build/prac06.o
;   gcc -no-pie build/prac06.o -o build/prac06
;   ./build/prac06

global main
global sum_range
global triple
global fib_iter
extern printf

section .data
    fmt_sum    db "sum_range(1, 5) = %d", 0x0A, 0
    fmt_triple db "triple(7) = %d", 0x0A, 0
    fmt_fib    db "fib_iter(10) = %d", 0x0A, 0

section .text

; ---------------------------------------------------------------------------
; Задача 1: sum_range(a, b) -> RDI = a, RSI = b, результат в EAX
; ---------------------------------------------------------------------------
sum_range:
    push rbp
    mov rbp, rsp

    xor eax, eax            ; sum = 0
.loop:
    cmp rsi, rdi            ; сравниваем b и a
    jb .done                ; если b < a — выходим
    add eax, edi            ; sum += a
    inc rdi                 ; a++
    jmp .loop
.done:
    pop rbp
    ret

; ---------------------------------------------------------------------------
; Задача 2: triple(x) = 3x + 1 -> RDI = x, результат в EAX
; ---------------------------------------------------------------------------
triple:
    push rbp
    mov rbp, rsp

    lea eax, [rdi + rdi*2]  ; eax = 3 * x
    inc eax                 ; eax = 3 * x + 1

    pop rbp
    ret

; ---------------------------------------------------------------------------
; Задача 3: fib_iter(n) -> RDI = n, результат в EAX
; ---------------------------------------------------------------------------
fib_iter:
    push rbp
    mov rbp, rsp

    cmp edi, 1
    jle .base               ; для n <= 1 возвращаем n

    xor eax, eax            ; prev = 0
    mov ecx, 1              ; curr = 1
    mov edx, 2              ; i = 2
.loop:
    cmp edx, edi
    jg .done
    lea r8d, [eax + ecx]    ; next = prev + curr
    mov eax, ecx            ; prev = curr
    mov ecx, r8d            ; curr = next
    inc edx
    jmp .loop
.done:
    mov eax, ecx
    pop rbp
    ret
.base:
    mov eax, edi
    pop rbp
    ret

; ---------------------------------------------------------------------------
; main: вызов всех трёх функций и вывод через printf
; ---------------------------------------------------------------------------
main:
    push rbp
    mov rbp, rsp

    ; 1) sum_range(1, 5)
    mov rdi, 1
    mov rsi, 5
    call sum_range
    mov esi, eax
    lea rdi, [rel fmt_sum]
    xor eax, eax
    call printf

    ; 2) triple(7)
    mov rdi, 7
    call triple
    mov esi, eax
    lea rdi, [rel fmt_triple]
    xor eax, eax
    call printf

    ; 3) fib_iter(10)
    mov rdi, 10
    call fib_iter
    mov esi, eax
    lea rdi, [rel fmt_fib]
    xor eax, eax
    call printf

    xor eax, eax            ; return 0
    pop rbp
    ret
