# 029 · Cola de la corriente mediante una prueba de exceso

14 de diciembre de 2026, versión 1. BD clásico lateral a tasa uno con entrada de equilibrio minimizante independiente de los relojes posteriores. Ley ordinaria, uniformidad en compactos interiores de pendientes. Se utilizan 022 v1 §§1–4, 023 v1 §§1 y 4, 024 v1 §§1–3 y 025 v2 §§1–3. Las constantes con subíndice $A$ pueden cambiar según la potencia de fallo exigida.

## 1. Coste localizado de la prueba

Sea $T\ge2$, $\ell=\log(2+T)$, $0\le t\le T$ y $Y_t=J_0(t)-jt$ como en 024. Para $h\ge0$ ponemos
$$
       \phi_h(x)=\operatorname{sgn}(x)(|x|-h)^+,\qquad
       \Phi_h(x)=\tfrac12((|x|-h)^+)^2.
$$
Para cada $A>0$, uniformemente en $h$, hay una constante $C_A$ tal que para casi todo $0<t<T$,
$$
 \left|\frac d{dt}\mathbb E\Phi_h(Y_t)\right|
       \le C_A\ell^3\,\mathbb P\{|Y_t|>h-C_A\ell\}
                              +C_A (2+T)^{-A}.
 \tag{164}
$$
El umbral negativo da probabilidad uno. La demostración refina la cuenta de (139) usando que $\phi_h$ se anula en $[-h,h]$, es 1-Lipschitz y $|\phi_h(x)|\le|x|$.

Tomamos en 024 §1 los mismos tres destinos, ahora con $H=(2+T)^{48(A+3)}$ y $D=\lceil8(T+H+2)\rceil$. Se promedia en $0<s\le H$ la lectura $R$ en $(D,t+s)$. El coste de sustituir la corriente media de referencia por $j$ en §2 de esa nota es a lo sumo
$$
     C H^{-1/12}\log^{1/6}(2+H)\,(1+T)\le C_A(2+T)^{-A}
$$
por (136), la interpolación de 024 y $\|\phi_h(Y_t)\|_3\le C(1+T)$. En el pasado se toma el horizonte $P=(2+D)^{300}$ de (130) para $p=2$. En la prueba de esa estimación, la parte en el buen evento es a lo sumo
$$
       C(1+D)^2 P^{-1/6}\log^4(2+P).
$$
La excepción tiene probabilidad $\le C P^{-30}$ y el coste crudo segunda norma $\le C(1+P)^2$. Así se paga $C_A(2+T)^{-A}$ en total, pues la cancelación exacta de las capas se aplica también a $\phi_h$. El coste de las aristas en $(0,t)$ es exponencial en $D$ salvo factores polinómicos como en 024. Es nulo en $(t,t+s)$ para $K_R$.

Para el intervalo $(-P,0)$ repetimos el cálculo de (125) con $B=\lceil C_A'\ell\rceil$ y $C_A'$ grande. Al acotar (128) por las áreas de (129), el integrando se anula si $|Y_t|\le h-Cm_i$, pues ambas curvas quedan entonces en $[-h,h]$ en la combinación de alturas. En el resto se usa directamente la constante Lipschitz uno. Los fallos de truncación de $m_i$ y del número de antecesoras a $B$ cuestan $C_A(2+T)^{-A}$ por las mismas colas exponenciales, tomando en 022 §4 una banda de radio $4(P+D+H+T+2)$ alrededor de los destinos. El volumen es polinómico en $2+T$ a $A$ fijo y fuera de la banda se paga la cola exponencial del acceso. En el ambiente de las marcas reales de 022 §4 se tiene $|Y_t-Y'_t|\le C B$, de modo que el indicador necesario está acotado por $\mathbf1_{\{|Y'_t|>h-C''B\}}$. Se cuenta ese mismo peso sobre todos los saltos de la comparación estricta. El coste truncado es entonces
$$
         C B^3\,\mathbb P\{|Y_t|>h-C''B\}.
$$
En los cruces de las lecturas en cero y $t$ se usa de nuevo que las dos pruebas se anulan si $|Y_t|\le h-2f_0$ con la actividad en ese cruce. Se paga a lo sumo $C B^2\mathbb P\{|Y_t|>h-2B\}+C_A(2+T)^{-A}$ por truncación. Esto cubre todos los términos de (138). Finalmente $\Phi_h$ es de clase $C^1$ con derivada $\phi_h$, por lo que la misma fórmula de variación que en 024 §3 prueba (164), incluida la continuidad absoluta de la media a $h$ fijo.


## 2. Iteración temporal y umbrales

Para todo $A>0$ hay una constante $C_A$ tal que
$$
   \sup_{0\le t\le T}\mathbb P\{|Y_t|>C_A\sqrt T\log^2(2+T)\}
                 \le C_A (2+T)^{-A}.
 \tag{165}
