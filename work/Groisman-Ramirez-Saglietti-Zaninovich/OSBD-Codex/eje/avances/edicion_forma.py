"""Edición del tomo de la forma. Los originales se conservan íntegros.

Los ajustes de alcance proceden de las auditorías de coeficiente y pendiente.
Se mantienen los números locales con dos cifras y los de la primera parte.
"""
from pathlib import Path
import re

BASE = Path(__file__).resolve().parent
CAMBIOS = {
    1: [
        ("[34, (Dur), (Sep), (AC1), (SP)], [T, (MC)] para el perfil libre, el remuestreo del puente de [34, §§4 y 6.1]",
         "(Dur), (Sep), (AC1) y (SP) de [08, §§2–5], [07, (MC3)] para el perfil libre, el remuestreo de [08, §4]"),
        (r"El óptimo $P_*$ con cruce de $U$ fuera de $J_I$",
         r"El óptimo $P_*$ que atraviesa $U$ **enteramente fuera** de $J_I$"),
    ],
    2: [
        (r"mínimo costo del injerto entre dos marcas canónicas",
         r"mínimo costo del injerto que **visita $r$** entre dos marcas canónicas"),
        (r"[T, (B)] cuesta $\le K\delta^{1+\theta_0}$ con $0<\theta_0<1/2$, pues el déficit es cero y $\delta^{3/2}h$ crece como potencia.",
         r"[07, (B3)] cuesta $\le K\delta^{1+\theta_0}$ con $\theta_0=1/8$, pues el déficit es cero y la malla tiene la anchura logarítmica de ese resultado."),
        ("[34, (Dur), (Sep), (SP), (AC1)]", "[08, §§2–5] para (Dur), (Sep), (SP) y (AC1)"),
        ("[T, (B)] para un intervalo interior", "[07, (B3)] para un intervalo interior"),
    ],
    3: [
        ("Esto elimina el recurso a los apéndices de [Esc] en [P, Teo. 12] para esta constante.",
         "Este cálculo determina directamente la constante de [P, Teo. 12]."),
    ],
    4: [
        ("Las dos operaciones variacionales son no expansivas.",
         r"Las dos operaciones variacionales sucesivas son no expansivas. Para la diferencia completa $G_l$ el error al perturbar la entrada en $B_H$ es a lo sumo $2B_H$."),
        ("con la corrección a [P, Lema 6].",
         r"con la corrección a [P, Lema 6]. En particular no se usa que $J=P-T$ crezca entre saltos de $N$. En la palabra de filas $333211332$ se omite la fila $2$ y $s$ es la primera marca de $3$. La lectura futura es $P,P,N,Q,Q,P,P,N$. Se tiene $J=1$ en los dos saltos de $N$ y $J=0$ entre ellos. Desde un instante $u_0$ hasta el siguiente salto de $N$ sin incluir éste, $T(u)=\max(T(u_0),Q(u))$, lo que justifica la propagación de la supervivencia usada arriba."),
        ("[34, (Dur), (Sep), (SP), (AC1)]", "[08, §§2–5] para (Dur), (Sep), (SP) y (AC1)"),
        ("la regularidad y repulsión de las dos primeras líneas del libre de [M], [R], [T]",
         "la regularidad y repulsión de las dos primeras líneas del libre de [07, §§1 y 3] y [113, (1)–(2)]"),
    ],
    5: [
        (", como se detalla en [revisión de 05, §5](revision_05.md)", ", como se detalla en [08, §5]"),
    ],
    6: [
        ("como se precisa en §6.", "por [07, (B3)]."),
        ("# Un costo local realizable y el campo completo","# Costo local realizable y comparación bilateral"),
        ("La convergencia del libre es una entrada separada. La revisión de los insumos geométricos se especifica en §6.",
         "Retenemos la comparación de visitas completas que se usa en [114, §1] y [115, §2]. La deducción de la ley y del campo con centros explícitos se hace por [59] en el capítulo [137]."),
    ],
    7: [
        ("La única entrada de límite de líneas aquí es la de [R, §2, prueba de (MF1)], para las primeras tres a **un tiempo**. El argumento discreto de salidas de [revisión de 02, §8](revision_02.md) se usa y se verifica en §2.",
         "La entrada sobre las primeras tres líneas a un tiempo se obtiene de [113, (1)–(2)]. El argumento discreto de salidas se verifica en §2."),
        ("señalada en [revisión de 02, §7]", r"que falla en la palabra $2^N3^N1^N2^N1^N$"),
    ],
    8: [
        ("Se parte de RSK, la entrada de tensión escalar, [M, (E3)] y Gibbs.",
         "Se parte de RSK, las cotas de [113], la preservación de la positividad total en [113, §6] y la propiedad de Gibbs."),
        (" y [revisión de 01, §1]", ""),
        ("Se puede usar el argumento de [revisión de 05, §5](revision_05.md) que verificamos para este rango.",
         "Verificamos la estimación para este rango."),
    ],
    10: [
        ("Primera parte de [09]. ", ""),
        ("se obtienen entre dos marcas canónicas a distancia",
         "se obtienen minimizando el costo de **visitar la fila omitida** entre dos marcas canónicas a distancia"),
        ("y concluye la parte de [09] que no requiere la ley de reinserción",
         "sin necesidad de la ley de reinserción"),
    ],
    11: [
        (", con los detalles de [revisión de 11, §4](revision_11.md)", ""),
    ],
    12: [
        ("Se prueba en un rango más amplio que el de [09, §§3–4]. ", ""),
        ("un único radio de prefijo en [09] habría", "un único radio de prefijo habría"),
        ("incluyendo su último corte, vale",
         "incluyendo el tiempo y el lado de su último corte, vale"),
        ("independientes del resto de la canónica.",
         "independientes del resto de la canónica. El prefijo no incluye la rejilla de marcas de filas futuras ni sus etiquetas."),
    ],
    13: [
        ("y que cumpla [12, (G)]", "que satisfaga las condiciones de regla de [12, §1], incluida la medibilidad conjunta, y que cumpla [12, (G)]"),
    ],
    15: [
        ("al aumentar $M.","al aumentar $M$."),
    ],
    16: [
        (r"""| Etapa | $R$ | Altura final $H_f$ | Centro previo $v_0$ de [15, (2)] | Disponibilidad de (H) para [14] |
|---|---|---|---|---|
| A | $R_{8/3}$ | $\ell^3$ | $\kappa/\lambda-b_P/\lambda^{3/2}$ | [06, (3)] y [10, (1)] hasta $\ell^3$ con su propio error |
| B | $R_3$ | $\ell^Y$ | $v^{(8/3)}$ | Sólo hasta la altura ya alcanzada en B, con $v_R$ |""",
        r"""* Etapa A. Usamos $R=R_{8/3}$, $H_f=\ell^3$ y $v_0=\kappa/\lambda-b_P/\lambda^{3/2}$ en [15, (2)]. Para (H) de [14] aplicamos [06, (3)] y [10, (1)] hasta $\ell^3$ con su propio error.
* Etapa B. Usamos $R=R_3$, $H_f=\ell^Y$ y $v_0=v^{(8/3)}$ en [15, (2)]. Para (H) de [14] sólo llegamos hasta la altura ya alcanzada en B, con $v_R$."""),
    ],
    18: [
        ("con la extensión verificada en [revisión de 11, §4](revision_11.md)", "con la extensión de [11, §4]"),
    ],
    22: [
        ("de [revisión de 22, §1](revision_22.md)", "de la revisión del presente capítulo"),
    ],
    115: [
        (r"&0\le v_0(\lambda)\le C/\ell,\qquad",r"&0\le v_0(\lambda)\le C/\ell,\qquad x=(\mu-\lambda)/\ell,\\ &"),
        (r"                   \qquad x=(\mu-\lambda)/\ell,\\",r"\\"),
        ("[15]–[17]", "[15]–[16]"),
        ("el argumento de [revisión de 11, §4](revision_11.md)", "el argumento de [11, §4]"),
    ],
    116: [
        (" El rango ya se había obtenido cualitativamente en [26] con un centro auxiliar.", ""),
    ],
    117: [
        (r"\delta=10^{-6},\quad \alpha=20\delta,",r"\begin{split}&\delta=10^{-6},\quad \alpha=20\delta,"),
        (r"a=1/500,\quad c=1/250,\quad",r"a=1/500,\quad c=1/250,\\ &"),
        (r"m=\lfloor\ell^{1-c}\rfloor.",r"m=\lfloor\ell^{1-c}\rfloor.\end{split}"),
    ],
    119: [
        ("adaptado al problema de [118]", "adaptado a la interacción entre dos grupos de visitas"),
    ],
    123: [
        (" Se sigue aquí la precisión de [la revisión, §5](revision_123.md).", ""),
    ],
    124: [
        ("El programa [ensayo_inversion.py](ensayo_inversion.py)", "El programa de comprobación de la inversión"),
    ],
    127: [
        (", con las precisiones de [la auditoría del ahorro, §§2–3](auditoria_coeficiente_ahorro.md)", ""),
    ],
    128: [
        (", como indica la [revisión de esta nota](revision_128.md)", ""),
    ],
    131: [
        (", precisada en [la auditoría del ahorro, §2](auditoria_coeficiente_ahorro.md),", ""),
    ],
    135: [
        ("Se desarrolla la propuesta A de [la revisión de 129](revision_129.md). ", ""),
    ],
    136: [
        ("Desarrollo del plan B de la revisión de [129]. ", ""),
    ],
}

