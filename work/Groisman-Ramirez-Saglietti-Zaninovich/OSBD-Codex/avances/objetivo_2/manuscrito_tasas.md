# OSBD a densidad fija · IV. Tasas de convergencia

Errores de potencia para la varianza, la ley del perfil y las presiones. Estimaciones cuantitativas de la cola derecha de la semilla.

## Resultados del cuarto tomo

En el equilibrio ordinario a pendiente $r$, a sitio y tiempo deterministas, ponemos $S_n=h_0-h_n$ y tomamos $B_n$ interpolado en los valores $(h_i-h_0+ri)/\sqrt n$ en $i/n$. Para todo compacto interior de pendientes existe $a>0$ tal que para $A>0$ fijo
$$
    \left|\frac{\operatorname{Var}S_n}{n}-\chi(r)\right|
       +d_{\rm BL}\left(\mathcal L(B_n),\mathcal L(\sqrt{\chi(r)}\mathcal B)\right)
                                 \le C_A n^{-a}.
$$
Aquí $\mathcal B$ es browniano bilateral estándar y $d_{\rm BL}$ es la distancia acotada Lipschitz con norma uniforme en $[-A,A]$. Se obtiene el ahorro de potencia en (T). Las funciones $\chi$ y $v''$ son localmente Hölder.

Con $c=v'(r)$ y $A(r)=\chi(r)^2v''(r)/24$, para algún $\epsilon>0$,
$$
 \begin{aligned}
   P(b,r)&=bv(r)+b^3 A(r)+O(b^{3+\epsilon}),\\
   L_c(b)&=bg(c)+b^3 A(r)+O(b^{3+\epsilon}).
 \end{aligned}
$$
Para $b>0$ suficientemente pequeño, $n/T=c$ y $X=T b^3\ge1$, la semilla cumple
$$
    \log\mathbb E e^{b[H(T,n)-Tg(c)]}
             =X A(r)+O\big(\log^2(2+X)+X b^\epsilon\big).
$$
Se incluyen las consecuencias para las desviaciones moderadas con desplazamiento transversal. Las estimaciones admiten pendientes y direcciones móviles en compactos interiores.

## Modelo y dependencias

**Convenciones.** En cada marca de un reloj de Poisson de tasa uno, independiente por fila $i\in\mathbb Z$, se actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Las trayectorias que remontan el tiempo pueden cobrar la marca quedándose en su fila o retrocediendo una fila. $H$ indica el premio máximo de la semilla con valor $-\infty$ sin acceso, y $H^+$ usa cero sin acceso para los momentos puntuales y la interpolación. Los gradientes son $\eta_i=h_{i-1}-h_i$ y las actividades $f_i=1+\eta_i^+$. El equilibrio de ley $\mu_r$ se toma en la recta, independiente de los relojes posteriores a su corte inicial.

**Parámetros.** La pendiente de entrada $r$ corresponde a la dirección $c=v'(r)$ y al centrado de semilla $g(c)=v(r)-cr$. La entrada afín $-ri$ produce un premio adicional de $r$ por avance cuando se centra el tránsito. Se usa $P(b,r)$ para la presión de esa entrada y $L_c(b)$ para la de la semilla. Las definiciones y la dualidad se detallan en el [tomo I, capítulo 23](manuscrito_equilibrio.md#capitulo-23). Los cálculos se hacen en compactos de $I_*=(-\infty,r_*)$, que por el tomo III corresponden a compactos de $(0,1)$.

**Dependencias.** Los capítulos 104–107 usan insumos del tomo III anteriores a su prueba de la curvatura. Los restantes admiten (CU) como hipótesis o aplican el resultado del tomo III. Las pruebas de presión no utilizan las leyes límite de la semilla ni la identificación del paisaje.

**Consulta.** Los números de capítulo continúan desde el tomo III. Los superíndices remiten a otro tomo y capítulo. El [mapa](../../MAPA.md) da las referencias A a I. Los [dictámenes](tasas/revision.md) documentan las revisiones y los intentos descartados. La edición en Markdown conserva los enlaces originales del proyecto.

## Recorrido de la demostración

**1. Dos formas de elegir una arista.** Una se elige en la integral de contacto de dos destinos, con peso $I_{0,n}$. La otra es la bifurcación de dos trayectorias ordinarias inferiores. El capítulo 104 interviene en sólo tres filas durante $l$ unidades y fuerza la segunda desde la primera con costo $e^{O(l)}$. El control del incremento reciente al punto marcado requiere estimaciones en la muestra sesgada.

**2. Reiniciar al fallar.** El capítulo 105 acopla las separaciones elegidas en dos sistemas. Si una tentativa fracasa después de muchos pasos, se cobra el fallo desde los datos disponibles al principio de esa tentativa. Se obtiene una cota exponencial en el número de niveles consumidos. En el 106 se recupera la ley de los contactos comparando las dos densidades en una caja pequeña con un mismo recorte, incluido el caso de masa condicional de separación nula.

**3. La ley espacial y la forma.** La comparación se aplica a listas crecientes de posiciones. En el 107 da el error de potencia al abrir los huecos entre posiciones por traslaciones y convoluciones gaussianas. El 108 lo usa para comparar diferencias segundas a pasos vecinos mediante una misma entrada con deriva.

**4. Un momento exponencial por losa.** En los capítulos 109–110 se prueba el balance de tres fronteras con un test del perfil de salida en la ventana central. La media con deriva constante determina el coeficiente cúbico del salto. En el 111 se toma una entrada browniana con caída lineal y se estiman los aumentos del máximo debidos a cada bloque. El solapamiento entre bloques lejanos decae exponencialmente. Esto permite obtener un error relativo uniforme en los precios futuros.

**5. Volumen infinito y volumen finito.** El 112 itera la comparación con error relativo sobre losas independientes y obtiene las dos presiones. El 113 usa una recurrencia a la mitad de la duración restante para corregir el desplazamiento al imponer un destino exacto. Se obtiene un error cuantitativo para el logaritmo de la probabilidad de una desviación moderada.

## Índice de la demostración

### I. Separaciones y masas de contacto

