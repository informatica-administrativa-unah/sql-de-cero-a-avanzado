"""Corre un archivo .sql contra empresa.db y muestra cada resultado como tabla.

Uso:
    python datos/correr.py 02_SELECT_y_WHERE/ejemplos/01_select_basico.sql
    python datos/correr.py mi_consulta.sql --bd otra/ruta.db

Sirve si no tenés DB Browser for SQLite a mano. Separa las sentencias por punto y coma,
así que no pongas ";" dentro de un comentario.
"""

import argparse
import pathlib
import sqlite3
import sys

RAIZ = pathlib.Path(__file__).resolve().parent.parent


def sentencias(texto: str):
    actual = ""
    for linea in texto.splitlines(keepends=True):
        actual += linea
        if sqlite3.complete_statement(actual):
            if actual.strip():
                yield actual.strip()
            actual = ""
    if actual.strip() and not all(l.strip().startswith("--") or not l.strip() for l in actual.splitlines()):
        yield actual.strip()


def mostrar(cursor, limite=50):
    nombres = [d[0] for d in cursor.description]
    filas = cursor.fetchall()
    texto = [[("NULL" if v is None else str(v)) for v in f] for f in filas[:limite]]
    anchos = [max([len(n)] + [len(f[i]) for f in texto]) for i, n in enumerate(nombres)]
    print(" | ".join(n.ljust(a) for n, a in zip(nombres, anchos)))
    print("-+-".join("-" * a for a in anchos))
    for f in texto:
        print(" | ".join(v.ljust(a) for v, a in zip(f, anchos)))
    extra = f" (se muestran {limite})" if len(filas) > limite else ""
    print(f"({len(filas)} {'fila' if len(filas) == 1 else 'filas'}{extra})\n")


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("archivo")
    ap.add_argument("--bd", default=str(RAIZ / "empresa.db"))
    a = ap.parse_args()
    if not pathlib.Path(a.bd).exists():
        sys.exit(f"No encuentro {a.bd}. Primero corré: python datos/crear_bd.py")
    con = sqlite3.connect(a.bd, isolation_level=None)  # cada sentencia se aplica tal cual, como en la consola
    con.execute("PRAGMA foreign_keys = ON")
    for sql in sentencias(pathlib.Path(a.archivo).read_text(encoding="utf-8")):
        cur = con.execute(sql)
        codigo = " ".join(l for l in sql.splitlines() if not l.strip().startswith("--"))
        if codigo.split(None, 1)[0].upper() in ("CREATE", "ALTER", "DROP"):
            # Un ALTER sobre una tabla STRICT devuelve una consulta interna de SQLite que no interesa.
            cur.fetchall()
            print("OK\n")
        elif cur.description:
            mostrar(cur)
        elif cur.rowcount >= 0:
            print(f"OK, filas afectadas: {cur.rowcount}\n")
    con.close()


if __name__ == "__main__":
    main()
