section .text
global ft_read
extern __errno_location

ft_read:
	mov rax, 0 ; ponemos rax a 0 porque el syscall de read es 0
	syscall

	test rax, rax ;comprueba si rax es <0 (error)
	jns .ok ;si no hay signo negativo salta a .ok

	neg rax ;convierte rax a positivo
	mov edi, eax ;pasa eax a edi como arg para errno

	sub rsp, 8 ;alineamos el stack
	call __errno_location wrt ..plt ;obtenemos direccion de errno
	mov dword [rax], edi ; guardamos edi en errno
	add rsp, 8 ;restauramos stack

	mov rax , -1 ; rax = -1 que es lo que devuelve read en caso de error
	ret

.ok:
	ret