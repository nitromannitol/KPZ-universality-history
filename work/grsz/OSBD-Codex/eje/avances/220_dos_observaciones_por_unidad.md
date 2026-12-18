# El campo visto desde una unidad de discrepancia en el espacio o en el tiempo

**14 de diciembre de 2026.** Se elige una unidad de masa en un sitio o una unidad que acaba de cruzar una arista. Obtenemos un mismo campo de referencia para ambas observaciones, incluso en tiempos anteriores al muestreo. La separación reducida puede tender a cero con una potencia pequeña.

## 1. Enunciado y dos leyes de Palm

Usamos la familia estacionaria bilateral de [212]. Sean $\ell,n\to\infty$, $n\in\mathbb N$, $n\le\ell^\nu$ para $\nu\ge1$ fijo, $c=1/\ell$, $r=r(c)$, $v=v(r)$. Para un $A>0$ fijo tomamos
$$
     D=\sqrt{\ell n/2},\qquad H=\ell n,\qquad
     l=\frac{\delta n}{2D}\in[n^{-e},A],
               \qquad \rho=r+\delta/2,\qquad w=v+c\delta/2 .       \tag{1}
$$
El exponente $e$ es el de [212, (1)] para ese $\nu$, disminuido de ser necesario a un número menor que $1/100$. Los signos $+,-$ de los perfiles designan en ese orden las pendientes $r+\delta,r$. Tomamos $Z_i=h_i^- -h_i^+$, $\omega_i=Z_i-Z_{i-1}$, $d(u)=Z_0(u-)-Z_0(u)$ y $\Delta v=v(r+\delta)-v$. En un origen $(j,a)$ definimos el campo de dos componentes, con alturas continuas a derecha en tiempo,
$$
   Y^\pm_{j,a}(x,t)=
     \frac{h_{j+i}^\pm(a+Ht)-h_j^\pm(a)+\rho i-wHt}{D},
                        \qquad i=\lfloor nx\rfloor .
$$
Tomamos las siguientes dos leyes de $Y$.

* **Espacial por unidad.** Se usa $Y_{0,0}$ con densidad $\omega_0(0)/\delta$ respecto de la ley ordinaria.
* **Temporal por unidad.** Para todo funcional medible acotado $\psi$, se toma
$$
       \mathbb E^{\rm t}\psi(Y)
          =\frac{1}{H\Delta v}\mathbb E
             \sum_{0<u\le H:\,d(u)>0}d(u)\psi(Y_{0,u}).
                                                                    \tag{2}
$$
Por estacionariedad la longitud $H$ en la suma y su normalización se puede reemplazar por cualquier otra longitud positiva. En efecto la media del funcional marcado por unidad define para $\psi\ge0$ una medida invariante por traslaciones, localmente finita por la media de la corriente. Para $\psi=1$ la media del numerador es $H\Delta v$ y
$$
        \Delta v=c\delta(1+O_A(n^{-1/2})),\qquad
        H\Delta v=2lD(1+O_A(n^{-1/2})),                            \tag{3}
$$
por [218, (3)] con $\xi=-l$, usando la cota con el factor $|r_\xi-r|$. Estas dos leyes ponderan por el **número de unidades** y no sólo por la presencia de masa.

Usamos cuatro brownianos estándar independientes $B_\pm,W_\pm$ en $[0,\infty)$. Sean, para $s\ge0$,
$$
 \begin{split}
      C_\pm(s)&=B_\pm(s)-W_\pm(s)-ls,\qquad
      M_\pm(s)=\max_{0\le z\le s}(W_\pm(z)+lz),\\
      \mathcal P_l(s)&=(C_+(s),C_+(s)+2M_+(s)),\\
      \mathcal P_l(-s)&=(C_-(s)+2M_-(s),C_-(s)).
 \end{split}                                                       \tag{4}
$$
Se pueden acoplar las dos observaciones con una misma copia de (4). Para cada recuadro $|x|,|t|\le b$ fijo y ambas leyes,
$$
 \begin{split}
     E_b&=\sup_{|x|,|t|\le b}|Y(x,t)-\mathcal P_l(x-t)|,\\
     \Pr\{E_b>C_b n^{-e/3}\}&\le C_b n^{-3e},\qquad
     \|E_b\|_p\le C_{b,p}n^{-e/(3p)}\qquad (p\ge1).               \tag{5}
 \end{split}
