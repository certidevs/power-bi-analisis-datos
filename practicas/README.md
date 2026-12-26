# Prácticas

Cinco prácticas para resolver en el proyecto [`ventas.pbip`](../proyecto/). Son
distintas de los ejercicios del curso. Puedes escribir las medidas en el informe y
ponerlas en una matriz, o escribir una consulta en la vista de consultas DAX.

Cada una trae una cifra para comprobar tu respuesta. Las soluciones están en
[`soluciones/`](soluciones/), con la tabla completa que debe salir.

| Práctica | Después de | Lo que usas |
|---|---|---|
| 1 | Fundamentos de DAX | `DISTINCTCOUNT` y `DIVIDE` |
| 2 | CALCULATE | Un filtro dentro de una medida |
| 3 | Tabla de fechas | Contar días del calendario |
| 4 | Time intelligence | `SAMEPERIODLASTYEAR` |
| 5 | Transición de contexto | `AVERAGEX`, `FILTER` y una variable |

## 1. De dónde vienen los clientes que más gastan

La columna `captacion` de `Cliente` dice cómo conoció la tienda cada cliente.
Calcula, para cada valor, las ventas, cuántos clientes han comprado y cuánto ha
gastado de media cada uno.

**Comprueba:** los que llegaron por el buscador son 367 y gastan 1.051,06 euros
cada uno.

**Pista:** cuenta los clientes en `Ventas`, no en `Cliente`. En `Cliente` también
están los que nunca han comprado.

## 2. Qué categoría depende más de los descuentos

Calcula qué parte de las ventas de cada categoría se hace en líneas con descuento.

**Comprueba:** en Ropa es el 23,73 % y en Acampada, el 17,20 %.

**Pista:** la misma medida `[Ventas]` va arriba y abajo de la división. Arriba,
con un filtro más.

## 3. ¿Se vende más en fin de semana?

Hay más días laborables que días de fin de semana, así que comparar los totales no
sirve. Calcula cuánto se vende **por día** en cada caso.

**Comprueba:** 1.147,41 euros por día laborable y 1.445,53 en fin de semana.

**Pista:** la tabla `Fecha` tiene una fila por día.

## 4. Los trimestres de 2025

Compara cada trimestre de 2025 con el mismo trimestre de 2024. ¿Cuál creció más?

**Comprueba:** el tercero, un 35,61 %.

**Pista:** usa `Fecha[Trimestre]` en las filas y filtra el año. Si en 2024 el
crecimiento sale en blanco, está bien: no hay datos de 2023.

## 5. Los productos que tiran de su categoría

Cuenta, en cada categoría, cuántos productos venden más que la media de esa misma
categoría.

**Comprueba:** en Electrónica solo es uno de cuatro.

**Pista:** calcula la media antes, en una variable. Si la escribes dentro de
`FILTER`, cada producto se compara consigo mismo y no pasa ninguno.
