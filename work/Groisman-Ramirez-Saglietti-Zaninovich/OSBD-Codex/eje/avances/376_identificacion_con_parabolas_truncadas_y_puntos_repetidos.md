# Identificación con parábolas truncadas y puntos repetidos

**15 de diciembre de 2026. Objetivo B.** Sustitución de la identificación de [290, §4]. El dato que hay que recuperar es la ley de varios valores del mismo núcleo con ambos extremos variables. La entrada estacionaria se puede tomar del intercambio de N297 hasta (Acciones), o, en la vía original, de la proposición 3.8 de [Dauvergne y Zhang, v3](https://arxiv.org/pdf/2412.13032v3#page=19), abreviado DZ. El paso de esa proposición a la ley de la lámina se prueba aquí.

## 1. Alcance y separación del paso observado

Sean $A,R$ campos continuos reales en $\{s<t\}$, con $R$ de ley directed landscape en la normalización de [290]. Pedimos para ambos campos estacionariedad temporal, composición simultánea [289, (1)], independencia conjunta de las restricciones a intervalos de interiores disjuntos y [289, (2)]. Escribimos
$$
        (P_{s,t}h)(y)=\sup_x\{h(x)+P(x,s;y,t)\},\qquad P=A,R.
$$
Como única identificación previa pedimos, para $t>0$ y cada $f$ que vale $-\infty$ fuera de una lista finita no vacía de puntos y es real en ella,
$$
        A_{0,t}f\ \stackrel{\rm ley}=R_{0,t}f
                          \quad\text{en } C_{\rm loc}(\mathbb R).     \tag{1}
$$
**Conclusión.** $A$ y $R$ tienen la misma ley en $C_{\rm loc}(\{s<t\})$.

La objeción O91 de la línea interior señala dos problemas al final de [DZ, §3.4](https://arxiv.org/pdf/2412.13032v3#page=24). Para una sola función $f_1(z)=z$, el incremento a derecha de su valor de paso es positivo mientras el supremo de los incrementos escritos en el orden inverso es cero. Por otro lado, cuando $x_1<x_i$ y el radio es pequeño, la primera rampa de DZ tiene pendiente negativa en el intervalo inmediatamente anterior a $x_i$. La monotonía invocada para todas las componentes no vale allí. Se evita toda esa parte del argumento. La fórmula (16) y la igualdad (22) de DZ fijan la notación y el objetivo intermedio. La demostración de (22) en §§3.2–3.3 y 4 usa los intercambios de la proposición 3.9, el lema 3.10 y la estimación de ramificación de la proposición 3.11. No usa el paso a entradas singulares de §3.4. En la ruta que fijamos para las aplicaciones se verifica (22) por separado.

## 2. Verificación del insumo estacionario

Para un origen fijo $(x,s)$ la igualdad (1) identifica a la vez todo el perfil en cada tiempo posterior. Para obtener la ley **conjunta en los tiempos** se itera como sigue. Para cualquier perfil real continuo $h$, restringirlo a los primeros $n$ racionales de una enumeración, con $-\infty$ fuera de ellos. A duración positiva, en cada destino las salidas crecen al supremo sobre todos los reales, por continuidad. Por (1) sus leyes límite en una lista numerable de destinos coinciden en la recta extendida. Estas salidas son medibles conjuntamente en $h$ y en el núcleo por la misma representación numerable.

En una lista creciente de tiempos deterministas, se empieza con la espiga en $x$. Dado el pasado de los perfiles observados, el tramo siguiente es independiente y la entrada es el último perfil. En ambos experimentos el resultado de la acción es el perfil desde el mismo origen por composición. Es por tanto real y continuo casi seguramente. El argumento anterior identifica sus evaluaciones racionales condicionales y éstas generan la ley del perfil. Inducción da la igualdad conjunta para todos los tiempos de la lista.

Por composición se tiene la desigualdad triangular. Con independencia de intervalos y la igualdad recién probada se cumplen las tres condiciones de [DZ, teorema 1.1 y observación 1.2](https://arxiv.org/pdf/2412.13032v3#page=4) en los racionales. Aquí sólo se verifica la definición de pre-landscape de DZ. La extensión continua ya viene dada. Para cada duración $d>0$ y origen temporal $s_0$, lo mismo vale para
$$
       P^*(x,s;y,t)=d^{-1/3}P(d^{2/3}x,s_0+ds;d^{2/3}y,s_0+dt).
$$
En efecto se tienen leyes desde un origen arbitrario y a tiempos arbitrarios, y $R^*$ es de ley $R$ por [Dauvergne, Ortmann y Virág, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54). No se supone esa simetría de $A$.

Fijemos $d,s_0$, una lista de $k$ pares $(x_i,y_i)$ ordenada por $x_1\le\cdots\le x_k$, y llamemos $Q$ a $P^*(\cdot,0;\cdot,1)$. Sean $B_1,\ldots,B_k$ movimientos brownianos bilaterales independientes de varianza 2 por unidad y derivas $a_i=i/(k+1)$, $1\le i\le k$, anclados en cero e independientes del campo. Para $p_1\ge\cdots\ge p_i$ usamos
$$
 \begin{aligned}
     L_f(p)&=f_1(p_1)+\sum_{j=2}^i(f_j-f_{j-1})(p_j),\\
     F_i^f(z)&=\sup_{p_1=z} L_f(p),\qquad
        U_i^f(z)=F_i^f(z)-F_i^f(0).
 \end{aligned}                                                        \tag{2}
$$
El supremo siempre lleva la restricción de orden. Es la expresión telescópica de [DZ, (16)](https://arxiv.org/pdf/2412.13032v3#page=15). Para $f=B$, o $B$ más una función continua acotada, el supremo es finito y continuo en $z$ casi seguramente. En efecto las diferencias consecutivas tienden a $-\infty$ en $-\infty$. En compactos de $z$ se puede acotar por abajo todo $p_j$ comparando con la lista constante y acotando los demás sumandos por arriba. La continuidad se sigue por traslación de toda la lista y continuidad uniforme local. La construcción es medible por aproximación racional de las diferencias $p_{j-1}-p_j$.

El insumo de [DZ, proposición 3.8](https://arxiv.org/pdf/2412.13032v3#page=19) es que la ley de
$$
       \left(U^B,\ \big((Q U_i^B)(y_i)\big)_{i=1}^k\right)           \tag{3}
$$
coincide para los dos núcleos. Para verificarlo sin usar esa proposición como caja negra, se toma (Acciones) de N297, líneas 1–216, identificada en §4. Usa precisamente los campos con (1) y las propiedades geométricas de §1. La prueba de columnas usa una única salida desde espigas de alturas opuestas a los umbrales. El horizonte tiene parámetros $a_i/2$ en la convención de Busani, Seppäläinen y Sorensen y se obtiene por la misma recursión (2). El cambio por $d,s_0$ preserva (1) al cambiar posiciones y alturas de las espigas. Si se quiere estacionariedad espacial, la tienen ambas aplicaciones. En realidad bastan para los traslados las cotas uniformes de [289, (2)] y la estacionariedad de los incrementos brownianos. La conclusión de (Acciones) incluye $B$ y se proyecta por $B\mapsto U^B$. Esta vía permite omitir la comprobación de las hipótesis de pre-landscape del comienzo de este apartado.

Se conserva la igualdad para toda ley de entrada absolutamente continua respecto de la de $U^B$ e independiente del núcleo. Basta multiplicar la ley conjunta por la densidad en la primera coordenada.

## 3. Concentración simultánea en los orígenes prescritos

Elijamos $D>1+\max_i|x_i|$, $T(z)=(-D)\vee(z\wedge D)$. Para cada entero $n\ge1$ sea
$$
          \phi_j(z)=-T(z)^2+2x_jT(z),\qquad f=B+n\phi .
$$
Se tiene $\phi(0)=0$ y la derivada es acotada de soporte compacto. Por Cameron–Martin en las dos semirrectas y luego por imagen, $U^f$ está admitido en (3) a cada $n$. No se requiere ninguna cota uniforme de la densidad.

En el dominio cerrado de las listas de longitud $i$,
$$
 \begin{aligned}
  x_i^2-L_\phi(p)&=(T(p_1)-x_i)^2\\
      &\quad+2\sum_{j=2}^i(x_j-x_{j-1})
                            \big(T(p_1)-T(p_j)\big)=:J_i(p)\ge0 .
 \end{aligned}                                                        \tag{4}
$$
La lista constante en $x_i$ anula $J_i$. Todo cero cumple $p_1=x_i$, pues $x_i$ es interior al intervalo de truncación. No hace falta que las demás coordenadas queden determinadas.

En cada realización, por cancelación del anclaje y de $n x_i^2$,
$$
 \begin{aligned}
 (QU_i^f)(y_i)-U_i^f(x_i)
       &=\sup_p\{L_B(p)+Q(p_1;y_i)-nJ_i(p)\}\\
       &\quad-\sup_{p:\,p_1=x_i}\{L_B(p)-nJ_i(p)\}.                 \tag{5}
 \end{aligned}
$$
Las dos funciones por maximizar antes de penalizar tienen conjuntos de supernivel compactos casi seguramente. Para la primera, [289, (2)] en cajas enteras, Markov y Borel–Cantelli dan $Q(z;y_i)\le C-z^2/2$ con constante aleatoria finita. Cada diferencia browniana de deriva positiva tiene supremo en $(-\infty,z]$ a lo sumo $C(1+|z|)$, por la ley fuerte en ambos infinitos. La misma cota vale para $|B_1(z)|$. Así queda acotado $p_1$ en cada supernivel. El argumento de (2) da compacidad en las demás coordenadas, también para el segundo supremo.

Para una función continua $H$ con tales superniveles y una penalización continua $J\ge0$ con algún cero, $\sup(H-nJ)\downarrow\max_{J=0}H$. En efecto los maximizadores quedan en el supernivel dado por el valor en un cero. Todo punto de acumulación anula $J$ y da la cota superior requerida. La cota inferior se obtiene restringiendo al conjunto de ceros. En (5) las dos restricciones límite usan exactamente el mismo conjunto por (4). En él $Q(p_1;y_i)=Q(x_i;y_i)$. Luego
$$
          (QU_i^f)(y_i)-U_i^f(x_i)\longrightarrow Q(x_i;y_i)
                   \quad\text{a la vez para }1\le i\le k           \tag{6}
$$
casi seguramente para cada uno de los dos experimentos. Esto admite todos los empates entre orígenes y toda lista de destinos. Por (3) se identifica la ley conjunta de las evaluaciones en (6).

## 4. Ensamblado y alcance en las dos rutas

Toda lámina de $A$ con tiempos fijos tiene así la ley de la correspondiente de $R$, pues las evaluaciones sobre pares racionales determinan su ley continua. Para una lista finita de tiempos se toman las láminas entre tiempos sucesivos, independientes. Todas las restantes se recuperan por composición, que en cada evaluación puede hacerse sobre puntos racionales por continuidad. Se identifica por tanto la ley del campo continuo. Esto concluye la prueba. $\square$

En [290] se mantienen los §§2–3, con [87, (1)] y la sustitución explícita de coordenadas de [209, §1] como testigo de grado uno. Basta la representación del punto fijo mediante el paisaje para la referencia, anterior a la caracterización discutida. Se usa (1) hasta el enunciado de transición. En [290, §4] se reemplazan los dos primeros párrafos por el argumento precedente y se conserva la construcción del acoplamiento desde Skorokhod. No entra una hipótesis sobre $T$ en función de $M$. Si se desea pasar de [58] a [87] en los usos de grado fijo se usa directamente [87, (1)] para el campo de visitas.

Para la aplicación de [360, §2] se puede conservar la cadena interior allí fijada hasta la comparación **para cada entrada** y sustituir la identificación abstracta de la misma manera. La propiedad (Par) de los límites y las restantes hipótesis se verifican antes de invocar la caracterización. No entra la convergencia del eje en la aplicación interior. No se uniformiza allí ninguna constante al bajar la dirección a cero. Las comprobaciones nuevas al 15 de diciembre, en lectura de la carpeta de auditoría interior desde el eje, son las siguientes.

* En `prueba/70_interfaces.md`, 8ad3c73df092a908, líneas 1–34, constan los requisitos de composición, independencia y (Par). En `prueba/72_transicion.md`, cc2807d43605314c, líneas 69–88, se termina la prueba de (1) antes de identificar el campo.
* En `prueba/72_unicidad.md`, 6343eccc7c41dc28, se cotejaron luego las líneas 1–251. Usamos hasta la línea 216. Se excluye el argumento con rampas de las líneas 219–251. La ruta LU1–6 se verificó en la línea interior, `DEPENDENCIAS.md` b4a130f19f1468f5, `DICTAMEN.md` 416a4428bddc4396, con segundas lecturas `lecturas/segunda_unicidad.md` 25d3794650335579 §§1–5 y `lecturas/horizonte.md` a19bd033d8727e01 §8. La referencia de LU2 y la dominación de la curva de Airy en LU1 no usan la convergencia de OSBD. Esta reparación se refiere a O91 en las cadenas locales indicadas.
