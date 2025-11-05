section .text
global ft_write
extern __errno_location

ft_write:
	mov rax, 1 ; pone rax en 1
	syscall ;hace el syscall de 1 que es el de ft_write

	test rax, rax	;checkea si syscall devuelve error osea <0
	jns .ok ;si no hay error (osea numero negativo) salta a .ok

	neg rax ;convierte el numero negativo del error en positivo
	mov edi, eax ; edi = eax para pasar el valor a errno como arg

	sub rsp, 8 ;es para alinear el stack a 16 bytes que es obligatorio antes de un call
	call __errno_location wrt ..plt ;llama a __errno_location a traves de plt

	mov dword [rax], edi ;escribe el numero de edi en errno
	add rsp, 8 ;restaura el stack

	mov rax, -1 ;rax = -1
	ret

.ok:
	ret