def reemplazar(s,desde,hasta,y):
    i = s.index(desde)
    j = s.index(hasta,i+len(desde)) if hasta else len(s)
    return s[:i]+y.rstrip()+"\n\n"+s[j:]

def editar(n,s):
    s = re.sub(r"^\*\*\d+ de diciembre de 2026\.\*\* ","",s,flags=re.M)
    for a,b in CAMBIOS.get(n,[]):
        assert a in s, (n,a)
        s=s.replace(a,b)
    if n==1:
        s=s.split("\n## 6.")[0]
    if n==2:
        s=s.split(" Con los insumos de [E15, §12]")[0]
    if n==6:
        s=s.split("\n## 4.")[0]
    if n==11:
        a=(BASE/"auditoria_pendiente_duracion.md").read_text()
        a=a.split("### 2.2. Comprobación")[1].split("### 2.3. Medida")[0].strip()
        a="## 4. El extremo de la estimación de conteo\n\n"+a[a.index("El margen inferior"):]
        a=a.replace("por la cuenta de §2.4 abajo","por la comparación estacionaria de [05, §4]")
        s+="\n\n"+a
    if n==7:
        s=s.split("\n## 6.")[0]
        # El módulo en el corredor ampliado, verificación de las secantes.
        a=(BASE/"auditoria_coeficiente_geometria.md").read_text()
        a=a.split("## 3. Las dos precisiones necesarias del módulo")[1].split("## 4. Reducción")[0].strip()
        a=a.replace(r"Pongo $S",r"Escribamos $Z_i$ para las longitudes con escalera y $S")
        a=a.replace("De §2 sale [R, (MF1)]", "De [113, (1)] sale [R, (MF1)]")
        a=a.replace("por suma de brechas con coeficientes acotados",r"con $g(t,n)=t+2\sqrt{tn}$")
        a=a.replace("Se unen sus fallos.", "Se unen sus fallos. El costo de la potencia de logaritmo se fija antes de elegir el ancho de malla.")
        s=reemplazar(s,"Vale simultáneamente salvo error","## 2.",a)
        s=reemplazar(s,"Primero, cada brecha","## 4.",
                     r"Esto y las dos cotas cúbicas marginales son [113, (2)] con $J=3$. En efecto $\sqrt t\,n^{-1/6}\asymp S$ en el corredor, con $t\ge n$. La demostración por positividad total está en [113, §6].")
    if n==8:
        s=reemplazar(s,"La entrada escalar","## 2.",
            r"La cola exponencial en ambos sentidos de $(L-g)/(\sqrt v\,r^{-1/6})$ para todo $v\ge r$ es [113, (1)]. La fórmula de partículas y las repulsiones son [113, §§2 y 6]. Para (MC) a dos y tres líneas usamos [07, §1]. La ley condicional de puentes con pisos se precisa en §4.")
    s=precisar(n,s)
    s=s.replace(r"{\rm típico}",r"\text{típico}").replace(r"{\rm diádico}",r"{\text{diádico}}")
    if n==23:
        s=s.replace(r"v_R(\lambda)&\le C/\ell",r"v_R(\lambda)\le C/\ell")
        s=s.replace(r"\tag{2}\\", "\\end{split}\\tag{2}\n$$\n$$\n\\begin{split}")
    s=re.sub(r"(\\tag\{[^}]+\})\s*\\end\{split\}",lambda m:r"\end{split}"+m[1],s)
    for a,b in {"E15":"Eje","34":"Cua","2":"Geo","4":"Def"}.items():
        s=re.sub(r"\["+a+r"(?=, |\])","["+b,s)
    return s.strip().replace("Verificación de [revisión de 02, (R3)]","Verificación de la identidad para tres salidas")

