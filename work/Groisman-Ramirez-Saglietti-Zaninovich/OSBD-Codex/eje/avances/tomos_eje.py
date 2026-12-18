"""Integración y cotejo de los tomos posteriores al III, desde el directorio eje.

python3 -B avances/tomos_eje.py curvas --pdf
python3 -B avances/tomos_eje.py curvas --verificar --pdf

Sólo se leen las versiones de capítulos y dictámenes de avances/. Las rutas
al proyecto vecino son referencias bibliográficas, no entradas del programa.
"""
from hashlib import sha256
from pathlib import Path
from types import SimpleNamespace
import argparse
import importlib.util
import re
import sys
import consolidar_general as uno
import consolidar_forma as dos
import consolidar_observaciones as tres
import verificar_general as controles

BASE = Path(__file__).resolve().parent
CLAVES = {
    'eje':'Vol', 'forma':'Forma', 'observaciones':'Obs',
    'curvas':'Curvas', 'equilibrio':'Equil',
    'muestreo':'Muestreo', 'expansion':'Expansion', 'uniformidad':'Unif', 'corrientes':'Corr',
    'escala':'Escala',
    'pareja':'Pareja',
    'ramas':'Ramas',
    'empalme':'Empalme',
    'calculo':'Calculo',
    'cancelacion':'Cancelacion',
    'orden':'Orden',
    'potencia':'Potencia',
    'frontera':'Frontera',
    'grupos':'Grupos',
    'barreras':'Barreras',
    'pivotes':'Pivotes',
    'matrices':'Matrices',
    'retiros':'Retiros',
}
PLANES = {
    "retiros": (
        ("I", "La pareja de la frontera", [400]),
        ("II", "Dos estimaciones de duración", [401,402]),
        ("III", "Las bandas y el balance de la forma", range(403,406)),
    ),
    "matrices": (
        ("I", "Paso breve y comparación por integrales", range(393,396)),
        ("II", "Una fila y varias columnas", range(396,399)),
        ("III", "Composición en cuatro variables", [399]),
    ),
    "pivotes": (
        ("I", "Retiradas con dos mallas", range(379,381)),
        ("II", "Ventanas, retornos y duración", range(389,392)),
        ("III", "Balance y centros físicos", range(392,393)),
    ),
    "barreras": (
        ("I", "Identificación e intercambio de entradas", range(376,379)),
        ("II", "Dos barreras y una entrada determinista", range(381,385)),
        ("III", "Cortes intermedios y comparación del campo", range(385,389)),
    ),
    "grupos": (
        ("I", "Retirada de visitas y primer balance", range(367,370)),
        ("II", "Parejas y soporte de las omisiones", range(370,373)),
        ("III", "Diferencias por etapas y segundo balance", range(373,376)),
    ),
    "frontera": (
        ("I", "Semilla y entradas sobre la semirrecta", range(360,363)),
        ("II", "La corriente en una fila", range(363,365)),
        ("III", "Inversión del flujo y curvatura", range(365,367)),
    ),
    "potencia": (
        ("I", "Protección de los contactos", range(351,353)),
        ("II", "Renovación y continuación del empalme", range(353,355)),
        ("III", "Transporte y aproximación del perfil", range(355,357)),
        ("IV", "El proceso inverso y el exceso de contacto", range(357,360)),
    ),
    "orden": (
        ("I", "Brechas en una malla ordenada", range(346,347)),
        ("II", "Disjunción y soporte de los tests", range(347,349)),
        ("III", "Duración y resto del centro explícito", range(349,351)),
    ),
    "cancelacion": (
        ("I", "Duración y mallas de la primera línea", range(336,339)),
        ("II", "Grupos y calibración en la raíz alta", range(339,341)),
        ("III", "Extremos variables y anticoncentración", range(341,344)),
        ("IV", "Interacciones y expansión física", range(344,346)),
    ),
    "calculo": (
        ("I", "Potencias para las escalas físicas", range(327,329)),
        ("II", "Inversión de máximos afines", range(329,332)),
        ("III", "Todos los regímenes de crecimiento", range(332,334)),
        ("IV", "Tres semillas y cálculo finito", range(334,336)),
    ),
    "empalme": (
        ("I", "Conflicto entre dos destinos", range(316,319)),
        ("II", "Sustitución común", range(319,322)),
        ("III", "Acoplamiento de las leyes marcadas", range(322,325)),
        ("IV", "Curvatura y teorema del eje", range(325,327)),
    ),
    "ramas": (
        ("I", "Transporte de contactos", range(304,307)),
        ("II", "Colas, ramas y localización", range(307,309)),
        ("III", "Estabilidad en las franjas", range(309,311)),
        ("IV", "Premios y reunión", range(311,313)),
        ("V", "Tramos y coronas temporales", range(313,316)),
    ),
    "pareja": (
        ("I", "Cálculo certificado y pérdida individual", (280,281)),
        ("II", "Dos colas en el último máximo", range(293,297)),
        ("III", "Conteo y asintótica de los puentes", range(297,299)),
        ("IV", "Renovación y primera variación", range(299,303)),
        ("V", "Pareja completa y centro corregido", (303,)),
    ),
    "curvas": (
        ("I", "Acción y trayectorias discretas", range(183,186)),
        ("II", "Estabilidad y convergencia variacional", range(186,191)),
        ("III", "Confluencia y separación", range(191,198)),
        ("IV", "Repulsión y plazos múltiples", range(198,204)),
        ("V", "Ventanas y saltos de las trayectorias", range(204,208)),
    ),
    "equilibrio": (
        ("I", "Forma y coordenadas físicas", range(208,211)),
        ("II", "Horizonte estacionario", range(211,216)),
        ("III", "Momentos y transporte", range(216,221)),
        ("IV", "Contactos, soportes y esperas", range(221,225)),
        ("V", "Presencia en bloques cortos", range(225,231)),
        ("VI", "Eventos microscópicos", range(231,233)),
        ("VII", "Antepasados y bloques ocupados", range(233,238)),
        ("VIII", "Dos cortes y el exponente crítico", range(238,241)),
    ),
    "muestreo": (
        ("I", "Presencia y ley por unidad", range(241,243)),
        ("II", "El modelo libre y las igualdades", range(243,245)),
        ("III", "Cortes y observaciones locales", range(245,247)),
    ),
    "expansion": (
        ("I", "Costos con soportes pequeños", range(248,251)),
        ("II", "Dos mejoras para la forma física", range(251,254)),
        ("III", "Grupos y certificados de error", (259,260,261,267)),
        ("IV", "La redistribución de duraciones", range(262,264)),
        ("V", "El logaritmo individual", range(264,267)),
    ),
    "escala": (
        ("I", "Equilibrio, curvatura y unidades del campo", range(282,286)),
        ("II", "Tramos y compacidad en tiempo físico", range(286,289)),
        ("III", "Identificación de los límites", range(289,291)),
        ("IV", "Tres cartas y la normalización absoluta", range(291,293)),
    ),
    "corrientes": (
        ("I", "Velocidad y momentos preliminares", range(268,272)),
        ("II", "Déficits y bandas de trayectorias", range(272,275)),
        ("III", "Contacto espacial y temporal", range(275,277)),
        ("IV", "De la inserción a la ley browniana", range(277,280)),
    ),
    "uniformidad": (
        ("I", "Perfiles y cartas del campo", (247,)),
        ("II", "El exceso de contacto", range(254,256)),
        ("III", "Inserción y control de edades", range(256,259)),
    ),
}
NAV = {
    "retiros":("Pareja", "Duración", "Balance"),
    "matrices":("Pruebas", "Matrices", "Campo"),
    "pivotes":("Retiradas", "Ventanas", "Balance"),
    "barreras":("Identificación", "Barreras", "Cortes"),
    "grupos":("Retirada", "Parejas", "Etapas"),
    "frontera":("Semilla", "Corriente", "Curvatura"),
    "potencia":("Masa", "Perfil", "Exceso"),
    "orden":("Listas", "Soporte", "Balance"),
    "cancelacion":("Mallas", "Extremos", "Cálculo"),
    "calculo":("Precios", "Franjas", "Programas"),
    "empalme":("Destinos", "Contacto", "Límites"),
    "ramas":("Transporte", "Estabilidad", "Premios"),
    "pareja":("Cálculo", "Puentes", "Pareja"),
    "curvas":("Acción", "Repulsión", "Saltos"),
    "equilibrio":("Horizonte", "Transporte", "Brechas"),
    "muestreo":("Campos", "Renovación", "Cortes"),
    "expansion":("Precios", "Grupos", "Logaritmo"),
    "escala":("Reloj", "Puentes", "Paisaje"),
    "corrientes":("Contacto", "Aristas", "Perfil"),
    "uniformidad":("Perfiles", "Contacto", "Edades"),
}
PREVIOS = {
    'eje': uno, 'forma': dos, 'observaciones': tres,
}
CAMBIOS = {
    238: [("w=v(r)+c\\delta/2,\\qquad","w=v(r)+c\\delta/2,\n$$\n$$")],
    239: [("El paso con presencias anidadas proviene del","Para las dos ventanas anidadas seguimos el argumento del")],
    217: [("Y=h_k(T)-h_0(0)-Tv+rk,\\qquad","Y=h_k(T)-h_0(0)-Tv+rk,\n$$\n$$")],
    223: [("{split}","{aligned}")],
    230: [("{split}","{aligned}")],
    209: [("[184, 185]","[184]\u2013[185]")],
    200: [("p<q\\\\[p,q)","p<q\\\\{}[p,q)")],
    193: [("[07, \u00a71, Sumas de Greene y ley de puentes]","[07, \u00a71] en el apartado sobre sumas de Greene y ley de puentes")],
    199: [("[07, \u00a71 del segundo tomo]","[07, \u00a71] del segundo tomo")],
    206: [("[183, 186, 204]","[183], [186] y [204]")],

    207: [("Usé la idea del cambio", "Se empleó la idea del cambio")],
    229: [(r"en tiempos menores que $\ell$","antes de una unidad de avance")],
    232: [(r"y la contribución hasta $\ell$","y la raíz de las brechas cortas")],
}
REFERENCIAS = {
    "manuscrito_equilibrio":"DFE", "manuscrito_forma":"DFF",
    "manuscrito_unidades":"DFU", "unidades/revision":"DFU",
    "manuscrito_saltos":"DFS", "saltos/revision":"DFS",
}

