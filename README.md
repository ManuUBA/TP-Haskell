# 🔐 Trabajo Práctico – Programación Funcional (Haskell)

Trabajo práctico de **Introducción a la Programación – UBA**  
Primer cuatrimestre de 2024.

## 📌 Descripción

Este proyecto consiste en la implementación de distintos algoritmos de cifrado y descifrado de mensajes utilizando **Haskell**, aplicando conceptos fundamentales de la programación funcional.

El trabajo aborda principalmente dos métodos clásicos de criptografía:

- **Cifrado César:** sustitución de caracteres mediante desplazamientos dentro del alfabeto.
- **Cifrado Vigenère:** cifrado polialfabético que utiliza una clave para determinar el desplazamiento de cada letra.

A través de distintos ejercicios se implementan operaciones sobre caracteres, cadenas de texto y listas de palabras, utilizando recursión, composición de funciones y pattern matching.

## 🧩 Contenido

El trabajo está compuesto por 15 ejercicios:

| Ejercicio | Descripción |
|---|---|
| 1 | Determinar si un carácter es una letra minúscula. |
| 2 | Convertir una letra minúscula a su representación numérica. |
| 3 | Desplazar una letra dentro del alfabeto. |
| 4 | Cifrar un mensaje utilizando el método César. |
| 5 | Descifrar un mensaje mediante el método César. |
| 6 | Cifrar una lista de mensajes con desplazamientos progresivos. |
| 7 | Calcular la frecuencia de aparición de las letras. |
| 8 | Identificar la letra cifrada más frecuente de un mensaje. |
| 9 | Determinar si un mensaje es el resultado del cifrado César de otro. |
| 10 | Encontrar pares de mensajes relacionados mediante cifrado César. |
| 11 | Expandir una clave hasta alcanzar una longitud determinada. |
| 12 | Cifrar un mensaje utilizando el método Vigenère. |
| 13 | Descifrar un mensaje utilizando el método Vigenère. |
| 14 | Encontrar la clave que produce el peor cifrado según una métrica de distancia. |
| 15 | Encontrar combinaciones de palabras y claves que generan un mensaje cifrado determinado. |

## 📁 Estructura del repositorio

```text
TP-Haskell/
│
├── Solucion.hs       # Implementación de los 15 ejercicios
├── test-catedra.hs   # Tests proporcionados por la cátedra
└── README.md         # Documentación del proyecto
```

## ⚙️ Tecnologías utilizadas

- **Haskell:** lenguaje utilizado para implementar las soluciones.
- **GHC (Glasgow Haskell Compiler):** compilador e intérprete de Haskell.
- **GHCi:** entorno interactivo para cargar módulos y probar funciones.

## 🚀 Instalación y ejecución

### 1. Clonar el repositorio

```bash
git clone https://github.com/ManuUBA/TP-Haskell.git
```

### 2. Ingresar al directorio

```bash
cd TP-Haskell
```

### 3. Abrir GHCi

```bash
ghci
```

### 4. Cargar la solución

Desde GHCi, ejecutar:

```haskell
:l Solucion.hs
```

Esto permite utilizar las funciones implementadas e interactuar con ellas directamente.

Por ejemplo:

```haskell
cifrar "hola" 3
```

```haskell
descifrar "krod" 3
```

```haskell
cifrarVigenere "hola" "clave"
```

## 🧪 Tests

El repositorio incluye `test-catedra.hs`, que contiene los tests proporcionados por la cátedra para verificar el funcionamiento de las implementaciones.

Se recomienda ejecutar las pruebas junto con la solución para comprobar los resultados y detectar posibles errores.

## 📚 Conceptos de programación funcional

Durante el desarrollo se trabajan los siguientes conceptos:

- Recursión y definición de casos base.
- Pattern matching.
- Tipos y firmas de funciones.
- Manipulación de listas y cadenas de caracteres.
- Funciones auxiliares y composición.
- Uso de funciones de orden superior.
- Transformación de datos sin modificar estructuras originales.

## 🎓 Contexto académico

**Materia:** Introducción a la Programación  
**Institución:** Universidad de Buenos Aires (UBA)  
**Paradigma:** Programación funcional  
**Lenguaje:** Haskell  
**Período:** Primer cuatrimestre de 2024

---

*Trabajo práctico realizado con fines académicos.*
