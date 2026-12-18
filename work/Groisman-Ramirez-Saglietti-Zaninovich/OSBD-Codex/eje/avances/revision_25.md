# Revisión adversarial de la comparación global por curvatura

**13 de diciembre de 2026. Dictamen favorable.** Revisé [25](25_centro_y_curvatura.md) con SHA256 10aa68b3358261ca146f9777563ba0e1fb0e4d7becf377b9675ac91b1c65cbae. La numeración sin prefijo corresponde a esa versión. Encuentro que (1)–(7) se siguen de los enunciados previos en los rangos indicados. La condición sobre los extremos de OSBD merece explicitarse. Doy en §5 una prueba que también cubre los extremos elegidos en marcas del campo original, sin identificar dos funciones de semilla que pueden diferir.

## 1. Qué se toma como entrada

Se fija $\ell$ en cada ambiente de filas independientes de Poisson de tasa uno. La pendiente temporal es tiempo por fila. El compacto de $\lambda/\ell$ se puede ampliar antes de aplicar las cotas. El grado de la ventana polinómica, el exponente de excepción y la pérdida de potencia se fijan antes de hacer tender $\ell$ a infinito. No se exige un mismo evento para un continuo de parámetros de escala $\ell$.

* Para $P=6-\delta$, $0<\delta<1$, se puede tomar $Y=P+\delta/6$. En efecto $Y<2+2P/3<6$. [24, §§1 y 5](24_iteracion_afin.md) proporciona para $R=2^{\lfloor P\log_2\ell\rfloor}$ el centro $v_R$ de [23, §1](23_jerarquia_afin.md), el control (A) por [23, (2)–(3)] y (D) con cualquier pérdida en alturas hasta $R$. La ventana donde se sitúan esas cajas puede tener grado mucho mayor que $Y$.
* En [22, §§1–2](22_visitas_afines.md) basta $H_*=R$ y $0<\theta<\min(\alpha/4,1/100,(1-Y/6)/20)$. Su (2) acepta cualquier referencia comparable, aunque esté lejos de la pendiente real de la pieza. Las exenciones son un subconjunto de las dos filas extremas de la **caja** incluidas en el intervalo cobrado. Éstas continúan cobrándose. Intersecar con las filas de una pieza conserva la condición. El intervalo vacío da valor cero.
* La tangente y la localización usadas aquí son [08, §§1–2](08_geometria_minima.md). La cota superior (1) de esa nota permite duraciones arbitrarias con $u\ge r_0$. La inferior simultánea en pendientes comparables se obtiene redondeando por dentro en una malla entera, pues el cambio de la forma $g(V,M)=V+2\sqrt{VM}$ es $O(1)$ allí. Las dos cotas admiten los límites laterales. Se usan para alturas crecientes como potencia. La notación $K$ permite potencias fijas del logaritmo de la ventana.
* Para la expansión del centro se usan [16, (1)](16_dos_etapas.md) y [17, (1)–(2)](17_campo_9_11.md). Para OSBD se usan las convenciones de [17, §1] y [M, §§2.2–2.4](../notas/osbd_revised.md).

El dictamen verifica la implicación desde estas entradas. No presupone (D) a altura $\ell^6$, ni la separación allí, ni una cota de tira de [23, (4)] por encima de su alcance. Tampoco presupone que la constante de [24] esté acotada cuando $P$ aumenta a seis.

## 2. Descomposición y signo alto

Para $M\le R$ basta [22, (2)–(3)] con referencia igual a la pendiente. Para $M>R$ se puede tomar $n=\lceil M/R\rceil$ y equilibrar las dos últimas piezas si hay resto. Aun si $M=R+1$, todas las alturas $u_i$ pertenecen a $[R/3,R]$ para $\ell$ grande.

Fijados los cortes de cualquier testigo admisible, sean $W_i^\gamma$ su peso en cada pieza, $L_i$ el libre entre esos mismos cortes y $C_i$ la sustracción afín local con **la misma** referencia $\lambda$ y centro $v=v_R$. Se tiene exactamente
$$
 \operatorname{def}(\gamma)-C_\lambda(I,V_I)
  =L-\sum_i L_i+\sum_i (L_i-W_i^\gamma-C_i).
$$
Los dos lados de cada marca se ordenan antes de proyectar al tiempo real. Cada signo de corte se conserva al restringir y concatenar. En particular dos cortes de igual tiempo real pueden encerrar una marca sin aportar duración. La igualdad no cobra una marca dos veces ni exige un mínimo en un intervalo abierto de tiempos. Se aplica la compactificación de [22, §1] al minimizar.

