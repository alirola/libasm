section .text
global ft_strcmp

ft_strcmp:
	xor rcx, rcx ; i = 0

.loop:
	mov al, BYTE [rdi + rcx] ;al = s1[i]
	mov dl, BYTE [rsi + rcx] ;dl = s2[i]
	cmp al, dl ;compara s1[i] con s2[i]
	jne .diff ;si son distintos sale del bucle y se va a .diff
	test al, al ;aqui comprueba si hemos llegado al \0
	je .equal ;aqui si hemos llegado al nulo significa que son iguales por lo que salta a .equal
	inc rcx ;i++
	jmp .loop ; vuelve al principio para repetir el bucle

.diff:
	movzx eax, al ;convierte el "caracter" a un numero entero sin signo y lo almacena en eax
	movzx edx, dl
	sub eax, edx ;resta los numeros enteros y guarda el resultado en eax
	ret

.equal:
	xor eax, eax ;pone eax en 0 ya que son iguales
	ret