CAMBIOS[206].append(("Consulté el tomo II, archivo","Se cotejó el tomo II de densidad fija, archivo"))

CAMBIOS.setdefault(243, []).extend([
    ("{d+k\\choose k}{m+k-1\\choose k}", "\\binom{d+k}{k}\\binom{m+k-1}{k}")
])

CAMBIOS.setdefault(244, []).extend([
    ("       \\qquad d_+=T/a^2,", "$$\n$$\n       d_+=T/a^2,")
])

CAMBIOS.setdefault(264, []).extend([
    ("\\tag{1}\\\\", "\\end{split} \\tag{1}\n$$\n$$\n \\begin{split}")
])

CAMBIOS.setdefault(253, []).extend([
    ("  \\qquad\n  a_d=(\\Gamma+u-y/3)/4+\\theta,", "$$\n$$\n  a_d=(\\Gamma+u-y/3)/4+\\theta,")
])

CAMBIOS.setdefault(267, []).extend([
    ("la variante del dictamen de [261, §3],", "la variante de `revision_261.md`, §6, para [261, §3],")
])

CAMBIOS.setdefault(266, []).extend([
    ("el segundo método del dictamen de [264], §§4–6,", "el segundo método para [264] de `revision_264.md`, §§4–6,")
])

CAMBIOS.setdefault(271, []).extend([
    ("Aplicamos (Adelantamientos) de `../avances/auditoria_kpz/prueba/12_secantes.md`, e412e98c7777514d,", "Aplicamos (Adelantamientos) del capítulo `12_secantes.md` de la auditoría de densidad fija, versión e412e98c7777514d,")
])