En los cortes de una canónica libre, $L=\sum_i L_i$ por sustitución. En esas subcajas [08, (2)] con déficit cero da $|\mu_i-\lambda|/\ell\le K u_i^{-1/3}$ incluso si $M/R$ diverge como una potencia. La hipótesis de pequeñez se verifica ya en $R/3$. [22, (2)–(3)] con pérdidas internas menores que $\alpha$ da viabilidad y costo $\le C_{\alpha,\delta}\ell^\alpha B_{u_i}$ para cada pieza. Los óptimos se concatenan con sus tiempos de frontera intactos. Como $B_R\asymp\sqrt{R/\ell}$,
$$
 nB_R\lesssim q_M\sqrt{\ell/R}
       \lesssim q_M\ell^{-5/2+\delta/2}.
$$
Todos los eventos se tomaron antes de seleccionar los cortes. Esta suma no usa independencia entre piezas aleatorias.

## 3. Signo bajo, incluso en duración cero

Para los cortes arbitrarios de la testigo sean $V_i=u_i\mu_i$, $z_i=(\sqrt{\mu_i/\lambda}-1)^2$. En [08, (1)] la pérdida por pieza es
$$
 \frac{(\sqrt{V_i}-\sqrt{\lambda u_i})^2}{2\sqrt\lambda}
      =\frac{\sqrt\lambda}2 u_i z_i.
$$
Se dispone de esa cota para toda $V_i\ge0$ porque $u_i\ge R/3$. La suma de las tangentes es $g(V,M)$, pues $\sum V_i=V$ y $\sum u_i=M$. El error de la pieza es $\le K s_R$, incluido el término con $u_i^{-1/3}$. En la raíz $s_M\le n^{1/3}s_R$. Se obtiene (5) sin exigir que cada $L_i$ esté cerca de su forma en la escala $s_{u_i}$.

En la pieza no comparable se usa directamente
$$
 L_i-W_i^\gamma-C_i
 \ \ge\ -|I_i|(v(\lambda)-\lambda d(\lambda))
 \ \ge\ -C q_{u_i}.
$$
En efecto $-d(\lambda)V_{I_i}\ge0$ y $L_i\ge W_i^\gamma$. Si $\mu_i/\lambda$ está fuera de $[1/2,2]$, $z_i\ge (1-1/\sqrt2)^2$. Se absorbe entonces el costo por una fracción arbitrariamente pequeña de la curvatura al crecer $\ell$. Este argumento evita incluso definir el centro en pendiente cero o en una pendiente arbitrariamente grande. La testigo local ya es viable por restricción.

Si $\mu_i/\lambda\in[1/2,2]$, se tiene $z_i\asymp\Delta_i^2$ con $\Delta_i=|\mu_i-\lambda|/\ell$. En [22, (2)] se puede mayorar $B_{|I_i|}$ y $q_{|I_i|}$ por los de la pieza. El cociente de coeficientes del término cuadrático y la curvatura es $O_{\alpha,\delta}(\ell^{\alpha-3/2})$. El costo de absorber el lineal es del orden de
$$
 \frac{(\ell^{\alpha-1/2}q_{u_i})^2}{\sqrt\ell\,u_i}
      =\ell^{2\alpha}q_{u_i}\ell^{-5/2}.
$$
La suma de los residuos de $\ell^{-10}$ es menor. Con $ns_R\lesssim q_M\ell^{-5/2+2\delta/3}$ queda (4). De hecho, para $M>R$ la prueba conserva, antes de minimizar, la cota
$$
 \operatorname{def}(\gamma)-C_\lambda(I,V_I)
 \ge c_0\sqrt\ell\sum_i u_i z_i
       -C_{\alpha,\delta}\ell^{2\alpha}
           (B_M+q_M\ell^{-5/2+2\delta/3})
$$
con $c_0>0$. Esta forma muestra por qué las piezas no comparables tampoco crean un problema al seleccionar una rival con los relojes.

## 4. Esperanza nueva, cambio de centro y cuantificadores

En (1) se muestrea en la caja de $R_*=\lfloor\ell^6\rfloor$ filas con duración determinista $\lambda R_*$. Se trunca también en inviabilidad. Sin truncamiento la media del costo extendido sería infinita por la probabilidad positiva de una fila vacía. Condicionalmente a $m$ marcas en la caja, la palabra ordenada tiene letras independientes uniformes en $R_*$ filas y el costo completo depende sólo de esa palabra. Si $a_m$ es la media truncada dada la cantidad $m$, entonces
$$
 R_*v_*(\lambda)=e^{-\lambda R_*^2}
            \sum_{m\ge0} a_m\frac{(\lambda R_*^2)^m}{m!},
 \qquad 0\le a_m\le\ell^{10}.
