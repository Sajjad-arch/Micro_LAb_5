
; enter 1st ticket price 34
; enter 2nd ticket price 25
; total ticket price : 59

.model small
.stack 100h

.data

t1 db 13,10,'Enter 1st ticket price $'
t2 db 13,10,'Enter 2nd ticket price $'
total db 13,10,'total ticket price $'

buffer db 6 dup(?)

.code

main proc

    mov ax, @data
    mov ds, ax

    ; t1 msg
    lea dx, t1
    mov ah, 9h
    int 21h

    ; si, di, bx
    ; mov di, 0
    xor di, di       ; di = 0

ticket_1:             ; 1st ticket price input

    mov ah, 1
    int 21h

    ; enter = 13, new line, 2 enter al
    cmp al, 13
    je second_price

    ; else
    ; 25 = 2*10^1 + 5*10^0 = 25
    sub al, 30h       ; decimal convert

    xor bx, bx        ; bx = 0
    mov bl, al        ; decimal base

    mov ax, di
    mov cx, 10
    mul cx            ; multiplier

    add ax, bx        ; ones place + ten place
    mov di, ax        ; multi digit store

    jmp ticket_1


second_price:         ; 2nd ticket price

    ; t2 msg
    lea dx, t2
    mov ah, 9h
    int 21h

    ; mov si, 0
    xor si, si        ; si = 0

ticket_2:             ; 2nd ticket price input

    mov ah, 1
    int 21h

    ; enter = 13, new line, 2 enter al
    cmp al, 13
    je total_price

    ; else
    ; 34 = 3*10^1 + 4*10^0 = 34
    sub al, 30h       ; decimal convert

    xor bx, bx        ; bx = 0
    mov bl, al        ; decimal base

    mov ax, si
    mov cx, 10
    mul cx            ; multiplier

    add ax, bx        ; ones place + ten place
    mov si, ax        ; multi digit store

    jmp ticket_2


total_price:

    add di, si        ; add both ticket prices
    mov ax, di        ; move total into ax

    lea bx, buffer+5  ; buffer load
    mov cx, 0         ; digit counter

store_total:          ; total price

    xor dx, dx        ; dx = 0, memory reset
    mov si, 10
    div si            ; divisor

    ; mov [bx], dl    ; address

    push dx           ; store remainder
    dec bx
    inc cx            ; digit counter increase

    cmp ax, 0
    jne store_total   ; jump if not equal to

    ; total msg
    lea dx, total
    mov ah, 9h
    int 21h

print_total:          ; print total price

    pop dx            ; get remainder

    add dl, 30h       ; decimal to ASCII conversion

    mov ah, 2
    int 21h           ; display character

    inc bx
    loop print_total  ; cx == 0 loop break

exit:

    mov ah, 4ch
    int 21h

main endp
end main