CAMBIOS.setdefault(275, []).extend([
    ("Seguimos la prueba de (Aristas) de `../avances/auditoria_kpz/prueba/15_aristas.md`, 83f93389ec01586b,", "Seguimos la prueba de (Aristas) del capítulo `15_aristas.md` de la auditoría de densidad fija, versión 83f93389ec01586b,")
])

CAMBIOS.setdefault(276, []).extend([
    ("\\tag{2}\\\\\n   \\boxed{\\displaystyle", "\\end{gathered}\\tag{2}\n$$\n$$\n   \\boxed{\\displaystyle"),
    ("\\tag{3}\n \\end{gathered}", "\\tag{3}")
])

CAMBIOS.setdefault(278, []).extend([
    ("Para (1) adaptamos (Dos-pesos) de `../avances/auditoria_kpz/prueba/16_difusivo.md`, 035086319a91b677,", "Para (1) adaptamos (Dos-pesos) del capítulo `16_difusivo.md` de la auditoría de densidad fija, versión 035086319a91b677,")
])

CAMBIOS.setdefault(290, []).extend([
    ("| 70_interfaces |", "| 70 interfaces |"),
    ("| 71_barreras |", "| 71 barreras |"),
    ("| 72_transicion |", "| 72 transicion |"),
    ("| 73_referencia |", "| 73 referencia |"),
    ("| 75_tubos |", "| 75 tubos |")
])

CAMBIOS.setdefault(282, []).extend([
    ("Adaptamos `../avances/auditoria_kpz/prueba/18_franja.md`,", "Adaptamos los capítulos de la auditoría de densidad fija `18_franja.md`,"),
    ("óptima del equilibrio hacia", "óptima de equilibrio a")
])

CAMBIOS.setdefault(283, []).extend([
    ("Seguimos las pruebas de `../avances/auditoria_kpz/prueba/20_inmovilidad.md`,", "Seguimos los capítulos de la auditoría de densidad fija `20_inmovilidad.md`,")
])

CAMBIOS.setdefault(284, []).extend([
    ("\\qquad L=\\lceil\\rho^{-1/4}\\rceil", "\\quad L=\\lceil\\rho^{-1/4}\\rceil")
])

CAMBIOS.setdefault(292, []).extend([
    ("Las fuentes de este empalme son `../avances/auditoria_kpz/prueba/74_osbd.md`,", "Se usan de la auditoría de densidad fija los capítulos `74_osbd.md`,")
])

CAMBIOS.setdefault(282, []).extend([
    ("consultadas el 14 de diciembre", "consultados el 14 de diciembre")
])

CAMBIOS.setdefault(283, []).extend([
    ("cotejadas el 14 de diciembre", "cotejados el 14 de diciembre")
])

CAMBIOS.setdefault(281, []).extend([
    ("[segundo dictamen](revision_266_variante.md)", "segundo dictamen en `revision_266_variante.md`")
])

CAMBIOS.setdefault(280, []).extend([
    ("```text\npython3 -B avances/verificar_cajas_forma.py\npython3 -B avances/cajas_forma.py 5 2 --grupos --h 1 --fila-max 1 --orden 24\n```", "* `python3 -B avances/verificar_cajas_forma.py`\n* `python3 -B avances/cajas_forma.py 5 2 --grupos --h 1 --fila-max 1 --orden 24`")
])

CAMBIOS.setdefault(281, []).extend([
    ("```text\npython3 -B avances/individual_forma.py 1 4 --control\npython3 -B avances/individual_forma.py 100 1000000 1000000000000000000000000\n```", "* `python3 -B avances/individual_forma.py 1 4 --control`\n* `python3 -B avances/individual_forma.py 100 1000000 1000000000000000000000000`")
])

CAMBIOS.setdefault(280, []).extend([
    ("Para la forma se obtiene $g(5)\\in[6.269777596447,9.472135955000]$. El techo", "Para la forma se obtiene\n$$\n                g(5)\\in[6.269777596447,9.472135955000].\n$$\nEl techo")
])

CAMBIOS.setdefault(301, []).extend([
    ("\\tag{2}\\\\", "\\end{aligned}\\tag{2}\n$$\n$$\n \\begin{aligned}")
])

