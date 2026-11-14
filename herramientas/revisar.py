"""Revisa tus ejercicios de SQL comparándolos con las soluciones.

Uso, desde la carpeta del curso:
    python herramientas/revisar.py               revisa los 12 temas
    python herramientas/revisar.py 05 07         revisa solo esos temas
    python herramientas/revisar.py --soluciones  corre las soluciones contra sí mismas (lo usa el repo original)

Cómo funciona:
    1. Crea la base de práctica en memoria con datos/esquema.sql y datos/datos.sql. No toca tu empresa.db.
    2. Lee ejercicios/ejercicios_NN.sql y soluciones/soluciones_NN.sql y los parte por "-- Ejercicio N".
    3. Corre tu respuesta y la solución, ejercicio por ejercicio y en orden, cada una en su propia base.
    4. Compara el último resultado (la última consulta que devuelve filas) y cómo quedó la base.

Reglas de la comparación:
    1. Importan las filas, no el nombre de las columnas: podés usar otros alias.
    2. El orden de las filas solo importa si la solución termina con ORDER BY.
    3. Podés mostrar columnas de más. Si te falta una que la solución muestra, te avisa cuál.
    4. Los decimales se comparan redondeados a 2.
    5. Si un ejercicio te da error, la revisión sigue con la base como la deja la solución,
       así un error no arrastra a los ejercicios siguientes.
    6. Los ejercicios que se responden en un comentario no se revisan solos: compará con la solución.

Solo usa la biblioteca estándar de Python (sqlite3).
"""

import argparse
import itertools
import pathlib
import re
import sqlite3
import sys

RAIZ = pathlib.Path(__file__).resolve().parent.parent
ENCABEZADO = re.compile(r"^--\s*Ejercicio\s+(\d+)\s*$", re.M)
MODO = re.compile(r"^--\s*revisar:\s*(\w+)", re.M)


# Lectura de archivos ---------------------------------------------------------------------------

def partir(texto):
    """Devuelve (preambulo, {numero: bloque}) a partir de los encabezados "-- Ejercicio N"."""
    marcas = list(ENCABEZADO.finditer(texto))
    preambulo = texto[: marcas[0].start()] if marcas else texto
    bloques = {}
    for i, m in enumerate(marcas):
        fin = marcas[i + 1].start() if i + 1 < len(marcas) else len(texto)
        bloques[int(m.group(1))] = texto[m.end():fin]
    return preambulo, bloques


def sin_comentarios(sql):
    return "\n".join(l for l in sql.splitlines() if l.strip() and not l.strip().startswith("--"))


def sentencias(sql):
    actual = ""
    for linea in sql.splitlines(keepends=True):
        actual += linea
        if sqlite3.complete_statement(actual):
            if sin_comentarios(actual).strip():
                yield actual.strip()
            actual = ""
    if sin_comentarios(actual).strip():
        yield actual.strip()


def primera_palabra(sql):
    codigo = sin_comentarios(sql).split()
    return codigo[0].upper() if codigo else ""


def termina_ordenado(sql):
    """True si la consulta tiene ORDER BY afuera de todo paréntesis (no cuenta el de OVER)."""
    texto = re.sub(r"'(?:[^']|'')*'", "''", sin_comentarios(sql))
    nivel = 0
    for i, c in enumerate(texto):
        if c == "(":
            nivel += 1
        elif c == ")":
            nivel -= 1
        elif nivel == 0 and re.match(r"ORDER\s+BY\b", texto[i:], re.I) and (i == 0 or not texto[i - 1].isalnum()):
            return True
    return False


# Ejecución --------------------------------------------------------------------------------------

def base_nueva():
    con = sqlite3.connect(":memory:", isolation_level=None)
    for archivo in ("esquema.sql", "datos.sql"):
        con.executescript((RAIZ / "datos" / archivo).read_text(encoding="utf-8"))
    con.execute("PRAGMA foreign_keys = ON")
    return con


def correr(con, sql):
    """Corre las sentencias y devuelve el último resultado: (columnas, filas, sql) o None."""
    ultimo = None
    for s in sentencias(sql):
        cur = con.execute(s)
        filas = cur.fetchall()
        if cur.description and primera_palabra(s) not in ("CREATE", "ALTER", "DROP"):
            ultimo = ([d[0] for d in cur.description], filas, s)
    return ultimo


