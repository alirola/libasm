#include <stdio.h>
#include <string.h>

size_t ft_strlen(const char *s);

int main(void)
{
	const char *str = "Hola mundo";
	
	printf("ft_strlen: %zu\n", ft_strlen(str)); 
	printf("strlen: %zu\n", strlen(str));
	return 0;
}