CAMBIOS.setdefault(280, []).extend([
    ("0.013638705837].\n \\end{aligned}\n$$\nLos pisos de [259] son relevantes para el signo. Para la forma se obtiene\n$$\n                g(5)\\in[6.269777596447,9.472135955000].\n$$\nEl techo libre gana a la malla corta en este ejemplo. El límite inferior mejora el elemental 5. Los controles cortos por sí solos no darían los errores de truncamiento.", "0.013638705837],\\\\\n g(5)&\\in[6.269777596447,9.472135955000].\n \\end{aligned}\n$$\nEl signo usa los pisos de [259]. El techo libre mejora la malla corta y el piso supera 5. El control del truncamiento requiere las cotas analíticas.")
])

CAMBIOS.setdefault(326, []).extend([
    ("Fallo por enunciado. Ensamblado A01–A09 verificado, examen integral de antecedentes en curso |", "Fallo por enunciado, A01–A09 |"),
    ("En 74 se usó la versión actual", "El dictamen verifica el ensamblado A01–A09 y continúa el examen integral de antecedentes. En 74 se usó la versión actual"),
    ("§1, segunda lectura de la implicación de II.31–32 |", "§1, implicación de II.31–32 |"),
    ("Líneas 5–26, parámetros y (Campo-OSBD) |", "5–26, parámetros y (Campo-OSBD) |")
])

CAMBIOS.setdefault(333, []).extend([
    ("^{\\rm diádicos}", "^{\\text{diádicos}}")
])

CAMBIOS.setdefault(341, []).extend([
    ("[auditoría del ahorro, §2](auditoria_coeficiente_ahorro.md)", "la auditoría del ahorro, §2 de `auditoria_coeficiente_ahorro.md`")
])

CAMBIOS.setdefault(345, []).extend([
    ("[balance_345.py](balance_345.py)", "`balance_345.py`")
])

CAMBIOS.setdefault(336, []).extend([
    ("con [152, §2, propiedad 3]", "con la propiedad 3 de [152, §2]")
])

CAMBIOS.setdefault(339, []).extend([
    ("\\boxed{\\begin{split}", "\\boxed{\\begin{aligned}"),
    ("\\end{split}}", "\\end{aligned}}")
])

CAMBIOS.setdefault(350, []).extend([
    ("[balance_350.py](balance_350.py)", "`balance_350.py`")
])

CAMBIOS.setdefault(348, []).extend([
    ("Se preservan [152, §2, propiedades 1–3]", "Se preservan las propiedades 1–3 de [152, §2]")
])

CAMBIOS.setdefault(348, []).extend([
    ("\\boxed{\\begin{split}", "\\boxed{\\begin{aligned}"),
    ("\\end{split}}", "\\end{aligned}}")
])

CAMBIOS.setdefault(350, []).extend([
    (" W_H T_d+q_H H^{-1/3}\n  \\left[", " \\begin{aligned}\n &W_H T_d+q_H H^{-1/3}\n  \\bigg["),
    ("      +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\\right],", "     \\\\\n &\\qquad\\qquad +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\\bigg],"),
    ("    \\qquad T'_e=s_H/e^2.", "    \\qquad T'_e=s_H/e^2.\n \\end{aligned}")
])

CAMBIOS.setdefault(355, []).extend([
    ("\\boxed{\\begin{split}", "\\boxed{\\begin{aligned}"),
    ("\\end{split}}", "\\end{aligned}}")
])

CAMBIOS.setdefault(351, []).extend([
    ("§§1 y 6, revisión y variante para una familia sin cota de volumen", "§§1 y 6, revisión y extensión sin cota de volumen")
])

CAMBIOS.setdefault(367, []).extend([
    ("por [152, §2, propiedades 1–2]", "por las propiedades 1–2 de [152, §2]")
])

CAMBIOS.setdefault(373, []).extend([
    ("como en [248, §3, punto 1]", "como en el punto 1 de [248, §3]")
])

CAMBIOS.setdefault(290, []).extend([
    ("Para todo límite $A$ de [288] el insumo da $A_t f\\stackrel{\\rm ley}=R_t f$ para cada entrada finita del §2. Aplicamos [Dauvergne y Zhang, teorema 1.3](https://arxiv.org/pdf/2412.13032v3#page=5), como en 72. Para tiempos racionales $s\\le t$ tomamos los operadores de $A$ en las entradas de soporte activo racional finito y alturas racionales, usando la identidad a tiempos iguales. Las salidas cumplen la condición de crecimiento de (2) de ese artículo por la cota parabólica de [289, §3] trasladada a cada par racional. Son continuas a duración positiva. Las leyes para cada entrada son las requeridas por estacionariedad y el resultado precedente. Los operadores en intervalos disjuntos son independientes. Si $s\\le u<t$ y $g\\le A_{s,u}f$, la composición y el orden implican $A_{u,t}g\\le A_{s,t}f$. Se conmuta con adición de constantes racionales.\n\nEl teorema representa todos esos operadores simultáneamente por un mismo paisaje. Las entradas de una sola espiga recuperan el núcleo en todas las cuádruplas racionales, lo que identifica la ley continua. Se tiene así (1) por ajuste y unicidad a lo largo de cualquier sucesión.", "Para todo límite $A$ de [288] el insumo da $A_t f\\stackrel{\\rm ley}=R_t f$ para cada entrada finita del §2. Por la objeción O91 a la demostración citada originalmente para la identificación conjunta, usamos los capítulos 376 y 377 del tomo XX. Se dispone ya de núcleos continuos, composición, estacionariedad temporal, independencia entre intervalos y la cota parabólica de [289]. El capítulo 377, §6, aplica el intercambio a la igualdad de cada transición y obtiene las acciones conjuntas del horizonte. Las penalizaciones del capítulo 376, §§3 y 4, recuperan la misma ley de toda lámina y luego del campo continuo. Se tiene así (1) por ajuste y unicidad a lo largo de cualquier sucesión.")
])