$$
Las constantes pueden depender de $\nu,A$. El valor absoluto en una pareja es el máximo de los módulos. El acoplamiento se puede tomar independiente de $b,p$ en el sentido de usar una misma construcción para todos los recuadros fijos. También vale (5) con interpolación lineal en espacio, ajustando la constante. En particular para $l\to0$ en (1) la ley de referencia se puede cambiar a $\mathcal P_0$ con error adicional $6bl$ en el recuadro. Las dos mitades de esa ley son independientes. El salto de la corriente en el instante de muestreo queda incluido en la comparación temporal.

## 2. Referencia browniana vista desde un aumento

Con los parámetros $-l,0$ de [212] escribimos
$$
            P(s)=\big(G_{-l}(s)+ls,G_0(s)+ls\big)=(L(s),U(s)).
$$
Por la transformación de dos entradas de [BSS, definición D.1](https://arxiv.org/pdf/2203.13242#page=63) usada en [215, §4] se representa con dos brownianos bilaterales estándar independientes $B,W$ como
$$
  L(s)=B(s)-W(s)-ls,\qquad
  U(s)-L(s)=2(A_l(s)-A_l(0)),\qquad A_l(s)=\sup_{z\le s}(W(z)+lz).
$$
Aquí $B-W,B+W$ son precisamente las partes centradas de los dos datos independientes. Sea $\theta_sP=P(s+\cdot)-P(s)$. La ley definida por
$$
            \frac1{2l|I|}\mathbb E
                 \int_I \psi(\theta_sP)\,d(U-L)(s)                \tag{6}
$$
en cualquier intervalo acotado $I$ de longitud positiva es la de (4). Reproducimos y verificamos la identidad por su papel en el cambio de ley.

Sea $Q=A_l-W-l\,\mathrm{id}$. En cada tiempo fijo $s$, $Q(s)$ es exponencial de tasa $2l$ por [215, §4] e independiente de los incrementos futuros de $W$. Hacia adelante el proceso es la reflexión del browniano de deriva $-l$ partiendo de $q=Q(s)$, con aumento del regulador $(M_+-q)^+$. La distribución conjunta del punto final $y$ y del aumento $a$ en duración $h>0$ tiene, con $p_h$ la densidad centrada de varianza $h$, las partes siguientes para $y>0$,
$$
 \begin{array}{ll}
  e^{-l(y-q)-l^2h/2}\big(p_h(y-q)-p_h(y+q)\big)\,dy,
       &a=0,\\[2mm]
  e^{-l(y-a-q)-l^2h/2}\dfrac{2(q+y+a)}{h}p_h(q+y+a)\,dy\,da,
       &a>0 .
 \end{array}
$$
La primera se obtiene matando en cero por reflexión. Para la segunda se deriva la función de distribución del mínimo a punto final libre fijo y se sustituye ese punto por $y-a$. El factor exponencial en ambos casos es el cambio de deriva según el desplazamiento libre. No hay átomo al terminar en cero, pues un browniano con deriva no termina en su mínimo a tiempo positivo fijo. Multiplicadas por $2le^{-2lq}$ ambas expresiones son simétricas en $q,y$. Por la propiedad de Markov, multiplicando esos núcleos sobre particiones y usando continuidad se obtienen, condicionalmente en $Q(s)=q$ para casi todo $q$, dos copias independientes de la reflexión desde $q$ con sus reguladores. En la mitad pasada se lee el regulador como $A_l(s)-A_l(s-u)$ para $u\ge0$.

La medida $(2\epsilon)^{-1}\mathbf1_{\{Q(s)<\epsilon\}}\,ds$ tiene primitivas en $I$ convergentes a las de $dA_l$ en segunda norma del supremo. En efecto apliquemos Itô a $(\epsilon-Q)^2_+/(2\epsilon)$ con $dQ=-dW-l\,ds+dA_l$. La derivada en cero es $-1$, y la segunda derivada en el semieje es $\epsilon^{-1}\mathbf1_{\{Q<\epsilon\}}$ casi en todas partes. Se puede extender la parábola a la izquierda y suavizar, pues $Q$ no pasa tiempo de Lebesgue positivo en el nivel $\epsilon$ por estacionariedad. El término de borde es $O(\epsilon)$, la deriva regular y el máximo de la martingala tienen segunda norma $O_{I,l}(\Pr\{Q(0)<\epsilon\}^{1/2})$ por Cauchy–Schwarz y Doob.

En consecuencia para $\psi$ acotado continuo se puede integrar contra esta aproximación en (6), sustituyendo $d(U-L)$ por dos veces la medida anterior y tomando límite en esperanza por continuidad del integrando y acotación de las masas en segunda norma. Al condicionar en $Q(s)<\epsilon$ se usan las dos reflexiones desde $q<\epsilon$. Se las puede reemplazar por las de inicio cero con cambio $O(\epsilon)$ en norma uniforme de las posiciones y reguladores por sus fórmulas explícitas. Como
$$
              dL=dB+dQ-dA_l,\qquad dU=dB+dQ+dA_l,
$$
hacia atrás cambia el signo del incremento de $A_l$ y hacia adelante se suma el regulador en $U$. Los incrementos de $B$ son independientes de todo lo usado para la reflexión. Resulta la ley de (4) ya que $\Pr\{Q(s)<\epsilon\}/(2\epsilon)\to l$. Esto identifica (6) en el espacio de perfiles continuos por pruebas en compactos. El límite $\epsilon\downarrow0$ sólo se usa para una identidad a $l$ fijo positivo.

## 3. Cambio de medida por celdas

Acoplamos $Y_{0,0}$ en ley ordinaria con $P$ por [212] y [218]. En cualquier recuadro fijo ampliado, salvo probabilidad $O_b(n^{-9e})$,
$$
           \sup_{|x|,|t|\le b+3}
           |Y_{0,0}(x,t)-P(x-t)|\le C_b n^{-5e}.                 \tag{7}
$$
En efecto el centrado añadido vale $l(i/n-t)$ exactamente, y se absorbe el redondeo. El error antes de imponer el éxito tiene normas de todos los órdenes $O_{b,p}(1)$ por [218, (1)], [216, (2)] y la ley browniana. El mismo control vale para cada campo por separado. Tal acoplamiento se realiza primero para las entradas de tiempo cero y luego por leyes condicionales para toda la evolución. No necesita independencia del pasado respecto del horizonte.

En $(0,1]$ sean $\alpha$ la medida aleatoria de muestreo discreto y $\beta$ la de referencia **sin normalizar**, con las convenciones siguientes.
$$
 \begin{array}{c|cc}
          & \alpha((0,s]) & \beta((0,s])\\ \hline
  \text{espacio} &
       (Z_{\lfloor ns\rfloor}(0)-Z_0(0))/D &
       (U-L)(s)\\[1mm]
  \text{tiempo} &
       (Z_0(0)-Z_0(Hs))/D &
       -(U-L)(-s)
 \end{array}
$$
En cada caso ambas son positivas y sus masas totales tienen normas acotadas de todo orden. Denotemos por $m_\alpha,m_\beta$ las **medias** de las masas totales. Siempre $m_\beta=2l$ y $m_\alpha=2l$ o $2l(1+O_A(n^{-1/2}))$ por (3). La medida de probabilidad de muestreo es la ley acoplada ponderada por $\alpha(ds)/m_\alpha$ en el espacio ampliado con la coordenada $s$. Al observar $Y_{j,0}$ en $s=j/n$ o $Y_{0,Hs}$ en el caso temporal se obtiene exactamente la ley pedida en §1, por traslación o por (2). Del lado de $\beta(ds')/m_\beta$ se observa $\theta_{\varsigma s'}P$ con $\varsigma=1$ en espacio y $\varsigma=-1$ en tiempo, que tiene ley (4) por (6).

Partimos $(0,1]$ en $J=\lceil n^e\rceil$ intervalos iguales $I_k$, abiertos a izquierda. Por (7) y Hölder en su fallo, la esperanza de la máxima diferencia entre las dos primitivas es $O(n^{-5e})$ usando, por ejemplo, la tercera norma. Luego
$$
  \mathbb E\sum_{k=1}^J
         \left|\frac{\alpha(I_k)}{m_\alpha}
                    -\frac{\beta(I_k)}{m_\beta}\right|
               \le C \left(J n^{-5e}/l+n^{-1/2}\right)
               \le C n^{-3e}.                                    \tag{8}
$$
Para cada realización del acoplamiento ordinario y celda se retiene el mínimo de las dos masas normalizadas. Dentro de cada celda con mínimo positivo se toman $s,s'$ según las respectivas restricciones divididas por su masa, con cualquier acoplamiento. Se integran esas medidas respecto de la ley ordinaria y se acoplan los restos de las dos probabilidades por producto normalizado si son no nulos. El costo de los restos es a lo sumo (8). Esta construcción asegura que en la parte común se usa una misma realización de (7) y $|s-s'|\le n^{-e}$.

## 4. Control de las traslaciones

En la parte común imponemos (7) y, en el intervalo $[-2b-6,2b+6]$, un módulo para $P$ de a lo sumo $C_b n^{-e/3}$ a distancias $\le 2 n^{-e}$. Este último acierto cuesta en ley ordinaria $O_{b,q}(n^{-q})$ de fallo para cualquier $q$ por la cota gaussiana maximal en una malla de paso $2n^{-e}$ y las dos marginales brownianas de derivas acotadas. El costo conjunto de los fallos en la parte común es $\le C_b n^e n^{-9e/2}$ por Cauchy–Schwarz con la masa de $\alpha$.

Para un evento temporal la lectura reanclada es exactamente la diferencia entre $Y_{0,0}(x,t+s)$ e $Y_{0,0}(0,s)$. Para el sitio de la malla se usa $Y_{0,0}(x+s,t)-Y_{0,0}(s,0)$, pues $ns$ es entero. Por (7) satisfecho para ambos términos y por el módulo, el costo uniforme respecto de $(\theta_{\varsigma s'}P)(x-t)$ es $\le C_b n^{-e/3}$. Se usa el mismo módulo si se interpola en espacio. Esto prueba la primera cota de (5) con los dos tipos de muestreo, y la construcción se puede pegar por leyes condicionales sobre el perfil (4) para tener las dos a la vez. Las variables discretas se codifican por sus marcas y alturas en cortes racionales como en [219, §2]. Los supremos son medibles por continuidad lateral o interpolación, incluyendo los bordes fijos.

Por las cotas de momentos ordinarias, el momento de orden $2p$ del supremo de $Y$ en la ley ponderada es a lo sumo $C_{b,p}n^e$, aplicando Cauchy–Schwarz con la masa antes de dividir por $m_\alpha$. El supremo de (4) tiene momentos uniformes. En el fallo de (5) la esperanza del error a potencia $p$ cuesta así $O_{b,p}(n^{-e})$. Esto implica la segunda cota. La comparación con $l=0$ se hace en (4) usando los mismos brownianos.

## 5. Insumos y limitación de esta prueba

La fórmula de referencia y el promedio espacial por masa provienen del tomo IX de la línea superior, archivo `../avances/objetivo_2/manuscrito_unidades.md`, SHA-256 abreviado `cbb0d2d5999dbbb7`, caps. 196 §§1–3 y 197 §§1–2, consulta del 14 de diciembre. Los dictámenes de `../avances/objetivo_2/unidades/revision.md`, `e23b126057749b63`, §§5 y 10 son favorables. El cap. 196 sólo usa movimiento browniano con reflexión y $l>0$. Se dio su prueba en §2 incluyendo el cambio de signo temporal. La suma de 197 es una identidad de estacionariedad. Ni una ni otra utilizan las estimaciones discretas del eje. Aquí se verifica la escala por [212] y se obtiene el transporte con los dos tiempos y la ley de la marca por [218], sin suponer (CU) uniforme ni conocer $\chi(r)$.

La pérdida $1/l$ de (8) impide extrapolar (5) por este argumento a intervalos arbitrarios de pendientes. En el cap. 197 la supresión de esa pérdida descansa en una estimación relativa de bloques ocupados, obtenida a densidad fija. Habría que justificar su dependencia en la dirección o buscar otra cota relativa. Tampoco basta la convergencia bajo ponderación por masa para sustituir las dos leyes por las que cuentan una vez cada sitio o cada marca.
