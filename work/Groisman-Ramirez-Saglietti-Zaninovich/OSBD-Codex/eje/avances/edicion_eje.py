"""Edición de la versión integrada. Sólo transforma copias de los capítulos en memoria."""
import re
import hashlib

# Cada reemplazo se aplica una vez. Si se revisa el texto fuente, se exige
# cotejar a mano las modificaciones de ese pasaje en la versión integrada.
CAMBIOS = {
 28: [
  ("La ley de las líneas es la de movimientos brownianos sin intersecciones [DOV, §2.3].", r"""Para la ley de las líneas usamos [BBO, Teo. 5.6 y (5.2)]. Partiendo de cero, el mapa de [DOV, (17)] sobre un par resta a la primera coordenada el mínimo acumulado de la diferencia y suma ese mínimo a la segunda. Es el operador de Pitman para la raíz $e_i-e_{i+1}$ en la cámara decreciente. La composición reducida de [DOV, (18)] corresponde a la permutación que invierte el orden. Por [BBO] el resultado es el proceso browniano matado en la frontera y transformado en el sentido de Doob por $h(x)=\prod_{i<j}(x_i-x_j)$, con entrada desde el origen. Si se trabaja en el hiperplano de suma cero se agrega la componente diagonal independiente, invariante por todos los operadores. Así se evita la incompatibilidad de signos entre los puntos iniciales $i\epsilon$ y el orden decreciente en la descripción de [DOV, §2.3, p. 14]."""),
  ("[DOV, Lema 7.1, (47)] y su consecuencia (65)", "[DOV, Lema 7.1, (47)]"),
  (r"En efecto en toda subsucesión se puede extraer una con convergencia conjunta de los tiempos de salto reescalados de cada índice fijo. En el límite el tiempo de entrada en las primeras $k$ líneas tiende a $-\infty$ en esas coordenadas.", r"En efecto el tiempo de salto de $k+1$ a $k$ en las coordenadas de [DOV, (47)] tiene término principal $-\sqrt{k/(2x)}$ con resto $o(\sqrt k)$ en el orden de límites de [DOV, (32)]. La conclusión de entrada anterior a un umbral fijo vale con cualquiera de los factores numéricos fijos de normalización del tiempo de salto."),
  ("Lema para el ensayo de [27, §3]. Se conserva la altura absoluta, no sólo los incrementos.", "Se prueba la compacidad de las leyes de perfiles de salida, incluida la altura absoluta."),
  (", como se explica en [revisión de 28, §1](revision_28.md)", ""),
  (" Por sí solo no mejora la potencia de altura de [26].", " La aplicación precisa se da en [29, §2] y [52, §2]."),
 ],
 29: [
  ("Deducción de [28] para la comparación en ley de [27].", "Aplicamos [28] a productos de leyes."),
  ("el máximo con $b$ de [27]", "el máximo con $b$ en lugar de la parte positiva"),
  (r"No está probado que $D$ permanezca acotado al disminuir $\delta$.", r"En [52, §3] se controla el costo al disminuir $\delta$ usando un único flanco largo hasta una punta, con las fracciones y el orden de límites allí indicados."),
  ("Quedan sin resolver la estimación de primera variación de (6), el control de ventanas necesario en (7) y el paso de núcleos finitos en ventanas compactas a OSBD sin restricciones en los cortes. El error dominante de sumar sin centrar los términos con una sola sustitución sigue siendo el de [27, §2].",
   "El término de una única sustitución requiere otra estimación. Los capítulos [30]–[36] desarrollan las herramientas de puentes y contactos. Los capítulos [41]–[42] tratan las sustituciones entre dos franjas largas o junto a una sola, respectivamente."),
 ],
 30: [
  ("Preparación para la primera variación de [27]. ", ""),
  ("Para la distinción con independencia sólo respecto de la franja propia véase [revisión de 30, §6](revision_30.md).", "No basta que cada entrada sea independiente de su propia franja por separado."),
  ("**independiente de la primera cara**", "**independiente del ambiente y de los auxiliares de la primera cara**, con las entradas prefijadas,"),
 ],
 31: [
  ("Por [DOV, §2.3] la ley de las líneas", "Por [28, §1] y [BBO, Teo. 5.6] la ley de las líneas"),
  ("dos movimientos ordenados desde origen común por [DOV, §2.3]", "dos movimientos ordenados desde origen común por [28, §1]"),
  ("Un ensayo para la primera variación de [27]. ", ""),
  (r"La asociación se justifica como en [08, §4], pues cada densidad de transición gaussiana es TP$_2$ y el indicador de orden conserva la propiedad al multiplicar. Se usan mallas anidadas y continuidad, con probabilidad nula de mero toque para los puentes de puntas estrictas por el argumento de [28, §2]. La misma asociación permite quitar pisos para cualquier funcional decreciente del par.",
   r"""La misma asociación permite quitar el piso para cualquier funcional decreciente acotado y medible del par.

Para justificarla, se fijan primero tiempos interiores de una malla finita y se penaliza el desorden en cada uno por $\exp(-M(x_2-x_1)_+)$, con $x_1$ la línea superior. La densidad conjunta $p$ en esos tiempos es estrictamente positiva y
$$
               p(x\wedge y)p(x\vee y)\ge p(x)p(y)
$$
para el orden coordenado. En efecto los factores gaussianos de transición y las penalizaciones son exponenciales del negativo de una función convexa de una diferencia, lo que da la desigualdad en sus dos coordenadas. Se multiplica entre factores. Esta condición da asociación por inducción en el número de coordenadas. En una coordenada se usa la identidad de covarianza con dos copias independientes. Al fijar la última coordenada, las leyes condicionales conservan la condición y al aumentarla el cociente de densidades nueva sobre anterior es creciente en las demás. Por asociación condicional, aplicable al cociente por truncamiento, las esperanzas condicionales de funciones crecientes son crecientes en esa última coordenada. La descomposición de la covarianza prueba el paso.

Se manda $M$ a infinito y luego se densifican las mallas anidadas, incluyendo cualesquiera tiempos de evaluación fijos. Por continuidad y probabilidad positiva del orden, se obtiene la desigualdad de asociación para funcionales crecientes continuos acotados de las trayectorias, aproximando por interpolación lineal. Vale también para indicadores de conjuntos crecientes borelianos. En efecto, por regularidad se aproxima cada uno por dentro con compactos y se toma su clausura por arriba en el orden, que sigue dentro del evento y es cerrada por compacidad del generador. La distancia uniforme a un conjunto cerrado creciente es decreciente, por lo que su indicador es límite de funciones continuas crecientes acotadas. Por integración en niveles queda la extensión a funcionales acotados. El mero toque para puentes de puntas estrictas tiene probabilidad cero por [28, §2]."""),
 ],
 33: [
  ("Lema analítico para [32]. ", ""),
  ("De este modo no hay que calcular explícitamente la cola de (3) de [32].", "Así basta aproximar las dos funciones de entrada hasta un factor escalar."),
  ("el escalar $c$ es la diferencia de las dos constantes de (3) de [32].", r"el escalar $c$ es la diferencia de los dos funcionales $\mathcal C_Q-\mathcal C_P$ definidos en [36, (1)]."),
 ],
 34: [
  ("para el modelo de series de [32]", "para una descomposición del intervalo en tramos libres y series de contactos"),
  (r"Las dimensiones son las de una celda de [32, §2] después de dividir por $L$ en el argumento y $\sqrt L$ en la altura. Sea $0<\delta<1$ el umbral $B/\sqrt L$.", r"Trabajamos con celdas de longitud uno y umbral $0<\delta<1$. Para una celda original de longitud $L$ se dividen el argumento por $L$ y la altura por $\sqrt L$."),
  ("Se ha probado una cota de probabilidad signada condicionada a **dos celdas exteriores libres como parte del evento**, sin dividir por la probabilidad de ese evento.", "Se ha acotado una esperanza signada que incluye el indicador de **dos celdas exteriores libres**, sin dividir por la probabilidad de ese evento."),
  ("No se ha derivado (6) del modelo, ni se ha probado aquí la desintegración que da tales puentes desde perfiles libres. Falta asimismo enlazar las leyes de series independientes con una única inserción espacialmente dependiente.", "La desintegración se da en [35, §§4–5]. La verificación de (6) se desarrolla en [36, §6] y [53, §2]. El paso de las series independientes a una sola inserción se justifica en [41, §§3–5]."),
 ],
 35: [
  ("No se han verificado las hipótesis de recorte y ajuste para OSBD.", "El uso posterior en [41, §5] sustituye el recorte por dos estimaciones para un producto auxiliar."),
  (", como precisa [revisión de 35, §6](revision_35.md)", ""),
  ("al precio relativo $d$ de [27]", "al precio relativo $d$"),
 ],
 36: [
  (r"\sum_{a+j+b=n\atop a,j,b\ge1}", r"\sum_{\substack{a+j+b=n\\a,j,b\ge1}}"),
  (r"El módulo se obtiene por reflexión en todos los intervalos de la malla de paso $\epsilon^2$, ampliados un paso de cada lado, con umbral $K$ por la raíz de su longitud y unión polinómica.", r"Para el módulo se hace la unión sobre todas las parejas de puntos de la malla de paso $\epsilon^2$ en la ventana ampliada. Se exige por reflexión una oscilación entre ellos a lo sumo $K$ por la raíz de la longitud del intervalo. La unión es polinómica y toda pareja real queda encerrada por dos puntos de malla a distancia $\le r+2\epsilon^2$."),
  ("La función continua\n$$\n", "En lo que sigue la prima designa la derivada parcial en la inclinación a traslado vertical fijo. La función continua\n$$\n"),
 ],
 38: [
  ("Estimación auxiliar del programa de [37]. ", ""),
  ("como en [revisión de 31, §6]", "como al final de [31, §4]"),
 ],
 39: [
  ("Definimos las estimaciones auxiliares anunciadas en [37]. Probamos reglas algebraicas y de acoplamiento. No se afirma aquí que las franjas de OSBD cumplan esas estimaciones.", "Definimos los cuatro ensayos de la inducción y probamos las reglas algebraicas y de acoplamiento utilizadas en ella. El capítulo [55] reúne su verificación para la ley de visitas."),
 ],
 41: [
  ("la cota parabólica compacta de [36, (4)] a escala uno", "la cota parabólica de la hoja a duración uno de [87, §6], usada en [36, (4)]"),
  (r"El intervalo $I$ de observación tiene puntas en $L\mathbb Z$, longitud $\le K N^2$, donde $K$ denota factores polilogarítmicos en $N$, y margen",r"El intervalo determinista $I$ de observación tiene puntas en $L\mathbb Z$ y está contenido en $[-K N^2,K N^2]$, donde $K$ denota factores polilogarítmicos en $N$. Se supone el margen"),
  ("Ésta es la variante sugerida en [revisión de 39, §4](revision_39.md). ", ""),
  (", según [revisión de 41](revision_41.md)", ""),
 ],
 42: [
  ("de [40].", "de [54]."),
  ("Ésta es la regla sugerida en [revisión de 39, (R5)](revision_39.md). ", ""),
 ],
43: [
  ("Dos reglas para la inducción propuesta en [40].", "Dos reglas para comparar los centros de franjas de distintos tamaños y pendientes."),
  ("Para la referencia esto es exacto sin el error, por la identidad de tangente en [08, §2].", r"""Para la referencia esto es exacto sin el error. En efecto,
$$
       V+2\sqrt{mV}-\mathcal T_{m,\lambda}(V)
                      =-\frac{(\sqrt V-\sqrt{m\lambda})^2}{\sqrt\lambda}.
$$
Al racionalizar la diferencia de raíces y dividir por $s_m(\lambda)$ se obtiene el primer término de (4)."""),
 ],
 44: [
  ("Convenciones para realizar el programa de [40]. ", ""),
  ("El procedimiento de dividir en cajas cortas procede de [revisión de 44, §6](revision_44.md), revisado en [revisión de 47, §§4–6](revision_47.md). La [versión anterior](previa_44.md) empleaba estimaciones del ahorro colectivo. ", ""),
 ],
 45: [
  ("No se ha obtenido aún la localización de trayectorias en tubos. Ésta requiere extender las cotas sobre pesos al máximo desvío durante el recorrido, con el alcance en probabilidad de [39, §2].", "En [46] se aprovechan estas cotas sobre pesos para controlar la máxima desviación de una trayectoria, con el alcance en probabilidad de [39, §2]."),
 ],
 46: [
  (" Esta es la única modificación necesaria respecto del argumento corto de la [versión previa](previa_46.md).", ""),
 ],
 48: [
  ("Herramientas para el armado de [40]. ", ""),
 ],
 49: [
  ("La comparación de centros a la altura nueva debe todavía lograrse con constante a lo sumo lineal en $C_*$ sin emplear las pruebas fuertes de esa misma altura.", "En [50] se logra la comparación de centros a la altura nueva con constante a lo sumo lineal en $C_*$ sin emplear las pruebas fuertes de esa misma altura."),
 ],
 51: [
  ("Se realiza la propuesta de [37, §2] en el régimen de [44].", "Se propaga la comparación en el diámetro de los soportes en el régimen de [44]."),
 ],
 52: [
  ("Reglas para el paso de altura en [40].", "Reglas para el paso inductivo [54]."),
 ],
 54: [
  (r"&&(u\le d<m)",r"\qquad(u\le d<m)"),
  (r"&&(m_0\le d\le u)",r"\qquad(m_0\le d\le u)"),
  (r"Esto da [48, (3)] en esa variante y permite las cotas [45]–[46] en $m$ con ese centro.", r"""En las unidades de $m$ el costo es $O_n(e_m)$, con $e_m R_e=o(1)$. En el lado izquierdo de [44, (7)] el costo adicional es $O_n(e_m m^{-1/3})=o(\ell^{-1/200})$ por $m>m_b$. Para el centro provisional ya se tiene (7) de [44] por [43, (12)] desde $m_0$. Esto da [48, (3)] en esa variante y permite las cotas [45]–[46] en $m$ con ese centro."""),
 ],
 55: [
  ("Cierre de la inducción de [40]. Esta nota", "Cierre de la inducción. Este capítulo"),
  ("Se usa la versión de [44, (4a), (6a)–(6c)] y [46, §3] que evita los resultados anteriores sobre ahorro colectivo.", "Las estimaciones de [44, (4a), (6a)–(6c)] y [46, §3] se obtuvieron directamente en franjas cortas."),
 ],
 57: [
  (r"{n\choose l}{N+l\choose l}",r"\binom{n}{l}\binom{N+l}{l}"),
 ],
 58: [
  ("Se identifica primero el campo numerable mediante [DZ].", "**Nota de la revisión del 15 de diciembre.** El §3 conserva una ruta condicionada a [DZ, Teo. 1.3] cuya demostración tiene la reserva O91. El resultado conjunto de este capítulo se obtiene directamente de [87, (1)] en los dominios crecientes con las escalas exactas. En particular las leyes conjuntas en conjuntos numerables quedan determinadas por convergencia en toda lista finita. El capítulo 376 del tomo XX detalla la objeción."),
  ("Por [DZ, Teo. 1.3] los operadores racionales", "Bajo [DZ, Teo. 1.3] los operadores racionales"),
  ("Si se agrega el perfil vacío se le da salida vacía por separado.", "El perfil vacío no pertenece a $\\mathrm{UC}_0$, de modo que sólo se usan soportes no vacíos."),
  (r"\delta_l=8^{-l},\quad a_l=\delta_l^{2/3}=4^{-l},\quad",r"\begin{aligned} \delta_l&=8^{-l},\qquad a_l=\delta_l^{2/3}=4^{-l},\\"),
  (r"x_l=a_l\lfloor x/a_l\rfloor,\quad s_l=",r"x_l&=a_l\lfloor x/a_l\rfloor,\qquad s_l="),
  (r"\quad p_l^-=(x_l,s_l-\delta_l),\quad p_l^+=(x_l,s_l+2\delta_l).",r"\\ p_l^-&=(x_l,s_l-\delta_l),\qquad p_l^+=(x_l,s_l+2\delta_l).\end{aligned}"),
 ],
 59: [
  ("Defs. 1.2 y 1.4 y §2", "Defs. 1.2 y 1.4 y Teo. 2.3"),
  ("Es la orientación original de [26, §§1–2].", "Es la orientación de [GRSZ, (2)], con el reinicio y los extremos de tiempo indicados."),
  ("la convención de [26, (3)] con", "la convención con"),
  ("La diferencia con el campo crudo sobre el compacto original tiende a cero", "En los vértices no admisibles o no finitos se interpola con el valor cero. La diferencia con el campo crudo sobre el compacto original tiende a cero"),
  ("Para (3) se toman $K=k$", "A tiempo determinista $t$ casi seguramente no hay marca, de modo que $h_G(t-,k)=h_G(t,k)$ para todos los perfiles. Para (3) se toman $K=k$"),
 ],
 60: [
  ("Recogemos y desarrollamos los argumentos de [revisión de 57, §6](revision_57.md), [revisión de 58, §6](revision_58.md) y [revisión de 59, §§7–9](revision_59.md). No se usan para probar sus hipótesis.", "Estas consecuencias son posteriores a los dos teoremas principales."),
  (r"se puede elegir un acoplamiento en que, casi seguramente, [58, (2)] y [59, (2)] valen **en todo compacto con convergencia casi segura**.", r"se puede elegir un acoplamiento en que las convergencias de [58, (2)] y [59, (2)] valen **casi seguramente en todo compacto**."),
 ],
 63: [
  ("[Tracy y Widom, *Airy Kernel and Painlevé II*, (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7)", "[TW, (24)]"),
 ],
 65: [
  ("[Johnstone y Ma, *Fast approach to the Tracy–Widom law at the edge of GOE and GUE*, Prop. 1](https://arxiv.org/pdf/1110.0108v2#page=8), en adelante [JM]", "[JM, Prop. 1]"),
 ],
 81: [
  (" Una prueba alternativa por la ecuación diferencial aparece en [revisión de 73, §6.1](revision_73.md).",""),
 ],
 89: [
  ("Localizamos la pregunta de [88, §2]", "Estudiamos la existencia de un óptimo libre que salta por encima de una fila"),
 ],
 96: [
  (r"""  p_a(c)=\binom{2a+c}{c}(2/3)^{2a+1}3^{-c},\qquad
  F_a=\sum_{c=0}^a p_a(c),\qquad
  A_a=\frac{\binom{2a}a}{2(a+1)4^a},\qquad
  b_a=\frac{(3a+1)!}{6(a+2)!(a+1)!\,a!\,27^a}.""",r"""  \begin{aligned}
   p_a(c)&=\binom{2a+c}{c}(2/3)^{2a+1}3^{-c},& F_a&=\sum_{c=0}^a p_a(c),\\
   A_a&=\frac{\binom{2a}a}{2(a+1)4^a},& b_a&=\frac{(3a+1)!}{6(a+2)!(a+1)!\,a!\,27^a}.
  \end{aligned}"""),
  ("La parte de conteo del coeficiente procede de [03, §§1–2 y (11)–(12)]. Damos su prueba para esta ley, sin usar un límite de puentes.", "Damos un argumento de conteo para el coeficiente de esta ley."),
 ],
 97: [
  ("La regla de lectura procede de [05, §§1–2] y se justifica a continuación.", "La regla de lectura se justifica a continuación."),
 ],
 99: [
  ("El conteo final usa la reflexión de [05, (12)].", "El conteo final se hace por reflexión."),
 ],
 100: [
  ("Usamos el desplazamiento de marcas de [01, §2] y [08, §4]", "Usamos un desplazamiento de marcas"),
 ],
 101: [
  (", en la dirección de [01, §4].", "."),
 ],
 102: [
  ("[Biane, Bougerol y O’Connell, Teo. 5.6](https://arxiv.org/pdf/math/0403171v2#page=25)", "[BBO, Teo. 5.6] como allí"),
  ("Probamos una versión de la idea de [08, §3] acoplando los relojes directamente con movimientos brownianos. La operación de ordenar las filas ocupadas procede de [07, §2].", "Acoplamos los relojes con movimientos brownianos y ordenamos las filas ocupadas."),
 ],
 103: [
  (", sin emplear los resultados sobre visitas simultáneas de [01]–[26].", "."),
 ],
 113: [
   ("En la vía del segundo coeficiente se necesita controlar las primeras líneas del libre de Poisson.", "Estudiamos las primeras líneas del libre de Poisson."),
   ("Se desarrolla en ambos sentidos el argumento de adelgazamiento de [07, §6].", "El argumento de adelgazamiento da cotas superiores e inferiores de la diagonal del núcleo."),
   ("[Johansson, Proposición 1.5](https://arxiv.org/pdf/math/9906120)", "[Joh, Prop. 1.5]"),
   ("Estos resultados incluyen los regímenes de [07, §§1,3,6] y [08, §1]. ", ""),
   ("Damos el argumento de positividad usado aquí y en [07, §3].", "Damos el argumento de positividad que se usa a continuación."),
   ("Así (10) sustituye [08, (1)] aun para $d$ pequeño. (1) y (2) sustituyen la entrada de tensión y las cotas de brecha a un tiempo en [07]–[08].", "Así (10) da la tangente simultánea para todo $d$, incluso las alturas pequeñas."),
 ],
}

