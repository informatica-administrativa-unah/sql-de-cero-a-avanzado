"""Revisa que los archivos quiz.md sigan el formato esperado del curso.

Uso, desde la carpeta del curso:
    python herramientas/revisar_quiz.py        revisa los quizzes de todos los temas
    python herramientas/revisar_quiz.py 05 07  revisa solo esos temas

Reglas que verifica en cada quiz.md existente:
    1. Tiene las secciones "## Antes de empezar", "## Al terminar" y "## Respuestas".
    2. "Antes de empezar" tiene 3 preguntas y "Al terminar" tiene 5 preguntas.
    3. Cada pregunta tiene exactamente las opciones a, b y c.
    4. En "Respuestas", la línea "Antes:" trae 3 letras y "Después:" trae 5, todas entre a y c.
    5. El archivo termina con la nota de que lo armó la comunidad con ayuda de IA.
    6. El archivo teoria.md del mismo tema enlaza a quiz.md.

Solo usa la biblioteca estándar de Python.
"""

import argparse
import pathlib
import re
import sys

RAIZ = pathlib.Path(__file__).resolve().parent.parent
SECCION_RE = re.compile(r"^##\s+(.+?)\s*$", re.M)
PREGUNTA_RE = re.compile(r"^(\d+)\.\s+(.+)$")
OPCION_RE = re.compile(r"^\s*-\s*([a-z])\)\s+\S")
RESPUESTA_ITEM_RE = re.compile(r"\b(\d+)\s+([a-z])\b")
ENLACE_QUIZ_RE = re.compile(r"\[[^\]]+\]\(quiz\.md(?:#[^)]+)?\)")
# Los quizzes actuales no usan una única frase: el tema 02 dice
# "Este quiz lo armó la comunidad..." y el 05 "Quiz armado por la comunidad...".
NOTA_FINAL_RE = re.compile(r"comunidad con ayuda de IA", re.I)

SECCIONES_ESPERADAS = {
    "Antes de empezar": 3,
    "Al terminar": 5,
}


def carpeta_de(tema):
    encontradas = sorted(RAIZ.glob(f"{tema}_*"))
    return encontradas[0] if encontradas else None


def partir_secciones(texto):
    """Devuelve {titulo: contenido} a partir de los encabezados '## Título'."""
    marcas = list(SECCION_RE.finditer(texto))
    secciones = {}
    for i, m in enumerate(marcas):
        titulo = m.group(1).strip()
        fin = marcas[i + 1].start() if i + 1 < len(marcas) else len(texto)
        secciones[titulo] = texto[m.end():fin]
    return secciones


def parsear_preguntas(bloque):
    """Extrae [(numero, [opciones])] de un bloque de sección."""
    preguntas = []
    actual_num = None
    actual_opts = []

    for linea in bloque.splitlines():
        m_preg = PREGUNTA_RE.match(linea)
        if m_preg:
            if actual_num is not None:
                preguntas.append((actual_num, actual_opts))
            actual_num = int(m_preg.group(1))
            actual_opts = []
            continue

        m_opt = OPCION_RE.match(linea)
        if m_opt and actual_num is not None:
            actual_opts.append(m_opt.group(1))

    if actual_num is not None:
        preguntas.append((actual_num, actual_opts))

    return preguntas


def revisar_linea_respuestas(bloque_respuestas, etiqueta, cantidad_esperada, errores, ruta_rel):
    linea_objetivo = None
    for linea in bloque_respuestas.splitlines():
        if linea.strip().startswith(f"{etiqueta}:"):
            linea_objetivo = linea.strip()
            break

    if linea_objetivo is None:
        errores.append(f"{ruta_rel}: falta la línea '{etiqueta}:' en la sección 'Respuestas'.")
        return

    pares = RESPUESTA_ITEM_RE.findall(linea_objetivo)
    if len(pares) != cantidad_esperada:
        errores.append(
            f"{ruta_rel}: '{etiqueta}:' debe tener {cantidad_esperada} respuestas "
            f"(se encontraron {len(pares)})."
        )
        return

    for idx, (num_str, letra) in enumerate(pares, start=1):
        if int(num_str) != idx:
            errores.append(
                f"{ruta_rel}: en '{etiqueta}:' se esperaba la respuesta {idx}, "
                f"pero aparece {num_str}."
            )
        if letra not in ("a", "b", "c"):
            errores.append(
                f"{ruta_rel}: en '{etiqueta}:' pregunta {idx} tiene respuesta '{letra}' "
                f"(debe ser a, b o c)."
            )