def precisar(n,s):
    """Insertos y precisiones de las segundas lecturas de los dos tomos."""
    def insertar(antes,contenido):
        assert antes in s
        return s.replace(antes,contenido.strip()+"\n\n"+antes,1)
    def leer(informe):
        return (BASE/(informe+".md")).read_text()
    primera=leer("revision_tomo_forma_primera_parte")
    if n==1:
        a=primera[primera.index("Para $n$ filas ordinarias"):primera.index("Así se puede usar $n")]
        a=a.replace("por Chernoff y [M, Lema 5.1 y Cor. 5.3(b)]",
                    r"por Chernoff y [113, (1)] con desviación normalizada $5n^{2/3}$")
        s=insertar("**Verificación de (2).**", "**Comparación de gradientes.** "+a)
        s=s.replace("Prueba de la mejora de [E15, (ParS), (DosA), (ChP), (UnP)]",
                    "Estimaciones con separación y consecuencias para [E15, (ChP), (UnP)]")
        s=s.replace("La ganancia sobre [E15, (ParS)] es",
                    r"Para la separación $w_h/\Lambda^3$ definida arriba, la ganancia sobre la estimación de [E15, (ParS)] es")
        s=s.replace("costos individuales de [E15, §1]","costos individuales de [02, §1]")
        s=s.replace("[34, (AC1)]","[08, (4)]")
        s=s.replace("**Exceso físico.**",r"**Exceso físico.** En la caja de $k$ filas y tiempo $t=k\ell$ ponemos $S_k=\sum_{r=1}^k c_r$ y $E_k=L-h_F^\circ$ con $h_F^\circ$ la altura del plano en la orientación reflejada de [06, §1].")
    if n==2:
        a=primera[primera.index("**Lema de transferencia.**"):primera.index("**Aplicaciones.**")]
        indice="## 2. Medias en celdas interiores"
        s=s.replace(indice,indice+"\n\n"+a.strip()+"\n\n**Paso a los puntajes de visitas.**")
        s=s.replace("Usamos [34, (TRm)]","Usamos [02, §2, (TRm)]")
        s=s.replace("[M, §2]. La suma",r"[M, §2] y $R=Q/\sqrt\ell$. La suma")
        s=s.replace("de [34, prueba de (Dur)]","de [113, (10)]")
        s=s.replace("de [34, (Dur)] para alturas comparables","de [08, (2)] para alturas comparables")
    if n==3:
        s=s.replace("[D, (PT)]","[04, (T)]")
    if n in (4,5):
        s=s.replace("[M, Lema 14.13] y [R, (MF1)]","[113, (1)]")
        s=s.replace("[M, Lema 14.13]","[113, (1)]")
        s=s.replace("[R, (MF1)]","[113, (1)]")
        s=s.replace("[M, Prop. 5.8]","[113, (2)]")
        s=s.replace("[M, Lemas 5.2, 5.4, 14.13 y Prop. 5.8], [R, §1 y (MF1)]","[M, Lemas 5.2 y 5.4], [113, (1)–(2)] y [07, §1]")
    if n==6:
        s=s.replace("Se mantendrá un tope",r"En la orientación reflejada de [M, (2.8)], si se termina en la fila $j$, se sale de cada fila anterior en una marca estrictamente antes de $V$, se permanece en $j$ hasta $V$ y se añade $G(M-j+1)$. Para puntas elegidas con las marcas usamos la comparación de [115, §4] al volver al campo gráfico. Se mantendrá un tope")
    if n==7:
        g=leer("auditoria_coeficiente_geometria")
        a=g[g.index("También se necesita la suma"):g.index("**Positividad y asociación.**")]
        a=a.replace("Dejo la verificación porque [69, §2] sólo enuncia la primera longitud.","En [69, §2] se enuncia la primera longitud.")
        a=a.replace(" Para [04, §3] verifico aparte la inversión.","")
        b=g[g.index("Se obtiene asociación"):g.index("## 2. Cuantiles")]
        b=b.replace("Se obtiene asociación","De la estabilidad de la positividad total bajo marginalización de [113, §6] se obtiene asociación")
        c=r"""La cota vale simultáneamente en todos los pares del corredor, incluidos límites laterales, a origen determinista y en uniones polinómicas, salvo fallo de potencia arbitraria. Si los dos extremos varían en el mismo rango de duraciones, aplicamos esta versión desde los orígenes enteros en ambas orientaciones. Por la identidad de Greene que sigue, las sumas de las primeras $d$ longitudes, $d=1,2,3$, son monótonas en ambos extremos al ampliar el intervalo. Reemplazar el origen por los dos enteros vecinos cuesta $K$ en los extremos redondeados, por el módulo de la orientación inversa, y redondear el otro extremo cuesta $K$ desde orígenes enteros. Restamos para las líneas individuales.

**Sumas de Greene y ley de puentes.** """
        s=insertar("Escribamos $Z_i$ para las longitudes",c+a+b+"**Módulo de las secantes.**")
    if n==22:
        s=s.replace(", como ilustra el contraejemplo de tres filas de la revisión del presente capítulo","")
    if n in (115,116):
        s=s.replace(r"de tamaño $O(\log(2+\ell))$",r"de tamaño $\le B_0\log(2+\ell)$ con $B_0$ fijado antes del supremo")
    if n==117:
        s=s.replace("con las precisiones de la auditoría del ahorro","con los reinicios comunes de su §2 y el tránsito enteramente exterior de su §3")
    if n==128:
        s=s.replace("Como en [123],",r"El intervalo $U$, los cortes en filas $f$ y las particiones en filas se fijan antes de ver los relojes. Como en [123],",1)
    if n==155:
        s=s.replace(r"Para $W$ basta [20, §3].", r"Para $W$ basta [20, §3]. Aun con radio inicial entero arbitrario se puede aplicar [20, (6)] por separado a los dos radios $h$ y $h/2$ y sumar las dos diferencias en módulo respecto del mismo costo individual en cada caja.")
    if n==156:
        s=s.replace(r"\boxed{\begin{split}",r"\boxed{\begin{aligned}").replace(r"\end{split}}",r"\end{aligned}}")
    if n==134:
        s=s.replace(r"con $H$ como en §1,",r"con $H$ como en §1, en particular $M\ge\ell^{1+c}$ y $H\le\min(M\ell^{-c_2},\ell^{3/2})$,")
    return s
