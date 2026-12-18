# Segunda lectura independiente de las presiones y el cierre de celdas

14 de diciembre de 2026, America/Santiago. Revisión matemática por el agente referee_presion_celdas. Sin consultar dictámenes de terceros. Acepté como lemas los enunciados de 01–32 indicados abajo. No asumí el paisaje, el valor de la presión, la identidad browniana ni la expansión de [E].

**Conclusión.** [N095](../alternativas/presion.md) pasa sin (CU). [N096](../alternativas/semilla_a_presion.md) y [N097](../alternativas/intermedias.md) pasan como implicaciones de (CU) y (GUE-puntual) en el sentido móvil de N096, líneas 5–11. Hay una precisión de alcance en N097, línea 30, al comparar la constante con [V323](../../objetivo_2/semilla.md). El resultado probado bajo esas premisas es (FinP) con coeficiente $\sigma^3/12$. La igualdad con $\chi^2 v''/24$ emplea además la normalización mencionada en las líneas 36–40. Ninguno de los dos argumentos prueba la ley puntual empleada como hipótesis.

En todo lo que sigue se usan los relojes ordinarios, los cortes temporales deterministas y la independencia entre losas. $H=-\infty$ en falta de acceso y los pesos exponenciales de semilla valen allí cero. $H^+$ sólo reemplaza el premio para momentos ordinarios y convergencia en ley. El precio tiene signo positivo en $H+r(j-i)$, $c=v'(r)$ y $G(c)=v(r)-rc$. Uniformidad local significa que el control vale a lo largo de todas las sucesiones deterministas en un compacto interior, admitiendo una ampliación compacta. Las comparaciones de trayectorias que se hacen en un mismo ambiente se especifican por separado.

## 1. N095, dualidad, orden y extremos

**Líneas 7–34.** N017, líneas 5–31, da $m\le V$ para cada origen accesible al destino fijado y $W_t(z)\le(1+|z|)V$. La cota factorial, incluido el sumando de índice cero, da $\mathbb E\exp(aV)\le\exp(2e^a t)$. La continuación hacia atrás aplica a un óptimo medible de la losa superior dado que hay un número finito de orígenes viables. La losa anterior, condicionando en la superior y trasladando al origen escogido, aporta una copia de $W$ con su precio de desplazamiento. Esto da $A_z(t+s)\ge A_z(t)A_z(s)$. La opción vertical da $A_z\ge1$ y la división en partes iguales prueba el supremo sobre tiempos reales. Para $F$ se concatena por la fila prescrita, conservando el cero en los fallos. En cada recta $t=k/x$, $x>0$, basta la superaditividad de $\log F$ en $k$. La masa de Poisson de índice $k$ da un piso finito para la tasa.

Para $m/t\to x>0$ los dos complementos tienen, a $\epsilon$ fijo, duración $\epsilon t+O_x(1)$, avance positivo y velocidad en $[x/2,2x]$ eventualmente. Si el complemento dura $a$ y avanza $b$, $-\log\mathbb P(\mathrm{Pois}(a)=b)\le a+b\log(b/a)$ por $b!\le b^b$. El costo es $O_x(\epsilon t+1)$ con constante independiente de $\epsilon$. Al prolongar *desde* $(t,m)$ se obtiene el mayorante y al completar *hasta* $(t,m)$ el minorante. Así se justifican velocidades móviles, incluidas las supercríticas a parámetro fijo. La concatenación con redondeo da concavidad en $x$ y la vertical aporta $L_0=e^\lambda-1$.

**Líneas 38–58.** A $\lambda>0$ se tiene para cada $m>0$, sin ningún error de aproximación,
$$
       F(t,m)\le \exp(t L_{m/t}(\lambda)).
$$
Se tomó el índice $k=m$ en el supremo de la recta de velocidad $m/t$. La desigualdad $P\ge L_x+\lambda zx$ resulta por un solo origen. Para la otra, la cola de la suma de esperanzas sobre $m>Dt$ cuesta a lo sumo $C\exp[(2e^{1+\lambda(1+|z|)}-D)t]$ y el supremo propuesto domina $L_0\ge0$. Una recta de soporte en un punto interior de la función cóncava finita da un precio finito para el mínimo. El soporte vale también contra la vertical por concavidad en el segmento cerrado por cero. Jensen y N017, líneas 29–39 y 74–83, dan $P\ge\lambda v$ y $\Delta_\lambda(z)\le C\lambda^2(1+|z|)^2$ en el rango declarado. N030, líneas 198–204, asegura la correspondencia de compactos entre $c$ y $r$. El encaje de las dos diferencias y las derivadas derechas en cero se siguen, con el valor $L_c(0)=0$ para $0<c<1$.

