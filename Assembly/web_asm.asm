section .data
    response db "HTTP/1.1 200 OK",13,10,"Content-Type: text/html",13,10,"Content-Length: 255",13,10,13,10,"<!DOCTYPE html><html><head><title>Assembly</title></head><body style='background-color:blue;color:white;'><h1>Assembly</h1><button onclick=",34,"alert('¡Hola desde Assembly!')",34,">Saludar</button></body></html>"
    response_len equ $ - response
    sockaddr_in db 2,0, 0x1f,0x90, 0,0,0,0, 0,0,0,0,0,0,0,0  ; AF_INET, port 8080, INADDR_ANY
section .text
    global _start
_start:
    mov rax, 41
    mov rdi, 2
    mov rsi, 1
    mov rdx, 0
    syscall
    cmp rax, 0
    jl error
    mov r12, rax

    mov rax, 49
    mov rdi, r12
    mov rsi, sockaddr_in
    mov rdx, 16
    syscall
    cmp rax, 0
    jl error

    mov rax, 50
    mov rdi, r12
    mov rsi, 1
    syscall
    cmp rax, 0
    jl error

    mov rax, 43
    mov rdi, r12
    mov rsi, 0
    mov rdx, 0
    syscall
    cmp rax, 0
    jl error
    mov r13, rax

    mov rax, 1
    mov rdi, r13
    mov rsi, response
    mov rdx, response_len
    syscall

    mov rax, 3
    mov rdi, r13
    syscall
    mov rax, 3
    mov rdi, r12
    syscall

    mov rax, 60
    mov rdi, 0
    syscall

error:
    mov rax, 60
    mov rdi, 1
    syscall