def normalizar(valor):
    if isinstance(valor, float):
        return int(valor) if valor.is_integer() else round(valor, 2)
    if isinstance(valor, str):
        # En EXPLAIN QUERY PLAN el nombre del índice es tuyo, lo que importa es que se use.
        return re.sub(r"(INDEX) \w+", r"\1 (tu indice)", valor)
    return valor


def clave(valor):
    return (type(valor).__name__ if valor is not None else "", repr(valor))


def fila_norm(fila):
    return tuple(normalizar(v) for v in fila)


def estado(con):
    """Tablas y vistas con su contenido. Los índices no cuentan, su nombre lo elegís vos."""
    objetos = con.execute(
        "SELECT type, name FROM sqlite_master WHERE type IN ('table', 'view') "
        "AND name NOT LIKE 'sqlite_%' ORDER BY type, name").fetchall()
    tablas = {}
    for tipo, nombre in objetos:
        if tipo != "table":
            continue
        cur = con.execute(f'SELECT * FROM "{nombre}"')
        columnas = [d[0] for d in cur.description]
        orden = sorted(range(len(columnas)), key=lambda i: columnas[i])
        filas = [tuple(normalizar(f[i]) for i in orden) for f in cur.fetchall()]
        tablas[nombre] = (sorted(columnas), sorted(filas, key=lambda f: [clave(v) for v in f]))
    return objetos, tablas


# Comparación ------------------------------------------------------------------------------------

def comparar_resultado(esperado, obtenido, solo_forma=False):
    if obtenido is None:
        return "tu respuesta no devuelve ninguna tabla y la solución termina con una consulta que sí devuelve"
    cols_e, filas_e, sql_e = esperado
    cols_o, filas_o, _ = obtenido
    if len(filas_o) != len(filas_e):
        return f"tu consulta devuelve {len(filas_o)} filas y la solución {len(filas_e)}"
    if solo_forma:
        if len(cols_o) < len(cols_e):
            return f"tu consulta muestra {len(cols_o)} columnas y la solución {len(cols_e)}"
        return None
    filas_e = [fila_norm(f) for f in filas_e]
    filas_o = [fila_norm(f) for f in filas_o]
    col_e = [sorted((f[j] for f in filas_e), key=clave) for j in range(len(cols_e))]
    col_o = [sorted((f[k] for f in filas_o), key=clave) for k in range(len(cols_o))]

    candidatos = []
    for j, nombre in enumerate(cols_e):
        c = [k for k in range(len(cols_o)) if col_o[k] == col_e[j]]
        if not c:
            return (f"no encuentro una columna con los mismos valores que '{nombre}': falta o el cálculo "
                    f"no da igual (la solución muestra: {', '.join(cols_e)})")
        # Primero la columna que se llama igual, después las demás.
        c.sort(key=lambda k: cols_o[k].lower() != nombre.lower())
        candidatos.append(c)

    ordenado = termina_ordenado(sql_e)
    combinaciones = 0
    habia_orden_distinto = False
    for mapa in itertools.product(*candidatos):
        if len(set(mapa)) != len(mapa):
            continue
        combinaciones += 1
        if combinaciones > 2000:
            break
        proyectadas = [tuple(f[k] for k in mapa) for f in filas_o]
        iguales_sin_orden = sorted(proyectadas, key=lambda f: [clave(v) for v in f]) == \
            sorted(filas_e, key=lambda f: [clave(v) for v in f])
        if not ordenado and iguales_sin_orden:
            return None
        if ordenado and proyectadas == filas_e:
            return None
        if ordenado and iguales_sin_orden:
            habia_orden_distinto = True
    if habia_orden_distinto:
        return "las filas están bien, pero el orden no es el que pide el ejercicio (revisá el ORDER BY)"
    return "tus columnas tienen los mismos valores, pero combinados en filas distintas a las de la solución"


def comparar_estado(esperado, obtenido, solo_forma=False):
    obj_e, tablas_e = esperado
    obj_o, tablas_o = obtenido
    faltan = [f"{t} {n}" for t, n in obj_e if (t, n) not in obj_o]
    sobran = [f"{t} {n}" for t, n in obj_o if (t, n) not in obj_e]
    if faltan:
        return f"la base quedó sin: {', '.join(faltan)}"
    if sobran:
        return f"la base quedó con algo que la solución no crea: {', '.join(sobran)}"
    for nombre, (cols_e, filas_e) in tablas_e.items():
        cols_o, filas_o = tablas_o[nombre]
        if cols_o != cols_e:
            return f"la tabla {nombre} quedó con las columnas {', '.join(cols_o)} y se esperaban {', '.join(cols_e)}"
        if len(filas_o) != len(filas_e):
            return f"la tabla {nombre} quedó con {len(filas_o)} filas y con la solución queda con {len(filas_e)}"
        if not solo_forma and filas_o != filas_e:
            distinta = next(f for f in filas_e if f not in filas_o)
            return (f"la tabla {nombre} no quedó igual que con la solución; "
                    f"por ejemplo, falta esta fila: {dict(zip(cols_e, distinta))}")
    return None


