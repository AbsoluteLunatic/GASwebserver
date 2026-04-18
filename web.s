.intel_syntax noprefix
.global _start
_start:

mov rax, 41
mov rsi, 1
mov rdx, 0
mov rdi, 2
syscall


mov rbp, rsp
mov ax, 2
mov [rsp], ax
add rsp, 2
mov ax, 20480
mov [rsp], ax
add rsp, 2
xor eax,eax
mov [rsp], eax
add rsp, 4
xor rax, rax
mov [rsp], rax
mov rsp, rbp

mov rax, 49
mov rdx, 16
mov rdi, 3
mov rsi, rsp
syscall

mov rax, 50
mov rdi, 3
mov rsi, 0
syscall

iter:
mov rax, 43
mov rdx, 0
mov rdi, 3
mov rsi, 0
syscall


mov rax, 57
syscall

cmp rax, 0
jne parent

mov rax, 3
mov rdi, 3
syscall

mov rax, 0
mov rdi, 4
mov rsi, rsp
mov rdx, 1024
syscall

mov rbp, rsp

cmp BYTE PTR [rsp], 'G'
je Get

add rsp, 5
loop:
mov al, [rsp]
cmp al, ' '
je done
inc rsp
jmp loop

done:
mov al, 0
mov BYTE PTR [rsp], al
mov rsp, rbp

add rsp, 5
mov rax, 2
mov rdi, rsp
mov rsi, 1
or rsi, 0x40
mov rdx, 0777
syscall


mov rsp, rbp
add rsp, 1024


mov BYTE PTR [rsp], 'C'
inc rsp
mov BYTE PTR [rsp], 'o'
inc rsp
mov BYTE PTR [rsp], 'n'
inc rsp
mov BYTE PTR [rsp], 't'
inc rsp
mov BYTE PTR [rsp], 'e'
inc rsp
mov BYTE PTR [rsp], 'n'
inc rsp
mov BYTE PTR [rsp], 't'
inc rsp
mov BYTE PTR [rsp], '-'
inc rsp
mov BYTE PTR [rsp], 'L'
inc rsp
mov BYTE PTR [rsp], 'e'
inc rsp
mov BYTE PTR [rsp], 'n'
inc rsp
mov BYTE PTR [rsp], 'g'
inc rsp
mov BYTE PTR [rsp], 't'
inc rsp
mov BYTE PTR [rsp], 'h'
inc rsp
mov BYTE PTR [rsp], ':'
inc rsp
mov BYTE PTR [rsp], ' '


sub rsp, 15
mov rdi, rsp
mov rsp, rbp
mov rsi, rdi
xor rax, rax

loop2:

cmp rax, 16
je done2

mov bl, [rsp]
inc rsp
cmp bl, BYTE PTR [rdi]
jne inequal

inc rdi
inc rax
jmp loop2

inequal:
mov rdi, rsi
xor rax, rax
jmp loop2

done2:
xor rdx, rdx

loop3:
xor rbx, rbx
cmp BYTE PTR [rsp], 13
je done3

mov bl, [rsp]
sub bl, '0'
imul rdx, 10
add dl, bl

inc rsp
jmp loop3

done3:
add rsp, 4
mov rax, 1
mov rdi, 3
mov rsi, rsp
syscall


mov rsp, rbp
jmp both

Get:

add rsp, 4
loopG:
mov al, [rsp]
cmp al, ' '
je doneG
inc rsp
jmp loopG

doneG:
mov al, 0
mov BYTE PTR [rsp], al
mov rsp, rbp


add rsp, 4
mov rax, 2
mov rdi, rsp
mov rsi, 0
syscall

mov rsp, rbp
add rsp, 1024
mov rax, 0
mov rdi, 3
mov rsi, rsp
mov rdx, 1024
syscall

mov rsp, rbp
mov [rsp+2048], rax

both:
mov rax, 3
mov rdi, 3
syscall


mov rsp, rbp
add rsp, 3072
mov BYTE PTR [rsp], 'H'
inc rsp
mov BYTE PTR [rsp], 'T'
inc rsp
mov BYTE PTR [rsp], 'T'
inc rsp
mov BYTE PTR [rsp], 'P'
inc rsp
mov BYTE PTR [rsp], '/'
inc rsp
mov BYTE PTR [rsp], '1'
inc rsp
mov BYTE PTR [rsp], '.'
inc rsp
mov BYTE PTR [rsp], '0'
inc rsp
mov BYTE PTR [rsp], ' '
inc rsp
mov BYTE PTR [rsp], '2'
inc rsp
mov BYTE PTR [rsp], '0'
inc rsp
mov BYTE PTR [rsp], '0'
inc rsp
mov BYTE PTR [rsp], ' '
inc rsp
mov BYTE PTR [rsp], 'O'
inc rsp
mov BYTE PTR [rsp], 'K'
inc rsp
mov BYTE PTR [rsp], 13
inc rsp
mov BYTE PTR [rsp], 10
inc rsp
mov BYTE PTR [rsp], 13
inc rsp
mov BYTE PTR [rsp], 10
inc rsp
mov BYTE PTR [rsp], 0
inc rsp


mov rsp, rbp
add rsp, 3072
mov rax, 1
mov rdx, 19
mov rdi, 4
mov rsi, rsp
syscall


mov rsp, rbp
cmp BYTE PTR [rsp], 'G'
jne nope

add rsp, 1024
mov rax, 1
mov rdi, 4
mov rsi, rsp
mov rdx, [rsp+1024]
syscall

nope:
jmp finish

parent:

mov rax, 3
mov rdi, 4
syscall

jmp iter

finish:

mov rax, 60
mov rdi, 0
syscall