def revisar_quiz(carpeta):
    """Revisa quiz.md y teoria.md en la carpeta del tema. Devuelve lista de errores."""
    quiz_path = carpeta / "quiz.md"
    ruta_rel = f"{carpeta.name}/quiz.md"
    texto = quiz_path.read_text(encoding="utf-8")
    errores = []

    secciones = partir_secciones(texto)
    for nombre_sec in ("Antes de empezar", "Al terminar", "Respuestas"):
        if nombre_sec not in secciones:
            errores.append(f"{ruta_rel}: falta la sección '## {nombre_sec}'.")

    for nombre_sec, cant_esperada in SECCIONES_ESPERADAS.items():
        if nombre_sec not in secciones:
            continue
        preguntas = parsear_preguntas(secciones[nombre_sec])
        if len(preguntas) != cant_esperada:
            errores.append(
                f"{ruta_rel}: '{nombre_sec}' debe tener {cant_esperada} preguntas "
                f"(tiene {len(preguntas)})."
            )
        for idx, (num, opts) in enumerate(preguntas, start=1):
            if num != idx:
                errores.append(
                    f"{ruta_rel}: en '{nombre_sec}', la pregunta {idx} está numerada como {num}."
                )
            if opts != ["a", "b", "c"]:
                encontradas = ", ".join(opts) if opts else "ninguna"
                errores.append(
                    f"{ruta_rel}: en '{nombre_sec}', pregunta {num} debe tener exactamente "
                    f"las opciones a, b y c (tiene: {encontradas})."
                )

    if "Respuestas" in secciones:
        bloque_resp = secciones["Respuestas"]
        revisar_linea_respuestas(bloque_resp, "Antes", 3, errores, ruta_rel)
        revisar_linea_respuestas(bloque_resp, "Después", 5, errores, ruta_rel)

    lineas_no_vacias = [l.strip() for l in texto.splitlines() if l.strip()]
    if not lineas_no_vacias or not NOTA_FINAL_RE.search(lineas_no_vacias[-1]):
        errores.append(
            f"{ruta_rel}: el archivo debe terminar con una nota de que "
            "lo armó la comunidad con ayuda de IA."
        )

    teoria_path = carpeta / "teoria.md"
    if not teoria_path.exists():
        errores.append(f"{carpeta.name}/teoria.md: no existe el archivo de teoría del tema.")
    else:
        teoria_texto = teoria_path.read_text(encoding="utf-8")
        if not ENLACE_QUIZ_RE.search(teoria_texto):
            errores.append(f"{carpeta.name}/teoria.md: no enlaza a quiz.md.")

    return errores


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(
        description=__doc__,
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    ap.add_argument(
        "temas",
        nargs="*",
        help="números de tema, por ejemplo 05 07. Sin nada revisa todos",
    )
    a = ap.parse_args()

    temas = [t.zfill(2) for t in a.temas] or sorted(
        {p.name[:2] for p in RAIZ.glob("[0-9][0-9]_*") if p.is_dir()}
    )

    revisados = 0
    con_error = 0
    for tema in temas:
        carpeta = carpeta_de(tema)
        if carpeta is None:
            print(f"No encuentro la carpeta del tema {tema}.")
            con_error += 1
            continue
        quiz_path = carpeta / "quiz.md"
        if not quiz_path.exists():
            continue
        revisados += 1
        errores = revisar_quiz(carpeta)
        if errores:
            con_error += 1
            print(f"\nTema {carpeta.name.replace('_', ' ')}: REVISAR")
            for err in errores:
                print(f"  - {err}")
        else:
            print(f"Tema {carpeta.name.replace('_', ' ')}: BIEN")

    print(f"\nResumen: {revisados - con_error if revisados >= con_error else 0} bien, {con_error} por revisar.")
    if con_error:
        print("Corregí los problemas marcados y volvé a correr este archivo.")
        return 1
    print("Todos los quizzes revisados cumplen el formato.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
