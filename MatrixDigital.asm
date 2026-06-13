bits 64
default rel

segment .data
    title_0 db "====================================================", 0xd, 0xa, 0
    title_1 db "      MATRIX DIGITAL - VERIFICADOR POTENCIA DE 2    ", 0xd, 0xa, 0
    title_2 db "====================================================", 0xd, 0xa, 0
    
    prompt_N  db 0xd, 0xa, "Digite um numero inteiro para verificar: ", 0
    msg_true  db 0xd, 0xa, ">> RESULTADO: Verdadeiro! O numero e uma potencia de 2.", 0xd, 0xa, 0
    msg_false db 0xd, 0xa, ">> RESULTADO: Falso! O numero NAO e uma potencia de 2.", 0xd, 0xa, 0
    
    format_in db "%d", 0
    K dd 2

segment .bss
    N resd 1

segment .text
global main
extern ExitProcess
extern printf
extern scanf

main:
    push    rbp
    mov     rbp, rsp
    sub     rsp, 32

    lea     rcx, [title_0]
    call    printf
    lea     rcx, [title_1]
    call    printf
    lea     rcx, [title_0]
    call    printf

    lea     rcx, [prompt_N]
    call    printf

    lea     rcx, [format_in]
    lea     rdx, [N]
    call    scanf

    mov     eax, 1

.for:
    cmp     eax, [N]
    ja      .false
    je      .true

    imul    eax, [K]
    jmp     .for

.true:
    lea     rcx, [msg_true]
    jmp     .print

.false:
    lea     rcx, [msg_false]

.print:
    call    printf

    xor     rax, rax
    call    ExitProcess