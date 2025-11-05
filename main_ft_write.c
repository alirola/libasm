#include <stdio.h>
#include <unistd.h>
#include <errno.h>

ssize_t ft_write(int fd, const void *buf, size_t count);

int main(void)
{
	ssize_t ret_sys, ret_ft;

	printf("=== Caso 1: escritura válida ===\n");
	ret_sys = write(1, "write: Hola mundo\n", 18);
	printf("write() devolvió: %zd, errno %d\n\n", ret_sys, errno);

	errno = 0;
	ret_ft = ft_write(1, "ft_write: Hola mundo\n", 21);
	printf("ft_write() devolvió: %zd, errno: %d\n\n", ret_ft, errno);

	printf("=== Caso 2: Descriptor inválido ===\n");
	errno = 0;
	ret_sys = write(-1, "error", 5);
	printf("write() devolvió: %zd, errno: %d\n", ret_sys, errno);

	errno = 0;
	ret_ft = ft_write(-1, "error", 5);
	printf("ft_write() devolvió: %zd, errno %d\n", ret_ft, errno);

	return 0;
}