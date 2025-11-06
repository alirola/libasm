section .text
global ft_strdup
extern malloc
extern ft_strlen
extern ft_strcpy

ft_strdup:
	test rdi, rdi ;checkea que no sea null
	jz .null ;si es null salta directamente a .null

	push rdi ;guarda la cadena en el stack para no perderla
	call ft_strlen
	inc rax ;i++ para el nulo

	mov rdi, rax ;pone en rdi el strlen calculado en rax
	call malloc wrt ..plt ;malloc para reservar memoria

	test rax, rax ;para comprobar que malloc no ha fallado
	jz .malloc_failed ;si ha fallado salta a .malloc_failed

	mov rdi, rax ;copia el malloc de rax en rdi
	mov rsi, [rsp] ;movemos lo que hicimos push a rsi
	call ft_strcpy ;copia la cadena original en la nueva memoria

	add rsp, 8 ;elimina el valor del stack free()
	ret

.malloc_failed:
	add rsp, 8 ;limpia el stack
	xor rax, rax ;rax = 0
	ret

.null:
	xor rax, rax; rax = 0
	ret

