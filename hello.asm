;MY FIRST SHIT THING WRITTEN IN ASM (20261227)
.model small
.stack 200h

.data
msg db 'Hello World'; hello world(msg, imm symbol)
len equ $-msg ;“Hello World” -> 11?

.code
start:
	mov ax, @data; should be at the first because the imm(immediate number) num should be firstly put into the ax
	mov ds, ax
	mov ah, 40h; ECHO
	mov cx, len; 11
	mov dx, offset msg
	int 21h; go
	mov ah, 4Ch; quit
	mov al, 00h
	int 21h
end start