def editar(numero, texto):
    texto, nfechas = re.subn(r"\*\*(?:13|14) de diciembre de 2026\.\*\* ", "", texto)
    assert nfechas == 1, numero
    if numero == 36:
        i = texto.index("Para la segunda afirmación pasemos")
        j = texto.index("## 3. El máximo", i)
        assert hashlib.sha256(texto[i:j].encode()).hexdigest() == "6844ec4c1722b67bcf674c98d35ba4bd07c14620ee3a31a6e95dae8729a2dd7b"
        texto = texto[:i] + (r"Para la segunda afirmación, al pasar a la escala uno los intervalos quedan a distancia al menos $\epsilon^{-2}$. Basta aplicar [107, (7)] con $H=\epsilon^{-2}$ y reescalar las copias." + "\n\n") + texto[j:]
    for viejo, nuevo in CAMBIOS.get(numero, []):
        assert texto.count(viejo) == 1, (numero, viejo)
        texto = texto.replace(viejo, nuevo)
    for identificador, version in {"1812.00309":"v7", "2002.08496":"v3", "2412.13032":"v3"}.items():
        texto = re.sub(r"arxiv\.org/pdf/" + re.escape(identificador) + r"(?!v\d)",
                       "arxiv.org/pdf/" + identificador + version, texto)
    texto = re.sub(r"(?<!\n)\n(##+ )", r"\n\n\1", texto)
    assert not re.search(r"\[(?:0\d|1\d|2[0-7]|32|37|40)(?:, |\])",texto),numero
    assert not re.search(r"\]\((?:revision|previa)_", texto),numero
    # En las fórmulas de varias líneas la etiqueta pertenece a la fórmula entera.
    texto = re.sub(r" *?(\\tag\{[^{}]+\})\s*(\\end\{split\})",r"\n \2 \1",texto)
    texto = re.sub(r"\n\s*\n", "\n\n", texto)
    return texto.strip()