CAMBIOS.setdefault(360, []).extend([
    ("## 2. Cotejo de la entrada interior", "## 2. Cotejo de la entrada interior\n\n**Precisión sobre las versiones.** El inventario siguiente corresponde al corte inicial. Tras la objeción O91, para el eje se usa la identificación revisada en [290, §4]. Para la aplicación interior se conservan las verificaciones previas hasta la igualdad de las transiciones individuales y se aplica la sustitución del tomo XX, capítulos 376, §4, y 377, §6. Esa prueba permite prescindir en esta aplicación del último argumento de la caracterización original.")
])

CAMBIOS.setdefault(383, []).extend([
    ("\n                                                                    \\tag{5}\n \\end{aligned}", "\n \\end{aligned} \\tag{5}")
])

CAMBIOS.setdefault(381, []).extend([
    ("V'(p)=1,\\quad \\alpha^3=V''(p)\\Gamma^4/2,\\quad", "V'(p)=1,\\\\\n       \\alpha^3=V''(p)\\Gamma^4/2,\\quad")
])

CAMBIOS.setdefault(290, []).extend([
    ("(Paso), (Losa), (Transición) y caracterización", "(Paso), (Losa), (Transición)"),
    ("verifica la implicación L01–L16 y la referencia R01–R07", "registraba como verificadas L01–L16 y la referencia R01–R07"),
    ("La revisión integral de su aplicación interior estaba abierta.", "La revisión integral de su aplicación interior estaba abierta. En la presente edición usamos el argumento sólo hasta (Transición). La caracterización final de aquel corte se sustituye en el §4.")
])

CAMBIOS.setdefault(390, []).extend([
    ("de [372, §3, punto 3]", "del punto 3 de [372, §3]")
])

CAMBIOS.setdefault(392, []).extend([
    ("W_H T_d+q_H H^{-1/3}\n  \\left[\n    \\frac b{s_m}\\big\\{Q_H(d/s_m)^4+(e/s_m)^4+U_d+U'_e\\big\\}\n      +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\\right],            \\tag{5}", "\\begin{aligned}\n W_H T_d+q_H H^{-1/3}\\Big[&\n    \\frac b{s_m}\\big\\{Q_H(d/s_m)^4+(e/s_m)^4+U_d+U'_e\\big\\}\\\\\n &+T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H\\Big],\n \\end{aligned} \\tag{5}")
])

CAMBIOS.setdefault(399, []).extend([
    ("i_s(x)=\\lfloor\\theta+Ks+\\omega K^{2/3}x\\rfloor,\\qquad", "i_s(x)=\\lfloor\\theta+Ks+\\omega K^{2/3}x\\rfloor,\\\\")
])

CAMBIOS.setdefault(401, []).extend([
    ("\n  s_h=\\sqrt\\ell\\,h^{1/3},\\quad w_h=s_h^2,\\quad\n  q_h=h/\\ell,\\quad b=\\lceil\\ell^\\xi(1+\\sqrt{q_H})\\rceil,\\quad\n  b_0=\\lceil\\ell^\\xi(1+\\sqrt{q_R})\\rceil,\\quad\n  \\theta=b_0/b,\\quad T_d=b s_H/d^2\\le1 .\n", "\n \\begin{gathered}\n  s_h=\\sqrt\\ell\\,h^{1/3},\\quad w_h=s_h^2,\\quad\n  q_h=h/\\ell,\\\\ b=\\lceil\\ell^\\xi(1+\\sqrt{q_H})\\rceil,\\quad\n  b_0=\\lceil\\ell^\\xi(1+\\sqrt{q_R})\\rceil,\\quad\n  \\theta=b_0/b,\\quad T_d=b s_H/d^2\\le1 .\n \\end{gathered}\n")
])

CAMBIOS.setdefault(405, []).extend([
    ("$5/12,-5/6,-3/4,-1/3,-2/3$", "$5/12$, $-5/6$, $-3/4$, $-1/3$ y $-2/3$")
])

