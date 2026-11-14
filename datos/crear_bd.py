"""Crea la base de práctica empresa.db con el esquema y los datos de Comercial El Guayabo.

Uso:
    python datos/crear_bd.py              crea empresa.db en la raíz del curso
    python datos/crear_bd.py otra/ruta.db crea la base donde le digás

Si la base ya existe, la borra y la crea de nuevo. Así podés volver a empezar
cuando un DELETE o un UPDATE te dejó los datos raros.

Solo usa la biblioteca estándar de Python (sqlite3), no hay que instalar nada.
"""

import pathlib
import sqlite3
import sys

CARPETA = pathlib.Path(__file__).resolve().parent


def crear(destino: pathlib.Path) -> None:
    destino.parent.mkdir(parents=True, exist_ok=True)
    if destino.exists():
        destino.unlink()
    con = sqlite3.connect(destino)
    try:
        for archivo in ("esquema.sql", "datos.sql"):
            con.executescript((CARPETA / archivo).read_text(encoding="utf-8"))
        con.commit()
        tablas = [fila[0] for fila in con.execute(
            "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name")]
        print(f"Listo: {destino}")
        for tabla in tablas:
            total = con.execute(f"SELECT COUNT(*) FROM {tabla}").fetchone()[0]
            print(f"  {tabla:<16} {total:>4} filas")
    finally:
        con.close()


if __name__ == "__main__":
    ruta = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else CARPETA.parent / "empresa.db"
    crear(ruta)
