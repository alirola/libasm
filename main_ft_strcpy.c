#include <stdio.h>
#include <string.h>

char *ft_strcpy(char *dest, const char *src);

int main(void)
{
	char src[] = "Hola mundo";
	char dest[50];

	ft_strcpy(dest, src);

	printf("src: %s\n", src);
	printf("dest con ft_strcpy: %s\n", dest);

	char dest2[50];
	strcpy(dest2, src);
	printf("dest con strcpy: %s\n", dest2);

	return 0;
}