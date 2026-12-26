"""Comprueba que cada resultado del repositorio sale de los datos.

Cada consulta .dax lleva escrito en su cabecera el resultado que da en Power BI.
Aquí se calcula lo mismo con SQL, sobre los CSV, y se comparan los dos. También
se comprueba que cada tabla, columna y medida que nombra la consulta existe en
el proyecto.

    uv run python datos/descargar.py
    uv run python comprobar.py
"""

import re
import sys
from pathlib import Path

import duckdb

RAIZ = Path(__file__).resolve().parent
TABLAS = RAIZ / "proyecto/ventas.SemanticModel/definition/tables"


def modelo() -> tuple[dict[str, set[str]], set[str]]:
    """Las columnas de cada tabla y las medidas que hay en el proyecto."""
    columnas, medidas = {}, set()
    for fichero in TABLAS.glob("*.tmdl"):
        texto = fichero.read_text(encoding="utf-8")
        columnas[fichero.stem] = {a or b for a, b in re.findall(r"^\tcolumn (?:'([^']+)'|(\S+))", texto, re.M)}
        medidas |= {a or b for a, b in re.findall(r"^\tmeasure (?:'([^']+)'|(\S+))", texto, re.M)}
    return columnas, medidas


def numero(texto: str) -> float | str:
    limpio = texto.replace(".", "").replace(",", ".")
    try:
        return float(limpio)
    except ValueError:
        return texto


def resultado_escrito(texto: str) -> list[list]:
    """Las filas de la cabecera, desde la línea RESULTADO y sin los títulos."""
    lineas = texto.split("// RESULTADO\n", 1)[1].splitlines()
    filas = []
    for linea in lineas:
        if not linea.startswith("//"):
            break
        filas.append([numero(celda.strip()) for celda in linea[2:].split("|")])
    return filas[1:]


def iguales(escrito, calculado) -> bool:
    if calculado is None:
        return escrito == ""
    if isinstance(escrito, float):
        margen = 0.00006 if abs(calculado) < 1 else 0.011
        return abs(escrito - float(calculado)) <= margen
    return escrito == str(calculado)


def main() -> int:
    conexion = duckdb.connect()
    conexion.execute(f"SET file_search_path = '{RAIZ}'")
    conexion.execute((RAIZ / "datos/modelo.sql").read_text(encoding="utf-8"))
    columnas, medidas = modelo()
    fallos = []
    consultas = sorted([*RAIZ.glob("dax/*.dax"), *RAIZ.glob("practicas/soluciones/*.dax")])
    for dax in consultas:
        nombre = dax.relative_to(RAIZ)
        texto = dax.read_text(encoding="utf-8")
        codigo = "\n".join(linea for linea in texto.splitlines() if not linea.startswith("//"))
        propias = set(re.findall(r"MEASURE \w+\[([^\]]+)\]", codigo))
        for tabla, columna in re.findall(r"\b(\w+)\[([^\]]+)\]", codigo):
            if columna not in columnas.get(tabla, set()) | propias:
                fallos.append(f"{nombre}: {tabla}[{columna}] no está en el proyecto")
        for medida in re.findall(r"(?<!\w)\[([^\]]+)\]", codigo):
            if medida not in medidas | propias and f'"{medida}"' not in codigo:
                fallos.append(f"{nombre}: la medida [{medida}] no está en el proyecto")
        escritas = resultado_escrito(texto)
        calculadas = conexion.execute(dax.with_suffix(".sql").read_text(encoding="utf-8")).fetchall()
        bien = len(escritas) == len(calculadas) and all(
            len(a) == len(b) and all(map(iguales, a, b)) for a, b in zip(escritas, calculadas)
        )
        if not bien:
            fallos.append(f"{nombre}: el resultado escrito no es el que dan los datos")
        print(f"{'bien' if bien else 'MAL '}  {nombre}")
    print("\n".join(fallos) if fallos else f"{len(consultas)} consultas comprobadas")
    return 1 if fallos else 0


if __name__ == "__main__":
    sys.exit(main())