$$
Pongamos $m=\lceil (A+2)\ell\rceil$ y usemos (164) con exponente $A'=3A+10$. Llamemos $B=C_{A'}\ell$ al desplazamiento de nivel, $C_{A'}$ aumentado a uno si hace falta. Elegimos
$$
      d^2=1+32 C_{A'} T\ell^3/m,\qquad
      P_k(t)=\mathbb P\{|Y_t|>k(B+d)\}.
$$
Para $k\ge1$, en (164) tomamos $h=(k-1)(B+d)+B$ y usamos que $\Phi_h(Y_t)\ge d^2/2$ en el evento de $P_k(t)$. Integrando desde cero,
$$
      P_k(t)\le\frac{m}{16T}\int_0^t P_{k-1}(s)\,ds
                          +2 C_{A'}T(2+T)^{-A'} .
$$
Con $P_0\le1$ la iteración da
$$
     P_m(t)\le \frac{(m/16)^m}{m!}
                  +2C_{A'}T(2+T)^{-A'}e^{m/16}
                 \le C_A(2+T)^{-A}
$$
por $m!\ge(m/e)^m$. El umbral $m(B+d)$ es $O_A(\sqrt T\,\ell^2)$ y esto demuestra (165). El coste de las excepciones en (164) se escogió después del número de pasos, de modo que se puede absorber su amplificación.

Para cada $A>0$ y $U\ge2$ se deduce la siguiente versión, con el logaritmo del horizonte común pero la raíz de la duración real. En un conjunto determinista de cardinal a lo sumo $U^k$ de lecturas de corriente de duración $0\le t\le U$ en cualquier columna y con tiempos iniciales deterministas, salvo probabilidad $C_{A,k}(2+U)^{-A}$ todas satisfacen
$$
         |J(t)-jt|\le C_{A,k}\left(
                \sqrt{1+t}\,\ell_U^2+\ell_U^2\right),
                        \qquad \ell_U=\log(2+U).
 \tag{166}
$$
Para justificarlo se ejecutan (164) y la recurrencia anterior con $U$ como horizonte de las constantes, $A$ aumentado para pagar la unión, $m$ calculado con $\ell_U$ y $T$ en la fórmula de $d^2$ reemplazado por $1+t$. Se itera sólo hasta duración $t$. El factor de error se acota por el de horizonte $U$. No se deduce (166) por una unión de (165) con los tiempos pequeños como horizontes. Para un extremo fijo y todas las duraciones reales de $[0,U]$, se amplía la unión a enteros y se usa la monotonía de la corriente, pagando una unidad de flujo medio. El extremo fijo puede ser el inicial o el final.


## 3. Consecuencia para el perfil

Para $d$ en el rango de (140), $1\le n\le U$ y $n/d\le U^k$ con $k$ fijo, se obtiene
$$
    \mathbb P\big\{|S_n^r|>2n\Delta(d)/d+
                   C_{A,k}\sqrt{n/d}\,\ell_U^2\big\}
                   \le C_{A,k}(2+U)^{-A}.
 \tag{167}
$$
Para $d=d_r$ con $r\ne0$ en el mismo rango de tamaños se puede suprimir la penalización. En particular, en cada compacto interior de pendientes separado de cero el error espacial es $C_A\sqrt n\,\ell_U^2$ para todo $1\le n\le U$. Lo mismo vale en cualquier compacto interior si $c_*>0$.

Se repiten los dos signos de 025 §§2–3. En (144) se elige la misma dirección $s\ge d$ con $t=n/s$. Si $t\le C'_{A,k}\ell_U$ se usa directamente la cola exponencial de cada uno de los $n\le t$ gradientes, con truncación a $C''_{A,k}\ell_U$ y unión. El coste $C_{A,k}n\ell_U$ queda dentro de $C_{A,k}\sqrt{n/d}\,\ell_U^2$ en este rango. En otro caso la falta de acceso cuesta la potencia elegida por (10). La desviación del premio de semilla respecto de $tg(s)$ está acotada por $C_{A,k}\sqrt t\,\ell_U^2$ salvo esa misma potencia, por (74) con exponente $1/4$ y (84). El error de corriente se paga con (166), tomando como horizonte auxiliar $2U^{k+1}$, lo cual sólo cambia las constantes y permite fijar la potencia de fallo. El mismo razonamiento vale con $s\ge d_r$ una dirección de apoyo.

Para el signo negativo, cuando la ruta atraviesa cero se pagan el máximo de la corriente de (166) y el máximo de premios afines de (143). Para este último se usa directamente la cola individual de la prueba de (143) y una unión sobre $O(1+n/d)$ enteros con umbral $C_{A,k}\sqrt{n/d}\,\ell_U^2$. La duración $2n/d_r$ en el otro caso se cubre igual. Si el origen no es negativo se usa (145), con las dos corrientes de (166) y la misma estimación de signo positivo aplicada por reflexión en el equilibrio de pendiente cero. Las penalizaciones se suman o se absorben como en 025. Queda demostrado (167). Se admiten uniones de cardinal polinómico en sitios, tiempos y pendientes prefijados ajustando el exponente, sin cambiar las potencias de $\ell_U$.