def editar(n,s):
    s=re.sub(r'^\*\*\d+ de diciembre de 2026\.\*\*\s*','',s,flags=re.M)
    for origen,nuevo in CAMBIOS.get(n,()):
        assert origen in s,(n,origen)
        s=s.replace(origen,nuevo)
    if n>=247:
        s=re.sub(r'^- ','* ',s,flags=re.M)
        s=re.sub(r'^\*\*\d+ de diciembre de 2026\. Objetivo [AB]\.\*\*\s*','',s,flags=re.M)
    # Las URL relativas al otro manuscrito se vuelven fichas con versión.
    def ficha(m):
        return f"{m[1]} [{REFERENCIAS[m[2]]}]"
    s=re.sub(r'\[([^\]]*)\]\(\.\./\.\./avances/objetivo_2/([a-z_0-9/]+)\.md\)',ficha,s)
    if n>=247:
        for url,clave in [
            ("../../avances/auditoria_kpz/DICTAMEN.md","DFK"),
            *((f"../../avances/auditoria_kpz/{x}.md","DFK") for x in
              ("prueba/72_unicidad","lecturas/horizonte","alternativas/finito_entrada",
               "lecturas/finito_entrada","alternativas/potencia")),
            ("../../ESTADO_ACTUAL.md","DFK"),
            *((f"../../avances/auditoria_kpz/lecturas/{x}.md","DFK") for x in
              ("franja","losa_corta","duplicacion","compacidad","osbd","losa","referencia","browniano")),
            ("revision_285_variante.md","Var"),
            ("../../avances/auditoria_kpz/lecturas/comun.md","DFC"),
            ("../../avances/auditoria_kpz/lecturas/arista_nueva.md","DFA"),
            ("../../avances/prueba_objetivo.md","DFP"),
            ("../../notas/C/OSBD_covarianzas_KPZ.md","C"),
            ("../../notas/F/OSBD_Bernstein_apertura.md","F"),
            ("../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md","DFE"),
            ("../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md","DFF")
        ]:
            s=re.sub(r'\[([^\]]+)\]\('+re.escape(url)+r'\)', lambda m:m[1]+f" [{clave}]",s)
        s=re.sub(r'\[([^\]]+)\]\(revision_(\d+)\.md\)',lambda m:m[1]+f" de {chr(96)}revision_{m[2]}.md{chr(96)}",s)
        s=s.replace("de F [F],", "de la nota [F],")
    if n>=332:
        s=re.sub(r'^\*\*\d+ de diciembre de 2026\. Objetivos? (?:A y B|B y preparación del cálculo de A)\.\*\*\s*','',s,flags=re.M)
    if n>=304:
        s=s.replace("`../avances/auditoria_kpz/prueba/`","la auditoría [DFK]")
        s=s.replace("`../avances/auditoria_kpz/`","[DFK]")
        s=s.replace("`../avances/auditoria_kpz/prueba/","`")
    if n==189:
        a=s.index(r'\begin{split}')
        b=s.index(r'\end{split}',a)
        lineas=s[a+len(r'\begin{split}'):b].strip().split(r'\\')
        assert len(lineas)==2 and all(x.count(r'\tag')==1 for x in lineas)
        s=s[:a]+'\n$$\n$$\n'.join(l.strip().replace('&','') for l in lineas)+s[b+len(r'\end{split}'):]
    s=re.sub(r'(\\tag\{[^}]+\})\s*(\\end\{split\})',r'\n \2 \1',s)
    if n>=268:
        s=re.sub(r'(\\tag\{[^}]+\})\s*(\\end\{(?:aligned|gathered)\})',r'\n \2 \1',s)
    return s

def leer(nombre):
    portada=(BASE/f"portada_{nombre}.md").read_text().strip()
    caps={}
    for _,_,nums in PLANES[nombre]:
        for n in nums:
            p,=BASE.glob(f"{n}_*.md")
            assert n not in caps and (BASE/f"revision_{n}.md").stat().st_size > 200
            titulo,cuerpo=editar(n,p.read_text()).split('\n',1)
            assert titulo.startswith('# ') and '$' not in titulo
            caps[n]=(titulo[2:],cuerpo.strip())
    return portada,caps

def fuentes(nombre):
    anteriores={}
    for k in CLAVES:
        if k==nombre:
            return anteriores
        portada,cap=PREVIOS[k].leer() if k in PREVIOS else leer(k)
        anteriores[CLAVES[k]]=(portada,cap)
    raise ValueError(nombre)

def motor_tipografico(nombre,bib):
    spec=importlib.util.spec_from_file_location("formato_"+nombre, BASE/"consolidar_general.py")
    motor=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(motor)
    motor.NOMBRE="manuscrito_"+nombre
    motor.PARTES=[(p,t,tuple(str(n) for n in ns)) for p,t,ns in PLANES[nombre]]
    motor.NUMEROS=tuple(n for _,_,ns in motor.PARTES for n in ns)
    motor.BIB=bib
    prefijo=motor.TOKEN.pattern.split('|DOV')[0].replace("[2-9][0-9]","[0-9][0-9]")
    motor.TOKEN=re.compile(prefijo+'|'+'|'.join(bib)+r")(?:, [^\]\n$]*)?\])")
    linea=motor.linea
    def con_codigo(s):
        partes=s.split(chr(96))
        assert len(partes)%2==1,s
        def codigo(t):
            assert re.fullmatch(r"[\w ./:(),\-]+",t),t
            return r"{\small\texttt{"+t.replace("--","-{}-").replace("/",r"/\allowbreak{}").replace("_",r"\_\allowbreak{}")+"}}"
        return "".join(linea(t) if i%2==0 else codigo(t) for i,t in enumerate(partes))
    motor.linea=con_codigo
    if nombre in ("expansion","corrientes","escala","pareja","ramas","empalme","calculo","cancelacion","orden","potencia","frontera","grupos","barreras","pivotes","matrices","retiros"):
        def precios(filas):
            datos=[[v.strip() for v in fila.strip("|").split("|")] for fila in filas]
            n=len(datos[0])
            assert n in (3,4) and all(len(f)==n for f in datos)
            cuerpo=[r"\par\medskip\begingroup\centering\footnotesize\setlength{\tabcolsep}{2.5pt}\renewcommand{\arraystretch}{1.25}",
                    r"\begin{tabular*}{\linewidth}{@{\extracolsep{\fill}}l"+"c"*(n-1)+r"@{}}\toprule",
                    " & ".join(r"\textbf{"+con_codigo(v)+"}" for v in datos[0])+r"\\\midrule"]
            cuerpo+=[" & ".join(map(con_codigo,f))+r"\\[.38em]" for f in datos[2:]]
            return "\n".join(cuerpo+[r"\bottomrule\end{tabular*}\par\endgroup\medskip"])
        motor.tabla=precios
    return motor

