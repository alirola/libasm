#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *ft_strdup(const char *s);
int ft_strcmp(const char *s1, const char *s2);

int main(void)
{
	const char *original = "Hola mundo";
	char *dup1;
	char *dup2;

	printf("Cadena original: \"%s\"\n", original);

	dup1 = strdup(original);
	dup2 = ft_strdup(original);

	printf("\n--- comparando resultados ---\n");
	printf("strdup: \"%s\" (dir: %p)\n", dup1, (void*)dup1);
	printf("ft_strdup: \"%s\" (dir: %p)\n", dup2, (void*)dup2);

	if (ft_strcmp(dup1, dup2) == 0)
		printf("\n✅ Las cadenas duplicadas son iguales.\n");
	else
		printf("\n❌ Las cadenas duplicadas son distintas.\n");
	
	free(dup1);
	free(dup2);

	printf("\n--- Prueba con NULL ---\n");
	char *null_test = ft_strdup(NULL);
	if (!null_test)
		printf("✅ ft_strdup(NULL) devolvió NULL correctamente.\n");
	else
		printf("❌ ft_strdup(NULL) no devolvió NULL.\n");

	return 0;
}