$$
Así $v_*$ es boreliano, incluso continuo en $\lambda$ para $\ell$ fijo. Esta ley difiere de la de los cruces seleccionados en la caja auxiliar de [23].

Para $M=R_*$, $I$ total y sin exenciones, $V_I=\lambda M$. La distancia a $Mv(\lambda)\in[0,\ell^{10}]$ se contrae al truncar el costo. La excepción aporta a $\ell|v_*-v|$ a lo sumo $O_A(\ell^{5-A})$, pues se divide por $M/\ell\asymp\ell^5$. Basta $A>8$. Además $B_M/q_M\lesssim\ell^{-5/2}$. Esto da (6). La integración se hace para cada pendiente determinista con las mismas constantes sobre el compacto. El resultado determinista se puede evaluar luego en pendientes elegidas con los relojes.

Se fija una pareja pequeña de $\alpha,\delta$ para deducir $v_*\le C/\ell$. Dada la pérdida $\epsilon$ se pueden volver a elegir con $2\delta/3+2\alpha<\epsilon$. El centro de (1) es siempre el mismo. Se usa (6) en ambas pendientes junto con [23, (3)] y $\ell^{-10}\le\ell^{-5/2}$ para el módulo de (2). En (3) el cambio exacto es
$$
 T^{\lambda,*}_{I,E}-T^\lambda_{I,E}
       =|I|(v(\lambda)-v_*(\lambda)).
$$
Esto conserva la primera cota y la de $D_{\rm total}$ en todas las alturas polinómicas. Aún no se ha usado ninguna estimación de OSBD.

A altura $R_3\asymp\ell^3$, el costo $D_{\rm total}$ admite en la misma caja determinista los dos errores $O_\epsilon(\ell^{1+\epsilon})$ por lo anterior y [16, (1)]. La intersección de los eventos tiene probabilidad positiva. Dividir por $R_3$ da una desigualdad determinista uniforme de orden $\ell^{-2+\epsilon}$ para la diferencia de centros. El centro de [16] es exactamente el de [17, (1)], de modo que [17, (2)] da la expansión en (2). El cambio de ley entre las dos definiciones se hizo comparando con un costo de prueba común.

## 5. Perfiles, fila terminal y extremos marcados

**Convención reflejada de [17, §1].** En $(x,y]$ las salidas anteriores a la terminal se hacen en marcas estrictamente antes de $y$. Toda cadena de visitas completas puede salir de cada fila anterior a $M$ en su última marca recogida en esa fila. Esas salidas son estrictamente crecientes y anteriores a $y$, porque hay una marca posterior en $M$. Aun si ésta está en $y$, se obtiene $0\le E^F\le E^G\le E^S\le D_{\rm total}$ para los perfiles de primera entrada cero y demás entradas en $[-\infty,0]$. Esto da el signo alto. El signo bajo es inmediato hasta $M\le\ell$ por el tamaño del centro.

Para $M>\ell$ basta el caso $E^F\le Cq_M$. Si el plano termina en $j\le M/2$, se usa $h_F^\circ\le L_j\le L_{\lceil M/2\rceil}$ en duración $V$. La pérdida es $\ge c\sqrt\ell M-Ks_M\gg q_M$. Para $j>M/2$ la pendiente $\mu=V/j$ pertenece al compacto ampliado por dos. Al cobrar todas las filas de esa subcaja y eximir sólo la última de visita se tiene duración cobrada $V$, aunque la fila terminal no haya recogido ninguna marca. La primera cota de (3) da la primera desigualdad de (7) por $W_j\le W_M$. La segunda sale de $L_j\le L$ y
$$
 g(V,M)-g(V,j)=2\sqrt V\,\frac{M-j}{\sqrt M+\sqrt j}.
$$
La elección aleatoria de $j$ se hace tras exigir ambas cotas simultáneamente.

Para $r=M-j$ se tiene $\Delta=|\mu-\lambda|/\ell\lesssim r/M$ y $j|\mu-\lambda|=\lambda r$. Al comparar $jv_*(\mu)$ con $Mv_*(\lambda)$, la pérdida de $r$ filas y el término de $d$ cuestan $O(r/\ell)$. Además $q_j(\Delta^2+\ell^{-1/2}\Delta)\lesssim r/\ell$. Queda el residuo $\ell^\beta q_M\ell^{-5/2}$ que ya pertenece al error de (3). Para $r\ge K'M^{1/3}$, eligiendo $K'$ suficientemente grande frente a $K$, la segunda desigualdad de (7) paga $C_\beta\ell^\beta r/\ell$ si $\beta<1$. En el resto $r/\ell\le K' M^{1/3}/\ell\le K' B_M$. Se toma $0<\beta<\min(1,\epsilon)$ dejando margen para los logaritmos. Esto cierra el signo bajo aun cuando $M$ supere cualquier potencia prefijada en [24], dentro del grado de ventana elegido.