def producir(nombre,frente,caps,prev):
    bib=tuple(re.findall(r"^\* \*\*\[([A-Za-z]+)\]\*\* ",frente,re.M))
    assert len(set(bib))==len(bib) and set(prev)<=set(bib)
    motor=motor_tipografico(nombre,bib)
    cadenas={str(n):v for n,v in caps.items()}
    md=motor.markdown(frente,cadenas)
    referencias={n:clave for clave,(_,cc) in prev.items() for n in cc}
    assert not set(referencias).intersection(caps)
    motor.NUMEROS=tuple(caps)+tuple(referencias)
    tex=motor.documento(frente,cadenas).replace("#page=",r"\#page=")
    def ref(m):
        n=int(m[1])
        return m[0] if n in caps else r"\hyperlink{bib"+referencias[n]+"}"
    tex=re.sub(r"\\hyperlink\{cap(\d+)\}",ref,tex)
    cab,marca,contenido=tex.partition(r"\begin{document}")
    assert marca
    titulo,bajada=frente.split("\n\n")[:2]
    titulo1,bajada1=prev['Vol'][0].split("\n\n")[:2]
    for a,b in [
        ("consolidar_general.py","tomos_eje.py "+nombre),
        (titulo1[2:],titulo[2:]), (bajada1.strip("*"),bajada.strip("*")),
        ("Modelo y teorema principal","Teoremas"),
        (r"\or\vspace{5mm}\or",r"\or\clearpage\or"),
        (r"{Demostración}","{"+NAV[nombre][0]+"}"),
        (r"{Tasas}","{"+NAV[nombre][1]+"}"),
        (r"{Forma}","{"+NAV[nombre][2]+"}"),
        (r"\fontsize{30}{35}",r"\fontsize{20}{25}" if nombre=="equilibrio" else r"\fontsize{24}{29}"),
    ]:
        assert cab.count(a)==1,(a,cab.count(a))
        cab=cab.replace(a,b,1)
    if nombre in ("muestreo","expansion","uniformidad","corrientes","escala","pareja","ramas","empalme","calculo","cancelacion","orden","potencia","frontera","grupos","barreras","pivotes","matrices","retiros"):
        cab=cab.replace(r"\or\clearpage\or\clearpage\or\clearpage\or\clearpage\or\clearpage\else\clearpage", r"\or\clearpage\or\vspace{5mm}\or\clearpage\or\vspace{5mm}\or\clearpage\or\vspace{5mm}\or\clearpage\else\clearpage")
        cab=cab.replace("{Teoremas}","{Modelo}")
    if nombre=="barreras":
        contenido=contenido.replace(r"\seccion{5. Comparaciones de [377] y [378]}",r"\seccion{5. Comparaciones de \hyperlink{cap377}{[377]} y \hyperlink{cap378}{[378]}}")
    if nombre=="curvas":
        contenido=contenido.replace(r"\seccion{2. Varios desplazamientos en [198]}",r"\seccion{2. Varios desplazamientos en \hyperlink{cap198}{[198]}}")
    if nombre=="equilibrio":
        cab=cab.replace("{Teoremas}","{Modelo}")
        contenido=contenido.replace("\\clearpage\n\n\\grupo{VI}",r"\grupo{VI}")
        contenido=contenido.replace(r"\grupo{V}",r"\clearpage\grupo{V}")
    if nombre in ("expansion","uniformidad","corrientes","escala","pareja","ramas","empalme","calculo","cancelacion","orden","potencia","frontera","grupos","barreras","pivotes","matrices","retiros"):
        cab=cab.replace("4.6em","6.7em")
    if nombre=="expansion":
        cab=cab.replace("{intro6}{Logaritmo}","{intro7}{Logaritmo}")
    if nombre in {"empalme","calculo","cancelacion","orden","potencia","frontera","grupos","barreras","pivotes","matrices","retiros"}:
        cab=cab.replace(r"\ifnum#1=2 \hojaruta",r"\ifnum#1=4 \hojaruta")
        cab=cab.replace(r"\relax\or\clearpage\or\vspace{5mm}\or\clearpage\or\vspace{5mm}\or\clearpage\or\vspace{5mm}",r"\relax\or\vspace{5mm}\or\vspace{5mm}\or\clearpage\or\vspace{5mm}\or\vspace{5mm}\or\vspace{5mm}")
    if nombre=="calculo":
        cab=cab.replace("{intro5}{Franjas}","{intro6}{Franjas}")
        cab=cab.replace("{intro6}{Programas}","{intro7}{Programas}")
    if nombre=="escala":
        cab=cab.replace("{intro3}{Alcances}","{intro3}{Escalas}")
    if nombre=="corrientes":
        cab=cab.replace("{intro3}{Alcances}","{intro3}{Varianza}")
    if nombre=="uniformidad":
        contenido=contenido.replace(r"\seccion{2. Cierre del supremo de [255]}",r"\seccion{2. Cierre del supremo de \hyperlink{cap255}{[255]}}")
    return motor,md,cab+marca+contenido,bib