# Revisión de un tema ----------------------------------------------------------------------------

def carpeta_de(tema):
    encontradas = sorted(RAIZ.glob(f"{tema}_*"))
    return encontradas[0] if encontradas else None


def revisar_tema(carpeta, usar_soluciones=False):
    num = carpeta.name[:2]
    sol_texto = (carpeta / "soluciones" / f"soluciones_{num}.sql").read_text(encoding="utf-8")
    archivo_estudiante = carpeta / ("soluciones" if usar_soluciones else "ejercicios") / \
        (f"soluciones_{num}.sql" if usar_soluciones else f"ejercicios_{num}.sql")
    est_texto = archivo_estudiante.read_text(encoding="utf-8")
    pre_sol, sol = partir(sol_texto)
    pre_est, est = partir(est_texto)

    base_sol, base_est = base_nueva(), base_nueva()
    correr(base_sol, pre_sol)
    try:
        correr(base_est, pre_est)
    except sqlite3.Error:
        pass

    resultados = []
    for n in sorted(sol):
        bloque_sol = sol[n]
        modo = MODO.search(bloque_sol)
        modo = modo.group(1).lower() if modo else ""
        if not sin_comentarios(bloque_sol).strip() or modo == "escrita":
            resultados.append((n, "escrita", f"se responde en un comentario: compará con soluciones/soluciones_{num}.sql"))
            continue
        res_sol = correr(base_sol, bloque_sol)
        est_sol = estado(base_sol)
        bloque_est = est.get(n, "")
        if not sin_comentarios(bloque_est).strip():
            resultados.append((n, "pendiente", "sin responder"))
            base_sol.backup(base_est)
            continue
        solo_forma = modo == "estructura"
        try:
            res_est = correr(base_est, bloque_est)
            problema = None
            if res_sol is not None:
                problema = comparar_resultado(res_sol, res_est, solo_forma)
            if problema is None:
                problema = comparar_estado(est_sol, estado(base_est), solo_forma)
        except sqlite3.Error as e:
            problema = f"SQLite dio un error: {e}"
        if problema:
            resultados.append((n, "revisar", problema))
            if base_est.in_transaction:
                base_est.execute("ROLLBACK")
            base_sol.backup(base_est)
        else:
            resultados.append((n, "bien", ""))
    base_sol.close()
    base_est.close()
    return resultados


ETIQUETA = {"bien": "BIEN     ", "revisar": "REVISAR  ", "pendiente": "PENDIENTE", "escrita": "A MANO   "}


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("temas", nargs="*", help="números de tema, por ejemplo 05 07. Sin nada revisa todos")
    ap.add_argument("--soluciones", action="store_true", help="usa las soluciones como respuestas")
    a = ap.parse_args()

    temas = [t.zfill(2) for t in a.temas] or sorted({p.name[:2] for p in RAIZ.glob("[0-9][0-9]_*") if p.is_dir()})
    cuenta = {k: 0 for k in ETIQUETA}
    for tema in temas:
        carpeta = carpeta_de(tema)
        if carpeta is None:
            print(f"No encuentro la carpeta del tema {tema}.")
            cuenta["revisar"] += 1
            continue
        print(f"\nTema {carpeta.name.replace('_', ' ')}")
        for n, estado_ej, detalle in revisar_tema(carpeta, a.soluciones):
            cuenta[estado_ej] += 1
            print(f"  Ejercicio {n:<3} {ETIQUETA[estado_ej]} {detalle}".rstrip())

    print(f"\nResumen: {cuenta['bien']} bien, {cuenta['revisar']} por revisar, "
          f"{cuenta['pendiente']} sin responder, {cuenta['escrita']} para revisar a mano.")
    if cuenta["revisar"] or cuenta["pendiente"]:
        print("Corregí los que dicen REVISAR o PENDIENTE y volvé a correr este archivo.")
        return 1
    print("Todo lo que se revisa solo está bien.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
