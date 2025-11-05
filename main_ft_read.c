#include <stdio.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>

ssize_t ft_read(int fd, void *buf, size_t count);

int main(void)
{
	char buffer[100];
	ssize_t ret;
	printf("=== Caso 1: Lectura normal ===\n");
	printf("Escribe algo y pulsa Enter:\n");

	ret = ft_read(0, buffer, sizeof(buffer) -1); //Esto lee desde el teclado

	if (ret == -1)
	{
		perror("ft_read error");
		return 1;
	}

	buffer[ret] = '\0';
	printf("Has escrito: %s\n", buffer);
	printf("ft_read() devolvió: %zd bytes\n", ret);

	printf("=== Caso 2: error forzado ===\n");
	ret = ft_read(-1, buffer, 10);

	if (ret == -1)
	{
		printf("ft_read devolvio -1 (error detectado)\n");
		printf("errno = %d (%s)\n", errno, strerror(errno));
	}
	else
		printf("ft_read devolvió %zd (debería haber fallado)\n", ret);
	return 0;
}