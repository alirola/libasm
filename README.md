# ⚙️ libasm

![Assembly](https://img.shields.io/badge/Assembly-007ACC?style=for-the-badge&logo=asm&logoColor=white)
![NASM](https://img.shields.io/badge/NASM-00599C?style=for-the-badge&logo=linux&logoColor=white)
![x86_64](https://img.shields.io/badge/x86__64-FF6B6B?style=for-the-badge&logo=processor&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

Implementación en ensamblador **x86_64** de funciones estándar de la librería C (`libc`) utilizando **NASM**.  
Proyecto perteneciente al **Common Core de 42**, centrado en el aprendizaje de bajo nivel, la arquitectura del procesador y la integración entre C y Assembly.

---

### 🧩 Descripción

`libasm` es una librería que reimplementa funciones esenciales de la libc en ensamblador NASM (Intel syntax).  
Permite entender cómo se manejan los registros, la memoria, la pila y las llamadas al sistema dentro del flujo de ejecución de un programa en C.

---

### ✨ Funciones Implementadas

| Función | Descripción |
|----------|-------------|
| `ft_strlen` | Calcula la longitud de una cadena de caracteres. |
| `ft_strcpy` | Copia una cadena de caracteres de origen a destino. |
| `ft_strcmp` | Compara dos cadenas de caracteres lexicográficamente. |
| `ft_write` | Llama a la syscall `write()` para escribir en un descriptor de archivo. |
| `ft_read` | Llama a la syscall `read()` para leer desde un descriptor de archivo. |
| `ft_strdup` | Duplica una cadena de caracteres reservando memoria dinámicamente. |

---

### 🛠️ Compilación y Ejecución

#### 🔹 Prerrequisitos
- **NASM** (Netwide Assembler)  
- **gcc** o **clang**  
- **Sistema Linux (x86_64)**  

#### 🔹 Compilación
```bash
# Clonar el repositorio
git clone https://github.com/alirola/libasm.git
cd libasm

# Compilar la librería
make

#Esto generará un archivo libasm.a que podras enlazar con los main en C.

#Compilar un main de prueba
gcc main.c libasm.a -o test
./test
