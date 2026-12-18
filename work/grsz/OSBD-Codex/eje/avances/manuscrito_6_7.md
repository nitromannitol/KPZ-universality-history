# OSBD cerca del eje hasta el exponente 6/7

**Manuscrito de trabajo · 13 de diciembre de 2026.** Comparación simultánea en los dos signos para perfiles entre semilla y plano. Los capítulos conservan su numeración, con fórmulas locales en cada uno. Las claves de las notas previas se explicitan en el [mapa](../MAPA_EJE.md).

## 1. Teoremas y alcance

En cada columna $i$ un reloj de Poisson independiente de tasa uno cambia $h_i$ en una marca a $1+\max(h_i,h_{i-1})$. El vecino ausente tiene altura $-\infty$. Los perfiles están entre $S=(0,-\infty,\ldots)$ y $F=(0,0,\ldots)$. Se usan los mismos relojes para todos los reinicios en cada escala. El libre maximiza el número de marcas de tiempos estrictamente crecientes y columnas no decrecientes. Las pruebas de visitas trabajan después de reflejar tiempo y columnas. La pendiente temporal es duración por fila.

**Centro.** Para $\lambda\asymp\ell$ y $R_*=\lfloor\ell^6\rfloor$ se toma
$$
 v_*(\lambda)=R_*^{-1}\mathbb E
       [D_{\rm total}(R_*,R_*\lambda)\wedge\ell^{10}].
$$
En una caja de $R_*$ filas y duración $R_*\lambda$ con extremos deterministas se resta del libre el mejor peso con visitas a todas las filas. La diferencia vale $+\infty$ antes de truncar si las visitas son inviables. Este centro finito admite la expansión de [25, (2)] con los dos primeros términos explícitos de [06]. En el nuevo intervalo se usa el valor completo. Para la variación en $\lambda$ basta el coeficiente
$$
 d(\lambda)=\kappa p'(\lambda)
      =-\frac{\kappa}{\sqrt\lambda(1+\sqrt\lambda)^3},
             \qquad p(\lambda)=(1+\sqrt\lambda)^{-2}.
$$
La cota de la diferencia con la aproximación afín está en [25, (2)]. No se requiere identificar la derivada exacta de una forma límite.

**Comparación.** Sea $\ell\to\infty$. En una ventana polinómica de grado fijo, para toda caja de $M\ge1$ filas y duración $V$ con $\lambda=V/M$ comparable con $\ell$, salvo excepción de probabilidad $O_A(\ell^{-A})$ para cada $A>0$, simultáneamente,
$$
 \sup_{S\le G\le F}\left|P^{\rm raw}-B^{G,{\rm raw}}
                                  -M v_*(\lambda)\right|
    \le C_{\epsilon,A}\ell^\epsilon
                    (1+\sqrt{M/\ell}+M\ell^{-7/2})
            \quad(\epsilon>0).
$$
Se permiten extremos dependientes de los relojes. En el tiempo original se usa $[u,v)$ y en el reflejado $(x,y]$. El encierro entre redondeos temporales de [26, §2] sirve para todos los rectángulos de esta comparación. El cambio de centro se absorbe por [25, (2)] con $|\mu-\lambda|\le 2\Delta/M$ en una malla de paso $\Delta$. El teorema [25, (3)] trata también las visitas a intervalos con un término afín en su duración.

**Una altura y el campo.** Para $k=t^{a+o(1)}$ entero, $0<a<6/7$ fijo, $\ell=t/k$,
$$
   \frac{h_G(t,k)-t-2\sqrt{tk}+k v_*(\ell)}
        {\sqrt t\,k^{-1/6}}
      \ \Longrightarrow\ {\rm TW}_{\rm GUE}.
$$
Para el campo se usa $K=T^{a+o(1)}$, $\ell=T/K$, $\beta=1+\ell^{-1/2}$, $\tau=2T K^{-1/3}\beta^{1/3}$, $\sigma=\sqrt T K^{-1/6}\beta^{2/3}$. Se evalúa el núcleo reiniciado entre las imágenes de $(x,s),(y,t)$ por $(x,s)\mapsto(Ts+\tau x,\lfloor Ks\rfloor)$. Se resta
$$
        (T+2\sqrt{TK}-K v_*(\ell))(t-s)
                     +(\beta-d(\ell))\tau(y-x)
$$
y se divide por $\sigma$. En un acoplamiento que conserva la ley gráfica por índice, la diferencia absoluta con el directed landscape tiende a cero en probabilidad en supremo sobre cada compacto de $s<t$ y todos los perfiles. Las interpolaciones continuas de [26, §3] convergen en ley en la topología localmente uniforme y son asintóticamente equivalentes a los campos crudos. Se admiten perfiles elegidos mediblemente según el entorno.

| Objeto | Alcance | Prueba |
|---|---|---|
| Primer corrector explícito y ahorro colectivo | Dos signos hasta $a<7/9$ | [01]–[08] |
| Reinserción y suma de puntajes | Error simultáneo $\ell^\epsilon(L+\sqrt{ngL}+n^{2/3}g)$ para $n$ puntajes de tope $L$ y costo $g$ | [12]–[13] |
| Imposición de cortes, visitas en intervalos | Dos signos y campo hasta $a<9/11$ | [10], [14]–[17] |
| Omisiones y costos locales con duración | Error simultáneo $\ell^\epsilon(1+\sqrt{u/\ell})$ en $u\le\ell^6$ filas | [18], [20]–[21] |
| Visitas con sustracción afín, media del incremento | Intervalos y visitas completas bajo la hipótesis a altura ya alcanzada | [22] |
| Aumento del exponente de altura | De $P$ a todo $P<Y<2+2P/3$ desde tres, hasta todo $Y<6$ | [23]–[24] |
| Comparación con centro de caja determinista | Toda altura polinómica, ambos signos, incluye la terminal del plano | [25] |
| TW GUE y campo reiniciado | Todo $0<a<6/7$ fijo, con pendiente del campo corregida | [26] |

## 2. Recorrido de la prueba

Los capítulos [07] y [08] demuestran la geometría libre usada en los demás. Se usa [07, (B3)] para tres brazos disjuntos en los recortes. Se evita la inclusión de [T, §4] que falla en la palabra $2^N3^N1^N2^N1^N$ de [revisión de 02, §7](revision_02.md). Las referencias a [T, (B)] y [34, (TRm)] en el texto se usan en esa versión. Para [34, (Dur), (Sep), (AC1), (SP)] se usan [08, §§2–5]. El pivote y la cuenta de dos ceros de la primera fibra de [05] bastan en [08, §5] antes de usar la estimación completa del conteo.

Las dos omisiones de [01] se cobran conservando una rival y volviendo a muestrear sólo las bandas de omisión. Los puentes privados de [03, (8)] y la inversión en [04, §3] determinan el centro individual. El proceso marcado de [05] controla la suma de indicadores. Así [02] puede amplificar la cota en arcos cortos y recuperar una primera media a la misma altura para los largos. El puntaje realizable de [06] permite llegar hasta la última fila. Los capítulos [01]–[08] establecen el punto de partida con centro explícito y su resultado de menor rango.

El costo de las visitas de un intervalo se descompone por [10, (3)] al imponer cortes de la canónica. La suma de hojas menos los incrementos incluye exactamente los efectos colectivos. En [12] la reinserción distingue la selección de la entrada de la información de la banda. Una variación entre dos radios obliga a un retorno. Se elige el mayor radio en que se puede reconstruir el prefijo y se cobra el retorno también en la intersección con un fallo del radio mayor. Esto da un módulo en la pendiente y una estimación para las derivadas retrasadas de [13]. Se controla la suma con signo con una pérdida arbitraria por amplificación en bloques.

En [14] se preservan nueve cruces. Tras liberar las visitas, dos encuentros permiten injertar un tramo. En su ausencia, al menos siete de los ocho tramos tienen dos geodésicas disjuntas. La inducción recupera una proporción suficiente de cruces separados aun cuando el déficit bruto sea grande. Esto paga los incrementos no negativos. [15] obtiene el módulo del centro finito y el signo alto por agregación de puntajes locales. [16] mejora el signo bajo en dos etapas. A altura ya controlada se prueba la primera media por el precio de los cortes. Sólo después se sube una banda en la estimación simultánea, sin condicionar la ley de las subcajas a los tiempos elegidos. [17] trata la fila terminal, los redondeos, el centro y la topología.

En [18] se resta la contribución de la duración a la cuenta de omisiones. [20] prueba la estimación con la omisión al fallar la separación de pisos y exige tanto la separación como la lectura del prefijo en la selección de radio. En [21] se concentra el costo individual local con la misma corrección. El referente afín de [22] se sustrae a **cada testigo** para un intervalo de visitas, preservando su duración en la transferencia a celdas y haciendo aditivas las sustracciones en los cortes de una partición. [23] recupera el signo alto y el módulo del centro desde la altura anterior. [24] recupera el signo bajo sin presuponer el control en la altura a alcanzar.

[25] agrega piezas de tamaño apenas inferior a la altura crítica mediante la curvatura exacta del libre. Para la terminal $j$ del plano se impone la visita de las primeras $j-1$ filas y se cobra toda la duración incluida la última. [26] transfiere las estimaciones al campo, con la corrección de la pendiente necesaria ya para órdenes de altura en que la variación del primer término del centro es comparable con la escala de fluctuación.

## 3. Revisión y límites

Las revisiones internas independientes de los primeros capítulos se conservan en [01](revision_01.md), [02](revision_02.md), [03–04](revision_03_04.md), [05](revision_05.md), [06](revision_06.md), [brazos](revision_brazos.md), [07](revision_07.md) y [08](revision_08.md). Las de esta extensión están en [10](revision_10.md), [12](revision_12.md), [13](revision_13.md), [14](revision_14.md), [15](revision_15.md), [16](revision_16.md) y [17](revision_17.md). El capítulo [11] sobre dos retardos es un resultado auxiliar separado y la nota [09] es un plan. El orden de los cuantificadores en [12, (3)] fija la potencia del residuo antes del horizonte. El centro intermedio de [15, (1)] es el mismo para todas las precisiones. En [14] la cota pequeña se usa hasta $4\ell$ y las omisiones de padres pequeños se cobran en el interior. Las comprobaciones finitas de las revisiones no sustituyen las estimaciones uniformes.

Para el paso a $6/7$ se incluyen las revisiones de [18](revision_18.md), [20](revision_20.md), [21](revision_21.md), [22](revision_22.md), [23](revision_23.md), [24](revision_24.md), [25](revision_25.md) y [26](revision_26.md). El plan [19] queda fuera del manuscrito. Se especifica la altura mínima de los padres en [22, §4], cuyo olvido llevaría a una cota falsa incluso en tres filas según [revisión de 22, §1](revision_22.md). No se usan las variantes adicionales sugeridas en los informes.

El error de la comparación dividido por la escala de fluctuación incluye $M^{1/6}/\ell$ y $M^{2/3}/\ell^4$. En $M\asymp\ell^6$ ambos son de orden uno. Se necesita un margen estricto en la iteración y para concluir los dos límites. No se trata la igualdad ni se afirma que allí falle el límite. La revisión interna no sustituye el arbitraje externo.

## 4. Entradas de referencia y bibliografía

Las entradas asintóticas de Poisson LPP son [M, (3.1)] y [M, Prop. 14.14]. Para el argumento geométrico basta la tensión escalar del primero. La identificación del límite puntual y del límite conjunto del libre se conservan como teoremas de entrada. [Revisión de 06, §6](revision_06.md) explica también una vía desde la convergencia de hipógrafos y el límite marginal. La identificación del libre no se vuelve a probar desde primeros principios. Los datos bibliográficos y versiones son los de [M, referencias](../notas/osbd_revised.md#references). No se ha cotejado una edición externa en esta sesión.

* [M] [*Near-axis fluctuations in one-sided ballistic deposition*](../notas/osbd_revised.md), manuscrito revisado del proyecto, §§2–5, 12.1, 14.2–14.5.
* D. Dauvergne, M. Nica y B. Virág, *Uniform convergence to the Airy line ensemble*, arXiv 1907.10160v3, Cor. 6.5. Entrada de [M, (3.1)].
* D. Dauvergne y B. Virág, *The scaling limit of the longest increasing subsequence*, arXiv 2104.08210v3, Cor. 13.3 y resultados indicados en [M, §14]. Entrada para el campo libre.
* D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*, arXiv 1812.00309v7, Def. 10.1 y Teo. 10.9.
* S. Fallat, S. Lauritzen, K. Sadeghi, C. Uhler, N. Wermuth y P. Zwiernik, *Total positivity in Markov structures*, Annals of Statistics 45 (2017), 1152–1184, Prop. 3.4(ii). Marginalización MTP$_2$.
* [Mapa de las notas del proyecto](../MAPA_EJE.md). En especial [2] para el conteo, [4] para el empalme, [34] para la separación, [R] para el módulo y los puentes, [D] para los gradientes, [K] para el campo y [E15] para las estimaciones que se revisan y reemplazan. Cada capítulo indica los pasajes usados y los alcances que conserva.

## Capítulos de la prueba

- [07 · Tres brazos por repulsión conjunta a un tiempo](#capitulo-07)
- [08 · Geometría suficiente desde las colas escalares](#capitulo-08)
- [01 · Dos omisiones y el precio completo de la separación](#capitulo-01)
- [03 · El puente de inserción en todas las escalas](#capitulo-03)
- [04 · De la omisión al costo individual en cajas intermedias](#capitulo-04)
- [05 · Conteo interior por el perfil marcado](#capitulo-05)
- [02 · Amplificación por bloques y ahorro colectivo](#capitulo-02)
- [06 · Un costo local realizable y el campo completo](#capitulo-06)
- [10 · Precio de imponer cortes de la geodésica libre](#capitulo-10)
- [12 · Reinserción de una banda y ley del entorno del cruce óptimo](#capitulo-12)
- [13 · Sumas simultáneas de puntajes locales sobre la canónica](#capitulo-13)
- [14 · Separación de un óptimo de visitas y precio del corte sin tope de escala](#capitulo-14)
- [15 · Un centro físico finito y agregación de costos completos](#capitulo-15)
- [16 · Dos etapas de comparación bilateral con un centro de bloque](#capitulo-16)
- [17 · Ley puntual y campo reiniciado para $0<a<9/11$](#capitulo-17)
- [18 · Conteo de omisiones centrado por la duración canónica](#capitulo-18)
- [20 · Costo individual, pisos con peso y decorrelación en todas las escalas](#capitulo-20)
- [21 · Dos sumas canónicas con su duración efectiva](#capitulo-21)
- [22 · Visitas con sustracción de una función afín y separación de caminos](#capitulo-22)
- [23 · Jerarquía afín de costos completos](#capitulo-23)
- [24 · Iteración de la comparación bilateral hasta todo exponente de altura menor que seis](#capitulo-24)
- [25 · Un único centro en una caja determinista y estimación global por curvatura](#capitulo-25)
- [26 · Tracy–Widom GUE y campo reiniciado para cada $0<a<6/7$](#capitulo-26)

---

<a id="capitulo-07"></a>

## [07] Tres brazos por repulsión conjunta a un tiempo

**13 de diciembre de 2026.** Prueba para las ventanas de [02, §2], [06, §3] y [34, (TRm)]. Evita la convergencia a un paisaje de rango tres, la estimación de trapecios del límite, la amplificación por franjas y los determinantes de Airy a tiempos distintos. La única entrada de límite de líneas aquí es la de [R, §2, prueba de (MF1)], para las primeras tres a **un tiempo**. El argumento discreto de salidas de [revisión de 02, §8](revision_02.md) se usa y se verifica en §2.

### 1. Ventanas y enunciado

En $n\ge\ell^c$ filas deterministas de la ventana polinómica de [02] se usan relojes independientes de Poisson de tasa uno. $c>0$ es fijo y $\lambda\asymp\ell$. Sean
$$
 S=\sqrt\lambda\,n^{1/3},\quad W=S^2,\quad \mu=1+1/\sqrt\lambda,\qquad
 \Lambda=\log(2+\ell^{2P+4}).
$$
$K$ en una cota permite potencias fijas de $\Lambda$ y constantes. La entrada está en un intervalo determinista $I$ de longitud $\le\delta W$, y las salidas en $J$ de longitud $\le\Lambda^{C_0} W$. Los centros difieren de $n\lambda$ en $\le\Lambda^{C_0} W$. Fijamos $C_0$. Basta $\delta\in[\Lambda^{-B},1]$ para cualquier $B$ fijo positivo. Escribimos $a=\sqrt\delta$. Sea $\mathcal B_3$ el suceso de existencia de tres cadenas disjuntas en marcas entre entradas de $I$ y salidas de $J$, de déficit total $\le C_0+10$ respecto de sus **propios** libres. Entonces, para cada $A>0$,
$$
 \Pr(\mathcal B_3)\le K\delta^{9/8}+O_A(\ell^{-A}),                  \tag{B3}
$$
donde **el exponente de $K$ no depende de $B$**. Se fija $B$ antes de tomar $\ell$ suficientemente grande. Se admiten ambos límites laterales. La prueba permite reemplazar la tolerancia constante por $K_0 a S$ con una potencia de logaritmo $K_0$ fijada de antemano. Sólo se necesita la tolerancia constante en el uso principal.

La regularidad que se usa en el corredor de tiempos $n\lambda+[-\Lambda^{C_0+2},\Lambda^{C_0+2}]W$ es, para las primeras tres líneas RSK de un origen común, con escalera estricta $X_i$ o sin ella,
$$
 |X_i(y)-X_i(x)-\mu(y-x)|\le K(1+\sqrt{y-x}),\qquad
        0\le y-x\le 2W.                                         \tag{MC3}
$$
Vale simultáneamente salvo error de potencia arbitraria por [R, §2, (MF1)–(MF2)]: tomar el parámetro de cola $C_A\Lambda$, sumar en los intervalos de extremos enteros y redondear monótonamente. Se aplica a las sumas de las primeras $j\le3$ y se resta. El término de deriva en (MF2) es $\le K(y-x)/S$ en ese corredor. La prueba de (MF2) duplica intervalos hasta longitud $W$ hacia la izquierda o derecha y suma los errores en raíces de las secantes. En cada duplicación la cuenta total en la primera mitad domina el reparto binomial libre porque, fijada la palabra de etiquetas, adelantar saltos conserva el orden y favorece el piso. (MF1) resulta de la cola puntual de la primera línea y la logconcavidad de las dos brechas con los cuantiles de [R]. Esta versión no exige elegir la potencia de regularidad después de $B$.

### 2. Identidad discreta y reducción de las entradas

Denotamos aquí por $X_i$ las longitudes **sin** escalera de las filas del tableau hasta un tiempo dado, y por $G=X_1-X_2$, $H=X_2-X_3$ sus brechas. En una palabra de origen común y salidas $s\le t\le v$, el máximo $P_3$ de la suma de pesos de tres cadenas disjuntas en marcas es
$$
 P_3(s,t,v)=X_1(s)+X_1(t)+X_1(v)-
  \min_{\substack{s\le u\le t\le z\le v\\u\le w\le z}}
       \{G(u)+H(w)+G(z)\}.                                      \tag{R3}
$$
Se trabaja con tiempos entre letras, incluida la igualdad de salidas.

**Verificación de [revisión de 02, (R3)].** Tras un prefijo $s$ se insertan $N$ copias de una letra superior a todas las previas y posteriores, con $N$ mayor que la longitud original. Para $r\ge s$ sean $m_s(r)=\min_{[s,r]}G$, $b_s(r)=\min_{s\le w\le r}(H(w)+m_s(w))$. Las primeras tres longitudes después del bloque y hasta $r$ son
$$
 X_1(s)+N,\qquad X_1(r)-m_s(r),\qquad X_2(r)+m_s(r)-b_s(r).
$$
En efecto el subtableau original no cambia. La primera fila no agota las letras añadidas. En la segunda, cada aumento de $X_1$ trae una de ellas y cada aumento de $X_2$ retira una si queda. Su número es $G(r)-m_s(r)$ por reflexión. Las salidas acumuladas hacia la tercera son $X_2(r)-X_1(s)+m_s(r)$, donde cada aumento de $X_3$ atiende una si queda. La segunda reflexión da la tercera longitud.

Ahora insertar $2N$ copias de $B'$ después de $s$ y $N$ de $A'$ después de $t$, en ese orden si $s=t$, con $B'>A'$ mayores que todas las reales, $N$ mayor que el doble del largo original. La suma de las tres longitudes menos $3N$ es $P_3$ por Greene. En efecto a las dos cadenas que terminan antes se les pueden agregar los bloques. En un óptimo aumentado se usa cada bloque, ya que perder uno entero no se compensa con las letras reales. Ninguna cadena toma de ambos. Todas las copias se pueden asignar a una única cadena de cada bloque, manteniendo todas las letras reales. Éstas se detienen en o antes de la salida correspondiente. Esto da la otra desigualdad.
Sea $Y$ la forma con sólo el bloque $A'$. Aplicando dos veces el cálculo anterior, la pérdida a restar a la suma de los tres libres es $m_t(v)+b_s^Y(v)$. Antes de $A'$ el candidato a $b_s^Y(v)$ es $b_s(t)$. Dentro del bloque sólo aumenta la primera longitud. Pasado el bloque, el primer mínimo de $Y$ sigue siendo $m_s(t)$ y la brecha segunda es $G(r)-2m_t(r)+b_t(r)$. Para $t\le w\le v$ se tiene
$$
 m_t(v)+m_t(w)+\min_{w\le r\le v}(G(r)-2m_t(r))
             =\min_{w\le z\le v}G(z).
$$
Si el mínimo acumulado no baja, se cancela el término constante. Si baja, $G$ toca $m_t(w)$ antes de bajar porque sus pasos tienen tamaño a lo sumo uno. Entonces el mínimo interno es $-m_t(w)$ y ambos lados valen $m_t(v)$. Desarrollando $b_t(r)$ se obtiene el término de (R3) con $w\ge t$. El candidato $m_t(v)+b_s(t)$ cubre $w\le t$, y resulta (R3).

**Movimiento del origen.** Para $d=1,3$ y vectores ordenados de entradas $\mathbf x$ y salidas $\mathbf y$ llamamos $P_d(\mathbf x,\mathbf y)$ al máximo de peso total de $d$ cadenas disjuntas en marcas. Para $n$ grande $I$ precede a $J$. Se pueden ordenar las conexiones de cualquier familia preservando el peso total salvo $O_d(1)$ por las marcas de extremos. Retiradas esas marcas, se ordenan las etiquetas de fila activas $f_1\le\cdots\le f_l$ de caminos completados. Se reemplazan por
$$
 b_i=\min(n-l+i,\max_{j\le i}(f_j+i-j)).
$$
Las etiquetas resultantes son estrictamente crecientes y conservan la presencia de cada fila inicial. En efecto el máximo interior avanza de uno en uno o salta a $f_i$, y el tope rellena el sufijo afectado hasta $n$. Al agregar una nueva entrada por la izquierda el máximo de los caminos antiguos sólo puede subir y su tope no varía. Al retirar una salida por la derecha el máximo de los que quedan no varía y su tope sube. Las etiquetas son no decrecientes en el tiempo, el primero que entra ocupa el rango mayor y es el primero que sale. Las marcas se asignan cuando su fila está presente y los cambios se hacen en los huecos.

Sean $u_{i,k}$ los cortes al salir de la fila $k$ de la cadena $i$, con $i$ en orden de entrada. La separación se escribe $u_{i,k}\le u_{i+1,k-1}$ y el recorrido $u_{i,k-1}\le u_{i,k}$. Mínimos y máximos coordenados preservan estas desigualdades. Como el peso es suma de diferencias de cuentas, las dos tablas resultantes conservan el peso total en la convención de cortes semiabiertos. Recíprocamente las tablas separadas dan cadenas disjuntas. Así para $\mathbf x\le\mathbf x'$, $\mathbf y\le\mathbf y'$,
$$
 P_d(\mathbf x,\mathbf y')+P_d(\mathbf x',\mathbf y)
 \le P_d(\mathbf x,\mathbf y)+P_d(\mathbf x',\mathbf y')+O_d(1).
$$
Vale al centrar por $\mu\sum(y_i-x_i)$. Por esta desigualdad, al pasar de las entradas comunes en el borde izquierdo de $I$ a cualquier $\mathbf x$, la variación centrada queda encerrada entre las obtenidas tomando salidas todas en el extremo izquierdo o todas en el derecho de $J$, salvo $O_d(1)$. Invertir tiempo y filas en esas dos anclas convierte el cálculo en el de salidas dentro de una ventana de longitud $\delta W$ desde un origen común. Por (R3), para el mínimo triple sólo intervienen las oscilaciones de las brechas en esa ventana. Por (MC3) la variación centrada entera es $\le K a S$, también para $d=1$.

Se usan las variaciones escalares para las tres conexiones **originales**. El máximo triple con entradas y salidas ordenadas domina la suma de sus pesos salvo $O(1)$ por la construcción anterior. La suma de centros no cambia al ordenar. La variación para $d=3$ devuelve el máximo triple al origen común, sin comparar los tres libres individuales antes y después de ordenar. Por tanto (R3) en el origen común da como condición necesaria, con brechas estrictas ahora (se suma una unidad a cada una),
$$
 \exists\ u\le w\le z\text{ en }J:
             \qquad G(u),\, H(w),\, G(z)\le K a S .              \tag{T}
$$
No se utilizó la inclusión inválida de [T, §4] señalada en [revisión de 02, §7].
### 3. Dos brechas a un tiempo por positividad total

En el corredor sea $p(g,h)$ la ley de las dos primeras brechas estrictas a tiempo fijo. Para $1\le d\le e\le c_1 S$,
$$
 \Pr(G\le d,H\le e)\le C(d/S)^3(e/S)^5.                          \tag{P3}
$$
Primero, cada brecha por separado tiene cola inferior $\le C(d/S)^3$ en el umbral $d$. Para $G$ es [M, Prop. 5.8]. Para $H$ se retira el factor $(v_2-v_3)^2$ en [M, Lema 5.5], se conservan las desigualdades estrictas y se aplica el Lema 5.6. La media de $H$ es $\ge c S$ por la convergencia de las tres primeras líneas a un tiempo a tres valores estrictamente ordenados, como en [M, Lema 5.7] con la entrada de [R, §2]. La escala de ese teorema es comparable con $S$ en todo el corredor.

Ahora retiramos un factor **distinto**, $(v_1-v_3)^2$. En la función de [M, Lema 5.5], con $v_i=x_i+b$ y $b$ entero de traslación, fijamos $v_2=0$ y sumamos en $b,v_4,\ldots,v_n$. Los factores restantes son núcleos de diferencias logcóncavas (Poisson, orden estricto, cuadrados positivos con el orden). El producto es MTP$_2$ y la marginal sigue siendo MTP$_2$ por [M, (E3)], primero en cajas finitas y después por límite. El resultado, salvo normalización común, es $p(g,h)/(g+h)^2$ como función de $v_1=g$ y $v_3=-h$. Así, para $g\le g'$, $h\le h'$,
$$
 p(g,h)p(g',h')\le
 \left(\frac{(g+h)(g'+h')}{(g+h')(g'+h)}\right)^2 p(g,h')p(g',h).
$$
Tomamos $g\le d$, $h\le e$ y $g',h'\ge c_1 S$. La probabilidad de este último par de desigualdades supera $1/2$ eligiendo $c_1$ pequeño por las dos cotas marginales. El factor entre paréntesis es $\le C e/S$. Al sumar y usar una vez más las dos cúbicas se obtiene (P3). Este paso es lo que permite evitar las correlaciones de Airy en varios tiempos.

### 4. Precio condicional de la primera brecha

Usamos un centro determinista $x$ de la malla y dos semiventanas de longitud $U$ con $U\asymp \rho^2 W/\Lambda^{C_2}$, $a^{1/4}/4\le\rho\le1$. Se elige $C_2$ grande fijo. Sea $L=K_1 a S$ el umbral de (T) ampliado por (MC3) al redondear en tiempo a una malla de paso $a^2 W$. Aquí $K_1$ es un polilogaritmo de exponente ya fijado. En esta sección podemos suponer que $a\le\Lambda^{-C_3}$ con $C_3$ suficientemente grande después de $C_2$. Para $a$ mayor (B3) es trivial aumentando $K$ con potencia fija. Así $1\ll L\ll\sqrt U$ y $U$ crece como potencia de $\ell$.

Se revelan las puntas y el exterior de las dos primeras líneas y las demás líneas completas. En las realizaciones que satisfacen (MC3) con $G(x)\le L$ y $H(x)\ge\rho S/2$, los datos revelados cumplen estas condiciones:
* Las dos alturas extremas en cada lado tienen distancia $g_0,g_1\le K\sqrt U$ y cada desplazamiento cruzado es comparable con $U$.
* El piso de la tercera línea se mantiene a distancia $\ge\rho S/4$ bajo la cuerda de la segunda en todo el intervalo.

Se sigue comparando con las rectas de pendiente $\mu$ desde $x$, pues el error en cada una es $\le K(1+\sqrt{2U})$, con la potencia de (MC3) anterior a $C_2$. Las condiciones de puntas y piso son exteriores y se mantienen al descartar la regularidad y la brecha $H(x)$ del suceso interior.

Condicionalmente, los dos puentes son de Poisson independientes dados sus incrementos, sometidos a orden mutuo estricto y a ese piso. La propiedad de Gibbs se sigue de RSK, o del núcleo de Karlin–McGregor con transformada de Doob de [M, §4] como en [R, §2]. La probabilidad de orden sin piso bajo los puentes libres es
$$
 1-\prod_{j=1}^{g_0}\frac{b+j}{b+g_1+j}
 \asymp \min(1,g_0g_1/U),                                       \tag{O}
$$
con $b$ la altura final inferior menos la inicial superior. Es reflexión al primer encuentro o el determinante de tamaño dos. Se usa $b\asymp U$ para estimar el producto. La probabilidad libre de cruzar el piso es de potencia arbitrariamente pequeña por concentración de los saltos uniformes en la cuerda, ya que $(\rho S)^2/U\gtrsim\Lambda^{C_2}$. En particular la probabilidad conjunta de aceptación es $\gtrsim\min(1,g_0g_1/U)$ al ser las brechas estrictas enteras positivas.

En el centro, bajo los puentes libres, la probabilidad de diferencia en $[1,L]$ es $\le C L/\sqrt U$ por la masa puntual binomial máxima. Salvo error exponencial en $U$, los desplazamientos cruzados de ambas mitades son comparables con $U$ por concentración binomial y las condiciones de puntas. Condicionados los valores centrales con esa diferencia, el orden en las dos mitades cuesta $\le C g_0 g_1 L^2/U^2$ por (O). Se ha quitado el piso sólo en el numerador. Dividiendo por la aceptación y usando $g_0g_1\le K U$ se obtiene
$$
 \Pr(G(x)\le L\mid\text{exterior admisible})\le K(a/\rho)^3.      \tag{C}
$$
Aquí la notación significa una cota para cada dato exterior que cumple las dos condiciones, casi seguramente. Para dos ventanas disjuntas con sus exteriores comunes, las leyes interiores son producto. Ninguna estimación de este apartado condiciona un puente a (MC3).
### 5. Suma de los ensayos en la malla

Redondeamos los tres tiempos de (T) por el mismo mapa creciente de paso $a^2 W$, ampliando $J$ una celda a cada lado. Hay a lo sumo $K a^{-2}$ posiciones. Se conservan las tres desigualdades con umbral $L$ por (MC3). Escribimos $x\le y\le z$ para los tres puntos y
$$
 d_*=\min(H(x),H(z))/S.
$$

* Si $d_*\le a^{1/4}$, en uno de los puntos de malla hay $G\le L$ y $H\le a^{1/4}S$. Por (P3) esto cuesta en total $\le K a^{-2}a^3(a^{1/4})^5=K a^{9/4}$.
* Si $a^{1/4}<d_*\le a^{1/8}$, tomamos intervalos diádicos $\rho\le d_*\le2\rho$ con $\rho\ge a^{1/4}/2$. En el extremo donde se realiza el mínimo se tienen $G\le L$, $H\le2\rho S$. En el otro se tiene $H\ge\rho S$. Ese otro extremo está a distancia al menos $3U$ del punto medio $y$, pues $H(y)\le L$ y (MC3) prohíbe variar $\rho S-L$ en $3U$. Por tanto su ventana no contiene el extremo mínimo. Condicionamos sólo alrededor de ese otro extremo, usamos (C) y cobramos (P3) en el mínimo. Se ha conservado el ensayo exterior del mínimo, y se puede olvidar $y$ por completo. El costo por escala, sumando **pares** de puntos y las dos orientaciones, es
$$
 K a^{-4}a^3\rho^5(a/\rho)^3
       = K a^2\rho^2\le K a^{9/4}.
$$
* Si $d_*>a^{1/8}$, tomamos $\rho=a^{1/8}$. Ambos extremos están a distancia al menos $3U$ de $y$ por el mismo argumento. Las dos ventanas son disjuntas y $H(y)$ se observa fuera. Aplicando dos veces (C) y la cota cúbica marginal en $y$, y sumando **ternas**, el precio es
$$
 K a^{-6}(a/\rho)^6 a^3=K a^{9/4}.
$$

Las constantes de regularidad, los umbrales y los radios de los puentes se fijan antes de la condición $a\le\Lambda^{-C_3}$. Al crecer $B$ los pasos de malla y las longitudes físicas de los puentes siguen creciendo como potencias para $\ell$ suficientemente grande. La suma en las escalas diádicas cuesta a lo sumo otra potencia fija de $\Lambda$ independiente de $B$, pues $|\log a|\le B\log\Lambda$ para $B$ fijo. Se ha descartado la regularidad antes de cada desintegración, pagando su fallo una sola vez en la caja. Esto prueba (B3).

En [02, §2] se aplica con $n$ la altura del borde recortado, otra potencia de $\ell$ como mínimo, y $C_0$ prefijado por la localización. El ancho de entrada es $\delta W$, la de salida $K W$. El costo de recursión después de cubrir las entradas de **un** borde es $\le K'\delta^{1/8}+O_A(\ell^{-A})$, suficiente al tomar $B$ grande. En el borde opuesto se invierten filas y tiempo y se permiten las marcas perdidas en extremos. En (TRm) y (OC) de [34] se usa el mismo razonamiento. No se reivindica aquí el exponente $b<3/2$ general de [T].
### 6. Versión con sólo una entrada de límite escalar

Se puede prescindir incluso de la convergencia conjunta de tres líneas usada en §§1 y 3. Aquí verificamos la porción de [revisión de brazos, §§5–6](revision_brazos.md) que hace falta, a un único tiempo determinista $t\ge n$. Basta la tensión de la primera partícula en torno a $e=(\sqrt t+\sqrt n)^2$ a escala $s=\sqrt t\,n^{-1/6}$, uniforme para $t\ge n$, al crecer $n$. En el corredor del lema se tiene $s\asymp S$. La tensión se sigue de [M, (3.1)] y la identificación RSK con una unidad de escalera en el centro.

Sea $\pi_t$ la masa de Poisson de media $t$ y
$$
 e^{-t u}(1+u)^x=\sum_{j\ge0}P_j(x)u^j,\qquad
 \phi_j(x)=\sqrt{j!\,\pi_t(x)/t^j}\,P_j(x).
$$
Multiplicando dos generatrices y promediando se obtiene $e^{tuv}$, por lo que las $\phi_j$ son ortonormales. Las $n$ partículas estrictas tienen peso proporcional a $\Delta(x)^2\prod\pi_t(x_i)$. Por los grados y coeficientes líderes esto es el cuadrado del determinante de las $n$ primeras funciones. Por Cauchy–Binet las probabilidades de ocupación en uno y dos sitios distintos son $K_n(x,x)$ y $K_n(x,x)K_n(y,y)-K_n(x,y)^2$ con
$$
 K_n(x,y)=\sum_{j=0}^{n-1}\phi_j(x)\phi_j(y).
$$
Para verlo directamente se multiplican los pesos en cada sitio por $1+f(x)$ con $f$ de soporte finito y se extraen los coeficientes del determinante de la matriz de Gram resultante. En particular las cuentas en conjuntos tienen varianza a lo sumo su media y la media de ocupación de cada sitio es creciente en $n$ a $t$ fijo.

**Cuantiles de la tercera partícula.** Con $n_j=n-\lfloor C_4 j n^{1/3}\rfloor$, $0\le j<20$, se elige un radio común $C_5s$ para que cada primera partícula de la ley de $n_j$ esté con probabilidad $\ge3/4$ en el intervalo de ese radio centrado en $(\sqrt t+\sqrt{n_j})^2$. Se elige $C_5$ usando la tensión uniforme para $n_j\in[n/2,n]$, y después $C_4$ grande fijo. Para $n$ grande los veinte intervalos son disjuntos por la derivada del centro, $1+\sqrt{t/n_j}$, y están a distancia $\le C_6s$ de $e$. La media $\mu_0$ de la cuenta de partículas de la ley de $n$ en su unión es al menos 15 por monotonía de la diagonal. Por Chebyshev la probabilidad de que haya dos o menos es $\le\mu_0/(\mu_0-2)^2<1/8$. Junto con la cota superior de la primera línea, las primeras tres partículas están con probabilidad $\ge3/4$ en $[e-C_6s,e+C_6s]$ aumentando $C_6$.

**Cota de ocupación.** En este intervalo $K_n(x,x)\le C_{6}'/s$. En efecto sea $\theta=n^{-1/3}$, $p=e^{-\theta}$, $r=1-p$. Para $Y=\operatorname{Bin}(x,p)+\operatorname{Pois}(tr)$ de sumandos independientes, promediar la generatriz muestra que $P_j$ es autofunción de la transición $x\mapsto Y$ de autovalor $p^j$. Esta transición es reversible para $\pi_t$, por la representación de la pareja estacionaria mediante un Poisson común de media $tp$ y dos independientes de media $tr$. Tiene raíz estocástica del mismo tipo con parámetro $\sqrt p$, por composición del adelgazamiento. Conjugando por $\sqrt{\pi_t}$ y aplicando Bessel a esa raíz contra el vector del sitio $x$,
$$
 K_n(x,x)\le e^{n\theta}\sum_{j<n}p^j\phi_j(x)^2
       \le e^{n\theta}\Pr(Y=x).
$$
Así se evita una hipótesis de completitud. Para $q=\sqrt{x/t}$, en el intervalo indicado $q\ge1$ cuando $n$ es grande. Inclinando por $q^Y$ el sumando de Poisson tiene media $trq$, luego la masa puntual bajo la inclinación está acotada por $C/\sqrt{t\theta}=C/s$. El logaritmo del factor restante es
$$
 n\theta+x\log(1-r(q-1)/q)+tr(q-1)
 \le n\theta-t(q-1)^2(r+r^2/2)\le C_{6}''.
$$
Se usaron $\theta-r-r^2/2=O(\theta^3)$ y $|n-t(q-1)^2|=O_{C_6}(n^{1/3})$ por la elección del intervalo. Esto prueba la cota de ocupación.

Por la fórmula de dos sitios, la probabilidad de alguna pareja a distancia $\le d$ en ese intervalo es $\le C_{6}'''d/s$ para $1\le d\le s$. Al tomar $d=\lfloor c' s\rfloor$ con $c'$ pequeño, hay probabilidad $\ge1/2$ de que las dos brechas superiores sean ambas $\ge c's$ (ajustando el redondeo). Se sigue la cota de media inferior para ambas que se usó en §3. La cota de cuantiles también acota superiormente una mediana de cada brecha por $2C_6s$. Como las masas de ambas son logcóncavas por [M, Lema 5.5] aplicado a cada par, las colas son logcóncavas y decrecen exponencialmente en unidades $s$. Esto da la entrada de brechas para (MF1) y (MC3). Por tanto (B3) y la repulsión de [M, Prop. 5.8] en los rangos necesarios se obtienen con las identidades finitas y la entrada escalar, sin usar ninguna convergencia de líneas adicionales.

---

<a id="capitulo-08"></a>

## [08] Geometría suficiente desde las colas escalares

**13 de diciembre de 2026.** Esta nota precisa una cadena de prueba de los insumos geométricos de [01]–[06]. Se acotan los rangos a los efectivamente usados. Se sustituyen las rutas por pesos exponenciales de enlaces y por convergencia de campos de rango múltiple. Las referencias a [34] identifican los resultados sustituidos.

### 1. Escalas y cola a un punto

Como en [02, §1], las filas son relojes independientes de Poisson de tasa uno en una ventana polinómica en $\ell$, $D=\sqrt\ell$, $s_r=D r^{1/3}$, $w_r=s_r^2$, $\Lambda=\log(2+\ell^{2P+4})$. La pendiente temporal de referencia está en $[c\ell,C\ell]$ y se amplía el compacto por factores fijos cuando haga falta. Las expresiones $K$ permiten potencias fijas de $\Lambda$. En cada evento simultáneo el fallo se exige $\le C_A\ell^{-A}$ para $A$ arbitrario, permitiendo ajustar constantes. Se admite incluir los límites laterales en ambos tiempos de corte. El libre $L$ de $r$ filas de duración $v$ tiene forma $g(v,r)=v+2\sqrt{vr}$.

La entrada escalar es la tensión uniforme de $(L-g)/(\sqrt v\,r^{-1/6})$ cuando $r\to\infty$, $v\ge r$. Basta [M, (3.1)] por extracción de subsucesiones. La cola exponencial [M, Lema 14.13] sigue de la logconcavidad de la masa de la primera partícula y la tensión. Para ver la logconcavidad con [M, (E3)], en la representación de [07, §3] con **todos** los factores de Vandermonde, se mantienen $v_1$ y el parámetro de traslación $b$ y se suman las demás coordenadas. La marginal es TP$_2$ y es una función de $v_1-b$, luego esa función es logcóncava. La suma en semirrectas también es logcóncava por el mismo argumento con un indicador de orden. Dos cuantiles a distancia $O(\sqrt v\,r^{-1/6})$ y la concavidad de los logaritmos dan la cola exponencial en ambas direcciones. La ley de partículas, con masa proporcional a $\Delta(x)^2\prod\pi_v(x_i)$, se obtiene por RSK y las dos fórmulas de dimensiones de [M, §4]. Para (MC), dos y tres líneas, y las repulsiones puntuales se usa [07, §§1,3,6]. La ley condicional de puentes con pisos se precisa en §4.

### 2. Duración por la curvatura exacta

Para $\theta\asymp\ell$ sea
$$
 T_\theta(v,r)=(1+\theta^{-1/2})v+\sqrt\theta\,r,\qquad
 d=\sqrt v-\sqrt{\theta r}.
$$
La identidad $g=T_\theta-d^2/\sqrt\theta$ da simultáneamente, para $r\ge r_0$ fijo suficientemente grande y **toda** duración,
$$
 L\le T_\theta-\frac{d^2}{2\sqrt\theta}
       +C_A(\Lambda s_r+\Lambda^2 D r^{-1/3}).                   \tag{1}
$$
En efecto para $v\ge r$ se encierra por tiempos enteros y se usa la cola superior anterior. El error es $\le C_A(1+\Lambda\sqrt v\,r^{-1/6})$. Se sustituye $\sqrt v=\sqrt{\theta r}+d$ y se absorbe la parte en $|d|$ por la mitad del cuadrado y el último sumando. Para $v<r$ se encierra en una duración entre $r$ y $r+2$. Su cota $O_A(r+\Lambda r^{1/3})$ es menor que $\sqrt\theta\,r/2$ para $\ell$ grande. Para $1\le r<r_0$ se omite el cuadrado. Por Chernoff simultáneo por filas el exceso sobre cualquier duración $u$ es $\le C_A(\sqrt{u\Lambda}+\Lambda)$. Al restar $u/\sqrt\theta$ y sumar se obtiene $C_A\Lambda D$. Sólo se usaron uniones polinómicas antes de insertar $\theta$. Para alturas $r$ crecientes como potencia, (1) implica en particular [02, (G3)] para pendientes fuera de $[\theta/2,2\theta]$ por el cuadrado.

Para una cadena de déficit $b$ en $H$ filas y pendiente $\theta$, sea $v$ la duración de cualquier subfranja de $h\ge c_0\Lambda^{12}$ filas. Cuando $h\le H\le 2h$, la cola inferior simultánea por redondeo interior da peso $\ge T_\theta(H\theta,H)-C_A\Lambda s_H-b$. Se aplica (1) a la subfranja y sus dos complementos, con error agregado $\le C_A'\Lambda s_h$ por $h^{1/3}\gg\Lambda$. Luego
$$
 |d|\le C_A D h^{1/6}\sqrt{\Lambda+b/s_h},\qquad
 |v-h\theta|\le C_A w_h\sqrt{\Lambda+b/s_h}                       \tag{2}
$$
cuando $h^{-1/3}\sqrt{\Lambda+b/s_h}$ es suficientemente pequeño. En $H>2h$ se encaja el segmento en otros de alturas que se duplican, truncando al llegar a $H$. Cada uno hereda déficit $\le b$. De arriba hacia abajo se suman los errores relativos, dominados por las dos progresiones $\sqrt\Lambda\,r^{-1/3}$ y $\sqrt{b/D}\,r^{-1/2}$. Si $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$, se permanece en el compacto ampliado y vale (2) con constante mayor. Así se recuperan (Dur) y [02, (D)] en los tamaños usados. La variante con $\sqrt\Lambda$ para $b\le s_h$ permite la cuenta siguiente. Los $c_0$ fijos toman en cuenta las fracciones de una banda de tamaño polilogarítmico.
### 3. Separación (Sep) para alturas de potencia

En toda franja de altura $h\ge\ell^\gamma$, $\gamma>0$ fijo, de manera simultánea, dos cadenas disjuntas en marcas con déficit $\le s_h/\Lambda$ cada una, de las cuales la primera tiene pendiente comparable, pasan a distancia $\ge w_h/\Lambda^3$ en alguno de los cortes de una malla determinista con $O(\Lambda)$ cortes. Se puede multiplicar el umbral por cualquier constante fija. La malla incluye los dos extremos. Para pedir cortes internos se usa una subfranja central con la tolerancia reducida por una constante fija. Todas las aplicaciones de [01], [02], [04] tienen esta altura mínima y permiten las constantes de fracción. No se precisa (Sep) en alturas polilogarítmicas.

**Ventanas pequeñas.** Sea $r$ de orden al menos potencia y $\delta=\Lambda^{-6/5}$. Fijemos dos intervalos deterministas de longitudes $\le C\delta w_r$ con pendiente entre sus centros comparable. En esas filas, la probabilidad de dos cadenas disjuntas en marcas con los extremos respectivos en los intervalos y déficits $\le C\sqrt\delta\,s_r$ es
$$
 \le C'(\log\Lambda)^{C'}\delta^{3/2}.                             \tag{3}
$$
Usamos la prueba de [34, (Vent)] con $r$ de potencia y $\delta$ variable. La versión de dos cadenas de [07, §2] desde origen común y hasta $s\le t$ da
$$
 P_2(s,t)=X_1(s)+X_1(t)-\min_{[s,t]}(X_1-X_2)
$$
para longitudes sin escalera. Se obtiene con un único bloque artificial, restando su longitud de la suma de las dos primeras. La misma comparación cuadrangular e inversión traslada los extremos al par de centros. El error de cada libre escalar y del máximo doble, tras restar la tangente de la pendiente de los centros, es a lo sumo una constante por el módulo centrado de las dos líneas de las anclas sobre ventanas de longitud $C\delta w_r$, más $O(1)$. Se compara la suma de los dos libres **de los pares originales** y el máximo de pares disjuntos, y los centros se cancelan.

Para este módulo se necesitan sólo potencias de $\log\Lambda$. Damos el argumento de [R, (MF2)] en este caso. En una ventana determinista de longitud $l=C\delta w_r$, ensáyense los $2^j$ intervalos diádicos de longitud $l2^{-j}$ hasta longitud entre $1/2$ y uno. Use el parámetro de cola $C_1(\log\Lambda+j)$, con $C_1$ suficientemente grande. La suma de fallos es $\le \Lambda^{-10}$, pues por intervalo se paga a lo sumo
$C(1+\log(w_r/l)+j)\exp(-c C_1(\log\Lambda+j))$. Por (MF2) y resta, el incremento centrado en cada intervalo cuesta a lo sumo
$$
 C\left(\sqrt{l2^{-j}(\log\Lambda+j)}+(\log\Lambda+j)
        +l2^{-j}(\log\Lambda+j)/s_r\right).
$$
El corredor de la secante es de radio constante en $w_r$ porque la pendiente se adapta a los centros verdaderos de las ventanas. Una cadena de intervalos diádicos y el último resto por monotonía suman a lo sumo $C\sqrt l\,(\log\Lambda)^C+C\Lambda^2\le C'\sqrt l\,(\log\Lambda)^{C'}$. Se usaron sólo un número acotado de anclas. Así en el par de centros la primera brecha estricta es $\le C\sqrt\delta\,s_r(\log\Lambda)^C$ por Greene si existen las dos cadenas, salvo el fallo anterior. La repulsión cúbica da (3).

**Itinerarios.** Dividimos $h$ en $N=\lceil\Lambda\rceil$ tramos equilibrados de alturas $r_i\asymp r=h/N$. Sea $b=s_h/\Lambda$. Para cada tramo $b/s_{r_i}=O(\Lambda^{-2/3})=o(\sqrt\delta)$. Por (2) aplicado a la primera cadena, la duración del tramo es $r_i\lambda+O_A(\sqrt\Lambda w_r)$ si $\lambda$ es su pendiente global. Aproximamos $\lambda$ por una malla de paso $\ell r^{-1/3}$, agregando $O(w_r)$. En cada frontera se indica la celda de tiempo de longitud $\delta w_r$ de la primera cadena. Para celda previa y pendiente de malla fijas sólo hay $C_A\sqrt\Lambda/\delta$ opciones de celda siguiente. Si falla la separación, la segunda cadena cae en las celdas ampliadas una unidad a cada lado, pues $\delta w_r\asymp w_h\Lambda^{-6/5-2/3}\gg w_h/\Lambda^3$. Para cada itinerario candidato la pendiente de cada pareja de celdas es comparable. Cada restricción sigue teniendo su propio déficit $\le b$ por sustitución. Los ensayos (3) tienen filas disjuntas y son independientes al fijar el itinerario determinista, sin exigir (2) dentro de la probabilidad. Por franja, celda inicial y pendiente de malla, se obtiene la cota
$$
 \left(C_A\sqrt\Lambda\,(\log\Lambda)^{C'}\delta^{1/2}\right)^N
 =\left(C_A\Lambda^{-1/10}(\log\Lambda)^{C'}\right)^N.
$$
Es menor que cualquier potencia requerida, incluso sumando el número polinómico de opciones iniciales. Sólo se agrega el fallo común de (2). Esto evita la hipótesis (S1) de enlaces con momentos exponenciales. En las demás notas se puede usar esta malla en lugar de la de $O(\Lambda^2)$ cortes.
### 4. Gibbs, techos y anticoncentración

**Puentes.** Dado el terminal de forma, el tableau de registro estándar es uniforme, y los tiempos de salto de la forma completa, fijado su número, son estadísticos de orden de uniformes independientes. Se sigue directamente de la biyección RSK para la palabra de marcas de filas equiprobables, sin fijar las multiplicidades por letra. Las trayectorias de las longitudes RSK son por tanto puentes independientes de Poisson con orden débil entre líneas, o estricto para las partículas con escalera. En particular, dadas las puntas en varias ventanas, las líneas inferiores completas y el exterior de las líneas retenidas, la ley es el producto de puentes en esas ventanas con su orden y sus pisos. Aclárese que el terminal de forma se puede incluir al fijar el exterior. Esta afirmación tiene el mismo sentido bajo la inversión temporal y de filas. En [04, §3] se conserva información adicional sobre las filas originales y se usa allí una inversión más precisa.

Quitar un piso aumenta la probabilidad de un techo decreciente en las alturas físicas. Se puede probar en malla temporal, con incrementos Poisson, usando MTP$_2$ de la ley con orden. Cada factor de transición es una diferencia logcóncava y cada indicador de orden es MTP$_2$. La ley asociada condicionada al piso, suceso creciente, eleva las esperanzas crecientes. Se pasa a mallas densas anidadas con puntas fijas. Por finitud de saltos, y ausencia casi segura de saltos simultáneos, el orden y las restricciones internas se detectan en la unión de las mallas. Para los techos usados en [04, §2] y [05, §4] se preserva el orden del primer par, y la cara opuesta se refleja contra el techo sólo después de retirar pisos.

**Cociente de tres puentes.** Para recordar [R, (2)], sean tres puentes crecientes de longitud $U$, con comienzos $0,a,a+b$ y finales $y_1<y_2<y_3$, incrementos cruzados comparables con $U$. Si los dos inferiores están condicionados a orden estricto, la probabilidad de orden total es a lo sumo $C(D_0D_1/U)^2$ con $D_0=a+b$, $D_1=y_3-y_1$. Por reflexión al primer encuentro se divide el determinante triple por el del par y la transición del tercero. Sacando horizontales y factoriales comunes queda, con $f(y)=(y)_{\underline a}$, $g(y)=(y)_{\underline{a+b}}$, $\Delta_{ij}f=f(y_j)-f(y_i)$,
$$
 \frac{\Delta_{23}g-\Delta_{23}f\,\Delta_{12}g/\Delta_{12}f}{g(y_3)}.
$$
El cociente de diferencias unitarias $\nabla g/\nabla f=(a+b)(y-a+1)_{\underline b}/a$ es creciente. Estimando la diferencia de sus medias por $D_1$ veces su máxima diferencia unitaria, y multiplicando por $D_1\max\nabla f$, el numerador es a lo sumo $D_1^2 b(a+b)(y_3)_{\underline{a+b-2}}$. Esto da la cota. Si el par condicionado es el superior se invierten tiempo y signo. Añadir una unidad al techo para pasar de desigualdad débil a estricta cuesta una constante en los diámetros usados.

**Anticoncentración en un corte.** Dada una caja determinista de pendiente comparable, consideramos un corte fijo $f$ con al menos $c h$ filas a cada lado, $h\ge\ell^\gamma$. Sea $b\ge0$ con $(b+1)/s_h\le\ell^{-\gamma'}$, $\gamma'>0$. Para una separación $\ge c_1 w_h/\Lambda^3$ en el corte,
$$
 \Pr\{\text{dos cadenas de déficit }\le b\text{ separadas}\}
                 \le K(b+1)/s_h+O_A(\ell^{-A}).
$$
Si una es la canónica y $W$ es un costo no negativo de su restricción y los relojes de una sola cara del corte, acotado por un polinomio, vale
$$
 \mathbb E[W\,{\bf1}_{\{\text{rival separada de déficit }\le b\}}]
       \le K(b+1)\mathbb E W/s_h+O_A(\ell^{-A}).                   \tag{4}
$$
Son los usos de [34, (AC1)] en [01]–[06]. En la primera cota se elige cualquier portadora y en la segunda se elige la canónica. La cara cobrada se conserva. En la versión de peso uno se elige cualquiera para conservar.

En efecto en el corte el libre es $\sup(A+C)$ con las dos caras independientes. Para mover la otra cara se usan celdas de longitud $l=c_1w_h/(8\Lambda^3)$ con sus dos vecinas. Por (2) la posición de una portadora de déficit $\le b$ está en el corredor de ambos perfiles de radio $K w_r$ alrededor del tiempo característico respectivo en cada cara de $r$ filas. Las tres celdas caben. Por (MC3) en la primera línea de la cara a mover, el número $n$ de saltos en las vecinas es comparable con $l$ y la diferencia de cuentas de las vecinas es $\le K\sqrt l$. Si $l$ supera $w_r$ por un factor fijo, basta subdividir un número acotado de veces.

Se fijan las puntas del puente sobre las tres celdas, los saltos de la central (sus tiempos y cantidad, sin su altura de base), el exterior y el piso. En las vecinas se usan dos listas de $n$ tiempos independientes uniformes y un reparto $j,n-j$ binomial de parámetro $1/2$, con el indicador de piso en el peso. La ley se entiende en la orientación creciente de esa cara. Sólo se usa el prefijo de cada lista de la longitud asignada. Aumentar $j$ en $d$ eleva la curva exactamente en $d$ en la celda central y entre cero y $d$ en las otras dos. Conserva el piso. Los máximos en la central y fuera de las tres celdas debían distar a lo sumo $b$. Son respectivamente afín de pendiente uno y constante, dando $\le 2b+3$ índices posibles. Con los datos regulares hay $\gtrsim\sqrt l/K$ imágenes de peso comparable por índice, con incrementos enteros $d>b+1$, por el cociente de las masas binomiales en el rango $|j-n/2|\le K\sqrt l$. La potencia de $K$ en el número de imágenes se elige después de la del desequilibrio. En cada imagen todos los óptimos cruzan en las tres celdas. Para peso uno esto basta. En (4) se mantiene el cruce extremo de la canónica y su restricción en la cara fija. En efecto el máximo sube exactamente en $d$ y el conjunto de cruces óptimos se reduce conservando el último, con sus límites laterales. La restricción es la canónica hasta o desde ese punto. Así el costo se conoce sin reconstruir los relojes internos de la otra cara y se conserva en las imágenes. Se suma con multiplicidad inversa $\le2b+3$ y luego en las celdas usando solapamiento tres en la imagen. Las excepciones se descuentan sólo en la fuente con la cota de los pesos. Se obtiene (4). El mismo reparto y la misma regla de cortes justifican el mecanismo común de [01, §2] y [04, (R1)] con los cambios de escala allí detallados.
### 5. Dispersión de omisiones sin hipótesis sobre los bordes

Para la canónica inferior libre simultáneamente en todas las cajas de pendiente comparable y todos los intervalos $I$ de filas se tiene, para $\varepsilon>0$,
$$
 N_\pi(I)\le C_{A,\varepsilon}\ell^\varepsilon(1+|I|/\ell).          \tag{5}
$$
Damos los eslabones usados en [34, (SP)] comprobando el redondeo de los anchos.

**Una fila a extremos fijos.** Para cualquier caja de $H\ge\ell^\gamma$ filas, $\gamma>0$ fijo, y una fila $r$ a distancia $\ge\alpha H$ de los bordes, $\Pr(O_r)\le K/\ell$. Se puede usar el argumento de [revisión de 05, §5](revision_05.md) que verificamos para este rango. Los hechos de [05] que se usan son las identidades de pivote por Mecke, la descripción de patrones y paredes de [05, §3, (5)] y las cotas de la fibra en $n_0=\lceil\Lambda^{12}\rceil$, **sin usar** (3), (6), (N) ni el cierre en media. En efecto, la posición del pivote en el corredor de radio $K w_H$ sigue de (2) y sus incrementos de [05, (10)] usan sólo $n_0\le H^{1/3}$, $H$ interior creciente como potencia y la comparación estacionaria a tiempo comparable con $H\ell$. En el centro de pendientes de [05, (10)] se conserva $D_\lambda=\sqrt\lambda$ para la pendiente verdadera, aunque en cotas multiplicativas se use $D=\sqrt\ell$. Las cuentas de dos ceros en [05, (11)–(12)] valen en esta sola escala. Con $p=(1+\sqrt\lambda)^{-2}$, para cada $h$ en el radio $n_0$ de $r$ el costo de $W_2$ en la fibra buena es $\le Cp^2$ por unidad de masa de pivote. Su masa integrada es la esperanza del número de marcas recogidas en $h$ con desplazamiento cero, $\le K\ell$ por (2) en un tramo de $n_0$ filas y la cota por fila en toda duración $K\ell$. En la mala, la estimación del último párrafo de [05, §4] cuesta $Kp^2/H$ por tiempo en el corredor de longitud $K\ell H^{2/3}$, al retirar el pivote. Sólo usa repulsión cúbica, entrelazamiento y pendientes en $n_0$ filas. Toda omisión de $r$ implica un salto de predecesor $h\in[r-n_0,r-1]$ y desplazamiento entre dos y $n_0$ por (2), salvo el fallo regular. Sumamos en $h$ y en esos desplazamientos usando $W_b\le W_2$ en la identidad de pivote. Esto da $K/\ell$ sin exigir $H>\ell$.

**Extremos en celdas.** También aquí se requiere $H\ge\ell^\gamma$ con $\gamma>0$ fijo, pudiendo disminuirlo tras los recortes. Para un subintervalo $J$ interior con márgenes de proporción fija, y dos celdas temporales de largo $\le C w_H$ con diferencia de centros $H\lambda+O_{\log}(w_H)$, vale
$$
 \Pr(\text{alguna canónica entre esas celdas omite una fila de }J)
       \le K|J|/\ell+O_A(\ell^{-A}).                              \tag{6}
$$
Es [34, (OC)] usando [07, (B3)]. La función del test es el indicador de alguna omisión en $J$. Basta la recursión de [02, §2] en su versión de puntaje canónico, con $h_0=\lfloor\alpha H/(8\lceil\Lambda\rceil)\rfloor$ filas en el borde a recortar y con $J$ fijo. Los márgenes quedan por encima de $\alpha H/2$. En caso de éxito el test pasa a una de las esquinas, por orden de las canónicas y herencia entre los encuentros. En fallo de un lado el test se conserva en la restricción restante, y los tres caminos sin encuentro del borde sólo leen filas de ese borde después de ampliar la salida a su ventana determinista por (2). En cada recorte se olvida el evento de duración antes de usar independencia. Como $h_0$ crece como potencia, el costo por [07] después de unir las celdas de un único extremo es $\le K\delta^{1/8}$ con $\delta=\Lambda^{-B}$ en la escala $w_{h_0}$. Los desplazamientos de los centros en los recortes y los radios de las cubiertas se acotan por $K w_H$ como en [02, §2] con potencia independiente de $B$. Se elige $B$ para contraer por $\Lambda^{-2}$ en cada paso, a lo sumo $\lceil\Lambda\rceil$ pasos, con costo de vértices polilogarítmico. La cota del párrafo anterior y la unión sobre $J$ valen en cada vértice, lo que da (6).

**Árbol de intervalos.** Para (5) basta $|I|\le\ell$ y podemos tomar $0<\varepsilon<1/2$. Sea $\delta_0=\varepsilon/10$. Cortamos en $\le C\ell^{4\delta_0}$ trozos de longitud $\le \ell^{1-4\delta_0}$. Si un nodo de largo $R$ supera $\ell^{3\delta_0}$ se divide en $b=\lceil\ell^{\delta_0}\rceil$ hijos equilibrados de largos $r_i$ distintos a lo sumo en uno. La profundidad es acotada en función de $\delta_0$. Los primeros y últimos cuatro hijos pueden estar ocupados (tener una omisión) sin prueba. Para los demás usamos la ampliación de $r_i$ filas a cada lado del hijo, contenida en el padre y separada de su entrada por $\gtrsim r_i$ filas, con $r_i\gtrsim\ell^{2\delta_0}$.

Redondeamos por defecto el tiempo de entrada al padre a un entero $u$ y la pendiente temporal de la caja a una malla de paso $\ell^{-P-2}$, tomando una ventana de grado $P$ ampliado si hace falta. Dadas estas elecciones, por (2) el tiempo de entrada en cada ampliación se localiza en una ventana determinista de radio $K w_R$, y su duración difiere de $3r_i$ veces la pendiente redondeada en $\le K w_{r_i}$. Para cada posible celda de entrada de ancho $w_{3r_i}$ hay $K$ celdas de salida, manteniendo el redondeo del **verdadero** tamaño de ese hijo. Así por (6) la existencia de tal canónica en la ampliación con una omisión en el hijo cuesta
$$
 K(R/r_i)^{2/3} r_i/\ell+O_A(\ell^{-A})
        \le K\ell^{-4\delta_0}.
$$
Es una condición necesaria por restricción, en el evento de (2). Para un padre, entero $u$ y pendiente de malla fijos, los ensayos correspondientes a una clase módulo cinco leen filas disjuntas, pues las diferencias de ancho son de a lo sumo una fila. Por unión sobre $L$ hijos de una clase, la probabilidad de $L$ éxitos es $\le\ell^{-2\delta_0 L}$ para $L$ fijo y $\ell$ grande. Se escoge $L$ suficientemente grande frente al número polinómico de elecciones y a la potencia de excepción requerida. Cada padre tiene a lo sumo $8+5L$ hijos ocupados en el evento resultante. La profundidad acotada deja $O_{A,\varepsilon}(1)$ hojas ocupadas por trozo, cada una de tamaño $\le\ell^{3\delta_0}$. Esto prueba (5) con exponente $7\delta_0<\varepsilon$, incluso cuando $I$ toca un borde. Para $|I|>\ell$ se concatena.

### 6. Dependencias y orden de uso

Se parte de RSK, la entrada de tensión escalar, [M, (E3)] y Gibbs. [07] se prueba sin (5), sin la inducción de defectos y sin comparar con OSBD. Después §2 da duración y §3 da separación, §4 da la anticoncentración y el cociente usado para los tubos. [05, §§1–5] en el cálculo de los dos ceros sólo requiere estas cotas de duración, las pendientes estacionarias y la repulsión de una punta. En particular las cotas de $W_2$ a escala inicial son anteriores a la isometría en el orden lógico. Ahora §5 da (5). Esto completa los lemas de geometría usados en [01]–[06]. [D, (Par1)–(Par2)] para los ensayos de gradientes usa la ley estacionaria de [M, Lema 5.2] y Chernoff, con reinicio acoplado monótono, como se detalla en [01, §2] y [revisión de 01, §1]. No entra una estimación de las visitas simultáneas en ninguno de estos pasos.

---

<a id="capitulo-01"></a>

## [01] Dos omisiones y el precio completo de la separación

**13 de diciembre de 2026.** Prueba de la mejora de [E15, (ParS), (DosA), (ChP), (UnP)] a partir de los insumos precisados abajo. La ley es la de los relojes de Poisson independientes de intensidad uno en una caja **determinista**. Los enunciados de esperanza son uniformes en los parámetros indicados. No son estimaciones condicionales dada la selección de la caja.

### 1. Notación y alcance

Sea $M\ge\ell^{1+c}$, $c>0$ fijo, de orden a lo sumo polinómico en $\ell$, y $t=M\lambda$, $\lambda\asymp\ell$. Sea $\Lambda=\log(2+Mt)$, $D=\sqrt\lambda$, $s_h=Dh^{1/3}$, $w_h=s_h^2$, $q_M=M/\lambda$, $m=\lceil\Lambda^{12}\rceil$. La notación $K$ permite cambiar la constante y la potencia fija de $\Lambda$. Las excepciones de probabilidad $O_A(\ell^{-A})$ para cada $A$ se absorben eligiendo $A$ antes de las uniones y usando los momentos polinómicos del total de marcas.

Los cortes se completan entre filas, con los dos límites laterales para $(x,y]$. La canónica $\pi$ es la de menor etiqueta y último cruce de [34, §3]. El déficit de una cadena de peso $W$ es $L-W$. Sea $b=\ell^\delta$, $0<\delta<1/10$. Una fila es evitable si alguna cadena de déficit $\le b$ la omite. Escribimos $V_{r,r'}$ para la evitabilidad de dos filas distintas, posiblemente por cadenas distintas. Para un corte determinista $f$ entre filas y $\ell^{1/8}/2\le h\le 2\ell$, sea $T_f(d)$ la existencia de dos cadenas de déficit $\le d$ que en $f$ pasan a distancia temporal $\ge w_h/\Lambda^3$. Exigimos márgenes de al menos $\ell$ filas para $r,r',f$ y distancia en filas de $f$ a cada una de $r,r'$ mayor que $100m$.

**Proposición 1.** Para todo $\eta>0$,

$$
\Pr(V_{r,r'})\le K b^{10}\ell^{-2},\qquad
\Pr(V_{r,r'}\cap T_f(b))
 \le C_\eta b^{11}\ell^{-2+\eta}/s_h.                 \tag{1}
$$

El primer enunciado no usa $f,h$. Se puede multiplicar el umbral de separación por una constante positiva fija. En la aplicación con $h$ comparable a $\ell$ se pueden imponer márgenes de $10\ell$. La ganancia sobre [E15, (ParS)] es $h^{-1/3}$. Se obtiene conservando un casi empate después de la variación del número de marcas y cambiando luego sólo los relojes de las bandas de omisión.

Usamos como insumos [34, (Dur), (Sep), (AC1), (SP)], [T, (MC)] para el perfil libre, el remuestreo del puente de [34, §§4 y 6.1] y [D, (Par1), (Par2)]. A continuación se detallan las adaptaciones de [E15, §§6,12]. [34, (AC1)] se necesita para el costo uno y, al final, con portadora canónica y costo en una de las caras. Los cambios entre $\ell$ y $\lambda$ sólo afectan constantes. En las longitudes polilogarítmicas se usa (Dur) con el parámetro $\lambda$.

### 2. Qué queda fijo al cambiar una tercera banda

Si $|r-r'|>4m$, tomamos dos bandas disjuntas de $2m+1$ filas, centradas en $r,r'$. En otro caso usamos una de $12m$ filas con ambas a distancia al menos $3m$ de sus extremos. Denotemos la unión por $B$ y su exterior por $\mathcal E$. Reordenamos $r<r'$. Se obtienen listas $\mathcal I_1,\mathcal I_2$, medibles en $\mathcal E$, de intervalos de longitud $\lambda\Lambda^{K_0}$ con las propiedades siguientes.

* Salvo excepción de potencia arbitraria, para **toda** cadena de déficit $\le2D$ su entrada en la primera banda y su salida de la última están en las respectivas listas.
* Si $Z_j$ son sus cardinalidades, $\mathbb E Z_j^p\le K_p$ para todo entero fijo $p$. Lo mismo vale para la entrada a una sola banda de $m$ filas con márgenes $\ge\ell/2$.
* Existe un suceso $\mathcal B$ de ensayos en $B$ con ventanas indicadas por las dos listas tal que
$$
\Pr(\mathcal B\mid\mathcal E)\le K Z_1 Z_2 b^{10}\ell^{-2}.       \tag{2}
$$
En un entorno regular con $V_{r,r'}$ se satisfacen los ensayos en cualesquiera celdas de las listas que cubran los cortes respectivos de los testigos. Si se añaden a lo sumo $D$ marcas fuera de $B$, los ensayos siguen siendo válidos en la nueva caja siempre que sus listas cubran esos cortes. Los umbrales de los gradientes se mantienen en $b,b+1$.

**Verificación de las listas.** Se reemplaza el libre en cada banda de $a$ filas y duración $v$ por $(1+1/D)v+aD$ con las restricciones deterministas de (Dur) en las bandas, el primer prefijo y el último sufijo. El tramo entre bandas, si existe, conserva su libre y no necesita restricción de duración. Las longitudes controladas en filas son $\gtrsim m$ y $2D\le s_{m/10}$ para $\ell$ grande. La sustitución cuesta $\le KD$ simultáneamente. Basta incluso la concentración de las cuentas de cada fila en intervalos de longitud $O(m\lambda)$, pues hay $O(m)$ filas y la cadena puede recoger todo el intervalo en una fila. La cota superior se obtiene sumando las fluctuaciones de las filas a lo largo de una partición del intervalo. Se usa una malla unitaria y redondeo por monotonía. La longitud total de los intervalos de la partición es $v$.

Al optimizar en todos los tiempos salvo la primera entrada $x$, la función sustituta toma la forma $A(x)+F(x)$, donde $A$ es el perfil del primer prefijo, independiente de $F$. La regularidad de las dos vecinas de cada celda se exige como en [E15, §6.1]. Su total de saltos es comparable con la longitud y su desequilibrio es $\le K\sqrt{\lambda\Lambda^{K_0}}$ por (MC). Aquí el factor logarítmico de regularidad se fija antes que $K_0$ y $\lambda\Lambda^{K_0}\ll w_{\lfloor\ell/2\rfloor}$. El corredor del extremo permite ambas vecinas. Retenemos las celdas regulares cuyo supremo dista a lo sumo $H=KD$ del global, con $H$ mayor que el doble del error de sustitución más $2D$. La inversión temporal y de filas da la lista de salida.

Para un número fijo $j$ de índices separados entre sí por al menos ocho, desplazamos a la vez los puentes en las ampliaciones disjuntas de esas celdas. En cada una se transfieren $\lceil2H\rceil+2$ saltos de la segunda vecina a la primera usando las listas uniformes del puente. El piso se respeta por monotonía y el cociente binomial es acotado inferiormente por una constante para $K_0$ grande. Dados los índices y las listas auxiliares, el cambio es inyectivo. El supremo central de cada celda modificada supera ahora el máximo original y fuera de las ampliaciones el perfil es el mismo. Se recuperan los índices salvo multiplicidad acotada eligiendo una celda máxima, eliminando las celdas a distancia $\le3$ de ella y repitiendo. Sólo se elimina una ampliación pertinente por vez. Al sumar sobre las $j$-tuplas se obtiene la cota de momentos factoriales en cada clase módulo ocho y luego la de momentos ordinarios. Esta comparación se hace en la ley ampliada de los puentes, con restricción de piso incluida en el peso, como en (AC1).

**Verificación de (2).** Tomamos la marca a la que llega el salto que cruza cada fila omitida. (Dur) impide saltos de longitud $\ge m/4$ en los testigos, completando cortes con duración cero en un subtramo sin marcas recogidas. Hay marcas a ambos lados y las llegadas están a distancia $\ge c_1m\lambda$ de ambos tiempos extremos de sus bandas. Para un par de celdas exterior fijo, se buscan las llegadas en dos ventanas deterministas de longitud $K\lambda$, usando sólo las bandas de cada una. Para un salto de $i$ a $j$ al tiempo $u$ son necesarios
$$
 A_j(u-)-A_i(u-)\le b,\qquad C_i(u)-C_j(u)\le b+1
$$
en el rectángulo local entre los cortes de su testigo, por reemplazo de prefijo y sufijo. Son sumas de gradientes no negativos. La monotonía de [D, §9] permite reiniciar los gradientes a cero más cerca de la llegada. El suceso $\mathcal B$ es la unión sobre pares de celdas presentes en las dos listas y sobre las posibilidades de saltos. Para un salto largo se exige el ensayo de esa sola llegada dentro de esa unión. Para dos saltos de longitud dos cercanos en una banda común, los gradientes de cada testigo se reinician directamente en los extremos comunes que se especifican abajo. Se exigen en las respectivas llegadas antes de retirar las marcas de Mecke. El alcance máximo desde cada llegada es $3c_1m\lambda/4$, permitido para ambos. No se deduce un ensayo con reinicio lejano de un ensayo con reinicio más cercano. No se vuelve a comprobar que el camino siga teniendo déficit $\le b$ al cambiar otra banda.

Si un salto tiene longitud al menos tres, se exigen tres gradientes por lado en intervalos adyacentes de longitud $c_1 m\lambda/4$. Mecke y (Par1) dan un costo por ventana $\le K b^6\ell^{-2}$. Para dos saltos de longitud dos, en lecturas disjuntas cada test cuesta $\le K b^4\ell^{-2}$ por unidad de tiempo. En una banda común, con $u<v$, $a=v-u<c_1m\lambda/2$, se usa Mecke doble con aumento de dos en los umbrales al retirar las marcas. El intervalo común de reinicio es $[u-c_1m\lambda/4,v+c_1m\lambda/4]$. Se reduce $c_1$ desde el inicio para que esté permitido. En cada exterior se exigen dos gradientes y, si $a\le\lambda$, uno adicional de cota $K b\sqrt{1+a}$ transportado desde la otra llegada. Los pares de gradientes son distintos. El transporte usa incrementos $a+O_{\log}(\sqrt{1+a})$ en cada nivel. Aquí basta la cota por fila de Poisson, usando $O(m)$ filas y la partición del intervalo para la cota superior. La excepción se quita antes de usar independencia. Así, los dos exteriores cuestan juntos
$$
 K b^6\ell^{-2}\min(1,(1+a)/\lambda).
$$
En cada tercio extremo de $(u,v)$ se reinician los dos gradientes de la llegada contigua en sentido opuesto al exterior, a costo $K b^2/(1+a)$ por tercio. Para $a/3<256\cdot 12m$ se aumenta el factor logarítmico y se usa uno. Los intervalos son disjuntos. Se concluye integrando
$$
 K b^{10}\ell^{-2}\lambda
 \int_0^\infty\frac{\min(1,(1+a)/\lambda)}{(1+a)^2}\,da
 \le K' b^{10}\ell^{-2}.
$$
Las otras separaciones temporales admiten intervalos disjuntos de longitud $c_1m\lambda/10$. Las opciones de filas de los saltos y las dos ordenaciones sólo cuestan factores logarítmicos. Esto prueba (2), también cuando las dos celdas proceden de cadenas diferentes. Las excepciones en los cálculos de Mecke se pagan en la ley ordinaria de las bandas, independientemente de las listas. Se pueden incorporar en la definición del ensayo usando directamente las condiciones reiniciadas. Integrando (2) se obtiene la primera cota de (1).

### 3. Mantener un casi empate en la imagen

Sea $U$ la banda de $m$ filas inmediatamente posterior a $f$, disjunta de $B$. En $T_f(b)$ uno de los testigos entra en $U$ en una celda $I=[z,z+m\lambda)$ de una partición fija y dura allí entre $m\lambda/2$ y $2m\lambda$, por (Dur). El otro atraviesa $U$ fuera de $J_I=[z-m\lambda,z+4m\lambda]$ ya que $w_h/\Lambda^3\gg m\lambda$. Los márgenes y (Dur) permiten ese intervalo. Fijemos $I$ y el exterior de $U\times J_I$. Representemos el interior por los primeros $n$ puntos de una lista infinita de puntos uniformes independientes del exterior, con $n$ independiente de la lista de ley de Poisson de media $\xi=5m^2\lambda$. Sea $P_n$ el óptimo sobre las cadenas con entrada en $I$ y duración en $U$ en el intervalo anterior. El óptimo $P_*$ con cruce de $U$ fuera de $J_I$ no depende de $n$. Es necesario $|P_n-P_*|\le b$.

Salvo excepción de potencia arbitraria se tiene $|n-\xi|\le K_1\Lambda\sqrt\xi$. Para cada índice de ese rango fijamos un óptimo con cortes, medible en el exterior y el prefijo de la lista. Cada nuevo punto cae en la fila activa en su instante con probabilidad condicional $\ge1/(10m)$, y todos los puntos favorables se pueden añadir a la vez. Para $l=\lceil m^3 b\rceil$, Chernoff y unión polinómica dan $P_{n+l}>P_n+2b$ simultáneamente, salvo excepción de potencia arbitraria de la lista. Por monotonía hay a lo sumo $l$ índices contribuyentes regulares.

De cada uno usamos las imágenes $n+d$, $1\le d\le\lfloor D\rfloor$. El cociente de pesos de Poisson está acotado inferiormente por una constante, pues $D\Lambda/\sqrt{\xi}=o(1)$. El libre aumenta en a lo sumo $d$. Las cuatro cadenas originales siguen disponibles con déficit $\le 2D$, conservando sus cortes. En particular en la imagen se cumple **también** $T_f(2D)$. Como no se tocó $B$, allí se conserva $\mathcal B$ si las listas de imagen incluyen los cortes requeridos. Finalmente la lista de entrada a $U$ en la imagen debe intersectar $I$. Sea $Z$ el número de celdas de longitud $m\lambda$ intersectadas por esa lista. Se tiene $\mathbb E Z^p\le K_p$ por §2.

Para cada $I$ la multiplicidad inversa por índice imagen es a lo sumo $l$. Se vuelve a la ley original en cada sumando y se suman las $I$. Las excepciones de listas se pagan en esa ley con una unión polinómica. Resulta
$$
\Pr(V_{r,r'}\cap T_f(b))
 \le \frac{C l}{D}\,\mathbb E[Z\,{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
 + O_A(\ell^{-A}).                                                  \tag{3}
$$
La comparación no usa que las listas sean invariantes bajo la adición de marcas.

### 4. Volver a muestrear las bandas de omisión

Dado el entorno de la esperanza de (3), se hace una copia independiente **sólo de $B$**, dejando $\mathcal E$ fijo. El nuevo entorno tiene la ley original. Escribimos $\widetilde T_f$ en ese entorno. Para ambas realizaciones, salvo probabilidad de potencia arbitraria, el libre en cada banda cambiada, en cualquier intervalo de duración $v\le C m\lambda$, pertenece a $[v-KD,v+KD]$. Es la estimación elemental por filas de §2. También se cumple (Dur) para los testigos originales de $T_f(2D)$ y la nueva canónica. Por tanto sus tiempos en las bandas son de ese rango. Pasando la nueva canónica al entorno viejo, con los mismos cortes exteriores a las bandas y reoptimizando dentro de cada una, se obtiene $\widetilde L\le L+KD$. Pasando los dos testigos viejos al nuevo se obtienen pesos al menos $L-2D-KD$. Como $f$ es exterior, sus tiempos en $f$ no cambian. Esto prueba en la ley conjunta
$$
T_f(2D)\ \Longrightarrow\ \widetilde T_f(KD)
$$
fuera de dicha excepción. Se aumenta una vez $K$. Las cotas de excepciones son incondicionales.

Fijado $\eta>0$, se pueden truncar $Z,Z_1,Z_2$ en $\ell^{\eta/8}$ con error de potencia arbitraria en (3), por los momentos de todos los órdenes de §2. Condicionalmente a $\mathcal E$, el nuevo suceso es independiente de los ensayos en las bandas viejas. Con $R=\ell^{\eta/8}$, después de acotar $Z$ por $R$ y retirar su condición y la de regularidad conjunta, la mayoración intermedia es
$$
R\,\mathbb E\left[{\bf1}_{\{Z_1,Z_2\le R\}}
\Pr(\mathcal B\mid\mathcal E)\Pr(\widetilde T_f(KD)\mid\mathcal E)\right]+O_A(\ell^{-A}).
$$
Por (2),
$$
\begin{aligned}
\mathbb E[Z\,{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
 &\le K\ell^{3\eta/8} b^{10}\ell^{-2}
        \Pr(\widetilde T_f(KD))+O_A(\ell^{-A})\\
 &\le K'\ell^{3\eta/8} b^{10}\ell^{-2}\frac{D}{s_h}
       +O_A(\ell^{-A}).
\end{aligned}
$$
Se descartó $Z$ después de acotarlo, antes de la independencia. La última línea es (AC1) con peso uno pues $KD/s_h=K h^{-1/3}$ baja como potencia. Usando (3) y absorbiendo logaritmos se obtiene (1). El segundo cambio de entorno evita tener que conservar un ensayo a cada lado del corte al modificar una cara del libre en (AC1).
### 5. Los dos signos de las excursiones de hasta $\ell$ filas

Fijemos $u=\lceil\ell^{1/8}\rceil$ y $L_0=\lceil\ell\rceil$. Para una omisión canónica $r$ a distancia $\ge 20\ell$ de los bordes, se pide una rival de déficit $\le b$ y un arco entre dos marcas comunes consecutivas con filas $i<r<j$ (extremos ficticios $0,M+1$ admitidos). Se incluye $r$ en $\mathcal X$ si hay tal testigo con $a=j-i\ge L_0$ o con otra fila evitable a distancia $\le6\max(a,u)$ de $r$. Para cada $\epsilon>0$ y $\delta>0$ suficientemente pequeño en función de $\epsilon$,
$$
\mathbb E|\mathcal X|\le C_\epsilon q_M\ell^{-5/6+\epsilon}.       \tag{4}
$$

En efecto, cada fila interior a distancia $\ge\ell$ tiene probabilidad de omisión $\le K/\ell$, usando una banda de $2m+1$ filas con su lista y un único ensayo de dos gradientes por lado con umbral constante. Para $a\ge L_0$ se toma una malla en bloques de $\lfloor h/32\rfloor$ filas en la escala $h\le a<2h$. Como en [D, (AL)], (Sep) en el interior del arco produce un corte determinista de la malla, a distancia $\gtrsim h$ de los bordes, con separación $\ge w_h/\Lambda^3$. Se aplican (Dur) a la canónica y (Sep) a los tramos originales disjuntos en marcas, de déficit local $\le b$. En cada corte se usa (AC1) con portadora canónica, cobrando a un lado por vez las omisiones interiores a distancia $\le3h$. Cada fila se cuenta $O_{\log}(1)$ veces por escala. El costo es $\le K q_M b/s_h$, sumable desde $h\ge L_0/2$ con resultado $\le K q_M b\ell^{-5/6}$.

Para $a<u$ la primera cota de (1) da $K M u b^{10}\ell^{-2}$. Para $u\le a<L_0$ se usan escalas $h\le a<2h$. Dentro de los tramos del arco correspondientes a las fracciones $[1/8,1/4]$, $[7/16,9/16]$, $[3/4,7/8]$ se colocan tres bloques enteros de una malla fija de paso $\lfloor h/100\rfloor$. Por (Sep) hay en cada uno un corte separado. Al menos uno dista más de $100m$ de las dos filas ensayadas. Hay $O_{\log}(1)$ cortes candidatos por fila y $O(h)$ opciones de segunda fila. Ambas filas y el corte quedan a distancia $\ge\ell$ de los bordes. La segunda cota de (1) da por escala
$$
 C_\eta K M h b^{11}\ell^{-2+\eta}/s_h
 \le C_\eta K q_M b^{11}\ell^{-5/6+\eta}.
$$
Esto prueba (4), por ejemplo tomando $\eta=\epsilon/4$ y $\delta<\min(1/100,\epsilon/50)$.

**Ahorro interior.** Sea $J$ un intervalo con márgenes $\ge\alpha M$, $\alpha>0$ fijo. Sea $D_J$ el costo de visitar simultáneamente sus filas, infinito si no se puede. Sean $c_r$ los costos individuales de [E15, §1] y $S_J=\sum_{r\in J}c_r$. En la descomposición entre marcas comunes de $\pi$ y un óptimo de las visitas a $J$, denotemos por $S_e$ la suma de $c_r$ en $J\cap(i,j)$ y por $d_e$ la pérdida del arco. La suma siguiente se pone a cero si la restricción es inviable. Entonces
$$
 \mathbb E\sum_{e:\ j-i\le2\ell}(S_e-d_e)_+
   \le C_\epsilon q_M\ell^{-5/6+\epsilon}.                       \tag{5}
$$
Para un arco positivo, $d_e\ge c_r$ en cada fila asignada porque el injerto aislado la visita, por lo que se requieren al menos dos omisiones. En el evento regular todos los $c_r$ son $\le K$. En efecto se puede insertar una marca de la fila omitida a distancia $O(\Lambda)$ del cruce y suprimir las marcas del intervalo intermedio. Los huecos máximos y la concentración por fila son los de [M, Lema 12.1] con constante ajustable. Por (Dur) en $m$ filas, en un intervalo temporal tan corto la canónica usa a lo sumo $O(m)$ filas, ya que si dos de sus marcas distan más de $m+1$ filas la duración del tramo interior de $m$ filas sería demasiado pequeña. Esta prueba vale también en ventanas polinómicas uniformemente en las cajas de pendiente comparable y altura al menos $\ell$. Por (SP) con exponente $\delta/2$, $d_e<S_e\le K\ell^{\delta/2}\le b$ en estos arcos. Cada omisión cobrada está en $\mathcal X$ y se cobra una sola vez. Aplicando (4) con $\epsilon$ algo menor se obtiene (5).

**Exceso físico.** En el acoplamiento reflejado de [M, §2], para $M=k$, $\lambda=\ell$, $Q=k/\ell$, $k=\ell^{\nu+o(1)}$, $\nu\ge 3$ fijo, se tiene
$$
 \boxed{\ \mathbb E(E_k-S_k)_+
 \le C_\epsilon\big(\ell^{1+\epsilon}+Q\ell^{-5/6+\epsilon}\big).\ }           \tag{6}
$$
La misma demostración vale para cualquier $\nu>1$ fijo con el término de borde escrito. Se trabaja en el evento regular de [M, §12] en el que las rachas de la reparación (12.2) tienen longitud menor que una constante $c_*$ elegida según el grado polinómico y la potencia de excepción. Es suficiente un error $O((kt)^{-6})$ por momentos del total de marcas. Alternativamente, basta usar (Dur) para ver que la longitud de una racha es menor que $m$ para $\ell$ grande. En efecto, si las primeras $m$ filas de una racha van de $i$ a $i+m-1$, sus cortes libres satisfacen $v_{i+j}\le u_{i+j-1}+w$ por ausencia de marcas entre esos dos tiempos cuando el primero es mayor. Por (12.2), $u_{i+j}\le u_{i+j-1}+2w$ y $u_{i-1}\le v_{i-1}$. La duración libre de esas $m$ filas sería $\le2mw$, imposible por (Dur). Se admite $w=K_1\Lambda$ y $m\ll u$. Esto permite también la versión con excepciones de potencia arbitraria.

Descartamos las omisiones a distancia $<20\ell$ de un borde y las de $\mathcal X$. Para cada omisión conservada $r$ se elige un óptimo que visita $r$ y se conserva sólo su arco que la encierra. Su pérdida es $c_r$ por no negatividad de las otras pérdidas y por el propio injerto. Sus extremos son reales. Con $a_r$ su longitud y $d_r=\max(a_r,u)$, se tiene $a_r<L_0$ y no hay otra fila evitable a distancia $\le6d_r$. Por ello el injerto visita todas las filas estrictamente intermedias. Una que faltara sería evitable por el injerto aislado. Los intervalos $[r-2d_r,r+2d_r]$ son disjuntos y la canónica visita en ellos todas las demás filas.

Usamos los cortes libres en la última marca canónica de cada fila visitada antes de la final y repetimos el corte previo en cada omitida. Recogen la misma cadena por maximalidad. En ambos extremos de cada intervalo la reparación (12.2) tiene ese mismo corte. En efecto la cabeza de toda racha mala es una omisión canónica y no hay una a menos de $m$ de tales extremos. En una fila visitada buena con corte libre $<t$ la regla (12.2) usa ese corte. Se coloca entre los dos cortes reparados el tramo canónico con el injerto, saliendo en la última marca elegida de cada fila. Los extremos son compatibles con la concatenación y las marcas adicionales sólo aumentan el peso. Fuera se conserva la reparación. Por [M, prueba de (12.3)], las pérdidas exteriores se cobran sólo a las rachas que comienzan en omisiones descartadas y a sus sucesoras, a costo $O_{\log}(1)$ por racha. Las que pudieran empezar en una conservada y sus sucesoras están dentro del intervalo sustituido. La cadena obtenida es admisible para el plano, también si termina antes de la última fila. De aquí
$$
 E_k\le S_k+K\big(40\ell+2+|\mathcal X|\big)
$$
en el evento regular. Esto y (4) prueban (6). No se ha identificado el defecto del plano con el de imponer todas las visitas.

### 6. Consecuencias y límites de la prueba

Con [E15, (B)] la cota (6) da el signo inferior para la altura hasta $\nu<7/2$, es decir $a<7/9$, en la banda $\nu\ge3$. En efecto $Q\ell^{-5/6}/\sigma=k^{2/3}\ell^{-7/3}$. Para el enunciado bilateral falta el ahorro en arcos mayores y el paso a la caja completa. El precio de (4) se maximiza para los pares a distancia del orden de $\ell$, donde el factor $h/\ell$ en su conteo deja de ser pequeño. La prueba no da una estimación $Q/\ell$.

La revisión debe distinguir la ley de los ensayos locales, la de las imágenes en (3) y la copia independiente de §4. No basta aplicar (AC1) a dos costos situados uno a cada lado del corte. La cuenta de §4 utiliza que el ancho de las bandas de omisión es polilogarítmico en filas.

**Dictamen independiente.** [Revisión 01](revision_01.md) no encontró una falla en (1)–(6) bajo los insumos enumerados. Se incorporaron las precisiones sobre los ensayos de banda común y la factorización condicional. Las reconstrucciones alternativas del dictamen no se necesitan como hipótesis nuevas.

---

<a id="capitulo-03"></a>

## [03] El puente de inserción en todas las escalas

**13 de diciembre de 2026.** Se unifican las dos escalas del cálculo de [D, §7.2] y [E15, (Mid), (Peso)]. El paso que permite hacerlo es sumar primero el total del reloj intermedio con el estado final fijado. También se obtiene por sumas finitas y un límite la constante de [P, Teo. 12]. Esta nota es local. No identifica por sí misma la media del modelo físico de visitas simultáneas.

### 1. Ley, conteos y prefijos

Sea $D=\sqrt\lambda$ con $\lambda\asymp\ell$ y $\mu=1+1/D$. En un semintervalo de longitud $H$ tomamos dos puentes de conteo uniformes independientes $P,Q$ con totales $A,B$, y un reloj de Poisson de tasa uno $N$ independiente. Escribimos
$$
 T(u)=\sup_{0\le z\le u}\{Q(z)+N(u)-N(z)\},\quad I=T-Q,\quad J=P-T.
$$
Condicionamos a $J\ge0$ en el semintervalo y a $I(H)=i$. No se fija $N(H)$. Suponemos $0\le i\le A-B$ y ponemos $j=A-B-i$. Una letra $P$ aumenta $J$, una $N$ aumenta $I$ y disminuye $J$, una $Q$ con $I>0$ disminuye $I$ y con $I=0$ disminuye $J$. Todas las variaciones elementales son unitarias. Para $R\ge1$ se pide $J\ge R$ justo después de cada $N$. Los mínimos vacíos son $+\infty$.

Con $C=N(H)-i$, la cantidad de palabras admisibles con los tres totales fijos es
$$
 F(A,B+i,C),\qquad
 F(a,b,c)=\frac{(a+b+c)!}{a!b!c!}
 \frac{(a-b+1)(b-c+1)(a-c+2)}{(a+1)(a+2)(b+1)},               \tag{1}
$$
para $0\le C\le B$, y cero fuera. Para verificarlo se aplica RSK a la subpalabra de $Q,N$ en ese orden de alfabeto. La longitud de la primera fila hasta cada instante es $T$, por la fórmula de dos filas. El tableau de inserción final de forma $(B+i,C)$ con contenido $(B,C+i)$ es único si $C\le B$, e imposible si $C>B$. El tableau de registro, junto con las posiciones de $P$, es una palabra de incrementos de tres conteos débilmente ordenados que termina en $(A,B+i,C)$, y viceversa. La cuenta es la fórmula de ganchos, o el determinante de reflexión para tres paseos después de añadir $(2,1,0)$. Esto prueba (1) sin una hipótesis de tasas para los tres relojes.

Como el orden de letras a totales dados es uniforme, al promediar en el tercer total la distribución de $C$ condicionada a los datos de arriba es proporcional a
$$
 {\bf1}_{0\le C\le B}\Pr\{\operatorname{Pois}(H)=C\}
        (B+i-C+1)(A-C+2).                                   \tag{2}
$$
En efecto, se divide (1) por el multinomial de totales $(A,B,C+i)$ y se multiplica por la masa de Poisson en $C+i$.

**Último ascenso.** Si $j\ge R$, una palabra que satisface la exigencia de costo se descompone en un prefijo hasta su última subida desde $J=R-1$ y una continuación. Antes del primer acceso a $J=R$ se tiene $I=0$ porque no se admite ninguna $N$. Después, para volver a $R-1$ hay que salir con $Q$ desde $(I,J)=(0,R)$. En cada nuevo acceso se está de nuevo en $(0,R)$. La continuación después de la última subida es una palabra ordinaria de supervivencia trasladada en $J$ por $R$. El prefijo termina con $I=0$ y tiene conteos $\mathbf b=(u+R,u,v)$, $0\le v\le u$. La descomposición es única por el instante del último ascenso.

Denotemos por $\psi_{\mathbf b}$ las cantidades de tales prefijos. Con variables formales $x,y,z$ para $P,Q,N$, sea
$$
 \mathcal G=\sum_{m\ge n\ge0} F(m,m,n)(xy)^m z^n,\quad
 V_0=0,\quad V_1=1,\quad V_{l+1}=V_l-xy V_{l-1}.
$$
Por la recursión de dos pasos en el segmento inferior, la serie de primera llegada a $R$ desde $(0,l)$, $0\le l<R$, es $x^{R-l}V_{l+1}/V_{R+1}$. La serie de los retornos desde $(0,R)$ hasta sí mismo sin bajar de $R$ es $\mathcal G$, incluyendo el vacío, por (1). Cada salida hacia abajo y retorno añade el factor $\mathcal G\,y\,xV_R/V_{R+1}$. Por tanto
$$
 \Psi_R=\sum_{\mathbf b}\psi_{\mathbf b}x^{b_1}y^{b_2}z^{b_3}
     =\frac{x^R}{V_{R+1}-xy\mathcal G V_R},\qquad \Psi_0=1 .     \tag{3}
$$
Con $j\ge R$, para un valor fijo de $C$ la probabilidad condicional de satisfacer la exigencia y tener prefijo de longitud $w\le L$ es
$$
 \sum_{\mathbf b:\,\sum b_l\le L}
 \psi_{\mathbf b}
 \frac{F(A-b_1,B+i-b_2,C-b_3)}{F(A,B+i,C)}
 {\bf1}_{\,0\le C-b_3\le B-b_2},                              \tag{4}
$$
donde $F$ se interpreta cero si las coordenadas no son una partición no negativa. No se impone un orden extra a la continuación, pues trasladar $J$ por $R$ hace automática la exigencia después de cada $N$.
### 2. Masa de la serie y ley límite local

Sea $\boldsymbol\pi=(\mu,\mu,1)/(2\mu+1)$, $x=\pi_1=\pi_2$ y
$$
 G_\mu=\sum_{m\ge n\ge0}F(m,m,n)\frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}}.
$$
Entonces $\mathcal G(\boldsymbol\pi)=(2\mu+1)G_\mu$. Para tres variables de Poisson independientes $M_1,M_2,N$ de medias $\mu t,\mu t,t$, sea
$$
 p_t^\mu=\sum_{m\ge n\ge0}\Pr(M_1=M_2=m,N=n)
          \frac{(m-n+1)(m-n+2)}{(m+1)^2(m+2)} .
$$
La integral en $t$ vale $G_\mu$. Para $t\ge1$, $0\le u\le1/2$, $r=0,1,2$,
$$
 |\partial_\mu^r p_t^\mu|_{\mu=1+u}\le C_r t^{(r-5)/2}(1+u^2t),        \tag{5}
$$
incluso sumando los módulos después de derivar. Para $m<t/2$ se usa Chernoff. En el resto se sustituye una masa de Poisson en $m$ por $O(1/\sqrt t)$, el denominador por su cota inferior $ct^3$, y el numerador por $C(1+|m-\mu t|^2+|n-t|^2+u^2t^2)$. Derivar $r$ veces las dos masas de media $\mu t$ las multiplica por una cantidad de módulo $\le C_r(t^{r/2}+|m-\mu t|^r)$. Basta usar momentos centrados. En $t\le1$ las derivadas están uniformemente acotadas. En particular $G_\mu$ es continuo por la derecha en uno.

En §4 se prueba $G_1=5/3-9\sqrt3/(4\pi)<1$. Para $\mu$ suficientemente cerca de uno se tiene $\mu G_\mu\le c<1$. La masa del factor de retorno en (3) no supera $\mu G_\mu$ porque $xV_R/V_{R+1}$ es una probabilidad de primer acceso. El tramo abajo de $R$ tiene cola exponencial en su longitud al no permitir $N$. En $\mathcal G(\boldsymbol\pi)$ la masa de longitud $\ge L$ es $O(L^{-1/2})$ uniformemente por (5). En efecto, a cada palabra de longitud $w\ge L$ le corresponde en $p_t^\mu$ una densidad proporcional a la gamma de forma $w+1$ y tasa $2\mu+1$. Una fracción fija de su integral está en $t\ge c' L$ para $c'$ pequeño. Usando subaditividad de $\sqrt{\min(w,L)}$ en sumas de longitudes y sumando la serie geométrica se obtiene
$$
 \sum_{\mathbf b}\psi_{\mathbf b}\boldsymbol\pi^{\mathbf b}\,
       \sqrt{\min(w,L)}\le C(1+\log L),\qquad L\ge2,             \tag{6}
$$
uniformemente en $R$.

Escribamos $U_l=x^{1-l}V_l$ con $U_0=0$. Entonces $U_1=1$ y $U_{l+1}=(2+1/\mu)U_l-U_{l-1}$. Definamos
$$
 D_R=U_{R+1}-\mu G_\mu U_R,\qquad q_R^\mu=\Psi_R(\boldsymbol\pi)=1/D_R .
$$
Estas cantidades $q_R^\mu$ tienen cola exponencial uniforme, pues $U_l$ es combinación de las potencias de las dos raíces recíprocas de $z+z^{-1}=2+1/\mu$, con la mayor $z>1$ separada de uno. Por $U_R D_{R-1}-U_{R-1}D_R=1$ se obtiene
$$
 \kappa_D:=\sum_{R\ge1}q_R^\mu q_{R-1}^\mu=\lim_{R\to\infty}U_R/D_R
              =\frac1{z-\mu G_\mu}.                          \tag{7}
$$
Esta identificación sólo usa los prefijos en (3). No se necesita un límite de palabras condicionadas a sobrevivir para todo tiempo.

### 3. Lema uniforme de prefijo corto

Supongamos que $\ell^{c_0}\le H\le\ell^{C_0}$ para constantes fijas positivas y que, con $K$ polilogarítmico,
$$
 |A-\mu H|+|B-\mu H|\le K\sqrt H,\qquad 0\le i\le A-B.
$$
Para $1\le R\le\log^{C_1}(2+\ell)$, $L=\lfloor H/\log^{C_2}(2+\ell)\rfloor$, $C_2$ suficientemente grande, si $j\ge R$ la media de (4) en (2) difiere de $q_R^\mu$ en a lo sumo
$$
 K'\left(H^{-1/2}+\frac1{1+j}\right).                         \tag{8}
$$
Si $j<R$ admitimos el error trivial $1\le R/(1+j)$. La media se toma con $A,B,i$ fijos, sin pisos adicionales en $P,Q$.
**Prueba.** La normalización de (2) es al menos $\exp(-K')$ por Stirling en $c_*=\min(B,\lfloor H\rfloor)$, pues $B\ge H-K\sqrt H$. Por Chernoff se puede restringir $C$ a $|C-H|\le K_1\sqrt H$ con error de potencia arbitraria. Esto se hace antes de manipular los sumandos de (4), usando que para todo $C$ la suma es una probabilidad. En el rango retenido cada átomo de (2) tiene masa a lo sumo $K_2/\sqrt H$. En efecto, en los $\lfloor\sqrt H/(2+2K_1)\rfloor$ sitios anteriores el factor polinómico de (2) es mayor o igual y las masas Poisson son al menos una fracción fija de la actual por el cociente de factoriales.

Sea $\mathbf a=(A,B+i,C)$ y $n=\sum a_l$. Para $w\le L$ retenemos prefijos con $|b_l-w\pi_l|\le K_3\sqrt w$ en las tres coordenadas. La masa restante en (3) y (4) es de potencia arbitraria al elegir $K_3$ grande. Para la primera son subconjuntos de palabras de longitud $w$ sin multiplicidad y se usa Hoeffding. En la segunda, sobre el rango retenido de $C$, el cociente de multinomiales en (1), dividido por $\boldsymbol\pi^{\mathbf b}$, es
$$
 \frac{\Pr\{\mathrm{Mult}(n-w,\boldsymbol\pi)=\mathbf a-\mathbf b\}}
      {\Pr\{\mathrm{Mult}(n,\boldsymbol\pi)=\mathbf a\}} .          \tag{9}
$$
El denominador es $\ge\exp(-K_4)$ por Stirling con $K_4$ fijado antes de $K_3$, y los cocientes de los otros factores son a lo sumo polinómicos. Esto prueba la retirada de los prefijos atípicos.

Para los típicos, (9) es $1+O_{\log}(\sqrt{w/H})$. En el logaritmo de la masa multinomial a proporciones $\mathbf r$ y tamaño $n$, Stirling da
$$
 -n\sum_l r_l\log(r_l/\pi_l)-\log(2\pi n)-\tfrac12\sum_l\log r_l
 +O(H^{-1}).
$$
Las dos proporciones distan $O_{\log}(H^{-1/2})$ de $\boldsymbol\pi$ y difieren en $O_{\log}(\sqrt w/H)$. En su segmento la entropía vale $O_{\log}(H^{-1})$ y la derivada en el plano tangente es $O_{\log}(H^{-1/2})$. Se concluye el estimado, eligiendo $C_2$ al final para que el error logarítmico sea pequeño. Los denominadores lineales del segundo factor de (1) dan cociente $1+O(w/H)$.

En el numerador se escribe $g=B+i-C$, $d=b_2-b_3\ge0$. En el rango típico $C-b_3>0$. Los factores restantes junto con la condición de extremo son exactamente
$$
 {\bf1}_{\{B-C\ge d\}}
 \left(1-\frac R{j+1}\right)
 \left(1-\frac d{g+1}\right)
 \left(1-\frac{R+d}{j+g+2}\right).                           \tag{10}
$$
Todos están en $[0,1]$ en el soporte. Los términos con $R$ cuestan $O(R/(1+j))$. Para el resto, $d\le 2K_3\sqrt w+w/D$. Si $\sqrt H/D>4(K+K_1+1)$, entonces $B-C\ge H/(2D)$ en todo el rango retenido. El cociente $d/(B-C+1)$ es $O_{\log}(\sqrt{w/H})$ y el indicador vale uno para $C_2$ grande. Si $\sqrt H/D\le4(K+K_1+1)$, se tiene $d\le K_5\sqrt w$. El costo en media del indicador y de los términos con $d$ se acota por
$$
 \Pr(0\le B-C<d,\ C\ {\rm típico})
 +\mathbb E\left[\frac{2d}{B-C+1}{\bf1}_{\{C\ {\rm típico}\}}\right]
 \le K_6 \sqrt{w/H}
$$
usando la cota de un átomo de (2) y la suma armónica. Esta es la ganancia al dejar libre el tercer total. Sumando sobre prefijos con (6), y usando la misma cota dividida por $\sqrt L$ para el resto de la serie, resulta (8).

**Pisos y tiempos.** Si se imponen pisos exteriores de primera línea a $P$ y $Q$ en sus respectivas orientaciones de crecimiento, basta que la cuerda de cada puente de conteo quede separada del piso hacia el lado permitido por $\sqrt H\log^{C_3}(2+\ell)$ en todo punto. La probabilidad sin pisos de supervivencia y estado $i$ está acotada inferiormente por $\exp(-K_7)$, usando en (1) $C=c_*$, la masa de Poisson en $c_*+i$ y el cociente por el multinomial de $(A,B,c_*+i)$. El costo de la modificación de factoriales es el producto $\prod_{l=0}^{i-1}(c_*+i-l)/(B+1+l)$. Si $H\gg\ell$ hace falta también $i\le K D$ para garantizar esta cota inferior. Más precisamente se asume aquí $i\le K\min(\sqrt H,D)$, como se obtiene de la regularidad de incrementos de [D, (PT)]. En efecto $i H^{-1}(|B-c_*|+2i+1)\le K_8$. Las colas de los puentes de conteo por DKW permiten elegir $C_3$ después de $K_7$ y retirar o reponer los pisos con error de potencia arbitraria. En la aplicación sólo se fijan los extremos y los datos exteriores. La regularidad de las trayectorias interiores no se impone al promediar.
### 4. Evaluación independiente de $G_1$ y del primer coeficiente

Sea $p_m(n)=\binom{2m+n}{n}(2/3)^{2m+1}3^{-n}$ y $F_m=\sum_{n=0}^m p_m(n)$. La identidad
$$
 \sum_{n=0}^m (m-n+1)(m-n+2)p_m(n)
 =\tfrac32(m+1) F_m+\tfrac12(3m+1)p_m(m)                       \tag{11}
$$
se verifica restando $\tfrac32(m+1)$ al polinomio de la izquierda. Queda $n f(n)-(2m+n+1)f(n+1)/3$ con $f(n)=3(n-m-2)/2$ y la suma telescopa. Con
$$
 A_m=\frac{\binom{2m}{m}}{2(m+1)4^m},\qquad
 b_m=\frac{(3m+1)!}{6(m+2)!(m+1)!\,m!\,27^m},
$$
sustituir (11) en la definición de $G_1$ da
$$
 G_1=\sum_{m\ge0}\big[(A_m-A_{m+1})F_m+b_m\big].
$$
$F_m$ es $\Pr\{\operatorname{Bin}(3m+1,1/3)\le m\}$ por el tiempo del éxito $2m+1$ en ensayos de parámetro $2/3$. Para $m\ge1$, sumando tres ensayos a $X\sim\operatorname{Bin}(3m-2,1/3)$ se obtiene
$$
 F_m-F_{m-1}=\frac{8\Pr(X=m)-7\Pr(X=m-1)-\Pr(X=m-2)}{27}
 =-\frac{\Pr(X=m-1)}{9m}.
$$
Multiplicando por $A_m$ se obtiene $-b_{m-1}/9$. Como $A_m\to0$ y $F_0=2/3$, la suma por partes da $G_1=1/3+(8/9)\sum b_m$. Ahora sea
$$
 C_m=\frac{(3m)!}{(m!)^3 27^m},\qquad
 r_m=\frac{243m}{8}+\frac{27}{4}+\frac{9}{4(m+1)}.
$$
El cociente $C_{m+1}/C_m=(m+1/3)(m+2/3)/(m+1)^2$ da directamente
$$
 r_m C_m-r_{m+1}C_{m+1}
 =\frac{3m+1}{(m+1)^2(m+2)}C_m=6 b_m .
$$
Por Stirling $m C_m\to\sqrt3/(2\pi)$ y $r_0=9$. Concluimos
$$
 G_1=\frac13+\frac4{27}\left(9-\frac{243\sqrt3}{16\pi}\right)
 =\frac53-\frac{9\sqrt3}{4\pi}=1-s_* .                         \tag{12}
$$
Esto elimina el recurso a los apéndices de [Esc] en [P, Teo. 12] para esta constante.

Para la derivada, sea $W_{m,n}$ el sumando de $G_1$, $d=m-n$. Son las ocupaciones esperadas de $(m,m,n)$ de tres Poisson independientes de tasa uno iniciados en cero y matados si pierden el orden débil descendente. Se sigue de (1) por reflexión. El generador aplicado al hueco inferior más uno pierde $d+2$ cuando el superior es cero, y no se produce corrección al salir por abajo. Por Dynkin,
$$
 \sum_{m\ge n\ge0}(d+2) W_{m,n}=1 .
$$
En efecto la esperanza del hueco inferior más uno con supervivencia tiende a cero. En coordenadas estrictas desde $(2,1,0)$, la masa en $y_1>y_2>y_3\ge0$ al tiempo $t$ es $t^{-3}\prod_{i<j}(y_i-y_j)\prod_i\Pr(\operatorname{Pois}(t)=y_i)$ por el mismo determinante, y al multiplicar por un hueco la suma es $O(t^{-1})$ por momentos centrados. Derivando la serie se obtiene
$$
 G'_1=\tfrac23\sum_{m\ge n\ge0}(d-1) W_{m,n}
 =\tfrac23(1-3G_1)=2s_*-\tfrac43 .
$$
La derivación se justifica por (5) en uno. El resto para $x=\mu-1>0$ es $O(x^2)$ dividiendo la integral en $t=x^{-2}$. En la primera parte se usa (5) con $r=2$ en el segmento y en la otra se acotan las tres integrales de los términos por separado con $r=0,1$. La misma estimación en $t\le1$ es inmediata.

Como $z(1)=(3+\sqrt5)/2$, $z'(1)=-1/2-3/(2\sqrt5)$, (7) da
$$
 \kappa_D=\kappa+\kappa^2\left(s_*+\tfrac16+\tfrac3{2\sqrt5}\right)D^{-1}
          +O(D^{-2}),\qquad
 \frac{\kappa_D}{(1+D)^2}=\frac{\kappa}{\lambda}
               -\frac{b_P}{\lambda^{3/2}}+O(\lambda^{-2}),           \tag{13}
$$
con $\kappa=((1+\sqrt5)/2+s_*)^{-1}$ y $b_P=2\kappa-\kappa^2(s_*+1/6+3/(2\sqrt5))$. Se verifica así el signo del segundo término en [D, (PL)] con el cálculo de las palabras de [D, (PC)].

### 5. Qué falta al usar el puente

El término $(1+j)^{-1}$ de (8) no es uniformemente pequeño. Se requiere una cota de retorno en la ley original, con peso al fallar una ventana mayor. También se deben pagar las palabras cuyo último ascenso no está en el prefijo corto, el paso del horizonte $H$ al horizonte físico y el fallo de separación de los pisos. En particular, (8) no constituye una estimación uniforme de la cola completa condicionada a cualquier extremo. La suma en (2) tampoco autoriza a fijar el tercer total en el test exterior.

---

<a id="capitulo-04"></a>

## [04] De la omisión al costo individual en cajas intermedias

**13 de diciembre de 2026.** Revisión y variante de [E15, §§2–5]. Sólo se usa un radio en filas. Todas las ventanas de tiempo se tratan por [03, (8)] con el tercer total libre. Se comprueba el alcance de los insumos en cajas más bajas que las de [E15, (ColaM)]. No se necesita la estimación (Ind) a altura global.

### 1. Enunciado

Sea una caja **determinista** de $M$ filas con relojes independientes de Poisson de tasa uno y duración $t=M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^Y$ con $c>0$ fijo, $Y<8/3$. Sea $\mathcal J$ cualquier subconjunto determinista de filas a distancia $\ge\alpha M$ de los bordes para $\alpha>0$ fija. Los costos $c_r$ y la canónica $\pi$ son los de [02, §1]. Escribimos $O_r$ para la omisión por $\pi$, $N_{\mathcal J}$ para el número de omisiones, $D=\sqrt\lambda$, $q=M/\lambda$, $s_d=Dd^{1/3}$, $w_d=s_d^2$. $K$ permite potencias fijas de $\Lambda=\log(2+Mt)$, ajustables entre fórmulas. Para $\kappa_D$ de [03, (7)] se tiene
$$
 \mathbb E\left|\sum_{r\in\mathcal J}(c_r-\kappa_D{\bf1}_{O_r})\right|
       \le C_{\epsilon,c,\alpha,Y}\ell^\epsilon\sqrt q.          \tag{CI}
$$
Se usan [34, (Dur), (Sep), (SP), (AC1)], la regularidad y repulsión de las dos primeras líneas del libre de [M], [R], [T], la cota por fila de [01, §5] y el cálculo de [03]. Los pasos relativos a la marca privada se justifican a continuación. Para obtener (I) de [02] falta el conteo centrado, separado en otra nota.

### 2. Omisión, desintegración y regularidad

Borrada la fila $r$, sean $A$ el perfil libre de las $n=r-1$ filas anteriores desde cero y $C$ el perfil libre decreciente de las $M-r$ posteriores hasta $t$. Sea $s$ el extremo derecho de la última meseta de máximo $L^\circ$ de $A+C$. Se admiten valores laterales en los cortes. En el interior hay una caída de $C$ en $s$ y $A(s)+C(s-)=L^\circ$. El caso sin espacio para las ventanas se descarta con probabilidad de potencia arbitraria por (Dur) en la caja privada de $M-1$ filas. Desde $s$ se leen en el pasado $P=A(s)-A((s-u)-)$, $Q=C((s-u)-)-C(s-)$, y en el futuro $P=C(s)-C(s+u)$, $Q=A(s+u)-A(s)$. En cada sentido $N$ cuenta las marcas de $r$ desde $s$. No hay tal marca en $s$ casi seguramente.

En la notación $T,I,J$ de [03], $O_r$ equivale a $J\ge0$ hasta el extremo físico en las dos lecturas. En $O_r$, salvo fila vacía,
$$
 c_r=\min\{ m^-,1+m^+\},\qquad m^\pm=\min_{\text{saltos de }N}J.       \tag{V}
$$
En efecto, si el óptimo completo coincide con el privado, el privado que pasa por $s-$ se mantiene en filas $<r$ hasta allí. La canónica inferior no puede haber tomado antes una marca de $r$. Si algún óptimo usa $r$ después, la canónica no puede omitirla, pues en ese caso sería un óptimo privado con la primera marca de la derecha estrictamente posterior a $s$. Por tanto la omisión equivale a que toda trayectoria que visita $r$ cueste al menos cero y cueste al menos uno si toma una marca de $r$ posterior a $s$. Para primera y última marcas $u\le v$ en $r$ el mejor peso es $A(u-)+N_r[u,v]+C(v)$, con $N_r$ en tiempo físico. En cada mitad basta fijar la marca más distante del corte y optimizar el otro extremo, obteniendo $J$ o $1+J$. En el salto de $N$ que se evalúa, el máximo de $T$ se realiza usando al menos esa marca, ya que tomar un punto justo anterior da una unidad más que el intervalo vacío y $Q$ no salta allí. Entre marcas de $N$ la supervivencia se conserva si $P\ge Q$, lo que da el máximo privado. Una visita a ambos lados no gana frente a usar sólo la parte pasada, pues la parte futura pierde al menos la unidad de la caída de $C$. Así se obtiene (V) con la corrección a [P, Lema 6]. Recíprocamente las dos supervivencias aseguran $P\ge Q$ y seleccionan precisamente la última caída desde el máximo, porque se reserva una unidad en el futuro.

**Regularidad.** En las ventanas de radio $H\le w_M\ell^{-\eta}$ para $\eta>0$ fijo, salvo fallo de potencia arbitraria, los incrementos de las dos primeras líneas de cada cara en subintervalos de longitud $u$ se desvían de $\mu u$ en a lo sumo $K(1+\sqrt u)$, $\mu=1+1/D$, en su orientación creciente. Para $N$ se usa tasa uno. El corredor de $s$ es $|s-tn/(M-1)|\le K w_M$ por (Dur). A una punta las alturas centradas de las dos primeras líneas tienen cotas $K s_M$ por [M, Lema 14.13] y [R, (MF1)]. Para recordar por qué se admiten longitudes menores que $\ell$, se aplica la comparación de medias secantes de [R, §2] a la suma de las primeras $h=1,2$ líneas. Condicionalmente a las puntas del puente y la palabra de etiquetas de salto, el número de saltos en la primera mitad domina al binomial de parámetro $1/2$ del total. Desplazar saltos hacia la primera mitad conserva el orden interno dado por la palabra y sólo favorece el piso. La cola inferior, doblando el intervalo hacia la derecha para la cota inferior del incremento y hacia la izquierda para la superior, controla las diferencias de raíces de pendientes por $K/\sqrt u$ tras suma geométrica hasta longitud comparable con $w_M$. Allí las puntas y la curvatura controlan la secante con error $K/s_M$. Se resta para obtener la segunda línea. Basta unión polinómica con extremos enteros y redondeo monótono. La variación de la derivada en el corredor cuesta $K u/s_M$. En particular, en la lectura correspondiente,
$$
 |P(H)-\mu H|+|Q(H)-\mu H|\le K\sqrt H,\qquad
 I(H)\le K\min(\sqrt H,D)                                      \tag{T}
$$
para $H$ que crece como potencia, maximizando $-u/D+K(1+\sqrt u)$.
**Separación de pisos.** Sin condicionar a $O_r$, el fallo de que las cuatro cuerdas en las dos semiventanas estén a distancia $\sqrt H\,\Lambda^{C_1}$ del piso correspondiente cuesta
$$
 K(\sqrt H/s_M)^5+O_A(\ell^{-A}) .                               \tag{P}
$$
Se usa aquí la prueba de [D, (PF)], no el rango del enunciado de [R, (1)] para $\sqrt H<D$. Con la regularidad anterior, el fallo implica en algún centro determinista $z$ de malla $H$ del corredor una brecha $\le K\sqrt H$ y un techo $A(v)+C(v)\le A(z)+C(z)+K\sqrt H$ en $[z-c_2w_M,z+c_2w_M]$. El margen de una unidad por escalera es absorbible. Por [M, Prop. 5.8] la brecha en el centro cuesta $K(\sqrt H/s_M)^3$. En cada mitad de longitud $c_2w_M$ se condiciona en las puntas y los pisos de las dos primeras líneas de la cara en cuestión y de la primera de la opuesta. Se quitan los pisos por FKG pues el techo es decreciente en las alturas físicas. Se mantiene el orden previo del primer par. Tras invertir signo en la cara opuesta se tienen tres puentes crecientes que deben conservar el orden, con diámetros $\le K\sqrt H$ en el centro y $\le K s_M$ en los extremos alejados. Los desplazamientos cruzados son comparables con $w_M$. El cociente de determinantes de [R, (2)] cuesta $K H/s_M^2$ por mitad. Las condiciones de regularidad interior se descartan antes de desintegrar. Multiplicar las tres cotas y sumar $K w_M/H$ centros da (P). El único dato de regularidad en los extremos alejados es el de las puntas. Esto explica que el argumento funcione incluso si $H<\ell$.

### 3. Qué se puede leer fuera del puente

Usamos la inversión de [E15, §2]. Damos los detalles que afectan a la selección de la canónica. En la cara izquierda sea $A_l$ el libre hasta la fila $l$ y $Y_l$ su reloj. Con $A_0=0$,
$$
 K_l=\sup_{v\le\cdot}(A_{l-1}(v)-Y_l(v)),\qquad A_l=Y_l+K_l,\quad R_l=A_{l-1}-K_l.
$$
$R_l$ es la cuenta de letras $l$ expulsadas de la primera fila RSK. Dado $A_n$, todos los $R_l$ y los terminales $A_l(t)$, se recuperan los relojes mediante
$$
 K_l(z)=\min\{K_l(t),\inf_{u\ge z}(A_l(u)-R_l(u))\},\quad
 A_{l-1}=R_l+K_l,\qquad Y_l=A_l-K_l.
$$
La igualdad se alcanza justo antes del siguiente aumento de $K_l$ o se toma el terminal. Recíprocamente la fórmula produce saltos de $K_l$ sólo en los de $A_l$, cuando se alcanza el nivel anterior de $K_l$ en $A_l-R_l$. Se obtiene de nuevo el máximo corrido. Al variar $A_n$ con terminal fijo, el único piso es $A_n\ge L_{R_{2:n}}(0,\cdot)$, la segunda longitud de RSK. En efecto, si $A_l$ domina ese piso hasta $l$, el término con ínfimo garantiza $A_{l-1}(z)\ge L_{R_{2:l-1}}(0,z)$ por concatenación con la última fila. La opción terminal lo garantiza por la realización original. En $t$ los terminales se conservan por inducción. La necesidad sigue de insertar la palabra expulsada. La inversión es biyectiva y mantiene el conjunto de tiempos. La densidad de los tiempos ordenados con etiquetas era constante y por tanto queda constante en la nueva parametrización, con medida de conteo en los terminales.

En la ley restringida a $O_r$ se fijan $s$, los relojes expulsados y terminales de ambas caras, los perfiles $A,C$ fuera de $(s-H,s+H)$ y a ambos lados de $s$, las marcas de $r$ exteriores y los dos $I(H)$. Llamamos $\mathcal D_H$ a estos datos. Se desintegra marcando la caída de $C$ en la densidad de tiempos ordenados. La condición de última caída y omisión equivale a las dos supervivencias por §2. Su continuación exterior se determina por $I(H)$ y $J(H)=P(H)-Q(H)-I(H)$. Así las dos mitades son condicionalmente independientes, cada una con la ley de [03, §1] más sus pisos. En particular el número de marcas de $r$ en cada mitad **no está fijado**. Para ventanas anidadas de radio mayor los datos se recuperan propagando la recursión de $I$ hacia fuera. Así $\mathcal D_U\subset\mathcal D_H$ si $U\ge H$.

Sea $m=\lceil\ell\rceil$ y $l=n-m$. Para $\ell$ grande es positivo. Desarrollando la inversión,
$$
 A_l(z)=\min\{C_l(z),\inf_{u\ge z}[A_n(u)-L_{R_{l+1:n}}(z,u)]\},\quad
 G_l(u)= A_n(u)-\sup_{z\le u}\{A_l(z)+L_{R_{l+1:n}}(z,u)\}\ge0 .
$$
$C_l$ contiene todas las opciones terminales y no depende del interior de $A_n$. Las dos operaciones variacionales son no expansivas. Se interpola $A_n$ linealmente en ambas mitades y se calculan $A_l^0,G_l^0$ con esa entrada. Con $B_H=K\sqrt H$ dominando el desvío de cuerda en §2, el test exterior es
$$
 \inf_{|u-s|\le H}G_l^0(u)>4B_H.                               \tag{F}
$$
Si se cumple y la realización es regular, todos los $u$ en la ventana se pueden omitir del ínfimo sin cambiar $A_l$. Quedan determinados $A_l$ y los relojes anteriores hasta $l$.
Queda también determinado el prefijo canónico. En un par de filas $(A,Y)$ y su transformada $(R,B)$ por la recursión anterior, $L_{A,Y}(z,s)=L_{R,B}(z,s)$ en todo subintervalo. Si $K$ permanece constante allí se comprueba directamente. Si aumenta, el máximo de $A-Y$ en el intervalo es $K(s)$ y el de $R-B=A-Y-2K$ es $-K(z)$, alcanzado inmediatamente antes del primer aumento. Usando la identidad sucesivamente, hay un cruce óptimo desde $l$ a $l+1$ en algún instante de $[z,s]$ si y sólo si
$$
 A_l(z)+L_{R_{l+1:n}}(z,u)=A_n(u)
              \quad\text{para algún }u\in[z,s].
$$
En efecto, el óptimo con ese requisito es $A_l(z)+L_{A_l,Y_{l+1:n}}(z,s)$ y la última fila transformada es $A_n$. Bajo (F), en este test tampoco intervienen $u$ de la ventana. Se conoce el último cruce con ambos límites laterales, luego el prefijo por herencia. En $O_r$ el inicio de la canónica coincide con la canónica izquierda hasta $s$ por §2. Para un test acotado que sólo lee este prefijo y sus relojes se toma su esperanza condicional en las realizaciones regulares de la fibra, o cero si no las hay. En ellas el test es constante y el error en la ley original se acota por la masa irregular por dos veces la norma del test. Nunca se condiciona el cálculo de un puente a esa regularidad.

Si falla (F), hay $|u-s|\le H$ con $G_l(u)\le 6B_H+1$. Para justificar su interpretación, se anteponen a $Y_{l+1:n}$ dos copias de $A_l$, poniendo cada par simultáneo en orden decreciente de etiquetas. No pueden recogerse ambas por una cadena. La primera longitud RSK es $A_n(u)$ y la segunda $A_n(u)-G_l(u)$. En efecto la letra de la copia más alta se expulsa en el segundo instante de cada par, y las demás expulsiones son $R_{l+1:n}$ porque el primer perfil a la salida del par de filas es $A_l$. Cuando hay dos expulsiones en el mismo par, la primera tiene mayor etiqueta, de modo que la palabra expulsada equivale para el libre a anteponer $A_l$ a $R_{l+1:n}$. Por Greene hay dos cadenas disjuntas en ese sistema con peso total $2A_n(u)-G_l(u)$. En cada una se puede sustituir la parte de las copias por una cadena real de las primeras $l$ filas sin perder peso. Quedan disjuntas en marcas en las últimas $m$ filas de la cara. Se pegan al mismo sufijo óptimo desde $u$ en las filas $>r$. En $O_r$, $L-A_n(u)-C(u)\le K\sqrt H$ por cancelación de las pendientes en §2, incluida la unidad en $s$. Por tanto en la caja entera hay dos cadenas de déficit $\le b_H=K\sqrt H$ disjuntas en una banda fija de $\asymp m$ filas a distancia $\asymp m$ a la izquierda de $r$, por ejemplo el tercio central de las últimas $m$ filas anteriores. Llamemos $F_r(b_H)$ a esta existencia.

### 4. Retornos y marca de una ventana anterior

Sea $p_r=\Pr(O_r)$. Sea $\mathcal R(a,u)$ la existencia de una visita a $r$ a distancia temporal $\ge a$ de $s$ o de un corte privado sin tomar $r$ a esa distancia, con pérdida $\le u$ respecto del privado. Para $a$ creciente como potencia y $a\ll w_m$ con margen de potencia,
$$
 \Pr(O_r,\mathcal R(a,u))\le K\min(1,(u+1)/\sqrt a)\,p_r+O_A(\ell^{-A}).
                                                                    \tag{R1}
$$
Es [D, (PR)]. Para recordar la uniformidad, la celda de $s$ de longitud $a/4$ se sube mediante el reparto binomial en las dos vecinas, usando $C$ para una rival futura y $A$ para una pasada. El máximo privado sube exactamente en el desplazamiento y ninguna rival gana más. Se conserva el último cruce y la omisión, por el criterio de §2. El máximo privado en la región alejada exterior a las tres celdas queda fijo. También el máximo con última marca de $r$ en esa región futura, pues sólo consulta $C$ en esa última marca. Para la región pasada se usa la primera marca. En cada caso hay $O(1+u)$ repartos contribuyentes, por ser afín de pendiente uno el máximo privado en la celda. La regularidad de §2 da $\gtrsim\sqrt a/K$ incrementos de peso comparable, que respetan los pisos. Se suma en las celdas disjuntas en la imagen. La comparación de pesos se hace como en [34, (AR)] antes de exigir ninguna regularidad en las imágenes.

Cuando $b/s_m$ decrece como potencia,
$$
 \Pr(O_r,F_r(b))\le K(b+1)p_r/s_m+O_A(\ell^{-A}).                \tag{R2}
$$
En el tercio indicado se usa (Dur) y (Sep) en un bloque interior de altura comparable con $m$. Alguna de las dos cadenas está separada de la canónica en un corte de la malla. Se aplica (AC1) con portadora canónica y costo la omisión en $r$. Este razonamiento permite cualquier test canónico no negativo acotado por uno leído en un vecindario de radio $m/100$ de $r$, situado al mismo lado del corte, reemplazando $p_r$ por su media. Se puede cambiar la banda por otra de altura comparable y a distancia comparable a $m$ a uno u otro lado, ajustando el radio de lectura.
Cuando además $(u+1)/s_m$ decrece como potencia y $b\ge1$, se obtiene
$$
 \Pr(O_r,\mathcal R(a,u),F_r(b))
 \le K\frac{u+1}{s_m}\left(1+\frac b{\sqrt a}\right)p_r+O_A(\ell^{-A}).
                                                               \tag{R3}
$$
En la rival del retorno se toma el arco entre la última marca común en filas $<r$ y la primera común en filas $>r$, permitiendo extremos ficticios. En el retorno privado el tiempo de cruce está entre esas marcas. Si una queda a más de $m/100$ filas, hay cerca de $r$ un bloque de altura comparable a $m$ sin marcas comunes, y el argumento de (R2) con $u$ basta, olvidando $F_r(b)$. En otro caso se exige como test la omisión y la posibilidad de sustituir un tramo entre esas marcas con pérdida $\le u$ para realizar el retorno. Se permite cualquier pareja de marcas canónicas en el vecindario, con el cruce privado o la visita en el tramo modificado. Es local porque en la omisión $s$ es la primera marca de la canónica en filas $>r$, visible allí. Si al verificar una sustitución se omite parte del intervalo exterior, se completa el tramo con la canónica sin perjuicio del déficit. Todo éxito del test implica $O_r,\mathcal R(a,u)$. Así se usan (R2) con este test y después (R1) para su media. Esta prueba es la de [E15, (Ret2)] con sólo el radio $m$.

### 5. Selección multiescala y test hacia atrás

Sea $Y_r$ un test de módulo $\le1$ que se lee en los relojes y la canónica hasta la fila $r-1-m$. Sea $X_r=c_r-\kappa_D{\bf1}_{O_r}$. Fijemos $\rho>0$ arbitrariamente pequeño. Se toman radios $H$ en una lista geométrica en exponentes, desde $\sqrt H_{\rm min}=\ell^\rho$ hasta
$$
 \sqrt H_{\rm max}=\ell^{-\rho}\min\{s_m,\ell^{1/4}M^{5/18}\},
$$
con cociente de raíces consecutivas $\le\ell^{2\rho}$ y longitud acotada según $\rho$. Se elige el radio más grande en que vale (F). El evento de elección es medible en $\mathcal D_H$ por anidamiento. Multiplicando por él la extensión condicional del test de §3 se obtiene un test $V_r$ de módulo $\le1$ legible en los datos de la ventana. Si el radio no es máximo, se llama $U$ al inmediatamente mayor. Entonces salvo excepción regular $|V_r|\le{\bf1}_{F_r(b_U)}$ en $O_r$. Para esa afirmación sólo se usa que la elección implica el fallo exterior a escala $U$, no que el test tenga valor constante en la totalidad de la fibra.

Para el radio máximo afirmamos
$$
 |\mathbb E X_r V_r|\le K\left(p_r/\sqrt H+(\sqrt H/s_M)^5\right)
                  +O_A(\ell^{-A}).                              \tag{E1}
$$
Para los restantes afirmamos
$$
 |\mathbb E X_r V_r|\le K\left((1+\sqrt{U/H})p_r/s_m+(\sqrt H/s_M)^5\right)
                  +O_A(\ell^{-A}).                              \tag{E2}
$$
Los tests se toman cero fuera de $O_r$ cuando hace falta.

**Prueba de las dos estimaciones.** En cada lado se aplica [03, (8)] a los umbrales $R$ pasado y $R-1$ futuro de (V), hasta un corte polilogarítmico que domine $c_r$ fuera de una excepción de potencia arbitraria. Para cero el factor es uno. Se usa (T) y se paga (P) sin peso. Los pisos se retiran y reponen según [03, §3]. El error por la cola de $q_R^\mu$ es despreciable por [03, §2]. Los dos factores se multiplican condicionalmente a los datos de §3 y los errores se suman porque son probabilidades. Detallamos los tres errores que dependen de la ventana y el test.

* El término $K H^{-1/2}$ se multiplica por $\mathbb E[{\bf1}_{O_r}|V_r|]$, a lo sumo $p_r$ o $K b_U p_r/s_m$ más la excepción por (R2).
* Si $j=J(H)\le u$ en alguna de las mitades, se tiene $\mathcal R(H/2,u+1)$ fuera de una excepción de potencia arbitraria. Si $I(H)=0$, se usa el cruce sin tomar $r$. Si $I(H)>0$, el intervalo que logra $T(H)$ debe contener una marca. Contiene entonces la última marca de $N$ hasta $H$, que dista al menos $H/2$ del origen salvo la ausencia de marcas en la segunda mitad. Ese fallo tiene probabilidad $\le e^{-H/2}$ antes de condicionar pues $s$ es privado. Este argumento no requiere una separación de derivas. Aplicando (R1) o (R3) a niveles diádicos de $1+j$ hasta $\sqrt H$ se acota $\mathbb E[{\bf1}_{O_r}|V_r|/(1+j)]$ por el primer término de (E1) o de (E2) más la excepción. Para $j>\sqrt H$ se usa el cálculo del punto anterior. Obsérvese que $u+1\le 3\sqrt H\ll s_m$ con margen de potencia en todos los usos.
* Cuando $j\ge R$ y el prefijo de [03, (4)] tiene longitud $>L=\lfloor H/\Lambda^{C_2}\rfloor$, en su última subida están $I=0$, $P-Q=R$. Es un cruce privado de pérdida $\le R+1$ a distancia $\ge L/10$ salvo excepción de potencia arbitraria por la regularidad de §2. Para pasar del mínimo hasta $H$ al físico, una modificación de la cola requiere una visita de pérdida $\le R+1$ a distancia $\ge H$ por (V). En ambos casos se usan (R1) o (R3) en el ambiente original. En $j<R$ ya se pagó el error trivial. Estas cuentas se aplican al indicador que se quitó, volviendo a poner los pisos antes de acotarlo en la ley original.

Al sumar las colas y usar (7) de [03] se obtienen (E1) y (E2). Los costos excepcionales se controlan por momentos polinómicos del total de marcas, eligiendo las potencias antes de truncar.
Si no se elige ningún radio, (R2) a escala mínima cuesta $K\ell^\rho p_r/s_m$ más la excepción. Usando $\sum p_r\le Kq$ por [01, §5] y
$$
 M(\sqrt H_{\rm max}/s_M)^5 \le C q\,\ell^{-1/4}M^{-5/18},
$$
resulta para todo $\epsilon'>0$, escogiendo $\rho$ suficientemente pequeño,
$$
 \sum_{r\in\mathcal J}|\mathbb E X_r Y_r|
 \le C_{\epsilon'}\ell^{\epsilon'} q\left(s_m^{-1}+\ell^{-1/4}M^{-5/18}\right).
                                                                    \tag{E3}
$$
No hay dependencia en la elección de los tests aparte de sus restricciones de lectura y tamaño.

### 6. Taylor y conclusión local

Sea $\widehat c_r$ el costo localizado en radio $\lfloor m/100\rfloor$ de [02, §2], con truncamiento $K_*$ suficiente, y $\xi_r=\widehat c_r-\kappa_D{\bf1}_{O_r}$. La prueba con el arco largo de §4 da $\sum\mathbb E|X_r-\xi_r|\le K q/s_m$. Sea $Z_j=\sum_{r\in\mathcal J,r\le j}\xi_r$, igual a cero antes del inicio. Para $a=\sqrt q$ y $\Phi(x)=\sqrt{a^2+x^2}$ se tiene $|\Phi'|\le1$, $0\le\Phi''\le1/a$. Taylor, sumado por filas, da
$$
 \mathbb E|Z_M|\le a+\sum_{r\in\mathcal J}\mathbb E[\xi_r\Phi'(Z_{r-1})]
                  +\tfrac1{2a}\sum_{r\in\mathcal J}\mathbb E\xi_r^2.
$$
La suma de segundos momentos es $\le Kq$ por el truncamiento y $\sum p_r\le Kq$. Cambiar el test por $Y_r=\Phi'(Z_{r-2m})$ cuesta en total $\le K\ell^{\epsilon'}q/a$, por (SP) en $2m$ filas y $\sum\mathbb E|\xi_r|\le Kq$, pagando las excepciones por el truncamiento. El nuevo test sólo requiere las filas hasta $r-1-m$, incluso con el radio de lectura adicional. Se reemplaza $\xi_r$ por $X_r$ y se aplica (E3). Cambiando asimismo la suma final,
$$
 \mathbb E\Big|\sum_{\mathcal J} X_r\Big|
 \le C_\epsilon\ell^\epsilon\left[\sqrt q+ q/s_m+q\ell^{-1/4}M^{-5/18}\right].
$$
Ahora $\sqrt q/s_m\lesssim M^{1/2}\ell^{-4/3}=o(1)$ y $\sqrt q\,\ell^{-1/4}M^{-5/18}\lesssim M^{2/9}\ell^{-3/4}=o(1)$ por $Y<8/3$. Esto prueba (CI). El argumento es uniforme para los parámetros indicados al inicio. No se extrapola a una caja elegida por la canónica. Para ese uso se pasa por la localización y (TRm) de [02, §2].

---

<a id="capitulo-05"></a>

## [05] Conteo interior por el perfil marcado

**13 de diciembre de 2026.** Reconstrucción de [2, §§1–6], [34, (CB5)–(CB8)] y [D, (C3)]. Se prueba el insumo de conteo requerido en [02, (I)] también por debajo de $M=\ell^{8/5}$. Se detalla la comparación de energía y se usa la repulsión cúbica incluso en la fibra mala inicial, sin estimar la ley condicional al pivote en esa fibra.

### 1. Ley, canónica y fuente de saltos

En la caja determinista de [04, §1], $V=M\lambda$, $\lambda\asymp\ell$, $D=\sqrt\lambda$, $q=M/\lambda$, $p=(1+D)^{-2}$ y $\ell^{1+c}\le M\le\ell^Y$, $Y<8/3$. Tomamos un intervalo $J$ de longitud al menos $M/2$ con márgenes $\ge\alpha M$, $c,\alpha>0$ fijos. Los relojes son independientes de Poisson de tasa uno. $N_J$ cuenta las filas de $J$ omitidas por la canónica inferior de último cruce. Escribimos $K$ por constantes polilogarítmicas en $\Lambda=\log(2+MV)$, que pueden variar. Probaremos
$$
 \mathbb E|N_J-p|J||\le K\sqrt q .                                      \tag{N}
$$
La prueba usa (Dur), la cota por fila de [01, §5], [M, Lemas 5.2, 5.4, 14.13 y Prop. 5.8], [R, §1 y (MF1)] y RSK. Los errores de potencia arbitraria se entienden para cada potencia fija que se precise, eligiendo las constantes de las estimaciones previas. Totales de marcas y volúmenes tienen momentos de cualquier orden acotados por potencias de $\ell$.

En el corte temporal $z$ sean $A_i$ el libre de las filas $1,\ldots,i$ en el pasado y $C_i$ el de $i,\ldots,M$ en el futuro, usando intervalos de tiempo disjuntos. Con $A_0=0$, el perfil es $y_i=A_i-A_{i-1}$. La etiqueta es el menor índice que maximiza $A_i+C_i$, o cero si su altura pasada es cero. El máximo vale $L=L(V,M)$. En el sentido directo, el reloj $r$ aplica $T_r$ al perfil aumentando $A_i$ en uno para $r\le i<l$, con $l$ el siguiente incremento positivo tras $r$ o $M+1$. Al deshacerlo, si la etiqueta posterior es $r$, se recoge la marca y se va al último $h\le r$ con $y_h>0$ o a cero si no lo hay. Aquí $y$ es el perfil anterior. En otro caso se conserva la etiqueta.

Para comprobar la regla, todo óptimo que usa la marca alcanza $A_r+1+C_r$ y el primero que lo hace parte del primer índice de la meseta de $A_r$ hacia la izquierda. Si $r$ maximiza después y es el menor, ningún índice anterior a esa meseta podía ya alcanzar el óptimo sin la marca. Si la etiqueta posterior es distinta de $r$, su altura no aumentó, pues un índice elevado a su derecha es dominado por $r$. Un nuevo índice estrictamente menor que la etiqueta que empatara gracias a la marca requeriría que $r$ también maximizase después, a la derecha de la etiqueta. La meseta debería extenderse a la izquierda de la etiqueta y eso contradice la minimalidad de ésta, por monotonía de $C$. El código cero conserva la convención de arranque sin marca. Esta elección es la mínima en cada columna de la rejilla de la palabra, equivalente a posponer los cruces. La cadena elegida tiene $L$ marcas. El proceso marcado en tiempo inverso es markoviano. El pasado dado el perfil y todo el futuro tiene ley que depende sólo del perfil y las etiquetas anteriores se recuperan por la regla verificada. La etiqueta y los perfiles posteriores se determinan a partir del perfil y el futuro en el corte.

Se llama salto contado a una marca recogida. Sea $B=r-h$ su desplazamiento y $n_0=\lceil\Lambda^{12}\rceil$. Sumamos sólo por predecesores $h\in J$ y $B\le n_0$. Con
$$
 g_p(b)=(b-1)_+-2pb+p^2(b+1),\qquad Y_J=\sum g_p(B)
$$
se tiene
$$
 \mathbb E|N_J-p|J|-Y_J|\le K(1+q M^{-1/3}).                         \tag{1}
$$
En efecto, salvo fallo de potencia arbitraria, los saltos y los tramos inicial y terminal sin marca tienen longitud a lo sumo $n_0$. Si no, se puede colapsar a duración cero un bloque de $n_0$ filas de una geodésica, contradiciendo (Dur) en ese tamaño. Si en (Dur) se ha aumentado la potencia inferior de logaritmo, se aumenta también la de $n_0$ en toda esta nota. Los interiores de los saltos cuentan las omisiones y los saltos positivos particionan las distancias recorridas. Así las sumas de $(B-1)_+$ y de $B$ difieren de $N_J$ y de $|J|$ respectivamente en $O(n_0)$ por los bordes. El número de marcas contadas difiere del recogido en $J$ en a lo sumo dos, por monotonía de las filas. La restricción canónica es libre entre sus propios cortes. Su duración difiere de $\lambda |J|$ en $O(K\lambda M^{2/3})$ por (Dur). Por [M, Lema 14.13], simultáneamente en los cortes comparables por encierro entre tiempos enteros, su peso es $(\lambda+2D)|J|+O(K\lambda M^{2/3})$. Esto da (1) usando $p^2(1+\lambda+2D)=p$.

### 2. Energía y traslado a pivotes

Sea $\mu_z$ la ley del estado marcado $Z_z$. Las aristas en tiempo inverso tienen conductancias $J_z(v,w)$ dadas por masa inicial por tasa, con canales de reloj distinguidos. La fórmula de Mecke las calcula insertando una sola marca en $z$, sumando la ley de los medios pasado y futuro ordinarios para los que esa inserción da la arista. Definimos
$$
 \mathcal E_z(f)=\tfrac12\sum_{v,w}J_z(v,w)(f(w)-f(v))^2,\qquad
 \|b\|_{-1,z}^2=\sup_f(2\langle b,f\rangle_{\mu_z}-\mathcal E_z(f)).
$$
Para una fuente de densidad $b_z$ se tiene
$$
 \mathbb E\left(\int_0^V b_z(Z_z)\,dz\right)^2
          \le 2\int_0^V\|b_z\|_{-1,z}^2 dz.                       \tag{2}
$$
En el sentido en que corre el proceso, sea $u$ la esperanza dada la posición presente del integral restante. El integral acumulado más $u$ es una martingala. La isometría de sus saltos iguala la izquierda con el segundo momento inicial de $u$ más $2\int\mathcal E_z(u_z)dz$. Abriendo el cuadrado e integrando primero hacia el futuro del proceso, la misma izquierda es $2\int\langle u_z,b_z\rangle_{\mu_z}dz$. El supremo por múltiplos de $u$ y Cauchy–Schwarz dan (2). Se puede localizar en subintervalos interiores y conjuntos finitos de estados, tomando luego límites. En efecto, el conteo de saltos está dominado por el total de marcas, su compensador es de segundo momento finito por la isometría, y los integrales de módulos de las fuentes usadas se mayoran por éste multiplicado por constantes dependientes de $M,V$. El proceso es puro salto con canales absolutamente continuos en tiempo por Mecke. En subintervalos interiores las tasas por estado de masa positiva son localmente acotadas por la continuidad y positividad de esa masa. La martingala de esperanza condicional del integral terminal es cuadrado integrable y su variación cuadrática se obtiene de los saltos de $u$.

La diferencia de $Y_J$ con el integral de su tasa de recompensa cuesta en segundo momento
$$
 \mathbb E\sum g_p(B)^2\le C p^4\mathbb E L+C p^2 M+Kq\le K q .       \tag{3}
$$
Para $B\ge2$ se carga una fila omitida distinta en $J$ ampliado en $n_0$, usando [01, §5]. Alternativamente se puede omitir la referencia a [01] en esta cuenta. Por el pivote que sigue y Mecke la media de tales saltos es $\le n_0\int W_2\,d\nu_z dz\le Kq$ por el cálculo de $W_2$ en (11) y (12), independiente de (3), como se detalla en [revisión de 05, §5](revision_05.md). Los desplazamientos unitarios son a lo sumo $M$. Se usa $\mathbb E L\le V+2\sqrt{VM}$ por [M, Cor. 5.3].

En un corte ordinario fijamos $h\in J$, $y_h>0$, y exigimos que la inserción en $h$ seleccione la etiqueta $h$. Llamamos pivote a este evento y $d\nu_z$ a la ley ordinaria restringida a él, sumada sobre $h\in J$. Su masa integrada es a lo sumo $\mathbb E L$. Escribimos $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$ y $W_j={\bf1}_{\{U_j=V_j=0\}}$. Para $0\le b\le n_0$, la inserción en $h+b$ da un salto contado de predecesor $h$ precisamente en el pivote con $W_b=1$. La meseta pasada es necesaria para ese predecesor y la futura para ganar estrictamente al índice $h$ si $b>0$. En ellas, las restricciones restantes son iguales para las dos inserciones. Por tanto la conductancia $w_b$ a perfil y $h$ fijos es a lo sumo $w_*=w_0$.
En la acción de la tasa sobre un test $f$ se puede reemplazar $f(T_{h+b}y,h+b)$ por $f(T_hy,h)$ al costo integrado en norma dual cuadrática de $Kq$. Se pasa por $(y,h)$ mediante las dos aristas reales. Por Cauchy–Schwarz y la identificación de las aristas por perfil, etiqueta y canal, el costo por familia es a lo sumo
$$
 C\sum_{b\ge1} w_b g_p(b)^2+C(\sum_{b\ge1} w_b g_p(b))^2/w_*
 \le C(1+n_0)\sum_{b\ge1}w_b g_p(b)^2 .
$$
Se omiten familias de masa cero. Se integra y usa (3) por Mecke. La tasa trasladada actúa por
$$
 \int W f(T_hy,h)\,d\nu_z,\qquad W=\sum_{b=0}^{n_0}g_p(b) W_b,\qquad
 |W|\le K(p^2+p W_1+W_2).                                         \tag{4}
$$
Al tratar otros pesos en lugar de $W$ se usará su densidad sobre el mismo estado marcado. La cota en media del módulo del integral temporal se obtiene integrando el módulo del peso contra $d\nu_z\,dz$.

### 3. Comparación con dos caminos confinados

Las dos palabras de marcas independientes del corte, la futura leída invirtiendo filas y tiempo, producen por RSK patrones de Gelfand–Tsetlin independientes $\lambda^{+,i},\lambda^{-,i}$. El nivel $i$ corresponde a las primeras $i$ letras de cada alfabeto ordenado. Sus primeras partes son $A_i,C_{M-i+1}$. Cada patrón es uniforme dado el nivel máximo, porque todas las palabras de la misma longitud tienen el mismo peso y los tableaux de registro posibles sólo dependen de la forma. Para $n\ge n_0$, $h+n<M$, fijamos como exterior $\mathcal O_n$ todas las partes salvo las primeras correspondientes a $U_j,V_j$ con $1\le j<n$, fijando en particular $X=U_n,Y'=V_n$. En una fibra de masa positiva bajo $\nu_z$ la ley es uniforme sobre los dos recorridos no decrecientes desde $0,0$ con esos extremos y restricciones
$$
 U_j\ge \alpha_j=\lambda_2^{+,h+j+1}-A_h,\quad
 V_j\le \beta_j=C_h-\lambda_2^{-,M-h-j+2},\quad U_j\le V_j+1.          \tag{5}
$$
Las dos primeras son las de entrelazamiento. La última se debe al pivote, que exige $A_i+C_i\le A_h+C_h+1$ a la derecha, y $A_i+C_i\le A_h+C_h$ a la izquierda. Donde la inserción eleva $A_i$ a la derecha, la restricción más fuerte ya vale por monotonía de $C$ y constancia de $A$. La condición del extremo $X\le Y'+1$ está incluida.

Para toda familia exterior de fibras retenidas y un peso $b$ centrado en cada una, la densidad $\mathcal B$ de su acción como en (4) satisface
$$
 \|\mathcal B\|_{-1,z}^2
 \le C n\int_{\rm retenidas}(3+n+X+Y')^2\mathbb E_n(b^2)\,d\nu_z .      \tag{6}
$$
Aquí $\mathbb E_n$ es la media en la fibra. Se detalla la prueba de [2, (4)–(5)], incluida la contracción por torres de Wilson.

**Poincaré.** Sea $\Omega$ el conjunto de (5), con extremos fijos. Su grafo cambia una suma parcial en una unidad. Para una función $F$ sobre ese grafo,
$$
 \operatorname{Var}_\Omega F\le
 C(3+n+X+Y')^2|\Omega|^{-1}\sum_{v\sim w}(F(v)-F(w))^2 .              \tag{7}
$$
Representamos los dos caminos norte-este desde $(-1,0),(-2,2)$ hasta $(n-2,X),(n-3,Y'+2)$ poniendo los pasos horizontales de índice $j$ en las alturas $U_j,V_j+2$. En las abscisas comunes la altura máxima del tramo vertical inferior y la mínima del superior se comparan con el mismo $j$, así que la disjunción equivale al orden de (5). Tras girar, la diagonal $d=x+y$ es el argumento y $a=y-x$ es la altura. Son dos caminos de pasos $\pm1$ con separación al menos dos en las diagonales comunes. El superior comienza una diagonal más tarde y termina en la misma o más tarde. La condición de piso de la curva inferior es una barrera fija inferior en estas coordenadas. En efecto, para caminos con iguales extremos el orden diagonal equivale al orden de las alturas de los pasos horizontales, y se puede usar el menor recorrido compatible con ese piso solo. Análogamente se obtiene una barrera superior fija. Se mantienen los extremos fijos de cada camino. El conjunto es cerrado por mínimo y máximo, luego tiene extremos ordenados.

En cada camino y diagonal interna se intenta a tasa uno por signo subir un valle o bajar un pico en dos unidades de altura girada. Si lo impide el otro camino se mueven los dos a tasa $1/2$, cuando el movimiento conjunto respeta paredes y extremos. Si un valle inferior está a distancia dos del superior, éste también es valle cuando tiene ambos vecinos, pues los vecinos deben mantener separación dos. Vale el enunciado análogo para el pico superior. El movimiento doble inverso se inicia en el otro camino y tiene la misma tasa. La medida uniforme es reversible.

Se acoplan dos configuraciones ordenadas con los mismos intentos y la misma moneda para el caso doble. Para subir importa sólo la igualdad de la altura en la diagonal modificada. Si el intento en la configuración menor es un valle, en igualdad de altura también lo es en la mayor. Un movimiento simple permitido abajo sigue permitido arriba, por orden del otro camino. En el caso doble, arriba puede quedar libre el movimiento de la curva iniciadora. Si la curva llevada tenía también igualdad, las dos alturas en la mayor coinciden con las de la menor y se mueve la misma pareja, pues el valle necesario existe y las paredes son fijas. Esto último se aplica asimismo si sólo se suponía igualdad en la curva llevada, ya que fuerza la de la iniciadora por separación. Las bajadas se comprueban al revés. Se conserva el orden.

En cada diagonal la deriva de la **suma** de las alturas es la suma de los laplacianos discretos de los caminos que allí tienen sitio interior, salvo intentos suprimidos por fronteras fijas. En efecto una torre permitida tiene impacto cuatro a tasa $1/2$ en lugar de dos a tasa uno. Para dos configuraciones acopladas, la corrección por supresión sólo disminuye la deriva de la diferencia mayor menos menor. Un intento ascendente suprimido en la menor por pared propia también lo está en la mayor, pues la altura ya es máxima allí y los vecinos conservan el valle. Si se suprimió por pared o extremo del camino llevado, las dos alturas en la diagonal son forzosamente iguales entre configuraciones y el intento también está suprimido en la mayor. Se razona simétricamente al bajar. Prolongando las diferencias por cero a las diagonales ajenas y a los extremos, omitir laplacianos en extremos fijos sólo disminuye la cota superior, pues allí son no negativos.

Por tanto el valor esperado de la diferencia total ponderada con el primer seno de Dirichlet en el intervalo de todas las diagonales, con ceros justo afuera, decrece al menos a tasa $c/(3+n+X+Y')^2$ por suma por partes. Para esta fibra finita domina, salvo una constante dependiente de la fibra, la probabilidad de no coalescencia de los extremos. Se obtiene irreducibilidad y la misma cota inferior de brecha espectral aplicando el decaimiento a cada autofunción no constante cuando el tiempo tiende a infinito. Una torre doble se descompone en dos giros simples, primero el del camino libre. La arista simple fija la diagonal y la curva, quedando un número universal de elecciones de dirección y posición en la torre. Por Cauchy–Schwarz la forma de torres se domina por una constante por la de las aristas simples. Esto demuestra (7).

**Proyección a las aristas reales.** Se usa (7) con $F=f(T_h y,h)$. Para $X=0$ el test es constante, pues el nivel del primer incremento positivo después de $h$ está fijado fuera o no existe. Con $X>0$, $T_h$ eleva primeras partes desde $h$ hasta justo antes del primer incremento positivo en $h+j_0$, $1\le j_0\le n$. Conserva el entrelazamiento y el nivel máximo, por tanto también la masa del patrón, y es inyectiva fijado $j_0$. Cambiar el futuro deja el test fijo. Para la subida de un $U_i$ en uno se tenía $U_i<U_{i+1}$. Tras $T_h$, la altura en $h+i$ es $A_h+\max(1,U_i)$. Si $U_i=0$ ambas imágenes coinciden. Si $U_i>0$, el reloj $h+i$ sobre la imagen inferior $x=T_h y$ da exactamente la superior y se detiene en la fila siguiente. Con el mismo futuro, la etiqueta superior sigue en $h$ por el pivote, y deshacer el reloj conserva $h$. La masa de patrones que usan esa arista es a lo sumo $n$ veces su conductancia real $\Pr(y=x)\Pr(\text{etiqueta tras }T_{h+i}x\text{ igual a }h\mid x)$ por la multiplicidad de la inversión. El extremo marcado y el canal fijan $h,i$. Así, al integrar en las fibras, la suma normalizada de cuadrados de diferencias del test es $\le C n\mathcal E_z(f)$. Aplicando Cauchy–Schwarz a la suma de covarianzas condicionales, con el diámetro de (7) en el factor del peso, y optimizando en $f$, se obtiene (6).
### 4. Volumen de tubos malos

Se toman $n=2^i n_0$ hasta el último $n_*\le M^{1/3}$. $G_n$ es el evento exterior
$$
 \begin{split}
 |X-nD|+|Y'-nD|&\le K_1 D a_n,\qquad a_n=\sqrt{n\Lambda}+\Lambda,\\
 \alpha_j&\le j X/n-K_2 D a_n,\qquad
 \beta_j\ge j Y'/n+K_2 D a_n\qquad(1\le j<n),
 \end{split}                                                       \tag{8}
$$
donde $K_1,K_2$ son constantes, tomadas en ese orden. Probaremos
$$
 p^2\int_0^V\nu_z(G_n^c)dz\le K q n^{9/2}M^{-5/3},\qquad
 \int_0^V\nu_z(G_{2n}\cap G_n^c)dz=O_A(\ell^{-A}).                 \tag{9}
$$

**Pendientes.** El pivote implica $A_h+C_h\ge L-1$. Empalmando en $h$ y usando (Dur) en $h-1,h$ filas, basta el corredor determinista $|z-h\lambda|\le K\lambda M^{2/3}$. En él, salvo excepción de potencia arbitraria en la ley ordinaria, se tiene
$$
 |U_j-jD|+|V_j-jD|\le C_A D a_n,\quad -1\le j\le 2n+3 .              \tag{10}
$$
Basta un corte fijo antes de integrar. Para dar los detalles del rango, la comparación de [2, §2] en un prefijo de $i\asymp M$ filas de tiempo $z$ usa una fila fuente de tasa $1+\delta$ y huecos iniciales independientes geométricos de media $1/\delta$. A tiempo $z$ los huecos siguen siendo producto de esa ley por el balance directo de [M, Lema 5.2]. Con
$\delta_\pm=(1\pm e)\sqrt{i/z}$, $e=C\sqrt\Lambda\,i^{-1/4}$, el terminal estacionario tiene media
$$
 (1+\delta_\pm)z+i/\delta_\pm
 =z+2\sqrt{zi}+ e^2\sqrt{zi}/(1\pm e)
$$
y desvío $\le C_A\sqrt z\Lambda$ por las dos colas de Poisson y de suma geométrica, sin suponer independencia de la fuente al final. Para el signo más, las rutas que salen de alturas iniciales en una fila $j$ tienen peso a lo sumo $z+2\sqrt{zi}+C_A'\sqrt z\Lambda$, por [M, Lema 5.4] y
$j/\delta_++2\sqrt{z(i-j+1)}\le2\sqrt{zi}+\sqrt{z/i}$. Para el signo menos, las rutas por la fuente hasta $u$ tienen la misma cota por la versión de sufijos y $\delta_-u+2\sqrt{(z-u)i}\le2\sqrt{zi}$. La prueba de 5.4 por Chernoff y malla permite cualquier potencia al cambiar la constante. Al elegir $C$ grande, las salidas óptimas quedan forzadas a la fuente para más y al eje de alturas para menos. Usando más con $i=h+j$ y menos con $i=h$, los cruces con los libres a $h$ y $h+j$ respectivamente y el intercambio de colas encierran $U_j$ entre sendas sumas de $j$ huecos. Estas tienen error $\le C_A D(\sqrt{j\Lambda}+\Lambda)$ sobre $j/\delta_\pm$. Cambiar la media de cada hueco a $D$ agrega en unidades $D$ a lo sumo
$$
 C_A(n\sqrt\Lambda M^{-1/4}+n^2/M+nK M^{-1/3})=O_A(a_n).
$$
Se refleja para el futuro. En $j=-1$ se toman $U_{-1}=A_{h-1}-A_h$ y $V_{-1}=C_h-C_{h-1}$ y se aplica la comparación en los niveles $h-1,h$. Esto cubre en particular el techo $A_{h-1}+C_h$ de la barrera $\beta_1$. Aquí se usa $n\le M^{1/3}$ y $h$ interior, sin exigir $n<D$. Por (10) se elige $K_1$. La diferencia de cuerdas en índices comunes de $n,2n$ es a lo sumo $C_A D a_n$. Como $a_{2n}-a_n=(\sqrt2-1)\sqrt{n\Lambda}$, elegir $K_2$ grande implica la segunda parte de (9).

**Techo y brecha.** Un fallo restante de (8) implica por (5), (10) una brecha de las dos primeras longitudes $\le H=K D\sqrt n$ en uno de $O(n)$ niveles contiguos. Para una brecha en el pasado hasta $i$, sea $Z_i(v)=A_i(v)+C_{i+1}(v)$. Para una en el futuro desde $i$ se usa $A_{i-1}(v)+C_i(v)$. En ambos casos las dos caras usan filas disjuntas y las pendientes de (10) se cancelan, de modo que
$$
 Z_i(v)\le L\le Z_i(z)+H
$$
para todo $v$, aumentando $K$. Se mantiene sólo este techo y la brecha. El centro $z$ está en el corredor de $i$ pues $n\ll M^{2/3}$. La brecha cuesta $K(H/s_M)^3$, $s_M=DM^{1/3}$, por [M, Prop. 5.8] con la unidad de escalera. En las dos semiventanas de longitud $c_\alpha s_M^2$ desde $z$, se fijan las puntas y pisos de las dos primeras líneas de la cara de la brecha y de la primera de la opuesta. Sus incrementos de punta en la orientación creciente se separan de $(1+1/D)c_\alpha s_M^2$ en a lo sumo $K s_M$ fuera de una excepción por [R, (MF1)] y Taylor. Se quitan los pisos por FKG para el techo decreciente en las alturas físicas, manteniendo el orden de las dos primeras. Reflejando la opuesta, las tres líneas deben ordenarse con diámetro $\le 2H+O(1)$ en el centro y $\le K s_M$ lejos. El cociente de [R, (2)] en cada mitad cuesta $K(H/s_M)^2$, tal como en [04, §2, (P)]. Las mitades son independientes dados los datos revelados y las condiciones de puntas son exteriores. Esto da $K(H/s_M)^7$ por nivel. El volumen de corredores es $\le K\lambda M^{5/3}$, lo que prueba la primera parte de (9).

**Inicio sin pivote en las fibras malas.** Afirmamos
$$
 \int_0^V\int_{G_{n_0}^c}|W|\,d\nu_z dz\le Kq M^{-1/3}.             \tag{11}
$$
Por (4) y (9), los términos con $p^2,pW_1$ cuestan $\le Kq\ell M^{-5/3}$, suficiente. Para $W_2$ trabajamos dentro del corredor a corte y fila fijos. Quitamos el pivote. Por (10) y la repulsión cúbica sin techo en $O(n_0)$ niveles, la probabilidad ordinaria de $G_{n_0}^c$ es $\le K/M$. En particular esta estimación vale sin exigir $X\le Y'+1$, condición que **no** forma parte de (8). Se descartan antes las pendientes atípicas de los extremos, a costo de potencia arbitraria.

Condicionados los exteriores ordinarios, las dos curvas son independientes, con sólo su piso o techo propio. El piso del pasado sólo reduce la probabilidad de $U_2=0$ por FKG y la cuenta sin piso la acota por $Kp$, pues $X\asymp n_0 D$. En el futuro, $g=C_h-\lambda_2^{-,M-h+1}$ es exterior y todos los techos son al menos $g$. Agregar la condición $V_{n_0-1}\le g$ aumenta la probabilidad de $V_2=0$ por FKG y deja una tupla ordenada uniforme de $n_0-1$ posiciones entre $0$ y $a=\min(g,Y')$. Estas aplicaciones de FKG valen para las leyes uniformes sobre retículos de secuencias no decrecientes con barreras fijas, cerrados por mínimo y máximo. La cuenta de los dos ceros es
$$
 \frac{(n_0-1)(n_0-2)}{(a+n_0-1)(a+n_0-2)}.
$$
Si $g\ge D$ cuesta $\le Kp$, que se multiplica por $Kp$ y la probabilidad exterior $\le K/M$. Para $g<D$ se usa $K/(1+g)^2$ y se olvida el fallo del tubo. Por [M, Prop. 5.8], $\Pr(1+g\le d)\le C d^3/(MD^3)$, de modo que la suma diádica sobre $d\le 2D$ da $\mathbb E[{\bf1}_{g<D}/(1+g)^2]\le C/(MD^2)$. Junto al pasado se paga otra vez $\le Kp^2/M$. Al multiplicar por el volumen $K\lambda M^{5/3}$ se obtiene (11).
### 5. Cancelación y suma

Se pone $S_n=\mathbb E_n W$, notación local a esta sección. En $G_n$ afirmamos
$$
 \mathbb E_n W_j\le Cp^j\quad (j=1,2,3),\qquad |S_n|\le Kp^2/n.       \tag{12}
$$
Primero se quitan las dos paredes individuales de (5), manteniendo el orden. El número de pares antes de imponer el orden es $\binom{X+n-1}{n-1}\binom{Y'+n-1}{n-1}$. Después se resta
$\binom{X+n-2}{n}\binom{Y'+n}{n-2}$ por intercambio de colas al primer encuentro en la representación de §3. El cociente del segundo conteo total (ya restado) por el primero es
$$
 H_n=1-(1-1/n)f_n,\quad
 f_n=\frac{X(X-1)}{(Y'+1)(Y'+2)}
          \left(1+\frac{Y'+1-X}{X+n-1}\right).
$$
Para $X\ge2$ y $e=Y'+1-X\ge0$ vale $f_n\le (X-1)/(X+e+1)$, por lo que $H_n\ge1/n$. Además $n|H'_n|\le C H_n$, tratando $n$ como real con totales fijos. En efecto $f_n/n\le H_n$ y la contribución restante está acotada por $nX(X-1)e/[(X+e)(X+e+1)(X+n-1)^2]\le C(1-f_n)$. En $G_n$ se tiene $X,Y'\asymp nD$. Al exigir los $j$ ceros iniciales se reemplaza $n$ por $n-j$ en los conteos. Para $j=1,2,3$ se obtiene
$$
 \Pr(W_j=1\mid\text{orden, sin paredes})=
 v^j(1+O(1/n)),\quad
 v=\frac{n^2}{(n+X)(n+Y')},\qquad
 |v-p|\le Cp\sqrt{\Lambda/n}.
$$
Las paredes modifican esa ley en variación total en una potencia arbitrariamente pequeña. Para una curva sin restricciones con total $X$, el valor en $j$ se representa por $\operatorname{Bin}(X,Q_j)$ con $Q_j$ la estadística de orden $j$ de $n-1$ uniformes independientes, por las separaciones uniformes de Dirichlet. La desigualdad binomial para las estadísticas de orden y la de Hoeffding condicional, seguidas de la unión en $j$, controlan las desviaciones mayores que $K_2 D a_n$ con cualquier potencia, eligiendo $K_2$ suficientemente grande. Se procede igual con $Y'$ y se divide a lo sumo por $H_n$. Así, por $g_p(1)=-2p(1-p)$, $g_p(2)=1+O(p)$ y (4),
$$
 S_n=p^2-2pv+v^2+O(K(p^2/n+p^3)).
$$
Los términos de índice $\ge3$ se acotan por $K W_3$. Como $n\le M^{1/3}\le\ell$, esto prueba (12).

En $G_{n_0}$ se reemplaza $W$ por $X_0$, su proyección sobre el exterior y toda la primera curva pasada. La acción en (4) queda intacta. Se tiene $\mathbb E_{n_0}X_0^2\le K p^3$. Para $pW_1$ esto sigue de Jensen y (12). La proyección de $W_2$ es de media $\le Cp^2$ y está acotada por $Kp$, pues dado el pasado se puede quitar por FKG la restricción creciente $V_j\ge U_j-1$ para acotar por arriba los dos ceros. El techo solo cambia la cuenta libre en un error de potencia arbitraria por (8). Por (6), el costo integrado en norma dual cuadrática de $G_{n_0}(X_0-S_{n_0})$ es $\le K V\lambda n_0^3 p^3\le K q$, usando $G$ también para su indicador. El resto inicial se pagó en (11).

Como los exteriores decrecen bajo $\nu_z$, para cada paso
$$
 G_n S_n-G_{2n}S_{2n}
   =G_{2n}(S_n-S_{2n})+G_n(1-G_{2n})S_n-(1-G_n)G_{2n}S_n .
$$
El primero está centrado en cada fibra de $2n$. Por (6), (9) y (12), cuesta en norma dual cuadrática integrada
$$
 K V\lambda n^3 p^4/n^2+O_A(\ell^{-A})\le K q n/\ell .
$$
En efecto en la excepción de herencia se usa la cota bruta $K$ y los extremos de $G_{2n}$. El segundo cuesta en primera media $\le K q n^{7/2} M^{-5/3}\le K q M^{-1/2}$ por (9) y (12). El último es despreciable por (9). El término terminal $G_{n_*}S_{n_*}$ cuesta $\le K V p^2/n_*\le K q M^{-1/3}$ por la masa integrada de los pivotes. Sumando las normas por (2), junto con (1), (3), (4) y (11), se obtiene
$$
 \mathbb E|N_J-p|J||\le K(1+\sqrt q+q M^{-1/3}).
$$
La última contribución dividida por $\sqrt q$ es $M^{1/6}\lambda^{-1/2}=o(1)$, lo que prueba (N).

### 6. Consecuencia para la inducción

Uniendo (N), [04, (CI)] y [03, (13)], se tiene en estas cajas deterministas
$$
 \mathbb E\left|\sum_{r\in J}c_r-|J|v(\lambda)\right|
 \le C_\epsilon\ell^\epsilon\sqrt q+O(M/\lambda^2).
$$
El segundo error dividido por $\sqrt q$ es $O(M^{1/2}\lambda^{-3/2})=o(1)$. Es exactamente [02, (I)], pues el cociente $\lambda/\ell$ está en un compacto. No se ha tomado ningún supremo aleatorio en esta cuenta. El coeficiente de segundo orden se necesita para $Y>2$. Las restricciones a $Y<8/3$ en este cierre proceden de [04] y [02]. Los cálculos del conteo admiten por sí solos $Y<3$.

---

<a id="capitulo-02"></a>

## [02] Amplificación por bloques y ahorro colectivo

**13 de diciembre de 2026.** Esta nota prueba una implicación a partir de insumos locales explícitos. Separa las visitas simultáneas del cálculo de Palm. El orden lógico no utiliza (Hip), (Caja), (Sub), (Glob+) ni sus extensiones de [E15]. En particular no supone una estimación a extremos móviles para el defecto de visitar toda una caja.

### 1. Teorema de comparación e insumos

Relojes de Poisson independientes de tasa uno en una ventana de altura y duración a lo sumo $\ell^P$, con $P$ fijo. Las estimaciones simultáneas incluyen franjas consecutivas y ambos extremos temporales, con la convención $(x,y]$ y límites laterales. Se puede ampliar la ventana en un factor fijo. En una caja de $H$ filas, duración $H\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$, ponemos
$$
 q_H=H/\ell,\quad s_H=\sqrt\ell H^{1/3},\quad w_H=s_H^2,
 \qquad v(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}.
$$
Las tres escalas se miden con $\ell$ para todas las subcajas. El centro se calcula en la pendiente verdadera. Basta $|v|\le C/\ell$, $v\ge0$ y $|v'|\le C/\ell^2$ en los rangos usados. $K$ permite factores polilogarítmicos con exponentes fijos. Escribimos «simultáneamente» si la probabilidad de excepción es $O_A(\ell^{-A})$ para cada $A>0$, ajustando constantes. Las medias se refieren a cajas o celdas deterministas y son uniformes en los parámetros indicados.

$L$ es el libre. En cada caja $c_r$ es la pérdida individual por visitar la fila $r$, cero en fila vacía, $S_I=\sum_{r\in I}c_r$ y $D_I$ es la pérdida de imponer todas las visitas a $I$, infinita si es inviable. Un superíndice de caja indica que se calculan los objetos en ella. $I$ es un intervalo de filas, incluso vacío. Para un tramo de una cadena escribimos $\operatorname{def}$ para la pérdida contra el libre entre sus propios cortes. La suma de las pérdidas de restricciones a franjas disjuntas es a lo sumo la pérdida global por sustitución simultánea.

Fijemos $0<\xi\le 5/6$ y $1<Y<1+2\xi$. Utilizamos los siguientes insumos.

1. [34, (Dur), (Sep), (SP), (AC1)], con (AC1) sólo para costo uno o costo canónico en una cara, y las cotas libres de la prueba de (Dur). Usamos [34, (TRm)] para puntajes locales canónicos y el empalme de [4, §4.1] con [T, (B)] para un intervalo interior de visitas.
2. **Costo a extremos fijos.** Para cada $\zeta>0$, $\epsilon>0$, $\ell^{1+\zeta}\le H\le\ell^Y$, intervalo $J$ con márgenes de proporción fija y $|J|\ge H/2$,
$$
 \mathbb E|S_J-|J|v(\lambda)|\le C_{\epsilon,\zeta}\ell^\epsilon\sqrt{q_H}.        \tag{I}
$$
Sólo se pide la primera media. Su verificación se separa de la inducción. También se usa $\Pr\{\pi\text{ omite }r\}\le K/\ell$ en el interior, como en [01, §5], para la canónica inferior de último cruce.
3. **Arcos cortos.** Con la descomposición (Arc) de [E15, §8], para los mismos $H,J$,
$$
 \mathbb E\sum_{e:\,j-i\le2\ell}(S_e-d_e)_+
 \le C_{\epsilon,\zeta} q_H\ell^{-\xi+\epsilon}.                  \tag{A}
$$
Se toma cero en caso inviable. [01, (5)] da el insumo con $\xi=5/6$. La versión con $\xi=3/4$ procede de [E15, (ChP)] a alturas $\ge\ell^{9/5}$. Para alturas menores basta la misma prueba cuando los márgenes superan $20\ell$, lo que sucede aquí.

**Teorema.** Bajo estos insumos, para todo $\epsilon>0$, simultáneamente para $\ell\le H\le\ell^Y$, todas las cajas de pendiente comparable y todos los intervalos $I$,
$$
 \boxed{\quad S_I-|I|v(\lambda)\le \ell^\epsilon\sqrt{q_H},
 \qquad |I|v(\lambda)-D_I\le \ell^\epsilon\sqrt{q_H}.\quad}          \tag{U}
$$
Para una caja determinista de altura entre $\ell^{1+\zeta}$ y $\ell^Y$ y $J$ interior como arriba, el ahorro de arcos de longitud mayor que $2\ell$ satisface
$$
 \mathbb E\sum_{e:\,j-i>2\ell}(S_e-d_e)_+
       \le C_{\epsilon,\zeta} q_H\ell^{-5/6+\epsilon}.             \tag{L}
$$
La inducción prueba primero una forma de (L) con holgura según $Y$. El parámetro $\epsilon$ podrá hacerse arbitrariamente pequeño.
### 2. Medias en celdas interiores

Sea $v_0=2^{-8}$ y $J$ el centro de un bloque de $M$ filas obtenido dejando $\lfloor v_0 M\rfloor$ filas de cada lado. Consideramos un par determinista de celdas de longitud $\le w_M$ con diferencia de centros $M\lambda+O_{\log}(w_M)$. En este apartado supongamos disponibles (I) y
$$
 \mathbb E (S_J-D_J)_+ \le C_\alpha\ell^\alpha\sqrt{q_M}                 \tag{H}
$$
en cajas deterministas, también en los recortes con altura $M'\in[M/2,M]$ y márgenes de al menos $v_0M/4$. Bastan $\ell^{1+\zeta}$ filas después del recorte. Entonces
$$
\begin{split}
 \mathbb E\sup_{a,b}(S_J(a,b)-|J|v(\lambda))_+ &\le C_\alpha'\ell^\alpha\sqrt{q_M},\\
 \mathbb E\sup_{a,b}(|J|v(\lambda)-D_J(a,b))_+ &\le C_\alpha'\ell^\alpha\sqrt{q_M}.       \tag{C}
\end{split}
$$
Al aplicar este paso se toman los exponentes de entrada estrictamente menores que el de salida para absorber logaritmos. Los supremos son en las dos celdas. En todos los recortes $\lambda'/\lambda=1+O_{\log}(M^{-1/3})$, luego el cambio de centro cuesta $K q_M M^{-1/3}\le K\sqrt{q_M}$ por $Y<3$.

**Primer signo.** En la canónica de la caja usamos para $r\in J$ el mínimo costo del injerto entre dos marcas canónicas que encierren a $r$ a distancia de a lo sumo $d=\lfloor\ell/100\rfloor$ filas a cada lado, manteniendo ambas. Se trunca a un polilogaritmo $K_*$, se usa ese truncamiento si no hay candidatos y se usa cero si la fila es visitada. Se elige $K_*$ para dominar simultáneamente los costos globales fuera de una excepción de potencia arbitraria por la prueba de [01, §5]. El puntaje así definido $\widehat c_r$ domina $c_r$ en ese evento y se lee en la canónica y los relojes de $J$ ampliado en $d$ filas. En cada recorte determinista,
$$
 \sum_{r\in J}\mathbb E|\widehat c_r-c_r|\le K q_M/s_{\lfloor\ell\rfloor}.
$$
En efecto, un óptimo que visita $r$ con pérdida $c_r$ da un arco aislado con esa misma pérdida. Si no se puede usar en el mínimo local, hay una banda de longitud comparable con $\ell$ sin marcas comunes a distancia comparable con $\ell$ de $r$, a uno de sus lados. (Dur) y (Sep) en un bloque determinista allí dan un corte separado y (AC1) con portadora canónica y peso la omisión de $r$ da costo $\le K\Pr(O_r)/s_{\lfloor\ell\rfloor}$ como en [E15, (Ret1)]. El error es $\le K\sqrt{q_M}$ porque $Y<8/3$. Se aplica (TRm) al exceso positivo de $\sum\widehat c_r$ con centro fijo, usando (I). Los sucesos excepcionales para el supremo de $S_J$ se pagan por momentos de las marcas.

**Segundo signo.** En cada caja determinista se usa
$$
 (|J|v(\lambda)-D_J)_+\le(|J|v(\lambda)-S_J)_+ +(S_J-D_J)_+.
$$
El paso al supremo usa la recursión de [4, §4.1] directamente en primera media. Damos los detalles para fijar la independencia. Sea $d_0=\lceil\Lambda\rceil$, $h=\lfloor v_0M/(8d_0)\rfloor$, $\Lambda=\log(2+\ell^{2P+4})$, $\delta=\Lambda^{-B}$. Se permiten hasta $d_0$ recortes de $h$ filas en cualquiera de los extremos, dejando $J$ intacto. Se conservan el centro original $|J|v(\lambda)$ y las celdas de tamaño a lo sumo $w_M$. A cada paso se subdividen las celdas en piezas de longitud $\le\delta w_h$. Se consideran los óptimos libres canónicos desde los vértices de la rejilla. Sus salidas del borde de $h$ filas están en ventanas deterministas de radio $K w_h$ por (Dur), con la pendiente de los centros de la caja actual. El opuesto puede variar en su celda entera, lo que agrega $O((h/M)w_M)=O(w_h)$. El desvío de duración previo se multiplica por $1-h/M'$ y se añade $O(w_M+K w_h)$, conservando una potencia fija del logaritmo.

Para una cadena testigo se optimizan libremente los dos tramos de borde. Si en cada uno encuentra a un flanco de la pareja de piezas, hay una geodésica de vértices que la encuentra en ambos. En el caso mixto se usa la esquina con el extremo inicial del primer flanco y el extremo final del segundo. El orden de las geodésicas y la planaridad fuerzan los dos encuentros, como en [T, (RG1)]. Se toman encuentros en vértices de la rejilla dirigida. El tramo intermedio conserva todas las visitas, y su déficit es a lo sumo el de la testigo por sustitución. Así el exceso del testigo se mayora por el del vértice. Si falta un encuentro en un borde, hay tres óptimos disjuntos en marcas en ese borde. El central termina entre los flancos. Olvidando el extremo opuesto se pide sólo su existencia entre la pieza y la ventana determinista de salida. [T, (B)] cuesta $\le K\delta^{1+\theta_0}$ con $0<\theta_0<1/2$, pues el déficit es cero y $\delta^{3/2}h$ crece como potencia. Se corta ese borde. La restricción aún visita $J$ y tiene déficit no mayor, luego el exceso inicial queda dominado por el residual. Se cubre la salida con $K$ celdas y se mantiene íntegra la celda opuesta. Este supremo residual sólo usa las filas restantes y es independiente del suceso ampliado de tres brazos. La localización se retiró antes de promediar.

Sumando los excesos no negativos sobre vértices y sobre las piezas de un solo borde en el fallo, el supremo de medias $F_j$ tras $j$ recortes satisface
$$
 F_j\le K_B\sup_{\rm det}\mathbb E(|J|v(\lambda)-D_J)_+
         + K\delta^{\theta_0}F_{j+1}+O_A(\ell^{-A}).
$$
El segundo $K$ es independiente de $B$ porque sólo se suman $O(\Lambda^{2/3}\delta^{-1})$ piezas por borde, y las cubiertas de salida son independientes de la subdivisión. Se elige $B$ grande y se itera con $F_{d_0}\le Cq_M$. No hay necesidad de un segundo momento del conteo.
### 3. Conservar cortes y localizar dos veces

Usamos la forma de [E15, (Dur+)]
$$
 |V_l-l\lambda|\le K w_l(1+b/s_l)                                      \tag{D}
$$
para la duración de una subfranja de $l$ filas de una cadena de déficit $\le b$ en la caja de pendiente $\lambda$. Se exige $l\ge\ell^c$, $l^{-1/3}(1+b/s_l)\le\ell^{-c}$ con algún $c>0$. La prueba de [34, (Dur)] para alturas comparables usa la tangente al libre, una cota inferior $-K s_H-b$ para la cadena y la penalización superior $-c' s_l |V_l-l\lambda|/w_l$ en el subtramo. En tamaños no comparables se encajan tramos de alturas que se duplican. Cada déficit es $\le b$ por sustitución y se suman las dos progresiones de errores relativos $K r^{-1/3}$ y $K b/(\sqrt\ell\,r^{2/3})$. La hipótesis mantiene la pendiente en un compacto ampliado. Esta prueba permite simultaneidad sobre las pendientes de la ventana polinómica, redondeando la pendiente como en [34]. Para (SP) con pendiente variable se puede asimismo cubrir el compacto por una malla relativa de paso $\ell^{-P-2}$ y usar las cotas de duración con holgura en la constante. Las uniones son polinómicas.

Fijamos una potencia $\varepsilon_0>0$ pequeña y un paso $d>0$ con
$$
 \varepsilon_0<\min(1/100,(5/6-(Y-1)/2)/10),
 \quad 0<d<\min(\varepsilon_0/100,(3-Y)/100,(Y-1)/100).
                                                               \tag{P}
$$
Partamos una caja de altura $\ell\le H\le\ell^Y$ en piezas de altura al menos $L\gtrsim H\ell^{-5d}$, con $L\ge\ell$ de momento. Sea $\gamma$ una cadena que visita $I$ y tiene déficit
$$
 b\le |I|v(\lambda)+C \ell^{\varepsilon_0}\sqrt{q_H}.
$$
Se tiene $b\le C'\ell^{\varepsilon_0} q_H$ pues $q_H\ge1$. (D) da para la pendiente $\mu$ de cada pieza
$$
 |\mu/\lambda-1|\le K\big(L^{-1/3}+\ell^{\varepsilon_0} q_H/(\sqrt\ell L^{2/3})\big)=o(1).
$$
En efecto, el segundo sumando es a lo sumo $C H^{1/3}\ell^{-3/2+\varepsilon_0+10d/3}$. Supongamos disponible la cota inferior de (U) con $\varepsilon_0$ en las piezas. Reemplazarlas simultáneamente por óptimos libres con sus cortes da una cadena de déficit a lo sumo
$$
 b-|I|v(\lambda)+K q_H\big(L^{-1/3}+\ell^{\varepsilon_0} q_H/(\sqrt\ell L^{2/3})\big)
            + C'\ell^{\varepsilon_0}\sqrt{q_H}\sqrt{H/L}.             \tag{D1}
$$
Se usó la derivada de $v$ para las filas visitadas de $I$ y Cauchy–Schwarz en la suma de las raíces. Los términos de error son $o(s_L)$ con margen. Después de dividir por $s_L$, los tres cocientes, salvo factores constantes o logarítmicos, están acotados por
$$
 H^{1/3}\ell^{-3/2+10d/3},\qquad
 H\ell^{-3+\varepsilon_0+5d},\qquad H^{1/6}\ell^{-1+\varepsilon_0+25d/6}.
$$
Los exponentes son estrictamente negativos por (P) y $Y<8/3$. Ahora (Dur) da **en los cortes originales** duración $l\lambda+O_{\log}(w_l)$ para toda unión consecutiva de piezas de altura $l$. Cada frontera está a distancia $K w_H$ de la recta de la caja, usando el mayor de los lados complementarios. Al volver a estimar las ganancias de los mismos reemplazos queda el error mejorado
$$
 K q_H L^{-1/3}+C'\ell^{\varepsilon_0}\sqrt{q_H}\sqrt{H/L}.          \tag{D2}
$$
Las visitas se siguen evaluando en la cadena original. Si $L\asymp H$ pero $L<\ell$ y $H\asymp\ell$, sólo se necesita la cota trivial $D_I\ge0$ en esas piezas. Su centro total es $O(1)$, absorbible en (D1) y (D2).

### 4. De (C) y (U) a menor altura a (U) en la altura siguiente

Se probará (U) con umbral exacto $\ell^{\varepsilon_0}\sqrt{q_H}$, simultáneo. En la base $\ell\le H\le\ell^{1+20d}$, $D_I\ge0$ y $H v(\lambda)\le Cq_H$ bastan para un signo. Para el otro, (SP) y la cota simultánea de $c_r$ de [01, §5] dan $S_I\le K\ell^{\varepsilon_0/4}(1+q_H)$, suficiente por (P).

Supongamos probados (U) y (C) hasta la altura $\ell^p$, $p\ge1+20d$, usando (C) para tamaños $\ge\ell^{1+10d}$ con pérdida a lo sumo $\ell^{\varepsilon_0/4}$ y constante fija. Tratamos $\ell^p<H\le\min(\ell^{p+d/2},\ell^Y)$. Dividimos la caja en $N=\lceil\ell^d\rceil$ bloques equilibrados de altura $\asymp H\ell^{-d}$. En cada bloque repetimos la partición en centro y dos bordes de §2, descendiendo sólo por los bordes durante
$$
 J_*=\lceil 4d\log\ell/\log(1/v_0)\rceil
$$
generaciones. En la generación $j$, incluidas las hojas $j=J_*$, hay $N2^j$ nodos de alturas
$$
 M\asymp H\ell^{-d}v_0^j,\quad M\gtrsim H\ell^{-5d},
 \qquad 2^{J_*}=O(\ell^{d/2}).
$$
Los redondeos de las alturas sólo añaden un error geométricamente acotado. Todos los nodos están en el rango anterior para $\ell$ grande, incluso en la primera banda de inducción. Se toma la partición **fina** que incluye todos los centros y las hojas.

En el signo de $D_I$, sólo requiere prueba una cadena con déficit $<|I|v(\lambda)$ que visite $I$. Usamos §3 en la partición fina, pues (U) anterior vale para sus piezas entre los cortes de la testigo, con el intervalo $I$ intersecado con cada una. Se obtienen localizaciones precisas de los nodos. En el signo de $S_I$ se usan los cortes de $\pi$, ya localizados por (Dur).
A lo sumo dos bloques iniciales cortan parcialmente $I$. Para ellos usamos directamente (U) anterior en el intervalo parcial entre sus cortes. Consideremos los bloques iniciales contenidos en $I$. En cada nodo interno $U$ de uno de éstos, con centro $J_U$ y bordes $U_1,U_2$, vale
$$
 \operatorname{def}(\gamma|_U)\ge D^U_{J_U}
            +\operatorname{def}(\gamma|_{U_1})+\operatorname{def}(\gamma|_{U_2}).
$$
En efecto se liberan los bordes sin tocar las visitas al centro. En el signo de $S_I$, para $r\in J_U$, $c_r$ global se mayora por $c_r^U$ calculado entre los cortes de $\pi$ por optimalidad de la restricción y sustitución. Simultáneamente todas las filas de todas las cajas que se usan contienen marcas por la cota de huecos, pues las duraciones son de orden al menos $\ell$ y la ventana es polinómica. En las hojas de ambos signos se usa (U) anterior. Así se paga el exceso de cada nodo interno sólo para su **centro** y los errores de las hojas y parciales. La masa de estos últimos en unidades de $\ell^{\varepsilon_0}\sqrt{q_H}$ es a lo sumo
$$
 C\ell^{-d/2}+C\ell^{d+d/2-5d/2}=o(1).
$$

**Control de los nodos internos.** Fijemos los dos tiempos raíz en una malla unitaria con error a lo sumo uno y denotemos su pendiente por $\lambda_0$. Las posiciones de cada nodo se localizan a $K w_H$ y las duraciones a $K w_M$. Para un nodo de altura $M$ bastan por tanto
$$
 K(H/M)^{2/3}\le K\ell^{10d/3}                                   \tag{N}
$$
pares de celdas deterministas de ancho $\le w_M$, pues elegida la entrada sólo hay $K$ opciones de salida. Usamos en los nodos el centro $|J_U|v(\lambda_0)$. El costo agregado de cambiar pendientes en parciales, hojas y centros es a lo sumo $K q_H (H\ell^{-5d})^{-1/3}=o(\sqrt{q_H})$ por (P). En efecto $H^{1/6}\ell^{-1/2+5d/3}\to0$. Las filas de estos términos se cuentan sin multiplicidad.

Para cada signo por separado, formamos la variable $X_U$ igual al máximo de los supremos positivos de (C) en los pares de (N), **truncado** en $3\ell^{\varepsilon_0}\sqrt{q_M}$. La truncación domina el valor requerido en los cortes reales en el evento simultáneo anterior. Esto se debe a (U) al nivel del nodo para su propio centro y $Kq_M M^{-1/3}=o(\sqrt{q_M})$. El truncamiento se hace en la variable que depende sólo de los relojes del nodo. No se la multiplica por un indicador de regularidad global. Para cada generación las variables son independientes por disjunción de filas y construcción determinista. Con (C) anterior,
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le K\ell^{\varepsilon_0/4+10d/3+d/2}\sqrt{q_H}
                \sum_{j\ge0}(2\sqrt{v_0})^j
 =o(\ell^{\varepsilon_0}\sqrt{q_H}/\log\ell).
$$
En cada generación el tope común es $R=C\ell^{\varepsilon_0-d/2}\sqrt{q_H}$. La desigualdad $\mathbb E e^{X_U/R}\le1+(e-1)\mathbb E X_U/R$ y Markov dan para la suma de la generación al umbral $\ell^{\varepsilon_0}\sqrt{q_H}/(4J_*)$ probabilidad a lo sumo $\exp(-c\ell^{d/2}/J_*)$. Se suman niveles, signos, alturas, posiciones en filas y malla temporal raíz, un número polinómico de posibilidades. El costo sigue siendo de potencia arbitraria. Con los términos despreciables anteriores esto da (U) en la nueva banda. Todos los pasos se aplicaron a los cortes aleatorios mediante eventos simultáneos.

La inducción se hace para cualquier compacto de pendientes. En cada uso de la banda inferior se pide el resultado en un compacto más amplio. Sólo hay un número finito de bandas para $d$ fijo.
### 5. De (U) a (H) en la misma altura

Supongamos (U) con exponente $\varepsilon_0$ hasta cierta altura $\ell^p$, $1+20d\le p\le Y$. Consideremos una caja determinista de $M\le\ell^p$ filas y pendiente $\lambda$, con $M\ge\ell^{1+5d}$ para garantizar los márgenes de (A). Sean $J$ como en §1 y $\pi'$ un óptimo que visita $J$. Se descomponen $\pi$ y $\pi'$ entre marcas comunes consecutivas, incluyendo los extremos ficticios. Para el arco $e$ de filas extremas $i,j$ ponemos $I_e=J\cap(i,j)$, $S_e=S_{I_e}$ y $d_e$ la pérdida de su injerto aislado $\gamma_e$ en la canónica. Por optimalidad libre $d_e\ge0$, y suman $D_J$. Cada $c_r$ no nulo en $J$ está asignado una sola vez, pues no hay marca canónica en esa fila. Así
$$
 (S_J-D_J)_+\le\sum_e(S_e-d_e)_+ .
$$

**Ahorro y déficit tras conservar un corte.** Tomemos $S_e>d_e$ y $h\le j-i<2h$ con $h\ge2\ell$, admitiendo subdividir los intervalos extremos. Sea $P_e$ la franja de filas de $\max(i,1)$ a $\min(j,M)$ entre los cortes canónicos exteriores inmediatos a esas filas. Su altura $H$ es comparable con $h$, está entre $\ell$ y $M$ y la pendiente $\mu$ satisface $\mu/\lambda=1+O_{\log}(H^{-1/3})$ por (Dur). Los cortes exteriores se conservan para $\gamma_e$, pues el injerto mantiene las dos marcas extremas reales que existan. La pérdida en $P_e$ es exactamente $d_e$. Por sustitución en $\pi$,
$$
 d_e<S_e\le S^{P_e}_{I_e}\le |I_e| v(\mu)+\ell^{\varepsilon_0}\sqrt{q_H}.
$$
No se cobra ninguna fila ficticia. Sea $f$ cualquier corte entre las fracciones $1/4$ y $3/4$ del arco. Partimos $P_e$ en dos piezas en $f$. Aplicamos §3 con $L\asymp H$ y (U) en ambas piezas, al intervalo de visitas que corresponda en cada una. Por (D2), la ganancia de reoptimizar las dos piezas entre sus cortes es al menos
$$
 |I_e|v(\mu)-K q_H H^{-1/3}-C\ell^{\varepsilon_0}\sqrt{q_H}.
$$
El primer error es $o(\sqrt{q_H})$. La ganancia nunca supera $d_e$. Usando las dos desigualdades, para $B_h=C_1\ell^{\varepsilon_0}\sqrt{q_h}$ con $C_1$ fijo suficientemente grande se tiene
$$
 S_e-d_e\le B_h,\qquad
 \text{hay una cadena de déficit global }\le B_h
 \text{ con el cruce original de }\gamma_e\text{ en } f.             \tag{R}
$$
Esta cadena puede ser distinta para cada $f$. La disjunción de marcas que se usará para localizar cortes se exige a la cadena original, antes de las sustituciones.

**Cuántos cortes se pueden cobrar.** Tomemos $m=\lfloor\min(h/100,\ell^{7/4})\rfloor$. Dentro de la mitad central del arco hay $\gtrsim h/m$ bloques completos de una malla determinista de $m$ filas. La suma de sus déficits locales para $\gamma_e$ es $\le d_e\le C\ell^{\varepsilon_0}q_h$. Por tanto la fracción de los bloques con déficit $>s_m/(2\Lambda)$ es a lo sumo
$$
 K\ell^{\varepsilon_0}q_m/s_m
      \le K\ell^{\varepsilon_0-1/3}=o(1).
$$
En cada bloque restante los tramos de $\pi,\gamma_e$ son disjuntos en marcas. La duración de $\pi$ es comparable con $m\ell$. (Sep) produce un corte de la malla interna en que los tiempos distan al menos $w_m/\Lambda^3$. Podemos usar una misma familia de mallas por escala. Las fronteras entre bloques se cuentan a lo sumo dos veces. Hay $\gtrsim h/m$ cortes separados distintos del arco y en total $O_{\log}(M/m)$ candidatos. Cada uno está a distancia $\gtrsim h$ de los extremos de la caja y pertenece al interior de a lo sumo un arco de la descomposición.

En un corte fijo $f$ sea $T_f$ la existencia de dos cadenas de déficit $\le B_h$ que allí difieren en al menos $w_m/\Lambda^3$. La canónica y el testigo de (R) sirven. Tenemos $B_h/s_m$ pequeño con margen de potencia. Si $m\asymp h$, el cociente es $\lesssim \ell^{\varepsilon_0-1}h^{1/6}$. Si $m\asymp\ell^{7/4}$ se usa $B_h\lesssim\ell^{\varepsilon_0+(Y-1)/2}$ y $s_m\asymp\ell^{13/12}$. Por (AC1) con costo uno, $\Pr(T_f)\le K B_h/s_m$. En el evento regular se cumple punto a punto
$$
 \sum_{e\ {\rm en\ la\ escala}}(S_e-d_e)_+
   \le C B_h\,\frac m h\sum_{f\ {\rm candidato}}{\bf1}_{T_f}.
$$
Esta desigualdad evita tener que condicionar la ley de un bloque por su inclusión en la rival. Pasando a la media y pagando los complementos por momentos se obtiene por escala
$$
 K\frac M h\,\frac{B_h^2}{s_m}
 \le K q_M\ell^{2\varepsilon_0-5/6}.                            \tag{S}
$$
Se usó $m\gtrsim\ell$. La misma cuenta vale para todas las escalas de arcos mayores que $2\ell$, con suma logarítmica. La conclusión (L) se obtiene tomando $2\varepsilon_0<\epsilon$ y absorbiendo logaritmos.

**Cierre lógico.** Para cualquier $\ell^{1+5d}\le M\le\ell^p$ el lado derecho de (S) es $o(\sqrt{q_M})$ con margen por (P). El de (A) también lo es tomando el exponente auxiliar menor que $\xi-(Y-1)/2$. Resulta (H), incluso sin pérdida de potencia. Por §2, con (I) a exponente menor que $\varepsilon_0/4$, resulta (C) para alturas entre $\ell^{1+10d}$ y $\ell^p$, pues los recortes tienen más de $\ell^{1+5d}$ filas. Por tanto se puede empezar con (U) de la base de §4, deducir (H) y (C) a esa misma altura, después pasar sólo (U) a la banda siguiente por §4 y repetir. No se usa la cota de media para los centros de una altura antes de tener la cota simultánea a esa altura. Tras un número finito de pasos se alcanza $Y$. Para (L) con un $\zeta$ prescrito basta además tomar $5d<\zeta$. Esto termina la prueba del teorema.
### 6. Paso global sin híbrido ni reserva de franjas

En $k=\ell^{\nu+o(1)}$, $\nu\ge3$ fijo, $t=k\ell$, $Q=k/\ell$, $\sigma=\sqrt\ell\,k^{1/3}$, tomemos $\xi\le5/6$ como en §1. Supongamos los insumos para cada $Y<1+2\xi$. Para cada $\epsilon>0$,
$$
 \boxed{\quad \mathbb E(S_k-kv(\ell))_+
      +\mathbb E(kv(\ell)-E_k)_+
       \le C_\epsilon Q\ell^{-\xi+\epsilon}.\quad}             \tag{G}
$$
Aquí $E_k=L-h_F$ en los relojes reflejados de [M, §2]. La suma $S_k$ se calcula en la caja global. No es necesario suponer (B) de [E15].

Elijamos $1<Y<1+2\xi$ tan próximo al extremo que $(Y-1)/2>\xi-\epsilon/4$. Dividimos todas las filas en bloques equilibrados de tamaños $m_i\asymp m=\ell^Y$, $m_i\le\ell^Y$, por ejemplo usando $\lceil 2k/\ell^Y\rceil$ bloques. Consideremos primero la canónica global. En cada bloque tiene pendiente $\mu_i/\ell=1+O_{\log}(m^{-1/3})$ por (Dur). Cada costo individual se acota desde arriba por el de su bloque entre estos cortes, por sustitución y la ausencia de filas vacías en las cajas utilizadas. Aplicando (U) simultáneamente con exponente $\epsilon/4$ se obtiene
$$
 S_k\le k v(\ell)+K Qm^{-1/3}
       +C\ell^{\epsilon/4}\frac k m\sqrt{q_m}.                  \tag{G1}
$$
El segundo error relativo es $O(\ell^{\epsilon/4-(Y-1)/2})$ y $Y/3>(Y-1)/2$ por $Y<3$.

Para el plano basta trabajar si $E_k\le k v(\ell)$. Sea $\gamma$ un óptimo admisible de [M, (2.8)] con fila terminal $j$ y tiempos finales iguales a $t$ después de ella. Visita todas las filas $1,\ldots,j-1$. Como $L\ge g-K\sigma$ y $h_F\ge L-CQ$, se tiene
$$
 k-j+1\le 1+C(Q+K\sigma)/\sqrt\ell .                           \tag{G2}
$$
En efecto $h_F$ no supera el libre de las primeras $j$ filas. Primero se excluye $j\le k/2$ por la cota superior de una punta a $\lceil k/2\rceil$ y la diferencia de formas. Después se unen las cotas superiores a todas las alturas $j\ge k/2$ y se usa $2\sqrt t(\sqrt k-\sqrt j)\ge\sqrt\ell(k-j)$. Así el costo relativo de las filas posiblemente faltantes es $O_{\log}(k^{-1}+\ell^{-3/2}+k^{-2/3})$.

Sea $V_i=m_i\mu_i$ la duración del bloque a lo largo de $\gamma$. Ahora se admiten $\mu_i=0$. Una cota simultánea por tangentes da, con $T_\ell(V,r)=(1+1/\sqrt\ell)V+\sqrt\ell\,r$,
$$
 L_i\le T_\ell(V_i,m_i)+K s_m
       -c\sqrt\ell\,m_i\,{\bf1}_{\{\mu_i\notin[\ell/2,2\ell]\}} .          \tag{G3}
$$
Aquí $L_i$ es el libre entre los cortes reales. Basta la cota superior de tangente de [34, prueba de (Dur)] para todas las duraciones, tomando las pendientes $\ell,3\ell/4,5\ell/4$. En la zona corta la segunda tangente mejora la primera por una constante por $\sqrt\ell\,m_i$, y en la larga lo hace la tercera. La suma de $T_\ell$ es $g=t+2\sqrt{tk}$. Como $h_F\le\sum L_i$, el número de filas $B$ en bloques no comparables satisface
$$
 B/k\le K\left(\ell^{-3/2}+k^{-2/3}+m^{-2/3}\right).              \tag{G4}
$$

En un bloque comparable se aplica (U) al intervalo de filas $<j$ que contiene. Sumando los déficits locales que $E_k$ domina por sustitución libre se obtiene
$$
 E_k\ge \sum_{i:\,\mu_i\in[\ell/2,2\ell]} m_i v(\mu_i)
        -C(k-j+1)/\ell-C\ell^{\epsilon/4}\frac k m\sqrt{q_m}.
$$
La función $v$ es convexa en ese intervalo para $\ell$ grande y $v'(\ell)<0$. Su tangente en $\ell$, escrita $T_v(u)=v(\ell)+(u-\ell)v'(\ell)$, está acotada superiormente por $C/\ell$ en todo $u\ge0$. Por $\sum_i m_i\mu_i=t$ la primera suma es al menos
$$
 \sum_i m_i T_v(\mu_i)-C B/\ell=k v(\ell)-C B/\ell .
$$
Esto evita pagar los cambios de pendiente en valor absoluto. (G2), (G4) y la elección de $Y$ dan el segundo signo de (G). En los dos signos las excepciones se pagan por momentos polinómicos del total de marcas.

### 7. Consecuencias e insumos restantes

Con [01, (6)] se tiene $(E_k-kv(\ell))_+\le(E_k-S_k)_++(S_k-kv(\ell))_+$. Luego, tomando $\xi=5/6$ y $\nu\ge3$ fijo,
$$
 \mathbb E |E_k-\kappa Q+b_PR|+\mathbb E|E_k-S_k|
          \le C_\epsilon Q\ell^{-5/6+\epsilon}.                 \tag{F}
$$
Para la segunda suma se usa $(S_k-E_k)_+\le(S_k-kv(\ell))_++(kv(\ell)-E_k)_+$. El término de borde $\ell^{1+\epsilon}$ de [01] se absorbe con margen. Con los insumos de [E15, §12] a potencia $3/4$ la misma demostración da (F) con $3/4$ en vez de $5/6$. En particular hay una ruta a $\nu<27/8$ que no requiere la mejora de [01] y otra a $\nu<7/2$ con esa mejora. Para la ley puntual se usa que $Q\ell^{-5/6}/\sigma=k^{2/3}\ell^{-7/3}$ y después la comparación de perfiles. El campo requiere justificar la transferencia de [K]. El resultado se entiende bajo (I), (A) y los insumos geométricos enumerados. La precisión (F) por sí sola no da una expansión al orden $Q/\ell$.

---

<a id="capitulo-06"></a>

## [06] Un costo local realizable y el campo completo

**13 de diciembre de 2026.** Refuerzo de [01] y [02]. Una misma comparación simultánea da ambos signos para el defecto físico, sin usar las colas de bisección ni la comparación puntual de perfiles. La convergencia del libre es una entrada separada. La revisión de los insumos geométricos se especifica en §6.

### 1. Puntaje de injertos aislados

Se mantienen la ley y las escalas de [02, §1]. En una ventana de altura y duración a lo sumo $\ell^P$ se usan relojes de Poisson independientes de tasa uno, extendidos cuando sea necesario. Las cajas son de $M$ filas con duración $V=M\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$. $K_{\log}$ en una cota designa un polilogaritmo ajustable en la ventana. Las afirmaciones simultáneas tienen excepción de probabilidad $O_A(\ell^{-A})$ para cada $A>0$. Se permiten extremos arbitrarios, con los dos límites laterales. Usamos la orientación reflejada de [M, §2] con canónica libre inferior y último cruce. Escribimos $D_I$ para el costo de exigir una marca en cada fila del intervalo $I$, $E^G=L-h_G^\circ$ para el defecto del perfil $G$ y $S_I=\sum_{r\in I}c_r$ para los costos individuales, con las convenciones de [02]. Se mantendrá un tope $B_*$ polilogarítmico común a todas las alturas y todas las pendientes. Para cada potencia de excepción requerida se toma suficientemente grande antes de probar las cotas de media y de inducir. Fijamos
$$
 u=\lceil\ell^{1/8}\rceil,\qquad L_0=\lceil\ell\rceil,\qquad
 m=\left\lceil\log^{12}(2+\ell^{2P+4})\right\rceil .
$$
Se aumentará la potencia de $m$ si es necesario en (Dur). Las escalas son iguales en todas las cajas de la ventana.

En cada fila visitada por la canónica $\pi$ ponemos $\bar c_r=0$. En las omitidas, si distan menos de $10L_0$ de algún borde ponemos $\bar c_r=B_*$. En las demás consideramos reemplazos entre dos marcas de $\pi$ de filas $i<r<j$, manteniendo las marcas extremas. Se exige
* $j-i<L_0$, y ninguna otra omisión de $\pi$ a distancia $\le6d$ de $r$, donde $d=\max(u,j-i)$,
* la cadena de reemplazo visita todas las filas estrictamente intermedias.

El costo es la pérdida en peso entre las dos marcas. Si el costo mínimo es $<B_*$ ponemos $\bar c_r$ igual a ese mínimo y elegimos un minimizador. Llamamos a esa omisión resuelta. Si no hay tal opción, ponemos $\bar c_r=B_*$. Llamamos fallidas a todas las omisiones de puntaje $B_*$, incluidas las de borde. Escribimos $\bar S_I=\sum_{r\in I}\bar c_r$.

Los intervalos $[r-2d,r+2d]$ de las resueltas son disjuntos por la condición sobre la mayor de las dos distancias $d$. Sólo hay una omisión en cada uno. El puntaje se lee en la canónica y los relojes de radio $6L_0$ y la distancia al borde. Una restricción entre cortes canónicos que conserva la fila $r$ sólo puede aumentar su puntaje. En efecto, si pasa a la zona de borde lo aumenta hasta el tope cuando está omitida. Si permanece en el interior, se conservan todas las marcas canónicas y todos los relojes entre las marcas extremas de los candidatos, por herencia.

En una caja **determinista** de altura $\ell^{1+c}\le M\le\ell^Y$, $c>0$ fijo, $Y<8/3$, y un intervalo $J$ con márgenes $\alpha M$ para $\alpha>0$ fijo, [01, (4)] implica
$$
 \mathbb E\sum_{r\in J}|\bar c_r-c_r|
 \le C_{\epsilon,c,\alpha,Y}\,q_M\ell^{-5/6+\epsilon}.               \tag{1}
$$
Se elige $b=\ell^\delta$ como en [01, §5] y se trabaja donde los $c_r$ son estrictamente menores que $B_*$ por la inserción de tiempo logarítmico de esa sección. En toda fila omitida de $J$ fuera de $\mathcal X$, un óptimo que la visita aporta un arco entre marcas comunes consecutivas que la encierran, tomando extremos ficticios cuando haga falta. Injertado solo tiene costo exactamente $c_r$, por optimalidad de la visita y no negatividad de los demás déficits. Por no pertenecer a $\mathcal X$, la longitud es $<L_0$, los extremos son reales, y no hay ninguna otra fila evitable con presupuesto $b$ en el radio $6d$. El arco visita por tanto todas las intermedias, pues de faltar alguna sería evitable por el mismo injerto. También se cumple el aislamiento. De aquí $\bar c_r=c_r$ en esa fila. En $\mathcal X$ se usa el tope, y fuera de la regularidad se usan momentos polinómicos. Se aplicó [01] con pendiente comparable, manteniendo $L_0$ y $u$ de la escala común. Sus pruebas sólo usan comparabilidad en esos radios.
### 2. Reparación simultánea hasta la última fila

En el evento simultáneo de (Dur) para la geodésica libre, huecos máximos $\le w=C_A\log(2+\ell^{2P+4})$ y cuentas por fila en todo intervalo de longitud $v$ a lo sumo $C(v+w)$, se tiene para $M\ge m$
$$
 D_{\{1,\dots,M\}}\le \bar S_{\{1,\dots,M\}}+K_{\log}.              \tag{2}
$$
Lo probamos también con un extremo temporal superior que sea una marca. La construcción final deja una marca en la última fila **antes** del extremo. Los gastos polilogarítmicos en esta sección se fijan sin usar $B_*$.

Sean $v_i$ los cortes de la canónica en la última marca hasta la fila $i$, repitiendo el corte anterior en una omitida y terminando en $v_M=V$ tras trasladar el origen. Recogen la misma cadena por maximalidad. Aplicamos [M, (12.2)] para $i<M$. Si la última marca de $i$ hasta $v_i$ es estrictamente posterior al corte reparado $u_{i-1}$ se sale en ella. De lo contrario se sale en la primera marca posterior a $\max(u_{i-1},v_i)$ o se termina en $V$ si no cabe. Una vez terminado se mantienen los cortes en $V$. Sea una racha mala un intervalo maximal de $u_i>v_i$. Su cabeza es una omisión, pues $u_{i-1}\le v_{i-1}$ al comenzar. En la posición $l$ de la racha, $u_i-v_i\le lw$ por inducción. Además $v_i\le u_{i-1}+w$, por ausencia de marcas entre esos dos tiempos si $v_i>u_{i-1}$. Si hubiese $m$ filas consecutivas en la racha, la duración libre de las primeras $m$ sería a lo sumo $2mw$, contradiciendo (Dur) que la hace $\ge c m\ell$. Esto incluye el caso en que ya se terminó.

En una fila mala se pierden como máximo $C(m+1)w$ marcas por la duración anterior y la cota por fila. En una buena se pierde sólo si la anterior era mala, y a lo sumo la misma cota por el retraso en la entrada. En la última fila vale también esa segunda regla. La carga por racha con su sucesora es por tanto $\le C'(m+1)^2w$. En los dos cortes que delimitan las filas $r-2d+1,\ldots,r+2d$ de cada resuelta, la reparación coincide con la canónica. En efecto no hay cabeza de racha a distancia $m$ hacia atrás, las filas de corte se visitan y están en el interior. Reponemos en esas filas la canónica con el injerto elegido, sin tocar los cortes. Se pueden usar las últimas marcas de la cadena resultante en cada fila, pues recoge al menos las previstas y el corte final del intervalo se conserva. El costo allí es a lo sumo $\bar c_r$. Las rachas iniciadas en resueltas y sus sucesoras están dentro de los intervalos cambiados. Fuera de ellos sólo se cobra a las fallidas, cada una a costo $\le B_*$ eligiendo $B_*$ mayor que $C'(m+1)^2 w$ y que el tope para (1).

Resta llegar a la última fila aunque la reparación anterior haya terminado antes. Si $M>m$, por (Dur) en las últimas $m$ filas y el retraso anterior, $u_{M-m}\le V-c m\ell+mw<V-(m+2)w$. Este corte no se tocó, ya que las resueltas están a distancia $\ge10L_0$ del borde. Para $M=m$ se usa el tiempo inicial. Conservamos el camino hasta $V-(m+2)w$. Está en una de las últimas $m$ filas. Desde allí salimos a la primera marca estrictamente posterior en la fila actual, y repetimos hasta la última fila, donde también cabe una marca antes de $V$. Se conservan todas las visitas ya realizadas y se completan las restantes. El camino anterior podía recoger en ese tramo a lo sumo $C((m+2)w+mw)$ marcas por la cota de cuentas. Esto prueba (2). Si $M<m$, el argumento con todas las rachas de longitud $\le M$ y el mismo cierre desde $V-(M+2)w$ da $D_{\{1,\dots,M\}}\le K_{\log}$ siempre que $V>(M+2)w$.
### 3. Ambos signos simultáneos

Bajo [01, (4)] y los insumos de [02] con $\xi=5/6$, para cada $\epsilon>0$ se tiene simultáneamente en todas las cajas comparables con $1\le M\le\ell^P$
$$
 \boxed{\quad
 \sup_{S\le G\le F}\big| E^G-Mv(\lambda)\big|
 \le C_{\epsilon,A}\ell^\epsilon
       \left(1+\sqrt{M/\ell}+M\ell^{-11/6}\right).
 \quad}                                                        \tag{3}
$$
La misma cota vale para $D_{\{1,\dots,M\}}$. Se trata de una estimación en probabilidad con cualquier potencia de excepción. No se toma la esperanza de una altura que vale $-\infty$ en la inviabilidad.

**Inducción para el puntaje.** Para todo $1<Y<8/3$ y $\epsilon'>0$,
$$
 \bar S_I\le |I|v(\lambda)+\ell^{\epsilon'}\sqrt{q_M}
       \quad(\ell\le M\le\ell^Y)                                \tag{4}
$$
simultáneamente para todo intervalo $I$. En efecto en [02, (C)] se puede usar $\bar S_J$ en el primer signo. A extremos fijos la media del exceso se acota por (I) y (1), pues $\sqrt{q_M}\ell^{-5/6}$ tiende a cero con margen. En los recortes las filas de $J$ mantienen márgenes $\ge10L_0$ y también queda dentro el radio de lectura. El puntaje es canónico local y acotado por $M B_*$ antes de retirar cualquier excepción. La recursión (TRm) de [02, §2] se aplica con el centro original y las constantes del puntaje fijas. En concreto, en el caso de dos encuentros se conserva el puntaje en la geodésica de vértices por coincidencia entre encuentros. En el fallo se conserva al recortar por herencia. Para esta recursión bastan los tres caminos geométricamente disjuntos y ordenados en el borde que falla, como se precisa en §6.

La base de [02, §4] es válida por $\bar S_I\le B_*N_\pi(I)$ y (SP). En cada banda superior se copia el primer signo de la inducción de esa sección. En toda partición entre cortes de la canónica, los puntajes globales están mayorados por los restringidos por §1. Los parciales y hojas usan (4) anterior. En los nodos internos, el exceso del centro es dominado por el máximo sobre pares de celdas truncado en $3\ell^{\varepsilon_0}\sqrt{q_{M'}}$, $M'$ la altura del nodo, por (4) anterior. Las desviaciones de centro y los números de celdas son exactamente los de [02, (N)]. Por la media que acabamos de verificar, la suma de esperanzas es $o(\ell^{\varepsilon_0}\sqrt{q_M}/\log\ell)$, y la independencia por generación de las variables truncadas da la misma cota de fallo $\exp(-c\ell^{d/2}/J_*)$. Esta inducción sólo usa el primer signo. No requiere una cota de cola a extremos fijos mejor que la primera media. Fijar $B_*$ en la escala raíz antes de la inducción es compatible con todas sus uniones, ya que sólo cambia un polilogaritmo.

**Parte superior del defecto.** Si $M\le\ell$, (SP) da $N_\pi\le C\ell^{\epsilon/2}$ simultáneamente. Para $M$ menor que la escala mínima de la condición de duración se puede usar directamente $N_\pi\le M$. Así (2) y la versión para $M<m$ bastan. Si $\ell\le M\le\ell^Y$, usamos (2) y (4). Para alturas mayores se dividen todas las filas en bloques equilibrados de alturas $m_i\asymp l=\ell^Y$, $m_i\le\ell^Y$, y se usan los cortes de la canónica. Como en [02, (G1)], por restricción del puntaje y (Dur),
$$
 \bar S_{\rm total}\le M v(\lambda)+
 K_{\log}q_M l^{-1/3}+C\ell^{\epsilon'}(M/l)\sqrt{q_l}.
$$
Se elige $Y$ con $(Y-1)/2>5/6-\epsilon/4$, $Y<8/3$, y $\epsilon'<\epsilon/4$. Como $Y/3>(Y-1)/2$, la cota con (2) da el lado superior de (3) para las visitas totales. Una cadena que visita todas las filas puede salir en la última marca de cada una antes de la final y terminar en ésta. Luego $E^G\le E^S\le D_{\rm total}$.

**Parte inferior del defecto.** Basta $E^F$, ya que $E^F\le E^G$ y $E^F\le D_{\rm total}$. Para $M\le\ell$ basta cero. Para $M\ge\ell$ sólo se considera $E^F\le Mv(\lambda)$. El argumento de [02, (G2)] con las colas simultáneas del libre a alturas entre $M/2$ y $M$ da para la fila terminal $j$
$$
 (M-j+1)/M\le K_{\log}(M^{-2/3}+\ell^{-3/2}).
$$
Si $M\le\ell^Y$ se aplica directamente [02, (U)] en la caja con $I=\{1,\ldots,j-1\}$, usando $E^F\ge D_I$. Se pierde a lo sumo $K_{\log}q_M(M^{-2/3}+\ell^{-3/2})$ además de $\ell^{\epsilon'}\sqrt{q_M}$. Si $M>\ell^Y$, se usan los bloques anteriores entre cortes del óptimo del plano, prolongados hasta la última fila con duraciones cero. La cota de tangentes [02, (G3)–(G4)] con pendiente base $\lambda$ acota la fracción de filas en bloques con pendiente fuera de $[\lambda/2,2\lambda]$ por
$K_{\log}(\ell^{-3/2}+M^{-2/3}+l^{-2/3})$. En los restantes se aplica (U) al intervalo de visitas anteriores a $j$. Usando la tangente de $v$ en $\lambda$, de pendiente negativa y acotada superiormente por $C/\ell$ en todo argumento no negativo, se obtiene
$$
 M v(\lambda)-E^F\le
 K_{\log}q_M(\ell^{-3/2}+M^{-2/3}+l^{-2/3})
       +C\ell^{\epsilon'}(M/l)\sqrt{q_l}.
$$
En ambos cálculos $q_M M^{-2/3}\le\sqrt{q_M}$. Se usaron sólo cotas simultáneas de una punta a alturas que crecen como potencia, tangentes y (U). No interviene la restricción ilustrativa $\nu\ge3$ de [02, §6]. Con ello queda probado (3).
### 4. Ley puntual

Sea $k=t^{a+o(1)}$ con $0<a<7/9$ fijo, $\ell=t/k$, $\nu=a/(1-a)$, $Q=k/\ell$, $R=k/\ell^{3/2}$ y $\sigma_0=\sqrt t\,k^{-1/6}=\sqrt\ell\, k^{1/3}$. El centro es
$$
 c(t,k)=t+2\sqrt{tk}-\kappa Q+b_P R,\quad
 \kappa=\left(\frac{1+\sqrt5}{2}+s_*\right)^{-1},\quad
 s_*=\frac{9\sqrt3}{4\pi}-\frac23,\quad
 b_P=2\kappa-\kappa^2\left(s_*+\frac16+\frac3{2\sqrt5}\right).
$$
La reflexión de [M, (2.17)] es válida a los extremos deterministas. Como $k=\ell^{\nu+o(1)}$, los tres términos de error en (3) divididos por $\sigma_0$, antes de la pérdida $\ell^\epsilon$, son
$$
 \ell^{-1/2}k^{-1/3},\qquad k^{1/6}/\ell,\qquad k^{2/3}\ell^{-7/3}.
$$
Todos decrecen como potencia si $\nu<7/2$. Al elegir $\epsilon$ menor que los márgenes, se tiene en la ley gráfica, con excepción de cualquier potencia,
$$
 \sup_{S\le G\le F}\left|
 \frac{h_G(t,k)-c(t,k)}{\sigma_0}
 -\frac{L(t,k)-t-2\sqrt{tk}}{\sigma_0}\right|=o(1).              \tag{5}
$$
Se usa [M, (3.1)] para concluir Tracy–Widom GUE. La escala $\widehat\sigma=\sigma_0(1+\ell^{-1/2})^{2/3}$ es equivalente. La uniformidad permite elegir perfiles según los relojes si son medibles. Para alturas con semilla o perfil que puede ser inviable se afirma convergencia en distribución, sin conclusión de momentos sin truncar.

### 5. Campo reiniciado

En $Q_i$ independientes de tasa uno en toda la recta, $i\in\mathbb Z$, tomamos los núcleos libres $P^{\rm raw}$ y de OSBD $B^{G,{\rm raw}}$ de [M, §§2.4 y 14.2], con perfil trasladado en cada inicio. Se usan los tiempos físicos $[u,v)$, ambas filas extremas incluidas, y las marcas de llegada cuentan. Las filas son de índice creciente en el reloj original. En $G$ la primera fila vale cero, las demás entre $-\infty$ y cero. Para $K=T^{a+o(1)}$, $\ell=T/K$, $Q=K/\ell$, $R=K/\ell^{3/2}$, ponemos
$$
 \beta=1+\ell^{-1/2},\quad \sigma=\sqrt T\,K^{-1/6}\beta^{2/3},\quad
 \tau=2T K^{-1/3}\beta^{1/3},\qquad
 \Phi(x,s)=(Ts+\tau x,\lfloor Ks\rfloor).
$$
Para $z=(x,s;y,t)$, $h=t-s>0$, $\zeta=y-x$, se evalúan los dos núcleos entre $\Phi(x,s)$ y $\Phi(y,t)$. Definimos
$$
 \chi(z)=(T+2\sqrt{TK})h+\beta\tau\zeta,\qquad
 \widehat\chi(z)=\chi(z)-(\kappa Q-b_P R)h,
 \quad P_n=(P^{\rm raw}-\chi)/\sigma,\quad
 \widehat B_n^G=(B^{G,{\rm raw}}-\widehat\chi)/\sigma .
$$
Para todo compacto $\mathcal C\subset\{s<t\}$ se tiene en el acoplamiento gráfico
$$
 \sup_{z\in\mathcal C}\sup_{S\le G\le F}
 |\widehat B_n^G(z)-P_n(z)|\xrightarrow{\mathbb P}0 .             \tag{6}
$$
**Extremos y los dos redondeos.** Se aplica una sola reflexión global $(u,i)\mapsto(-u,-i)$ del campo de relojes. En una caja determinista la ley de las filas reflejadas es la de (3). El evento simultáneo en la ventana reflejada sirve para todos los rectángulos de una malla temporal determinista, sin requerir independencia entre ellos. Para atender incluso los extremos que son marcas, elegimos una malla de paso $\Delta=\ell^{-B}$ en la ventana original, con $B$ grande según su grado polinómico y la potencia de excepción buscada. Salvo esa excepción cada celda contiene a lo sumo una marca de todas las filas juntas por el segundo momento factorial, y los vértices no son marcas casi seguramente. Para un rectángulo arbitrario de tiempos $[u,v)$ se usan el interior $[\lceil u\rceil_\Delta,\lfloor v\rfloor_\Delta)$ y el exterior $[\lfloor u\rfloor_\Delta,\lceil v\rceil_\Delta)$ con idénticas filas. Los pesos del libre y de cada perfil están encerrados entre sus pesos en esos dos rectángulos. Se prolonga el camino en su fila inicial y en su fila final, manteniendo su aporte inicial. Esto admite también una primera llegada en $u$. Los dos libres difieren en a lo sumo dos, pues basta retirar las marcas en las celdas extremas. En ambos redondeos se aplica (3) vía [M, (2.14)] y su versión con perfil que sigue de la misma biyección. La diferencia en el corrector $M v(V/M)$ por redondeo es $\le C\Delta/\ell^2$ por derivación. En consecuencia (3) vale para el defecto gráfico en todos los rectángulos considerados, con un error adicional acotado. Este argumento no compara dos alturas de semilla por el número de marcas retiradas.

**Centro y escala.** En $\mathcal C$ se tiene $M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1)$, $V=Th+\tau\zeta$, $V/M=\ell(1+O_{\mathcal C}(K^{-1/3}))$ y $\sqrt{V/M}\,M^{1/3}\asymp_{\mathcal C}\sigma$. Se ha preservado la fila extra. De aquí
$$
 |M v(V/M)-(\kappa Q-b_PR)h|
 \le C_{\mathcal C}\ell^{-1}(1+K^{2/3})=o(\sigma),
$$
porque $K^{1/3}/\ell^{3/2}\to0$. Junto con el cálculo de (5) se prueba (6). El supremo se reduce a los dos perfiles extremos y se puede tomar en la compleción de la ley de los relojes, por proyección sobre los parámetros de un compacto de sucesos borelianos. La prueba da excepción de potencia arbitraria para una tasa de error que decrece como potencia, fijado $a$ en el rango.

Por [M, Prop. 14.14] existe un acoplamiento del libre con un directed landscape $\mathcal L$ con convergencia casi segura sobre cada compacto. Se reconstruyen los relojes por su ley condicional en ese acoplamiento, como en [M, §14.5], conservando la ley gráfica a cada $n$. Resulta
$$
 \sup_{S\le G\le F}\sup_{z\in\mathcal C}
 |\widehat B_n^G(z)-\mathcal L(z)|\xrightarrow{\mathbb P}0.
$$
Éste es el enunciado para los campos reiniciados sin interpolar. La ley boreliana en la topología uniforme de un campo con discontinuidades aleatorias puede no existir, como muestra [revisión de 06, §7](revision_06.md). Para la convergencia débil ordinaria en $C(\{s<t\})$ con topología localmente uniforme, se usa la interpolación multilineal $I_n^G$ de malla determinista $1/n$ en las cuatro coordenadas, poniendo cero en vértices fuera del dominio o con valor no finito. Es medible para cada sucesión medible de perfiles. En un compacto ligeramente ampliado $\mathcal C'\subset\{s<t\}$ todos los valores son finitos simultáneamente con probabilidad tendiente a uno, por (3) y los dos redondeos. Allí
$$
 \sup_G\|I_n^G-\widehat B_n^G\|_{\mathcal C}
 \le 2\sup_G\|\widehat B_n^G-\mathcal L\|_{\mathcal C'}
       +\omega_{\mathcal L,\mathcal C'}(2/n).
$$
Se usa la convexidad de la interpolación y el módulo de continuidad del paisaje. El máximo de las cuatro diferencias entre extremos interpolados y extremos crudos da una cota medible para la izquierda y satisface la misma desigualdad. Así la distancia de los campos crudos a las interpolaciones tiende uniformemente a cero en probabilidad en la ley original. Por agotamiento compacto, $I_n^G\Rightarrow\mathcal L$ en $C(\{s<t\})$. Equivalentemente hay convergencia débil por esperanzas exteriores de los campos crudos, por tensión de las interpolaciones y continuidad uniforme de los tests acotados continuos cerca de compactos, usando la distancia tras $\arctan$ si hay infinitos. Es un resultado para reinicios en cada origen, sin afirmación sobre evoluciones desde un dato inicial macroscópico.

### 6. Alcance de las dependencias

(1) usa [01, (4)] en la banda con márgenes. (2) usa sólo (Dur), regularidad elemental y la construcción de [M, (12.2)]. El signo alto del defecto usa además el conteo de [05] y [04, (CI)], el empalme y (SP). El signo bajo usa [02, (U)] completo con [01, (5)]. Para los empalmes de [02] y [34, (TRm), (OC)] debe leerse [T, (B)] en la versión de tres caminos ordenados y geométricamente disjuntos. En el borde sin encuentro, la testigo entra entre los dos flancos y queda entre ellos, los cuales tampoco pueden encontrarse. La condición se impone en la rejilla dirigida común, con distinción de los dos lados de cada marca. Al restringir esos caminos a las franjas sucesivas conservan el orden de sus extremos. No se usa la inclusión refutada en [revisión de 02, §7](revision_02.md). La auditoría de la estimación de tres brazos y de la cadena de insumos se lleva por separado. (5) y (6) distinguen lo que da la comparación de las entradas de límite para el modelo libre. La potencia $5/6$ deja de dar un error despreciable para $k$ del orden de $\ell^{7/2}$. Esta prueba no establece el extremo.

---

<a id="capitulo-10"></a>

## [10] Precio de imponer cortes de la geodésica libre

**13 de diciembre de 2026.** Primera parte de [09]. Se distingue el incremento no negativo al imponer un corte de la corrección con signo dentro de un bloque. Se prueba un enunciado reutilizable con cualquier centro de la regularidad indicada. Las primeras aplicaciones pueden usar la comparación ya obtenida en [06].

### 1. De visitas completas a visitas de un intervalo

Como en [08] las cajas son de relojes de Poisson de tasa uno independientes en una ventana polinómica. Se fija $D=\sqrt\ell$, $q_h=h/\ell$, $s_h=D h^{1/3}$, $w_h=s_h^2$ para toda la ventana. Se usan los últimos cruces de la canónica inferior $\pi$. En cada caja se entiende $D_I$ como déficit respecto del libre para imponer todas las visitas en $I$. $K$ permite factores polilogarítmicos, y cada cota simultánea tiene fallo $O_A(\ell^{-A})$ para cualquier $A>0$. Los extremos físicos admiten límites laterales. Los centros pueden depender de $\ell$.

Sea $5/6\le\xi\le1$. Para un centro $v_*(\lambda)$ se pide en compactos de $\lambda/\ell\in(0,\infty)$
$$
 0\le v_*(\lambda)\le C/\ell,\qquad
 \ell|v_*(\lambda)-v_*(\lambda')|\le
 C_\epsilon\ell^\epsilon\left(|\lambda-\lambda'|/\ell+\ell^{-\xi}\right)
                                                               \tag{V}
$$
para todo $\epsilon>0$. Supongamos que simultáneamente en todas las cajas de alturas $h$ y pendientes temporales comparables $\lambda$,
$$
 |D_{\rm total}-h v_*(\lambda)|\le C_\epsilon\ell^\epsilon B_h,\qquad
 B_h=1+\sqrt{q_h}+q_h\ell^{-\xi}.                                \tag{D}
$$
Es [06, (3)] cuando $\xi=5/6$ y $v_*=v$ de [02]. En el uso local de este apartado basta conocer (D) hasta la altura en estudio, en compactos ampliados. En todas las implicaciones con pérdida arbitraria $\ell^\epsilon$ se aplica la hipótesis con una pérdida menor, por ejemplo $\epsilon/20$.

Se tiene entonces simultáneamente
$$
 |D_I-|I|v_*(\lambda)|\le C_\epsilon'\ell^\epsilon B_{|I|}
                 \quad\text{para todo intervalo }I.             \tag{1}
$$

**Prueba.** Sea $l=|I|$. Para $l\le\ell$ basta encerrar $I$ en un tramo de $l'=\min(h,\max(l,\lceil\Lambda^{12}\rceil))$ filas consecutivas y usar la restricción de la canónica entre sus propios cortes. La pendiente es comparable por [08, (2)] o por ser toda la caja. Se imponen todas las visitas allí, de costo $O_\epsilon(\ell^\epsilon)$ por (D), y se conserva fuera la canónica. Incluimos el intervalo vacío con costo cero. Para $l\ge\ell$ se hace esto mismo en $I$ sin ampliación. La pendiente relativa cambia en $\le K l^{-1/3}$ por [08, (2)] y
$$
 q_l l^{-1/3}\le B_l.                                             \tag{2}
$$
En efecto si $l\le\ell^3$ es a lo sumo $\sqrt{q_l}$ y si $l\ge\ell^3$ es a lo sumo $q_l/\ell$. Se obtiene el signo alto por (V).

Para el signo bajo basta un óptimo de visitas de pérdida $b<l v_*(\lambda)\le C q_l$. Por [08, (2)] en la restricción a $I$, su cambio relativo de pendiente es
$$
 \Delta\le K l^{-1/3}+C\sqrt{b/(Dl)}
          \le K(l^{-1/3}+\ell^{-3/4}).
$$
Esta restricción visita todas las filas entre sus propios cortes. Reoptimizarla libremente reduce el déficit global a un valor no negativo
$$
 b'\le b-D_{\rm total}^{I}\le
 C_\eta\ell^\eta\big(B_l+q_l K\ell^{-3/4}\big)
$$
por (D), (V), (2) y la pendiente ya comparable, para $\eta$ arbitrario. Se conservan los cortes, por lo cual
$$
 q_l\Delta\le K q_l l^{-1/3}
             +C q_l\sqrt{b'/(Dl)}
 \le C_\eta'\ell^{2\eta} B_l .
$$
En la última desigualdad se usó $B_l/q_l\le 2q_l^{-1/2}+\ell^{-\xi}$ y
$\ell^{-3/4}\sqrt{B_l/q_l+\ell^{-3/4}}\le C B_l/q_l$, pues $B_l/q_l\ge\ell^{-1}$. Las dos aplicaciones de duración son admisibles por el margen verificado en la primera. Aplicar de nuevo (V) y (D) al costo que ya se pagó en $I$ demuestra (1). Esta prueba controla el cambio de centro de una restricción sin suponer convexidad de $v_*$.
### 2. Un solo corte en un padre escogido por la canónica

En una caja raíz **determinista** de $M\le\ell^3$ filas, pendiente $\lambda\asymp\ell$, sea $P$ una franja determinista de $H$ filas, $\ell^{1+c}\le H\le M$ para $c>0$ fijo. Se elige un corte determinista $f$ en su tercio medio, con hijos $P_1,P_2$. Las cajas sobre estas franjas usan siempre los cortes temporales de la canónica **raíz**. Sea $J$ un intervalo de visitas de la raíz. Para una franja $U$ escribimos $D^\pi(U)=D^{U}_{J\cap U}$ calculado entre esos tiempos. Ponemos
$$
 X(P,f)=D^\pi(P_1)+D^\pi(P_2)-D^\pi(P)\ge0.                        \tag{3}
$$
La desigualdad es concatenación y aditividad del libre a lo largo de $\pi$. En caso de inviabilidad en alguna de las tres cajas ponemos $X=0$. Por (D) y [08, (2)] esto sólo puede suceder en la excepción simultánea. Los cálculos son uniformes en $J$ y la mayoración vale incluso para el supremo en $J$ con esa convención.

Sea $\ell^{1+c}\le r\le H$, $r\le\ell^{3/2}$. Para una partición jerárquica del intervalo de $M$ filas en bloques terminales de tamaños $\asymp r$, con divisiones en el tercio medio, admitiendo ajustar constantes fijas en las cotas de altura, se tiene bajo (V) y (D)
$$
 \mathbb E\sum_{P\ {\rm interno}} X(P,f_P)
 \le C_\epsilon \ell^\epsilon q_M
 \left(\frac1{s_r}+\frac{1+q_M\ell^{-2\xi}}{\ell^{5/4}}\right).
                                                                  \tag{4}
$$
Basta una partición determinista de profundidad logarítmica en la que todos los padres tienen altura al menos $c' r$ y están contenidos en la raíz, incluso si sólo se parte una subfranja. La regularidad para la demostración se pide en toda la ventana antes de seleccionar los tiempos. En particular se puede telescopar (3) en el evento simultáneo.

#### 2.1. Anclas de un incremento positivo

Fijemos un óptimo restringido del padre. Una marca común es una que recoge también $\pi$. Para $h$ en la lista $H, H/2,H/4,\ldots$ que se detiene en $[\ell^\delta,2\ell^\delta)$ con $0<\delta<\min(c/4,1/16)$, buscamos una marca común a cada lado de $f$ a distancia en filas entre $h/8$ y $h$. Las distancias se miden desde la frontera del corte (las filas más cercanas están a distancia $1/2$). Se admiten los extremos del padre como anclas ficticias en $h=H$. Elegimos la **menor** escala con ambas anclas y congelamos esas dos marcas reales o los extremos usados. El redondeo de las fracciones no altera las comparabilidades.

La subcaja central entre anclas incluye la fila de cada marca real, pero el tiempo va desde justo después de la primera hasta justo antes de la segunda, omitiendo ambas marcas. Para un extremo ficticio se usa el mismo corte del padre. La canónica restringida es libre entre estos extremos por sustitución, y la rival es óptima para las visitas de $J$ en las filas interiores, quitando de la exigencia cualquier fila de una marca congelada. El intervalo resultante $I$ puede ser vacío. No se elimina una fila del borde ficticio. Las dos rutas se prolongan hacia las marcas congeladas sin conflicto, incluso si se recogen más marcas en la fila de la ancla. La altura $n$ es comparable con $h$. En esta caja las duraciones libres total y hasta y desde $f$ tienen pendientes relativas a $\lambda$ iguales a $1+O_{\log}(h^{-1/3})$. En efecto el tiempo de cada marca de $\pi$ está entre sus dos cortes contiguos. Cada duración se encierra por duraciones canónicas con diferencia de a lo sumo dos filas y se usa [08, (2)]. El mismo argumento vale con una marca de borde y un extremo ficticio.

Sea $b$ el déficit de la rival en esta caja y sea $\mu$ su pendiente de caja. Se tiene $b=D_I$ por optimalidad, con $b\le C_\eta\ell^\eta q_h$ si $h\ge\ell$ y $b\le C_\eta\ell^\eta$ si $h<\ell$, por (1). Para imponer $f$ en el padre basta sustituir dentro de las anclas por dos óptimos de las visitas en los dos lados del corte canónico. Antes y después de las anclas permanecen los tramos de la rival. La concatenación es viable y las filas con marcas congeladas siguen visitadas. Por (1), (V) y (2), el déficit de ese reemplazo frente al libre central es $\le |I|v_*(\mu)+C_\eta\ell^{2\eta}B_h$, mientras que $b\ge |I|v_*(\mu)-C_\eta\ell^\eta B_h$. Por tanto
$$
 X(P,f)\le C_\eta'\ell^{2\eta}B_h.                               \tag{5}
$$
Si $X(P,f)>0$, debe además haber una **omisión de la canónica** en $I$, pues en otro caso la canónica central ya visita $I$, tiene déficit cero y respeta el cruce impuesto. Así, en la escala mínima basta una omisión a distancia $\le 3\ell^\delta$ del corte.
#### 2.2. El precio de la escala elegida

Fuera de la escala mínima, la escala anterior $h/2$ fracasó en algún lado del corte. En ese lado el tramo de distancias entre $7h/100$ y $h/10$ no contiene marcas comunes, porque está dentro de $[h/16,h/2]$. También está estrictamente entre las anclas elegidas y a distancia $\gtrsim h$ de ellas, incluso si se utilizó un extremo ficticio. En cualquier corte $f'$ de ese tramo mantenemos el cruce **de la rival** y liberamos las dos partes de la caja central. Afirmamos que se obtiene una cadena de déficit $\le C_\eta\ell^{5\eta}B_h$ en la raíz, prolongando con $\pi$ fuera de las anclas.

Para $h<\ell$ basta el déficit $b$ ya acotado. Para $h\ge\ell$, las dos duraciones de la rival tienen pendientes comparables a $\mu$ por [08, (2)], pues
$$
 h^{-1/3}\sqrt{\Lambda+b/s_h}
     \le K h^{-1/3}+C_\eta\ell^{\eta/2-3/4}.
$$
El costo agregado de las visitas en las dos subcajas acota por abajo la ganancia al liberarlas, por (1) con los intervalos correspondientes. Así, si $\Delta$ acota los dos cambios relativos de pendiente y $b'$ es el déficit restante, entonces
$$
 b'\le C_\eta\ell^{2\eta}(B_h+q_h\Delta).
$$
Se vuelve a usar [08, (2)] con $b'$ conservando el cruce, como en §1. Se obtiene $q_h\Delta\le C_\eta\ell^{2\eta}B_h$ (aumentando el exponente en $\eta$ si se absorben logaritmos), y de ahí la afirmación. La subcaja central se prolonga con las marcas congeladas y con $\pi$, por lo que su déficit se transfiere sin costo a la raíz.

Fijamos un parámetro $0<\zeta<1/20$ y usamos dentro del tramo vacío de marcas comunes bloques completos de una malla determinista de tamaño
$$
 m=\lfloor\min(h/1000,\ell^{9/4-\zeta})\rfloor.
$$
Hay $\gtrsim h/m$ bloques. La suma de los déficits locales de la rival original en ellos es $\le b$, por sustitución en la caja entre anclas. Para $h\ge\ell$ la fracción que supera $s_m/(2\Lambda)$ es por tanto
$$
 \le K\ell^\eta q_m/s_m\le K\ell^{\eta-2\zeta/3}=o(1)
$$
si $\eta<\zeta/4$. Si $h<\ell$, $b\ll s_m/\Lambda$ directamente. La duración de $\pi$ en los bloques es comparable por [08, (2)]. Por [08, §3], en cada bloque restante hay una frontera de su malla en que los tiempos de la rival y de $\pi$ difieren al menos en $w_m/\Lambda^3$. Se requieren así $\gtrsim h/m$ cortes distintos, entre $O_{\log}(h/m)$ candidatos en los dos tramos deterministas. La disjunción se usó antes de liberar, la separación se conserva en el corte elegido al liberar.

Por [08, (4)] de peso uno en la raíz, la probabilidad para cada corte de un testigo con el déficit anterior es $\le K\ell^{5\eta}B_h/s_m$ más el fallo arbitrario. En efecto, los márgenes son $\gtrsim h$. El cociente $B_h/s_m$ tiende a cero con margen de potencia. Hasta $m\asymp h$, el último término de $B_h/s_h$ es $h^{2/3}\ell^{-3/2-\xi}$ y los otros dos son $\le C(\ell^{-1/2}+h^{1/6}/\ell)$. Después del tope $s_m\asymp\ell^{5/4-\zeta/3}$ y $B_h\le C\ell^{7/6}$ para $h\le\ell^3$. Se toma $\eta$ suficientemente pequeño. Al multiplicar (5) por la cuenta de testigos y dividir por la multiplicidad necesaria se obtiene para $h\ge\ell$
$$
 \mathbb E[ X(P,f){\bf1}_{\{\text{escala } h,\ {\rm regular}\}} ]
 \le K\ell^{7\eta} B_h^2/s_m+O_A(\ell^{-A}).                     \tag{6}
$$

Para $h<\ell$ usamos además la omisión necesaria de §2.1. En cada corte candidato cobramos el número de omisiones de $\pi$ a distancia $\le 2h+2$ de $f$, a un lado y al otro de ese candidato separadamente. Por [01, §5] cada una tiene probabilidad $\le K/\ell$, ya que $f$ dista $\gtrsim H\gg\ell$ de los bordes de la raíz. Se conserva la canónica con su costo en esa cara al usar [08, (4)]. El precio es $\le K\ell^{7\eta}q_h/s_h$ en lugar del derecho de (6), porque $m\asymp h$ y $B_h=O(1)$. En la escala mínima el precio directo de §2.1 es $\le K\ell^{2\eta+\delta-1}$. Esta cantidad es $O(K\ell^{2\eta}\ell^{-5/6})$. Los fallos de regularidad global se pagan por momentos polinómicos de las marcas con la convención de (3).

#### 2.3. Suma

En $h\ge\ell$, $B_h^2\le C q_h(1+q_h\ell^{-2\xi})$. Para un padre de altura $H$, la suma diádica de $q_h/s_h$ hasta $H$ es $O(q_H/s_H)$, por crecimiento como $h^{2/3}$. Los términos que incluyen $q_h\ell^{-2\xi}$ antes del tope tienen este factor acotado, pues $9/4-\zeta<1+2\xi$. Desde el tope se usa $\ell^{-5/4+\zeta/3}(1+q_M\ell^{-2\xi})$ por $q_h$. Las escalas pequeñas cuestan a lo sumo $K\ell^{7\eta}q_\ell/s_\ell$ por padre. Como $H\gtrsim r$, el precio combinado por padre es
$$
 \le K\ell^{7\eta} q_H\left(s_r^{-1}+
           (1+q_M\ell^{-2\xi})\ell^{-5/4+\zeta/3}\right).
$$
La suma de $q_H$ en los padres es $O(q_M\log M)$. Escoger primero $\zeta$ y luego $\eta$ suficientemente pequeños según $\epsilon$ da (4). Para una selección diferente del óptimo se puede sumar sobre los mismos testigos necesarios. En particular no se condicionó la ley de los tiempos del padre a la decisión de imponer el corte.
### 3. Puntaje local de un bloque completo

Fijar $r=\lceil\ell^\alpha\rceil$, $1<\alpha\le3/2$. Todos los parámetros se toman a la escala común $\ell$. En un bloque $P_i$ de $r$ filas de la canónica, sea $D_i^\pi$ el déficit de las visitas a **todas** esas filas entre sus propios cortes canónicos. Escribamos $S_i^{[r]}$ por la suma en el bloque de los costos individuales que se obtienen entre dos marcas canónicas a distancia $\le r$ en filas a ambos lados de la fila omitida, manteniendo ambas. Cada costo se trunca por arriba en $K_*$ suficientemente grande, se usa ese tope si no hay candidato y se usa cero si la fila está visitada. Se consideran bloques con márgenes $\ge4r$ en la caja. Por (Dur) hay marcas cercanas y el corte canónico al entrar o salir del bloque se lee allí. Más precisamente, el último cruce antes de la siguiente marca recogida se toma justo antes de esa marca, y si no hay marca en el radio de lectura $r$ se define todo el puntaje siguiente como cero. Esta última convención falla con probabilidad de potencia arbitraria. Definimos
$$
 F_i=[D_i^\pi-S_i^{[r]}]_{-L}^{L},
 \qquad L=\ell^\eta q_r,\qquad g_r=q_r\ell^{-5/6}.                 \tag{7}
$$
Los corchetes son recorte al intervalo indicado, con saturación en $L$ para inviabilidad. Aquí $\eta>0$ puede ser arbitrariamente pequeño. La regla es invariante bajo traslaciones temporales, sólo lee la canónica y los relojes del bloque ampliado en $r$ filas a cada lado, y no depende de la pendiente. Las marcas posteriores al corte de salida no se usan dentro del cálculo del libre del bloque. En la rejilla de la palabra, si no se abandona la fila hasta el último instante antes de una marca situada varias filas más arriba, todos los cortes intermedios se hacen en ese límite lateral. El último cruce se determina así por la lista de marcas recogidas.

En el evento simultáneo, por [06, (3)] y (SP), no actúa el recorte de (7) tomando pérdidas de potencia menores que $\eta$. Para una caja raíz determinista de altura $M$ y un bloque con esos márgenes,
$$
 \mathbb E |S_i^{[r]}-S_{P_i}|\le K q_r/s_r.                      \tag{8}
$$
En efecto la discrepancia exige, salvo excepciones de inserción corta, que el arco de la visita individual tenga longitud $\ge r$ en un lado. En una banda de altura comparable con $r$ de ese lado se usan (Sep) y (4) de [08] en la raíz con costo la omisión por $\pi$ en la fila. La probabilidad de omisión es $\le K/\ell$ por [01, §5]. El número de candidatos por fila es polilogarítmico y el costo de la discrepancia también, salvo las excepciones pagadas por momentos.

**Primera media en una caja de altura comparable con $r$.** Si $M\asymp r$ y los márgenes son sólo $\ge c' r$ para una constante $c'>1$ fija, entonces
$$
 \mathbb E|F_i|\le C_\epsilon\ell^\epsilon g_r.                    \tag{9}
$$
Se puede disminuir el margen de (8) hasta el mismo valor manteniendo el radio $r$. En el signo bajo de $D_i^\pi$ se usa que imponer sólo las visitas del bloque a nivel de la caja raíz cuesta a lo sumo $D_i^\pi$. El ahorro frente a $S_{P_i}$ se acota por [01, (5)] y [02, §5] en la raíz, con la potencia $5/6$. En el paso de [02, §5] del evento simultáneo (U) al ahorro de arcos largos se puede tomar cualquier intervalo de visitas, pues el conteo de cortes usa $M$ y en cada subcaja (U) vale para cualquier intervalo. La condición $|J|\ge M/2$ fue necesaria para invocar (I) en la inducción que ya dio (U). Se usan aquí $M\asymp r\le C\ell^{3/2}$ y $M\ge\ell^{1+c}$ con $c<\alpha-1$.
En el signo alto de $D_i^\pi$ se usa la prueba de [06, §§1–2] **respecto de la canónica raíz**. Llamamos fallidas del bloque a las omisiones de $\mathcal X$ de [01, (4)] y a las otras cuyo injerto aislado de costo $c_j$, elegido como en [06, §1], no deje $3d_j$ filas hasta ambos bordes del bloque. Aquí $d_j$ es el máximo de la longitud de su arco y $\lceil\ell^{1/8}\rceil$. Las restantes se reparan dentro del bloque con ese injerto. Los intervalos de radio $2d_j$ son disjuntos y tienen marcas en los extremos. Se aplica la reparación de [06, §2] en el bloque entre cortes canónicos. La inserción de los injertos no toca los cortes de borde ni las últimas $m$ filas de la escalera terminal de esa prueba. El costo es a lo sumo
$$
 S_{P_i}+K\,\#\{\text{fallidas del bloque}\}.                     \tag{10}
$$
Aquí **no** se agrega una constante polilogarítmica si la cuenta es cero. Si no hay fallidas, insertar todos los arcos en $\pi$ visita ya todas las filas entre los dos cortes y basta. Si hay una o más se cobra la escalera adicional a una de ellas. La falta de una marca en la última fila queda así incluida. Las excepciones se pagan en el puntaje truncado.

Por [01, (4)] el costo esperado de las primeras fallidas es $\le C_\epsilon\ell^\epsilon g_r$. Para las segundas, las omitidas en las $O(\ell^{1/8})$ filas extremas cuestan $K\ell^{-7/8}$. Si el arco tiene largo en $[h,2h)$ con $h\gtrsim\ell^{1/8}$ y $h\le2\ell$, la visita individual da una rival de déficit polilogarítmico disjunta de $\pi$ en el interior del arco. En una banda de altura $\asymp h$ estrictamente interior se aplica (Sep). Los candidatos de la malla a distancia $O(h)$ del borde artificial son polilogarítmicos y tienen márgenes en la raíz de orden $r$. En (4) de [08] se cobra el número de omisiones en las $O(h)$ filas de borde, a un lado y otro del candidato separadamente. La cuenta esperada es $K q_h/s_h$ por escala. Su suma es $K\ell^{-5/6}\le K g_r$. Esto acredita (10) en media en el evento regular y con (8) prueba (9).

**Supremo en los extremos de la banda.** En la banda determinista de $9r$ filas centrada en $P_i$, sean las entradas y salidas dos celdas deterministas de anchura $\le K w_r$, diferencia de centros $9r\lambda+O_{\log}(w_r)$. Entonces
$$
 \mathbb E\sup_{\text{dos extremos}} |F_i|\le C_\epsilon\ell^\epsilon g_r .
                                                                  \tag{11}
$$
Se aplica [02, §2, (TRm)] usando (9) en los vértices de todos los recortes. Los recortes dejan en cada lado más de $2r$ filas desde el bloque, conservan el radio de lectura, la regla y el truncamiento. En caso de coincidencia entre encuentros, los tiempos de los cortes del bloque se conservan porque se leen en las propias marcas interiores. En la excepción en que falta una marca en el radio se usa la misma regla local de cero. El valor absoluto es un puntaje canónico local no negativo, acotado por el polinomio $L$. Los anchos polilogarítmicos se cubren primero con celdas de ancho $w_r$. La pérdida de potencia de entrada en (9) se toma menor que $\epsilon$. Esto prueba (11) y concluye la parte de [09] que no requiere la ley de reinserción.

---

<a id="capitulo-12"></a>

## [12] Reinserción de una banda y ley del entorno del cruce óptimo

**13 de diciembre de 2026.** Una estimación de decorrelación para un puntaje canónico local en una caja determinista. Se prueba en un rango más amplio que el de [09, §§3–4]. Se usa el radio exterior más grande que permita determinar un prefijo, y se telescopa el cálculo de los dos cruces interiores. El costo del retorno al máximo se cobra también en la intersección con el fallo de determinar el prefijo. Toda la información sobre visitas impuestas entra mediante una sola media a extremos móviles en una banda.

### 1. Enunciado

Usamos $s_u=\sqrt\ell\,u^{1/3}$, $w_u=s_u^2$, $q_u=u/\ell$, $\Lambda=\log(2+\ell^{2P+4})$, y $K$ para potencias fijas de $\Lambda$ que pueden cambiar. Todas las alturas, escalas y ventanas son de orden a lo sumo polinómico en $\ell$, de grado prefijado. La pendiente temporal $\lambda$ satisface $\lambda/\ell\in[c,C]\subset(0,\infty)$. Se amplía ese compacto por factores fijos para las estimaciones locales. Las leyes físicas son las de filas independientes de Poisson de tasa uno, extendidas a toda la recta cuando convenga.

Una banda $B$ de $H=9r$ filas con $r\ge\ell^\gamma$, $\gamma>0$ fijo, tiene un puntaje $Z$ que sólo lee sus relojes y la restricción de la canónica a ella. Se aplica la misma regla en la caja de $B$ entre los propios cortes de entrada y salida. La regla está definida para todo par de cortes con duración positiva, incluidos los límites laterales, es conjuntamente boreliana en los relojes, las posiciones y los lados de los cortes, invariante por traslación de tiempo y no depende de $\lambda$. El supremo de sus módulos sobre celdas se supone medible (basta medibilidad para la completación). La regla puede depender de $\ell,r$. Su módulo se acota por una potencia fija de $\ell$. Se supone que hay un $g>0$ entre potencias fijas de $\ell$ y de $\ell^{-1}$ con
$$
 \mathbb E\sup_{x\in I,\,z\in J}|Z(B;x,z)|\le C_\epsilon\ell^\epsilon g
                                                                  \tag{G}
$$
para todo $\epsilon>0$. Aquí $I,J$ son celdas deterministas de ancho $\le w_r$ y distancia de centros $H\lambda+O_{\log}(w_r)$, en la ley de las solas filas de $B$. En particular [10, (7), (11)] da (G) con $Z=F_i$, $r=\lceil\ell^{3/2}\rceil$, $g=q_r\ell^{-5/6}$.

En una caja raíz determinista de $M$ filas y duración $T=M\lambda$, la banda empieza tras $f$ filas y quedan $M-H-f$ filas a la derecha. Supónganse ambos márgenes $\ge c_0 M$, con $c_0>0$ fijo. Para la canónica inferior de la raíz, $Z$ sin argumentos denota el puntaje en sus cruces de $B$. Se usa cero en duración nula. Hay un número $z_r(\lambda)$ construido en §3 con la regla y la ley de dos pares ordenados de relojes que satisface
$$
 |z_r(\lambda)|+\mathbb E|Z|\le C_\epsilon\ell^\epsilon g.       \tag{1}
$$
Si $m\le f/2$, $m\ge r\ell^{\gamma'}$ con $\gamma'>0$ fijo, e $Y$ es un test de módulo $\le1$ leído en la canónica y los relojes hasta la fila $f-m$, incluyendo su último corte, vale
$$
 \left|\mathbb E\big[(Z-z_r(\lambda))Y\big]\right|
 \le C_\epsilon\ell^\epsilon g\,s_r/s_m.                        \tag{2}
$$
Para cada $A>0$ fijado **antes** del horizonte de §3,
$$
 |z_r(\lambda)-z_r(\lambda')|
 \le C_{\epsilon,A}\ell^\epsilon g
       \min(1,r^{1/3}|\lambda-\lambda'|/\ell)+C_A\ell^{-A}.       \tag{3}
$$
Se fija en §3 una longitud universal finita, de grado arbitrariamente grande. Para (3) con error $O_A(\ell^{-A})$ se escoge ese grado en función de $A$ y de la cota polinómica del puntaje. Las constantes se permiten uniformemente para el rango polinómico fijado. En (1) no se necesita la separación $m/r$. Los tests no han de ser independientes del resto de la canónica.

### 2. El problema sin la banda y los cruces candidatos

Fijemos $\lambda_0$ con $|\lambda_0-\lambda|\le C_1\ell r^{-1/3}$. Normalmente será $\lambda$. Se suprime $B$ y se adelanta el sufijo en $V_0=H\lambda_0$. En la caja reducida de $M-H$ filas con tiempo $T'=T-V_0$ sean $A(x)$ el libre del prefijo hasta $x$ y $C(x)$ el libre del sufijo desde $x+V_0$ hasta $T$. Es una caja determinista de pendiente
$$
 \theta=T'/(M-H),\qquad |\theta-\lambda|/\ell\le C r^{2/3}/M.
$$
Sea $s$ el último cruce óptimo de $A+C$, entendido en el borde derecho de una meseta con su lado elegido. Por [08, (2)] está a distancia $O_{\log}(w_M)$ del centro $f\theta$ y lejos de ambos extremos físicos salvo fallo de potencia arbitraria. En el caso interior, casi seguramente allí cae $C$ una unidad y el valor máximo es $A(s)+C(s-)$. La marca que cae no es una marca de $A$. Las dos orientaciones crecientes se leen como en [04, §2].

Al reinsertar las filas se maximiza
$$
 A(x)+L_B(x,y+V_0)+C(y).                                         \tag{4}
$$
La canónica escoge el máximo con la entrada más tardía y luego la salida más tardía. En efecto, por el orden de las canónicas o por mínimo y máximo coordenados de los cortes, existe un óptimo con todos los últimos cruces. Después se toma la canónica de la banda. Los límites laterales en $x$ y $y+V_0$ se eligen en ese mismo orden. Con procesos de saltos finitos en compactos se usan los extremos de las mesetas. Las potenciales restricciones de $A,C$ al dominio reducido son inocuas en los cruces verdaderos. Por [08, (2)] en la raíz, salvo fallo de potencia arbitraria,
$$
 |x-y|\le R=\Lambda^2 w_r,\qquad
 |x-f\theta|+|y-f\theta|\le K w_M.                                \tag{5}
$$
En particular $0<x,y<T'$ y $R=o(V_0)$.

Para $w_r\ell^\rho\le U\le w_M\ell^{-\rho}$ con $\rho>0$ pequeño, denotamos por $Z^U$ el cálculo de (4) usando sólo
$$
 |x-s|,\ |y-s|\le U,\qquad |x-y|\le R.
$$
Se usa el mismo desempate. Si el cálculo físico carece de ventana, se define $Z^U=0$. En el cálculo recortado, los dos perfiles sólo intervienen por sus incrementos en esa ventana. Las reglas pueden implementarse determinísticamente con una subdivisión por saltos, dos lados en cada salto y el polígono de restricciones. Si hace falta un desempate en la frontera oblicua se toma el extremo alcanzable con los lados de aproximación admisibles. Casi seguramente no hay pares de saltos distintos a diferencia fija $R$ o $R\pm V_0$ en las respectivas coordenadas. El desempate es consistente en ventanas anidadas si el óptimo mayor está en el interior de la menor.

Para cualquiera de los óptimos, verdadero o recortado, se tiene
$$
 A(x)+C(x)\ge \max(A+C)-K s_r,                                   \tag{6}
$$
fuera de una excepción de potencia arbitraria. En efecto [08, §1] da simultáneamente para $|y-x|\le R$
$$
 L_B(x,y+V_0)=V_0+2\sqrt{H V_0}+\mu_0(y-x)+O_{\log}(s_r),
 \qquad \mu_0=1+\lambda_0^{-1/2}.
$$
Se aplica la cola por malla entera, con el resto cuadrático $O(R^2/(\ell^{3/2}r))=O_{\log}(s_r)$. En el corredor, [07, (MC3)] da
$C(y)-C(x)=-\mu_0(y-x)+O_{\log}(s_r)$, pues la diferencia de tasas es $O(1/s_r)$. Se compara (4) con $x=y=s$ en los lados del máximo, disponibles también en cada ventana. Los cambios de una unidad no afectan la cota.

#### Lista de celdas y retorno

Sea $\mathcal L$ la lista de celdas deterministas de ancho $w_r$ del corredor en que se cumple (6) en algún punto. Se puede agrandar el corredor por $K w_M$ con cualquier potencia fija. Entonces
$$
 \mathbb E|\mathcal L|^p\le K_p\qquad (p\text{ entero fijo}).        \tag{7}
$$
Si $M/r$ es polilogarítmico con potencia fija suficiente, basta el largo del corredor. En otro caso agrupamos las celdas consecutivas en piezas de largo $l=w_r\lceil\Lambda^b\rceil$, con $b$ grande fijo, $l\le w_M$. Una pieza candidata tiene máximo a distancia a lo sumo $K s_r$ del global. En sus dos vecinas, la diferencia de los totales de saltos de $A$ es $\le K_1\sqrt l$ y la suma comparable con $l$ por (MC3). La potencia de $K_1$ puede fijarse independientemente de $b$ para $l\le w_M$, pues se usan subintervalos del mismo corredor. Las vecinas caben en la caja reducida. Como en [01, §2] se transfieren al primer vecino $\lceil 2K s_r\rceil+2$ saltos del segundo en las listas uniformes de [08, §4]. Se eleva el perfil en la pieza central conservando el piso. El cociente de masas binomiales se acota por abajo uniformemente si $b$ es suficientemente grande. Para cualquier número fijo de índices en una misma clase módulo ocho se hacen estas operaciones a la vez. En la imagen se localiza una de las piezas a distancia a lo sumo uno del máximo, se retiran las de distancia hasta tres de ese máximo y se repite. Se localizan así todas salvo multiplicidad acotada en función del número de índices. Para índices fijos el cambio es inyectivo en las listas ampliadas. Sumando los pesos se acotan los momentos factoriales por clase. Se subdivide de nuevo al tamaño $w_r$. Los fallos se pagan con la longitud polinómica del corredor. Esto prueba (7).

Sea $\mathcal R(a)$ la existencia de un cruce del corte $f$ en la caja reducida a distancia $\ge a$ de $s$, de déficit $\le u=K s_r$ con el polilogaritmo de (6). Para $w_r\ell^\delta\le a\le w_m$ y $\delta>0$ fijo,
$$
 \Pr(\mathcal R(a))\le K s_r/\sqrt a+O_A(\ell^{-A}).               \tag{8}
$$
Basta [08, (4)] en el corte $f$ con escala $h\asymp (a/\ell)^{3/2}$, ajustada por constantes, y peso uno. Los márgenes son $\gtrsim M$, $w_h\asymp a$ y $s_h\asymp \sqrt a$. La misma cota vale hasta $a\le w_M$ por este argumento.

Sea $\mathcal E$ la sigma álgebra de las caras completas, sin $B$. En cada celda de (7) hay $O_{\log}(1)$ vecinas posibles para $y$, y para cada par el módulo del puntaje se domina por el supremo de (G) sobre celdas deterministas. La banda es independiente de $\mathcal E$. Así, para todo evento $W\in\mathcal E$,
$$
 \mathbb E\!\left[{\bf1}_W(|Z|+|Z^U|)\right]
 \le C_\epsilon\ell^\epsilon g\,\Pr(W)+O_A(\ell^{-A}).             \tag{9}
$$
En efecto antes de tomar esperanza se descartan los fallos de (5)–(7) y las listas de cardinal mayor que $\ell^{\epsilon/3}$ usando los momentos de todos los órdenes. Se domina en el suceso restante y se retiran todas las condiciones que lean $B$ antes de usar (G). La misma prueba da (9) para un número logarítmico de radios deterministas con supremo. Si $Z\ne Z^U$, fuera de las excepciones se tiene $\mathcal R(U/2)$ porque ambos cruces verdaderos habrían quedado estrictamente dentro de la ventana si $|x-s|<U/2$. En particular se puede insertar este evento en el lado derecho de (9) para $|Z-Z^U|$.
### 3. La ley de referencia

En dos semiejes independientes se toman pares $(P,Q)$ de procesos de Poisson de tasa $\mu=1+\lambda^{-1/2}$ desde cero, transformados con la función armónica
$$
 h(P,Q)=P-Q+1
$$
en el orden débil $P\ge Q$, matando al primer cruce. La densidad en una ventana $[0,U]$ respecto de los dos relojes libres es $h(P(U),Q(U)){\bf1}_{P\ge Q\ {\rm en}\ [0,U]}$. En efecto el proceso detenido de la brecha más uno es una martingala de media uno, por la igualdad de tasas, y es cero al ser matado. Se definen dos caras en torno a cero, tomando $A(0)=C(0-)=0$, $C(0)=-1$. Las relaciones en tiempo creciente desde cero son
$$
 \begin{array}{ll}
 P^-(u)=A(0)-A((-u)-), & Q^-(u)=C((-u)-)-C(0-),\\
 P^+(u)=C(0)-C(u),     & Q^+(u)=A(u)-A(0).
 \end{array}                                                      \tag{10}
$$
En $u=0$ se parte de los valores cero, respetando el lado correspondiente. El máximo de $A+C$ es cero, su último cruce está en $0-$. Se añade una banda $B$ independiente. Se calcula (4) en $[-U,U]^2$, conservando $|x-y|\le R$, con $s=0$. Escribimos $\mathbb E_\infty$ para esta ley y $Z^U$ para el resultado.

Fijemos $U_\infty=\ell^N$ con $N$ suficientemente grande para todas las cajas consideradas. Definimos
$$
 z_{r,\lambda_0}(\lambda)=\mathbb E_\infty Z^{U_\infty},
 \qquad z_r(\lambda)=z_{r,\lambda}(\lambda).
$$
Probaremos (2) también con $z_{r,\lambda_0}(\lambda)$ para todo traslado admitido en §2.

#### Momentos y retorno en la ley de referencia

Se tienen, para $w_r\le U\le U'\le U_\infty$,
$$
 \mathbb E_\infty |Z^U|\le C_\epsilon\ell^\epsilon g,\qquad
 \mathbb E_\infty |Z^{U'}-Z^U|\le
 C_\epsilon\ell^\epsilon g\,s_r/\sqrt U .                        \tag{11}
$$
La segunda desigualdad para $U\le4R$ usa la primera y absorbe un logaritmo. Para probarlas, los incrementos de cada reloj hasta $U_\infty$ se apartan de $\mu$ veces la longitud $u$ en $\le K(1+\sqrt u)$, salvo fallo de potencia arbitraria, por Chernoff en malla, monotonía y el segundo momento polinómico de la densidad armónica. La concentración en $B$ se usa en toda la ventana por unión polinómica. Se deduce (6) como en §2, pues $|\mu-\mu_0|\le C/s_r$. En la malla de paso $w_r$ el valor de la brecha $h$ en la punta inicial de toda celda candidata es por tanto $\le K s_r$.

Para la brecha estricta, que es un paseo simétrico continuo en tiempo transformado por $h$, la probabilidad de ir de $d\ge1$ a $e\ge1$ en duración $u>0$ es
$$
 \frac ed\frac2\pi\int_0^\pi e^{-2\mu u(1-\cos t)}
                         \sin(dt)\sin(et)\,dt
 \ \le\ C e^2(1+u)^{-3/2}.
$$
Se obtiene por reflexión en cero del paseo libre e inversión de su función característica. La cota usa $1-\cos t\ge 2t^2/\pi^2$ y $|\sin(kt)|\le k t$. Tras $j$ pasos de malla la probabilidad de brecha $\le K s_r$, desde cualquier estado, es a lo sumo $\min(1,K' j^{-3/2})$ para $j\ge1$. La suma desde $j\ge U/(3w_r)$ es $\le K''s_r/\sqrt U$ para $U\ge4R$. Iterando la propiedad de Markov en tiempos ordenados y sumando los incrementos de índices se obtienen momentos polilogarítmicos de todo orden para la cuenta de las celdas. Se repite la prueba de (9) en la banda independiente. El cambio del óptimo exige una celda candidata con $|x|\ge U-R$ en la ventana mayor. Esto da (11).

#### Densidad de un prefijo de dos puentes

Un par de puentes de Poisson desde $(0,0)$ hasta $(a,b)$ en tiempo $V$ con $a\ge b$, condicionado a orden débil, se compara en $[0,U]$ con la ley armónica de (10). Suponemos $U,V$ crecientes como potencia, $U\le V\ell^{-\rho}$ y
$$
 |a-\mu V|+|b-\mu V|\le K\sqrt V.
$$
En prefijos con extremo $(i,j)$ a distancia $\le K'\sqrt U$ de $(\mu U,\mu U)$ la densidad es
$$
 1+O_{\log}(\sqrt{U/V}).                                         \tag{12}
$$
Las colas excluidas cuestan cualquier potencia eligiendo $K'$ suficiente en ambas leyes. Para la armónica se usa la densidad anterior y para los puentes la concentración binomial y la probabilidad de orden $\ge1/(a+1)$ por reflexión. En efecto la media binomial de la primera coordenada es $a U/V=\mu U+O_{\log}(U/\sqrt V)$ y análogamente para la segunda.

Escribamos $p_t(n)$ para la masa de Poisson de media $\mu t$, $d=i-j+1$, $e=a-b+1$, $z=b-i-1$. El cociente buscado es
$$
 \frac{p_{V-U}(a-i)p_{V-U}(b-j)}{p_V(a)p_V(b)}
 \frac{1-\prod_{l=1}^d(z+l)/(z+e+l)}{d e/(a+1)}.
$$
El producto se obtiene por reflexión de los dos procesos desplazando la coordenada superior una unidad para usar orden estricto. En la ventana total la probabilidad de orden es $e/(a+1)$. Para $U/V$ pequeño todos los argumentos son no negativos. Cada cociente de masas en el primer factor es $1+O_{\log}(\sqrt{U/V})$ por Stirling, pues los desplazamientos centrados cambian en $O_{\log}(\sqrt U)$, con términos de resto $O_{\log}(V^{-1/2})$. Para el numerador de la segunda fracción, la suma de $e/(z+e+l)$ es $de/(\mu(V-U))$ con error relativo $O_{\log}(V^{-1/2})$. El error cuadrático en esa suma aporta error relativo $O_{\log}(\sqrt{U/V})$, incluso si alguna de las dos brechas es uno. Queda (12).

Sean ahora dos pares independientes de estos puentes con datos admisibles, las caras construidas por (10) y la banda independiente. Se denota su esperanza por $\mathbb E_{\rm p}$. Para $V\ge w_r\ell^{3\rho}$, $U_*=V\ell^{-\rho}$,
$$
 \left|\mathbb E_{\rm p} Z^{U_*}- z_{r,\lambda_0}(\lambda)\right|
 \le C_{\epsilon,\rho}\ell^{\epsilon+\rho/2}g\,s_r/\sqrt V.        \tag{13}
$$
En efecto se empieza en $U_0=w_r\ell^\rho$ y se duplica el radio hasta $U_*$ truncando el último paso. Para el término inicial se usa (12) a radio $U_0$ y la primera de (11). Para cada diferencia se usa (12) en el radio mayor y la segunda de (11) en el menor. El precio es $O_{\log}(\ell^{\epsilon/2} g\,s_r/\sqrt V)$ por diferencia. El radio final se compara con $U_\infty$ por (11). Se paga cualquier excepción por el tope polinómico de la regla. Esta suma usa independencia de la banda bajo ambas leyes e invariancia por traslación. En particular no se reemplaza una probabilidad de fallo por una cota para un producto de variables dependientes.
### 4. Lo que se revela en la caja reducida

Tomamos $w_r\ell^{3\rho}\le V\le w_m\ell^{-\rho}$, con $\rho$ suficientemente pequeño frente a $\gamma'$. Se usa la inversión de [04, §3] en las dos caras de la caja reducida. Sea $\mathcal D_V$ el dato de los relojes expulsados, los terminales intermedios, los perfiles $A,C$ en el exterior de $(s-V,s+V)$, su altura en ambos lados de $s$, el tiempo $s$ y los relojes de las caras fuera del intervalo físico usado por la caja reducida en cada una. Es el exterior de $[0,T']$ en la cara izquierda y el exterior de $[V_0,T]$ en la derecha, en tiempos originales. Se incluyen las banderas de falta de espacio, en cuyo caso se revelan las caras completas sólo si no hay espacio para **ninguno** de los radios. Para evitar cualquier ambigüedad se descarta desde el inicio el evento de falta de espacio para el mayor radio, de probabilidad de potencia arbitraria, medible en $s$. En las restantes realizaciones $\mathcal D_W\subset\mathcal D_V$ si $W\ge V$. La banda es independiente de todos estos datos.

Se marca la caída de $C$ en $s$ en la densidad de tiempos de salto, como en [04, §3]. Aparte del orden respecto de los pisos en cada cara, la condición de último máximo sólo exige los dos órdenes débiles de (10) en el interior, pues la unidad en $C$ reserva la desigualdad estricta a la derecha. La parte exterior de esa condición está decidida. Los dos semiejes hasta $V$ son por tanto dos pares de puentes independientes condicionados a sus órdenes y pisos. La operación de fijar $s$ con la caída marcada no pondera los puentes por la longitud de una meseta. En efecto para cada realización con el máximo interior hay una única caída elegible y se integra su tiempo con medida de Lebesgue. La inversión es biyectiva y preserva la densidad de tiempos y la medida de conteo de los terminales, como se demuestra en [04, §3].

Decimos que $V$ es bueno si se cumplen los siguientes tests de $\mathcal D_V$.

1. Las cuatro puntas de los incrementos a distancia $V$ satisfacen las hipótesis de (12). Se fijan polilogaritmos suficientemente grandes. Esto falla con probabilidad de potencia arbitraria por (MC3), pues
$$
 \sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|
 \le C m^{1/3}r^{2/3}/M\le C .
$$
2. Las cuerdas en ambos lados de cada primera línea están al menos $\Lambda^{C_2}\sqrt V$ encima de los pisos respectivos, con $C_2$ grande fijo. Se usan las alturas en los lados correctos de la caída. Al retirar los pisos en estos datos se cambia la ley condicional en variación total de orden menor que cualquier potencia. En efecto por Chernoff y malla, los cuatro puentes ordinarios se apartan de sus cuerdas en menos de esa cantidad con ese error. Los dos condicionamientos de orden cuestan como mucho un factor polinómico por la fórmula de §3.
3. Se cumple (F) de [04, §3] para el prefijo de $f$ filas hasta $l=f-m$ con el radio temporal $V$. Se toma $B_V=K\sqrt V$ dominando la desviación de cuerda en (MC3). Cuando $Y$ sólo usa relojes se puede conservar el mismo test.

Por [04, §3] si se cumple el último test y la realización es regular, todos los relojes hasta $l$ y el prefijo canónico hasta el corte $l$ son los mismos para **cualquier** salida de $A$ en $[s-V,s+V]$. En detalle, se puede retirar del ínfimo de inversión de $A_l$ toda esa ventana. En el test de cruce óptimo desde $l$ mediante
$$
 A_l(z)+L_{R_{l+1:f}}(z,u)=A(u),\qquad z\le u\le x
$$
también se retira la ventana por la desigualdad estricta de (F) y no expansividad, para cualquier salida $x$ en ella. El conjunto de posibilidades de $z$ así determinado fija el último cruce de $l$ y sus lados. Se invierten las filas anteriores y se aplica herencia. Por tanto hay un $Y_V$ legible en $\mathcal D_V$, $|Y_V|\le1$, que coincide con $Y$ si la entrada en $B$ está en esa ventana y se cumple la regularidad en el test. Se puede construir evaluando el test en el prefijo recuperado con salida $s-$, y tomando cero ante cualquier dato inválido. Las marcas de las primeras $l$ filas en $[T',T]$ también fueron reveladas. No se condicionan los puentes a la regularidad interior.

#### Fallo de los tests y retorno conjunto

Sea $\mathcal B_V$ el evento de que el radio no sea bueno. Salvo sucesos de potencia arbitraria está contenido en la unión de:
* una brecha de primera a segunda línea de alguna cara $\le K\sqrt V$ en $s$, por (MC3) si falla la separación de pisos,
* dos cadenas en la caja reducida de déficit $\le b_V=K\sqrt V$ disjuntas en marcas en el tercio medio de las $m$ filas antes del corte $f$.

La segunda implicación es la construcción de la fila duplicada de [04, §3] en el fallo de (F). En esa construcción se pegan ambas cadenas con un sufijo desde algún $u$ de la ventana. La pérdida $L^\circ-A(u)-C(u)$ relativa al libre reducido es $\le K\sqrt V$ por (MC3) y cancelación de tasas. El testigo no usa $B$.

Para todo radio admitido se tiene
$$
 \Pr(\mathcal B_V)\le K\sqrt V/s_m+O_A(\ell^{-A}).                 \tag{14}
$$
Para la brecha basta redondear $s$ en el corredor de largo $K w_M$ a la malla de paso $V$, usar (MC3) y la repulsión cúbica de [07, §3] en cada punta. El costo es $K(w_M/V)(\sqrt V/s_M)^3=K\sqrt V/s_M$. En el segundo caso por [08, §§2–4] hay una rival de la canónica separada en un corte de una malla de $O_{\log}(1)$ cortes en el tercio, a escala comparable con $m$. Los déficits cumplen $b_V/s_m\le K\ell^{-\rho/2}$. El costo por (4) de esa nota prueba (14).

Más precisamente para $w_r\ell^\delta\le a\le w_m$, con $\delta>0$ fijo,
$$
 \Pr(\mathcal B_V,\mathcal R(a))
 \le K\frac{s_r}{s_m}\left(1+\frac{\sqrt V}{\sqrt a}\right)
         +O_A(\ell^{-A}).                                         \tag{15}
$$
Si es pequeña la brecha en una de las caras, se aplica [08, (4)] en el propio corte $f$ a escala $h\asymp(a/\ell)^{3/2}$. El costo canónico es el indicador de esa brecha pequeña, que se lee en los relojes de esa cara y en el cruce conservado $s$. Su esperanza es $\le K\sqrt V/s_M$ por la prueba de (14). Se obtiene el segundo sumando.

Para el testigo de disjunción se usa la prueba de [04, (R3)], aquí sin la fila privada. En la rival de retorno, de déficit $\le u=K s_r$, se toman la última marca común con la canónica en las filas $\le f$ y la primera en las filas $>f$, con extremos ficticios admitidos. Si alguna queda a más de $m/100$ filas del corte, existe un bloque de altura comparable con $m$ y a distancia comparable de $f$ sin marcas comunes. Se usa [08, §§2–4] con déficit $u$ en una malla en ese bloque, olvidando el otro testigo. Hay espacio por los dos márgenes, reduciendo la constante $1/100$ según $c_0$ si es necesario. Se obtiene costo $K s_r/s_m$. Si ambas están cerca, en la vecindad de ese radio se lee la posibilidad de sustituir el arco entre dos marcas canónicas con pérdida $\le u$ y cruce a distancia al menos $a$ de $s$. El propio $s$ es la primera marca canónica tras $f$ con el lado de corte y se ve en la vecindad por la segunda ancla. Se aceptan cualesquiera anclas allí. Este test es necesario porque el déficit de la sustitución es a lo sumo el total, y es suficiente para $\mathcal R(a)$ por prolongación canónica. En la malla del tercio de las $m$ filas se cobra este indicador en la cara que contiene la vecindad. Se usa [08, (4)] con déficit $b_V$ y media del indicador a lo sumo la de (8). Esto da $K(\sqrt V/s_m)(s_r/\sqrt a)$ y termina (15). En particular no se ha multiplicado por independencia una cota de retorno y otra de disjunción.
### 5. Selección del radio y conclusión

Entre $V_{\rm min}=w_r\ell^{3\rho}$ y $V_{\rm max}=w_m\ell^{-\rho}$ tomamos una malla por factores $\le\ell^\rho$, de longitud acotada según $\rho$ y el grado polinómico de las alturas. Puede hacerse con $\rho<\gamma'/10$. Se elige el mayor radio bueno. El indicador $I_V$ de su elección es medible en $\mathcal D_V$ por anidamiento. Si ninguno es bueno, (9), la primera cota de (11) y (14) en el radio mínimo pagan una contribución a (2) de a lo sumo
$$
 C_{\epsilon',\rho}\ell^{\epsilon'+3\rho/2}g\,s_r/s_m
$$
más el error arbitrario. Esto vale con $z=z_{r,\lambda_0}(\lambda)$.

Para cada radio elegido sustituimos
$$
 I_V (Z-z)Y\quad\text{por}\quad I_V (Z^{U_*}-z)Y_V,
 \qquad U_*=V\ell^{-\rho}.
$$
En regularidad el cambio sólo es necesario si el cruce verdadero sale de $|x-s|<U_*/2$, lo cual implica $\mathcal R(U_*/2)$. En el radio mayor el costo por (8), (9), (11) es $\le C\ell^{\epsilon'}g\,s_r/\sqrt{U_*}$. En los otros radios se exige además $\mathcal B_W$ para el siguiente $W\le V\ell^\rho$. Por (15), (9), (11) cuesta $\le C\ell^{\epsilon'}g(s_r/s_m)(1+\sqrt{W/U_*})$. Se puede usar $\delta=\rho$ en las exigencias de (8) y (15). Ambas expresiones son $\le C\ell^{\epsilon'+\rho}g\,s_r/s_m$ con pérdidas logarítmicas absorbibles.

En el término restante se condiciona a $\mathcal D_V$ fijando $I_V Y_V$. Los pisos de los dos pares se pueden retirar en los datos buenos y se aplica (13). La cota es
$$
 C_{\epsilon',\rho}\ell^{\epsilon'+\rho/2}g\,
             (s_r/\sqrt V)\,\mathbb E I_V +O_A(\ell^{-A}).
$$
En la escala máxima se usa $\mathbb E I_V\le1$. En las demás se usa $\mathbb E I_V\le K\sqrt W/s_m+O_A(\ell^{-A})$ por (14). Sumando con $\rho,\epsilon'$ suficientemente pequeños en función de $\epsilon$, resulta (2). La cota (1) viene de (9) y (11). La elección del radio no utilizó la banda, ni el suceso de que los cruces del óptimo verdadero queden cerca del cruce reducido.

### 6. Variación de la media con la pendiente

Primero, para una misma $\lambda$ se pueden cambiar entre sí los traslados admitidos de §2 con error $O_A(\ell^{-A})$. En efecto se aplica (2), con $Y=1$, al mismo puntaje en el centro de una caja auxiliar determinista de altura $\lceil\ell^B\rceil$ con $m$ una fracción pequeña de esa altura. Se elige $B$ de modo que $g s_r/s_m$ sea menor que $\ell^{-A-2}$ y se usa $U_\infty$ mayor que $w_{\lceil\ell^B\rceil}$, sin variar la regla del puntaje ni su ancho $R$ entre las comparaciones. Las constantes en los logaritmos geométricos se adaptan a $B$. La potencia dos de $\Lambda$ en $R$ cubre (5) porque [08, (2)] allí sólo exige $O_A(\sqrt\Lambda)$ más una constante. La banda y la ley de referencia no cambian con la caja auxiliar. Si se usa otro horizonte todavía mayor, (11) controla el cambio.

Sea $\Delta=|\lambda-\lambda'|/\ell$. Para $r^{1/3}\Delta\ge 1$ basta (1). Si $r^{1/3}\Delta<1$ se toma un único traslado, por ejemplo $\lambda_0=\lambda$. En la ley de §3 sólo se cambia la tasa $\mu$ de los cuatro relojes en (10), pues la banda sigue teniendo tasa uno. En una ventana de radio $U$ el cociente de densidades es el usual de Poisson
$$
 \exp(-4(\mu'-\mu)U)\,(\mu'/\mu)^{N_U},
$$
donde $N_U$ es la suma de sus cuatro cuentas. Se cancelan los factores armónicos. En ambas leyes, fuera de una excepción de potencia arbitraria, $N_U$ está a distancia polilogarítmica en unidades $\sqrt U$ de su centro de Poisson. Como $|\mu'-\mu|\le C\Delta/\sqrt\ell$, si $\sqrt{U/\ell}\,\Delta\le\ell^{-\delta}$ el cociente difiere de uno en $\le K\sqrt{U/\ell}\,\Delta$ en ese rango, por desarrollo del logaritmo. En otro caso se usa la cota por suma de módulos con pérdida $\ell^\delta\sqrt{U/\ell}\,\Delta\ge1$.

Se telescopa desde $w_r$ hasta $U_\infty$ por duplicación. Al primer término se aplica la primera desigualdad de (11). A cada diferencia se aplica la segunda, en ambas leyes si se usó la cota trivial. Cada precio es así
$$
 \le C_{\epsilon',\delta}\ell^{\epsilon'+\delta}
                  g(s_r/\sqrt\ell)\,\Delta+O_A(\ell^{-A}).
$$
El número de precios es logarítmico. Cambiando el traslado de vuelta y ajustando potencias se obtiene (3).

**Aplicación a [10].** Con $Z=F_i$, $r=\lceil\ell^{3/2}\rceil$ y $g=q_r\ell^{-5/6}$, escribimos $\mu_r(\lambda)=z_r(\lambda)$. El centro
$$
 v_1(\lambda)=v(\lambda)+\mu_r(\lambda)/r                           \tag{16}
$$
es positivo para $\ell$ grande, pues $\kappa>0$ por [03, (13)] y $\ell|\mu_r|/r\le C_\epsilon\ell^{-5/6+\epsilon}$. Cumple [10, (V)] con $\xi=1$ por (3) y el módulo de $v$. En (2) basta tomar $m=\lceil\ell^2\rceil$ para obtener error $C_\epsilon\ell^\epsilon q_r/\ell$ por bloque. En esta elección $s_r/s_m\asymp\ell^{-1/6}$. El uso directo de una única ventana de puentes y un único radio de prefijo en [09] habría pagado por separado varias raíces de cocientes de escalas. Las dos sumas de diferencias y la selección del prefijo evitan esa pérdida.

---

<a id="capitulo-13"></a>

## [13] Sumas simultáneas de puntajes locales sobre la canónica

**13 de diciembre de 2026.** Se combinan [12, (1)–(3)] y la transferencia (TRm) de [02, §2] en la versión de tres brazos de [07]. El objetivo es un control simultáneo de la suma con signo. El término de potencia $2/3$ refleja el módulo en la pendiente de la media. En la derivada de Taylor se separan todos los retardos diádicos. El uso de un único retardo y de una cota por la suma de los módulos llevaría a una potencia mayor.

### 1. Teorema

En las ventanas polinómicas de [08] sean $Z_i$ puntajes de la misma regla en bloques consecutivos de tamaño $r$, $r\ge\ell^\gamma$ para $\gamma>0$ fijo. Todos los parámetros del puntaje, incluidas las truncaciones, son deterministas. Se permite una familia de tamaño polinómico de reglas con constantes uniformes. En cada bloque se lee solamente la canónica y los relojes en las $3r$ filas que resultan de añadir $r$ filas a cada lado. La lectura de la canónica usa las marcas recogidas allí o sus cortes interiores determinables desde esas marcas. Por herencia se conserva al restringir y al coincidir con otra canónica en un tramo que contenga esas filas. Se usa la convención local incluso si faltan marcas para determinar algún corte. Se exige que el puntaje sea invariante por traslación, independiente de la pendiente, y que cumpla [12, (G)] para la banda de $9r$ centrada en el bloque. Se suponen medibles los supremos de las sumas en celdas. Sean $g,L$ entre potencias fijas de $\ell$ y $\ell^{-1}$ con
$$
 0<g\le L,\qquad |Z_i|\le L.
$$
Usamos el $z_r(\lambda)$ de [12] con horizonte suficientemente grande para que el error aditivo de (3) sea despreciable después de cualquier suma considerada. Más precisamente se toma una potencia $A$ mayor que diez veces la suma de los grados polinómicos de la ventana, del tope y de $1/g$, más diez. La definición de la media no depende de los exponentes de pérdida ni de excepción de este teorema.

Para todo $\epsilon>0$, simultáneamente en todas las cajas de pendiente $\lambda$ comparable con $\ell$, en todos los inicios de bloque y todas las tiras de $n$ bloques consecutivos cuyos $3r$ de lectura están dentro de la caja,
$$
 \boxed{\ 
 \left|\sum_{i=1}^n(Z_i-z_r(\lambda))\right|
       \le C_\epsilon\ell^\epsilon
                \big(L+\sqrt{ngL}+n^{2/3}g\big).
 \ }                                                               \tag{1}
$$
Como en [08], simultáneo significa con fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes. Si se necesita un mínimo en tiempo para una restricción, las ventanas se amplían por un factor fijo.

### 2. Ganancia en media a la altura ya controlada

Escribimos
$$
 B(n)=n^\tau L+\sqrt{n g L}+n^{2/3}g,\qquad 0<\tau<1/10.
$$
Supongamos que (1) con lado derecho $C\ell^\eta B(n)$ vale simultáneamente para $n\le n_0$, con $\eta>0$ pequeño. En una caja **determinista** de altura $M$ supongamos que la tira de $n\le n_0$ bloques tiene márgenes $\ge c_0 M$ a cada lado, $c_0>0$ fijo, y $n\ge\ell^d$ para un $d>0$ fijo. Entonces
$$
 \mathbb E\left|\sum_{i=1}^n(Z_i-z_r(\lambda))\right|
           \le C'\ell^{3\eta/4}B(n).                             \tag{2}
$$
El crecimiento de $n$ permite la banda de $9r$ de [12] con márgenes de proporción fija.

Para la prueba ponemos $X_i=Z_i-z_r(\lambda)$ y $P_j=\sum_{i\le j}X_i$, con suma cero antes de empezar. Por [12, (1)] y $|z_r|\le L$ se tiene para todo $\alpha>0$
$$
 \mathbb E|X_i|\le C_\alpha\ell^\alpha g,\qquad
 \mathbb E X_i^2\le 2C_\alpha\ell^\alpha Lg .
$$
Con $a=\ell^{2\eta/3}B(n)$, $\Phi(x)=\sqrt{a^2+x^2}$, Taylor da
$$
 \mathbb E|P_n|\le a+\sum_{i=1}^n\mathbb E[X_i\Phi'(P_{i-1})]
                         +C_\alpha \ell^\alpha n Lg/a.
$$
Se escribe la derivada como suma sobre $k=1,2,4,\ldots$, $k<n$, de
$$
 T_{i,k}=\Phi'(P_{i-k})-\Phi'(P_{i-2k}),
$$
pues $\Phi'(0)=0$. Si no hay términos la derivada es cero. Por el control simultáneo anterior y $\|\Phi''\|_\infty\le1/a$, se puede recortar $T_{i,k}$ en módulo $C\ell^\eta B(k)/a$ con error de potencia arbitraria en la esperanza final. El recorte es determinista, sin indicar el evento simultáneo, y puede incluir también la cota dos.

Para $k\ge\ell^\delta$ con $\delta>0$ pequeño, el test recortado se lee en el prefijo requerido por [12, (2)] con $m=\lfloor c_1kr\rfloor$ para una constante $c_1>0$ suficientemente pequeña según $c_0$. En efecto el último bloque usado se amplía en $r$, la banda nueva en $4r$, y $kr\le nr\le M$. Se cumplen $m\le f/2$, $m\ge r\ell^{\delta/2}$ y los márgenes. La contribución absoluta por producto es a lo sumo
$$
 C_\alpha'\ell^{\eta+\alpha}g\, k^{-1/3} B(k)/a
$$
más la excepción. En los retardos menores se usa la primera media de $|X_i|$, que da la misma cota con factor adicional $\ell^{\delta/3}$. Por la elección de $\tau$,
$$
 ng\sum_{k\ {\rm diádico},\,k<n}k^{-1/3}B(k)
 \le C_\tau ng \big(L+n^{1/6}\sqrt{gL}+n^{1/3}g\big)
 \le C_\tau' B(n)^2.
$$
El producto cruzado es precisamente $n^{2/3}g\sqrt{ngL}$. Tomando $\delta,\alpha<\eta/20$ se obtiene (2). Los tests tienen el alcance de prefijo sólo después de separar los retardos. El evento que justifica los topes puede depender del futuro.

#### Extremos en celdas

En la misma geometría, para dos celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}
 \left|\sum_{i=1}^n (Z_i(x,y)-z_r(\lambda_0))\right|
       \le C''\ell^{4\eta/5}B(n).                                \tag{3}
$$
Se usa [02, §2, (TRm)] con [07, (B3)] como en [08, §5, prueba de (6)]. Se recorta un total de a lo sumo $c_0 M/4$ filas en cada borde, de modo que el soporte de lectura sigue estrictamente dentro, y los márgenes de los bloques son aún una fracción fija. La cantidad transferida es el módulo de la suma con el mismo centro en todas las restricciones. Al encontrar una geodésica de vértices en ambos bordes la canónica coincide en la tira. En el fallo de un borde se recorta conservando la tira. Así se cumple la condición de localidad para la recursión, con cota polinómica $2nL$. En los vértices de cada recorte se tiene una caja determinista con pendiente $\lambda'$ de diferencia relativa $O_{\log}(M^{-1/3})$ respecto de $\lambda_0$. Por [12, (3)] el cambio de centro es
$$
 \le C_\alpha\ell^\alpha K\,n g (r/M)^{1/3}+O(n\ell^{-A})
       \le C_\alpha'\ell^\alpha K\,B(n).
$$
Se toma $\alpha<\eta/10$. El factor polilogarítmico de la recursión sobre (2) se absorbe en (3). La prueba no ha evaluado (2) condicionalmente a unos extremos elegidos.
### 3. Ganancia simultánea a la altura siguiente

Fijados $\eta<\epsilon/3$ y $\tau<\epsilon/(3(P+1))$ con $P$ un grado que domina el número de filas, elegimos $0<d<\eta/100$. La hipótesis de §2 vale para tiras de $n\le\ell^{3d}$ por la cota $2nL$. Desde una altura de inducción $n_0\ge\lfloor\ell^{3d}\rfloor$ se pasa a $n_0<n\le\ell^d n_0$ con la misma potencia $\eta$. Se redondean las alturas. Hay un número acotado de pasos. Las constantes y los compactos de pendiente se pueden ampliar por factores fijos en el uso de las bandas anteriores.

Partimos la tira en $b=\lceil 2\ell^d\rceil$ grupos de números de bloques $n_j$ equilibrados, de modo que $\ell^d\le n_j\le n_0$. Los grupos primero y último se pagan por la hipótesis simultánea en la propia raíz, a costo
$$
 O(\ell^\eta b^{-\tau} B(n))=o(\ell^\eta B(n)),
$$
pues $B(n_j)\le C b^{-\tau}B(n)$. Para el grupo $j$ interior usamos como caja las filas de los tres grupos $j-1,j,j+1$, de altura $M_j\asymp n_j r$, entre los cortes de la canónica madre. Así toda la lectura se conserva. La partición se usa para tiras en cualquier lugar de una caja, no sólo en su centro.

Se redondea el tiempo de entrada de la canónica madre a la tira a un entero $u$ y su pendiente global a una malla de paso $\ell^{-P-3}$, de valor $\lambda_0$. Dados esos dos datos y las filas, por [08, (2)] las entradas de la caja de tres grupos están en una ventana determinista de radio $K w_{nr}$ centrada en el tiempo lineal predicho desde $u$. Al principio se admite error de una unidad. La duración difiere de $M_j\lambda_0$ en $\le K w_{M_j}$. Por tanto para cada grupo se usan $\le K b^{2/3}$ pares deterministas de celdas de ancho $w_{M_j}$ como en (3). Se cubre primero la entrada y después las salidas compatibles con esa celda inicial. La diferencia del centro para la pendiente redondeada en la suma de todos los grupos es $o(\ell^\eta B(n))$ por [12, (3)] y el paso de malla, pues $r\le\ell^P$. Si se permite un grado mayor en los parámetros temporales se aumenta el grado de la malla.

En cada grupo interior tomamos el máximo de los supremos de (3) para esos pares, recortado en
$C_2\ell^\eta B(n_j)$ con $C_2$ suficientemente grande. Esta variable $W_j$ depende sólo de los relojes de los tres grupos para los datos redondeados fijos. Domina el módulo de la suma del grupo con centro redondeado en los cortes verdaderos. En efecto, antes de recortar lo hace por las celdas, y el tope lo hace por la hipótesis simultánea en la madre y el pequeño cambio de centro. En una clase módulo tres las variables son independientes. Además,
$$
 \sum_j\mathbb E W_j
 \le K\ell^{4\eta/5} b^{5/3} B(n)=o(\ell^\eta B(n)),\qquad
 0\le W_j\le C_3\ell^\eta b^{-\tau} B(n).
$$
Para cada clase, usando $\mathbb E e^{W_j/R}\le1+(e-1)\mathbb E W_j/R$ con $R$ el último tope común, la probabilidad de superar $\ell^\eta B(n)/6$ es $\le\exp(-c b^\tau)$. Esto admite unión sobre todos los datos redondeados, tiras, reglas y alturas, un número polinómico. Se añaden las excepciones simultáneas ya citadas. Queda el paso inductivo. Como $n^\tau\le\ell^{P\tau}$, se concluye (1).

### 4. Primera aplicación y límite de este argumento

Para $F_i$ de [10, (7)] se tiene $g=q_r\ell^{-5/6}$ y $L=\ell^{\eta_1}q_r$ con $r=\lceil\ell^{3/2}\rceil$. Si se fijó una vez el tope con $\eta_1>0$, se puede usar para (1) un tope menor $\ell^\alpha q_r$, $\alpha>0$ arbitrario, sin cambiar la media más que en el error de [12, (2)] en una caja auxiliar de altura tan grande como se necesite. En esa caja los dos puntajes coinciden por [06, (3)] y [08, (5)] fuera de la excepción arbitraria. La misma igualdad vale simultáneamente en la ventana de interés. Tomando $\alpha$ pequeño, para $n\le C\ell^3/r$,
$$
 \left|\sum_{i=1}^n (F_i-\mu_r(\lambda))\right|
 \le C_\epsilon\ell^\epsilon\big(q_r+\sqrt{n q_r}\big).
$$
En efecto $g\le1$, $n^{1/6}g/\sqrt{q_r}\le C\ell^{-1/3}$. El enunciado general se usará también con puntajes de visitas completas y con incrementos de imponer cortes de [10, (3)]. Para una media del orden de $r/\ell$ y $r$ pequeño, el término $n^{2/3}g$ conduce a la escala $M^{2/3}/\ell$ para $M=nr$, salvo el factor $r^{1/3}$. Hacer pequeño ese factor no quita la fluctuación que puede producir la pendiente. Una mejora posterior tendrá que tratarla explícitamente o evitar la comparación con los mismos relojes.

---

<a id="capitulo-14"></a>

## [14] Separación de un óptimo de visitas y precio del corte sin tope de escala

**13 de diciembre de 2026.** En [10, §2.2] la separación se usaba sólo en tramos de altura hasta $\ell^{9/4-\zeta}$ porque el déficit bruto de las visitas podía superar la fluctuación del libre. Aquí se preservan nueve cruces a la vez. Se usan [08, §§2–4], [07, (B3)] y la versión para puntajes canónicos de [02, §2, (TRm)]. No se requiere [12] ni [13] para el lema geométrico.

### 1. Hipótesis de precisión

En la ventana polinómica de [08] escribimos $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $K$ para polilogaritmos y $\Lambda$ como en esa nota. Las filas son de Poisson independientes de tasa uno. Los tiempos se completan con ambos límites laterales. Las pendientes temporales pertenecen a compactos de $(0,\infty)$ después de dividir por $\ell$, permitiendo ampliaciones por factores fijos. Una propiedad simultánea tiene fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes.

Sea $H_*$ un tope de alturas polinómico. Suponemos que para $\ell\le h\le H_*$, todas las cajas comparables de altura $h$ y todo intervalo $I$ en ellas, vale simultáneamente
$$
 |D_I-|I|v_*(\lambda)|\le K B_h,\qquad
 0\le v_*(\lambda)\le C/\ell,                                  \tag{H}
$$
con $B_h$ determinista, comparable en alturas comparables y tal que para cierto $\chi>0$
$$
 1+q_h(h^{-1/3}+\ell^{-3/2})\le C B_h,\qquad B_h/s_h\le\ell^{-\chi}.
                                                                    \tag{B}
$$
En lo que sigue se puede reducir $\chi$. Se pide el módulo
$$
 \ell|v_*(\lambda)-v_*(\lambda')|\le
 C_\alpha\ell^\alpha (|\lambda-\lambda'|/\ell+\omega),\qquad
 q_h\omega\le C B_h                                               \tag{V}
$$
para cualquier $\alpha>0$. Las pérdidas de potencia de (H) se pueden incluir **en** $B_h$. En alturas hasta $4\ell$ se usa además $D_I\le C_\alpha\ell^\alpha$ en las cajas comparables, simultáneamente. Es consecuencia directa de [06, §2] y [08, (5)] porque $1+h/\ell\le5$. Esto cubre la caja de altura hasta $2h+2$ entre anclas a escala $h<\ell$ y sus dos lados al imponer el cruce, sin exigir que $B_\ell$ sea pequeño. Los argumentos de separación sólo usan (H) para cajas de altura a lo sumo la de la franja estudiada. La altura de una caja madre en la que se lee una canónica libre puede ser mayor.

En una franja de $h$ filas sea $\pi$ la restricción de la canónica de una caja madre de pendiente comparable y $\gamma$ un camino óptimo para las visitas de un intervalo entre sus propios tiempos extremos. Esto incluye las restricciones de cualquier óptimo para las visitas de un intervalo mayor, por sustitución. No se pide pendiente comparable a $\gamma$. Denotamos por $t_j,t'_j$ sus tiempos al cruzar las fronteras de filas de la franja, incluyendo entrada y salida. En una franja $[a+1,b]$ las fronteras se numeran $a,\ldots,b$. El cruce de $\pi$ es el último, incluida la convención lateral. Para $\gamma$ basta cualquier elección admisible.

**Proposición de separación.** Para cada $\eta>0$ suficientemente pequeño según $\chi$, simultáneamente en todas las franjas con $\ell^{19/10}\le h\le H_*$, si las dos cadenas son disjuntas en marcas en la franja, entonces
$$
 \#\{j:\ |t_j-t'_j|\ge \ell^{-\eta} w_h\}\ \ge\ h\ell^{-\eta}.       \tag{1}
$$
Se puede usar cualquier $\eta>0$ mayor debilitando las dos conclusiones. La pérdida de potencia puede ser arbitrariamente pequeña para $\chi$ fijo.

### 2. Dos ensayos en franjas deterministas

#### Dos cadenas disjuntas con ambos extremos localizados

Sea $l$ de orden al menos $\ell^{3/2}$ y $d=\ell^{-\eta}$, $0<\eta<1/10$. En una franja determinista de altura $\asymp l$, fijemos intervalos de entrada y de salida de anchos $\le K d w_l$. La pendiente entre los centros es comparable con $\ell$. La probabilidad de dos cadenas libres, cada una óptima entre sus propios extremos en esos intervalos y disjuntas en marcas, es
$$
 \le K' d^{3/2}+O_A(\ell^{-A}).                                   \tag{2}
$$
Es la versión con pérdida polilogarítmica de [08, (3)]. Para precisar la extensión desde $d$ logarítmico, se usa la comparación cuadrangular para dos cadenas de [07, §2] y el máximo desde un origen común a dos salidas $u\le v$, igual a $X_1(u)+X_1(v)-\min_{[u,v]}(X_1-X_2)$ con longitudes sin escalera. Las dos conexiones originales se pueden ordenar preservando el peso salvo $O(1)$ en las marcas extremas, por la misma construcción de dos tablas separadas de [07, §2]. Las variaciones centradas de los dos libres individuales y del máximo doble, al pasar al par de centros comunes, son $\le K(1+\sqrt d\,s_l)$ por [07, (MC3)] para los anclajes de esa comparación. Aquí se usa la pendiente de los centros y el argumento para mover también la entrada por inversión de tiempo y filas. No es necesario el refinamiento en $\log\Lambda$ de [08, §3]. Así, por Greene, en el par común la brecha estricta es $\le K\sqrt d\,s_l$, ya que $d w_l$ crece como potencia. Se usa la repulsión cúbica de [07, §3]. Las cotas interiores de regularidad sólo ocasionan la excepción arbitraria. No se necesita ninguna versión de (B3) con parámetro de potencia.

#### Una sustitución entre marcas interiores

En una caja determinista de altura $\asymp l$ sean $j$ un corte y $J$ una franja de filas que lo contiene, con márgenes $\ge c l$ desde $J$ hasta ambos bordes. Para la canónica de la caja pedimos dos marcas suyas en $J$ a lados opuestos de $j$, entre las que se pueda sustituir el camino conservando ambas marcas, con pérdida $\le b$, cruzando $j$ a distancia $\ge c' d w_l$ del cruce canónico. La condición sólo lee las marcas de la canónica en $J$ y esos relojes, pues la segunda ancla garantiza que la marca que fija el último cruce está dentro. El candidato se prolonga con la canónica, dando una rival de déficit $\le b$ en toda la caja. Si $b+1\le s_l\ell^{-\chi/2}$ y $\eta<\chi/4$, la probabilidad de la condición, aun para **algún** par de extremos en celdas deterministas de ancho $\le K w_l$ y pendiente comparable entre los centros, es
$$
 \le K\,\frac{b+1}{s_l\sqrt d}+O_A(\ell^{-A}).                     \tag{3}
$$
En efecto a extremos fijos se aplica [08, (4)] con $h'\asymp d^{3/2}l$, $w_{h'}\asymp d w_l$. El cociente requerido decrece como potencia y $h'$ es de altura de potencia. En los recortes que conservan un margen $cl/2$ sigue valiendo la misma estimación. Se aplica [02, §2, (TRm)] al indicador, como en [08, (6)] con [07, (B3)], cubriendo primero las celdas por las de ancho $w_l$. En esa recursión se subdivide con el parámetro **logarítmico** de [07], independientemente de $d$ en el puntaje. Esto termina (3).

### 3. Grupos de ocho tramos

Fijemos una franja madre de $h>\ell^2$ filas y $N=\lceil\Lambda\rceil$. Se divide en $N$ grupos equilibrados de filas. Cada grupo se divide en 19 hijos equilibrados de tamaños comparables con $l=h/(19N)$. Se escogen las fronteras interiores de los hijos pares $2,4,\ldots,18$, una por hijo, obteniendo nueve cortes $j_1<\cdots<j_9$. Se reserva la primera y la última franja hija como márgenes. Las ocho franjas consecutivas entre los cortes tienen alturas $\asymp l$.

Se fija además una referencia lineal de tiempos $a+j\lambda_0$, con índice $j$ desde el inicio de la franja madre. El tiempo $a$ es entero y $\lambda_0$ está en una malla de paso $\ell^{-P-3}$, con $P$ que domina el grado de las alturas. Se permiten en los cruces de $\pi$ y en ambos bordes del grupo ventanas deterministas de radio $K w_h$ alrededor de esta referencia. Para las referencias obtenidas redondeando la entrada de $\pi$ a la franja y la pendiente de su caja madre, se cumple esto en todas las posiciones usadas por [08, (2)] en los prefijos desde la entrada, pues tienen al menos $c l$ filas o son la entrada misma. La potencia logarítmica de las ventanas se fija antes de las uniones.

Supongamos por un momento que, para los nueve cortes elegidos, se tiene
$$
 c_2 d w_l\le |t_{j_i}-t'_{j_i}| < d w_h,\qquad i=1,\ldots,9          \tag{4}
$$
para una constante $c_2>0$ pequeña fija. Reemplacemos en $\gamma$ las ocho franjas entre esos cruces por libres entre los mismos tiempos, sin modificar los cruces. Sea $\Gamma$ el camino que resulta en $[j_1+1,j_9]$. Tiene déficit frente al libre de esa caja de a lo sumo
$$
 b=s_l\ell^{-\chi/2}/2 .                                          \tag{5}
$$
En efecto tanto el tramo completo de $\gamma$ como sus ocho partes tienen pendientes relativas a la pendiente de la madre de $\pi$ iguales a $1+O_{\log}(l^{-1/3})$. Esto se sigue de (4) y de [08, (2)] para las duraciones de $\pi$, pues $w_h/w_l=O(\Lambda^{2/3})$. En el tramo completo el déficit de $\gamma$ es $D_I$ para el intervalo de visitas correspondiente. Se gana por liberación al menos la suma de los ocho $D_{I_i}$, con las exigencias particionadas por filas. Por (H), (V), (B) el déficit restante es $\le K C_\alpha\ell^\alpha B_{\lceil l\rceil}$, que da (5) tomando $\alpha<\chi/4$. No se han exigido visitas en los tramos liberados.

Para cada referencia y cada elección **determinista** de los nueve cortes construimos un evento necesario en el grupo. No se incluye la condición de regularidad ni (H) dentro del evento.

* Si al menos dos de los ocho tramos de $\Gamma$ tienen una marca en común con $\pi$ en su respectiva franja, se toman dos de esas marcas en tramos distintos. Entre ellas hay al menos un corte de (4). Insertar en $\pi$ el trozo de $\Gamma$ entre las marcas tiene pérdida $\le b$, porque insertar el trozo de $\pi$ en $\Gamma$ no puede mejorar su peso en más que su déficit (5). Se conservan las dos marcas, sus lados y el cruce de $\Gamma$ en el corte intermedio. Los cruces de $\pi$ en ambos bordes del grupo están en las ventanas deterministas de la referencia. Así se exige el evento de (3) en la caja del grupo, con $J$ entre el primer y el último corte y uno de los siete interiores como corte del test. Se permite una unión polilogarítmica para las ventanas porque $w_h=O(\Lambda^{2/3}w_l)$. El costo es $\le K\ell^{-\chi/2}d^{-1/2}$ más la excepción arbitraria.
* De lo contrario al menos siete tramos entre los ocho admiten un par de geodésicas disjuntas en marcas, dado por $\Gamma$ y $\pi$. En cada uno de los nueve cortes se cubre la ventana de referencia con $\le K/d$ celdas de ancho $d w_h$ y se elige la de $\pi$. Ampliada en esa misma anchura a cada lado contiene también el cruce de $\Gamma$. Las parejas de celdas tienen pendiente comparable pues $w_h=o(l\ell)$. Para elecciones deterministas las siete exigencias de (2) usan filas disjuntas y son independientes. Se toma la unión en las elecciones de celdas y de los siete tramos. El precio es
$$
 K d^{-9}(K d^{3/2})^7+O_A(\ell^{-A})
     \le K' d^{3/2}+O_A(\ell^{-A}).                              \tag{6}
$$
Las excepciones de (2) se ajustan antes de la unión. No se exige que el mismo par de tiempos sea elegido en los dos tramos contiguos.

La unión de estas dos condiciones es un ensayo que lee sólo los relojes del grupo. Para los nueve cortes fijos su probabilidad es $\le\ell^{-c_3}$ con $c_3>0$ según $\eta,\chi$. En particular no se usó la disjunción original de $\pi,\gamma$ para afirmar la disjunción de los tramos de $\Gamma$.
### 4. Inducción en la proporción de cruces

Sea $d=\ell^{-\eta}$ con $\eta<\min(1/10,\chi/4)$ y sea $p_j=\Lambda^{-16}1000^{-j}$. Para alturas en $[\ell^{19/10},\ell^2 N^j]$ exigimos al menos $p_j h$ cruces con diferencia $\ge d w_h$. El mayor índice que hace falta es $O_P(\log\ell/\log\Lambda)$, de modo que $p_j\ge\ell^{-o(1)}$ uniformemente.

**Inicio.** Si en la banda de alturas $[\ell^{19/10},\ell^2]$ falla la conclusión para $p_0$, hay dos cortes con diferencia $<d w_h$, uno en cada cuarto extremo y a distancia $\asymp h$ del borde más cercano. Por ejemplo se usan los octavos segundos desde cada lado. La caja de $\gamma$ entre ellos tiene pendiente comparable por [08, (2)] para $\pi$ y las dos diferencias. Allí el déficit de $\gamma$ contra su propio libre es $\le C q_h+K B_h$ por (H), menor que $s_h$ con margen de potencia por $q_h/s_h\le C\ell^{-1/6}$ y (B). Se usa [08, §3] dentro de la mitad media de esta subcaja, donde $\gamma,\pi$ son disjuntas en marcas. Hay un corte con separación $\ge c w_h/\Lambda^3$. A distancia entre $h/(2\Lambda^{12})$ y $h/\Lambda^{12}$ hacia la derecha de ese corte, la diferencia cambia en $o(w_h/\Lambda^3)$. En efecto las dos duraciones difieren de la longitud en filas por su pendiente respectiva en a lo sumo $O(\sqrt\Lambda w_h/\Lambda^8)$ por [08, (2)], y las pendientes de las dos cajas difieren relativamente en $O(\sqrt\Lambda\,h^{-1/3})$ por los dos cortes iniciales y la misma cota. El margen de potencia permite aplicar (2) también en estos tamaños. Todo ese conjunto de cortes supera $d w_h$, contradicción.

**Paso.** Para $h>\ell^2$ los 19 hijos de cada grupo de §3 tienen altura entre $\ell^{19/10}$ y $\ell^2 N^{j-1}$ cuando $h\le\ell^2 N^j$. Por restricción, si $\pi,\gamma$ son disjuntas en la madre lo son en cada hijo y se conserva la optimalidad requerida. En cada hijo par hay por la hipótesis al menos $p_{j-1}$ veces su altura de cortes con diferencia $\ge c_2 d w_l$, eligiendo $c_2$ por la comparabilidad de tamaños. Se pueden perder dos cortes extremos. Si en la madre hay menos de $p_j h$ con diferencia $\ge d w_h$, en por lo menos la mitad de los $N$ grupos cada uno de los nueve hijos pares conserva una fracción $\ge p_{j-1}/4$ de cortes interiores con (4). En efecto cada grupo que falla consume al menos $p_{j-1} l/3$ de los cortes grandes para $\ell$ suficientemente grande, y $h=19 N l$. La fracción $1/1000$ en el paso de $p_{j-1}$ a $p_j$ alcanza.

En cada grupo, con referencia fija, promediamos el indicador del ensayo de §3 sobre el producto uniforme de las nueve elecciones de cortes interiores. Es una función en $[0,1]$ de los relojes del grupo, con esperanza $\le\ell^{-c_3}$. En la mitad de grupos indicados su valor debe ser al menos $(p_{j-1}/4)^9$, pues **todas** las elecciones de cortes que cumplen (4) obligan al ensayo. Por Markov cada éxito con ese umbral cuesta $\le\ell^{-c_3/2}$. Hay independencia entre los grupos antes de mirar cualquier condición global. La probabilidad de al menos la mitad de éxitos es a lo sumo
$$
 2^N\ell^{-c_3N/4}.
$$
Se suman los índices de altura, franjas, tiempos de referencia y pendientes redondeadas, en número polinómico. Se descartan además los fallos simultáneos de (H) y de regularidad. Fuera de todo ese evento de probabilidad menor que cualquier potencia la inducción se verifica para todas las franjas y todos los caminos propuestos. Como $p_j\ge\ell^{-\eta}$ finalmente, queda (1).

### 5. Consecuencia para un incremento

Sea una caja raíz determinista de pendiente comparable. En sus filas se fija un padre de altura $H\le H_*$, $H\ge\ell^\beta$ con $\beta>0$ fija, y una división con ambos hijos de altura $\ge c H$ para una constante fija $c>0$. Se toman los tiempos canónicos de la raíz en los tres extremos. En estas cajas se imponen las visitas de un intervalo arbitrario de la raíz, tomando su intersección con la caja correspondiente. Sea $X$ la suma de los dos déficits hijos menos el del padre, no negativa, como en [10, (3)], con la misma convención de cero en inviabilidad. Cuando $H<\ell^{1+c_4}$ para una constante pequeña fija $c_4>0$, suponemos que todas las filas del padre tienen probabilidad de omisión $\le K/\ell$. Esto vale por [08, §5] cuando tienen márgenes de proporción fija de la raíz, que es el uso en (G) de [12]. Para $H\ge\ell^{1+c_4}$ no se requiere hipótesis de margen, pues las filas a distancia $\le\ell+2$ del corte ya tienen la misma cota por [01, §5].

Bajo (H), (B) y (V), para cada $\epsilon>0$ y $0<\zeta<\min(\beta/4,1/20)$, se tiene
$$
 \mathbb E\sup_I X\ \le\ C_\epsilon\ell^\epsilon
 \left[\ell^{-1+\zeta}
      +\frac{q_{\min(H,\ell)}}{s_{\min(H,\ell)}}
      +\sum_{\ell\lesssim h\le H}^{\rm diádico}\frac{B_h^2}{s_h}
 \right] .                                                        \tag{7}
$$
La segunda cantidad se puede omitir para $H\ge\ell$ si se incluye $h\asymp\ell$ en la suma. En (7) $h$ empieza en $H$ y se divide por dos. En los tamaños comparables con $\ell$ se usa $B_\ell$ o su análogo a la altura disponible, y se pueden separar las escalas $h<\ell$ con la cota de tamaño pequeño. Si el tope es menor que $\ell$ basta la parte de tamaños pequeños.

**Prueba.** Se usa la menor escala con dos anclas de [10, §§2.1–2.2], deteniendo en $[\ell^\zeta,2\ell^\zeta)$. Para las divisiones con $c<1/3$ se reemplaza $h/8$ en la distancia mínima de ambas anclas por $c' h$, $0<c'<\min(c/2,1/8)$. Fuera del mínimo, en algún lado quedó sin marcas comunes todo el tramo de distancias entre $0.6 c'h$ y $0.9 c'h$ al corte, por el fracaso en $h/2$. Este tramo es interior a las anclas, con márgenes $\gtrsim h$. Para las anclas ficticias se conservan las filas de borde, como en [10]. Los intervalos de alturas comparables con $\ell$ que queden justo debajo del mínimo de (H) pueden utilizar la cota pequeña hasta $\ell$ y $B$ a altura comparable cuando estuvieran encima.

Entre las anclas la rival es óptima para las visitas de un intervalo y la canónica es libre. La cota (5) de [10] para el incremento vale en la forma $C_\alpha\ell^\alpha B_h$ para $h\ge\ell$ por (H), (V), (B) y las pendientes canónicas, con cambios de constantes. Se admite $C_\alpha\ell^\alpha$ para $h$ pequeño. Para el precio al liberar en un cruce $j$ del tramo vacío escribimos $b$ para el déficit central antes de liberar, $b'$ para el que queda preservando el cruce, $\Delta$ para el máximo cambio relativo de pendiente de ambas partes respecto de la caja central. En los tamaños grandes $b\le C q_h+K B_h$ por (H) y [08, (2)] da primero comparabilidad, puesto que $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$. Al reoptimizar las dos partes se gana por lo menos la suma de los dos déficits de visitas. Luego por (H), (V), (B) y [08, (2)] aplicado de nuevo al cruce conservado,
$$
 b'\le C_\alpha K\ell^\alpha (B_h+q_h\Delta),\qquad
 \Delta\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Se absorbe la raíz por $2uv\le u^2+v^2$, usando $q_h^2/(\sqrt\ell\,h)=q_h\ell^{-3/2}\le C B_h$. Resulta $b'\le C_\alpha'\ell^{3\alpha}B_h$. Esto sustituye la segunda localización de [10, §2.2] cuando la potencia excede uno. Se prolonga con $\pi$ en la raíz como allí.

Para $h$ suficientemente grande, por ejemplo $h\ge\ell^{39/20}$, (1) en el tramo sin marcas comunes proporciona $\gtrsim h\ell^{-\eta}$ cortes separados por $\gtrsim w_h\ell^{-\eta}$. Se usó (1) para los caminos **antes** de liberar. En cada uno, al liberarlos se conserva la separación y el déficit de la rival es $\le C_\alpha'\ell^{3\alpha} B_h$ en la raíz. En los $O(h)$ cortes deterministas posibles se usa [08, (4)] con escala comparable con $h\ell^{-3\eta/2}$. Se eligen $\eta,\alpha$ arbitrariamente pequeños según $\chi,\epsilon$. El costo en probabilidad por corte es $\le K C_\alpha\ell^{3\alpha+\eta/2}B_h/s_h$. Se divide por la multiplicidad necesaria y se multiplica por la cota del incremento, dando la contribución de (7). La necesidad de esos testigos vale para toda elección del intervalo y del óptimo, sin unión adicional.

Para $\ell\le h<\ell^{39/20}$ el déficit bruto dividido por $s_h$ decrece como potencia pues $q_h/s_h\le\ell^{-1/5}$. Se usa directamente [08, §3] en el tramo vacío con su malla y [08, (4)] como en [10], ahora a escala comparable con $h$. Se obtiene la misma contribución. Para $h<\ell$ se requiere además una omisión de $\pi$ a distancia $\le h+2$ del corte. Se usa [08, (4)] con costo la cuenta de esas omisiones a cada lado del corte separado, restringidas al padre, con media $\le K q_h$ por los márgenes o la hipótesis explícita para los padres pequeños. Como en [10, §2.2] se obtiene $C_\alpha K\ell^{2\alpha} q_h/s_h$, sumable por crecimiento de $h^{2/3}$ hasta $\min(\ell,H)$. En la última escala $h\asymp\ell^\zeta$ basta la omisión cerca del corte y el tope pequeño, dando $C_\alpha K\ell^\alpha\ell^{-1+\zeta}$. Las excepciones en el incremento se pagan por momentos polinómicos de las marcas.
Esta prueba sólo requiere la versión para padres interiores en los tamaños pequeños. No se usa una estimación de omisión de orden $1/\ell$ en la primera o última fila física. En los tamaños comparables con $\ell$ el argumento de la malla se aplica con el mayor de los topes para las subcajas, usando $B_h\gtrsim1$ y las pérdidas $\ell^\alpha$ cuando corresponda. Así queda (7).

### 6. Alcance

El supuesto importante de (1) es la precisión $B_h\ll s_h$ con margen de potencia, para las visitas de intervalos entre los tiempos efectivos de las restricciones. En la aplicación inicial se dispone de [06, (3)] y [10, (1)] hasta $\ell^3$, con $B_h$ igual a $\ell^\delta(1+\sqrt{q_h}+q_h\ell^{-5/6})$ para $\delta$ pequeño. En las posteriores se busca $B_h$ del orden de $1+\sqrt{q_h}+q_h h^{-1/3}$ con pérdidas pequeñas. Entonces (B) valdría hasta toda altura $\ell^Y$ con $Y<9/2$. El lema de separación no prueba por sí solo esa estimación. (7) se aplica a una raíz **determinista**, aun si el padre está entre sus tiempos canónicos. El paso a sumas o a extremos móviles necesita argumentos adicionales.

---

<a id="capitulo-15"></a>

## [15] Un centro físico finito y agregación de costos completos

**13 de diciembre de 2026.** Se usa la ley general de [12], la suma de [13] y el incremento de [14]. Se evitan expansiones adicionales en los costos individuales. El centro que se usará en el resultado principal requiere una esperanza finita de un costo de visitas entre cortes de una geodésica libre.

### 1. Una escala de corte

Sean
$$
 e_h=1+\sqrt{q_h}+q_h h^{-1/3},\qquad q_h=h/\ell,\quad
 s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2 .
$$
Para $h\le\ell^3$ se tiene $e_h\le1+2\sqrt{q_h}$. Se usa la convención de simultaneidad de [08], con error de cualquier potencia en ventanas polinómicas, y la ley de Poisson de tasa uno independiente por filas. Fijemos una potencia entera de dos $R$ con $\ell^{5/2}\le R\le\ell^3$.

**Definición del centro.** En una caja auxiliar determinista de $M_0=\lceil\ell^{120}\rceil$ filas y duración $M_0\lambda$, tómese el bloque de $R$ filas con margen izquierdo $\lfloor(M_0-R)/2\rfloor$. Sean $D^\pi(R)$ el déficit de imponer **todas** sus visitas entre los últimos cruces de la canónica madre en los dos extremos y
$$
 v_R(\lambda)=\frac1R\,\mathbb E\big[D^\pi(R)\wedge\ell^{10}\big].
                                                                  \tag{1}
$$
El costo inviable es infinito antes del truncamiento. El centro es una función determinista de $\ell,R,\lambda$ y no emplea parámetros de pérdida o de excepción. La altura auxiliar se elige para que el error de [12, (2)] sea despreciable. No se interpreta (1) como una fórmula eficiente de simulación. La pendiente temporal siempre es tiempo por fila.

La hipótesis a la escala $R$ es que existe $v_0$ tal que en las cajas de alturas $1\le h\le R$, en todos los compactos de $\lambda/\ell>0$ que se usen,
$$
 \begin{split}
 0\le v_0(\lambda)&\le C/\ell,\quad
 \ell |v_0(\lambda)-v_0(\lambda')|
    \le C_\alpha\ell^\alpha(|\lambda-\lambda'|/\ell+\ell^{-10}),\\
 |D_I-|I|v_0(\lambda)|&\le C_\alpha\ell^\alpha e_h
                       \quad\text{para todo intervalo }I .
 \end{split}                                                     \tag{2}
$$
Se exige para cada $\alpha>0$, simultáneamente en la segunda línea. Es la hipótesis para **todas** las ventanas polinómicas, no sólo las de altura $R$. Se verificará dos veces en [16]. El primer uso, en $R$ de orden $\ell^{8/3}$, sigue de [06, (3)] y [10, (1)] para $v_0=v$ de [02].

**Proposición.** Bajo (2) se tiene
$$
 \begin{split}
 0\le v_R(\lambda)&\le C/\ell,\qquad
 \ell|v_R(\lambda)-v_0(\lambda)|\le C_\epsilon\ell^\epsilon e_R/q_R,\\
 \ell|v_R(\lambda)-v_R(\lambda')|
    &\le C_\epsilon\ell^\epsilon(|\lambda-\lambda'|/\ell+\ell^{-10}).
 \end{split}                                                      \tag{3}
$$
Para cualquier tira de $n$ bloques de $R$ filas de la canónica de una caja de pendiente $\lambda$, con un margen de al menos $R$ filas antes y después de la tira, $nR\le\ell^6$, se tiene simultáneamente
$$
 \left|\sum_{i=1}^n D^\pi_i(R)-nR v_R(\lambda)\right|
       \le C_\epsilon\ell^\epsilon e_{nR}.                         \tag{4}
$$
En particular, para $R\le M\le\ell^6$, todos los intervalos $I$ de la caja entera,
$$
 D_I\le |I|v_R(\lambda)+C_\epsilon\ell^\epsilon e_M .              \tag{5}
$$
La cota (5) es sólo el signo alto del costo.

**Primera línea de (3).** En la caja auxiliar se usa [08, (2)] en el bloque, con cambio relativo de pendiente $O_{\log}(R^{-1/3})$. Por (2) el costo entre sus cruces difiere de $R v_0(\lambda)$ a lo sumo en $C_\epsilon\ell^\epsilon e_R$. Fuera del fallo arbitrario no actúa el recorte de (1). Se integra, pagando el fallo con $\ell^{10}$. La cota de tamaño sigue porque $e_R/q_R$ decrece como potencia.

### 2. Puntajes en la jerarquía de tamaños

Sea $\delta\in(0,1/20)$ tan pequeño como se requiera al final, y sean
$$
 b=2^{\lceil\delta\log_2\ell\rceil},\qquad h=b,2b,4b,\ldots,R,\qquad
 L_h=\ell^\delta(1+\sqrt{q_h}).
$$
A cada bloque de $h$ filas se le asigna un puntaje $Z_h$. Si $h=b$ es el déficit de todas las visitas entre los dos cruces canónicos. Si $h>b$ es el incremento $X$ al imponer el corte canónico central en ese bloque, con todas las visitas exigidas. Estos cálculos usan siempre la misma canónica madre. El déficit de la hoja se trunca en $L_b$ y el incremento en $L_h$, desde arriba. En inviabilidad se usa el tope en la hoja y cero en el incremento, como en [14]. En los cortes que se usan para calcular el puntaje, se busca la primera marca recogida estrictamente después en filas y se toma su instante por la izquierda. Si falta una de esas marcas dentro del bloque ampliado en $h$ filas a cada lado, se usa cero para todo el puntaje. Es una regla local en el sentido de [13]. En particular no depende de los extremos de la caja si se conserva ese tramo de la canónica. La lectura de los cortes en la nueva caja es la misma aun cuando un salto se extienda por varias filas. Los supremos en ventanas acotadas se reducen a cálculos sobre palabras finitas con extremos entre marcas o en sus dos lados.

Simultáneamente en cualquier caja de pendiente comparable, para cada bloque cuyo margen de lectura está dentro, se usan los valores verdaderos sin truncar ni descartar, salvo fallo de potencia arbitraria. Por [08, (2)] hay marcas recogidas en toda franja de tamaño de potencia. En efecto en una franja vacía de marcas recogidas se podrían completar con tiempo cero los cruces de una subfranja de tamaño comparable, contra esa estimación. Los tres intervalos al cortar en dos mitades tienen duraciones características con cambios relativos de pendiente $O_{\log}(h^{-1/3})$. Por (2), la suma de los dos déficits de los hijos difiere del déficit del padre en $\le C_\alpha K\ell^{2\alpha}e_h$. Se usa $q_h h^{-1/3}\le e_h$ y se cancelan los centros de los tres déficits. Se toma $\alpha<\delta/4$. En la hoja basta (2) con $q_b=o(1)$. Se concluye la afirmación, incluso para la caja auxiliar.

Para las medias móviles de [12, (G)] sirven los siguientes $g_h$:
$$
 g_b=q_b,\qquad
 g_h=\ell^{-1+\delta/2}+q_h/s_h\quad(h>b).                        \tag{6}
$$
En la hoja una contribución positiva exige una omisión en sus filas. Se usa [08, (6)] en la banda determinista de $9b$ filas y, fuera del fallo regular, el tope $C_\alpha\ell^\alpha$ de (2) en la hoja, con $\alpha$ arbitrario. Así se obtiene (G), incluso con el tope fijo $L_b$. Para los incrementos, primero en las cajas deterministas de $9h$ filas y todos los recortes de (TRm), se aplica [14, (7)] con $\beta=\delta$, $\zeta<\delta/4$ y $H=h$. Los márgenes desde el bloque hasta la raíz son de proporción fija. En las hipótesis de [14] se usa $B_u=\ell^\alpha e_u$ para $u\ge\ell$ hasta $R$, con $\alpha>0$ arbitrariamente pequeño. Se verifica (B) de esa nota pues
$$
 e_u/s_u\le 1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}
          \le C\ell^{-1/2}\qquad (\ell\le u\le R).
$$
El término de los tamaños grandes en (7) tiene suma a lo sumo $C\ell^{2\alpha} q_h/s_h$, porque $e_u^2\le C q_u$ allí y $q_u/s_u$ crece como $u^{2/3}$. Se deduce la media de (G) en tales vértices para cualquier pérdida de potencia. Se usa (TRm) al puntaje no negativo $Z_h$ de tope polinómico y lectura interior invariante, con [07, (B3)] como en [10, (11)]. Esto da (G) en las celdas de $9h$.

En todos estos tamaños $0<g_h\le L_h$ para $\ell$ grande y
$$
 g_h h^{1/3}\le C\ell^{\delta/3}q_h,\qquad
 g_h L_h\le C\ell^{2\delta}q_h.                                  \tag{7}
$$
Para el primer término de $g_h$ con $h>b$ se usa $\ell^{\delta/2}\le h^{2/3}$. Para el segundo se usa $s_h=\sqrt\ell h^{1/3}$ y $(1+\sqrt{q_h})/s_h=O(1)$ hasta $\ell^3$. En $h=b$ basta $b^{1/3}\le C\ell^{\delta/3}$.
### 3. Identificación de la media y agregación

Sea $z_h(\lambda)$ la media de [12] para $Z_h$ con horizonte suficiente para [13] y error de (3) de [12] menor que $\ell^{-100}$, eligiendo primero la potencia requerida y luego el horizonte. En una aplicación simultánea se escoge para cada familia un grado suficientemente grande. La definición de $v_R$ no se modifica. Para la caja auxiliar se tiene
$$
 \left|\ell v_R(\lambda)-
 \left(\frac{z_b(\lambda)}{q_b}
        -\sum_{b<h\le R}^{\rm diádico}\frac{z_h(\lambda)}{q_h}\right)\right|
 \le C\ell^{-25}.                                                \tag{8}
$$
En efecto en la canónica de esa caja se subdivide el bloque central en dos mitades hasta las hojas de tamaño $b$. Se telescopa [10, (3)]. Al estar las visitas exigidas en todas las filas y usarse siempre los mismos tiempos de la canónica, el costo del bloque es la suma de los costos de las hojas **menos** todos los incrementos de los nodos internos. Esta igualdad vale para los puntajes y la variable truncada de (1) salvo una excepción de potencia arbitraria por §2. Hay $R/h$ puntajes en cada altura. Para cada uno se aplica [12, (2)] con $Y=1$ y $m=\lfloor M_0/10\rfloor$. La banda de $9h$ tiene los márgenes necesarios y $s_h/s_m\le C\ell^{-39}$. El error, en unidades de (8), es a lo sumo $C\ell^{1-39}\sum_h g_h/q_h$ más el de truncamiento, menor que la cota indicada. No se ha supuesto estacionariedad exacta de la canónica finita.

Ahora [12, (3)] y (7) aplicadas a (8) dan, con $\Delta=|\lambda-\lambda'|/\ell$,
$$
 \ell|v_R(\lambda)-v_R(\lambda')|
     \le C_\alpha\ell^{\alpha+\delta/3} K\,\Delta+C\ell^{-25}.
$$
Se puede tomar $\delta$ arbitrariamente pequeño pues la misma esperanza (1) se compara con todas las jerarquías. Esto prueba la segunda línea de (3). El orden de la elección del horizonte evita pedir a una única media armónica de ventana fija todas las potencias de error.

Para (4) se hace el mismo telescopado en cada uno de los $n$ bloques mediante los puntajes de §2. En cada altura usada se obtiene una tira contigua de $nR/h$ bloques con el margen de lectura. Por [13, (1)] y (7) se tiene simultáneamente, con $U=nR$,
$$
 \begin{split}
 \left|\sum_i \big(Z_{h,i}-z_h(\lambda)\big)\right|
 &\le C_\alpha\ell^\alpha\left[L_h+
            \sqrt{(U/h)g_h L_h}+(U/h)^{2/3}g_h\right]\\
 &\le C_\alpha'\ell^{\alpha+\delta}
          \left[1+\sqrt{q_U}+q_U U^{-1/3}\right].
 \end{split}
$$
Se usó $(U/h)^{2/3}q_h h^{-1/3}=q_U U^{-1/3}$. La suma en alturas y (8), con $q_U\ell^{-25}\le\ell^{-20}$, prueban (4). Primero se eligen $\delta,\alpha$ pequeños según $\epsilon$ y luego las potencias de todas las excepciones. Esta prueba aplica a cualquier origen en filas de la tira y a cualquier par de tiempos de la madre dentro del evento simultáneo.

### 4. Bordes y signo superior

En la caja madre de altura $M\ge R$ se parte en bloques consecutivos de $R$ y un último resto de tamaño $<R$ si hace falta. Para no pedir duración en un resto corto, si no es vacío se junta el resto al bloque anterior. En ese último trozo, de altura en $[R,2R)$, se pueden usar dos subbloques de alturas entre $R/3$ y $R$ con redondeo. No hace falta subdividir si el tamaño es exactamente $R$. Todos los cortes son los de la canónica de la caja madre.

Para acotar $D_I$ desde arriba se imponen los cruces y se suman los déficits de las exigencias correspondientes. En los bloques enteros de $R$ interiores a $I$ con margen $R$ respecto de ambos bordes de la madre se aplica (4) si los hay. Los demás trozos que tocan $I$ son un número acotado y tienen altura $\asymp R$ a lo sumo $R$. En cada uno se usa (2), con centro cambiado a $v_R(\lambda)$ mediante la primera línea de (3), [08, (2)] para su propia pendiente y el módulo de $v_0$. El precio es $C_\epsilon\ell^\epsilon e_R$ por trozo. Se usa (2) para la intersección con $I$, incluso si es corta. Por concatenación y aditividad del libre entre los cortes se obtiene (5).

Para alturas $M\le R$ también se puede cambiar $v_0$ por $v_R$ en (2) con pérdida arbitraria. En efecto $q_M e_R/q_R\le e_M$ por monotonía de $e_h/q_h$. Esta observación dará la base del signo inferior al aumentar $M.

---

<a id="capitulo-16"></a>

## [16] Dos etapas de comparación bilateral con un centro de bloque

**13 de diciembre de 2026.** Se usa [15, (1)] con dos valores fijos del tamaño de bloque. La primera etapa lleva las visitas en intervalos hasta $\ell^3$. La segunda permite toda altura $\ell^Y$ con $Y<9/2$. La separación de [14] se aplica a la altura para la cual **ya** se tiene la comparación simultánea. Sólo después se aumenta esa altura.

### 1. Resultado

Con las convenciones de [08], $D_I$ es la pérdida respecto del libre al exigir al menos una marca recogida en cada fila del intervalo $I$. La ley de muestreo es de Poisson independiente de tasa uno. Las filas son consecutivas y se usan los dos límites laterales en los cortes. Para $h$ filas sean
$$
 q_h=h/\ell,\quad s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\qquad
 e_h=1+\sqrt{q_h}+q_h h^{-1/3}.
$$
Escribimos $R_p=2^{\lfloor p\log_2\ell\rfloor}$, $v^{(p)}(\lambda)=v_{R_p}(\lambda)$ de [15, (1)]. En particular
$$
 v^{(3)}(\lambda)=\frac1{R_3}
   \mathbb E\big[D^\pi(R_3)\wedge\ell^{10}\big]
 \quad\text{en la raíz auxiliar de altura }\lceil\ell^{120}\rceil
 \text{ y pendiente temporal }\lambda.
$$

**Teorema.** Para todo $Y<9/2$, $\epsilon>0$ y todo grado de ventana fijo, simultáneamente en todas las cajas de altura $1\le H\le\ell^Y$, pendiente temporal $\lambda$ comparable con $\ell$ y todos los intervalos de filas,
$$
 \boxed{\quad
     |D_I-|I|v^{(3)}(\lambda)|\le C_\epsilon\ell^\epsilon e_H .
 \quad}                                                           \tag{1}
$$
La probabilidad de excepción es $O_A(\ell^{-A})$ con $A>0$ arbitrario, ajustando constantes. Las afirmaciones valen en cualquier compacto de $\lambda/\ell$ en $(0,\infty)$. El centro satisface [15, (3)], incluida la segunda desigualdad de regularidad en la pendiente con residuo $\ell^{-10}$. La misma conclusión (1) vale con $v^{(8/3)}$ hasta $H\le\ell^3$.

#### Organización

Se usa el cuadro siguiente, suponiendo $3<Y<9/2$ para la segunda fila, lo que basta por restricción.
 
| Etapa | $R$ | Altura final $H_f$ | Centro previo $v_0$ de [15, (2)] | Disponibilidad de (H) para [14] |
|---|---|---|---|---|
| A | $R_{8/3}$ | $\ell^3$ | $\kappa/\lambda-b_P/\lambda^{3/2}$ | [06, (3)] y [10, (1)] hasta $\ell^3$ con su propio error |
| B | $R_3$ | $\ell^Y$ | $v^{(8/3)}$ | Sólo hasta la altura ya alcanzada en B, con $v_R$ |

En A, hasta $R$, el término $q_h\ell^{-5/6}$ de [06] y [10] es $\le\sqrt{q_h}$. Las constantes y la derivada de $v_0$ satisfacen [15, (2)] por [03, (13)] y [02, §1]. En B, hasta $R$, [15, (2)] será precisamente la conclusión de A con [15, (3)] para su centro, obtenida para cualquier grado de ventana. Esto incluye la caja auxiliar necesaria en B. Así, **al comenzar cada etapa** se tiene [15] para ese $R,v_0$. Queda disponible para $v_R$ el signo alto simultáneo hasta $H_f$ y el signo bajo hasta $R$, con pérdida arbitraria. En la etapa B se usará la comparación de A únicamente después de completarla.

### 2. Del signo bajo simultáneo a su media a la misma altura

En cada etapa fijamos $0<\eta<\min(1/100,(3/2-\log_\ell(H_f)/3)/100)$, una constante independiente de $\ell$. La reduciremos según $\epsilon$ al final. Supongamos probado el signo bajo
$$
 |I|v_R(\lambda)-D_I\le C\ell^\eta e_H                              \tag{2}
$$
simultáneamente hasta cierta altura $H_0$ con $R\le H_0\le H_f$, para todos los intervalos y los compactos requeridos. En A no se necesita (2) para este apartado. En B se utilizará en [14] junto con el signo alto ya probado. Se verifican (H), (B), (V) de esa nota para todas las alturas hasta $H_0$, tomando, para $u\ge\ell$,
$$
 \begin{array}{ll}
 {\rm A}:&
 B_u=\ell^\eta(1+\sqrt{q_u}+q_u\ell^{-5/6}),\quad
 v_*=v_0,\quad \omega=0,\\
 {\rm B}:&
 B_u=\ell^\eta e_u,\quad v_*=v_R,\quad \omega=\ell^{-10}.
 \end{array}                                                       \tag{3}
$$
Para A el cociente $B_u/s_u$ está acotado por $C\ell^{\eta-1/3}$ hasta $\ell^3$. Se usa $q_u u^{-1/3}\le\sqrt{q_u}$ en ese rango. Para B se tiene
$$
 e_u/s_u=1/s_u+u^{1/6}/\ell+u^{1/3}/\ell^{3/2}.
                                                                    \tag{4}
$$
Hay margen de potencia, y $u^{-1/3}\ge\ell^{-3/2}$ en todo el rango. El tamaño pequeño $u\le4\ell$ en [14] ya tiene pérdida arbitraria por [06]. Para los compactos ampliados, los pasos de inducción se entienden como implicaciones de afirmaciones para todo compacto, usando sólo un número finito de ampliaciones.

**Media a extremos fijos.** Para toda $\alpha>0$, en una caja determinista de $M\le H_0$ filas de pendiente comparable y cualquier intervalo $J$ determinista se tiene
$$
 \mathbb E (|J|v_R(\lambda)-D_J)_+
            \le C_\alpha\ell^\alpha e_M.                          \tag{5}
$$
Para $M\le R$ se usa la base con pérdida menor que $\alpha$, pagando el fallo por $C q_M$. Para $M>R$ se impone la partición de [15, §4]. Sus hojas son bloques consecutivos de $R$ y, de ser necesario, dos hojas finales en $[R/3,R]$. Se parte el número de hojas en dos mitades equilibradas y se itera. Los dos hijos de cada padre ocupan proporciones al menos $1/9$ de éste, la profundidad es $O(\log M)$ y las alturas de padres son $\gtrsim R$. Se usan los tiempos de la canónica de la raíz. Las exigencias de las hojas son las intersecciones con $J$.

Sea $U$ la suma de déficits de las hojas. En el evento simultáneo de [15, §4], usando ahora también el sentido inferior de (4) de esa nota y de su hipótesis (2) en los trozos parciales, se tiene
$$
 |U-|J|v_R(\lambda)|\le C_{\alpha'}\ell^{\alpha'} e_M
$$
para $\alpha'>0$ arbitrario. La tira de bloques completos que se aplica en (4) es consecutiva. Si es vacía hay sólo un número acotado de trozos exigidos. En ese evento $U-D_J$ es la suma de los incrementos $X$ de los padres, por [10, (3)] y aditividad del libre. No se evalúa la esperanza de un costo infinito. Se prolongan los incrementos por la convención de [14] y se usa $Cq_M$ para el exceso positivo excepcional.

Para un padre de altura $H\gtrsim R$ en esta partición, [14, (7)] da en A
$$
 \mathbb E X\le C_{\eta}\ell^{3\eta}q_H
             \frac{1+q_H\ell^{-5/3}}{s_H}
       \le C_{\eta}'\ell^{3\eta-7/6}q_H .                          \tag{6}
$$
En efecto los términos de la suma crecen al menos geométricamente como $h^{2/3}$, $1/s_H\lesssim\ell^{-25/18}$ y $q_H\ell^{-5/3}/s_H\le \ell^{-7/6}$ a $H\le\ell^3$. Los términos de tamaños pequeños de [14, (7)] se absorben ya en $q_H/s_H$. En B se usa $e_h^2\le C(q_h+q_h^2 h^{-2/3})$ para $h\ge\ell$. Así
$$
 \mathbb E X\le C_\eta\ell^{3\eta}q_H
          (1/s_H+\ell^{-3/2})
       \le C_\eta'\ell^{3\eta-3/2}q_H,                             \tag{7}
$$
pues $q_h h^{-2/3}/s_h=\ell^{-3/2}$ exactamente y $H\gtrsim\ell^3$. La hipótesis adicional de margen para los padres pequeños de [14] nunca se requiere aquí. Se elige el parámetro $c_4$ de esa nota menor que $1/2$.

La suma de $q_H$ sobre padres es $\le K q_M$. En A se tiene $q_M\ell^{-1}\le e_M$, en B $q_M\ell^{-Y/3}\le e_M$. La elección de $\eta$ deja una ganancia de potencia en ambos cálculos. Esto permite $\alpha$ arbitrariamente pequeño en (5), aunque (2) en B tenga exponente fijo $\eta$.

**Celdas deterministas.** Sea $J$ el centro con márgenes $\lfloor v M\rfloor$, $v=2^{-8}$, y $\ell^\rho\le M\le H_0$ con $\rho>0$ fijo. Para dos celdas deterministas de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}(|J|v_R(\lambda_0)-D_J(x,y))_+
       \le C_\alpha'\ell^\alpha e_M.                              \tag{8}
$$
Se usa la segunda recursión de [02, §2, (C)] con [07, (B3)], para el testigo de déficit que visita $J$, no el de puntaje canónico. En los recortes los márgenes siguen siendo de proporción fija y el testigo puede liberar ambos bordes. Cuando hay encuentros en ambos lados se preservan las visitas y no aumenta el déficit. Si falta uno, el suceso ampliado de tres brazos de aquel borde es independiente de los relojes del resto y se hace el recorte, como en [02]. En los vértices la altura es comparable con $M$, sin superar $H_0$, y la pendiente cambia relativamente en $O_{\log}(M^{-1/3})$. El precio del cambio de centro es $\le C_{\alpha'} K\ell^{\alpha'} q_M(M^{-1/3}+\ell^{-10})\le C_{\alpha'}' K\ell^{\alpha'} e_M$ por [15, (3)]. La recursión cuesta un polilogaritmo y el exceso está acotado por $C q_M$. Usar (5) con $\alpha'<\alpha/2$ prueba (8).
### 3. Localización al subir una banda

Tomamos $0<d<\eta/100$, $0<\alpha<d/10$. Se pasa de $H_0$ a $\min(H_f,\ell^d H_0)$, con redondeos. Fijemos una caja de altura $H$ en la banda nueva y un intervalo $I$. Basta considerar una cadena $\gamma$ que visita $I$ y tiene déficit $b<|I|v_R(\lambda)\le C q_H$. En caso de inviabilidad no hay nada que probar para el signo inferior.

Usamos la partición de [02, §4] con $N=\lceil2\ell^d\rceil$ bloques iniciales equilibrados. En cada bloque de altura $M$ se separa el centro de márgenes $\lfloor vM\rfloor$ y se recurre en los dos bordes, con $v=2^{-8}$, durante
$$
 J_*=\left\lceil4d\log\ell/\log(1/v)\right\rceil
$$
generaciones, incluyendo como hojas los nodos de índice $J_*$. En cada generación $j$ hay $N 2^j$ nodos de altura $M\asymp H\ell^{-d}v^j$, con $2^{J_*}=O(\ell^{d/2})$. La partición fina de todos los centros y hojas consta de $O(\ell^{3d/2})$ piezas de tamaños entre $L=c H\ell^{-5d}$ y $H_0$, con $c>0$ constante. Todos los tamaños crecen como potencia.

Conservamos todos los cortes de $\gamma$ en las piezas finas. Por [08, (2)] cada pendiente cambia relativamente en a lo sumo
$$
 K L^{-1/3}+C\sqrt{b/(\sqrt\ell L)}
          \le K L^{-1/3}+C'\ell^{-3/4+5d/2}=o(1).
$$
Reoptimizando libremente todas esas piezas, el déficit restante $b'$ es no negativo. Si $\Delta$ denota el máximo de los cambios relativos de pendiente en ellas, entonces por (2) aplicado entre los cortes verdaderos a las intersecciones de $I$ con cada pieza, y por [15, (3)],
$$
 b'\le C\ell^{\eta+3d/2} e_H+
       C_\alpha\ell^\alpha q_H(\Delta+\ell^{-10}).
$$
Aquí se restan los costos de las visitas ya pagadas, y la presencia de $e_H$ para cada pieza es una mayoración suficiente. El libre reoptimizado conserva los cortes, por lo cual de nuevo por [08, (2)]
$$
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}.
$$
La aplicabilidad para $b'$ sigue de $b'\le b$. Absorbiendo la raíz y usando
$$
 q_H L^{-1/3}\lesssim\ell^{5d/3}e_H,\qquad
 q_H^2/(\sqrt\ell L)\lesssim\ell^{5d}q_H\ell^{-3/2}
                     \le C\ell^{5d}e_H,
$$
queda $b'\le C'\ell^{\eta+8d} e_H$. Por (4) y las elecciones de $\eta,d$, se tiene $b'/s_L\le\ell^{-c'}$ para un $c'>0$ fijo. Por tanto en **todos los nodos**, centros y hojas de la partición, las duraciones difieren de su número de filas por $\lambda$ en $\le K w_M$. Las posiciones están a distancia $\le K w_H$ de las lineales, aplicando (2) de [08] a los prefijos no vacíos de la cadena reoptimizada. Son los mismos cortes que los de $\gamma$. No hemos supuesto una desviación característica para la cadena con las visitas sin liberar.

### 4. Amplificación y cierre

Hay a lo sumo dos bloques iniciales que cortan $I$ parcialmente. Su pérdida frente al libre local se acota por debajo con (2) para las visitas correspondientes. En cada bloque contenido en $I$ se cobra el déficit de las visitas al centro en el nodo mismo y se desciende a los dos bordes. La desigualdad es
$$
 \operatorname{def}(\gamma|_U)\ge D_{J_U}^{U}
       +\operatorname{def}(\gamma|_{U_1})
       +\operatorname{def}(\gamma|_{U_2}),
$$
donde $U_1,U_2$ son los bordes. Es la sustitución libre en ambos bordes sin tocar el centro. En cada hoja se aplica (2). Las pérdidas locales de los bloques iniciales están dominadas en suma por la global, por sustitución. Como $H$ y todas las alturas usadas son mayores que $\ell$, se tiene para cada $M$ entre $L$ y $H$
$$
 e_M/e_H\le C(M/H)^{1/2},                                         \tag{9}
$$
por las dos potencias $1/2,2/3$ y el término constante dominado por la raíz. Así los errores de los dos parciales y las hojas suman en unidades de $\ell^\eta e_H$ a lo sumo
$$
 C\ell^{-d/2}+C N 2^{J_*}\ell^{-5d/2}=o(1).
$$
Se redondean los tiempos extremos de la caja madre a enteros con error a lo sumo uno, obteniendo la pendiente $\lambda_0$. En todas las filas cobradas el cambio de centro de las pendientes efectivas a la referencia o de ésta a la pendiente madre cuesta en total
$$
 C_\alpha K\ell^\alpha q_H (L^{-1/3}+\ell^{-10})
          =o(\ell^\eta e_H)
$$
por §3. El recuento de las filas es sin multiplicidad.

Dados los dos enteros y las filas, para cada nodo interno $U$ de altura $M$ hay
$$
 K(H/M)^{2/3}\le K\ell^{10d/3}
$$
pares de celdas de tamaño $w_M$ que cubren los cortes posibles. Se localiza la entrada en $K w_H$ y, dada su celda, la salida en $K w_M$ por §3. Se toma $X_U$ igual al máximo de los supremos de (8) para esos pares, recortado en $C_1\ell^\eta e_M$. Este tope domina el valor en los tiempos reales por (2) al nivel del nodo y [15, (3)] para el cambio de centro allí, $\le C_\alpha K\ell^\alpha e_M$. No se exige (2) en la definición de la variable truncada. Por (8), (9) y la suma geométrica en $2\sqrt v<1$,
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+10d/3+d/2}e_H
       \sum_{j\ge0}(2\sqrt v)^j
 = o(\ell^\eta e_H/J_*).
$$
En cada generación los $X_U$ son independientes, pues los datos deterministas están fijos y las filas de sus nodos son disjuntas. El máximo tope es $\le C_2\ell^{\eta-d/2}e_H$. Aplicando la desigualdad exponencial de [13, §3], la probabilidad de superar $\ell^\eta e_H/(3J_*)$ en una generación es a lo sumo $\exp(-c\ell^{d/2}/J_*)$. Esto permite la unión polinómica sobre los datos, franjas, alturas y generaciones. Al añadir los fallos simultáneos previos quedan todos los intervalos y todos los tiempos de la banda. La suma de los costos anteriores prueba (2) en la altura nueva. No se condicionó a la elección de $\gamma$.

Se comienza en $H_0=R$ por [15, §4]. El paso consta en orden de §2 a altura $H_0$, y §§3–4 hasta $\ell^d H_0$, truncando en $H_f$. Se requieren sólo un número acotado de pasos para $d$ fijo. Todas las cotas con exponente $\eta$ tienen la misma potencia durante la inducción. Los fallos de potencia arbitraria se piden con margen para las uniones. Primero se completa A para toda pérdida solicitada y toda ventana. Después se inicia B usando A. Como $\eta$ puede elegirse menor que $\epsilon$, y el signo alto es (5) de [15], se obtiene (1).

**Límite del argumento.** En $Y=9/2$, el tercer término de (4) deja de decrecer, (B) de [14] deja de estar garantizado, y (7) de esta nota tampoco deja margen para la recuperación de una pérdida arbitraria en (5). El problema en ese punto implica además la variación de la forma en la escala de los cruces. Ninguna igualdad de exponente queda cubierta por esta inducción.

---

<a id="capitulo-17"></a>

## [17] Ley puntual y campo reiniciado para $0<a<9/11$

**13 de diciembre de 2026.** Consecuencia de [16, (1)]. Se usa [M, (3.1)] como entrada para Poisson LPP a un punto y [M, Prop. 14.14] para el acoplamiento del campo libre al directed landscape. En particular, esas entradas no tratan la pérdida por imponer las visitas de OSBD. Las convenciones de perfiles y orientación son las de [M, §§2.1–2.4].

### 1. Centro finito y alcance

Para $\ell\to\infty$ y pendiente temporal $\lambda\asymp\ell$ sea
$$
 R=2^{\lfloor3\log_2\ell\rfloor},\qquad
 \mathfrak v_\ell(\lambda)=R^{-1}\,
 \mathbb E[D^\pi(R)\wedge\ell^{10}]                               \tag{1}
$$
de [15, (1)]. Se usan $\lceil\ell^{120}\rceil$ filas independientes de Poisson de tasa uno y tiempo $\lambda\lceil\ell^{120}\rceil$. En las $R$ filas centrales se mide, entre los dos últimos cruces de la canónica libre inferior de esa caja, la pérdida de la mejor cadena que visita todas las $R$ filas. Se trunca incluso en inviabilidad. El margen izquierdo es la parte entera de la mitad de las filas sobrantes. Por [15, (3)] en A y B,
$$
 \mathfrak v_\ell(\lambda)
 =\kappa/\lambda-b_P/\lambda^{3/2}+O_\epsilon(\ell^{-11/6+\epsilon}).
                                                                    \tag{2}
$$
El error viene de $e_{R_{8/3}}/R_{8/3}\asymp\ell^{-11/6}$ y $e_R/R\asymp\ell^{-2}$. Se emplea la esperanza completa (1) en el resultado de este capítulo. Sustituirla por los dos términos explícitos de (2) sólo da el rango de [06].

En las cajas reflejadas de $M$ filas y tiempo $V=M\lambda$ se usan intervalos $(x,y]$, y una cadena de OSBD sale de cada fila anterior a la terminal en una marca de esa fila. El perfil $G$ tiene primera entrada cero y todas las demás en $[-\infty,0]$. La semilla $S$ y el plano $F$ son los extremos. Con $L$ el libre, $h_G^\circ$ la altura reflejada y $E^G=L-h_G^\circ$, para todo $Y<9/2$ y $\epsilon>0$ vale simultáneamente en todas las cajas de altura $1\le M\le\ell^Y$ de una ventana polinómica y $\lambda/\ell$ en compactos de $(0,\infty)$,
$$
 \boxed{\quad
 \sup_{S\le G\le F}
 |E^G-M\mathfrak v_\ell(\lambda)|
 \le C_\epsilon\ell^\epsilon(1+\sqrt{M/\ell}+M^{2/3}/\ell).
 \quad}                                                          \tag{3}
$$
El fallo es $O_A(\ell^{-A})$ para todo $A>0$, ajustando constantes.

**Signo alto.** $E^G\le E^S\le D_{\rm total}$, pues una cadena de visitas completas puede salir de cada fila no terminal en la última marca que recogió en ella y alcanzar la final. [16, (1)] da la cota.

**Signo bajo.** $E^G\ge E^F\ge0$. Para $M\le\ell$ basta el tamaño de $\mathfrak v_\ell$. En $M>\ell$ basta tratar $E^F\le M\mathfrak v_\ell(\lambda)\le C M/\ell$. Si el óptimo del plano termina en $j$, el libre hasta esa fila domina su peso. Por [02, (G2)] o las colas simultáneas de [08, §§1–2],
$$
 M-j+1\le 1+K(M/\ell+s_M)/\sqrt\ell ,
 \qquad s_M=\sqrt\ell M^{1/3}.
$$
En efecto para $j\le M/2$ se compara con el libre hasta $\lceil M/2\rceil$ y se pierde orden $M\sqrt\ell$, imposible. En el resto se usa $2\sqrt V(\sqrt M-\sqrt j)\ge c\sqrt\ell(M-j)$. Se han visitado todas las filas hasta $j-1$. Aplicar [16, (1)] a ese intervalo cobra a lo sumo $K[1+q_M(M^{-2/3}+\ell^{-3/2})]$ por el cambio de longitud, que se absorbe en (3) pues $M\le\ell^Y$, $Y<9/2$. Se han tratado ambos signos en la misma ley gráfica.

### 2. Una altura

Sea $k=t^{a+o(1)}$ entero, $0<a<9/11$ fijo, $\ell=t/k$, $\nu=a/(1-a)$, $k=\ell^{\nu+o(1)}$. Definimos
$$
 c(t,k)=t+2\sqrt{tk}-k\mathfrak v_\ell(\ell),\qquad
 \sigma_0=\sqrt t\,k^{-1/6}=\sqrt\ell\, k^{1/3}.
$$
Por reflexión de [M, §2.3] y (3) con $\nu<Y<9/2$ se obtiene en los relojes comunes
$$
 \sup_{S\le G\le F}
 \left|\frac{h_G(t,k)-c(t,k)}{\sigma_0}
      -\frac{L(t,k)-t-2\sqrt{tk}}{\sigma_0}\right|
       \xrightarrow{\mathbb P}0.                                 \tag{4}
$$
Los tres cocientes de error antes de $\ell^\epsilon$ son
$$
 \ell^{-1/2} k^{-1/3},\qquad k^{1/6}/\ell,\qquad
 k^{1/3}/\ell^{3/2}.
$$
Decrecen como potencias para $\nu<9/2$. Se elige $\epsilon$ menor que los márgenes. La convergencia tiene error que decrece como potencia fuera de una excepción de cualquier potencia. En particular, por [M, (3.1)] y $\widehat\sigma=\sigma_0(1+\ell^{-1/2})^{2/3}\sim\sigma_0$,
$$
 (h_G(t,k)-c(t,k))/\sigma_0\ \Longrightarrow\
            {\rm TW}_{\rm GUE}.                                   \tag{5}
$$
Vale para toda sucesión medible de perfiles permitidos, aun si depende de los relojes. Los tiempos deterministas son casi seguramente libres de marcas. El centro de (4) incluye la pérdida con signo negativo. No se han afirmado momentos de alturas sin truncar que pueden ser $-\infty$ en sucesos de inviabilidad.
### 3. El campo de cuatro parámetros

Sean $T=T_n\to\infty$, $K=K_n=T_n^{a+o(1)}$ entero positivo, $0<a<9/11$ fijo, $\ell=T/K$. En esta sección $K$ es el parámetro de escala. Se usan los mismos relojes $Q_i$ de Poisson de tasa uno sobre $\mathbb R$ para cada fila $i\in\mathbb Z$, independientes entre filas. En la orientación original, para $(u,i),(v,j)$ con $u<v$, $i\le j$, se usan los dos núcleos crudos $P^{\rm raw},B^{G,{\rm raw}}$ de [M, §§2.4 y 14.2] en $[u,v)$ con ambas filas extremas incluidas. El primero es el libre, el segundo la altura inmediatamente anterior a $v$ para un reinicio inmediatamente anterior a $u$, con $G$ trasladado para que la primera entrada corresponda a $i$. Una llegada de OSBD en una marca de la nueva fila la recoge, incluso si la primera llegada ocurre en $u$.

Con $z=(x,s;y,t)$, $h=t-s>0$, $\zeta=y-x$, se definen
$$
 \begin{split}
 \beta &=1+\ell^{-1/2},\qquad
 \sigma=\sqrt T\,K^{-1/6}\beta^{2/3},\qquad
 \tau=2T K^{-1/3}\beta^{1/3},\\
 \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
 \chi(z)&=(T+2\sqrt{TK})h+\beta\tau\zeta,\qquad
 \chi_B(z)=\chi(z)-K\mathfrak v_\ell(\ell)h,\\
 P_n(z)&=(P^{\rm raw}-\chi(z))/\sigma,\qquad
 B_n^G(z)=(B^{G,{\rm raw}}-\chi_B(z))/\sigma ,
 \end{split}
$$
evaluando los núcleos entre $\Phi(x,s)$ y $\Phi(y,t)$. Para cada compacto $\mathcal C\subset U=\{s<t\}$ esos extremos están en el orden admisible para todo $n$ suficientemente grande. En el acoplamiento gráfico se cumple
$$
 \sup_{z\in\mathcal C}\sup_{S\le G\le F}
       |B_n^G(z)-P_n(z)|\xrightarrow{\mathbb P}0.                \tag{6}
$$

**Redondeos.** En la ventana polinómica que contiene la imagen de $\mathcal C$ se hace una única reflexión global $(u,i)\mapsto(-u,-i)$. La caja reflejada en una malla temporal determinista tiene relojes como en (3), con las columnas ordenadas según la reflexión. Las alturas se identifican por [M, (2.11)–(2.14)] para cada par de vértices y todos los perfiles a la vez. La simultaneidad de (3) sirve para toda la malla. No se necesita ley condicional de un rectángulo seleccionado.

Se usa paso $\Delta=\ell^{-B}$, con $B$ suficientemente grande según la ventana y la potencia de fallo. Por el segundo momento factorial y la unión sobre celdas, salvo fallo arbitrario cada celda contiene a lo sumo una marca de todas las filas juntas. Los vértices no son marcas casi seguramente. Para tiempos $[u,v)$ cualesquiera se encierra entre
$$
 [\lceil u\rceil_\Delta,\lfloor v\rfloor_\Delta)
 \quad\text{y}\quad
 [\lfloor u\rfloor_\Delta,\lceil v\rceil_\Delta)
$$
con las mismas filas. Se usa monotonía del peso óptimo del libre y de cada perfil al prolongar los tiempos en sus filas inicial y final. Los dos libres difieren a lo sumo en dos, por borrar las marcas de borde. Así el defecto está entre el defecto del rectángulo exterior menos dos y el del interior más dos, incluso cuando la llegada inicial es una marca. No se necesita continuidad del peso admisible al borrar una marca.

En estas cajas se mantiene el redondeo de filas
$$
 M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1),\qquad
 V=Th+\tau\zeta+O(\Delta).
$$
Se usa el mismo $\ell$ en todas. Uniformemente, $M\asymp_{\mathcal C} K$, $M\le\ell^Y$ para algún $\nu<Y<9/2$ y $V/(M\ell)=1+O_{\mathcal C}(K^{-1/3})$. Por [15, (3)] aplicado a $\mathfrak v_\ell$,
$$
 |M\mathfrak v_\ell(V/M)-Kh\mathfrak v_\ell(\ell)|
 \le C_{\mathcal C,\epsilon}
     \left[\ell^{-1}+\ell^\epsilon(K^{2/3}/\ell+K\ell^{-11})\right]
 =o(\sigma).                                                     \tag{7}
$$
El término $K^{2/3}/\ell$ dividido por $\sigma$ tiene orden $K^{1/3}/\ell^{3/2}$. Se ha incluido el efecto de ambos redondeos temporales, con la misma fórmula de centro, y la fila extra. Por los cálculos de (4) el error de (3) también es uniforme y $o(\sigma)$. Se obtiene (6), con margen de potencia y excepción arbitraria. Los supremos se toman en la compleción, reduciendo los de perfiles a los dos extremos y usando la medibilidad universal de las proyecciones de los sucesos borelianos en los parámetros del compacto.

#### Topología e identificación del límite

Por [M, Prop. 14.14], con estas escalas del libre existe un acoplamiento con un directed landscape $\mathcal L$ en que $P_n\to\mathcal L$ casi seguramente sobre todo compacto. Para recuperar los entornos sin presuponer una ley boreliana del campo crudo para la norma uniforme, basta condicionar en las evaluaciones del libre en el conjunto numerable de puntos
$$
 \left((u-Ts)/\tau,s\,;\,(v-Tt)/\tau,t\right),
 \qquad u,v,s,t\in\mathbb Q,\quad u<v,\ s<t .
$$
Se usa una distribución condicional regular de los relojes dado ese vector en la ley original, posible por los espacios estándar de Borel. Se conserva la ley gráfica de cada $n$ y se tiene acuerdo casi seguro en el conjunto numerable. El libre de los relojes recuperados también converge uniformemente en cada compacto en ese acoplamiento. En efecto para cada $n$ suficientemente grande se aproxima cualquier punto de $\mathcal C$ desde dentro de las mismas celdas de filas, con tiempos físicos racionales que se acercan a ambos extremos desde abajo, en un compacto ligeramente mayor. La palabra en $[u,v)$ se conserva finalmente por finitud local y el centro es continuo. El supremo del nuevo libre menos el paisaje en módulo en $\mathcal C$ queda acotado por el anterior en el compacto mayor. Esto verifica directamente la recuperación propuesta en [revisión de 17, §4](revision_17.md). Entonces (6) implica
$$
 \boxed{\quad
 \sup_{S\le G\le F}\sup_{z\in\mathcal C}|B_n^G(z)-\mathcal L(z)|
               \xrightarrow{\mathbb P}0 .
 \quad}                                                          \tag{8}
$$
Para convergencia débil ordinaria en $C(U)$ con la topología localmente uniforme se usa una interpolación multilineal en malla $1/n$ en las cuatro coordenadas. Se completa con cero en vértices fuera del dominio, no admisibles o no finitos. Sean $I_n^G$ esas interpolaciones, medibles para perfiles elegidos mediblemente. En un compacto ligeramente ampliado $\mathcal C'\subset U$ todos los vértices usados son admisibles y finitos simultáneamente con probabilidad tendiente a uno. Por (8) y continuidad local uniforme del límite,
$$
 \sup_G\|I_n^G-B_n^G\|_{\mathcal C}
 \le 2\sup_G\|B_n^G-\mathcal L\|_{\mathcal C'}
      +\omega_{\mathcal L,\mathcal C'}(2/n)
        \xrightarrow{\mathbb P}0 .
$$
Para el lado izquierdo se puede usar una mayorante medible por las cuatro parejas de extremos $S,F$ en el evento de finitud, como en [06, §5]. La distancia a las interpolaciones tiende a cero igualmente en la ley original. Por agotamiento compacto se tiene $I_n^{G_n}\Rightarrow\mathcal L$ en $C(U)$ para toda selección medible permitida. La afirmación sobre los campos sin interpolar es (8), evitando suponer que un campo con saltos aleatorios induce necesariamente una ley boreliana para la métrica uniforme. Se trata de núcleos reiniciados, sin afirmar aquí un límite para datos iniciales macroscópicos.

La convención de $K$ real positivo da el mismo resultado. En efecto, con $d=\lfloor K\rfloor/K$, se toman $K'=dK$, $T'=dT$. Se conservan $\ell,\beta$, y se tiene $\tau'=d^{2/3}\tau,\ \sigma'=d^{1/3}\sigma$. Al transformar $(x,s)$ en $(d^{-2/3}x,d^{-1}s)$ en ambos extremos se preservan exactamente las coordenadas físicas y ambos centros. Los campos originales son $d^{1/3}$ veces los nuevos evaluados en esos puntos. Se concluye por la continuidad del límite y $d\to1$.

### 4. Umbral

El cociente $K^{1/3}/\ell^{3/2}$ no tiene por qué decrecer en $\nu=9/2$. En el campo proviene tanto de (3) como de (7). Para seguir con el mismo acoplamiento no bastaría refinar el valor del centro a una pendiente fija. La cota de variación en pendientes que difieren relativamente en $O(K^{-1/3})$ ya no garantiza un error menor que la fluctuación. Esto describe una limitación de la cota superior. No se concluye que el límite de OSBD falle allí.

---

<a id="capitulo-18"></a>

## [18] Conteo de omisiones centrado por la duración canónica

**13 de diciembre de 2026.** Se conserva el término lineal de [05, (1)]. El objetivo es retirar la pérdida $q M^{-1/3}$ en el conteo. Se usan la descripción de saltos, la ley de fibras, la energía y las pruebas de regularidad de [05], con cuatro cambios que se precisan aquí.

### 1. Resultado y término lineal

Caja determinista de $M$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le C\ell^6$ para $c>0$ y $C$ fijos. Se toma un intervalo determinista $J$, $|J|\ge M/2$ con márgenes $\ge c_0M$ para $c_0>0$ fijo. Sea $N_J$ la cuenta de filas omitidas en $J$ por la canónica libre inferior, $V_J$ la duración entre sus últimos cruces de los bordes de $J$, y
$$
 D=\sqrt\lambda,\qquad q=M/\lambda,\qquad
 p(\lambda)=(1+D)^{-2},\qquad \mu=1+D^{-1}.
$$
Con $K$ permitiendo polilogaritmos y las constantes de los compactos fijos, se tiene para cada $\epsilon>0$
$$
 \mathbb E\left|N_J-p(\lambda)|J|-p'(\lambda)(V_J-\lambda |J|)\right|
       \le C_\epsilon\ell^\epsilon\sqrt q .                       \tag{1}
$$
Aquí $p'(\lambda)=-p^2\mu$. La lectura de $V_J$ es en la misma canónica que la del conteo.

En [05, §1] se suman por predecesor $h\in J$ y desplazamiento $b\le n_0=\lceil\Lambda^{12}\rceil$ las recompensas
$$
 g_p(b)=(b-1)_+-2pb+p^2(b+1).
$$
Escribamos $Y_J$ para esa suma. Fuera de una excepción de potencia arbitraria la suma de $(b-1)_+$ da $N_J$ con error $\le K$ y la suma de $b$ da $|J|$ con el mismo error. La cantidad de saltos contados da el peso de la restricción a $J$ con error acotado. Por [08, §§1–2] en los cortes elegidos por la canónica,
$$
 \left|L_J-(\lambda+2D)|J|-\mu(V_J-\lambda |J|)\right|
 \le K s_M,\qquad s_M=D M^{1/3}.
$$
En efecto $\big|V_J-\lambda|J|\big|\le K\lambda M^{2/3}$ por duración, y el resto cuadrático de la forma libre es $\le K s_M$ por [08, (1)] y la cola inferior en pendientes comparables. Como $p^2(1+\lambda+2D)=p$ y $p^2s_M=O(\sqrt q)$, la diferencia entre la variable dentro del módulo en (1) y $Y_J$ tiene primera media $\le K\sqrt q$. Los fallos se pagan por momentos polinómicos. Basta acotar $\mathbb E|Y_J|$. En la cuenta anterior se ha retenido la corrección de primer orden en la pendiente, que deja de ser despreciable para $M\gg\ell^3$.

### 2. Escalas y costo energético

Se mantiene toda la notación de [05, §§2–5]. El estado marcado en tiempo inverso tiene perfil $y_i=A_i-A_{i-1}$ y etiqueta de la canónica. Para una inserción en tiempo $z$, la medida $d\nu_z$ suma en $h\in J$ la ley ordinaria en el evento pivote de predecesor $h$. La acción sobre un test $f$ después del traslado de aristas es
$$
 \int W f(T_h y,h)\,d\nu_z,\qquad
 W=\sum_{j=0}^{n_0}g_p(j)W_j,\quad
 W_j={\bf1}_{\{U_j=V_j=0\}}.
$$
Aquí $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$ en el corte temporal, distintos de la duración $V_J$ de §1. Se usan [05, (2)–(4)] sin cambio. La masa integrada de los pivotes es $\le C M\lambda$ por Mecke. El costo de la martingala y del traslado, en segundo momento o en norma dual cuadrática integrada respectivamente, es $\le K q$. En efecto la cota por fila de [08, §5] para las omisiones de las filas de $J$ y sus vecinas es uniforme en este rango y no depende de la nueva cuenta.

Las fibras de [05, (5)] se toman a tamaños $n=2^i n_0$ hasta el mayor $n_*\le\sqrt q$, de modo que
$$
 n_*\asymp\sqrt q,\qquad n_*\le C' M^{5/12}.                      \tag{2}
$$
La condición de extremo en el intervalo de índices se cumple por los márgenes. La suma de los gastos por escala podrá llevar un polilogaritmo.

**Reducir la multiplicidad de la proyección.** Sea $E=\{U_{n_0}\ge1\}$. Se usa también para las fibras de tamaño $2n$. En una fibra cualquiera de tamaño $n\ge n_0$ se puede restringir a $E$, si es no vacía. Se añade sólo un piso $U_{n_0}\ge1$, y en la fibra inicial lo decide el extremo. La prueba de [05, (7)] para dos caminos con barreras fijas sigue valiendo. La barrera adicional se incorpora al menor recorrido posible del camino inferior. Los giros dobles se mantienen y su descomposición en dos simples, primero en la curva libre, sigue respetando la nueva pared.

Para una familia exterior de fibras y un peso $b$ centrado bajo la ley condicional de cada fibra **restringida a $E$**, la densidad $\mathcal B$ de la acción de $\mathbf1_E b$ en esas fibras cumple
$$
 \|\mathcal B\|_{-1,z}^2
 \le C n_0\int_{\rm fibras}(3+n+X+Y')^2
                         \mathbb E_n({\bf1}_E b^2)\,d\nu_z,         \tag{3}
$$
donde $\mathbb E_n$ sigue indicando la media de la fibra entera y $X=U_n,\ Y'=V_n$. En efecto en la proyección a las aristas reales de [05, §3] basta indicar el primer índice $j_0>0$ con $U_{j_0}>0$ para invertir $T_h$. En la fibra restringida $j_0\le n_0$. El único cambio en el argumento es la multiplicidad, que ahora no excede $n_0$. La masa de cada arista de la fibra tras integrar se sigue dominando por la suma sobre originales que llevan a la arista verdadera de etiqueta $h$ y canal $h+i$. Al utilizar Poincaré en la fibra restringida se multiplica su ley normalizada por la masa original de $E$ en ella. Se obtiene la integral de (3), sin dividir por esa masa en el resultado. Es importante cambiar el dominio antes de Poincaré. Descartar gradientes a posteriori donde faltara $E$ no se justificaría para tests arbitrarios.
### 3. Fibras buenas

Los eventos exteriores $G_n$ son los de [05, (8)] con $a_n=\sqrt{n\Lambda}+\Lambda$. La comparación de pendientes [05, (10)] se mantiene hasta (2), incluido el índice $-1$. En el corredor de anchura $K\lambda M^{2/3}$, los errores por cambio de media divididos por $D$ son
$$
 O\big(n\sqrt\Lambda M^{-1/4}+n^2/M+n K M^{-1/3}\big)=O(a_n).
$$
Se usa $\sqrt n M^{-1/4}\le C M^{-1/24}$ y $\sqrt n K M^{-1/3}=o(1)$. Por tanto se mantienen las constantes de la prueba de [05, §4] y la herencia
$$
 \int_0^{M\lambda}\nu_z(G_{2n}\cap G_n^c)\,dz=O_A(\ell^{-A}).       \tag{4}
$$
Se sigue eligiendo el segundo umbral de tubo grande respecto del primero.

Sea $S_n=\mathbb E_n W$ y $S_n^E=\mathbb E_n(W\mid E)$ donde exista. En $G_n$ se tiene
$$
 |S_n|\le K p^2/n,\qquad
 \Pr_n(E^c)=O_A(\ell^{-A}),\qquad
 |S_n^E-S_n|=O_A(\ell^{-A}).                                     \tag{5}
$$
Se eligen los umbrales para la potencia de excepción que se requiera. Para la primera cota se mantienen **todos** los $0\le j\le n_0$ en la suma. Por [05, §5] se sacan las dos paredes a costo de potencia arbitraria, preservando el orden, de probabilidad $\ge1/n$. El evento de los $j$ ceros corresponde a $n-j$ en los conteos, a totales fijos. Cuando $n\ge n_0^3$, por la fórmula de $H_n$ y $n|H_n'|\le C H_n$ de esa nota y el cociente de factoriales,
$$
 \Pr_n(W_j=1)
   =v^j(1+O(K/n))+O_A(\ell^{-A}),\qquad
 v=\frac{n^2}{(n+X)(n+Y')},\quad |v-p|\le C p\sqrt{\Lambda/n}.
$$
En efecto la parte de una composición es $\prod_{l=1}^j(n-l)/(n+X-l)$, con error relativo $\le Cj^2/n$ frente a $(n/(n+X))^j$ cuando $j^2/n$ es pequeño. Si $n<n_0^3$ basta la cuenta de [05, (12)] porque $np=O(1)$ y $K$ puede absorber cualquier potencia fija de $n_0$. Al sumar se emplea
$$
 \sum_{j\ge0}g_p(j)v^j=\frac{(v-p)^2}{(1-v)^2},\qquad
 \sum_{j\ge0}|g_p(j)|v^j\le C p^2 .
$$
La cola después de $n_0$ cuesta menos que cualquier potencia. Esto evita el error $p^3$ de truncar después del índice dos. Para $E^c$ basta en la primera composición sin paredes la probabilidad de que las primeras $n_0$ entradas sean cero, a lo sumo $(C/D)^{n_0}$ si $n>n_0$, y cero si $n=n_0$ en $G_n$. Se paga un factor $n$ por el orden y el error arbitrario por las paredes. Dado $|W|\le K$ resulta (5).
### 4. Volumen de pivotes malos

Reforzamos la primera desigualdad de [05, (9)] a
$$
 p^2\int_0^{M\lambda}\nu_z(G_n^c)\,dz
       \le C_\alpha\ell^\alpha q\, n^{7/2} M^{-5/3}
             \qquad(\alpha>0).                                   \tag{6}
$$
Lo que se gana es un factor $n$. Se acota primero el volumen total de pivotes en tiempo a nivel $h$ fijo, sin restringir al mal tubo. Después se detecta su fallo en una malla temporal más gruesa.

Por [05, §§2 y 4], en un pivote $A_h(z)+C_h(z)\ge L-1$, y se puede exigir $|z-h\lambda|\le K\lambda M^{2/3}$ y [05, (10)] para $j=-1$ a escala $n_0$, también cuando se analiza un tubo más ancho. Así
$$
 A_{h-1}(z)+C_h(z)\ge L-KD .
$$
Las dos caras de esta última suma son independientes, en el corte de filas antes de $h$. Las celdas de longitud $\lambda$ del corredor que contienen algún punto de esta desigualdad tienen momentos polilogarítmicos de todos los órdenes. Es la prueba de [12, (7)] a tamaño de celda $\lambda$, con tolerancia $K D$. Se recuerda por qué sirve el tamaño. Se agrupan celdas hasta longitud $\lambda\lceil\Lambda^b\rceil\ll w_M$, se usa (MC3) en el perfil izquierdo y se lo sube en la celda gruesa en $\lceil 2KD\rceil+2$ mediante reparto de sus dos vecinas. El cociente binomial es acotado inferiormente tomando $b$ grande, y en las imágenes se recuperan las celdas elegidas a distancia de una unidad por la repetición sobre máximos de [01, §2]. Las dos vecinas caben por los márgenes. Subdividir de nuevo cuesta sólo un polilogaritmo. Se concluye por Markov que para cada $\alpha'>0$, simultáneamente en $h\in J$, el volumen en $z$ de estos pivotes regulares es $\le C_{\alpha'}\ell^{\alpha'}\lambda$ con excepción de potencia arbitraria. Las excepciones de (10) anteriores sólo se necesitan a corte fijo antes de integrar. Se puede retirar del cálculo su volumen esperado despreciable por Fubini.

Para un pivote en $G_n^c$ que pasa las pruebas de pendientes de [05, (10)], se conserva como en [05, §4] la existencia de un nivel $i$ entre $O(n)$ niveles, una brecha de las dos primeras líneas en una de las caras hasta o desde $i$ de tamaño $\le H_1=K D\sqrt n$, y el techo
$$
 Z_i(v)\le L\le Z_i(z)+H_1\qquad \text{en todo }v
$$
en el corte de las dos caras disjuntas apropiadas. Aquí $Z_i=A_i+C_{i+1}$ en el primer caso y $Z_i=A_{i-1}+C_i$ en el segundo. Se redondea $z$ en el corredor a paso $n\lambda$. Como $n\ll M^{2/3}$, en el nivel considerado se permanece en el corredor de [07, (MC3)]. En ambas caras las tasas de referencia se pueden tomar iguales a $\mu$ con error de tasa $O_{\log}(1/s_M)$, y los signos son opuestos. Así la brecha y el techo se conservan en el punto de malla tras aumentar $K$, por (MC3) en longitud $n\lambda$ y cancelación de tasas. Estas excepciones sí se quitan simultáneamente.

En cada punto y nivel deterministas de la malla, el precio conjunto de la brecha y el techo es $\le K(H_1/s_M)^7$ por la prueba de [05, §4] con [08, §4]. Se usa la brecha cúbica en la punta, y en cada semiventana característica el orden de tres líneas condicionado al orden del par, con costo $K(H_1/s_M)^2$. El techo se cobra después de retirar los pisos como allí. La razón $H_1/s_M\le K\sqrt n/M^{1/3}$ decrece como potencia en (2). Uniendo los niveles y los $\le K M^{2/3}/n$ puntos, la probabilidad de ese testigo para $h$ dado es
$$
 K n(M^{2/3}/n)(\sqrt n/M^{1/3})^7=K n^{7/2}M^{-5/3}.
$$
Se multiplica por la cota simultánea de volumen de pivotes en $h$, se suma sobre $h\in J$ y se usa $p^2 M\lambda\le C q$. Con $\alpha'<\alpha$ resulta (6). El cálculo no condiciona los perfiles al suceso pivote.
### 5. Suma de escalas

Si $M\le\ell^3$ basta [05, (N)] con la extensión verificada en [revisión de 11, §4](revision_11.md) y el tamaño $O_{\log}(q M^{-1/3})=O_{\log}(\sqrt q)$ de la corrección lineal por [08, (2)]. Para $M\ge\ell^3$ el término inicial en $G_{n_0}^c$ cuesta en primera media por (6) y $|W|\le K$ a lo sumo
$$
 C_\alpha\ell^\alpha K q\,\ell^2 M^{-5/3}\le C_\alpha\ell^\alpha K\sqrt q .
$$
En $G_{n_0}$ se usa como en [05, §5] la proyección de $W$ sobre el exterior y la primera curva pasada. La acción sobre el test queda igual y el segundo momento en la fibra es $\le Kp^3$ por la cuenta de $W_2$ condicionado al pasado. Allí $E$ ya se cumple. Se paga $\le K M\lambda^2 n_0^3 p^3\le K' q$ en norma dual cuadrática integrada por el cambio a $S_{n_0}$.

Se telescopan los pesos $\mathbf1_{G_n}\mathbf1_E S_n^E$, definiendo $S_n^E=0$ en fibras sin masa de $E$. El primero coincide con $\mathbf1_{G_{n_0}} S_{n_0}$. Bajo la medida de pivotes restringida a $E$, los exteriores siguen anidados y
$$
 \mathbb E_{2n}(S_n^E\mid E)=S_{2n}^E .
$$
Por tanto la parte $\mathbf1_{G_{2n}}\mathbf1_E(S_n^E-S_{2n}^E)$ se cobra por (3). En $G_n$ el cuadrado de la diferencia allí es $\le Kp^4/n^2$ por (5). Fuera de $G_n$ se usa (4) y la cota bruta $K$, pagando los factores polinómicos con las potencias de excepción. El costo integrado en norma dual cuadrática es
$$
 K M\lambda\cdot \lambda n^2 p^4/n^2+O_A(\ell^{-A})
    \le K' q/\ell .
$$
No aparece el factor $n$ de la proyección anterior. El cambio de indicadores de $G_n$ a $G_{2n}$ cuesta en primera media, por (4)–(6),
$$
 C_\alpha \ell^\alpha K q\,n^{5/2} M^{-5/3}+O_A(\ell^{-A})
       \le C_\alpha\ell^\alpha K\sqrt q .
$$
Para la última desigualdad se usó $\sqrt q n^{5/2} M^{-5/3}\lesssim M^{35/24-5/3}=M^{-5/24}$. En la última escala el peso restante cuesta $\le K M\lambda p^2/n_*\le K'\sqrt q$. Se aplica [05, (2)] a los términos centrados y se suman las raíces de sus costos, añadiendo los términos de primera media y la martingala. Elegir $\alpha$ pequeño según $\epsilon$ prueba (1).

**Alcance.** El resultado es una primera media en una caja determinista. El término $p'(\lambda)(V_J-\lambda |J|)$ es aleatorio. Para $J$ igual a toda la altura formalmente se anularía, pero los argumentos de pivote usaron márgenes. Para obtener un resultado simultáneo hace falta conservar esa duración en cada transferencia y verificar que la suma de las duraciones en las piezas efectivamente utilizadas no introduce términos en los bordes.

---

<a id="capitulo-20"></a>

## [20] Costo individual, pisos con peso y decorrelación en todas las escalas

**13 de diciembre de 2026.** Extensión de [04, (E3)] a radios comparables con la altura y paso de esa estimación a una regla local. Se evita la pérdida debida a cobrar la separación de pisos sin exigir la omisión. Las diferencias entre radios de lectura sólo se suman en el cálculo de las medias contra tests.

### 1. Pisos en una omisión

Se considera una caja determinista de $M$ filas de Poisson independientes de tasa uno, $M\ge\ell^{1+c}$ con $c>0$ fijo, tiempo $M\lambda$ con $\lambda\asymp\ell$, tamaño a lo sumo polinómico fijo. Se usan $s_h=\sqrt\ell h^{1/3},\ w_h=s_h^2,\ q_h=h/\ell$, $D=\sqrt\lambda$. Para una fila $i$ con márgenes $\ge c_0M$ se usan la omisión $O_i$ por la canónica inferior, el costo individual $c_i$ y el último máximo privado $s$ de las dos caras $A,C$ como en [04, §§1–2]. $K$ permite potencias del logaritmo de la ventana que pueden cambiar en cada uso. Los fallos de potencia arbitraria se piden con margen suficiente para todas las uniones e integraciones.

Sea $H$ un radio temporal de orden al menos una potencia positiva, $H\le w_M\ell^{-\rho}$ con $\rho>0$ fijo. Escribimos $\mathcal P_H$ para el fallo de separación de las cuerdas y pisos de [04, (P)], con cualquier polilogaritmo fijo en el umbral. Entonces para cada $\epsilon>0$,
$$
 \Pr(O_i,\mathcal P_H)\le C_\epsilon\ell^\epsilon
                       \ell^{-1}\sqrt H/s_M .                      \tag{1}
$$
Si $H<\ell$, la propia (P) de [04] lo da porque $(\sqrt H/s_M)^4\le M^{-4/3}\le\ell^{-1}$. Para $H\ge\ell$, el fallo implica, salvo excepción arbitraria, una brecha de las dos primeras líneas libres de una de las caras $\le K\sqrt H$ en un punto de la malla determinista de paso $H$ en el corredor de $s$. En efecto el radio del corredor es $K w_M$ y [07, (MC3)] permite redondear el punto y conservar la brecha con el umbral aumentado. La desviación de la cuerda respecto del perfil se acota por el mismo módulo.

#### Reemplazar las últimas filas de una cara

Alrededor de $i$ tomamos una banda de $2n_0+1$ filas con $n_0=\lceil\Lambda^{12}\rceil$ como en [01, §2], y volvemos a muestrearla con relojes independientes, dejando las demás filas. En la cara izquierda se cambian las últimas $n_0$ filas. La lectura reflejada de la derecha tiene la misma descripción. Demostramos que una brecha $\le K\sqrt H$ en la malla anterior implica una brecha $\le K'\sqrt H$ en el **mismo sitio de la copia**, simultáneamente salvo excepción arbitraria en ambos entornos.

En ese sitio la caja de la cara tiene altura $\asymp M$, pendiente comparable y libre $L$. Por Greene hay dos cadenas disjuntas en marcas de peso total $\ge 2L-K\sqrt H$. Cada una tiene por tanto déficit $\le K\sqrt H$. Fijemos
$$
 h_0=\left\lceil\Lambda^B(n_0+\sqrt H/D)\right\rceil
$$
con $B$ grande fijo. Se tiene $n_0\le h_0=o(M)$, pues $\sqrt H/D\lesssim M^{1/3}$. Por [08, (2)] sus duraciones en las últimas $h_0$ filas son $\le C\ell h_0$. Se verifica la condición con $h_0^{-1/3}\sqrt{\Lambda+K\sqrt H/s_{h_0}}=o(1)$ tomando $B$ suficientemente grande. Se conservan los dos prefijos anteriores a las últimas $n_0$ filas. Si $v_1,v_2$ son las duraciones restantes respectivas, se tiene $v_1,v_2\le C\ell h_0$. En la copia se continúa cada cadena en una sola fila de las últimas $n_0$, distinta para cada una, por toda la duración que le queda. Son admisibles saltos de filas sin recoger marcas y ambas siguen disjuntas. La pérdida agregada es a lo sumo
$$
 K(1+\sqrt{\ell h_0})\le K' (D+\sqrt{D\sqrt H})\le K''\sqrt H .
$$
En efecto la cota superior del peso de cada cola se obtiene sumando en a lo sumo $n_0$ filas las desviaciones de cuentas en cualquier intervalo de longitud $\le C\ell h_0$, y la inferior de la nueva cola se obtiene en una sola fila. Sirve Chernoff en malla entera y monotonía, simultáneamente en los dos entornos. El último paso usa $H\ge\ell$.

El libre nuevo es a lo sumo $L+K D$, pasando una geodésica nueva al entorno anterior con el mismo argumento para una sola cadena. En este caso [08, (2)] directamente en las $n_0$ filas da duración $\le C\ell n_0$. Por la cota anterior del peso doble y Greene se obtiene la brecha afirmada, incluida la unidad de escalera. No se ha supuesto una desigualdad en sentido inverso para el entrelazamiento de las segundas líneas.

#### Cobro de la omisión

En la copia, el evento de brecha pequeña en alguno de los puntos deterministas de las dos caras tiene probabilidad
$$
 \le K(w_M/H)(\sqrt H/s_M)^3=K\sqrt H/s_M
$$
por [07, §3]. No se requiere ya localizar el último máximo en la copia. En el entorno original, salvo fallo arbitrario, la omisión obliga al ensayo de una sola fila de [01, §§2 y 5] en la banda elegida. Fijado el exterior, su probabilidad es $\le K Z/\ell$ con $Z$ la longitud de la lista exterior de celdas de entrada a esa banda. En efecto se usa la lista para una banda de altura polilogarítmica, con dos gradientes a cada lado en la llegada, umbrales constantes, costo por Mecke $K/\ell^2$ por unidad de tiempo y ventanas de longitud $K\ell$. Se entiende el ensayo con la localización y los requisitos de gradientes, sin imponer la regularidad del exterior dentro de la probabilidad. Los momentos de $Z$ de todos los órdenes son polilogarítmicos por [01, §2]. Se corta la lista en $\ell^{\epsilon/2}$.

El ensayo de la banda original y la brecha en la copia son independientes dados los relojes exteriores. Se retiran antes los eventos de regularidad conjunta usados para deducir ambas condiciones necesarias. Se aplica la cota condicional del ensayo, se integra la probabilidad de brecha en la copia y se agregan los errores. Esto prueba (1).
### 2. Decorrelación de un costo individual

Sea $\kappa_D$ la función de [03, (7)] evaluada en $\mu=1+1/D$. Para referencia, si $\Delta=|\lambda-\lambda'|/\ell$ y $A_0>0$ fijo,
$$
 |\kappa_D-\kappa_{\sqrt{\lambda'}}|
       \le K\ell^{-1/2}\Delta+O_{A_0}(\ell^{-A_0}),\qquad
 |\kappa_D-\kappa|\le C\ell^{-1/2}.                              \tag{2}
$$
En efecto el segundo enunciado es [03, (13)]. Para el primero en [03, (5)] se integra el módulo de la primera derivada sólo hasta $t=\ell^{2A_0+4}$, con costo $O_{A_0}(1+\log\ell)$, y se acotan ambas colas sin derivar por $O(\ell^{-A_0-2})$. En (7) de esa nota la raíz es suave y el denominador no se acerca a cero. No se ha integrado hasta infinito una mayorante que contiene $t^{-1}$.

Para todo $m$ con $\ell\le m\le c_0M/10$, y para cada familia de tests $Y_i$ de módulo $\le1$ legibles en la canónica y los relojes hasta la fila $i-1-m$, se tiene en cualquier conjunto determinista $\mathcal J$ con los márgenes de §1
$$
 \sum_{i\in\mathcal J}
  \big|\mathbb E[(c_i-\kappa_D\mathbf1_{O_i})Y_i]\big|
      \le C_\epsilon\ell^\epsilon q_M/s_m .                       \tag{3}
$$
Para esta cota se necesita que la contribución al error del fallo de pisos tras la selección en las ventanas de [04, §5] sea a lo sumo de orden $q_M/s_m$, incluso cuando $m$ es grande. La cota (1) a secas a radio máximo $H\asymp w_m$ da $q_M s_m/s_M$, que **no** es suficiente. La corrección es elegir el radio exigiendo a la vez la separación de los pisos, y cobrar el retorno con la brecha pequeña. Presentamos el detalle a continuación.
Denotemos por $G_i(W)$ la presencia en el último máximo privado $s$ de una brecha en alguna de las dos caras de tamaño $\le K\sqrt W$ (permitiendo un polilogaritmo fijo tan grande como se necesite). La prueba de (1) da
$$
 \Pr(O_i,G_i(W))\le C_\alpha\ell^\alpha
                      \ell^{-1}\sqrt W/s_M,                      \tag{4}
$$
pues para $W<\ell$ basta [04, (P)] con umbral mayor en la punta de cuerda. Se permiten ambos lados de la caída. Si $\mathcal R(a,u)$ es el retorno de [04, §4], para $a$ creciente como potencia y $a\le W\le w_m\ell^{-\rho}$ se tiene
$$
 \Pr(O_i,\mathcal R(a,u),G_i(W))
   \le C_\alpha\ell^\alpha
         \frac{(u+1)\sqrt W}{\ell\,s_M\sqrt a}+O_A(\ell^{-A}).
                                                                    \tag{5}
$$
En efecto se usa el desplazamiento de [04, (R1)] en las vecinas de la celda de $s$ de largo $a/4$. Se mantienen la omisión y $s$. Para un retorno futuro se sube el perfil $C$ y para uno pasado $A$. Si la brecha es la de la cara no modificada, queda fija. Si se modifica la primera línea de la cara de esa brecha, se conservan su piso y todo lo inferior, y la primera se sube en $\le\sqrt a$ en $s$. En las imágenes se tiene por tanto el evento de (4) con el polilogaritmo aumentado. La multiplicidad es $\le C(u+1)$ pues el máximo privado en la celda es afín en el reparto binomial y el máximo de los candidatos lejanos queda fijo en ese reparto. Se usan los candidatos con última marca lejana en el futuro y primera marca lejana en el pasado, además de los cruces sin visita. Cuando $u$ supera $\sqrt a$ se aplica (4) directamente. Los pesos binomiales y el número de imágenes se estiman como en [08, §4], con la restricción de piso. Ninguna condición de regularidad interior de la fuente se exige en la imagen.

En particular no hace falta conservar los relojes crudos de la cara cuyo perfil se sube. Para ver con detalle que se conserva $O_i$, en el privado se sube el máximo en el incremento $j$ y el conjunto de cruces óptimos se contrae sin perder el último. Los pesos de todas las visitas suben a lo sumo en $j$, pues sólo consultan esa cara en un extremo de la visita, y la exigencia estricta para una visita futura en [04, §2] se conserva. La fila privada y la otra cara no se tocan. El último cruce en la imagen distingue la celda en la suma de imágenes. La brecha de [04, (P)] en la fuente se cambió por la condición en el propio $s$ antes de variar la curva, usando (MC3) y su excepción de potencia arbitraria.

**Elección conjunta.** En [04, §§3 y 5] usamos la malla de radios con $\sqrt H_{\min}=\ell^\rho$, $\sqrt H_{\max}=s_m\ell^{-\rho}$ y cocientes de raíces sucesivas $\le\ell^{2\rho}$. Se elige el mayor que pasa el test (F) de esa nota **y** la separación de los cuatro pisos de §1. Esto se decide en los datos $\mathcal D_H$ de [04] con la marca privada y los dos valores $I(H)$ fijados. Se puede exigir la regularidad de los extremos de [04, (T)] en esos datos, pues sus fallos en el ambiente se pagan por la excepción arbitraria. La elección en la ley restringida a $O_i$ es medible antes de comparar los puentes, por el anidamiento de esos datos. El test del prefijo se prolonga como en [04, §3], sin condicionar las estimaciones de puentes a su regularidad interior. Al fallar todos los radios, en la escala mínima se paga [04, (R2)] o (4), de costo conjunto
$$
 \le C_\alpha K\ell^{\alpha+\rho}/(\ell s_m)
$$
por fila, usando $\Pr(O_i)\le K/\ell$ y $s_m\lesssim s_M$.

A radio elegido no se paga ningún fallo de pisos en [04, (E1)–(E2)]. Retirarlos y reponerlos en los datos separados cuesta una excepción de potencia arbitraria por [03, §3]. Para el radio máximo, la estimación (E1) sin ese sumando cuesta $K\Pr(O_i)/\sqrt H$. Para cada radio menor, sea $W$ el inmediatamente mayor. El fallo de (F) a ese radio da [04, (R2)–(R3)] con $b_W=K\sqrt W$ y se paga exactamente como en (E2). En el otro caso se tiene $G_i(W)$ en regularidad. Al repetir la prueba de (E2) se obtienen las cotas siguientes.

* Para el error $K/\sqrt H$ de [03, (8)] se multiplica por (4), a costo $\le C_\alpha K\ell^\alpha\sqrt{W/H}/(\ell s_M)$.
* El error $K/(1+j)$ con $j=J(H)$ se suma por niveles diádicos hasta $\sqrt H$. En $j\le u$ se tiene $\mathcal R(H/2,u+1)$ por la prueba de [04, (E1)] y se usa (5). Por encima de $\sqrt H$ basta el punto anterior.
* Si la palabra de prefijo que se retira es larga, hay un retorno a distancia $H/(10\Lambda^{C_2})$ con tolerancia polilogarítmica. Si al pasar del mínimo de la ventana al físico cambia una cola a umbral polilogarítmico, hay un retorno a distancia $H$ con esa tolerancia aumentada en uno. En ambos casos se usa (5), reponiendo los pisos antes de estimar en la ley original. El umbral polilogarítmico domina simultáneamente los costos individuales por la inserción de [01, §5].

En estas tres cuentas el precio por radio es a lo sumo $C_\alpha K\ell^\alpha(1+\sqrt{W/H})/(\ell s_m)$ más las excepciones. Los rangos de [04, (R2)–(R3)] para este $m$ sólo usan bloques de altura comparable con $m$ en las dos caras, con espacio por $m\le c_0 M/10$, y tolerancias $\le K\sqrt W\ll s_m$. La lectura local en el retorno corto está en la cara conservada del ensayo de disjunción. Los radios temporales son $\ll w_M,w_m$ con margen. Así se incluyen las alturas polinómicas y $m$ comparable con $M$. Se eligen $\rho,\alpha$ suficientemente pequeños según $\epsilon$ y se suman las filas, los radios y los umbrales como en [04, §5]. Resulta (3).
### 3. De las visitas globales a una misma regla local

Para un entero $u\ge\ell$, sea $\widehat c_i^{\,u}$ el costo individual entre dos marcas canónicas a lo sumo a $u$ filas de $i$, una de fila menor y la otra mayor, conservándolas y exigiendo una visita en $i$. Se usa cero si la canónica visita $i$. En otro caso se minimiza la pérdida de la sustitución, con tope $K_*$ que se asigna también a la falta de candidato. Fijamos por ejemplo $K_*=(\log(2+\ell))^{200}$, suficiente para las inserciones de [01, §5] a cualquier grado polinómico fijo tras aumentar $\ell$. Se usa el mismo tope en todos los radios. La regla es boreliana e invariante al trasladar el tiempo y sólo requiere los relojes y la canónica en esas filas. Para (6) se amplía el alcance de §1 a toda altura polinómica $M\ge\ell$. Si $i$ dista al menos $2u$ de las puntas en una caja determinista y tiene márgenes de proporción fija, entonces
$$
 \mathbb E|c_i-\widehat c_i^{\,u}|\le K/(\ell s_u).                \tag{6}
$$
Se repite la cuenta de [10, (8)] por fila usando [08, §5] en este rango ampliado. Una omisión tiene probabilidad $\le K/\ell$ y la inserción de [01, §5] da $c_i\le K_*$ salvo fallo arbitrario, pues hasta una marca a distancia temporal $O(\Lambda)$ se sacrifican marcas de $O(\Lambda^{12})$ filas por [08, (2)], con $O(\Lambda)$ marcas por fila. A ambos lados de $i$ se consideran la última marca común antes de esa fila y la primera después, con extremos ficticios si faltan. Si ambas son reales y están dentro del radio, el óptimo de una visita individual da entre ellas un candidato de costo $c_i$ por sustitución. Una discrepancia, salvo fallo arbitrario, exige una omisión y un arco de un óptimo individual que excede el radio en algún lado. En una banda determinista de altura comparable con $u$ a ese lado hay dos cadenas disjuntas en marcas de déficit polilogarítmico. Se usan [08, §§2–4] a escala $u$ con costo la omisión, de probabilidad $\le K/\ell$. La suma en la malla es polilogarítmica y $c_i\le K_*$ salvo la excepción pagada por momentos.

Fijemos $r$ diádico en $[\ell,\ell^2]$ y usemos todos los $h=2r,4r,\ldots,h_*$ hasta el mayor $\le\ell^{150}$. Sea
$$
 W_{i,h}=\widehat c_i^{\,h}-\widehat c_i^{\,h/2}.
$$
El puntaje es de módulo $\le K_*$ y no positivo. Para [12, (G)] se toma la banda de $9h$ filas con $i$ en su centro, redondeando la fila hacia abajo. Se puede situar la fila en el centro del bloque central de $h$ filas, de modo que $[i-h,i+h]$ quede en las $3h$ filas de lectura. El precio de (G) es
$$
 g_h=1/(\ell s_h).
$$
En efecto en los vértices de los recortes deterministas, con márgenes de más de $2h$ desde $i$, (6) da ese precio salvo un polilogaritmo. Se aplica (TRm) al módulo del puntaje, como en [10, (11)]. Se conserva la misma diferencia de costos entre marcas canónicas al coincidir en el tramo leído.

Escribamos $z_h(\lambda)$ para la media de [12] de ese puntaje, con precisión de (3) de dicha nota fijada por ejemplo en $\ell^{-200}$ antes del horizonte. Definimos
$$
 \varphi_r(\lambda)=-\sum_{2r\le h\le h_*}^{\rm diádico} z_h(\lambda).
$$
Se tienen para cada $\alpha>0$
$$
 |\varphi_r(\lambda)|\le C_\alpha\ell^\alpha/(\ell s_r),\qquad
 \ell|\varphi_r(\lambda)-\varphi_r(\lambda')|
 \le C_\alpha\ell^\alpha(\ell^{-1/2}\Delta+\ell^{-100}) .           \tag{7}
$$
Se usa [12, (1), (3)] y $h^{1/3}/s_h=\ell^{-1/2}$, con suma logarítmica en el cambio de pendiente.

Para raíces de altura $M\le 2\ell^{120}$ en el rango de §1 y $r\ell^\gamma\le m\le c_0 M/10$ con $\gamma>0$ fijo, vale
$$
 \boxed{\ 
 \sum_{i\in\mathcal J}
 \left|\mathbb E\big[(\widehat c_i^{\,r}
       -\kappa_D\mathbf1_{O_i}-\varphi_r(\lambda))Y_i\big]\right|
       \le C_\epsilon\ell^\epsilon q_M/s_m .
 \ }                                                              \tag{8}
$$
En efecto sea $h'$ el mayor diádico de la lista con $h'\le m/100$. Se descompone
$$
 \widehat c_i^{\,r}-\kappa_D\mathbf1_{O_i}-\varphi_r
  = c_i-\kappa_D\mathbf1_{O_i}
    +(\widehat c_i^{\,h'}-c_i)
    -\sum_{2r\le h\le h'}(W_{i,h}-z_h)
    +\sum_{h'<h\le h_*} z_h
$$
con las sumas diádicas. Se usa (3) para el primer término, (6) para el segundo y la primera de [12, (1)] para la cola. Si $h\le m\ell^{-\gamma'}$ para $0<\gamma'<\gamma/2$, el test $Y_i$ puede leerse hasta $m/2$ filas antes de la banda de $9h$ y se aplica [12, (2)] con ese retardo redondeado, de precio
$$
 C_\alpha\ell^\alpha g_h s_h/s_m=C_\alpha\ell^\alpha/(\ell s_m).
$$
Para los otros tamaños de la suma centrada basta la cota de módulos en (6) y [12, (1)], a lo sumo $C_\alpha\ell^{\alpha+\gamma'/3}/(\ell s_m)$. Se eligen $\gamma',\alpha$ pequeños según $\epsilon$ y se suman los precios. Se trata de productos con un test por fila. No se ha reemplazado una suma física por la suma de los módulos de todas las discrepancias grandes en una caja aleatoria.

---

<a id="capitulo-21"></a>

## [21] Dos sumas canónicas con su duración efectiva

**13 de diciembre de 2026.** Se amplifican [18, (1)] y [20, (8)]. El término de duración del conteo se conserva al transferir a extremos móviles. La suma de costos locales se separa en indicadores de omisión y una diferencia centrada que sólo se prueba contra el prefijo.

### 1. Enunciados

En las ventanas polinómicas de [08], con los dos límites laterales y canónica inferior de últimos cruces, escribimos
$$
 p(\lambda)=(1+\sqrt\lambda)^{-2},\quad D=\sqrt\lambda,\quad
 d(\lambda)=\kappa p'(\lambda),\quad
 B(u)=1+\sqrt{q_u},\qquad q_u=u/\ell,\quad s_u=\sqrt\ell\,u^{1/3}.
$$
Se usa la ley de filas independientes de Poisson de tasa uno. Para un intervalo $J$ de $u$ filas en la canónica de una caja de pendiente temporal $\lambda\asymp\ell$, sea $V_J$ su duración y $N_J$ la cuenta de omisiones. La altura de la caja madre puede ser de cualquier grado polinómico fijo. Sean
$$
 \begin{split}
 A(J;\lambda)&=N_J-p(\lambda)u-p'(\lambda)(V_J-\lambda u),\\
 Z(J;\lambda)&=\sum_{i\in J}
     (\widehat c_i^{\,r}-\kappa_D\mathbf1_{O_i}-\varphi_r(\lambda)).
 \end{split}
$$
En la segunda línea se usan las definiciones de [20, §3]. Se pide que $J$ ampliado en $r$ filas de cada lado permanezca en la caja madre para leer $Z$. Para $A$ se permiten también extremos en el borde de la madre.

Para todo $\epsilon>0$, con $\delta>0$ suficientemente pequeño según $\epsilon$ y $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$, se tiene simultáneamente para $1\le u\le\ell^6$
$$
 |A(J;\lambda)|\le C_\epsilon\ell^\epsilon B(u),\qquad
 |Z(J;\lambda)|\le C_\epsilon\ell^\epsilon B(u).                   \tag{1}
$$
Las excepciones son de potencia arbitraria y la primera cota no depende de $r$. En particular, para $J$ con márgenes de lectura, sea
$$
 a_r(\lambda)=\kappa_D p(\lambda)+\varphi_r(\lambda).
$$
Entonces en el mismo sentido
$$
 \left|\sum_{i\in J}\widehat c_i^{\,r}
       -u a_r(\lambda)-d(\lambda)(V_J-\lambda u)\right|
       \le C_\epsilon'\ell^\epsilon B(u).                         \tag{2}
$$
Además, en la caja auxiliar de [15, (1)] con $M_0=\lceil\ell^{120}\rceil$, para toda fila con márgenes de proporción fija,
$$
 \left|\mathbb E\widehat c_i^{\,r}-a_r(\lambda)\right|\le\ell^{-30}.
                                                                    \tag{3}
$$
Se distinguirá la hipótesis sobre el tamaño de $J$ en (1)–(2) del cálculo de una media en (3).

### 2. Cambios de pendiente

Si $u\ge\Lambda^{12}$, por [08, (2)] simultáneamente
$|V_J-\lambda u|\le K\ell u^{2/3}$ con $K$ polilogarítmico ajustable. Se puede aumentar la potencia del mínimo de $u$ si fuera necesario. Para $u$ menor se acota $V_J$ por la duración de un intervalo ampliado a ese mínimo o la de toda la madre si es más corta. Esto da $V_J\le K\ell$ en ese caso. Además por [08, (5)] se tiene $N_J\le C_\alpha\ell^\alpha(1+q_u)$ para toda $\alpha>0$.

En los grupos de tamaño $u$ que crece como potencia se compararán dos pendientes $\lambda,\lambda'$ con $\Delta=|\lambda'-\lambda|/\ell\le K u^{-1/3}$ y una duración como la anterior. El cambio de $A$ sobre las mismas marcas y cortes es $\le K q_u u^{-2/3}$, pues $|p''|\le C/\ell^3$ y el término lineal se cancela. En detalle, para $x=V_J/u$, se compara $p(\lambda)+p'(\lambda)(x-\lambda)$ y la tangente en $\lambda'$ por sus dos restos contra $p(x)$. El cambio de $Z$ es, por [20, (2), (7)] y la cuenta anterior, a lo sumo
$$
 C_\alpha K\ell^{2\alpha}\big[1+q_u\ell^{-1/2}u^{-1/3}\big]
     \le C_\alpha'K\ell^{2\alpha} B(u),                            \tag{4}
$$
pues $q_u/s_u\le\sqrt{q_u}$ hasta $\ell^6$. También $q_u u^{-2/3}\le\sqrt{q_u}$ en este rango. Esta verificación usa la duración del mismo tramo de la canónica, no la de otra geodésica con los extremos redondeados.

### 3. Primera media recuperada bajo (1) anterior

Fijemos $\eta\in(0,\min(1/100,\epsilon/2))$, un paso $d_0\in(0,\eta/100)$ y $\delta<d_0/10$. Supongamos (1) simultánea hasta longitud $u_0$, con pérdida $C\ell^\eta$. Es suficiente pedir esa cota con un valor fijo de $\eta$ durante toda la inducción. Para $\ell^{1+d_0}\le u\le u_0$ tomamos una caja **determinista** de $M$ filas con $u\ge M/2$, tira $J$ de longitud $u$ y márgenes $\ge c_0M$, $c_0>0$ fijo. La media del módulo de $A$ vale $\le C_\alpha\ell^\alpha B(u)$ para todo $\alpha>0$ por [18, (1)] con $M\le2\ell^6$. Para el otro término se tiene
$$
 \mathbb E|Z(J;\lambda)|\le C'\ell^{3\eta/4} B(u).                 \tag{5}
$$

En efecto, numerando las filas de $J$ consecutivamente, sea $X_i$ el sumando de $Z$, $P_j$ su suma hasta $j$, cero antes de empezar. La cota de omisión de [08, §5], el tope polilogarítmico en [20] y (7) de esa nota dan
$$
 \sum_{i=1}^u\mathbb E(|X_i|+X_i^2)\le K q_u .
$$
En [20, (7)] se puede elegir el exponente tan pequeño que $|\varphi_r|\le C/\ell$. Para $a=\ell^{2\eta/3}B(u)$ y $\Phi(x)=\sqrt{a^2+x^2}$ usamos la misma descomposición de Taylor que en [13, §2]. El precio de segundo orden es $Kq_u/a$. Se acota el primer orden por la suma de los módulos de las esperanzas de $X_i$ multiplicado por
$$
 T_{i,k}=\Phi'(P_{i-k})-\Phi'(P_{i-2k}),
 \qquad k=1,2,4,\ldots,\quad k<u.
$$
Se recorta este factor a módulo $C\ell^\eta B(k)/a$ por la hipótesis simultánea sobre las sumas de hasta $k$ filas en la misma raíz y $\|\Phi''\|_\infty\le1/a$. La diferencia se paga en esperanza por los topes y la excepción arbitraria.

Si $k\ge\ell^{1+2\delta}$ se toma en [20, (8)] $m=\lfloor c_1 k\rfloor$ con $c_1>0$ suficientemente pequeño según $c_0$. Las filas requeridas llegan a lo sumo hasta $i-k+r$ en la numeración de la tira. Se satisfacen los requisitos de lectura incluso en los bordes de $J$, con $m\ge r\ell^{\delta/2}$. Se usa el test recortado dividido por su cota. El precio total a este $k$ es
$$
 C_\alpha\ell^{\eta+\alpha}\,(q_u/a)\, B(k)/s_k.
$$
Para los otros $k$ se usa la primera media de $|X_i|$ y $B(k)\le 2\ell^\delta$, con precio $\le C K\ell^{\eta+\delta}q_u/a$. Como $B(k)/s_k\le C$ hasta $\ell^6$, al sumar los términos y añadir $a$ y el precio de segundo orden se prueba (5), tomando $\alpha<d_0$. No se multiplicó el test por ningún indicador del evento de truncamiento global.
### 4. Transferencia y amplificación

En la situación de §3, para celdas de extremos de ancho $\le w_M$ y diferencia de centros $M\lambda_0+O_{\log}(w_M)$,
$$
 \mathbb E\sup_{x,y}\big(|A(J;\lambda_0)|+|Z(J;\lambda_0)|\big)
       \le C''\ell^{4\eta/5} B(u),                                \tag{6}
$$
donde se leen en la canónica entre $x,y$ **todos** los tiempos que entran en $V_J$. Para que sea un puntaje local incluso en los recortes, se busca en la tira ampliada en $r$ filas la primera marca recogida después de cada corte de borde, en el sentido de las filas. Si falta alguna, se puede usar cero para $A$. En el evento simultáneo de [08, (2)] se encuentran ambas, pues en un tramo de $r$ filas sin marcas se podría completar una subfranja con duración cero. La excepción se paga en el supremo por los topes polinómicos de cuentas de filas omitidas, tiempos de la ventana y reglas truncadas. Se usa (TRm) como en [13, §2], con pérdida polilogarítmica y [07, (B3)]. Cada recorte conserva márgenes proporcionales mayores que $r$, $u\ge M'/2$ para la altura recortada $M'$, y la pendiente de cada vértice cumple la hipótesis de (4) con $\lambda_0$. Se aplican §3 y (4) con $\alpha$ pequeño. Cambiar el parámetro en el **mismo** vértice no requiere conocerse los cruces de otra caja.

Para el inicio de la inducción hasta $u\le\ell^{1+3d_0}$ se usan (SP), las duraciones de §2 y $|X_i|\le K\mathbf1_{O_i}+C/\ell$. Dan (1) con exponente $\eta$, eligiendo la potencia de (SP) menor que $\eta/4$. Desde $u_0\ge\lfloor\ell^{1+3d_0}\rfloor$ se trata $u_0<u\le \min(\ell^{d_0}u_0,\ell^6)$. Se divide la tira en $b_0=\lceil2\ell^{d_0}\rceil$ grupos equilibrados de alturas $u_i\asymp u/b_0$ con $\ell^{1+d_0}\le u_i\le u_0$. Los grupos de los extremos se pagan por la cota anterior al costo $O(\ell^\eta b_0^{-1/2} B(u))$ pues $B(u_i)\le C b_0^{-1/2}B(u)$ en este rango. Se usan las duraciones auténticas de la madre. La aditividad de $A$ resulta de que las duraciones se suman exactamente, incluso si uno de los extremos es físico.

En los grupos interiores se toma una ampliación de $\lfloor u_i/4\rfloor$ filas a cada lado para la caja de (6). Las lecturas están dentro de ella. Se redondea la entrada a la tira a la malla unitaria y la pendiente de la madre a paso $\ell^{-P-3}$ con $P$ un grado que domina todos los tamaños. El costo agregado de redondear la pendiente en los puntajes es despreciable frente a $B(u)$ por (2) y (7) de [20], las cotas de §2 y el paso de malla. En concreto se puede usar la cota polinómica del número de filas y $V_J\le K\ell u$ en la tira, y sumar las discrepancias de ambos términos. El residuo $\ell^{-100}$ de [20] se aplica a $u\le\ell^6$. Como en [13, §3], fijados los datos redondeados, se cubre la entrada de cada ampliación en un radio $K w_u$, y la salida en un radio $K w_{u_i}$ dada la entrada. Se necesitan $\le K b_0^{2/3}$ pares de celdas de (6). Todo esto es simultáneo por [08, (2)]. Se usa herencia de la canónica entre los cortes de la ampliación.

Se toma en cada ampliación el máximo de los supremos de (6), recortado en $C_1\ell^\eta B(u_i)$. Para los términos reales ese tope basta por la hipótesis en la caja madre a tamaño $u_i$ y el redondeo de pendiente. Por (6) la suma de las esperanzas es $\le C K b_0^{5/3}\ell^{4\eta/5}B(u)=o(\ell^\eta B(u))$. El tope común es $C'\ell^\eta b_0^{-1/2}B(u)$. En cada clase módulo tres las ampliaciones tienen filas disjuntas, y los máximos recortados son independientes con los datos redondeados fijos. El argumento exponencial de [13, §3] da fallo $\le\exp(-c b_0^{1/2})$ para el umbral $\ell^\eta B(u)/6$ por clase. Se toma la unión polinómica como allí y se agregan los fallos simultáneos previos. Esto prueba la hipótesis en la altura siguiente y por iteración finita prueba (1).

Para (2), sumar los dos controles con factor $\kappa_D$ en el primero da el término de duración con coeficiente $\kappa_D p'$. Cambiarlo a $d$ cuesta por [20, (2)] y §2
$$
 K\big(1+\ell^{-1/2} q_u u^{-1/3}\big)\le K B(u).
$$
Se ajusta la potencia de entrada en (1) para obtener (2) con la pérdida pedida.

### 5. La caja auxiliar de gran altura

En $M=M_0$ probamos primero que para cada fila de márgenes $\ge c_0 M$,
$$
 \left|\Pr(O_i)-p(\lambda)\right|\le \ell^{-33}.                 \tag{7}
$$
Para ello se necesita una cota más débil que (1) en una tira central **determinista** de longitud $\lceil M/2\rceil$. En [18] se detiene en el mayor $n_*\le M^{1/3}$ de la lista. Todas las comparaciones de §3 y §4 de esa nota valen pues $n_*\le M^{5/12}$, y se suma la serie completa de $g_p$. El costo de martingala y los costos de energía de la fibra inicial y por escala dan $K\sqrt q$ en primera media, $q=M/\lambda$. El precio del mal tubo de inicio es $\le C_\alpha\ell^\alpha K q\ell^2 M^{-5/3}$ y los cambios de indicador cuestan $\le C_\alpha\ell^\alpha K q M^{5/6-5/3}$ por [18, §5]. Queda $Kq/n_*$ y la corrección lineal de tamaño $K q M^{-1/3}$. Con $\alpha<1$ y el número logarítmico de términos esto da
$$
 \big|\mathbb E N_J/|J|-p\big|\le\ell^{-37}
$$
para la mitad central y $\ell$ grande. Este argumento no extrapola el enunciado de [18] de error $\sqrt q$ más allá de su rango.

Para trasladar la media se usa [12] para el indicador de omisión en la fila central de una banda de $9\lceil\ell\rceil$ filas. Se tiene (G) con $g=1/\ell$ por [08, (6)]. Tomando el test uno y un retardo igual a una fracción pequeña fija de $M_0$, todas las probabilidades de omisión de la mitad central y las de las filas de márgenes $c_0 M_0$ difieren de la misma media en
$$
 C_\alpha\ell^\alpha \ell^{-1}(\lceil\ell\rceil/M_0)^{1/3}.
$$
Esto prueba (7).

Para usar [20, (8)] por fila observamos que su **prueba**, además de la conclusión agregada, da la cota $C_\alpha\ell^\alpha/(\ell s_m)$ individualmente para $Y_i=1$. En efecto en [20, §2] cada término de la prueba de (3) ya es $\le C_\alpha\ell^\alpha/(\ell s_m)$ en cada fila con esos márgenes, y en [20, §3] cada discrepancia tiene la cota por fila allí indicada. Se toma $m$ una fracción pequeña de $M_0$, admisible en [20, (8)]. Por (7) y la acotación de $\kappa_D$, se deduce (3).

**Regularidad del centro parcial.** Para $\Delta=|\lambda-\lambda'|/\ell$ se tiene por [20, (2), (7)] y las dos derivadas de $p$
$$
 \ell\left|a_r(\lambda')-a_r(\lambda)
                -d(\lambda)(\lambda'-\lambda)\right|
 \le C_\alpha\ell^\alpha
           \left(\Delta^2+\ell^{-1/2}\Delta+\ell^{-10}\right).
                                                                    \tag{8}
$$
En efecto se usa la expansión de $\kappa p$ y se cobra la variación de $(\kappa_D-\kappa)p$ por la diferencia de cada factor por separado. El módulo restante de $\varphi_r$ ya tiene la ganancia $\ell^{-1/2}$. La potencia de precisión de [20] se fijó antes del horizonte en [12].

---

<a id="capitulo-22"></a>

## [22] Visitas con sustracción de una función afín y separación de caminos

**13 de diciembre de 2026.** Lema para superar el umbral $9/11$. Se supone una cota centrada para las visitas **completas** hasta una altura. Se deducen controles para las visitas de intervalos con duración variable y la versión de [14] necesaria con esa sustracción. Se mantiene la ley de Poisson independiente por filas, y la simultaneidad en ventanas polinómicas de [08].

### 1. El costo que se restringe

Sean $3\le Y<6$ fijo, $\ell\le H_*\le\ell^Y$, $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $B_h=1+\sqrt{q_h}$. Las pendientes temporales se comparan con $\ell$ en compactos fijos ampliables. Usamos
$$
 p(\tau)=(1+\sqrt\tau)^{-2},\qquad d(\tau)=\kappa p'(\tau)<0,\qquad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.
$$
En particular $|d(\tau)|\le C\ell^{-2}$ y $|d'(\tau)|\le C\ell^{-3}$. Sea $v$ un centro determinista boreliano que cumple
$$
 0\le v(\tau)\le C/\ell,\qquad
 \ell|v(\mu)-v(\tau)-d(\tau)(\mu-\tau)|
 \le C_\alpha\ell^\alpha\rho((\mu-\tau)/\ell)
                      \quad\text{para todo }\alpha>0 .           \tag{A}
$$
Puede depender de $\ell$. Sea $0<\theta<\min(1/100,(1-Y/6)/20)$. Suponemos la estimación simultánea para toda altura $h\le H_*$ y toda caja de pendiente comparable $\lambda$,
$$
 |D_{\rm total}-h v(\lambda)|\le C_\theta\ell^\theta B_h.          \tag{D}
$$
La potencia de excepción se toma arbitraria. Si la estimación está disponible con cualquier pérdida de potencia, se puede elegir $\theta$ arbitrariamente pequeño en esta nota.

En un intervalo $I$ de filas, incluida la posibilidad de que sea vacío, para una cadena con tiempos de cruce fijados sea $V_I$ su duración efectiva, la suma de las duraciones de sus filas. Sea $E$ un subconjunto de las filas inicial y final de la caja que pertenezcan a $I$. Esas filas se cargan igual que las demás de $I$, pero quedan exentas de la visita obligatoria. Para una referencia $\tau$ definimos
$$
 C_\tau(I,V_I)=|I|v(\tau)+d(\tau)(V_I-\tau |I|),\qquad
 T_{I,E}^\tau=\min_\gamma\left\{\operatorname{def}(\gamma)-C_\tau(I,V_I(\gamma))\right\},
                                                                    \tag{1}
$$
exigiendo las visitas a $I\setminus E$. La pérdida es relativa al libre de la caja y se minimiza también en los cruces. Escribimos $T_I^\tau$ si $E$ es vacío y se pone $+\infty$ en inviabilidad. Los tiempos de corte usan los dos límites de cada marca. El mínimo se alcanza si hay un camino, pues al desdoblar los tiempos de la palabra finita en sus dos lados se trabaja en una unión finita de intervalos compactos ordenados, con proyección continua al tiempo real. El orden de las coordenadas es cerrado. Las cuentas son constantes en cada trozo entre marcas, incluidos los lados pertinentes. Así los problemas se reducen a poliedros compactos con objetivo afín y las variables son medibles. Las representaciones con varias filas de duración cero usan el mismo orden de lados.

Con los cruces de una partición conservados, las duraciones se suman por filas, y los términos $C_\tau$ se suman exactamente. En particular la restricción de un óptimo de (1) a una subfranja es óptima entre sus cruces, con los conjuntos intersecados y la misma referencia, por sustitución. Si $I$ comprende toda la caja y $E$ es vacío, la sustracción es constante en el problema. En ese caso $T_{\rm total}^\lambda=D_{\rm total}-h v(\lambda)$.

### 2. Visitas de intervalos a partir de (D)

En una caja de altura $h\le H_*$ y pendiente $\lambda$, para toda referencia comparable $\tau$, $\Delta=|\lambda-\tau|/\ell$, y $l=|I|$, se tiene simultáneamente
$$
 |T_{I,E}^\tau|\le
 C_{\theta,\alpha}\big(\ell^\theta B_l+\ell^\alpha q_l\rho(\Delta)\big)
                      \qquad(\alpha>0).                          \tag{2}
$$
Para $l=0$ el costo es cero. Las cuentas de escala que usaremos son
$$
 q_l(l^{-2/3}+\ell^{-1/2}l^{-1/3}+\ell^{-10}+\ell^{-5/2})
       \le C B_l \qquad(1\le l\le\ell^6).                         \tag{3}
$$
En efecto el segundo sumando es $q_l/s_l\le\sqrt{q_l}$ y el último se compara por $\sqrt{q_l}\le\ell^{5/2}$.

**Signo alto.** Imponemos los cruces libres en ambos extremos de $I$ y visitamos todas sus filas en esa subcaja. Si $l\ge\ell$, su pendiente $\mu$ cumple $|\mu-\lambda|/\ell\le K l^{-1/3}$ por [08, (2)]. El costo es $\le C_\theta\ell^\theta B_l+l v(\mu)-C_\tau(I,\mu l)$. Se aplica (A) con un exponente menor que $\min(\alpha,\theta)/4$, y (3). Si $l<\ell$, se amplía $I$ si hace falta hasta altura $\min(h,\max(l,\lceil\Lambda^{12}\rceil))$ conservando la restricción canónica en el exterior. Por [08, (2)] o por ser la caja completa, la pendiente es comparable. Se imponen todas las visitas en esa ampliación. El costo sin sustracción es $\le C_\theta\ell^\theta$, y como la duración total de la ampliación es $\le C\ell^2$, el módulo del término sustraído es acotado. En este rango se puede obtener cualquier pérdida $\ell^{\theta'}$ por [06, §2] y [08, (5)].

**Signo bajo.** Por $d<0$ se tiene siempre $C_\tau(I,V_I)\le C l/\ell$. Para $l\le 2\ell$ esto basta. Si $l>2\ell$ y el valor de una rival es negativo, su déficit bruto $b$ es $\le C q_l$. Pongamos $J=I\setminus E$. Es un intervalo de longitud $l'\ge l-2$ y $C_\tau(I,V_I)\le C_\tau(J,V_J)+C/\ell$. Por [08, (2)] en $J$ la pendiente $\mu=V_J/l'$ es comparable, pues
$$
 (l')^{-1/3}\sqrt{\Lambda+b/s_{l'}}\le K l^{-1/3}+C\ell^{-3/4}.
$$
Liberamos $J$ entre los mismos cortes. El déficit restante $b'\ge0$ es a lo sumo $b$, y $b\ge b'+D_{\rm total}^J$ por sustitución. Aplicando [08, (2)] otra vez, a la cadena liberada,
$$
 \Delta_J=|\mu-\lambda|/\ell
     \le K l^{-1/3}+C\sqrt{b'/(\sqrt\ell\, l)} .                  \tag{4}
$$
Así, por (D) y (A) con $0<\alpha'<\min(\theta,\alpha)/5$,
$$
 b-C_\tau(I,V_I)\ge b'-C_\theta\ell^\theta B_l
     -C_{\alpha'}\ell^{\alpha'}q_l\big(\rho(\Delta)+\rho(\Delta_J)\big)-C/\ell .
$$
El término de $\Delta_J$ que proviene del primer sumando de (4) cuesta $\le C_\theta\ell^\theta B_l$ por (3). El cuadrado del segundo da $C\ell^{\alpha'-3/2}b'$ y su contribución lineal satisface
$$
 C\ell^{\alpha'-1/2}q_l\sqrt{b'/(\sqrt\ell\,l)}
       \le b'/4+C'\ell^{2\alpha'}q_l\ell^{-5/2}.
$$
Se absorbe mediante (3) y $b'$. Esto prueba (2). Como consecuencia, cuando $\Delta\le K h^{-1/3}$ se tiene $|T_{I,E}^\tau|\le C_\theta\ell^\theta B_h$ para todo intervalo, aunque su longitud sea menor que $h$.
### 3. Separación con referencia común

Fijemos una canónica de una caja madre de pendiente $\lambda$, una franja de altura $h\le H_*$ y una rival óptima de (1) entre sus propios tiempos en esa franja, con referencia $\tau$ tal que $|\tau-\lambda|/\ell\le K h^{-1/3}$. Si son disjuntas en marcas, vale la conclusión simultánea [14, (1)] para $h\ge\ell^{19/10}$. Los polilogaritmos de proximidad pueden fijarse arbitrariamente. No es necesario suponer pendiente comparable para la rival en la franja original.

Para verificarlo revisamos los dos lugares de [14] que usaban el costo de visitas.

* En la base de [14, §4], la falta de la fracción requerida da dos cortes cercanos a los libres a distancia $\asymp h$ uno de otro. La pendiente de la subcaja rival es entonces la de la madre con error relativo $O_{\log}(h^{-1/3})$. En ella el déficit bruto es $\le C q_h+C_\theta\ell^\theta B_h$ por (2) y la cota superior de $C_\tau$. Este déficit dividido por $s_h$ decrece como potencia en $h\le\ell^2$. Se aplica la misma separación de [08, §3] y persistencia en la vecindad del corte.
* Para los nueve cortes de [14, (4)], sean $U$ la caja de la rival entre primero y último y $U_i$ las ocho cajas entre cortes sucesivos. Se respetan los lados de los tiempos de la rival. Las pendientes de todas difieren relativamente de $\tau$ en $O_{\log}(l^{-1/3})$, con $l$ la escala de los hijos de [14, §3]. Al liberar las ocho visitas **de los ocho tramos**, es decir, todas las exigencias en ellos, el déficit restante frente al libre de $U$ es exactamente
$$
 T_{I,E}^{\tau,U} -\sum_{i=1}^8 T_{I_i,E_i}^{\tau,U_i}.
$$
En efecto las restricciones son óptimas para (1) y las sustracciones se anulan al restar. Este déficit es $\le C_\theta\ell^\theta B_{\lceil l\rceil}$ por (2) y (3). Como $B_l/s_l\le C(\ell^{-1/2}+l^{1/6}/\ell)$ y $l\le\ell^Y$, es $\le s_l\ell^{-\chi/2}/2$ para algún $\chi>0$ fijo, por ejemplo $\chi=\tfrac12\min(1/3,1-Y/6)$. Esta es la única cota de proximidad de las visitas necesaria en la sustitución de los ocho tramos.

Los ensayos de [14, (2), (3), (6)] no requieren conocer duraciones ni referencia de la rival, sólo la pérdida de la cadena ya liberada y la proximidad de sus cruces. No se suma sobre referencias en las probabilidades. Se conserva la referencia al pasar a un hijo en la inducción de proporciones, y el requisito de proximidad se debilita cuando la altura decrece. La prueba de [14, §§3–4] da por tanto al menos $h\ell^{-\eta}$ cortes a distancia $\ge \ell^{-\eta}w_h$ para $\eta>0$ arbitrariamente pequeño. En particular esta separación vale cuando el costo local ordinario se refiere a visitas completas, pues asignar la sustracción en todas las filas no cambia el óptimo en una caja con tiempos fijos.
### 4. Imponer un corte

Sea una raíz determinista de $M$ filas de pendiente $\lambda$, un padre determinista en filas de altura $\ell^{1+c_1}\le H\le H_*$ para $c_1>0$ fijo, con dos hijos deterministas de altura $\ge c H$, $c>0$ fijo. En cada franja se usan los cruces de la canónica raíz. Para una referencia $|\tau-\lambda|/\ell\le K M^{-1/3}$ y el intervalo $I$ de visitas de la raíz se usa
$$
 X^\tau=T_{I_1}^{\tau,1}+T_{I_2}^{\tau,2}-T_{I_P}^{\tau,P}\ge0      \tag{5}
$$
con intersecciones con las franjas. La desigualdad es por concatenación y aditividad entre los cortes de la canónica. Se ponen cero los incrementos en inviabilidad de alguna de las tres cajas. Con la altura mínima indicada ello sólo sucede en la excepción arbitraria. El rango en altura es esencial para (8), como ilustra el contraejemplo de tres filas de [revisión de 22, §1](revision_22.md). No se exime ninguna fila en las tres cajas de (5).

Se tienen simultáneamente en las selecciones de tiempos canónicos, en el evento de las cotas de §2 y de regularidad,
$$
 X^\tau\le C_\theta\ell^\theta B_H .
                                                                    \tag{6}
$$
En efecto la pendiente de cada una de las tres cajas es próxima a la referencia con error relativo $\le K H^{-1/3}$ por [08, (2)]. En media para cualquier $\epsilon>0$,
$$
 \mathbb E X^\tau\le C_{\epsilon,\theta}\ell^{2\theta+\epsilon}
                \left(1+q_H/s_H\right).                           \tag{7}
$$
Si $I$ contiene al padre, $X^\tau$ coincide exactamente con el incremento ordinario $X$ de [10, (3)], y se tiene en ese caso
$$
 \mathbb E X\le C_{\epsilon,\theta}\ell^{2\theta+\epsilon} q_H/s_H .
                                                                    \tag{8}
$$
Para el incremento ordinario (6) y (8) no requieren fijar una referencia, pues se puede usar $\lambda$. (7)–(8) son uniformes en las elecciones deterministas indicadas.

#### Anclas y filas ya visitadas

Se repite la elección de anclas de [14, §5] para $\pi$ y un óptimo de (1) del padre. Se usa la menor escala diádica $h=H,H/2,\ldots$ con dos anclas a distancias en filas entre $c'h$ y $h$ del corte, admitiendo los extremos ficticios en la mayor, con $0<c'<\min(c/2,1/8)$. Se detiene en $[\ell^\zeta,2\ell^\zeta)$ con $0<\zeta<1/20$ incluyendo ese tamaño como mínimo de la búsqueda. El tramo interior entre anclas tiene altura $\asymp h$, incluye las filas de las marcas reales y excluye las propias marcas conservadas, como en [10, §2.1]. Por ser marcas de $\pi$ sus tiempos quedan encerrados entre los cortes contiguos de las filas correspondientes. Las pendientes entre anclas y a ambos lados del corte de $\pi$ difieren de la de la raíz en un error relativo $O_{\log}(h^{-1/3})$ por [08, (2)]. La canónica es libre en la caja central por sustitución.

En el tramo interior se cobran **todas** las filas del intervalo original que pertenecen a él, incluidas las dos filas de las anclas si correspondieran. Se eximen de visitas únicamente las que tienen marca real congelada. La rival restringida minimiza entonces (1) con ese $E$. Al variar el tramo, la duración cargada en las partes exteriores de las filas de las anclas no cambia. El término constante por fila que se asignó al tramo no depende tampoco de la sustitución. Por tanto las diferencias de costos entre dos elecciones del interior coinciden exactamente con las diferencias de los costos en el padre. No se retira la sustracción de una fila entera por el mero hecho de que ya tenga una visita. Una ancla ficticia conserva también su exigencia de visita.

Se imponen dentro de las anclas los dos óptimos para (1) con las exigencias y exenciones intersecadas y el cruce intermedio fijado al de $\pi$. Se prolonga con los dos tramos exteriores de la rival. Su costo, menos el anterior, acota el incremento de (5) por arriba. Es la diferencia entre la suma de los dos $T$ locales y el central, gracias a la aditividad del libre central en el cruce de $\pi$. Por (2) se obtiene
$$
 X^\tau\le C_\theta\ell^\theta B_h .                             \tag{9}
$$
Para $h<\ell$ se usa el tope de tamaño pequeño de §2, que vale también a alturas hasta $4\ell$ por [06, §2], (SP) y el costo de duración acotado entre esos tiempos.

#### Precio al liberar un segundo cruce

Si $h$ no es la escala mínima de la lista, en algún lado el tramo de distancias $0.6 c'h$ a $0.9 c'h$ no tiene marcas comunes. Se elige cualquier corte de ese tramo y se conservan los tiempos de la rival en las anclas y en ese corte. Sea $b$ el déficit bruto en el tramo central y $b'$ el que queda al liberar las dos partes entre esos tiempos. Por §2 y $d<0$,
$$
 b\le C q_h+C_\theta\ell^\theta B_h .
$$
Si $h<\ell$ basta $b'\le b\le C_\theta\ell^\theta$. Si $h\ge\ell$, las dos partes son de alturas comparables con $h$ y tienen pendientes comparables por [08, (2)] en el tramo central con déficit $b$. Se tiene en efecto
$h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$, por $q_h/(\sqrt\ell\,h)=\ell^{-3/2}$ y $B_h/s_h\lesssim\ell^{-1/2}+h^{1/6}/\ell$. Denotando por $\Delta'$ el máximo de las diferencias relativas de ambas pendientes respecto de $\tau$, se tiene por [08, (2)] para $b'\le b$
$$
 \Delta'\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Por la misma identidad de liberación de §3 con dos tramos y por (2),
$$
 b'\le C_{\theta,\alpha}
      \big(\ell^\theta B_h+\ell^\alpha q_h \rho(\Delta')\big).
$$
Tomamos $\alpha<\theta/5$. La absorción de §2 con (3) da
$$
 b'\le C_\theta'\ell^\theta B_h .                                \tag{10}
$$
Prolongando con las marcas congeladas y con $\pi$ en el exterior se conserva el cruce de la rival en la raíz, al mismo déficit $b'$ frente al libre. La pérdida de las visitas no aparece dos veces.

#### Ensayos y suma

En $h\ge\ell^{39/20}$ se aplica la separación de §3 antes de liberar, en el tramo sin marcas comunes, con márgenes en la raíz $\gtrsim h$. Se obtiene para cualquier $\eta>0$ pequeño una multiplicidad $\gtrsim h\ell^{-\eta}$ de cortes separados a distancia $\gtrsim w_h\ell^{-\eta}$. Cada uno da después de liberar un testigo de (10). Se aplica [08, (4)] a escala comparable con $h\ell^{-3\eta/2}$ en los $O(h)$ candidatos. La separación conserva margen de potencia en el cociente de déficits, por la elección de $\theta$ y tomando $\eta$ pequeño según $Y$. Multiplicando por (9) y dividiendo por la multiplicidad necesaria, el gasto por escala es
$$
 K C_\theta\ell^{2\theta+3\eta/2} B_h^2/s_h
      \le K C_\theta'\ell^{2\theta+3\eta/2}q_h/s_h .               \tag{11}
$$
En $\ell\le h<\ell^{39/20}$ se obtiene lo mismo usando la malla de [08, §3] con el déficit bruto, pequeño frente a $s_h$ como en [14, §5]. Los gastos suman hasta $H$ por la progresión de $q_h/s_h$.

En $h<\ell$ con visitas parciales, la condición de omisión usada en [14] podría fallar porque la duración cobrada cambia con el cruce. Para (7) basta el tope de (9) en estas escalas, sin usar probabilidad pequeña. Si todas las filas del padre están exigidas, el óptimo del padre lo es para el déficit ordinario, también al restringir entre las anclas con las visitas ya realizadas exentas. La sustracción del tramo completo es constante. De modo que $X>0$ exige una omisión de la canónica allí. Se cobra el número de omisiones a distancia $\le h+2$ del corte de división por [08, (4)] en cada lado del ensayo de separación, exactamente como en [14, §5]. Se usa $H\ge\ell^{1+c_1}$ para los márgenes de [01, §5]. El gasto en tamaños menores que $\ell$ es a lo sumo
$$
 K C_\theta\ell^{2\theta}(\ell^{-1+\zeta}+\ell^{-5/6})
       \le K C_\theta'\ell^{2\theta}q_H/s_H .
$$
En la mínima escala se cobró la sola omisión. Las excepciones de regularidad del incremento se pagan por momentos de las marcas y la magnitud polinómica de los términos afines. Tomando $\eta$ pequeño según $\epsilon$ y absorbiendo logaritmos concluyen (7)–(8).

### 5. Dependencia en (D)

La formulación (1) se usa para tener una estimación de visitas parciales que hereda la duración de cada testigo específico. En (7) la constante por corte podrá absorberse cuando $H\gtrsim\ell^3$. En los incrementos de lectura local usados para construir centros se necesitan sólo visitas completas y por eso se dispone de (8). Siempre se aplica este resultado en una altura en que (D) ya está disponible. Al comienzo del procedimiento, hasta $\ell^3$ se puede tomar directamente [14, (7)] con [16] en los incrementos ordinarios, sin anticipar (A).

---

<a id="capitulo-23"></a>

## [23] Jerarquía afín de costos completos

**13 de diciembre de 2026.** Se identifican la media finita de [15, (1)] y su término lineal en la pendiente a partir de los costos localizados de [21], las correcciones de [10] y los incrementos de [22]. Se preserva la duración de cada tira completa entre los cruces de la canónica.

### 1. Hipótesis y conclusión

La ley y las convenciones son las de [22, §1]. Sean $3\le P<6$ fijo, $R=2^{\lfloor P\log_2\ell\rfloor}$, $B_h=1+\sqrt{h/\ell}$, $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$. El valor $P$ en esta nota controla la altura de un bloque y no limita el grado de la ventana polinómica. Se usa un centro previo $v_0$ para el cual
$$
 |D_{\rm total}-h v_0(\lambda)|\le C_\alpha\ell^\alpha B_h
           \quad(1\le h\le R)                                    \tag{1}
$$
simultáneamente en las cajas comparables de **cualquier** ventana polinómica, con los cuantificadores de [08], para todo $\alpha>0$. Se supone [22, (A)] para $v_0$ con $d(\lambda)=\kappa p'(\lambda)$, $p(\lambda)=(1+\sqrt\lambda)^{-2}$. Hay una excepción de arranque. Si $P=3$, se permite tomar el centro $v^{(3)}$ de [16], con su módulo de [15, (3)] y el control [16, (1)] para intervalos hasta $R$. A ese tamaño $h^{2/3}/\ell\le\sqrt{q_h}$ y (1) es consecuencia de [16]. No se presupone (A) en este arranque.

Definimos $v_R$ exactamente por [15, (1)], incluso para $R>\ell^3$, con la misma raíz auxiliar de $M_0=\lceil\ell^{120}\rceil$ filas, tiempo $M_0\lambda$, bloque central de $R$ y recorte en $\ell^{10}$. Entonces para todo $\epsilon>0$
$$
 \begin{split}
 0\le v_R(\lambda)&\le C/\ell,\qquad
 \ell|v_R(\lambda)-v_0(\lambda)|\le
            C_\epsilon\ell^\epsilon/\sqrt{q_R},                  \tag{2}\\
 \ell|v_R(\mu)-v_R(\lambda)-d(\lambda)(\mu-\lambda)|
   &\le C_\epsilon\ell^\epsilon
         \rho((\mu-\lambda)/\ell),\qquad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.                           \tag{3}
 \end{split}
$$
Para cualquier tira $J$ de $n$ bloques de $R$ filas consecutivos con $u=nR\le\ell^6$, entre los cruces de una canónica madre de pendiente $\lambda$ y con márgenes de al menos $R$ filas en la madre,
$$
 \left|\sum_{i=1}^n D_i^\pi(R)-u v_R(\lambda)
                 -d(\lambda)(V_J-\lambda u)\right|
        \le C_\epsilon\ell^\epsilon B_u .                        \tag{4}
$$
Es simultánea en las tiras y las cajas de las ventanas anteriores. La duración $V_J$ es la del tramo completo de esa misma canónica. En consecuencia (1) vale también con $v_R$ y se tiene el signo alto
$$
 D_{\rm total}\le H v_R(\lambda)+C_\epsilon\ell^\epsilon B_H
                    \qquad(1\le H\le\ell^6) .                    \tag{5}
$$

### 2. Los puntajes del telescopado

Tomemos $\delta>0$ arbitrariamente pequeño según las precisiones a conseguir, como en [21]. Sea $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$, que divide $R$. En cada bloque de $R$ filas se divide en mitades hasta el tamaño $r$. Se emplean las siguientes reglas con los mismos parámetros en todas las ventanas, incluida la auxiliar.

* En los bloques de $r$ filas usamos $F$ de [10, (7)] con $L_r=\ell^\delta q_r$ y con los costos individuales localizados en radio $r$ de [20, §3] y su tope polilogarítmico. Es la diferencia truncada entre el defecto de las visitas completas en el bloque y la suma de esos costos en sus filas. Es un puntaje de lectura en $3r$ filas. Se tiene [12, (G)] con $g_r=q_r\ell^{-5/6}$ por [10, (11)]. El redondeo diádico de $r$ sólo cambia constantes. Para todo $\delta>0$ fijo pequeño se tiene $\ell^{1+c}\le r\le\ell^{3/2}$ para algún $c>0$. El recorte no actúa salvo excepción arbitraria por [06, (3)] y (SP), usando exponentes menores que $\delta$.
* En los bloques de $h=2r,4r,\ldots,R$ se toma $X_h$ el incremento ordinario por imponer el corte de la mitad, exigiendo todas las visitas, con tope $L_h=\ell^\delta B_h$. Se usa la regla de [15, §2] con lectura de $3h$ filas, cero en ausencia de marca para leer algún cruce o en inviabilidad, y el incremento recortado en los demás casos. La regla es siempre no negativa. Se tiene [12, (G)] con $g_h=q_h/s_h$ y el tope no actúa salvo fallo arbitrario.

Para justificar la última afirmación, con (A) se aplican [22, (6), (8)] con $\theta$ arbitrariamente pequeño frente a $\delta$ y a la pérdida requerida en (G). La hipótesis (D) de esa nota se pide en el padre y cajas de altura menor o igual, cubiertas por (1). La altura de los padres es $\ge\ell^{1+\delta}$ y las condiciones de su §4 valen para los vértices de los recortes deterministas de una banda de $9h$ filas, usando la pendiente de la raíz en cada caso. El incremento ordinario no depende de esa elección de referencia. Se aplica (TRm) al puntaje recortado como en [15, §2]. La lectura es estrictamente interior por los márgenes de los recortes. La no actuación del tope sigue de (6) de [22] en la madre verdadera, junto con [08, (2)] para la disponibilidad de marcas. En el arranque $P=3$ se usa [14, (7)] con $B_h$ de esa nota igual a $\ell^\theta B_h$ de ésta para $h\ge\ell$, y [16, (1)]. La suma diádica cuesta $\le C_\alpha\ell^{2\theta+\alpha}q_h/s_h$ pues $B_h^2\lesssim q_h$ allí y el término de tamaños pequeños se absorbe para $h\ge 2r$. Para el tope en el arranque se usa [16] en padre e hijos y el módulo de [15, (3)], con $q_h h^{-1/3}\le\sqrt{q_h}$.

En esta jerarquía se tiene para todos los tamaños considerados
$$
 0<g_h\le L_h,\qquad
 L_h\le C\ell^{2\delta} B_h,\qquad
 g_h L_h\le C\ell^{2\delta} q_h,\qquad
 g_h h^{1/3}/q_h\le C\ell^{-1/2+\delta/3}.                         \tag{6}
$$
En efecto para $h>r$ se usa $B_h/s_h\le C$ hasta $\ell^6$, y en $r$ se tiene $q_r\asymp \ell^\delta$. Estas cotas hacen que el efecto de los incrementos en la pendiente sea de orden menor que el de los costos individuales.
### 3. Alcance en la caja auxiliar y comparación de centros

Primero demostramos (2). Usar (1) sólo en el bloque central de (2) de esta nota y tomar el módulo de su cambio de pendiente daría en general un término $q_R R^{-1/3}$ demasiado grande. Se usa la cancelación en una tira macroscópica de la raíz auxiliar.

En esa raíz se comparan los costos de cualquier par de bloques de $R$ filas con márgenes $\ge M_0/5$. Para ello se puede usar una regla de [12] que lee el déficit completo entre cruces canónicos con tope $\ell^{10}$, en las $3R$ filas como en [15, §2]. Se asigna el tope en inviabilidad. Por [08, (2)] las búsquedas de cruces fallan con probabilidad de potencia arbitraria. Se usa (G) con $g=\ell^{10}$ por el propio truncamiento y se aplica [12, (2)] con test uno y retardo $\lfloor M_0/20\rfloor$. Las esperanzas de los dos costos truncados difieren en a lo sumo
$$
 C_\alpha\ell^{10+\alpha}(R/M_0)^{1/3}+O_A(\ell^{-A})
     \le \ell^{-26}
$$
tomando por ejemplo $\alpha=1$. Esto incluye el bloque que define $v_R$.

Sea $U$ una tira de $N$ bloques completos de $R$ dentro de esos márgenes con $NR\asymp M_0$. Se aplica (1) a cada uno **por separado** en el entorno de la madre. Si $\mu_i$ es su pendiente, por [08, (2)] se tiene $|\mu_i-\lambda|/\ell\le K R^{-1/3}$. Por (A) y [22, (3)] el costo crudo en cada bloque vale
$$
 R v_0(\lambda)+d(\lambda)R(\mu_i-\lambda)
                         +O_\alpha(\ell^\alpha B_R).
$$
En el arranque $v_0=v_R$ por definición y no se necesita compararlos. En el caso general el error admite cualquier $\alpha>0$ y el tope no actúa fuera de la excepción arbitraria. En el promedio de los $N$ bloques, por [08, (2)] en la tira entera,
$$
 \frac1N\left|d(\lambda)(V_U-\lambda NR)\right|
           \le K q_R M_0^{-1/3}.
$$
Se integra la igualdad para el promedio truncado, pagando las excepciones por el tope y los tamaños polinómicos. La comparación de medias da $|R(v_R-v_0)|\le C_\epsilon\ell^\epsilon B_R$, como se requería. El tamaño $0\le v_R\le C/\ell$ también se obtiene directamente por (1) en la subcaja central y $v_0\le C/\ell$.

Para identificar la parte no lineal escribimos $z_r$ para la media de [12] del puntaje $F$ y $z_h$ para las de los $X_h$, $h>r$, con la precisión de [12, (3)] fijada antes del horizonte, suficiente para [13] y menor que $\ell^{-100}$ en el residuo. Se tiene
$$
 \left|\ell\left(
 v_R(\lambda)-a_r(\lambda)-\frac{z_r(\lambda)}r+
        \sum_{h=2r,4r,\ldots,R}\frac{z_h(\lambda)}h\right)\right|
       \le \ell^{-22}.                                           \tag{7}
$$
En efecto el costo del bloque central es la suma de los costos individuales de radio $r$, más la suma de los $F$, menos todos los incrementos de los nodos internos, salvo la excepción común de §2 de probabilidad arbitraria. Es el telescopado de [10, (3)] con visitas completas y extremos de la misma canónica. En la caja auxiliar los costos individuales tienen la media de [21, (3)] a error $\le\ell^{-30}$. Para cada uno de los $R/h$ puntajes del tamaño $h$ se usa [12, (2)] con test uno. La suma de errores en las unidades de (7) es a lo sumo
$$
 \ell^{-29}+
 C_\alpha\ell^\alpha\sum_h(g_h/q_h)(h/M_0)^{1/3}
 +O_A(\ell^{-A}).
$$
Con (6) esto prueba (7). En particular la elección de $\delta$ no afecta al centro físico.

Por [21, (8)] y (7), para demostrar (3) sólo queda el módulo de la suma de los $z_h$. Con $\Delta=|\mu-\lambda|/\ell$ es a lo sumo, en unidades de (7),
$$
 C_\alpha\ell^\alpha\Delta\sum_h g_h h^{1/3}/q_h+\ell^{-50}
 \le C_\alpha'K\ell^{\alpha+\delta/3-1/2}\Delta+\ell^{-50},
$$
por [12, (3)] y (6). Se pueden elegir $\alpha,\delta$ arbitrariamente pequeños según $\epsilon$, comparando siempre el mismo $v_R$. Esto da (3), también en el arranque.
### 4. La tira y el costo superior

En una tira de $u=nR\le\ell^6$ filas con los márgenes requeridos se hace el mismo telescopado, ahora en los propios relojes. Por [21, (2)] la suma de los costos individuales de radio $r$ es
$$
 u a_r(\lambda)+d(\lambda)(V_J-\lambda u)
                       +O_\alpha(\ell^\alpha B_u)
$$
simultáneamente, eligiendo $\delta$ pequeño en función de $\alpha$. A cada tamaño $h$ se aplica [13, (1)] a la tira de $u/h$ puntajes. La suma de ellos (con el signo correspondiente al telescopado) difiere en módulo de la suma de sus centros con esos signos en a lo sumo
$$
 \begin{split}
 C_\alpha\ell^\alpha
       [L_h+\sqrt{(u/h)g_h L_h}+(u/h)^{2/3}g_h]
 &\le C_\alpha'\ell^{\alpha+2\delta}(B_u+q_u/s_u)\\
 &\le C_\alpha''\ell^{\alpha+2\delta} B_u.
 \end{split}
$$
Se usó (6) y $q_u/s_u\le\sqrt{q_u}$ hasta $\ell^6$. La suma en las alturas y (7) con $q_u\ell^{-22}\le\ell^{-17}$ dan (4). Se elige $\alpha$ pequeño frente a $\epsilon$ y luego $\delta$ pequeño frente a $\alpha$. Las reglas tienen parámetros deterministas aun cuando se seleccionen los tiempos de las tiras.

Hasta $R$ la cota (1) para $v_R$ se sigue de (2) porque $q_h/\sqrt{q_R}\le\sqrt{q_h}$. Para $R<H\le\ell^6$ se usan bloques de $R$ y, si el último resto es no vacío, se junta al bloque previo y se divide en dos partes de tamaños entre $R/3$ y $R$, como en [15, §4]. Se usan los cortes de la canónica en estas fronteras. Para la tira de bloques enteros con márgenes de al menos $R$ se aplica (4). En las a lo sumo cuatro piezas restantes de tamaño $\asymp R$ se usa (1) ya con $v_R$, cambiando la pendiente de pieza a la de la madre por (3). Con $u$ ahora la longitud de esa pieza, y $V$ su duración, el costo se acota por
$$
 u v_R(\lambda)+d(\lambda)(V-\lambda u)+C_\alpha\ell^\alpha B_u ,
$$
pues [08, (2)] da $|V/(u\ell)-\lambda/\ell|\le K u^{-1/3}$ y se emplea [22, (3)]. Todos los términos lineales se suman a cero. La concatenación admisible da (5). No se deduce de este signo la precisión del costo al poder cambiar los cruces, que se estudia en la etapa siguiente.

---

<a id="capitulo-24"></a>

## [24] Iteración de la comparación bilateral hasta todo exponente de altura menor que seis

**13 de diciembre de 2026.** Se itera el cambio de centro de [23] y la cota de incrementos de [22]. El enunciado que se pasa entre etapas exige las visitas de **todas** las filas. Las visitas de un intervalo dentro de una caja se controlan al restar una función afín de su duración efectiva. La referencia se mantiene fija al cambiar los extremos de la caja en una prueba de primera media.

### 1. Una etapa

Se usan los relojes, los dos lados en los tiempos de corte y los cuantificadores simultáneos de [08, §1]. Escribimos
$$
 q_h=h/\ell,\quad B_h=1+\sqrt{q_h},\quad s_h=\sqrt\ell h^{1/3},\quad
 w_h=s_h^2,\quad
 \rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}.
$$
Sean $3\le P<6$ y
$$
                  P<Y<2+2P/3 .                                   \tag{1}
$$
En particular $Y<6$. Usamos $R=2^{\lfloor P\log_2\ell\rfloor}$. Bajo las hipótesis de [23, §1], incluido su caso de arranque para $P=3$, se tiene con el centro $v=v_R$ dado por [15, (1)]
$$
     \boxed{\quad |D_{\rm total}-H v(\lambda)|
                    \le C_\epsilon\ell^\epsilon B_H ,
                  \qquad 1\le H\le\ell^Y .\quad}                   \tag{2}
$$
Aquí $\lambda$ es la duración por fila. Para cada compacto de $\lambda/\ell$ en $(0,\infty)$, cada $\epsilon>0$, cada grado de ventana polinómica y cada $A>0$ fijos, la excepción simultánea en todas las cajas tiene probabilidad $\le C_A\ell^{-A}$. El centro es boreliano, pues se toma la esperanza de un funcional acotado de la palabra y los tiempos de una caja determinista. Satisface [22, (A)] por [23, (3)] con $d(\lambda)=\kappa p'(\lambda)$, $p(\lambda)=(1+\sqrt\lambda)^{-2}$.

Por [23, (4)–(5)] se dispone de (2) hasta $R$, del signo alto hasta $\ell^6$ y de la estimación de tiras en los cruces canónicos, todo ello con pérdida arbitraria. Fijemos
$$
 0<\eta<\min\left(\epsilon/2,\ 1/100,\
         (1-Y/6)/100,\ (1+P/3-Y/2)/100\right) .
$$
Supongamos (2) con pérdida $\ell^\eta$ hasta $R\le H_0\le\ell^Y$. Así está disponible [22, (D)] con $\theta=\eta$ hasta $H_0$. Las hipótesis de ventana y ampliaciones de compactos se preservan pidiendo la afirmación para todo compacto y toda ventana a cada paso, en número finito.

### 2. Recuperación de una primera media sin la pérdida fija

Sea una raíz determinista de $M\le H_0$ filas de pendiente $\lambda$, $J$ un intervalo determinista de sus filas y $\tau$ una referencia determinista tal que $|\tau-\lambda|/\ell\le K M^{-1/3}$, siempre en compactos comparables. El factor $K$ permite cualquier potencia fija del logaritmo. Para $T_J^\tau$ de [22, (1)] se tiene para cada $\alpha>0$
$$
             \mathbb E(-T_J^\tau)_+\le C_\alpha\ell^\alpha B_M .
                                                                    \tag{3}
$$
En inviabilidad se usa cero para la parte positiva. En efecto $d<0$ implica $(-T_J^\tau)_+\le C q_M$ sin restricciones del ambiente. Para $M\le R$ se usa [22, (2)] con pérdida arbitraria, disponible a esa altura, junto con [22, (3)].

Para $M>R$ usamos el árbol de [16, §2]. Dejamos bloques sucesivos de $R$ filas, juntando un eventual resto al bloque previo y repartiendo el grupo final en dos hojas de tamaños en $[R/3,R]$. En cada división del árbol partimos el número de hojas por mitades redondeadas. La profundidad es $O(\log M)$, las proporciones de las dos ramas son $\ge 1/9$ y las alturas de los padres son $\gtrsim R$. Usamos como extremos los cruces de la canónica de la raíz. Intersecamos $J$ con las filas de cada nodo, siempre con la referencia $\tau$.

Sea $U$ la suma de los $T^\tau$ de las hojas. Entonces para $\alpha'>0$ arbitrariamente pequeño se tiene salvo fallo de potencia arbitraria
$$
                         |U|\le C_{\alpha'}\ell^{\alpha'} B_M .    \tag{4}
$$
Las hojas no tocadas por $J$ cuestan cero. Las parciales, las irregulares finales y las que no tienen márgenes de $R$ filas en la raíz son en número acotado. Cada una se controla por [22, (2)] con altura máxima $R$ y pérdida arbitraria. En efecto por [08, (2)] su pendiente verdadera dista de $\tau$ en a lo sumo $K\ell R^{-1/3}$. Queda una tira, posiblemente vacía, de longitud $u$ múltiplo de $R$ y con todas sus visitas exigidas. Sus $T^\tau$ se suman como la suma de los defectos completos menos $C_\tau$ de [22, (1)] para la duración $V$ de la tira. Por [23, (4)] basta pasar en esa sustracción de $\lambda$ a $\tau$. Por (A), $|d'|\le C\ell^{-3}$ y $|V-\lambda u|\le K w_u$, el cambio en módulo es a lo sumo, para $\Delta=|\lambda-\tau|/\ell$,
$$
 C_\beta\ell^\beta q_u\rho(\Delta)
       +C K q_u\Delta u^{-1/3}\le C_\beta'K\ell^\beta B_u .
$$
Se usó $\Delta\le K u^{-1/3}$ y [22, (3)]. Tomar $\beta$ y las pérdidas anteriores suficientemente pequeñas da (4).

Se tiene $U-T_J^\tau=\sum X^\tau$ en el evento de viabilidad de todos los nodos por [22, (5)]. La viabilidad es simultánea salvo fallo arbitrario por la del costo completo y la regularidad de las pendientes. Por [22, (7)] aplicado a los padres de altura $H\gtrsim R$, con $q_H/s_H\gtrsim\ell^{1/2}$ y las convenciones de truncamiento en inviabilidad de esa nota,
$$
 \sum \mathbb E X^\tau\le
       C_\eta K\ell^{3\eta}\frac{q_M}{s_R}
       \le C_\eta' K\ell^{3\eta+Y/2-1-P/3} B_M=o(B_M).             \tag{5}
$$
En cada generación $\sum q_H\le q_M$. El signo de la potencia final usa (1). En la excepción se paga $Cq_M$ para la variable original. Esto prueba (3) con $\alpha$ arbitrariamente pequeño aunque la hipótesis simultánea use $\eta$ fija.

**Extremos en celdas.** Sea $v_b=2^{-8}$ y $J$ el centro de $M$ filas tras dejar $\lfloor v_bM\rfloor$ filas en cada extremo. Para $\ell^2\le M\le H_0$ y un par de celdas deterministas de longitud $\le w_M$ con diferencia de centros $M\tau+O_{\log}(w_M)$ se tiene
$$
     \mathbb E\sup_{x,y}(-T_J^\tau(x,y))_+
                 \le C_\alpha\ell^\alpha B_M .                    \tag{6}
$$
Se mantienen fijos $J$ y $\tau$. Se verifica la segunda recursión de [02, §2, (C)] con [07, (B3)]. Liberar los bordes exteriores de la testigo entre sus mismos cruces con el interior conserva la duración en $J$. Cuando hay encuentros en ambos bordes con los flancos, el argumento de la esquina de [02] conserva entre encuentros **todos los tiempos de cruce** que delimitan $J$, sus visitas y su duración. El déficit no aumenta al trasladar la testigo a los extremos de la geodésica de vértices. Si falta un encuentro se retira el borde ensayado, con los mismos datos de $J$ en la restricción, y de nuevo el déficit no aumenta. Por hallarse los bordes fuera de $J$ no se usa cota de variación de una duración escogida por el entorno.

En cada recorte la altura está en $[M/2,M]$ y la pendiente verdadera dista de $\tau$ en $O_{\log}(\ell M^{-1/3})$. Se aplica (3) para los vértices deterministas, con pérdida menor que $\alpha/2$. Los supremos son medibles por la partición finita en lados de marcas de [22, §1], incluyendo las fronteras de las celdas. El ensayo ampliado de tres caminos del borde retirado es independiente de los relojes en que se evalúa el supremo residual. Así los coeficientes y la iteración de [02, §2] no cambian, con tope $C q_M$ y costo polilogarítmico en (3), lo que da (6).
### 3. Subida de altura y localización de los cortes

Sea $0<\delta<\eta/100$, $0<\alpha<\delta/10$. Consideremos una caja de altura
$$
               H_0<H\le\min(\ell^Y,\ell^\delta H_0).
$$
Se usan partes enteras al tomar alturas de fila. Para el signo inferior basta una cadena $\gamma$ que visita todas sus filas, de déficit $b<H v(\lambda)\le Cq_H$. Se divide en $N=\lceil2\ell^\delta\rceil$ bloques de alturas equilibradas, y cada bloque se separa en su centro de márgenes $\lfloor v_b M\rfloor$ y los dos bordes, donde $M$ es su altura. Se itera en los bordes hasta la generación
$$
                  J_*=\left\lceil\frac{4\delta\log\ell}
                                      {\log(1/v_b)}\right\rceil,
$$
que se deja como hojas enteras. La generación $j$ tiene $N2^j$ nodos de alturas $\asymp H\ell^{-\delta}v_b^j$. Así $2^{J_*}\lesssim\ell^{\delta/2}$ y la partición fina de centros y hojas tiene $O(\ell^{3\delta/2})$ piezas de alturas en $[L,H_0]$, $L=cH\ell^{-5\delta}\ge\ell^2$ con una constante $c>0$. Todo corte que se usará es frontera de esas piezas.

Se fijan **todos** esos cortes de $\gamma$ y se optimizan libremente los interiores de las piezas. Sean $b'$ el déficit del resultado en la raíz y $\Delta$ el máximo de las distancias de las pendientes de las piezas a $\lambda$ dividido por $\ell$. Primero por [08, (2)] y $b\le C q_H$,
$$
 \Delta\le K L^{-1/3}+C\sqrt{b/(\sqrt\ell L)}
           \le K L^{-1/3}+C'\ell^{-3/4+5\delta/2}=o(1).
$$
Esto justifica usar (2) a la altura anterior en las cajas entre los cortes efectivos. En cada pieza de altura $u$ y pendiente $\mu$ el déficit ahorrado al liberar es al menos $u v(\mu)-C\ell^\eta B_u$. Al sumar, los términos lineales de (A) centrados en $\lambda$ se cancelan porque las duraciones se suman exactamente. Resulta
$$
 0\le b'\le C\ell^{\eta+3\delta/2}B_H+
             C_\alpha\ell^\alpha q_H\rho(\Delta),\qquad
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell L)}.                   \tag{7}
$$
La segunda desigualdad usa [08, (2)] para la cadena ya liberada, con $b'\le b$.

Por [22, (3)], $q_H\rho(K L^{-1/3})\le C K'\ell^{10\delta/3}B_H$. El cuadrado del segundo término de la última cota de (7), multiplicado por $C_\alpha\ell^\alpha q_H$, es $\le C_\alpha'\ell^{\alpha-3/2+5\delta} b'$. El término lineal cumple
$$
 C_\alpha\ell^{\alpha-1/2}q_H\sqrt{b'/(\sqrt\ell L)}
 \le b'/4+C_\alpha'\ell^{2\alpha+5\delta}q_H\ell^{-5/2}.
$$
Como $H\le\ell^6$, el último sumando es $\le C_\alpha'\ell^{2\alpha+5\delta}B_H$. De ahí
$$
               b'\le C'\ell^{\eta+8\delta} B_H,\qquad
               b'/s_L\le \ell^{-\chi}                            \tag{8}
$$
para algún $\chi>0$ fijo. En efecto $B_H/s_H\le C H^{1/6}/\ell$ en este rango y $s_H/s_L\le C\ell^{5\delta/3}$.

Por [08, (2)] aplicado a la nueva cadena, las duraciones de nodos, centros y hojas de altura $M$ difieren de $\lambda M$ en a lo sumo $K w_M$, y los cortes de cada prefijo no vacío quedan a distancia $\le K w_H$ de las posiciones lineales. Los prefijos considerados tienen al menos $L$ filas. Son los tiempos de la testigo original. La prueba de (8) precede a la selección de las celdas de (6).

### 4. Amplificación simultánea

Se redondean ambos tiempos de la raíz a enteros, con error $\le1$, y se toma como $\tau$ la pendiente de esos datos. Por (A) y [22, (3)]
$$
        |C_\tau({\rm total},\lambda H)-H v(\lambda)|
                       \le C_\alpha K\ell^\alpha B_H.             \tag{9}
$$
En un nodo $U$ con los cortes de la testigo, centro $J_U$ y dos bordes $U_1,U_2$, sea $V_U$ su duración. Se tiene
$$
 \operatorname{def}(\gamma|_U)-C_\tau(U,V_U)
    \ge T_{J_U}^{\tau,U}
       +\sum_{i=1}^2\left(\operatorname{def}(\gamma|_{U_i})
                                 -C_\tau(U_i,V_{U_i})\right).     \tag{10}
$$
Aquí cada déficit se refiere al libre entre los extremos de la propia restricción. Al liberar los bordes en $U$ el déficit baja en la suma de los déficits de los bordes, se conservan las visitas y la duración del centro, y los términos afines son aditivos. Análogamente la suma de déficits en los $N$ bloques iniciales no supera el déficit total.

En una hoja de altura $M$ el término final de la iteración está acotado inferiormente por $-C\ell^\eta B_M$ por (2) a altura $H_0$, (A), [22, (3)] y la proximidad de su pendiente a $\tau$ en $K\ell M^{-1/3}$. El mismo tope en módulo para el $T$ del centro de un nodo interno es consecuencia de [22, (2)] en su altura. En ambos usos la proximidad se acaba de obtener en §3. Como $M\ge L\gg\ell$, se tiene $B_M/B_H\lesssim\sqrt{M/H}$. Las hojas sólo cuestan en total
$$
  C N 2^{J_*}\ell^\eta \ell^{-5\delta/2} B_H
                       =o(\ell^\eta B_H).
$$

Fijados los tiempos enteros extremos, las filas y la altura de la raíz, se cubren los posibles extremos de cada nodo interno de altura $M$ por
$$
          K(H/M)^{2/3}\le K'\ell^{10\delta/3}
$$
pares de celdas de tamaño $w_M$. La entrada está en un intervalo de radio $K w_H$ y luego la salida en uno de radio $K w_M$ por (8) y la regularidad de duración. El máximo de los supremos de (6) en esos pares, truncado en $C_1\ell^\eta B_M$, se denota por $X_U$. Domina $(-T_{J_U}^{\tau,U})_+$ en los tiempos efectivos en el evento anterior. Su definición sólo usa los datos deterministas y los relojes de $U$. Por (6),
$$
 \sum_{j<J_*}\sum_{U\ {\rm de\ nivel}\ j}\mathbb E X_U
 \le C_\alpha K\ell^{\alpha+10\delta/3+\delta/2}B_H
         \sum_{j\ge0}(2\sqrt{v_b})^j
                     =o(\ell^\eta B_H/J_*).
$$
En cada generación las variables son independientes por filas, y el tope común es $C_2\ell^{\eta-\delta/2}B_H$. Por la estimación exponencial de [13, §3], cada suma por generación excede $\ell^\eta B_H/(3J_*)$ con probabilidad $\le\exp(-c'\ell^{\delta/2}/J_*)$. Esto admite la unión sobre todos los datos redondeados, las franjas y las generaciones. Se agregan los fallos arbitrarios comunes de las cotas previas. En (9)–(10) se obtiene
$$
                    b\ge H v(\lambda)-\ell^\eta B_H
$$
simultáneamente para los tamaños nuevos. No se condicionó a la cadena que elige los tiempos. El signo alto ya estaba disponible. Esto prueba (2) hasta la nueva altura con la misma pérdida fija.

### 5. Iteraciones y alcance

Se comienza en $H_0=R$ y se itera §§2–4 hasta $\ell^Y$ en número acotado de pasos, por ejemplo aumentando al menos por $\ell^{\delta/2}$ excepto al final. Eligiendo primero $\eta$ como en §1 se obtiene la pérdida arbitraria de (2). Se completa la etapa para toda ventana polinómica y toda pérdida antes de volver a [23].

Tomemos $P_0=3$ y $P_{i+1}=P_i+(6-P_i)/6$. Entonces $P_i<P_{i+1}<2+2P_i/3$, y $P_i\uparrow6$. La primera etapa usa el arranque de [23, §1] a partir de [16]. Para cada etapa siguiente, (2) de la precedente cubre el tamaño de bloque nuevo con el centro anterior, que ya satisface (A). Se aplica [23] en ese tamaño y se repite. Así para **todo $3\le P<6$ fijo** se dispone de [23] en $R_P$ y de (2) hasta todo $Y$ que cumpla (1). En efecto se puede detener la sucesión en cuanto su altura final cubre $R_P$, y usar el centro de esa etapa como previo para $P$. No se requiere un límite de las constantes al variar el número de pasos.

La prueba exige $Y<6$ en (8), en la separación de [22] y en la recuperación de la media (5). En $H\asymp\ell^6$ la razón $\sqrt{q_H}/s_H$ es de orden uno. Para estimar el defecto a mayor altura sin asegurar proximidad al libre en escala de fluctuaciones se estudiará por separado la curvatura global.

---

<a id="capitulo-25"></a>

## [25] Un único centro en una caja determinista y estimación global por curvatura

**13 de diciembre de 2026.** Consecuencia de [24] sin iterar la separación a altura crítica. Se estima el error en cualquier altura polinómica, incluso cuando puede superar la fluctuación del libre. El centro se define directamente en una caja determinista y no requiere elegir una geodésica en una caja auxiliar mayor.

### 1. Enunciado

Sean $M$ filas de relojes de Poisson independientes de tasa uno, duración $V=M\lambda$, $\lambda/\ell$ en compactos fijos de $(0,\infty)$, $\ell\to\infty$. Usamos la orientación reflejada y lados de corte de [22, §1]. Sea $D_{\rm total}(u,\lambda u)$ la pérdida respecto de $L$ al visitar todas las filas en una caja con $u$ filas de duración total $\lambda u$, con valor infinito en inviabilidad. Definimos
$$
 \begin{split}
     R_* &= \lfloor\ell^6\rfloor,\qquad
     v_*(\lambda)=\frac1{R_*}\mathbb E
          [D_{\rm total}(R_*,\lambda R_*)\wedge\ell^{10}],\\
     q_M&=M/\ell,\quad B_M=1+\sqrt{q_M},\quad
     W_M=B_M+q_M\ell^{-5/2},\\
     d(\lambda)&=\kappa p'(\lambda),\quad p(\lambda)=(1+\sqrt\lambda)^{-2},
     \qquad \rho_*(x)=x^2+\ell^{-1/2}|x|+\ell^{-5/2}.
 \end{split}                                                       \tag{1}
$$
El centro es una función de $\ell,\lambda$ con esperanza en la ley **determinista en extremos**. Se tienen
$$
 \begin{split}
 0\le v_*(\lambda)&\le C/\ell,\\
 \ell|v_*(\mu)-v_*(\lambda)-d(\lambda)(\mu-\lambda)|
    &\le C_\epsilon\ell^\epsilon\rho_*((\mu-\lambda)/\ell),\\
 v_*(\lambda)&=\kappa/\lambda-b_P/\lambda^{3/2}
                         +O_\epsilon(\ell^{-11/6+\epsilon}).
 \end{split}                                                       \tag{2}
$$
Para un intervalo $I$ de filas y exenciones $E$ de [22, (1)] se usa $T^{\lambda,*}_{I,E}$ de esa fórmula con referencia $\lambda$ y centro $v_*$. Sean $E^G=L-h_G^\circ$ los defectos reflejados de los perfiles entre semilla $S$ y plano $F$ de [17, §1]. Para cada $\epsilon>0$ valen
$$
 \begin{split}
     \sup_{I,E}|T_{I,E}^{\lambda,*}|&\le C_\epsilon\ell^\epsilon W_M,\\
     |D_{\rm total}-M v_*(\lambda)|
       +\sup_{S\le G\le F}|E^G-M v_*(\lambda)|
                &\le C_\epsilon\ell^\epsilon W_M .
 \end{split}                                                       \tag{3}
$$
Son afirmaciones simultáneas en todas las cajas de cualquier ventana polinómica según [08, §1], con excepción de probabilidad $O_A(\ell^{-A})$ para $A>0$ arbitrario. Los grados, compactos y exponentes están fijos antes del límite. Para la altura reflejada de OSBD se toma $(x,y]$ con salidas en marcas estrictamente anteriores a $y$, como en [17, §1]. El uso de ese modelo en extremos marcados se distingue de la reflexión de un núcleo original que permite una primera llegada en $u$. Para comparar ambos signos en ese núcleo se usarán los dos redondeos de [26, §2]. Véase también la palabra $1211$ en [revisión de 25, §5](revision_25.md). Las constantes de los eventos pueden depender del grado de la ventana y de la precisión de la excepción.

### 2. Comparación intermedia a toda altura

Sea $P=6-\delta$ con $0<\delta<1$ arbitrariamente pequeño, $R=2^{\lfloor P\log_2\ell\rfloor}$ y $v=v_R$ de [23]. Por [24, §5] valen (A) y (D) de [22] para ese centro hasta $R$, con cualquier pérdida admisible. En efecto (2) de [24] se tiene incluso para alguna altura de exponente estrictamente mayor que $P$. Fijemos una pérdida $\alpha>0$ pequeña y usemos las estimaciones de entrada con pérdidas menores si hace falta, por ejemplo en el $\theta$ de [22]. Con $T^\lambda$ referido a $v$ se probará simultáneamente
$$
 |T_{I,E}^\lambda|\le C_{\alpha,\delta}\ell^{2\alpha}
            \big(B_M+q_M\ell^{-5/2+2\delta/3}\big).               \tag{4}
$$
Para $M\le R$ se usa [22, (2)–(3)]. Si $M>R$, dividimos las filas en $n\asymp M/R$ piezas de alturas $u_i\in[R/3,R]$, por la partición de [24, §2]. Se usan las exigencias y exenciones intersecadas en cada pieza. Las posibles exenciones continúan siendo extremas de sus respectivas piezas.

**Signo alto.** Tomamos los cruces de una canónica libre de la caja. Las pendientes $\mu_i$ de las piezas satisfacen $|\mu_i-\lambda|/\ell\le K u_i^{-1/3}$ por [08, (2)]. Por aditividad del libre en esos cortes y de los términos afines, concatenar los óptimos locales de [22, (1)] da
$$
 T_{I,E}^\lambda
     \le\sum_i T_{I_i,E_i}^{\lambda,i}
     \le C_{\alpha,\delta}\ell^\alpha n B_R.
$$
Se usaron [22, (2)–(3)] con referencia común $\lambda$ a las alturas ya alcanzadas. En particular hay una cadena admisible. El término $n B_R$ es $\lesssim q_M \ell^{-5/2+\delta/2}$.

**Signo bajo.** Consideremos los cortes de cualquier testigo, con duraciones $V_i=u_i\mu_i$ y pendientes posiblemente nulas o muy grandes. Sea $L_i$ el libre de cada pieza entre esos cortes. Por la identidad de la tangente de [08, (1)] y la cola inferior de la raíz, para $s_R=\sqrt\ell R^{1/3}$,
$$
 L-\sum_i L_i\ge c\sqrt\ell\sum_i u_i
      (\sqrt{\mu_i/\lambda}-1)^2-K n s_R.                         \tag{5}
$$
En efecto la parte afín del libre se suma exactamente, la pérdida cuadrática de cada pieza es $\sqrt\lambda u_i(\sqrt{\mu_i/\lambda}-1)^2/2$ y $s_M\le C n s_R$. La cota superior de [08] vale para toda duración y admite los lados de corte efectivos. El déficit de la testigo menos el término afín en $I$ es al menos (5) más $\sum_i T_{I_i,E_i}^{\lambda,i}$.

Si $\mu_i/\lambda\notin[1/2,2]$, el sumando de la curvatura en (5) es $\ge c'\sqrt\ell\,u_i$. El costo local es $\ge-Cq_{u_i}$ por $d(\lambda)<0$ y no negatividad del déficit. Si $\mu_i/\lambda\in[1/2,2]$, usemos $\Delta_i=|\mu_i-\lambda|/\ell$. La curvatura es $\ge c''\sqrt\ell\,u_i\Delta_i^2$ y [22, (2)] da el costo local
$$
 \ge -C_{\alpha,\delta}\ell^\alpha
          \left[B_{u_i}+q_{u_i}(\Delta_i^2+\ell^{-1/2}\Delta_i
                                                    +\ell^{-10})\right].
$$
El término cuadrático de la pérdida es absorbido por un cuarto de la curvatura para $\alpha<1$. Para el lineal,
$$
 C_{\alpha,\delta}\ell^{\alpha-1/2}q_{u_i}\Delta_i
 \le (c''/4)\sqrt\ell\,u_i\Delta_i^2+
                    C'_{\alpha,\delta}\ell^{2\alpha}q_{u_i}\ell^{-5/2}.
$$
Así en el signo bajo se paga a lo sumo
$$
   K n s_R+C'_{\alpha,\delta}
         \left(\ell^\alpha n B_R+\ell^{2\alpha}q_M\ell^{-5/2}\right).
$$
Puesto que $s_R/q_R\asymp\ell^{3/2-2P/3}=\ell^{-5/2+2\delta/3}$, esto prueba (4). En las piezas no comparables no se ha invocado (D).

### 3. Fijación del centro

En (4) con todas las visitas y sin exenciones la duración cobrada es la de la raíz, de modo que $T^\lambda=D_{\rm total}-M v(\lambda)$. Apliquemos esa cota con $M=R_*$ en una caja determinista de pendiente $\lambda$. Allí $B_M/q_M\lesssim\ell^{-5/2}$. Como $0\le v(\lambda)\le C/\ell$, se tiene $M v(\lambda)\le C\ell^5<\ell^{10}$. El truncamiento de $D_{\rm total}$ en (1) no aumenta la distancia a ese valor. En la excepción se paga $\le\ell^{10}$ para la variable truncada. Por integración,
$$
         \ell|v_*(\lambda)-v(\lambda)|
              \le C_{\alpha,\delta}\ell^{-5/2+2\delta/3+2\alpha}.
                                                                    \tag{6}
$$
Tomar $2\delta/3+2\alpha<\epsilon$ prueba las dos primeras afirmaciones de (2) usando (A) y la primera de (3), pues la sustitución de centro en $T$ es una constante de módulo $\le M|v_*-v|$. Se obtiene así también la cota de $D_{\rm total}$. El centro final nunca usa $\delta,\alpha$.

Para la expansión, hasta $R_3=2^{\lfloor3\log_2\ell\rfloor}$ tanto $v_*$ como $v_{R_3}$ dan error $O_\epsilon(\ell^\epsilon B_{R_3})$ en el defecto completo, por lo recién probado y [16, (1)]. Se comparan ambos en una misma caja de $R_3$ filas de pendiente determinista $\lambda$ en un evento de probabilidad positiva. Esto da $|v_*-v_{R_3}|\le C_\epsilon\ell^{-2+\epsilon}$. Se usa [17, (2)] para la última afirmación de (2).

### 4. Perfiles extremos

Por [17, §1], $0\le E^F\le E^G\le E^S\le D_{\rm total}$. El signo alto de (3) ya está probado. Para el bajo basta $E^F<M v_*(\lambda)\le C q_M$, y los tamaños $M\le\ell$ se cubren sólo con la no negatividad.

Si el plano termina en la fila $j$, su peso está acotado por $L_j$, el libre de las primeras $j$ filas con la duración total $V$. Si $j\le M/2$, comparando con $\lceil M/2\rceil$ filas se pierde al menos $c\sqrt\ell M$ por [08, §§1–2], imposible. Para $j>M/2$, sea $\mu=V/j$. El camino del plano ha visitado todas las filas de esa subcaja salvo posiblemente la última. Al tomar $I$ igual a toda la subcaja y eximir su última fila la duración cobrada vuelve a ser fija. Por la primera cota de (3) simultánea y la diferencia de formas libres,
$$
 \begin{split}
 E^F&\ge L-L_j+j v_*(\mu)-C_\beta\ell^\beta W_M,\\
 L-L_j&\ge\max(0,c\sqrt\ell(M-j)-K s_M).
 \end{split}                                                       \tag{7}
$$
El uso de la caja escogida por el óptimo es legítimo por la simultaneidad ya obtenida. Con $r=M-j$ se tiene $|\mu-\lambda|/\ell\lesssim r/M$. De (2) resulta
$$
      |j v_*(\mu)-M v_*(\lambda)|
        \le C_\beta'\ell^\beta(r/\ell+q_M\ell^{-5/2}).
$$
El término $r/\ell$ con su factor se absorbe en (7) si $r\ge K' M^{1/3}$ para un polilogaritmo suficientemente grande y $\beta<1$. En el resto $r/\ell\le K' B_M$. Tomar $\beta$ suficientemente pequeño según $\epsilon$ da (3). Se ha admitido expresamente que el óptimo del plano pare antes de alcanzar la fila final.

**Precisión.** La potencia $5/2$ surge tanto del costo de la tangente por pieza de altura cercana a $\ell^6$ como de la absorción de la variación de la pendiente en (5). La estimación permite todo grado polinómico, pero por sí sola no hace despreciable el error a partir de $\ell^6$ en la escala de fluctuación.

---

<a id="capitulo-26"></a>

## [26] Tracy–Widom GUE y campo reiniciado para cada $0<a<6/7$

**13 de diciembre de 2026.** Aplicación de [25, (1)–(3)] con la entrada puntual [M, (3.1)] y la de campo libre [M, Prop. 14.14]. Se mantienen la orientación y los perfiles de [M, §§2.1–2.4]. Para el campo se corrige también la pendiente de la parte afín que se sustrae.

### 1. Una altura

En el tiempo original una marca de la columna $j$ actualiza la altura a $1+\max(h_j,h_{j-1})$, con el vecino ausente a $-\infty$. Se permiten todos los perfiles $G$ con $G(1)=0$ y $G(j)\in[-\infty,0]$ en las demás columnas, entre la semilla $S$ y el plano $F$. Los relojes comunes son Poisson independientes de tasa uno por columna. Para $t\to\infty$, $k=t^{a+o(1)}$ entero con $0<a<6/7$ fijo, sean
$$
 \ell=t/k,\qquad \nu=\frac{a}{1-a}<6,\qquad
 c(t,k)=t+2\sqrt{tk}-k v_*(\ell),\qquad
 \sigma_0=\sqrt t\,k^{-1/6}=\sqrt\ell\,k^{1/3}.
$$
Aquí y en el campo $v_*$ se toma siempre de [25, (1)] con el parámetro $\ell$ de la sucesión. Es la esperanza truncada del costo de visitas completas de una caja determinista dividida por sus $\lfloor\ell^6\rfloor$ filas. La expansión de [25, (2)] identifica los primeros dos términos de esa esperanza por fila. Se usa el valor completo.

Sea $L(t,k)$ el libre correspondiente. Entonces
$$
 \sup_{S\le G\le F}
 \left| \frac{h_G(t,k)-c(t,k)}{\sigma_0}
       -\frac{L(t,k)-t-2\sqrt{tk}}{\sigma_0}\right|
           \xrightarrow{\mathbb P}0,\qquad
 \frac{h_G(t,k)-c(t,k)}{\sigma_0}
           \ \Longrightarrow\ {\rm TW}_{\rm GUE}.                 \tag{1}
$$
La segunda afirmación vale para toda selección medible admisible, incluso dependiente del entorno. Por reflexión [M, §2.3] se aplica [25, (3)] en la caja de $k$ filas de duración $t$. Con $k=\ell^{\nu+o(1)}$ los tres términos de $W_k/\sigma_0$ son
$$
   \ell^{-1/2} k^{-1/3},\qquad k^{1/6}/\ell,\qquad
                              k^{2/3}/\ell^4.                     \tag{2}
$$
Todos decrecen como potencias. Elegir $\epsilon$ menor que los márgenes da el primer límite, incluso con cota de potencia salvo excepción de cualquier potencia. El segundo es consecuencia de [M, (3.1)] pues $\sigma_0(1+\ell^{-1/2})^{2/3}\sim\sigma_0$. Los extremos de tiempo deterministas no son marcas casi seguramente. No se afirma integrabilidad de una altura que puede ser $-\infty$ en inviabilidad.

### 2. Campo y corrección del término lineal

Ahora $T=T_n\to\infty$, $K=K_n=T_n^{a+o(1)}$ inicialmente entero positivo, $\ell=T/K$, $0<a<6/7$ fijo, $K=\ell^{\nu+o(1)}$. En las columnas $i\in\mathbb Z$ y los tiempos de $\mathbb R$ se usan los núcleos crudos $P^{\rm raw},B^{G,{\rm raw}}$ de [17, §3], en una misma realización de los relojes. Entre $(u,i),(v,j)$ se toman las marcas de $[u,v)$ y las dos columnas extremas incluidas. El reinicio en $i$ con el perfil trasladado se hace inmediatamente antes de $u$ y la salida en $j$ se mide inmediatamente antes de $v$. Se recoge toda marca usada para llegar a una nueva fila. El libre permite omitir filas.

Para $z=(x,s;y,t)\in U=\{s<t\}$, $h=t-s$, $\zeta=y-x$, sea
$$
 \begin{split}
  \beta&=1+\ell^{-1/2},\qquad
  \tau=2T K^{-1/3}\beta^{1/3},\qquad
  \sigma=\sqrt T\,K^{-1/6}\beta^{2/3},\\
  \Phi(x,s)&=(Ts+\tau x,\lfloor Ks\rfloor),\\
  \chi(z)&=(T+2\sqrt{TK})h+\beta\tau\zeta,\\
  \chi_*(z)&=(T+2\sqrt{TK}-K v_*(\ell))h
                                   +(\beta-d(\ell))\tau\zeta,\\
  P_n(z)&=(P^{\rm raw}-\chi(z))/\sigma,\qquad
  B_n^G(z)=(B^{G,{\rm raw}}-\chi_*(z))/\sigma.
 \end{split}                                                       \tag{3}
$$
Los núcleos se evalúan entre $\Phi(x,s)$ y $\Phi(y,t)$, en orden admisible sobre cada compacto $\mathcal C\subset U$ para $n$ suficientemente grande. El coeficiente $d(\ell)=\kappa p'(\ell)=-\kappa/(\sqrt\ell(1+\sqrt\ell)^3)$ es negativo. Para el signo del centro se resta de la altura libre el defecto, cuya variación lineal en el tiempo es $d(\ell)$ a la precisión de [25, (2)]. Se tiene en la ley gráfica
$$
  \sup_{z\in\mathcal C}\sup_{S\le G\le F}
        |B_n^G(z)-P_n(z)|\xrightarrow{\mathbb P}0.                \tag{4}
$$
**Rectángulos.** En una ventana polinómica que cubra la imagen del compacto, se hace una sola reflexión global $(u,i)\mapsto(-u,-i)$. Para tiempos en una malla $\Delta=\ell^{-B}$ se aplica [M, (2.11)–(2.14)] a todos los perfiles y [25, (3)] a las cajas reflejadas. Dado el grado de ventana y la potencia de fallo se elige $B$ grande para que cada celda temporal contenga a lo sumo una marca de todas las columnas juntas, salvo excepción de la potencia pedida. En efecto con $m$ columnas y longitud $b$ de la ventana cuesta $O((b+\Delta)m^2\Delta)$ por el segundo momento factorial. Los vértices deterministas no son marcas casi seguramente.

Se encierra $[u,v)$ entre $[\lceil u\rceil_\Delta,\lfloor v\rfloor_\Delta)$ y $[\lfloor u\rfloor_\Delta,\lceil v\rceil_\Delta)$, preservando las filas. La altura de cada perfil y el libre son monótonos al extender el intervalo, y los dos libres difieren en a lo sumo dos por eliminación de marcas. El defecto buscado es al menos el del exterior menos dos y a lo sumo el del interior más dos. Esto incluye las posibles marcas en $u$ y en $v$ con la convención indicada. Ningún recorte de una marca de una cadena admisible se usa para preservar su admisibilidad.

En ambos redondeos el número de filas y la duración son
$$
 M=\lfloor Kt\rfloor-\lfloor Ks\rfloor+1=Kh+O(1),\qquad
 V=Th+\tau\zeta+O(\Delta).
$$
Uniformemente $M\asymp_\mathcal C K$ y $|V/(M\ell)-1|\le C_\mathcal C K^{-1/3}$. Al aplicar [25, (2)] con $\mu=V/M$ y $\lambda=\ell$ se obtiene
$$
 \begin{split}
 &|M v_*(V/M)-Kh v_*(\ell)-d(\ell)\tau\zeta|\\
 &\quad\le C_{\mathcal C,\epsilon}
 \left[\ell^{-1}+\ell^\epsilon q_K
        (K^{-2/3}+\ell^{-1/2}K^{-1/3}+\ell^{-5/2})\right]=o(\sigma).
 \end{split}                                                       \tag{5}
$$
La fila adicional se paga con $|v_*(\ell)|+\ell|d(\ell)|=O(1/\ell)$ y el desplazamiento temporal con $O(\ell^{-2}\Delta)$. Los cocientes de los tres términos tras $q_K$ por la escala, incluyendo $q_K$ y antes de la pérdida, son de órdenes
$$
      \ell^{-3/2},\qquad K^{1/3}/\ell^2,\qquad K^{2/3}/\ell^4 .
$$
Se elige $\epsilon$ menor que todos los márgenes aquí y en (2). Esto y [25, (3)] prueban (4) con margen de potencia y excepción arbitraria, sin condicionar la ley en los tiempos seleccionados. El término $|d(\ell)|\tau/\sigma$ tiene orden $K^{1/3}/\ell^{3/2}$ y en general no se puede omitir en (3).

### 3. Topología

En un acoplamiento con el directed landscape $\mathcal L$ que conserva la ley de los relojes comunes para cada $n$ se tiene
$$
    \boxed{\quad
     \sup_{z\in\mathcal C}\sup_{S\le G\le F}
              |B_n^G(z)-\mathcal L(z)|
                   \xrightarrow{\mathbb P}0
             \quad\text{para todo compacto }\mathcal C\subset U .\quad}
                                                                    \tag{6}
$$
En efecto el libre, las escalas y la aplicación $\Phi$ son exactamente los de [17, §3]. El régimen $K=T^{a+o(1)}$, $0<a<6/7$ está contenido en el de [M, Prop. 14.14], que permite $0<a<1$. Se usa la recuperación de los relojes de [17, §3] a partir de las evaluaciones con $u,v,s,t$ racionales en tiempos físicos $u,v$ y niveles $s,t$. La palabra de cada rectángulo se aproxima desde abajo en ambos tiempos en las mismas celdas de filas dentro de un compacto ligeramente mayor. Por tanto se conserva el límite uniforme del libre, sin presuponer una ley boreliana para la norma uniforme sobre los campos crudos. (4) en ese acoplamiento prueba (6). Los supremos sobre perfiles se reducen a los dos extremos por monotonía. Para los parámetros del compacto se admite la compleción como en [17, §3].

Las interpolaciones multilineales de malla $1/n$ de [17, §3], con cero en vértices no finitos o no admisibles, convergen en ley en $C(U)$ con la topología uniforme sobre compactos para toda selección medible de perfiles. En efecto sobre un compacto ampliado todos los vértices utilizados son admisibles y finitos simultáneamente con probabilidad que tiende a uno. El módulo de continuidad del límite a distancia $2/n$ y dos veces el error de (6) en ese compacto dominan el error entre interpolaciones y campos sin interpolar. Esto permite el agotamiento por compactos y conserva la uniformidad en los perfiles. El argumento para $K$ real de [17, §3] también se aplica. Con $b=\lfloor K\rfloor/K$, $T'=bT$, $K'=bK$ se conserva $\ell$, incluido $d(\ell)$. El cambio $(x,s)\mapsto (b^{-2/3}x,b^{-1}s)$ conserva las coordenadas físicas y ambos centros en (3), y $\sigma'=b^{1/3}\sigma$. Se concluye por $b\to1$ para los campos crudos y se interpola después del cambio de escala. El orden entre perfiles para las interpolaciones se usa sólo en el evento de finitud común, pues fuera de él el reemplazo por cero podría romperlo. Para una selección que también dependa de información adicional se compara la interpolación con la de la semilla en la ley original usando (4) en los vértices, antes de aplicar la convergencia débil de la segunda.

Los resultados son para núcleos reiniciados. El extremo $a=6/7$ no está contenido, ni se da una conclusión negativa sobre la ley límite en ese extremo. La comparación pierde allí su margen frente a la fluctuación en (2).