**Comprobación alternativa del plano.** Sea $A_j=L_j-D_{\rm total}^{(j)}$ el máximo peso con visitas completas en las primeras $j$ filas a duración $V$, igual a $-\infty$ en inviabilidad, y $A_0=0$. Se tiene la identidad determinista
$$
                     h_F^\circ=\max_{0\le j\le M} A_j .
$$
En efecto un camino plano visita todas las filas hasta la terminal si ésta recoge una marca, y hasta la anterior en caso contrario. Recíprocamente, una cadena para $A_j$ con $j\ge1$ permite dejar las filas anteriores a $j$ en las últimas marcas recogidas, quedarse en $j$ hasta $y$ y dejar vacío el resto. Esto da también (7) tomando $j$ que maximiza $A_j$ y usando la cota de $D_{\rm total}$ en la subcaja. Sirve como control de la exención terminal.

**Precisión sobre la reflexión.** [M, (2.14)] identifica la semilla original en $[u,v)$ con la reflejada para extremos deterministas casi seguramente. Extender esa identidad a todas las marcas sería una implicación inválida. Con dos filas y palabra reflejada $1211$ cuya última marca cae en $y$, la semilla estricta sólo consigue dos, mientras que permitir la última salida en $y$ da tres. Ambas son viables. Este último caso corresponde a la llegada inicial en $u$ permitida por [M, (2.12)]. (3) de [25] se enuncia para los defectos reflejados y no requiere esa extensión.

Para cubrir también el campo original a extremos marcados basta observar que, tras reflejar [M, (2.12)] y permitir escoger la fila inicial con el aporte de $G$, la única relajación es permitir que la última salida hacia la terminal ocurra en $y$, dejando la terminal vacía. El plano sigue teniendo el mismo máximo de los $A_j$. La semilla relajada sigue dominando $A_M$. La monotonía en el perfil interpola los dos signos. Una reflexión fija de tiempo y filas en toda la ventana preserva la ley de los relojes y permite aplicar el mismo evento simultáneo. Así se evita una igualdad de semillas aun si los extremos fueron elegidos después de observar el ambiente.

Si se desean además todos los lados posibles en la propia definición reflejada, conviene especificar la admisibilidad. Con el orden desdoblado de [22, §1] se sale en el lado posterior de una marca incluida. Si se exige en cambio un primer salto en tiempo real estrictamente mayor que $x$ mientras se incluye una marca en $x$, la cota determinista $E^S\le D_{\rm total}$ puede fallar. Basta la palabra $12$ con el único $1$ en $x$. Para preservar (3) con salidas estrictas se usa la caja interior que excluye ambas marcas extremas, con la misma duración real. Su libre pierde a lo sumo dos y sus visitas completas dan una semilla admisible en la caja mayor. Por tanto $E^S\le 2+D_{\rm total}^{\rm int}$, suficiente por (3) ya demostrado para las visitas. El signo bajo sigue por los prefijos visitados siempre que cada salida recoja una marca incluida. Esta cautela adicional no hace falta para $(x,y]$.

Como prueba finita de las convenciones enumeré las 25 388 palabras de longitud cero a siete en una a cuatro filas, situando la última marca en $y$ cuando la palabra es no vacía. Comparé el máximo por prefijos con la optimización de las salidas en marcas, permitiendo y prohibiendo la salida en $y$. En ambos casos se verificó la fórmula del plano. Las semillas difirieron en 3 022 palabras, contando inviabilidades. El argumento determinista anterior da la justificación general.

## 6. Alcance de la precisión

El error de (3) dividido por $s_M$ cuesta a lo sumo una constante por
$$
 \ell^\epsilon\left(\frac1{\sqrt\ell M^{1/3}}
                      +\frac{M^{1/6}}{\ell}
                      +\frac{M^{2/3}}{\ell^4}\right).
$$
Permite una pérdida de potencia pequeña para cada $M\le\ell^{6-\xi}$ con $\xi>0$ fijo. En $M\asymp\ell^6$ los últimos dos términos dentro del paréntesis son de orden uno. La comparación sigue siendo válida a toda altura polinómica, sin concluir que la diferencia sea despreciable en escala de fluctuaciones en el punto crítico ni que necesariamente deje de serlo.