**Pruebas en los extremos.** Para $\lambda=0$ y $x>1$, la cola de Poisson en la recta exacta da $L_x(0)=-(x\log x-x+1)$ por Stirling y comparación con serie geométrica, mientras $P(0,z)=0$. Sería falso extender ahí la segunda dualidad. A $x=1$ en la recta exacta el acceso tiende a $1/2$ y ya no tiende a uno. A $c=0$, $\lambda>0$, el ínfimo sobre precios es $L_0$ pero no se alcanza. En efecto para cualquier $z$ finito, en duración uno la vertical puede mejorarse estrictamente con probabilidad positiva usando muchas marcas de $-1$ antes de la primera de cero. Para comprobar el ínfimo, sumemos pesos sobre todas las listas de $m$ saltos en las filas $1,\ldots,m$ a tiempos crecientes. Por inserción de N017, líneas 113–119, cada lista cobra $m$ por los saltos y en los intervalos de permanencia cobra un Poisson de duración total $t$ en el ambiente previo. Por tanto
$$
 F(t,m)\le e^{t(e^\lambda-1)} e^{\lambda m}t^m/m!,
 \qquad P(\lambda,z)\le e^\lambda-1+e^{\lambda(1+z)} .
$$
Esto también da continuidad de $L_x$ en $0$ por el mayorante $L_0+x(1+\lambda-\log x)$ y la cuerda desde cero. Ninguno de estos extremos ensancha el dominio de las afirmaciones de curvatura.

**Líneas 62–94.** En N078, líneas 57–63, la celda que contiene la posición transversal $-cT$ a fecha $T$ es determinista. Abarca todas las trayectorias que terminan en cero. Se descarta el término no negativo de oscilación. A $b=d_*/\lambda$ con $0<d_*<d_0$, integrar sobre $u\ge0$ cuesta a lo sumo $C d_*e^{-d_0m}/(d_0-d_*)$ además del uno, una vez extraído $e^{d_*C_0m}$. Queda $\Delta_\lambda\le d_* C_0/t_r(b)$, de orden $\lambda^2w_\lambda$ por N068, líneas 5–21 y 31–45. El supremo temporal extiende este mayorante de tasa a cada plazo. Para el piso, $T=\lceil ct_r(M/\lambda)\rceil/c$ sólo agrega $O_K(1)$ de tiempo, $B_T\ge M/\lambda$ y $B_T/T\to0$ uniformemente. N092, líneas 3–15 y 51–55, da probabilidad $\ge e^{-C_1}$ de ganar $B_T$ en el desplazamiento exacto, con $C_1$ independiente de $M$. La tasa centrada puntual domina $(M-C_1)/T$. Se elige $M$ después de la constante. Para localizar el mínimo se comparan en ambos bordes $r\pm A\lambda$ las pérdidas $\ge d A\lambda^2w_{A\lambda}$ con el techo en $r$. Basta monotonía de $w$ y luego convexidad del objetivo para excluir el exterior.

**Reducción del piso.** Incluso se puede omitir N092. De N090, líneas 3–8, a precio $z$ en el compacto ampliado y plazo $T=t_z(M/\lambda)$, el máximo libre domina en ley una opción prescrita que gana $\zeta M/\lambda$ con probabilidad $\ge p$. De aquí
$$
 \Delta_\lambda(z)\ge (\zeta M+\log p)/t_z(M/\lambda)
                 \ge d\lambda^2 w_\lambda(z)
$$
para $M$ fijo grande. En el mínimo dual centrado se suman $\Delta_\lambda(z)$ y $\lambda[v(z)-v(r)-c(z-r)]$. Si $|z-r|\le\lambda$, N068, línea 21, compara las dos masas $w_\lambda$. Si $|z-r|\ge\lambda$, la segunda cantidad sola da el piso por convexidad y N068, líneas 13–19, evaluadas en $r\pm\lambda$. Así se obtiene el piso puntual sin corregir un desplazamiento ni usar el techo. Para el coeficiente de N096 tampoco hace falta este piso.

## 2. N096, ley móvil y coeficiente de presión

