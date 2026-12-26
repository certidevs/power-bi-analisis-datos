# power-bi-analisis-datos

El proyecto terminado, las consultas DAX y cinco prácticas del curso **Power BI**
de [CertiDevs](https://certidevs.com/itinerarios/data-analytics/), uno de los
cursos de la carrera de Data Analytics.

**No sustituye al curso**: las explicaciones, las capturas y los retos evaluables
están en el campus.

## Cómo empezar

Necesitas Windows y Power BI Desktop, que es gratis. No hace falta saber Git.

1. **Descarga los datos del curso**:
   [brujula.zip](https://files.certidevs.com/downloads/a839300e4624dff4/brujula.zip).
   Descomprímelo en `C:\`, de modo que los ficheros queden en `C:\brujula\datos`.
   Si ya hiciste las primeras lecciones, los tienes ahí.
2. **Descarga este repositorio**: botón verde **Code** y después **Download ZIP**.
   Descomprímelo donde quieras.
3. **Abre `proyecto/ventas.pbip`** con doble clic.
4. **Pulsa Actualizar** en la pestaña **Inicio**. El proyecto se guarda sin datos,
   así que hasta ese momento las páginas salen vacías.

Comprueba que ha ido bien: las ventas suman **900.767,05 euros**.

## Qué hay dentro

| Carpeta | Qué lleva |
|---|---|
| [`proyecto/`](proyecto/) | El modelo de Brújula al acabar el módulo 5, con sus consultas de Power Query, sus relaciones, sus medidas y dos páginas |
| [`dax/`](dax/) | Una consulta por tema de los módulos 4 y 5, con el resultado que tiene que darte |
| [`practicas/`](practicas/) | Cinco prácticas nuevas, distintas de las del curso, con su solución |
| [`temas/`](temas/) | El tema de colores accesible del módulo 6 |
| [`datos/`](datos/) | Lo que usa la comprobación automática. Para trabajar en Power BI no lo necesitas |

### El modelo

| Tabla | Filas | Una fila es |
|---|---|---|
| `Ventas` | 13.109 | una línea de un pedido |
| `Producto` | 36 | un producto |
| `Cliente` | 1.200 | un cliente dado de alta |
| `Fecha` | 731 | un día de 2024 o de 2025 |

`Producto`, `Cliente` y `Fecha` filtran a `Ventas`. Para ver las consultas de
Power Query, pulsa **Transformar datos**: están la limpieza de
`exportacion_pedidos`, el parámetro `CarpetaDatos` y la función `LimpiarFichero`
del módulo 3.

## Ejecutar una consulta DAX

1. Con el proyecto abierto y actualizado, entra en la **vista de consultas DAX**,
   en la barra de la izquierda.
2. Abre una pestaña nueva, pega el contenido de un fichero `.dax` y pulsa
   **Ejecutar**.
3. Compara la tabla que sale con la que hay debajo de `RESULTADO`, en los
   comentarios del fichero.

| Fichero | Qué demuestra |
|---|---|
| [`01-tabla-fechas.dax`](dax/01-tabla-fechas.dax) | La tabla de fechas tiene todos los días de los dos años |
| [`02-direccion-del-filtro.dax`](dax/02-direccion-del-filtro.dax) | Un filtro de producto no llega a los clientes si no cruzas la relación |
| [`03-primeras-medidas.dax`](dax/03-primeras-medidas.dax) | Ventas, pedidos y gasto medio por canal |
| [`04-medida-o-columna.dax`](dax/04-medida-o-columna.dax) | Dividir totales y promediar líneas no da el mismo margen |
| [`05-calculate.dax`](dax/05-calculate.dax) | Qué hacen `CALCULATE`, `KEEPFILTERS` y `REMOVEFILTERS` en cada fila |
| [`06-transicion-de-contexto.dax`](dax/06-transicion-de-contexto.dax) | Una medida dentro de un iterador se calcula fila a fila |
| [`07-meses-de-2025.dax`](dax/07-meses-de-2025.dax) | Año anterior, crecimiento y acumulado |
| [`08-puesto-y-acumulado.dax`](dax/08-puesto-y-acumulado.dax) | `RANKX` y la parte del total que suman los primeros |

Las consultas no cambian el modelo. Si quieres quedarte con una medida de las que
van detrás de `DEFINE`, pulsa **Actualizar modelo: Agregar nueva medida**, encima de
su nombre.

## Usar el tema de colores

En la pestaña **Ver**, despliega los temas, elige **Buscar temas** y abre
`temas/tema-accesible-brujula.json`.

## Cómo sabemos que las cifras son correctas

Junto a cada `.dax` hay un `.sql` que calcula lo mismo sobre los CSV, sin Power BI.
En cada cambio, GitHub ejecuta los dos resultados y los compara. Si quieres
hacerlo en tu equipo, instala [uv](https://docs.astral.sh/uv/) y ejecuta:

```bash
uv run python datos/descargar.py
uv run python comprobar.py
```

Nada de lo que hay aquí cuesta dinero ni necesita una cuenta.