- [104 · Del contacto a la separación mediante tres filas](#capitulo-104)
- [105 · Acoplamiento de separaciones con reinicio en caso de fallo](#capitulo-105)
- [106 · Comparar masas y perfiles con error de potencia](#capitulo-106)

### II. El perfil y la curvatura

- [107 · Invariancia con tasa de potencia y predicción de un gradiente](#capitulo-107)
- [108 · La curvatura y el coeficiente cúbico son localmente Hölder](#capitulo-108)

### III. La entrada browniana y las dos presiones

- [109 · Una losa con entrada gaussiana y observaciones en una ventana creciente](#capitulo-109)
- [110 · Balance de tres fronteras con una observación central](#capitulo-110)
- [111 · Un funcional de máximos que se reproduce con error relativo pequeño](#capitulo-111)
- [112 · Resto de potencia para las dos presiones](#capitulo-112)

### IV. La semilla a tiempo finito

- [113 · Momento puntual en volumen finito y cola derecha](#capitulo-113)

---

<a id="capitulo-104"></a>

## 104 · Del contacto a la separación mediante tres filas

[Nota original](tasas/intervencion.md) · [Índice](#índice-de-la-demostración)

Esta nota fortalece [ramas §3](manuscrito_forma.md#capitulo-92). Se trabaja con pendientes $r$ en un compacto de $I_*=(-\infty,r_*)$, en la recta, con velocidades $c=v'(r)$ y constantes locales uniformes. Se usan sólo resultados del tomo III anteriores a su prueba de (CU). Ponemos $a=0$, $b=n$ a tiempo cero, $n\ge1$. La ley ordinaria $\mathbb P$ es la de los relojes que construyen el equilibrio a pendiente $r$, con el desempate mínimo hacia atrás. La separación elegida es el punto $(b_*,s_*)$ donde la trayectoria hacia $b$ pasa de $b_*$ a $b_*+1$ mientras la de $a$ se queda en $b_*$. Es única casi seguramente por (OrigenesLibres). Para contactos usamos [las definiciones originales](manuscrito_equilibrio.md#capitulo-3), con $j=i+1$ y
$$
       M_n=\int I_{ab}\,d\lambda,\qquad
       d\nu_n=I_{ab}\,d\lambda/M_n,\qquad
       d\lambda=d\mathbb P\,du\,\#(di)\quad(u<0).
$$
Por [contactos §2](manuscrito_forma.md#capitulo-90), $0<d\le M_n\le C$. Las alturas $h_i(t)$ se leen justo antes del corte al intervenir y se anclan antes del intervalo en cuestión.

### 1. Incremento reciente del sitio marcado

Para $l\ge2$ entero y $m_i=f_i(u-)+f_j(u-)$ se tiene
$$
   \nu_n\{m_i>l\ \text{o}\ h_i(u)-h_i(u-l)>C_0l\}\le C e^{-d l}.
 \tag{CorrienteMarcada}
$$
El primer evento se controla por (ContactoLibre) de [aristas §7](manuscrito_forma.md#capitulo-78). Para el segundo trabajamos a horizonte finito con $m_i\le l$. Se tiene $I_{ab}\le l^2$ y en $I_{ab}>0$ la arista estricta de aquella prueba tiene déficit $D_i\le l$. Por (PruebaPeso) de [testigos](manuscrito_forma.md#capitulo-77) y la cota del supremo ponderado de [aristas](manuscrito_forma.md#capitulo-78), una prueba de relojes de las $L\ge1$ unidades anteriores a $u$, de costo ordinario $p$ para fila e instante fijos, cuesta para ese contacto a lo sumo
$$
          C l^2\exp(C\log^{100}(2+l+L))\sqrt p .
 \tag{RelojesMarca}
$$
En esta fórmula se permite fijar la prueba por el futuro de $u$ si su probabilidad condicional sigue acotada por $p$. Las cotas se mantienen por monotonía al abrir el horizonte.

A duración $l$ todos los caminos hacia $i$ tienen a lo sumo $16l$ cobros salvo una prueba de probabilidad $C e^{-d l}$ por (Cam) y por ello avanzan a lo sumo $16l$ filas. Basta acotar por $C_1l$ las diferencias $|h_{i-m}(u-l)-h_i(u-l)-rm|$, simultáneamente para $1\le m\le16l$. Precisamos cómo convertir esta prueba del perfil en pruebas de relojes.

En [Bernstein §§1–2](manuscrito_forma.md#capitulo-88) usamos $a=a_0>0$ fijo pequeño, $s=C_2l$ con $C_2$ suficientemente grande para $16l\le d_2 s w_{a_0}(r)/4$, y $s_k=L_0^k s$, $a_k=2^{-k}a_0$ con $L_0$ el factor de aquella prueba. Entonces $s_k a_k^2 w_{a_k}(r)\ge d_3 2^k l$. Se comparan las dos entradas lineales de cada nivel con las del siguiente para los dos destinos $i-m,i$, al tiempo $u-l$. Por (RectaLibre) los fallos de las pruebas de las rectas tienen costo ordinario $\le C e^{-d_4 2^k l}$ y duración hasta $u$ a lo sumo $l+s_{k+1}$. Se incluye en el primer nivel la cota de ambos premios afines para acotar sus diferencias por $C_1 l$ tras centrar. La cobertura por estos fallos vale salvo nulo. En efecto, si ninguno ocurre y la suma verdadera queda fuera de las dos cotas iniciales, debe fallar la comparación con el equilibrio verdadero a cada nivel final. Para cada fila y tiempo fijos la probabilidad de ese último fallo tiende a cero por §2 de aquella prueba. Tonelli permite retirar el nulo antes de imponer el peso.

Aplicando (RelojesMarca) y sumando en $m,k$ se conserva un costo $C e^{-d_5 l}$, pues $(1+\log l+k)^{100}=o(2^k l)$ uniformemente en $k\ge0$ al crecer $l$. Con la cota de cobros esto da (CorrienteMarcada).

### 2. La intervención

Para un punto marcado de $I_{ab}>0$ que cumple los límites de §1 cambiamos **sólo** los relojes de $i,j,j+1$ en $(u-l,u)$. Dividimos el intervalo en tres partes iguales. Pedimos exactamente la siguiente lista en las tres filas.

1. En el primer tercio, $K l$ marcas de $i$ con $K$ entero mayor que $C_0+4$.
2. En el segundo, una marca de $j$.
3. En el tercero, $d_a$ marcas de $i$, donde $d_a$ es el exceso de la palabra $ij$ sobre $ji$ en el primer destino, calculado **antes** del cambio.

La lista es vacía en las demás combinaciones de esas filas y tercios. Las fechas dentro de cada tercio son las de Poisson condicionadas por esos conteos. Llamamos $\omega'$ a la realización intervenida.

Sea $P_k$ el premio futuro de $k$ a $a$ y $Q_k$ el de $k$ a $b$. Escribamos $F,G$ para los máximos antes del cambio y $H_0=h_i(u)+f_i(u-)$. Por [aristas §7](manuscrito_forma.md#capitulo-78),
$$
 \begin{gathered}
 F-P_i\le H_0,\qquad G-Q_j\le H_0,\qquad
 d_a=(1+P_j-P_i)^+<d_b\le (1+Q_j-Q_i)^+ .
 \end{gathered}
$$
Aquí $P_i,Q_j$ son finitos y $P_j,Q_i$ pueden valer $-\infty$. Como $d_b>0$, se tiene $H_0>\max(h_i(u),h_j(u))$ por comparación con la palabra que sólo inserta en $j$. Además $d_a\le d_b\le 1+H_0-(1+\max(h_i(u),h_j(u)))\le l$.

La altura $H$ alcanzada en $i$ al fin del primer tercio supera a $h_i(u)+3l$. Por tanto supera a $H_0$, a $h_j(u-l)$ y a todas las alturas de $i-1$ hasta $u$, pues esa fila queda sin alterar y sus alturas no decrecen. Las dos alturas al corte pasan a ser $H+d_a,H+1$. Las filas anteriores a $i$ no cambiaron y las posteriores a $j$ sólo pudieron bajar, porque se mantuvo quieta $j+1$. En el destino $a$ gana $i$, eventualmente empatada con $j$, y el desempate mínimo selecciona $i$. En $b$ gana estrictamente $j$, por la desigualdad entre los dos precios relativos. Las marcas de $i$ del último tercio usan como predecesora su misma fila. En la marca de $j$ ambos caminos parten de $i$, y el de la derecha salta a $j$. Hemos probado
$$
            b_*(\omega')=i,\qquad u-l<s_*(\omega')<u.
 \tag{SepararTres}
$$
Las afirmaciones de orden valen para todas las fechas admisibles fuera de coincidencias, incluso en presencia de marcas en $i-1$.

### 3. Cambio de medida

Considérese un evento $E$ en la muestra marcada, y $A$ en la realización ordinaria. Si sobre $E$ y los límites de §1 la intervención da $A$ casi seguramente, entonces
$$
   \boxed{\quad
     \nu_n(E)\le C e^{-d l}+ C e^{C l}\mathbb P(A).
        \quad}
 \tag{TresFilas}
$$
Se pueden incluir datos auxiliares independientes que se conservan. En efecto, para cada $0\le d_a\le l$ el costo de pedir la lista en una muestra nueva independiente de las tres filas en ese intervalo es al menos
$$
        e^{-3l}\frac{(l/3)^{K l}}{(K l)!}\,\frac l3\,
                          \frac{(l/3)^{d_a}}{d_a!}\ge e^{-C l}.
$$
Por lo tanto, al costo de ese factor inverso y $l^2/M_n$, podemos exigir $A$ y (SepararTres) en la muestra con reemplazo independiente, olvidando después las restricciones iniciales y la lista. Para cada $i,u$ fijos dicha muestra tiene la ley ordinaria, incluida su entrada anterior por causalidad. Por Tonelli, en cada realización de esa ley se integra ahora sobre una sola fila y un intervalo de longitud a lo sumo $l$. Esto da (TresFilas) absorbiendo factores polinómicos. Si además $|u|<t$ se puede conservar en el segundo sumando el factor $\min(1,t/l)$.

La extensión del intervalo intervenido permite pagar $e^{O(l)}$ en vez de exigir vacío a una distancia muy pequeña del punto marcado y luego insertar $O(l)$ letras en ese hueco. El nuevo argumento usa pruebas que sobreviven al reemplazo. La intervención puede disminuir alturas a la derecha y no preserva automáticamente todas las implicaciones de (PalabraLibre).

### 4. Localización

Para $\epsilon>0$ fijo, $n$ grande, $T_n=t_r(\sqrt n)$ y algún $\kappa>0$,
$$
  \nu_n\{|u|\notin[n^{-\epsilon}T_n,n^\epsilon T_n]
                 \text{ o } |i-cu|>n^{1+\epsilon}\}\le C n^{-\kappa}.
 \tag{ZonaPotencia}
$$
Basta tomar $\epsilon$ arbitrariamente pequeño. Se usa [ramas §3](manuscrito_forma.md#capitulo-92) para las tres cotas ordinarias, que ya son de potencia, tolerando $O(l)$ en la época y la posición transversal por (SepararTres). Tomar $l=\max(2,\lfloor\gamma\log n\rfloor)$ con $\gamma>0$ suficientemente pequeño conserva una potencia en (TresFilas), tanto en el primer sumando como en el segundo.


La misma cuenta da, para todo $L\ge2$ y $T_n$ definido, uniformemente en $n$,
$$
  \nu_n\{|u|\notin[T_n/L,LT_n]\text{ o } |i-cu|>Ln\}
                                             \le C L^{-\kappa}.
 \tag{AjustePotencia}
$$
En efecto la época larga ordinaria cuesta $C L^{-2\theta}$ por (OrigenesLibres). En el desvío espacial se puede usar el radio $C n L^{2\Theta}$ en horizonte $2LT_n$ y tomar momentos de orden arbitrario en el confinamiento, pues $2\Theta<1$. Ponemos $t=T_n/L$, $l=\max(2,\lfloor\gamma\log L\rfloor)$. Para $t\ge l$ se usa la época corta $2t$ con radio $C n L^{-2\theta}$, como en (ZonaPotencia). Si $t<l$, la separación en duración $t+l$ exige una cadena de marcas en las filas $1,\ldots,n$ en ese orden dentro de $(-(t+l),0]$. En efecto el origen común de ambos caminos a esa duración es $\le0$. La probabilidad ordinaria es $\le(t+l)/n$ por la cola de Poisson. El factor $t/l$ de §3 deja a lo sumo $2t/n\le C l^{1-2\theta}L^{-2\theta}$ por (Reloj), pues $n=R_{T_n}\ge d T_n^{2\theta}$. Elegir $\gamma$ suficientemente pequeño da lo afirmado.

<a id="capitulo-105"></a>

## 105 · Acoplamiento de separaciones con reinicio en caso de fallo

[Nota original](tasas/reinicio.md) · [Índice](#índice-de-la-demostración)

El argumento de [comparación](manuscrito_forma.md#capitulo-100) pasaba por transiciones bajo la ley marcada $\nu_n$, de masa condicional posiblemente grande. Aquí se comparan **separaciones ordinarias**. La masa de cada celda condicionada por su exterior es a lo sumo uno. La segunda modificación es seguir explorando los datos conjuntos a través de rellenos parciales. El fallo a profundidad $m$ de un intento tiene probabilidad exponencialmente pequeña en $m$, condicionalmente en los dos datos al comienzo de ese intento.

### 1. Dos listas ordinarias

Trabajamos en un compacto interior de pendientes, con las unidades y las cotas de [escalas](manuscrito_forma.md#capitulo-85). Se usan (Tramos) y (TramosInf) de [premio superior](manuscrito_forma.md#capitulo-87), [datos](manuscrito_forma.md#capitulo-98) y [empalme](manuscrito_forma.md#capitulo-99). Para $n\le n'\le2n$, a la misma pendiente $r$, se considera para cada tamaño el dato $G_j$ consistente en la celda $C_j$ de la separación ordinaria y todos los relojes $\mathcal O_{C_j}$ fuera de su recinto $U_{C_j}$. Se escribe $N=\log_2 n$ y se usan
$$
 j_0=\lfloor 2N/5\rfloor,\qquad j_2=\lfloor N/3\rfloor,\qquad
                   j_1=\lceil(N+1)/4\rceil .
$$
Se admite en la partición de [datos §1](manuscrito_forma.md#capitulo-98) trasladar el origen de los tiempos en $A/c$ y el de la coordenada transversal en $B_0$, con $A,B_0$ enteros fijos, manteniendo la traslación en todos los niveles de ambas muestras. El sitio físico del nuevo origen está desplazado en $A+B_0$. Las subdivisiones y las identificaciones por traslación son las mismas. La frecuencia de datos admisibles sigue valiendo uniformemente en los desplazamientos. En efecto la prueba de [datos §2](manuscrito_forma.md#capitulo-98) ensaya un número acotado de celdas por índice para cada centro entero del volumen polinómico de separaciones. El control de las coronas, los márgenes respecto del centro y los cortes y las opciones de fechas usan sólo esas cotas y el tamaño de la celda. En particular, dado $\eta>0$, la probabilidad de tener más de $\eta N$ datos no admisibles es $\le C n^{-\kappa_\eta}$ en cada lista, usando tolerancia $\eta/2$ para $n'$ si hace falta.

Sea $p_C=\mathbb P(\text{separación en }C\mid\mathcal O_C)$, usando en cada lista su tamaño propio. La ley de $G_j$ en la celda determinista $C$ es la ley ordinaria de $\mathcal O_C$ multiplicada por $p_C$. Dado ese dato de probabilidad condicional positiva, el interior tiene la ley de Poisson condicionada en que la separación pertenezca a $C$. La transición a cualquier nivel inferior pide la celda descendiente $D$ y los relojes de $U_C\setminus U_D$ con densidad $p_D/p_C$ respecto de Poisson y conteo de las descendientes. Son probabilidades por desintegración, pues la celda final y su exterior determinan todos los datos previos.

Llamaremos **testigo de empalme** al par de rellenos de éxito producido en [empalme](manuscrito_forma.md#capitulo-99), incluidos sus auxiliares. En cada par de datos admisibles, por el éxito de probabilidad $\ge p_*$, ambas masas $p_C$ son $\ge p_*$. En efecto la separación ocurre estrictamente dentro de la madre. El margen $1/8$ de posición sirve para la celda de ancho $>1/2$, incluso contando el salto de una fila. Se usa el mismo desempate inferior en ambas listas.

### 2. Criterios que se pueden verificar por tramos

En las unidades de una madre $C$ de duración de celda $S$, para una descendiente $D$ a profundidad $m$ escribimos $q_m=2^{-m}$. El intervalo temporal $J_D$ de $U_D$ tiene longitud $4q_m$. Para una hija $D'$ a un paso, $J_{D'}\subset J_D$. En lo que sigue $m\ge k$ y $k$ se fijará suficientemente grande. Los tiempos físicos de la última celda siguen siendo grandes. En las coordenadas $s,x$ de la madre, para un intervalo $J$ de longitud $\le4q_m$ consideramos el test siguiente, usando sólo los relojes de $J$ en $|x|\le2$.

- Todo tramo en esa zona durante cualquier subintervalo de $J$ tiene, en las unidades de la madre, precio y oscilación que satisfacen
$$
                 Z/B\le q_m^{\theta/2}-k' q_m^{-\theta}D_{\rm osc}.
$$
- Para cada subintervalo de $J$ y cada salida en $|x|\le1$ existe una conexión hacia atrás en esa zona, con precio dividido por $B$ al menos $-q_m^{\theta/2}$ y oscilación a lo sumo $q_m^\theta$.

Se toman los límites a ambos lados de las marcas y $k'>0$ fijo suficientemente chico. Verificamos el test en $J_D$ y por separado en las dos componentes de $J_D\setminus J_{D'}$ para cualquiera de las posibles hijas a un paso. En los cortes deterministas se usa la misma convención para incluir cada cobro una sola vez. Bajo Poisson, para $C$ fija y dado su exterior, la probabilidad de algún fallo de esos tests para las descendientes a profundidad $m$ es
$$
                        \le C_h 2^{-hm}\qquad(h>0).
 \tag{Piezas}
$$
En efecto todas las pruebas están dentro de $U_C$. En la losa madre prolongada con relojes ordinarios, para cualquier subintervalo probado tenemos $\delta\le C q_m$ en (Tramos) y (TramosInf). Con $V\le q_m^{-\theta/8}$ las cotas de error en la zona de las puntas son $O(q_m^{5\theta/8})$ y la conexión inferior tiene oscilación $O(q_m^{13\theta/8})$. Sirven las versiones con llegada prescrita, por lo que el camino inferior permanece en la zona. Se usa la cota de cada momento fijo de $V$. Incluso una unión sobre $O(q_m^{-1-2\Theta})$ celdas y un número acotado de hijas por celda queda absorbida.

Fijemos un testigo de empalme en el par de madres y su descendiente común $D_k$ de la separación. En todo lo que sigue se entiende que los rellenos verifican las convenciones de [empalme §1](manuscrito_equilibrio.md#capitulo-17), incluyendo las exclusiones de simultaneidades y marcas en los cortes. Tomamos $k$ grande para que el recinto de esa descendiente quepa en la región de relojes compartidos y sirva el reemplazo de [empalme §1](manuscrito_forma.md#capitulo-99). En particular, todo $J_{D_k}$ en $|x|\le2$ queda en el intervalo común, con $W>2$. Recorremos descendientes identificadas
$$
                           D_k\supset D_{k+1}\supset\cdots\supset D_m .
$$
Se conserva el exterior de $U_{D_k}$ de cada testigo. Los nuevos relojes en $U_{D_k}\setminus U_{D_m}$ se toman iguales en los dos sistemas. Suponemos exitosos los tests de las dos componentes a cada paso desde $k$ hasta $m-1$. Esos tests se leen en los exteriores ya revelados, pues no intervienen tiempos del intervalo siguiente. Completamos con relojes iguales en $U_{D_m}$ que pasen el test en $J_{D_m}$, incluido lo ya conocido en la parte de ese intervalo fuera de $U_{D_m}$. Toda la lista resultante satisface las dos pruebas del reemplazo de $D_k$.

En efecto cualquier tramo en $|x|\le2$ se corta en a lo sumo dos partes por nivel y una última. El costo positivo total es $\le C q_k^{\theta/2}\le q_k^{\theta/4}$ y se conserva un descuento de al menos $k' q_k^{-\theta}$ por la oscilación total, que es a lo sumo la suma de las parciales. Se reduce a $k'$ la constante admisible de (HijaSupLibre), si es necesario. Para el enlace desde la salida de módulo $\le1/2$ se procede hacia atrás, con el mismo error de precio y suma de oscilaciones $\le C q_k^\theta\le q_k^{\theta/2}$. Todas las salidas intermedias siguen en módulo $\le1$.

Por tanto, para las dos realizaciones completadas, se cumplen simultáneamente
$$
 \begin{aligned}
 &\mathbf1_{\{\text{separación en } D_m\}}^{(1)}
       =\mathbf1_{\{\text{separación en }D_m\}}^{(2)},\\
 &\text{en caso afirmativo, las separaciones coinciden por traslación},\\
 & I_{0,n}(i,u)^{(1)}=I_{0,n'}(i',u')^{(2)}
             \qquad\text{para todo ensayo identificado en }D_m .
 \end{aligned}
 \tag{Estables}
$$
La última afirmación es (CoincidenciaLibre) aplicada al reemplazo de $D_k$, ya que los ensayos están en esa celda. Para las otras dos, después del reemplazo y sin inserciones, para cada destino relativo hay aún un cobro común antes y otro después de la losa media. Los óptimos superan el umbral del cobro común en las dos primeras losas breves y quedan entre ellas en los relojes comunes por el argumento de [empalme §3](manuscrito_forma.md#capitulo-99). Al intercambiar los segmentos entre los dos encuentros se obtiene igualdad de las trayectorias inferiores en el intervalo medio. El desempate inferior da el menor segmento entre esos extremos, como en [el tomo I, empalme §7](manuscrito_equilibrio.md#capitulo-17). Así las dos trayectorias de cada sistema, comparadas destino a destino con las del otro, coinciden en las fechas de $D_m$ por traslación. Una separación en ese intervalo se reconoce por las posiciones justo antes y después de la marca. No se requiere el punto común auxiliar de la losa media después del reemplazo, ni que la nueva separación siga en $D_k$.

### 3. Duración del intento fallido

Partimos de dos datos admisibles a índice $j\ge j_2$. El intento explora transiciones de las dos listas hasta fracasar o llegar a $j_1$ sin fallo. Exigimos $n$ suficientemente grande para que $j_2-j_1>k$. Sea $L$ la cantidad de niveles consumidos por el intento. Con $k$ fijo suficientemente grande hay $\lambda>0$ fijo tal que, dada la historia al iniciar el intento,
$$
              \mathbb E[e^{\lambda L}\mathbf1_{\rm fracaso}
                                \mid\text{historia}]\le1-p_*/4 .
 \tag{CostoReinicio}
$$
Describimos los sorteos y probamos la desigualdad.

**El primer paso.** Tomamos la submedida del acoplamiento ordinario de los dos rellenos en el suceso de empalme, guardando el testigo como auxiliar. Se proyecta en cada margen a la descendiente de la separación a profundidad $k$ y a su exterior. Esta submedida de masa al menos $p_*$ tiene cada proyección dominada por la transición verdadera de profundidad $k$. En efecto, al proyectar la ley ordinaria restringida a separación en la madre se obtiene esa transición multiplicada por $p_C\le1$. Se completa la submedida por el producto normalizado de las dos diferencias de medidas, declarando fracaso de longitud $k$ en el complemento. En el éxito sólo se usa el testigo para justificar las propiedades de §2. A partir de este paso cada nueva transición marginal se sortea con su ley verdadera dado su propio dato, también condicionalmente en toda la historia conjunta hasta antes de ese sorteo, incluidos los auxiliares.

**Continuación.** Supongamos que el intento sigue a profundidad $m\ge k$, $j-m>j_1$. Escribimos $D=D_m$. Las condiciones de §2 hasta $m-1$ se conservan. En el interior de la celda actual identificada, sean $\Pi$ la ley de Poisson sobre $U_D$ y $A_i$ el evento de separación en $D$ para la lista $i=1,2$ con su exterior correspondiente. Las leyes a proyectar para el paso siguiente son $\Pi(\cdot\mid A_i)$, pues cada $p_D^{(i)}>0$ casi seguramente en su propia lista. Sea $H$ el test de §2 en $J_D$ y $\varepsilon_i=\Pi(H^c\mid A_i)$. El test es común porque en su losa temporal y su radio el exterior ya es el mismo. Por (Estables) los eventos $A_i\cap H$ coinciden y en ellos coinciden las separaciones. Retenemos la submedida común de masa
$$
                  \Pi(A_1\cap H)/\max(p_D^{(1)},p_D^{(2)})
                      =1-\max(\varepsilon_1,\varepsilon_2).
$$
Se usa el relleno idéntico en esta porción y se completan los restos por producto normalizado. Proyectamos al nuevo dato en cada lista. Se declara fracaso si se usó el complemento o si algún test de las dos componentes de $J_D\setminus J_{D_{m+1}}$ falló en la parte común. En otro caso se conserva exactamente la condición de §2 para $m+1$. La condición $H$ usada al elegir la porción común **se olvida** al pasar al siguiente dato. El interior que se rellenará luego sólo queda condicionado por la separación en la nueva celda, cada vez con su propia ley. Todo sorteo puede realizarse con núcleos medibles por integración en espacios de configuraciones de Poisson y normalización de medidas finitas en los conjuntos de masa positiva.

**Control desde la madre inicial.** La probabilidad de fracaso en el paso de $m$ a $m+1$, dada la historia al comienzo del intento, es a lo sumo
$$
                               C_h p_*^{-1} 2^{-hm},\qquad h>0 .
 \tag{FalloTardio}
$$
Para verlo, la subley de cada uno de los datos de profundidad $m$ restringida a los intentos que siguen activos está dominada por la transición verdadera desde la madre inicial. La afirmación vale para el paso largo por construcción y sigue por composición de las transiciones verdaderas, pues en cada historia sólo se pierde masa al restringir al éxito. Al integrar $\varepsilon_i$ bajo esa transición se obtiene la probabilidad, en la ley ordinaria dada la separación en la madre, de fallo del test de $J_D$ en la descendiente de profundidad $m$ de la separación. Se acota por (Piezas) dividido por $p_C\ge p_*$. Para las dos componentes se usa la misma dominación después del paso a $m+1$, pues el evento se lee ya en el dato de ese nivel, fijado el índice inicial. El ancestro a profundidad $m$ se deduce de ese dato. Esto prueba (FalloTardio). No se aplica (Piezas) bajo un condicionamiento arbitrario en los relojes ya revelados.

Tomando por ejemplo $h=2$, la parte del fracaso posterior al primer paso cuesta en probabilidad $\le p_*/2$ eligiendo $k$ grande. El primer fracaso cuesta $\le1-p_*$. Como $k$ está fijo y la otra cota es geométrica desde $k$, se puede elegir $\lambda>0$ suficientemente pequeño para (CostoReinicio), uniformemente en el nivel terminal.

### 4. Comparación en la última celda

Tomamos los dos datos iniciales de índice $j_0$ independientes con sus leyes ordinarias, fijado el desplazamiento de la partición. Mientras el índice sea $\ge j_2$, si los dos datos son admisibles se realiza el intento de §3 y se reinicia en caso de fracaso con los dos datos alcanzados. Si alguno no es admisible se baja un paso con transiciones independientes. Si se supera el límite de inicio de intentos sin éxito se completan las listas hasta $j_1$ con transiciones verdaderas. Para cada lista la ley del dato final dada la pareja inicial sigue siendo la transición desde su propio dato inicial. En efecto para cualquier función acotada de su dato final, la media condicional calculada desde su dato actual bajo la ley verdadera es una martingala en los pasos conjuntos. Cada paso, largo o corto, preserva la media **antes** de revelar su indicador y testigos. El número de pasos está acotado. Como el último dato determina los anteriores, esto da también la ley verdadera de cada lista.

Con probabilidad al menos $1-C n^{-\kappa}$ se llega a $j_1$ por un intento que no fracasó y empezó a índice $\ge j_2$. Para probarlo usamos la frecuencia de §1 con $\eta<1/200$. Fuera de un evento de probabilidad $C n^{-\kappa_\eta}$ se saltan a lo sumo $2\eta N$ índices por inadmisibilidad. En ausencia de éxito la suma de las longitudes de los intentos fallidos debe ser entonces $\ge j_0-j_2-2\eta N\ge d N$. El producto de los factores $e^{\lambda L}\mathbf1_{\rm fracaso}$ sobre los intentos tiene esperanza a lo sumo uno. Basta aplicar (CostoReinicio), contando cada intento como un paso, y completar con factores uno en los restantes pasos hasta $j_0-j_1+1$. Se obtiene el costo $e^{-d\lambda N}$ sin condicionar en la frecuencia futura.

En conclusión, llamando $D$ a la celda final de cada lista, con error de probabilidad $\le C n^{-\kappa}$ hay una madre de cada una, en un mismo nivel $j\ge j_2$, con los datos finales identificados en la región de §2. Para **todo** relleno común que satisfaga el test del intervalo $J_D$ en las unidades de esas madres valen las tres afirmaciones de (Estables), con
$$
              q_m=2^{-(j-j_1)}\le C n^{-1/12}.
 \tag{Reinicio}
$$
En la afirmación final no se exige haber conservado el interior original del testigo. La probabilidad del fallo del test en un nuevo relleno arbitrariamente condicionado podría ser grande. Se controlará integrando de nuevo con las leyes verdaderas.

<a id="capitulo-106"></a>

## 106 · Comparar masas y perfiles con error de potencia

[Nota original](tasas/potencia.md) · [Índice](#índice-de-la-demostración)

Tomamos $n\le n'\le2n$, $N=\log_2 n$, las listas ordinarias y los niveles $j_0,j_2,j_1$ de [reinicio](#capitulo-105). En cada lista se usa su propio par de destinos, con separación ordinaria y contacto marcado de [intervención](#capitulo-104). Las estimaciones son uniformes en cada compacto interior de pendientes. El exponente positivo $\kappa$ puede reducirse de una fórmula a la siguiente. Demostraremos
$$
 \boxed{\begin{aligned}
          |M_n-M_{n'}|&\le C n^{-\kappa},\\
 \left|\int I_{0,n}F\,d\lambda-M_n\mathbb E F\right|
      &\le C n^{-\kappa}\left(\|F\|_\infty+\sqrt n\sum_s L_s\right).
 \end{aligned}}
 \tag{CompararPotencia}
$$
Aquí $F$ es función acotada de cualquier lista finita de alturas a tiempo cero en $[-n^2,n^2]$, invariante por suma de constantes y de costos Lipschitz individuales $L_s$ en las alturas sin escalar. A la derecha se evalúa en la ley ordinaria. La cota no depende del largo de la lista.

### 1. Dos densidades en el mismo espacio

Para una celda determinista $D$ de índice $j_1$ sean $p_D$ la masa condicional de la separación ordinaria y
$$
     m_D=\int\sum_{i:(i,u)\in D}
          \mathbb E[I_{0,n}(i,u)\mid\mathcal O_D]\,\mathbf1_{u<0}\,du .
$$
$D$ se lee en las coordenadas de [datos](manuscrito_forma.md#capitulo-98), con el desplazamiento común permitido en [reinicio §1](#capitulo-105). En la segunda lista se cambia $n$ por $n'$. El dato $G_{j_1}$ de celda y exterior tiene densidades $p_D,m_D/M_n$ bajo la separación ordinaria y bajo $\nu_n$, respecto de la ley ordinaria de $\mathcal O_D$ por conteo en $D$. El dato de índice $j_0$ y todos los intermedios son funciones del de $j_1$. Usamos el mismo recorte $A_n=n^\alpha$ en las dos listas, con $\alpha>0$ pequeño fijo. Ponemos
$$
     R_D=\min(A_n,m_D/p_D)\quad (p_D>0),\qquad R_D=0\quad(p_D=0).
$$
Elegiremos un mismo desplazamiento determinista para ambas listas tal que
$$
             \sum_D\mathbb E (m_D-p_D R_D)
                          \le C_\alpha n^{-\kappa_\alpha}.
 \tag{Recortar}
$$
En particular se incluye en la pérdida la masa de los exteriores de probabilidad condicional de separación cero.

Sea $l=\max(2,\lfloor\gamma\log n\rfloor)$ con $\gamma>0$ suficientemente pequeño según $\alpha$. Elijamos primero los desplazamientos enteros de tiempo en las unidades $1/c$ y de espacio transversal, independientes uniformes en los residuos módulo $2^{j_1}$ y $d_{j_1}$ respectivamente. Para cada punto marcado fijo la probabilidad de que quede a distancia $\le2l$ de alguna frontera de su celda final en cualquiera de las coordenadas físicas $u,i-cu$ es a lo sumo
$$
              C l(2^{-j_1}+1/d_{j_1})\le C l n^{-\theta/2}.
$$
Usamos $R_{2^{j_1}/c}\ge d n^{\theta/2}$ y $\theta<1/2$. Se puede fijar un desplazamiento con esa cota para la suma de las dos probabilidades marcadas, aumentando $C$. La elección no depende de las muestras individuales.

Fuera del borde, (SepararTres) produce una separación en la misma celda final. Toda la intervención está en su recinto a $n$ grande, de modo que $E_D=\{m_D>A_n p_D\}$ se conserva, incluido el caso $p_D=0$. En la ley de la separación ordinaria el costo de ese evento en la celda de la separación es
$$
              \sum_D\mathbb E p_D\mathbf1_{E_D}
                         \le A_n^{-1} \sum_D\mathbb E m_D=M_n/A_n .
$$
Por (TresFilas) el costo en la muestra marcada es $\le C(l n^{-\theta/2}+e^{-d l}+e^{C l}/A_n)$. Se toma $C\gamma<\alpha/2$. Al multiplicar por $M_n$ se obtiene (Recortar). El argumento usa el desplazamiento sólo para los bordes de las celdas finales.

### 2. Un costo de fallo en la última celda

A una celda $D$ de índice $j_1$ asociamos $E(D)$, fallo en los relojes originales de al menos uno de los tests de [reinicio §2](#capitulo-105) en $J_D$, en las unidades de alguno de sus ancestros $C$ a nivel $j_2\le j\le j_0$. Se usa $m=j-j_1$ en cada test. Para los dos tipos de muestreo, con $D_{\rm sep},D_{\rm mar}$ las celdas finales respectivas,
$$
        \mathbb P(E(D_{\rm sep}))+\nu_n(E(D_{\rm mar}))
                               \le C n^{-\kappa_0}
 \tag{FinalRaro}
$$
con $\kappa_0>0$ independiente de $\alpha$ y del desplazamiento. En efecto, por (ZonaPotencia) y las cotas ordinarias de que parte, ambas ubicaciones tienen antigüedad entre $n$ y $n^{D_0}$ y coordenada transversal de módulo $\le 2n^{3/2}$ salvo un error de potencia, tomando $D_0>2+1/(2\theta)$. Esto usa $1/(2\Theta)>1$ y sirve también para el otro tamaño.

Hay una cantidad polinómica de celdas finales que tocan ese volumen. Por (Piezas), $m\ge N/12-O(1)$ y unión, la probabilidad ordinaria de algún fallo en esa lista es $\le C_p n^{-p}$ para cada $p>0$. Para la muestra marcada se puede pagar ahora el volumen completo. En la zona determinista de filas y tiempos indicada, adjuntando a la integral un evento ordinario $E$ se tiene
$$
        \int_{\rm zona} I_{0,n}\mathbf1_E\,d\lambda
                  \le C n^{D_0+2}\sqrt{\mathbb P(E)} .
 \tag{Volumen}
$$
Es Cauchy–Schwarz a punto fijo por $I_{0,n}\le m_i^2$ y (GradExp). Se toma $E$ la unión de fallos anterior y $p$ suficientemente grande. Así se obtiene (FinalRaro) sin condicionar en la elección de un testigo de empalme. La misma cuenta vale para cualquier unión de probabilidad ordinaria menor que toda potencia inversa de $n$.

### 3. Comparación bajo la ley ordinaria

Para el acoplamiento de (Reinicio), llamemos $R_1,R_2$ a los valores recortados en las dos celdas finales. Entonces, para algún $\alpha>0$ fijo,
$$
                  \mathbb E |R_1-R_2|\le C n^{-\kappa}.
 \tag{CocienteCelda}
$$
En efecto el fracaso de (Reinicio) cuesta a lo sumo $A_n$ por su probabilidad. En éxito, dado el par de historias, sean $H$ el test común final en las unidades de la madre del último intento y $\Pi$ la ley ordinaria **nueva** del interior común. El test utiliza los mismos relojes dentro y fuera de la última caja en la región pertinente. Por (Estables), en $H$ los indicadores de separación en la celda y todos los valores del integrando de contacto en ella son los mismos. Al trasladar los puntos de ensayo se preservan Lebesgue y el conteo. En la madre de éxito las celdas están antes del presente por la condición de los cortes. Por tanto las contribuciones de $H$ a $p_i=p_D^{(i)}$ y $m_i'=m_D^{(i)}$ son comunes, digamos $p^g,m^g$. Sean $p_i^b,m_i^b$ las respectivas contribuciones de $H^c$. Para $p_i>0$ y $R^g=\min(A_n,m^g/p^g)$, usando $R^g=A_n$ si $p^g=0$, se cumple
$$
               |R_i-R^g|\le \frac{m_i^b+A_n p_i^b}{p_i}.
$$
En efecto agregar al numerador cuesta a lo sumo $m_i^b/p_i$ y aumentar el denominador reduce el valor recortado en a lo sumo $A_n(1-p^g/p_i)$. La desigualdad sigue siendo cierta con $p^g=0$ por acotación.

Para integrar el mayorante se reemplaza el fallo de $H$ por $E(D)$ en la correspondiente lista. Ese nuevo mayorante depende sólo del dato final propio. Con su ley ordinaria el factor $p_i$ se cancela. La integral de la parte del numerador resulta a lo sumo $M_n\nu_n(E(D_{\rm mar}))$, y la del denominador a lo sumo $A_n\mathbb P(E(D_{\rm sep}))$. Los exteriores con $p_i=0$ sólo se incorporan al mayorar. Lo mismo vale en la segunda lista. Se elige $\alpha$ menor que la mitad de los exponentes positivos de (Reinicio) y (FinalRaro), que son independientes de ese recorte. Esto prueba (CocienteCelda).

Sea $g_i$ la esperanza ordinaria de $R_i$ condicionada por su propio dato inicial $G_{j_0}$. Por la conservación de las marginales dada la pareja inicial en [reinicio §4](#capitulo-105) y Jensen se obtiene
$$
          \mathbb E|g_1-g_2|\le C n^{-\kappa}.
$$
Promediando se comparan las medias de $R_i$, que por (Recortar) distan de las masas verdaderas en una potencia inversa. Esto prueba la primera línea de (CompararPotencia). Como los datos iniciales son independientes, promediar sólo en el segundo muestra también que $\mathbb E|g_1-M_n|\le C n^{-\kappa}$, ajustando el exponente. En particular, para cualquier función $\Psi$ acotada por uno del dato de índice $j_0$,
$$
 \left|M_n\mathbb E_{\nu_n}\Psi(G_{j_0})-
                  M_n\mathbb E_{\rm sep}\Psi(G_{j_0})\right|
                                \le C n^{-\kappa}.
 \tag{ExteriorPotencia}
$$
En la primera esperanza se usa la celda del contacto, en la segunda la de la separación. Esto se sigue de (Recortar) para la primera y de la definición de $g_1$ para la segunda. La comparación se refiere al dato exterior con su celda, y deja fuera el interior de ésta.

### 4. Test de alturas finales

En la zona de §2 se usa la lista de celdas de índice $j_0$ que la tocan. Es de tamaño polinómico. Para cada una se calcula $\Psi$ por la misma fórmula que $F$, omitiendo todos los relojes en las cuatro unidades temporales de su recinto a lo ancho de la recta. El corte superior precede al presente. La entrada en el inferior está determinada por el pasado, con ancla arbitraria. El cálculo sólo usa el dato exterior y $\|\Psi\|_\infty\le\|F\|_\infty$. Para las demás celdas ponemos cero.

Los conos de todos los sitios en $[-n^2,n^2]$ al corte superior quedan en $[-n^{D_0+2},n^{D_0+2}]$ salvo probabilidad de todo orden inverso por los tiempos de primeros avances. Los aumentos en ese radio entre los dos cortes en la evolución sin alterar son $\le n^{9/20}$ con el mismo tipo de costo, por (CorrienteLibre) o (DifusivoLibre) de cada orden fijo y duración $O(n^{2/5})$. Se hace unión sobre todas las celdas y sitios. Por (Volumen) estos errores siguen siendo menores que cada potencia inversa de $n$ en la parte de la muestra marcada en la zona. En éxito, usando una misma ancla antes de los dos cálculos, la contracción de los máximos da $|F-\Psi|\le n^{9/20}\sum_s L_s$. Por tanto en ambas leyes la diferencia en primera norma es $\le n^{9/20}\sum_s L_s+C n^{-\kappa}\|F\|_\infty$, incluyendo la cola de la zona. Se aplica (ExteriorPotencia) por homogeneidad. Como en la ley de la separación el ambiente completo tiene la ley ordinaria, se obtiene la segunda línea de (CompararPotencia).

<a id="capitulo-107"></a>

## 107 · Invariancia con tasa de potencia y predicción de un gradiente

[Nota original](tasas/perfil.md) · [Índice](#índice-de-la-demostración)

En esta nota reforzamos [la identificación del perfil](manuscrito_forma.md#capitulo-101) usando [la comparación de masas](#capitulo-106). Todos los exponentes son positivos, uniformes en compactos interiores de pendientes, y se pueden disminuir al pasar de una conclusión a otra. La ley es la ordinaria en la recta a tiempo y sitio fijos. Denotamos por $\mathcal B$ un browniano bilateral estándar anclado en cero. Con las convenciones de (PerfilLibre) se tiene para algún $a>0$
$$
 \begin{aligned}
  |M_n(r)-M_\infty(r)|+\left|\operatorname{Var}_{\mu_r} S_n/n-\chi(r)\right|
                  &\le C n^{-a},\\
  d_{\rm BL}\big(\mathcal L(B_n^r),\mathcal L(\sqrt{\chi(r)}\mathcal B)\big)
                  &\le C_A n^{-a},\\
  |\chi(r)-\chi(s)| &\le C |r-s|^a,\qquad
       \chi(r)=2M_\infty(r)/v'(r)\ge v(r)/v'(r).
 \end{aligned}
 \tag{PerfilPotencia}
$$
El radio $A>0$ en la segunda línea es fijo. Para este resultado bastan los capítulos del tomo III previos a la comparación de masas y las pruebas [intervención](#capitulo-104), [reinicio](#capitulo-105) y [potencia](#capitulo-106). En particular se puede utilizar dentro de la prueba de curvatura.

### 1. El telescopio con funciones suaves

La primera línea de (CompararPotencia) sumada en las escalas diádicas y luego aplicada entre dos tamaños consecutivos de esa escala da $|M_n-M_\infty|\le C n^{-\kappa}$. Usamos las cotas $v/2\le M_n\le C$ para definir $\chi$. Si $n^{4/5}\le d\le C_A n$, la segunda línea de (CompararPotencia) a tamaño $d$, por traslación, da (ListaPerfil) con $C_A n^{-4\kappa/5}$ en vez del costo logarítmico. En efecto el radio admisible $d^2$ supera a $C_A n$, y $\sqrt d\le C'_A\sqrt n$.

En [perfil §2](manuscrito_forma.md#capitulo-101) tomamos $\delta,\epsilon$ con
$$
        \max(4/5,1/(2(1-\Theta)))<\delta<1,\qquad
                         0<\epsilon<1/2-\Theta
$$
y $l=\lfloor n^\delta\rfloor$. Para $m$ posiciones ordenadas $a_i$ en $[-(A+1)n,(A+1)n]$ ponemos $Q_i=(l\sqrt n)^{-1}\sum_{a_i<k\le a_i+l}(h_k+rk)$. Usamos funciones $G\in C_b^3(\mathbb R^m)$ invariantes por suma de constantes y $D_G=\sum_{e=0}^3 m^e H_e$ con $H_e$ la mayor cota de las derivadas parciales de orden $e$. En (GrupoLibrePerfil) el costo, dividido por $D_G$, queda acotado por una constante por
$$
 n^{-4\kappa/5}+n^{4/5}/l+\sqrt n/l+1/\sqrt n+
            \sqrt n\, l^{\Theta-1}+l^{\Theta-1/2+\epsilon}.
$$
En particular todos los exponentes son estrictamente negativos. Se usó que el costo de las derivadas del test $\partial_{ij}G(Q)$ suma a lo sumo $m H_3/\sqrt n$ en las alturas, incluso con repeticiones. Los errores de Taylor de la traslación y del área cuestan $O(\sqrt n/l+1/\sqrt n)$, el de pares cercanos $O(n^{4/5}/l)$ y el de la aproximación de la actividad los dos últimos términos. No se aplica el estimado nuevo a distancias menores que $n^{4/5}$.

Al abrir un hueco entre dos grupos, los términos internos de la segunda derivada se cancelan por antisimetría del signo y los demás, a hueco $\ge l$, suman la segunda derivada en la dirección del grupo derecho. Su coeficiente después de dividir por $v'(r)n$ es $\chi/(2n)$. El error de usar un incremento normal de varianza $\chi/n$ en ese grupo es por tanto $O_A(D_G n^{-1-\gamma})$ por paso, para algún $\gamma>0$ con $\gamma\le 1/2$ que absorbe también el resto cúbico gaussiano. Con hueco $<l$ basta $O_A(D_G/n)$. La convolución con los incrementos posteriores no aumenta $H_e$. Como en [perfil §3](manuscrito_forma.md#capitulo-101) se concluye
$$
 \left|\mathbb E G(Q)-
          \mathbb E G((\sqrt\chi\mathcal B(a_i/n))_i)\right|
            \le C_A D_G(n^{-\gamma}+m l/n).
 \tag{SuavesPotencia}
$$
La altura común de partida se cancela por invariancia. Se abren a lo sumo $2(A+1)n$ unidades en total, de las que a lo sumo $ml$ corresponden a huecos cortos. Se puede incluir el ancla cero en cualquier posición de la lista.

### 2. Malla, suavizado y momentos

Elijamos $0<b<\min(\gamma,1-\delta)/20$. Interpolamos en un conjunto de $m=O_A(n^b)$ nodos de la malla $n^{-1}\mathbb Z$ que incluye cero y encierra $[-A,A]$, con paso máximo $\le2n^{-b}$. El error esperado del perfil o del browniano para un test de norma acotada Lipschitz uno es $O_A(n^{-b/4})$. Basta la seminorma de Hölder de orden $1/4$ acotada en primera norma por (DifusivoLibre) a orden ocho y encadenamiento. En el test de los nodos se resta primero el valor en cero, obteniendo una función de módulo $\le1$, invariante, de constante Lipschitz dos en la norma uniforme. La sustitución de los nodos del perfil por las medias $Q$ cuesta $O_A(m\sqrt{l/n})$ por la primera norma de las sumas de equilibrio.

Se suaviza el test de los nodos con gaussianas independientes de desviación $n^{-2b}$. El costo es $\le C m n^{-2b}$ y las derivadas parciales quedan acotadas por $C_e n^{2be}$ por las normas integrales de las derivadas de la gaussiana, con a lo sumo tres coordenadas implicadas por derivada. Resulta $D_G\le C_A n^{9b}$, y al aplicar (SuavesPotencia) se paga $O_A(n^{9b-\gamma}+n^{10b+\delta-1})$. Esto da la segunda cota de (PerfilPotencia) con exponente $a_0=b/4$.

Para la varianza aplicamos el resultado a la evaluación del cuadrado en uno, truncada a $n^{a_0/2}$. El costo en norma de test es $O(n^{a_0/2})$ y el error al retirar el truncamiento es $O(n^{-a_0/2})$ por los cuartos momentos uniformes. Para el módulo en pendiente, el acoplamiento ordenado da diferencia de las sumas centradas normalizadas en primera norma $\le2\sqrt n |r-s|$, y su diferencia en segunda norma queda acotada por $C(\sqrt n|r-s|)^{1/3}$ por interpolación con la cuarta. Tomando $n=\lceil|r-s|^{-1}\rceil$ a distancia pequeña se obtiene (PerfilPotencia) con $a=\min(a_0/2,1/6,\kappa)$.

### 3. Predicción y series de covarianzas

Escribimos $T_i=\eta_i-r$. Para $A>1$ y $R$ entero, sea $U$ la lista de las sumas centradas divididas por $\sqrt R$ en todos los intervalos enteros incluidos en uno de los dos tramos $[-AR,-R]$ y $[R,AR]$. Para algún $\epsilon_1>0$,
$$
  \sup_{F(0)=0,\ {\rm Lip}_\infty(F)\le1}
         |\mathbb E_{\mu_r} T_0 F(U)|\le C_A R^{-1/2-\epsilon_1}.
 \tag{SitioPotencia}
$$
Usamos [predicción](manuscrito_equilibrio.md#capitulo-24) con (Exterior) que ya se sigue de [MezclaLibre](manuscrito_forma.md#capitulo-89) con un sitio. En (Trasladar) de esa nota tomamos $m=\lfloor R^{1-a/4}\rfloor$. El error por la traslación del test es
$$
          O_A(R^{-1/2}\sqrt{m\log R/R}+R^{-4})
$$
por la misma truncación exterior, usando (BernsteinLibre) en los bloques de borde y los momentos de las normas uniformes. Para el término del promedio truncamos $Y((0,m])/\sqrt R$ y $F(U)$ en módulo a $R^{a/8}$ por proyección. La norma del test producto en el perfil está acotada por $C R^{a/4}$ y los restos de truncación decrecen más rápido que toda potencia por los momentos de todos los órdenes. En el browniano los factores sin truncar tienen producto de media cero por independencia de los incrementos. Por (PerfilPotencia) el término del promedio cuesta
$$
             O_A\big((\sqrt R/m)R^{-3a/4}\big)
                      =O_A(R^{-1/2-a/2}).
$$
Se puede tomar $\epsilon_1=a/16$. Esto incluye (T) para cada número fijo de intervalos y frecuencias acotadas. Para (TB) a intervalos macroscópicos fijos separados basta sumar (SitioPotencia) con $R$ una fracción fija de la longitud de referencia y trasladar el sitio.

Por [predicción §3](manuscrito_equilibrio.md#capitulo-24) cada cola lateral de la serie bilateral de $\operatorname{Cov}(\eta_0,\eta_j)$ desde radio $R$ cuesta $O(R^{-\epsilon_1})$, por suma sobre anillos diádicos enteros y control del último intervalo parcial. Las de $\operatorname{Cov}(f_0,\eta_j)$ cuestan $O(R^{-a})$ por la primera línea de (PerfilPotencia), la identidad de $M_n$ y la simetría de [browniano §1](manuscrito_equilibrio.md#capitulo-19). En efecto (FlujoVarios) en [contactos §2 del tomo III](manuscrito_forma.md#capitulo-90) con $\phi=h_0-h_n$, $a=0$, da $M_n=\operatorname{Cov}(f_0,S_n)+\mathbb E f_0^2/2$. La simetría se comprueba en [varianza §3](manuscrito_equilibrio.md#capitulo-1) por estacionariedad y anulación de las covarianzas a infinito, aquí por (MezclaLibre) y truncación con los momentos de un sitio. Se conservan las sumas $\chi$ y $v'\chi$ respectivamente. Estas cotas son para las colas con signo. En particular, para dos bloques adyacentes de tamaño $m$, el módulo de la covarianza dividido por $m$ es $O(m^{-a})$ por la diferencia de varianzas normalizadas en tamaños $2m,m$.

<a id="capitulo-108"></a>

## 108 · La curvatura y el coeficiente cúbico son localmente Hölder

[Nota original](tasas/curvatura.md) · [Índice](#índice-de-la-demostración)

Tomamos $r$ en un compacto de $I_*$ con las ampliaciones necesarias. Usamos (CU), como en el tomo I, o su demostración separada del tomo III. Por [PerfilPotencia](#capitulo-107) sea $0<a\le1/6$ un exponente común de las tasas de invariancia y de continuidad de $\chi$. Existe $a_1>0$ tal que
$$
 \begin{aligned}
       |v''(r)-v''(s)|+|\chi(r)-\chi(s)| &\le C|r-s|^{a_1},\\
       |g''(c)-g''(d)| &\le C|c-d|^{a_1}
 \end{aligned}
 \tag{CurvaturaPotencia}
$$
para $c,d$ correspondientes al mismo compacto de pendientes. En particular el coeficiente $\chi^2 v''/24$ y las dos constantes $\sigma,\tau$ del paisaje son localmente Hölder, como funciones de pendiente o de dirección.

En [curvatura §§1–2](manuscrito_equilibrio.md#capitulo-22) tomamos $\rho=r$ y ahora $L=\lceil n^{a/64}\rceil$. Usamos exactamente el premio afín centrado desde un origen en $[-nL,nL]$ a altura normalizada por $\sqrt n$ y tiempo $n^{3/2}$, con piso $-L$. La aproximación por la entrada browniana de varianza $\chi(r)$ con deriva $-z$, $|z|\le1$, da la función $f_{r,n}$ de aquella nota. Se tiene con $c=v'(r)$
$$
 \begin{aligned}
 q_{r,n}(z)&=n[v(r+z/\sqrt n)-v(r)-cz/\sqrt n],\\
 \|f_{r,n}-q_{r,n}\|_\infty&\le C n^{-a/3},\qquad
                 \|f_{r,n}'''\|_\infty\le C n^{5a/128}.
 \end{aligned}
 \tag{EntradaPotencia}
$$
Para la primera estimación repasamos los costos. El corrimiento de la fila por redondeo cuesta $1/n$. El recorte de orígenes y el piso cuestan $C_pL^{-p}$ a cada orden fijo por (Media) y las cotas de aquella prueba, que usan los precios $r\pm5/\sqrt n$ y las colas de las sumas espaciales. Para cambiar la entrada de pendiente $r+z/\sqrt n$ a gaussiana en radio $L$ se aplica (PerfilPotencia) con radio uno y tamaño $nL$, después de restar el valor del máximo recortado con sólo la deriva y truncar la diferencia en módulo a $L^2$. Se paga $C L^2(nL)^{-a}$ más $C_pL^{-p}$ para retirar el truncamiento. Pasar a $\chi(r)$ con el mismo browniano cuesta $C\sqrt L\,n^{-a/2}$ por (PerfilPotencia) y la cota inferior de $\chi$. Son suficientes para la potencia escrita. El cambio de media de los incrementos gaussianos en la malla de [curvatura §2](manuscrito_equilibrio.md#capitulo-22) usa varianza $2L/\chi(r)$ para la variable lineal de la densidad. Bajo el cambio de ley el máximo recortado tiene segunda norma $O(L)$ y el tercer polinomio de Hermite sin normalizar cuesta $O(L^{3/2})$ en segunda norma. Esto da la cota de la tercera derivada.

Para $h>0$ pequeño tomamos $n=\lfloor h^{-1/(1/2+a/12)}\rfloor$. Si $h/2\le s'\le h$, entonces $z=s'\sqrt n\asymp n^{-a/12}$. Al formar la diferencia segunda centrada en cero de paso $z$ en (EntradaPotencia),
$$
 \left|\frac{v(r+s')+v(r-s')-2v(r)}{(s')^2}-f_{r,n}''(0)\right|
      \le C(n^{-a/3}z^{-2}+n^{5a/128}z)
      \le C n^{-17a/384}.
$$
Se usa una misma función $f_{r,n}$ para todos esos pasos. En particular las diferencias segundas a pasos $h,h/2$ distan a lo sumo $C h^\zeta$ con $\zeta=(17a/384)/(1/2+a/12)$. Por suma diádica se aproximan a $v''$ con ese mismo error, usando [curvatura §3](manuscrito_equilibrio.md#capitulo-22) para la identificación. La variación en pendiente de la diferencia de paso $h$ es $\le2\Gamma |r-s|/h$, por la cota superior $\Gamma$ de (CU). Poner $h=|r-s|^{1/(1+\zeta)}$ da el exponente $a_1=\min(a,\zeta/(1+\zeta))$. La segunda línea se deduce de $g''(v'(r))=-1/v''(r)$ y de la cota Lipschitz de la inversa de $v'$. Para las constantes del paisaje se usa que las funciones positivas involucradas están acotadas y separadas de cero en el compacto.

Esto mejora el resto de Taylor de la forma a $O(|h|^{2+a_1})$. Una tasa para el error de presión requiere además cuantificar el paso al promedio de [E, §10](../../notas/E/OSBD_limite_singular.md).

<a id="capitulo-109"></a>

## 109 · Una losa con entrada gaussiana y observaciones en una ventana creciente

[Nota original](tasas/losa.md) · [Índice](#índice-de-la-demostración)

Se trabaja bajo (CU) en un compacto interior de pendientes $r$, con ampliaciones fijas, o con la aplicación del tomo III. Usamos [PerfilPotencia](#capitulo-107), [CurvaturaPotencia](#capitulo-108) y las escalas de [coeficiente](manuscrito_equilibrio.md#capitulo-23). Para $0<b<1$, escribimos
$$
 \begin{aligned}
 t&=b^{-3},\quad c=v'(r),\quad m=\lfloor ct\rfloor,\quad
 \Delta=b^2,\quad x_i=i\Delta,\quad N=\lceil1/\Delta\rceil,\\
 K_{ik}&=b\big[H_{0,t}(i,m+k)+r(m+k-i)-t v(r)\big],\\
 (Kf)_k&=\max_i(f_i+K_{ik}),\qquad X_k(f)=(Kf)_k-f_k .
 \end{aligned}
$$
La semilla $H$ se toma con valor $-\infty$ sin acceso. La entrada es independiente de los relojes de la losa y se ancla en cero. Se usan
$$
 Z_i=\sqrt{\chi(r)}\,\mathcal B(x_i),\qquad
             E_i^s=b(h_i^s-h_0^s+s i),
$$
con $\mathcal B$ browniano bilateral estándar y $h^s$ la altura ordinaria del equilibrio en la recta a pendiente $s$. Para $f=E^r$ los incrementos de $Kf$ tienen exactamente la ley de los de $f$.

### 1. Colas para cualquier deriva acotada en pendiente

Sea $f$ cualquiera de $Z,E^s$ más una función determinista de $x_i$ con constante Lipschitz acotada por $C_0$, para $s$ en la ampliación. Si $J$ es un intervalo de $N$ sitios y $k_0\in J$, entonces
$$
 \begin{split}
 \mathbb P\{\sup_{k\in J} ((Kf)_k-f_{k_0})>y\}
       +\mathbb P\{|X_{k_0}(f)|>y\}
          \le C e^{-d y\min(\sqrt y,b^{-1})},\qquad y\ge1 .
 \end{split}
 \tag{ColaLosa}
$$
Para $y\le b^{-2}$, al mismo costo todos los ganadores a $k_0$ permanecen en
$$
             \Delta |i(u)-cu-k_0|\le C\sqrt y,\qquad 0\le u\le t .
 \tag{TuboLosa}
$$
El mismo enunciado vale para $f=0$. Todas las constantes admiten uniformidad para parámetros en compactos.

**Prueba.** Consideramos $y$ grande y $b$ suficientemente pequeño, y sea $A=\epsilon\min(\sqrt y,b^{-1})$, con $\epsilon>0$ pequeño fijo. Podemos exigir $A$ mayor que cualquier constante prefijada, ajustando ambos umbrales. Para un camino de la losa escribimos $D=\Delta\operatorname{osc}(i(u)-cu)$ y $V=b[H_\pi+r(i(t)-i(0))-t v(r)]$ con $H_\pi$ el número de cobros. (Multiescala) de [premio superior](manuscrito_forma.md#capitulo-87), para la unidad de altura $1/(Ab)$, da salvo costo $\le C e^{-d Ay}$, en todos los caminos que llegan a $m+J$,
$$
                          V+k_* A D\le y/8 .
 \tag{TechoLosa}
$$
En efecto, bajo (CU) la escala de tiempo de esa unidad es comparable a $(Ab)^{-3}$ y cabe en $t$. La cantidad $\Delta^{-1}$ es comparable a $R_t$, así que basta una cantidad acotada de celdas finales. El umbral en (Multiescala) es $\le C A^3+u$ para $A V+k_* A^2 D$. Se toma $u=Ay/16$ y $\epsilon$ suficientemente pequeño.

Por otro lado el máximo afín hacia $m+k_0$ satisface
$$
                      \max_i K_{i k_0}\ge -y/8
$$
salvo el mismo tipo de costo. En efecto dividimos en $l=\lfloor A^3\rfloor$ losas de duración $t/l\ge1$. El déficit positivo se domina en unidades originales por la suma de $l$ copias independientes del déficit afín a esa duración, eligiendo hacia atrás desde el ganador. Por [Bernstein §1](manuscrito_forma.md#capitulo-88) y $B_{t/l}\le C/(Ab)$, en las unidades actuales el costo es $\le2^l e^{-d_0 A y}$ por Chernoff. Se reduce $\epsilon$ también para absorber $l\log2$ en el exponente.

Por (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23) o por la cota del máximo browniano con deriva negativa, para todo $\xi>0$ fijo pequeño y $A$ suficientemente grande podemos exigir
$$
            |f_i-f_{k_0}|\le y/8+\xi A|x_i-x_{k_0}|
                     \qquad(i\in\mathbb Z)
$$
salvo costo $\le C_\xi e^{-d_\xi Ay}$. Para $E^s$ se toma penalización $\xi Ab/2$ y umbral $y/(8b)$ en unidades originales. La deriva se absorbe al tomar $\xi A\ge2C_0$. Para $Z$ se aplican las martingalas exponenciales en cada semieje y signo con la misma holgura.

Un camino a $m+J$ verifica $|x_{i(0)}-x_{k_0}|\le D+3$. Por ello su valor respecto de $f_{k_0}$ es $\le y/4+3\xi A-(k_*-\xi)AD$. Un óptimo afín hacia $m+k_0$ tiene $D\le y/(4k_* A)$ y por tanto cuesta en entrada a lo sumo $y/8+\xi y/(4k_*)+3\xi A$. Elegir $\xi<k_*/4$ muestra que $X_{k_0}\ge-y/2$ para $y$ grande. Se obtiene también $D\le C y/A$ para los ganadores verdaderos, lo que prueba ambas afirmaciones. Para $f=0$ basta el mismo argumento suprimiendo la deriva y el ruido de entrada.

Para completar §1 en $b_0\le b<1$ con $b_0>0$ fijo, $t,m,N$ están acotados. Por (Ventanas) con penalización uno o la cota browniana, se tiene simultáneamente $|f_i-f_{k_0}|\le y/4+C|i-k_0|$ salvo costo $C e^{-d y}$. Los caminos hacia $m+J$ tienen $|i(0)-k_0|\le C+H_\pi$, y la probabilidad de que alguno cobre $l$ o más marcas es $\le N(2t)^l/l!$ por conteo hacia atrás de sus últimas $l$ marcas. Esto controla el exceso. Para el piso basta la vertical en $m+k_0$. La tasa pedida es a lo sumo $y/b_0$ y para (TuboLosa) $y\le b_0^{-2}$ permite aumentar la constante del costo.

En particular, para cada $p$ fijo y $b$ suficientemente chico según $p$, las exponenciales de parámetro $p$ de $|X_{k_0}|$ y de $\sup_{k\in J}((Kf)_k-f_{k_0})$ tienen medias uniformemente acotadas. En una ventana $|i|\le C_1 L N$, $L\ge1$, tanto $\sup|f_i|$ como $\sup (Kf)_i$ tienen momentos exponenciales positivos de cada parámetro fijo acotados por $C_p e^{C_p L}$, si $f_0=0$. Para la entrada se integran las colas maximales de (Ventanas) con el factor $b$ o las gaussianas. Para la salida se unen $O(1+L)$ ventanas de $N$ sitios y se aplica Cauchy–Schwarz con la cota de entrada en cada ancla.

### 2. Estacionariedad aproximada en una ventana

Fijamos $L=\lfloor\epsilon_0\log(1/b)\rfloor$ con $\epsilon_0>0$ constante. Para cualquier $\epsilon_0$ fijo se cumple $L\to\infty$ y, para $C_1$ fijo y entradas como en §1, se pueden restringir todas las trayectorias hacia los sitios $m+k$ con $|k|\le C_1 L N$ a sus respectivos tubos de radio $L N$ y recortar $X_k$ entre $\pm L$ con probabilidad de modificación $\le C_p b^p$ para cada $p>0$. La restricción sin acceso se recorta al piso. En efecto, para $y=L$ en (ColaLosa) y (TuboLosa), $C\sqrt L\le L$ eventualmente y $e^{-d L^{3/2}}$ absorbe incluso la unión sobre $O(L b^{-2})$ sitios.

Para un perfil $f$ sea $\bar f=f-f_0$. Considérese una función $\phi$ de los valores anclados para $|k|\le C_1 L N$, con cotas para cierto $C_2$ fijo
$$
 \begin{aligned}
         |\phi(g)|&\le C_2 e^{C_2\|g\|_\infty},\\
       |\phi(g)-\phi(g')|&\le C_2\min(1,\|g-g'\|_\infty)
           \big(e^{C_2\|g\|_\infty}+e^{C_2\|g'\|_\infty}\big).
 \end{aligned}
$$
Con $\epsilon_0$ suficientemente pequeño según $C_1,C_2$ y el compacto, existe $\gamma>0$ tal que
$$
    |\mathbb E\phi(\overline{K Z})-\mathbb E\phi(Z)|\le C b^\gamma .
 \tag{EstPotencia}
$$
Aquí (ColaLosa) se puede aplicar también para estimar la parte negativa del valor del perfil de salida en un sitio fijo. Para evitar pagar por el número de sitios en una norma uniforme verificamos la cota
$$
 \mathbb E\exp\left(p\max_{|k|\le C_1 L N}|X_k(Z)|\right)
                                         \le C_p e^{p L}.
$$
En efecto sobre el nivel $L$ se integra la cola de §1 unida sobre todos los sitios, con costo menor que toda potencia de $b$. Sirve igualmente para $E^s$ y los perfiles con deriva. Con §1 esto acota los segundos momentos de los tests arriba por $C e^{C L}$ con $C$ independiente de $\epsilon_0$ para $b$ suficientemente chico.

**Acoplar las entradas.** En la ventana ampliada a radio $(C_1+2)LN$, con $s=r+O(b)$, se pueden acoplar $Z$ y $E^s$ de modo que
$$
       \mathbb E\min(1,\|E^s-Z\|_\infty)\le C b^\omega
 \tag{EntradaVecina}
$$
con $\omega>0$ independiente de $\epsilon_0$. Para verlo sea $n=\lceil(C_1+2)LN\rceil$. Por (PerfilPotencia) en radio uno y dualidad de Kantoróvich para la métrica $\min(1,\|\cdot\|_\infty)$, se acoplan los perfiles a escala $n$ con error medio en esa métrica $\le C n^{-a}$. En efecto las funciones 1-Lipschitz para esta métrica, anuladas en el perfil cero, tienen módulo a lo sumo uno y son 1-Lipschitz para la norma usual. Se puede aplicar la dualidad sólo a los valores en la malla finita. Se multiplica por $b\sqrt n=O(\sqrt L)$ y se vuelve a la malla $x_i$ por escalamiento browniano. Cambiar el coeficiente de varianza de $\chi(s)$ a $\chi(r)$ con el mismo browniano cuesta $O(\sqrt L\, b^a)$ por (PerfilPotencia). Sirve por ejemplo $\omega=a/2$. Se extiende el acoplamiento fuera de la ventana por desintegración y se usan los mismos relojes independientes.

Con $s=r$, en el éxito simultáneo de localización los dos vectores de salida en la ventana original distan a lo sumo lo que distan las entradas en la ampliada, por contracción. Después del anclaje se pierde un factor dos. El fallo de la localización cuesta menos que toda potencia en la métrica truncada. Se usa (EntradaVecina) para ambos extremos de la losa y Cauchy–Schwarz con la cota anterior de segundos momentos. La diferencia de cada par de esperanzas es $\le C e^{C L} b^{\omega/2}$ a $b$ chico. La igualdad exacta en la entrada de equilibrio y la elección de $\epsilon_0$ dan (EstPotencia). Para una lista finita de constantes $C_1,C_2$ se toma una única elección.

### 3. La media con una deriva constante

Con $|u|\le U$ fijo, ponemos $\chi=\chi(r)$. Uniformemente,
$$
  \mathbb E X_0(Z+\chi u x)
          =\tfrac12\chi^2 v''(r)u^2+O(b^{\gamma_1})
                        \qquad(\gamma_1>0).
 \tag{MediaPotencia}
$$
En efecto para $s=r-\chi u b$, la entrada $E^s+\chi u x$ corresponde al equilibrio de pendiente $s$ centrado con $r$. La media exacta de su corriente en la losa es
$$
   b\{t[v(s)-v(r)]+(r-s)m\}
               =\tfrac12\chi^2 v''(r)u^2+O(b^{a_1}+b^2)
$$
por (CurvaturaPotencia). En el acoplamiento anterior se suma la misma deriva en las dos entradas y se compara $X_0$ usando localización, (EntradaVecina) y las segundas normas de §1. Para la diferencia $D$ de las corrientes basta $|D|\le\min(1,|D|)(1+|D|)$ y Cauchy–Schwarz. Esto da (MediaPotencia), también con una elección fija de $\epsilon_0$ arbitrariamente pequeña.

<a id="capitulo-110"></a>

## 110 · Balance de tres fronteras con una observación central

[Nota original](tasas/balance.md) · [Índice](#índice-de-la-demostración)

Usamos [la losa](#capitulo-109) y la idea de [E, §10](../../notas/E/OSBD_limite_singular.md), en la versión de [coeficiente §3](manuscrito_equilibrio.md#capitulo-23) y de [interfaces §§2–3](manuscrito_paisaje.md#capitulo-27). Haremos la comparación a tiempo $t=b^{-3}$ para parámetros reales con error de potencia. La observación del perfil en el centro será necesaria al componer losas.

### 1. Una identidad aproximada

Con las unidades $x_i=b^2 i$, $N=\lceil b^{-2}\rceil$ y $L=\lfloor\epsilon_0\log(1/b)\rfloor$ de [losa](#capitulo-109), fijemos $|p|,|q|\le U$ y
$$
       Z^{p,q}_i=Z_i+\chi x_i
                    (p\mathbf1_{i<0}+q\mathbf1_{i\ge0}),
         \qquad
       F_b(p,q)=\mathbb E e^{(p-q) X_0(Z^{p,q})}.
$$
Estas esperanzas están acotadas y separadas de cero uniformemente por (ColaLosa) y Jensen. Sea $\phi$ un test del perfil anclado en $|i|\le L N$ que satisface las dos cotas de [losa §2](#capitulo-109) con constante fija $C_2$. Para $\epsilon_0$ suficientemente pequeño y algún $\eta>0$ se cumple
$$
 \begin{split}
 \big| F_b(0,p) F_b(q,0)\,
  \mathbb E\big[e^{(p-q)X_0(Z^{p,q})}
                \phi(\overline{K Z^{p,q}})\big]
           -\mathbb E\phi(Z^{p,q})\big|\le C b^\eta .
 \end{split}
 \tag{Centro}
$$
En particular con $\phi=1$ se obtiene el ciclo de tres factores.

**Prueba.** Sea $M=8L N$ y
$$
 T(g)=\exp\big\{p(g_0-g_{-M})+q(g_M-g_0)
                   -\chi x_M(p^2+q^2)/2\big\}.
$$
Por (EstPotencia) aplicada al producto con $T$ a radio $8 L N$,
$$
   \mathbb E[T(KZ)\phi(\overline{KZ})]
       =\mathbb E[T(Z)\phi(Z)]+O(b^\eta)
       =\mathbb E\phi(Z^{p,q})+O(b^\eta).
$$
La constante en las dos cotas para el producto se elige en función de $U,C_2$ antes de elegir $\epsilon_0$, pues el término normalizador en el exponente es no positivo. La segunda igualdad es inclinación de incrementos gaussianos independientes. En el lado izquierdo, al poner $X_i=X_i(Z)$, usamos
$$
           T(KZ)=T(Z)e^{-pX_{-M}+(p-q)X_0+qX_M}.
$$
Bajo la ley inclinada por $T(Z)$, los incrementos de la entrada tienen deriva $\chi p$ en $[-x_M,0]$, $\chi q$ en $[0,x_M]$ y cero fuera, con las mismas varianzas y los mismos relojes independientes.

Se cambian las tres corrientes y las de todos los sitios del test por las restringidas a sus tubos de radio $L N$, recortadas a $\pm L$ como en [losa §2](#capitulo-109). En la observación central se forma el perfil con la entrada y las nuevas corrientes antes de anclarlo. El costo es $O_h(b^h)$ para cada $h>0$, por (ColaLosa), (TuboLosa) y Cauchy–Schwarz. En efecto la unión de fallos en esa ley cuesta menos que toda potencia, y tanto el integrando sin la densidad inicial como la versión restringida tienen segunda norma a lo sumo $C e^{C L}$ en esa misma ley. Para la versión restringida esto se sigue de la truncación y de la cota de la entrada.

Ahora se factoriza exactamente. Las tres familias usan relojes en tubos disjuntos e incrementos de entrada en intervalos disjuntos. Las corrientes no requieren el nivel absoluto del perfil, y la central junto al test usa sólo incrementos en $[-2 L N,2 L N]$ en sitios. Por traslación las entradas de los extremos alrededor de sus anclas tienen localmente las derivas de $Z^{0,p}$ y $Z^{q,0}$, y en el centro se usa $Z^{p,q}$. Se extienden las tres entradas con esas derivas a todo el eje y se vuelve a las versiones sin restringir en cada factor, con el mismo tipo de error. Esto da (Centro).

### 2. Coeficiente por la media sobre la diagonal

Sea $J_b(u)=\log F_b(u,0)$. El ciclo con $q=0$ y el ciclo general, por las cotas de los factores, dan
$$
          \log F_b(p,q)=J_b(p)-J_b(q)+O(b^\eta)
 \tag{CicloPotencia}
$$
uniformemente en $|p|,|q|\le U$. Para demostrar
$$
        \log F_b(p,q)=\frac{\chi^2 v''(r)}6(p^3-q^3)+O(b^{\eta'})
                               \qquad(\eta'>0),
 \tag{SaltoPotencia}
$$
evitamos diferenciar un resto de función. Por Taylor de la exponencial y (ColaLosa), para $|p-q|\le1$,
$$
      \log F_b(p,q)=(p-q)\mathbb E X_0(Z^{p,q})+O((p-q)^2).
$$
Usando el mismo browniano y los mismos relojes, la diferencia en media absoluta de las corrientes en $Z^{p,q}$ y $Z^{q,q}$ es a lo sumo $C|p-q|$. En efecto basta comparar los valores en los dos orígenes óptimos. Los módulos de sus posiciones $x_i$ tienen primeras normas acotadas. Hasta nivel $C/b$ se sigue de (TuboLosa) y después basta Cauchy–Schwarz con el fallo en $y=b^{-2}$ y la segunda norma $O(b^{-1})$ en esas unidades del cono de orígenes, por el número de avances dominado por la cola de Poisson. Por (MediaPotencia),
$$
  J_b(p)-J_b(q)
      =(p-q)\chi^2 v''(r) q^2/2+
           O(b^\eta+|p-q|^2+|p-q|b^{\gamma_1}).
$$
Subdividimos el intervalo orientado de $q$ a $p$ en $\lceil b^{-\eta/2}\rceil$ partes iguales y sumamos. La suma de Riemann cuesta $O_U(b^{\eta/2})$ y los demás errores $O_U(b^{\eta/2}+b^{\gamma_1})$. Aplicar de nuevo (CicloPotencia) concluye (SaltoPotencia). El cálculo usa sólo la regularidad de la forma y la ley del equilibrio, sin presuponer (CLP).

### 3. Una entrada con caída lineal a ambos lados

Ponemos
$$
         W_i=Z_i-\chi |x_i|/2,\qquad
                 \Lambda=\exp(\chi^2 v''(r)/24).
$$
Es la entrada de $p=1/2$, $q=-1/2$. Si $\phi$ cumple las condiciones de §1 y además $\mathbb E|\phi(W)|\le C_3$ uniformemente, entonces
$$
       \left|\mathbb E\left[e^{(KW)_0}
                  \phi(\overline{KW})\right]
                      -\Lambda\mathbb E\phi(W)\right|
                             \le C b^{\eta'} .
 \tag{VentanaPropia}
$$
En efecto, en (Centro) el inverso del producto de factores extremos es $F_b(1/2,-1/2)+O(b^\eta)$, por el caso constante. Ahora se usa (SaltoPotencia) y $W_0=0$. La restricción sobre $\mathbb E|\phi(W)|$ evita multiplicar el error del coeficiente por un factor que crece con la ventana. Un caso que utilizaremos es una diferencia positiva de máximos de $a_i e^{g_i}$, $0\le a_i\le1$, en que el primer máximo usa sólo $0\le i<N$. El primer máximo acota la parte positiva y su esperanza es uniforme en $W$ por el máximo browniano en un intervalo de longitud acotada.

<a id="capitulo-111"></a>

## 111 · Un funcional de máximos que se reproduce con error relativo pequeño

[Nota original](tasas/maximos.md) · [Índice](#índice-de-la-demostración)

Con las notaciones de [losa](#capitulo-109) y [balance](#capitulo-110), usaremos el browniano bilateral con caída lineal $W_i=Z_i-\chi |x_i|/2$ y $W'=KW$. Para un vector determinista $a=(a_i)_{i\in\mathbb Z}$ no negativo de soporte finito, sea
$$
              \mathcal D(a)=\mathbb E\max_i a_i e^{W_i}.
$$
Es el funcional de exponentes de un proceso de Brown–Resnick, véase [Kabluchko, Schlather y de Haan](https://arxiv.org/pdf/0806.2780). Demostramos directamente las propiedades necesarias. El resultado de esta nota es que para algún $\beta>0$, uniformemente en $a$ y en compactos interiores de pendientes,
$$
 \boxed{\quad
   \left|\mathbb E\max_i a_i e^{W'_i}-\Lambda\mathcal D(a)\right|
                   \le C b^\beta\mathcal D(a),\qquad
               \Lambda=\exp(\chi^2 v''(r)/24).
 \quad}
 \tag{MaximosPropios}
$$
El punto es la uniformidad aun cuando el soporte se haga arbitrariamente grande para $b$ fijo pequeño. Se usará (VentanaPropia), que en cambio se demostró en radio $O(\log(1/b))$ en las unidades $x_i$.

### 1. Traslación y dos bloques a distancia

Por inclinación gaussiana, para todo sitio $z$ y toda función medible no negativa $\Phi$ que satisfaga $\Phi(g+\ell)=e^\ell\Phi(g)$ al sumar una constante, se tiene para $V=W,W'$
$$
              \mathbb E\Phi((V_{i+z})_i)=\mathbb E\Phi(V).
 \tag{TrasladarMax}
$$
En efecto $\mathbb E e^{W_z}=1$ y bajo esa densidad $(W_{i+z}-W_z)_i$ tiene la ley de $W$. La covarianza de los incrementos es la misma, y el cambio de media del incremento es
$\chi(|x_{i+z}|-|x_i|-|x_z|)/2$, que deja media $-\chi |x_i|/2$. Para la salida se resta también $W_z$ y se trasladan los relojes. La matriz $K$ tiene ley invariante por traslación simultánea de ambos índices, independiente de la entrada incluso bajo el cambio de ley.

Sean $J_j=[jN,(j+1)N)\cap\mathbb Z$, $a_j^*=\max_{i\in J_j}a_i$ y $U_j(V)=\max_{i\in J_j}a_i e^{V_i}$. Para $V=W,W'$,
$$
 \mathbb E U_j(V)\le C a_j^*,\qquad
 \mathbb E\min(U_j(V),U_k(V))
       \le C e^{-d|j-k|}\sqrt{a_j^*a_k^*}.
 \tag{Solapamiento}
$$
Para la primera se usa (TrasladarMax) y luego la cota de un máximo browniano en longitud acotada o (ColaLosa). Para la segunda tomamos $z=jN,z'=kN$ y acotamos el mínimo por la media geométrica. Extraemos el factor
$$
         \mathbb E e^{(W_z+W_{z'})/2}
                   =e^{-\chi |x_{z'}-x_z|/8}.
$$
Bajo la inclinación normalizada por ese factor, la media del perfil es el promedio de las dos medias obtenidas inclinando en $z$ o en $z'$ por separado. Los incrementos mantienen la covarianza browniana con una deriva de constante Lipschitz $\le\chi/2$ en las coordenadas físicas reescaladas, incluso al cruzar los puntos de cambio. Por tanto los dos máximos de $V_i-W_z$ y $V_i-W_{z'}$ en sus bloques respectivos tienen momentos exponenciales de parámetro uno uniformemente acotados, también para la salida por (ColaLosa) aplicada tras trasladar y volver a anclar la entrada. Por Cauchy–Schwarz se obtiene la estimación, usando $N b^2\ge1$.

En particular existen $d_0,C>0$ tales que
$$
          d_0\sum_j a_j^* \le\mathcal D(a)\le C\sum_j a_j^* .
 \tag{BloquesMax}
$$
La cota superior es directa. En cada bloque $\mathbb E U_j(W)\ge a_j^*$ usando un sitio de coeficiente máximo. Seleccionamos una clase módulo $h$ cuya suma de coeficientes máximos sea al menos $1/h$ de la total. El máximo de ese grupo es al menos su suma menos la suma de todos los mínimos por pares, como se ve al conservar los pares con un máximo. Por (Solapamiento) y $2\sqrt{xy}\le x+y$, la pérdida en promedio es a lo sumo $C\sum_{l\ge1}e^{-dlh}$ veces la suma seleccionada. Fijar $h$ grande prueba el minorante.

### 2. Descomponer el máximo en récords locales

Usamos $L=\lfloor\epsilon_0\log(1/b)\rfloor$ como en (VentanaPropia), para una constante de test absoluta suficientemente grande. Escribimos
$$
         T_j(V)=\left(U_j(V)-\max_{j-L\le k<j} U_k(V)\right)^+ .
$$
El telescopio de máximos desde la izquierda da
$$
   0\le\sum_j T_j(V)-\max_i a_i e^{V_i}
              \le\sum_j\sum_{k<j-L}\min(U_j(V),U_k(V)).
$$
En efecto, si se usaran todos los bloques anteriores, la suma sería el máximo. La diferencia en el sumando $j$ es a lo sumo el mínimo de $U_j$ y el máximo omitido. Por (Solapamiento) la esperanza del error para cada una de las dos listas es $\le C e^{-d L}\sum_j a_j^*$.

Para cada $j$ se traslada el inicio de $J_j$ a cero por (TrasladarMax). Se divide por $A_j=\max_{j-L\le k\le j}a_k^*$, omitiendo si es cero. El funcional $T_j/A_j$ trasladado depende de los valores en $[-L N,N-1]$ y tiene la homogeneidad de (TrasladarMax). Sobre perfiles anclados satisface las dos cotas de test de [losa §2](#capitulo-109) con constante absoluta, independientemente de los coeficientes y del número de sitios. Basta aplicar $|e^x-e^y|\le|x-y|(e^x+e^y)$ a cada sitio y tomar el máximo. Su media en $W$ está uniformemente acotada por el primer bloque. Para la salida el valor antes de anclar es precisamente $e^{(KW)_0}$ veces el test anclado. Por (VentanaPropia),
$$
              |\mathbb E T_j(W')-\Lambda\mathbb E T_j(W)|
                                 \le C A_j b^{\eta'} .
$$
Sumando y usando $\sum_j A_j\le (L+1)\sum_j a_j^*$ se obtiene error total a lo sumo
$$
              C\big(e^{-d L}+(1+L)b^{\eta'}\big)\sum_j a_j^* .
$$
Es una potencia de $b$ por $\epsilon_0>0$ fijo. (BloquesMax) permite expresarlo como error relativo y prueba (MaximosPropios).

<a id="capitulo-112"></a>

## 112 · Resto de potencia para las dos presiones

[Nota original](tasas/presion.md) · [Índice](#índice-de-la-demostración)

Con las definiciones de [coeficiente §1](manuscrito_equilibrio.md#capitulo-23), en cada compacto interior de pendientes y para $c=v'(r)$, se cumple con algún $\epsilon>0$
$$
 \boxed{\quad
 \left|\frac{\Delta_b(r)}{b^3}-\frac{\chi(r)^2 v''(r)}{24}\right|
 +\left|\frac{L_c(b)-b g(c)}{b^3}-\frac{\chi(r)^2 v''(r)}{24}\right|
                  \le C b^\epsilon .
 \quad}
 \tag{PresionPotencia}
$$
Se usa (CU) o su verificación separada del tomo III. La vía de [E, §10](../../notas/E/OSBD_limite_singular.md) ya dio los dos límites sin tasa en el tomo I. Vamos a iterar la versión con una observación central del balance de aquella prueba, sin usar las leyes límite de la semilla ni los límites de presiones centradas.

### 1. Iteración de las losas

Usamos [losa](#capitulo-109) y el funcional $\mathcal D$ de [máximos](#capitulo-111). Para una matriz de una losa y un vector determinista no negativo de soporte finito ponemos
$$
               (P_K a)_i=\max_k e^{K_{ik}}a_k .
$$
También el nuevo vector tiene soporte finito casi seguramente por el cono de orígenes de cada sitio pedido. En falta de acceso $e^{K_{ik}}=0$. Por composición de máximos,
$$
       \mathbb E_K\mathcal D(P_K a)
              =\mathbb E\max_k a_k e^{(KW)_k}.
$$
Así (MaximosPropios) da
$$
      (\Lambda-C b^\beta)\mathcal D(a)
      \le \mathbb E_K\mathcal D(P_K a)
      \le(\Lambda+C b^\beta)\mathcal D(a),\qquad
           \Lambda=e^{\chi(r)^2 v''(r)/24}.
$$
Partimos del dato $a_i=\mathbf1_{i=0}$ y usamos $l$ losas independientes hacia atrás, obteniendo $a^{(l)}$. En cada una los índices físicos de salida están trasladados en $m=\lfloor c t\rfloor$ respecto del sistema de partida, con $t=b^{-3}$. En la composición se trasladan los índices de cada corte en el múltiplo correspondiente de $m$. Las matrices son independientes de la misma ley por traslación. Condicionando en las losas ya usadas y aplicando las dos desigualdades, para $b$ chico
$$
          (\Lambda-C b^\beta)^l
             \le\mathbb E\mathcal D(a^{(l)})
             \le(\Lambda+C b^\beta)^l ,
 \tag{IterarMax}
$$
pues $\mathcal D(a)=1$. El vector final está dado por
$$
             a_i^{(l)}
       =\exp\{b[H_{0,lt}(i,lm)+r(lm-i)-lt v(r)]\}.
$$
La identidad es en ley con la losa de duración total, por composición con todos los sitios intermedios y aditividad del centrado.

### 2. Pasar a la tasa exponencial

Como $\mathbb E e^{W_i}=1$, para todo vector no negativo finitamente soportado,
$$
               \max_i a_i\le\mathcal D(a)\le\sum_i a_i .
$$
El logaritmo de $\mathbb E\max_i a_i^{(l)}$ dividido por $l$ converge, a $b$ fijo, a $t\Delta_b(r)$ por la definición de la presión afín. La suma de las medias tiene la misma tasa. En efecto los orígenes de avance entre cero y $Dlt$ dan una cota de $(1+Dlt)$ veces la media del máximo. Para avance $u>Dlt$ un camino debe cobrar al menos $u$ marcas, y la esperanza de la suma lejana es a lo sumo
$$
              \sum_{u>Dlt}\sum_{h\ge u} e^{b(1+|r|)h}
                                \frac{(2lt)^h}{h!}
$$
por enumeración inversa de las listas de cobros. Aumentando $D$ se hace menor que $C e^{-lt}$, lo que basta pues $\Delta_b\ge0$. Se deja $l\to\infty$ a cada $b$ fijo. (IterarMax) da
$$
         \left|t\Delta_b(r)-\log\Lambda\right|\le C b^\beta
$$
uniformemente, lo cual prueba la primera mitad de (PresionPotencia).

### 3. El punto de la semilla y el desplazamiento de la pendiente

Sea $U$ fijo y $|z|\le U$. Por [CurvaturaPotencia](#capitulo-108) y la primera parte,
$$
 \frac{P(b,r+bz)-bv(r)-b^2 c z}{b^3}
      =\frac12 v''(r)z^2+\frac{\chi(r)^2v''(r)}{24}
                      +O_U(b^{\min(a_1,\beta)}).
 \tag{PromPotencia}
$$
La misma expansión vale al sustituir $P(b,r+bz)$ por $b\int_{-1/2}^{1/2}v(r+bz+\chi(r)b y)\,dy$ por Taylor. Por (Dual) de [coeficiente](manuscrito_equilibrio.md#capitulo-23), el ínfimo de la izquierda en $z\in\mathbb R$ es $(L_c(b)-b g(c))/b^3$. Se toma $U$ suficientemente grande en función del compacto para que la parte principal de ambos extremos supere a la del cero con margen uniforme. A $b$ pequeño la convexidad permite restringir el ínfimo a ese intervalo. El ínfimo de la expresión principal se alcanza en cero, lo que da la segunda mitad de (PresionPotencia) con $\epsilon=\min(a_1,\beta)$. Se deduce asimismo que para toda pendiente minimizante $\widehat r$ se tiene $|\widehat r-r|\le C b^{1+\epsilon/2}$, por la cota inferior cuadrática. Toda la prueba respeta el valor $-\infty$ de los premios inaccesibles.

<a id="capitulo-113"></a>

## 113 · Momento puntual en volumen finito y cola derecha

[Nota original](tasas/finito.md) · [Índice](#índice-de-la-demostración)

Mantenemos las convenciones de [semilla](manuscrito_equilibrio.md#capitulo-25), con premio $H=-\infty$ sin acceso. Tomamos $c=n/T$ en un compacto de $(0,1)$, $r=-g'(c)$, con $n$ entero. Escribimos
$$
          A(r)=\chi(r)^2v''(r)/24=\sigma(r)^3/12 .
$$
Para $b$ chico y $X=T b^3\ge1$, con $\epsilon>0$ como en [PresionPotencia](#capitulo-112) en una ampliación compacta fija, reduciéndolo si hace falta de modo que no exceda el exponente de [CurvaturaPotencia](#capitulo-108),
$$
 \boxed{\quad
 \left|\log\mathbb E\exp\{b[H(T,n)-Tg(c)]\}-X A(r)\right|
                      \le C\big(\log^2(2+X)+X b^\epsilon\big).
 \quad}
 \tag{PuntualPotencia}
$$
El argumento usará sucesivamente bloques con buen momento en aproximadamente la mitad de la duración restante. Se conserva la contribución exponencial de la otra mitad al corregir la dirección.

### 1. Una buena pareja de bloques

Para una duración $t$, $Y=t b^3$ grande, $N=\lceil b^{-2}\rceil$, $n_t=\lfloor ct\rfloor$, $I_j=[jN,(j+1)N)\cap\mathbb Z$, ponemos
$$
        Z_j^*=\max_{i\in I_j,\ x\in I_0}
           \exp\{b[H_{0,t}(i,n_t+x)+r(n_t+x-i)-tv(r)]\}.
$$
Por (Blo) de [coeficiente §4](manuscrito_equilibrio.md#capitulo-23) la suma de las esperanzas es al menos $e^{t\Delta_b(r)}$. Afirmamos que hay algún $j$ determinista con
$$
     |j|\le C\sqrt{Y E_Y},\qquad
     \log\mathbb E Z_j^*\ge Y A(r)-C E_Y,\qquad
          E_Y=\log(2+Y)+Y b^\epsilon.
 \tag{BloqueCercano}
$$
Para $0<\lambda\le1$ ponemos $r'=r-\lambda b\,{\rm sgn}(j)$ en cada una de las dos semirrectas de índices no nulos. Como en [semilla §2](manuscrito_equilibrio.md#capitulo-25), el regreso a $r$ cuesta en el exponente a lo sumo $-\lambda |j|+C\lambda+C\lambda^2Y$ por la cota cuadrática superior de $v$. Para el máximo de la entrada afín a $r'$ sobre el intervalo de salidas se prolonga desde su ganador con una losa independiente de longitud $s=b^{-3}$ hacia $n_t+\lfloor cs\rfloor$. A la pendiente $r'$ la pérdida en el exponente es a lo sumo $C$ con probabilidad condicional $\ge 1/2$ por (Puente), ya que el desplazamiento dista a lo sumo $C N$ del característico de $r'$ y $s^{2/3}=b^{-2}$. Por la supermultiplicatividad a pendiente $r'$,
$$
       \log \mathbb E Z_j^*
             \le -\lambda |j|+C+C\lambda^2 Y+(t+s)\Delta_b(r')
             \le Y A(r)-\lambda|j|+C(E_Y+\lambda^2Y).
$$
Usamos (PresionPotencia) y el módulo de $A$ sobre desplazamientos $\le b$. Todos los precios quedan en una ampliación compacta.

Elegimos $\lambda=\sqrt{E_Y/Y}\le1$ para $Y$ grande y $b$ pequeño. Sumando las dos colas geométricas desde $|j|>C_0\sqrt{Y E_Y}$ se paga el factor $C/\lambda$, de logaritmo $O(E_Y)$. Tomando $C_0$ grande se obtiene a lo sumo $e^{t\Delta_b(r)}/2$ por la cota inferior de esa presión. Entre los $O(1+Y)$ índices restantes alguno satisface (BloqueCercano).

### 2. Corregir el desplazamiento con otra mitad

Sea $F(T,n)=\log\mathbb E\exp\{b[H(T,n)-Tg(n/T)]\}$ con $b$ común a todas las escalas. El mayorante en (PuntualPotencia) se sigue de la entrada afín a pendiente $r$, su cota exponencial y (PresionPotencia).

Para el minorante, si $X$ supera un umbral fijo grande, tomamos $s=b^{-3}$, $T'=T/2$, $t=T/2-s$, de modo que $Y=X/2-1$. En la losa de duración $t$ elegimos la pareja de (BloqueCercano) trasladando horizontalmente los dos bloques en $\lfloor cs\rfloor-jN$. Fijamos en sus relojes la pareja de puntas ganadoras si hay acceso. El origen trasladado está a distancia $\le N+1$ de $cs$, por lo que se le llega desde cero en la primera losa de duración $s$ con pérdida en el exponente acotada por $C$ con probabilidad condicional $\ge1/2$. Para la última losa, de duración $T'$, queda un desplazamiento $n'$ que satisface
$$
       |n'-cT'|\le C(1+|j|)N,\qquad
       |c'-c|\le C b\sqrt{E_X/X},\qquad c'=n'/T'.
$$
Aquí $E_X=\log(2+X)+X b^\epsilon$. La discrepancia en el centrado con este nuevo precio tangente cuesta
$$
                 bT'[v(r)-r c'-g(c')]\le C E_X
$$
por (CU). Además $X|A(-g'(c'))-A(r)|\le C X b^\epsilon$. La losa final tiene relojes independientes de los de la elección y su ley sólo depende del desplazamiento. Para
$$
        D(T,n)=X A(-g'(n/T))-F(T,n)
$$
la concatenación da en consecuencia
$$
 D(T,n)\le C E_X+
   \sup_{\substack{n'\in\mathbb Z\\ |n'/T'-c|\le C b\sqrt{E_X/X}}}
                               D(T',n').
 \tag{Mitad}
$$
En efecto las dos partes de buena tasa suman $Y+X/2=X-1$ en las unidades elegidas, y la unidad que falta y los factores de probabilidad se absorben en $C E_X$. Cuando no hay acceso entre bloques se usa su peso cero. No se toma ningún promedio con respecto a la ley ordinaria de la punta seleccionada.

Iteramos hasta entrar bajo el umbral de $X$, que fijamos mayor que cuatro, o durante $\lceil\epsilon\log_2(1/b)\rceil$ pasos como máximo. Cada cambio de dirección cuesta a lo sumo $C b$ y la suma es $O(b\log(1/b))$, de modo que basta fijar de antemano una ampliación compacta y trabajar con sus constantes a $b$ suficientemente chico. El tamaño restante $X_*$ satisface $1\le X_*\le C+X b^\epsilon$. El costo terminal es $D\le C(1+X_*)$ por (Puente) en la dirección exacta, pues su pérdida en el exponente es $O(X_*^{1/3})$. Finalmente la suma de $E_{2^{-j}X}$ hasta la parada es $O(\log^2(2+X)+X b^\epsilon)$. Esto prueba el minorante de (PuntualPotencia) incluso para secuencias en que $X$ crece arbitrariamente rápido o despacio.

### 3. Desviaciones moderadas con error

Para $x$ grande y $d=\sqrt x/T^{1/3}$ suficientemente pequeño,
$$
 \left|x^{-3/2}\log\mathbb P
    \{H(T,n)-Tg(c)\ge \sigma(r)xT^{1/3}\}+\frac43\right|
      \le C\left(\frac{\log(2+x)}{x^{3/4}}+d^{\epsilon/2}\right).
 \tag{ColaDerechaPotencia}
$$
Aquí la dirección se sigue tomando exacta. En efecto para $Z=(H-Tg(c))/(\sigma x T^{1/3})$, $s=x^{3/2}$ y $1\le u\le3$, (PuntualPotencia) a $b=u d/\sigma$ da
$$
     \left|s^{-1}\log\mathbb E e^{us Z}-u^3/12\right|
          \le C e,\qquad e=s^{-1}\log^2(2+s)+d^\epsilon .
$$
Markov a $u=2$ da un error superior $Ce$. Para el minorante se usa $u=2+4\xi$, $\xi=C_1\sqrt e$ con $C_1$ grande fijo y $e$ pequeño. Bajo la inclinación normalizada por $e^{usZ}$ se tiene
$$
         \mathbb P_u\{|Z-u^2/4|>\xi\}
                      \le 2\exp\{s(2Ce-d_1\xi^2)\}\le 1/2
$$
por Chernoff con parámetros $u\pm c_1\xi$ en $[1,3]$. Se elige $c_1>0$ pequeño por la cota de la derivada segunda del polinomio y después $C_1$ grande, usando $s e\ge\log^2(2+s)$. La inclinación asigna masa cero a la falta de acceso. En la ventana restante $Z\ge1$ y $Z\le u^2/4+\xi$. Al volver a la ley original el exponente dividido por $s$ es al menos $u^3/12-Ce-u(u^2/4+\xi)-s^{-1}\log 2\ge-4/3-C'\sqrt e$. Queda probada (ColaDerechaPotencia).

Con una pendiente inicial $r$ y $c=v'(r)$, si $n$ satisface
$$
              z=\frac{n-cT}{\tau(r)\sqrt x\,T^{2/3}},
                         \qquad |z|\le A ,
$$
la misma cota con $C_A$ y umbrales de $x,d$ que pueden depender de $A$ vale al reemplazar el centrado $Tg(c)$ por $Tv(r)-rn$ y la constante $4/3$ por $4(1+z^2)^{3/2}/3$. En efecto $c_*=n/T=c+\tau z d$ y, con $r_*'=-g'(c_*)$,
$$
 \frac{Tv(r)-rn-Tg(c_*)+\sigma(r)xT^{1/3}}{\sigma(r_*')T^{1/3}}
             = x\big(1+z^2+O_A(d^{a_1})\big)
$$
por (CurvaturaPotencia) y $\tau^2=2\sigma v''$. Se aplica la cota de dirección exacta con ese parámetro. El fallo de acceso no contribuye en ninguno de los dos casos, tampoco si se cambia $H$ por $H^+$.