**Fuente y normalización, líneas 19–27.** Contrasté [Dumaz y Virág, arXiv:1102.4818v1, pp. 1–3, (1) y teorema 1 (6)](https://arxiv.org/pdf/1102.4818v1#page=3), versión del 23 de febrero de 2011. Su escala es $n^{1/6}(\lambda_{\max}-2\sqrt n)$ y la densidad a $\beta=2$ contiene $e^{-\sum\lambda_i^2/2}$. En esa escala el teorema da
$$
 \log\mathbb P(\xi>u)=-4u^{3/2}/3-(3/2)\log u+O(\sqrt{\log u}).
$$
Coincide con [Tracy y Widom, arXiv:solv-int/9901004v2, pp. 2–3 y 7, (4), (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7), versión del 25 de noviembre de 2000. En esta segunda fuente las coordenadas de autovalor son las de Dumaz y Virág divididas por $\sqrt 2$, así que $\sqrt{2n}+s/(\sqrt2\,n^{1/6})$ da el mismo parámetro $s$. La expresión integral (24) para $F_2$ implica continuidad y $F_2(0)>0$. En particular no hay diferencia entre las colas estricta y débil. Estas referencias se cotejaron en los PDF publicados según sus versiones de arXiv.

El máximo de $au-4u^{3/2}/3$ en $u\ge0$ ocurre en $a^2/4$ y vale $a^3/12$. A ese nivel se obtiene el piso de $\log M(a)$. Para el techo se integra $a e^{au}\mathbb P(\xi>u)$ en el semieje positivo y se añade uno. Hasta $4a^2$ basta un factor polinómico ante la exponencial del máximo, y después $au\le u^{3/2}/2$. Así el error en $\log M(a)$ es $O(\log a)$ para $a$ grande. Sólo la cola derecha interviene.

**Líneas 29–43.** Sea $Y=\exp(\lambda[H-tG(c)])$, con $Y=0$ sin acceso. En la dirección exacta y a $r$ propio,
$$
 \mathbb E Y^2\le e^{-2\lambda tv(r)}A_r(t;2\lambda)
       \le \exp[t\Delta_{2\lambda}(r)]\le\exp(C\lambda^3t).
$$
La primera desigualdad usa el traslado a destino común. La última aplica sólo el techo de N095 bajo (CU). Si $\lambda^3t\to s<\infty$, esto garantiza integrabilidad uniforme. Sustituir el premio por $H^+$ afecta la convergencia en ley en un suceso de probabilidad $o(1)$. A $r\to r_0$ se obtiene $\mathbb E Y\to M(\sigma(r_0)s^{1/3})$, incluso en $s=0$. El redondeo $T=\lceil cs/\lambda^3\rceil/c$ da $\lambda^3T=s+O_K(\lambda^3)$. El supremo sobre la recta exacta da el piso con divisor $s>0$.

**Líneas 45–65.** Es preciso trasladar la expresión de $W_{mT}$ a destino $mk$. Su versión a ese destino es $\max_i\{H(i,mk)+r(mk-i)\}$ y tiene la misma ley. Los sumandos de precio telescopan para todo camino compatible. Al tomar máximos independientes de la compatibilidad espacial en cada bloque sólo se eleva la suma de precios ya incluidos. Para índices $a_0,\ldots,a_m=0$, el salto $d_j=a_j-a_{j-1}$ desplaza las dos celdas por $k+d_j l$, de modo que la esperanza del peso relajado es $\prod_j p_\lambda(d_j)$. El índice inicial está libre y cada lista de $m$ saltos determina exactamente una lista de índices. Tonelli da la potencia de la suma sin factor por el origen. Se puede tomar $m\to\infty$ a $s,\lambda$ fijos una vez establecida su finitud.

**Líneas 67–82.** Para el punto $i$ de la celda inicial y el punto $k+dl+q$ de la final, $0\le i,q<l$, los avances de las dos prolongaciones son $k_0+i$ y $k_0-q$. Ambos son positivos uniformemente a $\lambda$ pequeño y están a lo sumo a $l$ de $ct_0$. Por (CU), $R_{t_0}\asymp l$ y $B_{t_0}\asymp1/\lambda$. N076, líneas 3–11 y 51–60, permite elegir un costo $C_0/\lambda$ en cada extremo con probabilidad conjunta al menos $1/2$, incluyendo acceso, independiente del bloque y uniforme en $s,d$. Se traslada cada losa por separado. Al concatenar se llega al desplazamiento entero $m_d=k+2k_0+dl$. Si $m_d<0$, necesariamente $k+dl+q<i$ y $p_\lambda(d)=0$. Sin exigir un evento común para todos los $d$, la expectativa ampliada domina $\tfrac12 e^{-2C_0}p_\lambda(d)$.

La comparación al precio $z=r+\lambda\operatorname{sgn}d$ agrega al logaritmo el término
$$
  -\lambda^2|d|l+\lambda t[v(z)-v(r)-c(z-r)]+t\Delta_\lambda(z).
$$
El primer término es $\le-|d|/2$ y los dos restantes suman $O(s+2)$. Esta comparación toma el precio vecino incluso si el desplazamiento está fuera del cono típico. No exige una ley puntual en esa dirección lejana.

**Líneas 84–100.** Para cada $d$ fijo, $c_d-c=dl/t=O_{d,s}(\lambda)$ y $r_d\to r_0$. Se usa la ley puntual en la dirección propia $c_d$, dentro de la ampliación. Como $(v')^{-1}=-G'$ tiene incrementos al menos $1/\Gamma$ por unidad de avance, para ambos signos vale
$$
 \lambda t[G(c_d)+rc_d-v(r)]\le-\lambda d^2 l^2/(2\Gamma t)
 \longrightarrow -d^2/(2\Gamma(s+2))
$$
donde la flecha se refiere al lado derecho de la desigualdad. La serie geométrica anterior justifica pasar el límite superior dentro de la suma a $s$ fijo. La serie gaussiana cuesta $O_\Gamma(\sqrt{s+2})$. Después de los límites en bloques y en $\lambda$, el techo y el piso envuelven el coeficiente $\sigma(r_0)^3/12$ con error $O(\log(s+2)/s)$ al crecer $s$. Este error es en los límites de comparación, sin tasa de convergencia afirmada en $\lambda$. El argumento se aplica a toda subsucesión con precio convergente, lo que da el resultado local uniforme. Por el mismo encaje todo minimizador de N095 está incluso a $o(\lambda)$ de $r$ bajo estas hipótesis. En efecto está a $O(\lambda)$ y la diferencia de las dos presiones centradas evaluadas en los respectivos precios es $o(\lambda^3)$ por continuidad de $\sigma$. La pérdida determinista es al menos $\lambda\kappa(z-r)^2/2$.

**Reducción de insumos.** Para el paso de celdas basta elegir en el bloque una pareja maximizadora con desempate medible y después condicionar en el bloque. Las dos prolongaciones independientes quedan entonces prescritas. A $c_*=(k_0+i)/t_0$ o $(k_0-q)/t_0$, (CU) da
$$
 0\le t_0[v(r)-rc_*-G(c_*)]\le C l^2/t_0=O(1/\lambda).
$$
La propia (GUE-puntual) móvil con acceso garantiza que en cada prolongación la pérdida a centro exacto es a lo sumo $C/\lambda$ con probabilidad al menos $3/4$, uniforme incluso en la pareja fijada por el bloque. Las dos probabilidades se multiplican y $(3/4)^2>1/2$. Esto reemplaza el uso directo del máximo simultáneo de (Puentes). Se conserva su posible uso anterior al deducir N078. También se puede omitir la gaussiana en la suma. Basta la tangencia con signo no positivo para cada $d$ fijo hasta $|d|\le C'(s+2)$ y usar más allá la serie geométrica, eligiendo $C'$ grande. El costo de suma pasa a $O(s+2)$ ante $M$ para $s$ grande y el error logarítmico sigue sirviendo.

## 3. Desviaciones, transición y centro transversal

**N096, líneas 102–125.** La cota de Chernoff aplica al premio crudo por el supremo puntual para cada tiempo. Con $\lambda=2\sqrt u/(\sigma t^{1/3})$ el término lineal es $-2u^{3/2}$ y el cúbico es $(2/3+o(1))u^{3/2}$. Para el piso, $h=\lfloor(u/A)^{3/2}\rfloor\to\infty$ y $h/t\to0$ a $A$ fijo. Como $n\ge c_{\min}t$, se tienen avances positivos y $t_i=(t/h)(1+O_K(h/t))$ uniformemente. El exceso exigido en las unidades de cada losa es $u(t_i/t)^{2/3}\to A$. La probabilidad uniforme de éxito domina $\mathbb P(\xi>A+1)/2$ por el abierto de Portmanteau y el acceso. Si esta uniformidad fallara se elegiría una losa mala por parámetro, contradiciendo la hipótesis secuencial. La independencia se usa en losas de extremos prescritos. El cociente $h/u^{3/2}\to A^{-3/2}$ y luego la cola de Dumaz y Virág dan el piso $-4/3$. La extensión a $O(t^{2/3})$ desplaza el nivel en $O(1)$ unidades de la escala de fluctuación, con cociente de escalas tendiente a uno. Dado $G\ge1$, sustituir $H$ por $H^+$ en estos eventos de superación no introduce éxitos falsos.

**N097, líneas 3–22.** En niveles acotados hay que separar la cola GUE tanto de cero como de uno. Para $0\le u\le D$ basta $\mathbb P(\xi>D)>0$ y $F_2(0)>0$ con continuidad. Alternativamente, N076 y el argumento de N092, líneas 66–70, dan integrabilidad uniforme de la variable escalada y $\mathbb E\xi\le0$. Con la cola superior positiva esto obliga a masa estrictamente negativa. El argumento de media sólo usa la opción vertical en fallo y $\mathbb EW_t(r)\le tv(r)$. A $u\to\infty$ se dividen los dos equivalentes logarítmicos. La extracción de subsucesiones cubre las familias no convergentes.

Para las transformadas con $\lambda^3t\to s\in[0,\infty)$ se toman logaritmos del límite positivo y se usa continuidad de $M$ en el semieje positivo por dominación en compactos. Si $\lambda^3t\to\infty$, en $h=\lfloor\lambda^3t/s\rfloor$ losas, $s>0$ fijo, se tiene $h/t\to0$ y
$$
 \sup_i|\lambda^3t_i-s|\le |\lambda^3t/h-s|+\lambda^3/c_{\min}\to0.
$$
El logaritmo de cada transformada converge uniformemente por selección de una losa mala. El error agregado $h\,o(1)$ es $o(\lambda^3t)$ para $s$ fijo. Se obtiene el piso anunciado y se envía $s\to\infty$. Para el techo basta el supremo de recta exacta y N096. La comparación con $\log M$ usa $O(\log a)=o(a^3)$ a $a=\sigma\lambda t^{1/3}\to\infty$.

**N097, líneas 24–45.** A $c'=n/t$ el valor centrado por la tangente es el centrado exacto menos $A=t[v(r)-rc'-G(c')]$. En el logaritmo de la transformada se resta $\lambda A$ y en el umbral de la probabilidad se suma $A$. Por (CU), $0\le A\le t(c'-c)^2/(2\kappa)$. Si $c'-c=o(\lambda)$ el costo en el cociente por $\lambda^3t$ es $o(1)$. Para todo $c'-c=o(1)$, $A=o(t)$ y $u'=o(t^{2/3})$ si $u=o(t^{2/3})$. Bajo la continuidad positiva adicional de $v''$, $G''(c)=-1/v''(r)$ y Taylor tiene resto uniforme por compacidad. Se interpreta el desarrollo en el caso $c'=c$ por la igualdad exacta $A=0$. Con la normalización adicional, $\tau^2=4\sigma^4/\chi^2=2\sigma v''(r)$, lo que da $u'/u\to1+z^2$ para la ventana declarada y el término negativo de la línea 43 para $|n-ct|=O(\lambda t)$.

**Precisión editorial en la línea 30.** V323, líneas 3–8 y 23–29, define $A_0=\chi^2v''/24$. Para evitar invocar esa identificación antes de la hipótesis de la línea 36, sugiero «se obtiene la fórmula (FinP) con $A_0$ sustituido por $\sigma^3/12$. Con la normalización adicional de abajo los coeficientes coinciden». Las líneas 56–77 de V323 se recuperan con esa misma hipótesis. Se cotejaron los enunciados de V323 sin usar su prueba.

## 4. Intentos de refutación y dependencia de las hipótesis

- La expresión «una marginal» exige una familia de leyes de un solo punto a dirección móvil. La convergencia por cada dirección fija no autoriza por sí sola los cambios de dirección. En una familia abstracta de variables normalizadas se puede sumar $\phi(t^{1/3}(c-c_0))$, con $\phi$ continua soportada en $(1/2,3/2)$ y $\phi(1)=1$. El cambio desaparece para todo $c$ fijo y sobrevive al redondear $c_0t+t^{2/3}$ a una fila. Tampoco basta la mera convergencia en ley para Laplace. Mezclar $\xi$ con una masa $e^{-aN/2}$ en $N$ conserva el límite débil y hace divergir la transformada en $a>0$. Son pruebas de la inferencia abstracta, sin atribuir estos ejemplos a OSBD. El techo cúbico previo en N096 impide la segunda patología.
- A $\lambda^3t\to0$ la precisión $o(1)$ de N097 es relevante. Si $\lambda=e^{-2t}$, la probabilidad de fallo es al menos $e^{-t}$ al faltar la primera marca de avance. El peso crudo centrado tiene media $\le1-e^{-t}+O(\lambda t)$, pues en acceso $e^{\lambda(H-tG)}\le1+\lambda V e^{\lambda V}$ y la cota factorial de N017, separando en $V\le Ct$ y su complemento, da $\mathbb E[V e^{\lambda V}]=O(t)$. En cambio $\log M(\sigma\lambda t^{1/3})=O(\lambda t^{1/3})$. No cabría sustituir el error pequeño absoluto por $o(\lambda t^{1/3})$ en todo ese régimen.
- Con el conjunto completo de lemas aceptados, la (GUE-puntual) móvil ya fuerza las comparaciones de (CU). En la recta exacta $T=k/c$, N092 a nivel $B_T$ da masa positiva uniforme por encima de ese nivel. El ajuste de la ley escalada obliga a $B_T\le C T^{1/3}$. Recíprocamente N076 y una cola GUE positiva impiden $B_T/T^{1/3}\to0$. Se extiende a todo $T$ grande intercalando los tiempos $\lfloor cT\rfloor/c$ y $\lceil cT\rceil/c$ por monotonía a precio fijo. En $T=t_r(1/h)$ resulta $w_h(r)\asymp h$ uniformemente. N068, líneas 13–19, da las dos desigualdades de (CU) a incrementos pequeños, y se suman sobre una partición para incrementos mayores en un intervalo compacto interior. Esta observación sigue siendo condicional a la marginal móvil. La ruta de N096 que ya supone (CU) prescinde de N090 y N092.
- La positividad y continuidad de $\sigma$ controlan los cambios de escala y la extracción de subsucesiones. No se deduce de estas cuentas la existencia de $v''$ en todo punto. Tampoco se identifican leyes conjuntas del campo a partir del coeficiente cúbico.

## Versiones cotejadas

Las líneas y símbolos anteriores se refieren a estas copias. Verifiqué los SHA-256 contra [VERSIONES.tsv](../VERSIONES.tsv). N095–N097 pertenecen a alternativas, los restantes N a prueba y V323 a avances/objetivo_2.

| Versión | Archivo | Fecha local de la copia | SHA-256 |
|---|---|---|---|
| V323 | semilla.md | 2026-12-13T19:12:58-03:00 | `82373f4958b204e0f15d09cb773513c10dcae8b42c63228bf225be4e1f5de465` |
| N017 | 01_modelo.md | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N030 | 06_velocidad.md | 2026-12-14T18:54:04-03:00 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| N068 | 22_escalas.md | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | 23_puentes.md | 2026-12-14T20:56:07-03:00 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N078 | 25_excesos.md | 2026-12-14T20:56:08-03:00 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N090 | 31_positivos.md | 2026-12-14T21:16:09-03:00 | `655732728d093296a093e396145badc4f9f2683f93999b1d576c6581c9a46f96` |
| N092 | 32_derecha.md | 2026-12-14T21:18:07-03:00 | `cebbca950e542dcb7bff46ada2d2c78e7fc7d38ab105af7a4bbcf4b228744bb9` |
| N095 | presion.md | 2026-12-14T21:23:16-03:00 | `2f1758f715ba1c62c9feb55df1720ab0d528435193b6804bc637253b1ca5e739` |
| N096 | semilla_a_presion.md | 2026-12-14T21:26:01-03:00 | `de8545fcbe365762fd54a12d41ca07910c76c85faf6e44120bc37b7051a86895` |
| N097 | intermedias.md | 2026-12-14T21:26:59-03:00 | `cb5ca72b17da4e9f8d9b6cd816c29e44f4de1f09fa96835ee4a543b31c1e08a5` |
