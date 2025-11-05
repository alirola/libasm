#include <stdio.h>
#include <string.h>

int ft_strcmp(const char *s1, const char *s2);

int main(void)
{
	const char *s1 = "prueba";
	const char *s2 = "pueba";

	printf("Comparando S1: %s y S2: %s con strcmp\n", s1, s2);
	printf("resultado: %d\n", strcmp(s1, s2));

	printf("Comparando S1: %s y S2: %s con ft_strcmp\n", s1, s2);
	printf("resultado: %d\n", ft_strcmp(s1, s2));
	return 0;
}