# 🧠 libasm

![Assembly](https://img.shields.io/badge/Assembly-007ACC?style=for-the-badge&logo=asm&logoColor=white)
![NASM](https://img.shields.io/badge/NASM-00599C?style=for-the-badge&logo=linux&logoColor=white)
![x86_64](https://img.shields.io/badge/x86__64-FF6B6B?style=for-the-badge&logo=processor&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

**Implementación en ensamblador NASM de funciones estándar de la librería C (libc).**  
Proyecto del currículo de **42** cuyo objetivo es comprender a bajo nivel el funcionamiento interno del lenguaje C y la arquitectura del procesador.

---

## 🧩 Descripción

`libasm` es una librería escrita en **ensamblador x86_64 (Intel syntax)** que reimplementa algunas funciones básicas de la libc.  
Este proyecto permite entender en profundidad cómo funcionan las llamadas al sistema, el paso de parámetros, la manipulación de strings y la gestión de memoria a nivel de CPU.

---

## ⚙️ Funciones Implementadas

| Función | Descripción |
|----------|-------------|
| `ft_strlen` | Calcula la longitud de una cadena de caracteres. |
| `ft_strcpy` | Copia una cadena de caracteres de origen a destino. |
| `ft_strcmp` | Compara dos cadenas de caracteres lexicográficamente. |
| `ft_write` | Realiza la llamada al sistema `write()` para escribir en un descriptor de archivo. |
| `ft_read` | Realiza la llamada al sistema `read()` para leer desde un descriptor de archivo. |
| `ft_strdup` | Duplica una cadena de caracteres reservando memoria dinámicamente. |

---

## 🛠️ Compilación y Uso

### 🔹 Prerrequisitos
- **NASM** (Netwide Assembler)
- **gcc** o **clang**
- **Sistema Linux (x86_64)**

### 🔹 Compilación
```bash
# Clona el repositorio
git clone https://github.com/alirola/libasm.git
cd libasm

# Compila la librería
make

#Esto generará un archivo libasm.a que podras enlazar con los main en C.

#Compilar un main de prueba
gcc main.c libasm.a -o test
./test