def verificar(frente,cap,prev,md,tex,bib):
    todo={n:v for n,(_,v) in cap.items()}
    for clave,(ant,cc) in prev.items():
        titulo,subtitulo=ant.split("\n\n")[:2]
        obra=titulo[2:]+". "+subtitulo.strip("*")
        assert r"\ficha{"+clave+r"}{\emph{"+obra+"}" in tex,clave
        assert "* **["+clave+"]** *"+obra+"*" in md,clave
        todo.update({n:v for n,(_,v) in cc.items()})
    tags={n:re.findall(r'\\tag\{([^}]*)\}',v) for n,v in todo.items()}
    secs={n:re.findall(r'^##+ (\d+(?:\.\d+)*)\. ',v,re.M) for n,v in todo.items()}
    patron=re.compile(r'\[(\d{2,3})(?:, ([^\]\n]+))?\]')
    secciones=r'§+(\d+(?:\.\d+)*(?:(?:[–-]| y |, ?)\d+(?:\.\d+)*)*)'
    cantidad=internas=0
    errores=[]
    for n,v in {0:frente,**{n:todo[n] for n in cap}}.items():
        if n:
            assert len(tags[n])==len(set(tags[n])),n
            assert len(secs[n])==len(set(secs[n])),n
            nums=[int(k) for k in tags[n] if k.isdigit()]
            if nums and sorted(nums)!=list(range(1,max(nums)+1)):
                errores.append((n,'sucesión de etiquetas',nums))
        prosa=re.sub(r'\$\$[\s\S]*?\$\$|\$[^$\n]*\$','',v)
        limpio=re.sub(r'\[[^\]]+\]\((?:https:|\.\.)[^)]+\)','',prosa)
        for clave in re.findall(r'\[([a-zA-Z]+)(?:, [^\]\n]*)?\]',limpio):
            if clave not in bib: errores.append((n,clave,'ficha bibliográfica'))
        for c,h in patron.findall(prosa):
            dest=int(c)
            assert dest in todo and f'{dest:02}'==c,(n,c,h)
            cantidad+=1
            internas+=int(dest in cap)
            for x in re.findall(r'\(([\w+.-]+)\)',h):
                if x not in tags[dest]: errores.append((n,c,x,h,'fórmula'))
            for part in re.findall(secciones,h):
                for x in re.split(r'[–-]| y |, ?',part):
                    if x not in secs[dest]: errores.append((n,c,x,h,'sección'))
            if h:
                rest=re.sub(r'\([\w+.-]+\)|'+secciones+'|prueba de|párrafo anterior a','',h)
                if rest.strip(" ,yo–-"):errores.append((n,c,h,rest))
    assert not errores, errores
    separadas=re.findall(r"\$\$\n([\s\S]*?)\n\$\$",md)
    ecuaciones=re.findall(r"\\begin\{equation\*\}\n([\s\S]*?)\n\\end\{equation\*\}",tex)
    assert [x.strip() for x in separadas]==ecuaciones
    assert md.count('$$')==2*len(separadas)
    inline=lambda s:re.findall(r'\$[^$\n]+\$',s.replace('$$',''))
    assert inline(md)==inline(tex)
    gettags=lambda s:re.findall(r"\\tag\{([^}]*)\}",s)
    assert gettags(md)==gettags(tex)
    assert tuple(map(int,re.findall(r"\\entrada\{(\d+)\}",tex)))==tuple(cap)
    assert tuple(re.findall(r"\\ficha\{([A-Za-z]+)\}",tex))==bib
    destinos=set(re.findall(r"\\hyperlink\{([^}]+)\}",tex))
    pendientes=destinos-({f"cap{n}" for n in cap}|{"bib"+x for x in bib}|{f"intro{i}" for i in range(9)})
    assert pendientes=={"cap#1"}, pendientes
    assert len(re.findall("^## ",frente,re.M))==8 and "## Bibliografía" in frente
    print(len(cap),"capítulos,",sum(len(secs[n]) for n in cap),"secciones y subsecciones.")
    print(len(separadas),"fórmulas separadas,",len(inline(tex)),"en línea,",len(gettags(md)),"etiquetas.")
    print(cantidad,"referencias numéricas en prosa,",internas,"en el tomo.")

def main():
    if not __debug__: raise SystemExit("Se requieren las aserciones.")
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("nombre",choices=PLANES)
    ap.add_argument("--pdf",action="store_true")
    ap.add_argument("--verificar",action="store_true")
    args=ap.parse_args()
    nombre=args.nombre
    frente,cap=leer(nombre)
    prev=fuentes(nombre)
    motor,md,tex,bib=producir(nombre,frente,cap,prev)
    verificar(frente,cap,prev,md,tex,bib)
    for sufijo,s in ((".md",md),(".tex",tex)):
        p=BASE/(motor.NOMBRE+sufijo)
        if args.verificar:assert p.read_text()==s,("regenerar",p)
        else:p.write_text(s)
        print(p.name,sha256(s.encode()).hexdigest())
    if args.pdf:
        if not args.verificar:motor.pdf()
        controles.doc=SimpleNamespace(BASE=BASE,NOMBRE=motor.NOMBRE,NUMEROS=tuple(cap))
        controles.pdf()

if __name__=="__main__":main()
