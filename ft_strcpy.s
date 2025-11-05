section .text
global ft_strcpy ;Esto hace visible la función

ft_strcpy:
	test rsi, rsi	;¿src == NULL?
	jz .done	;si es NULL saltamos a .done porque no hay nada que copiar
	xor rcx, rcx	;i = 0

.copy:
	mov dl, [rsi + rcx]	;dl = src[i]
	mov [rdi + rcx], dl	;dst[i] = dl
	inc rcx	;i++
	test dl, dl ;comprobamos si dl == \0
	jne .copy ;si no es \0 volvemos a .copy y seguimos copiando

.done:
	mov rax, rdi ;copia rdi dentro de rax
	ret 