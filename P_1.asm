
.model small
.stack 100h

.data

t1 db 13,10,'Enter 1st ticket price: $'
t2 db 13,10,'Enter 2nd ticket price: $'
total db 13,10,'Total ticket price: $'

buffer db 6 dup(?)

.code

main proc

    mov ax, @data
    mov ds, ax

    ; t1 msg
    lea dx, t1
    mov ah, 9h
    int 21h

    xor di, di

ticket_1:

    mov ah, 1
    int 21h

    cmp al, 13
    je second_price

    sub al, 30h
    xor bx, bx
    mov bl, al

    mov ax, di
    mov cx, 10
    mul cx
    add ax, bx
    mov di, ax

    jmp ticket_1


second_price:

    lea dx, t2
    mov ah, 9h
    int 21h

    xor si, si

ticket_2:

    mov ah, 1
    int 21h

    cmp al, 13
    je total_price

    sub al, 30h
    xor bx, bx
    mov bl, al

    mov ax, si
    mov cx, 10
    mul cx
    add ax, bx
    mov si, ax

    jmp ticket_2


total_price:

    add di, si
    mov ax, di

    ; digit counter
    lea bx, buffer+5
    mov cx, 0

store_total:

    xor dx, dx
    mov si, 10
    div si

    push dx
    dec bx
    inc cx

    cmp ax, 0
    jne store_total

    ; total msg
    lea dx, total
    mov ah, 9h
    int 21h

print_total:

    pop dx

    add dl, 30h       ; ASCII conversion added here

    mov ah, 2
    int 21h

    inc bx
    loop print_total

exit:

    mov ah, 4ch
    int 21h

main endp
end main
