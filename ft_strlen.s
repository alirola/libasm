section .text
global ft_strlen ;Esto hace visible la funcion

ft_strlen:
	xor rax, rax ;Esto es para inicializar el contador i = 0

.loop:
	cmp BYTE [rdi + rax], 0 ;Esto hace esta comparativa s[i] == '\0'
	je .end ;esto salta al . que yo quiera si lo de arriba se cumple
	inc rax ;incrementa el contador
	jmp .loop ;vuelve a empezar el bucle

.end:
	ret ;esto es un return