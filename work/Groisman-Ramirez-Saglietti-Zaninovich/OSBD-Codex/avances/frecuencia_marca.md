# Frecuencias de las marcas individuales y de las separaciones

**Resultados parciales bajo (CU).** Una identidad de Poisson y Fourier controla todas las frecuencias individuales de una lista, sin imponerle un grado. En el régimen de fallo de [objetivo.md](objetivo.md) §38 se deduce que las listas que aún importan para la primera frecuencia se pueden separar en grupos de dos o más puntos. La suma de las duraciones de los grupos es de orden estrictamente menor que el tiempo de observación. La prueba controla también la cantidad de frecuencias pequeñas a cualquier escala.

## 1. Ley y notación

Tomamos el anillo de período $P\ge2$ con las leyes estacionarias ordinarias de [objetivo.md](objetivo.md) §36. En el instante cero el perfil directo $h$ y la máscara traspuesta $b$ son independientes, con torsiones $-k,k$ y pendiente $r=k/P$ en un compacto interior. Ponemos
$$
   M=\max_i(h_i+b_i),\qquad d_i=M-h_i-b_i,\qquad
   \eta_i=h_{i-1}-h_i,\qquad f_i=1+\eta_i^+,\qquad
   p_i=M(\Phi_i h,b)-M=(f_i-d_i)^+ .
$$
Las sumas en los índices espaciales recorren un período. Los $p_i$ son enteros, pues las palabras de sincronización dan diferencias enteras de alturas en los dos perfiles. Usamos la potencia $p_0>2$ disponible localmente por [G] (Pol), con
$$
            \nu_0=2/(p_0+1),\qquad \gamma_0=(p_0+1)/(p_0-1).
$$
Las cotas son uniformes en el período y en las pendientes del compacto con la ampliación requerida para esa potencia.

## 2. Segundo momento con pesos exponenciales

Para la aplicación de §3 basta (TotalTres) de [multilineas.md](multilineas.md) §26. Como complemento damos otra prueba que controla también las amplitudes grandes. Existe $\lambda>0$ tal que
$$
 \boxed{\displaystyle
        \mathbb E\left(\sum_{i:p_i>0} e^{\lambda p_i}\right)^2\le C .}
 \tag{TotalExponencial}
$$
El exponente se aplica a cada incremento antes de sumar.

### 2.1. Gradientes en candidatos

Para cada $\chi>2\gamma_0$, $z,w\ge0$ y cualquier $a$ entero, se tiene
$$
       \mathbb E\sum_i
         \mathbf1_{\{d_i\le z,\,|\eta_{i+a}|>w\}}
                     \le C_\chi(1+z)^\chi e^{-cw}.
 \tag{GradienteCandidato}
$$
En efecto, (RaroAfin) y (CuentaAfin) de [afinidad.md](afinidad.md) §§7–8 dan, para sucesos $E_i$ de los relojes del directo de duración $L\ge1$ hasta el corte con probabilidades $\le\delta$,
$$
    \mathbb E\sum_i\mathbf1_{\{d_i\le z\}}\mathbf1_{E_i}
                \le C_\chi (1+z)^\chi (1+L)^{\chi+1}\sqrt\delta.
$$
Se admiten auxiliares independientes. Usamos la descomposición en sucesos de [multilineas.md](multilineas.md) §§10.2 y 26.2 para el gradiente en $i+a$. Si $w\ge b_* P$ para la constante pequeña fija de esa prueba, basta (ExpN) absorbiendo el factor $P$. Para $w$ grande y menor que $b_*P$ se absorbe igualmente el fallo inicial del encaje de probabilidad $C e^{-c\max(w,\sqrt P)}$. El resto se cubre por un suceso de duración $w$ y probabilidad $\le C e^{-cw}$ y los sucesos de las comparaciones sucesivas de duración $\le L_*^{j+1}w$ y probabilidad $\le C(1+L_*^j w)^2 e^{-c2^j w}$, $j\ge0$, con $L_*>1$ fijo. Aplicando la cota anterior y sumando se obtiene (GradienteCandidato). Para $w$ acotado basta (CuentaAfin).

Por consiguiente, para $g_i=f_i+f_{i-1}$ y $\theta>0$ suficientemente pequeño,
$$
       \mathbb E\sum_i e^{\theta g_i}\mathbf1_{\{d_i\le g_i\}}\le C .
$$
Se suma por valores enteros $m=g_i\ge2$ usando $z=m$ y que si $m>2$ alguno de los dos gradientes tiene módulo mayor que $(m-2)/3$.

### 2.2. Deriva frente a una marca ordinaria

Con $b$ fijo aplicamos el generador del directo a
$\sum_i(e^{\theta p_i}-1)$ y luego integramos en $b$. La esperanza de la deriva es cero. A período fijo esto se justifica por invariancia en gradientes y porque el reloj de la superposición tiene tasa constante, con integrabilidad por (ExpN) para $\theta$ pequeño.

Tras una marca en $j$ el nuevo máximo es $M+p_j$. Para $i\notin\{j,j+1\}$ queda $p'_i=(p_i-p_j)^+$. Si $p_i,p_j>0$ la pérdida en el sumando $i$ es al menos $(1-e^{-\theta}) e^{\theta p_i}$. En $j$ el gradiente tras la marca es $\eta_j-f_j\le-1$ y por tanto
$$
      p'_j=(1+f_j-d_j-p_j)^+\le1 .
$$
Para ser positivo se requiere $d_j\le1+f_j\le g_j$. En $j+1$ tenemos $p'_{j+1}\le(g_{j+1}-d_{j+1})^+$. Así la suma en $j$ de las contribuciones positivas tiene media acotada por §2.1. Se deduce
$$
       \mathbb E\sum_{i,j:p_i,p_j>0} e^{\theta p_i}\le C ,
$$
restaurando los pares omitidos con costo $\le2\mathbb E\sum_{i:p_i>0} e^{\theta p_i}\le C$. La media aritmética de los sumandos en las orientaciones $(i,j)$ y $(j,i)$ domina $e^{\theta(p_i+p_j)/2}$. Resulta (TotalExponencial) con $\lambda=\theta/2$.

## 3. Una frecuencia de prueba en cada posición

Adoptamos la notación de [diametro_nucleos.md](diametro_nucleos.md) §§1 y 4. En la lista de $l$ inserciones con tiempos ordenados, filas $\mathbf i$ y separaciones $w$, sea $K_l$ el núcleo de (CambiarMarca) de [objetivo.md](objetivo.md) §36.1. Con $\zeta=e^{2\pi{\rm i}/P}$ ponemos
$$
 \begin{aligned}
   \widehat K_l(\theta;w)&=P^{-l/2}\sum_{\mathbf i}
                           K_l(\mathbf i;w)\zeta^{-\sum_j\theta_j i_j},\\
   d\mathfrak n&=|\widehat K_l(\theta;w)|^2\,dw,\qquad
   m_a=\sum_{j>a}\theta_j \quad(0\le a\le l).
 \end{aligned}
$$
La medida usa conteo en $l\ge1$ y en $\theta\in(\mathbb Z/P)^l$, y $m_0=m_l=0$ sobre su soporte por traslación. Su masa es $D_k=\sum_i\mathbb E(\mathbb E[p_i\mid h])^2$.

Para todo residuo $b_*$ vale
$$
 \boxed{\displaystyle
    \int\#\{j:\theta_j=b_*\}\,d\mathfrak n
     = \mathbb E\left|P^{-1/2}\sum_i\zeta^{-b_*i}p_i\right|^2
     \le C/P .}
 \tag{FrecuenciaMarca}
$$
En efecto tomamos la expansión en los dos semiejes de relojes de la variable dentro del módulo. En los grados $j-1,l-j$ distinguimos la posición $j$ en el tiempo cero. El núcleo ordenado es $P^{-1/2}\sum_{i_j}\zeta^{-b_*i_j}K_l(\mathbf i;w)$, por linealidad y (CambiarMarca). Los factoriales se cancelan al ordenar y el cambio a las separaciones tiene jacobiano absoluto uno. La isometría con Parseval en las $l-1$ filas restantes da la contribución $\mathbf1_{\{\theta_j=b_*\}}d\mathfrak n$. Sumando se obtiene la igualdad, incluido el término constante $l=1$. La cota usa (TotalTres) o (TotalExponencial).

Para la frecuencia cero el término $l=1$ vale $V^2/P$ con $V=v_P(r)$. Por lo tanto en $l\ge2$ la integral que la cuenta es exactamente $\operatorname{Var}(\sum_i p_i)/P$.

## 4. Tiempo total de las frecuencias altas

Escribimos $|m|_P=\min_{q\in\mathbb Z}|m-qP|$. Sin corte inferior en las longitudes, para $1\le n\le P/2$ real,
$$
 \boxed{\displaystyle
    \int\sum_{j<l} w_j \mathbf1_{\{|m_j|_P\ge n\}}\,d\mathfrak n
                        \le C(P/n)^{2\nu_0} .}
 \tag{TiempoAlta}
$$
Esto usa la potencia disponible $p_0$ en todas las escalas, en complemento de (FrecuenciaTiempo) de [diametro_nucleos.md](diametro_nucleos.md) §5 que aprovecha la potencia del récord hasta un corte.

En efecto, en la proyección mixta en los dos semiejes de relojes de $M(h,\tau_d b)-M(h,b)$, con $(\tau_d b)_i=b_{i+d}-rd$, el corte en la separación $j$ dispone de longitud $w_j$ y la traslación da el factor $\zeta^{-d m_j}$ o su conjugado según la orientación. Es la isometría de §5.2 de aquella nota. Para $0\le d\le P/n$ entero resulta
$$
     \int\sum_{j<l}w_j|\zeta^{-d m_j}-1|^2\,d\mathfrak n
              \le \mathbb E|M(h,\tau_d b)-M(h,b)|^2
              \le C(P/n)^{2\nu_0}.
$$
La última desigualdad es (GiroQ) de [multilineas.md](multilineas.md) §16 con $q=2<p_0$, aplicable para cualquier directo fijo. Para $|m|_P\ge n$ el módulo de la media de $\zeta^{-dm}$ en los enteros del intervalo es a lo sumo $1/((\lfloor P/n\rfloor+1)|\sin(\pi m/P)|)\le1/2$. Luego el factor cuadrático medio es al menos uno, lo que prueba (TiempoAlta).

## 5. Agrupamiento necesario en un fallo

Suponemos ahora el fallo a potencia $2<p\le3$ de [objetivo.md](objetivo.md) §38. Tomamos $p_0<p$, $J$ grande fijo y la medida $\mathfrak q$ de [diametro_nucleos.md](diametro_nucleos.md) §4. Para recordar los tamaños y fijar la escala $A$, tenemos
$$
 \begin{gathered}
      H\to\infty,\qquad cH^{p_0}\le t=o(H^p),\qquad
      A=t/H^2,\qquad P\asymp_J\sqrt{tH},\qquad T=J\tau t,\\
      A\to\infty,\qquad A=o(t^{1/3}),\qquad P/A\to\infty .
 \end{gathered}
$$
La proyección tiene masa al menos $c_J H^2$ y su marginal en $(l,w,\theta)$ está dominada por $2T\,\mathfrak n$. En ella hay una separación distinguida $a$ con $w_a>T$ y $m_a=-1$. Una masa $\ge c'_J H^2$ satisface (FrecuenciaDispersa), incluidos los grados $b_*\log P<l-1\le C_* A$.

Se puede exigir a la vez, reteniendo masa $\ge c''_J H^2$,
$$
 \boxed{\begin{gathered}
        |\theta_j|_P>2n_*\quad(1\le j\le l),
               \qquad n_*=\kappa P/A,\\
        \sum_{j<l:\,|m_j|_P\ge n_*} w_j
                       \le C_J A^{1+2\nu_0} = o(t^{7/9}).
 \end{gathered}}
 \tag{GruposMarca}
$$
Aquí $\kappa>0$ se elige pequeño según $J$ y las constantes locales. En efecto por (FrecuenciaMarca) la masa que infringe la primera condición está acotada por $C T(1+4n_*)/P\le(C_J\kappa+o(1))H^2$. Fijado $\kappa$, la integral respecto de $\mathfrak q/H^2$ de la suma de la segunda línea cuesta $\le C_J A(P/n_*)^{2\nu_0}$ por (TiempoAlta). Se aplica Markov y se usa $\nu_0<2/3$.

Conectemos $j$ con $j+1$ por cada separación con $|m_j|_P\ge n_*$. Como $\theta_j=m_{j-1}-m_j$ y $m_0=m_l=0$, todo punto toca al menos una conexión. Cada componente es un grupo de al menos dos puntos consecutivos. La suma de los diámetros temporales de los grupos es la suma de (GruposMarca). En particular, $2\le a\le l-2$ y ambos vecinos de la separación distinguida tienen $|m_{a\pm1}|_P\ge n_*$, pues $|m_a|_P=1<n_*$. Las componentes son grupos de argumentos de núcleos. La construcción no requiere que las marcas ordinarias se concentren en tales grupos.

### 5.1. Restricción simultánea a otras escalas

Para $0<\epsilon<1$ fijo se puede pedir, todavía con masa del mismo orden, que para todos los diádicos $u=2^j\ge1$ tales que $n_u=\kappa(P/A)u^{1-\epsilon}\le P/2$ se tenga
$$
 \begin{aligned}
     \#\{j:|\theta_j|_P\le2n_u\}&<u,\\
     \sum_{j<l:\,|m_j|_P\ge n_u} w_j
          &\le C_{J,\epsilon} A^{1+2\nu_0}
                          u^{-2\nu_0(1-\epsilon)+\epsilon}.
 \end{aligned}
 \tag{GruposEscalas}
$$
En efecto con la medida $\mathfrak q/H^2$, por (FrecuenciaMarca) la primera infracción cuesta a lo sumo $C_J((A/P)u^{-1}+\kappa u^{-\epsilon})$. Por (TiempoAlta) el costo de la segunda se acota por una constante dependiente de $J,\kappa$ multiplicada por $u^{-\epsilon}/C_{J,\epsilon}$. Sumamos sobre $u$, elegimos primero $\kappa$ pequeño y luego $C_{J,\epsilon}$ grande. Con las conexiones de umbral $n_u$ queda un número de puntos aislados menor que $u$. El caso $u=1$ da (GruposMarca).

**Límite del argumento.** Las frecuencias pueden compensarse dentro de grupos muy cortos y dejar una frecuencia acumulada pequeña pero no nula entre dos grupos. No se ha acotado la masa de tales compensaciones en el modo $-1$. Sigue abierto el cierre de (ListasSeparadas).


## 6. La frecuencia de un intervalo mediante su varianza condicional

Mejoramos (ModoBreve) de [diametro_nucleos.md](diametro_nucleos.md) §6. Sea $B$ un intervalo determinista de duración $s>0$ dentro de uno de los dos intervalos exteriores de la proyección. Sean $y_j$ los tiempos de la lista en dicha proyección y $\Theta_B=\sum_{j:y_j\in B}\theta_j$. Para $\chi>2\gamma_0$, $\epsilon>0$ y $L\ge0$,
$$
 \boxed{\displaystyle
  \mathfrak q\{B\cap\{y_j\}\ne\varnothing,\ |\Theta_B|_P\le L\}
       \le C_{\epsilon,\chi} (1+L) P^{-1+\epsilon}
                         s(1+s)^{(\chi+2)/p_0-1}.}
 \tag{ModoVarianza}
$$
A diferencia de §5 la cota superior no exige fallo ni restricciones en el tiempo exterior $T$. La prueba localiza las filas que pueden influir en el máximo a partir de los perfiles ordinarios en los extremos del intervalo. El factor $s^{2/p_0}$ para $s$ grande procede de la varianza en los relojes interiores. El costo de un casi máximo se cobra una sola vez con (CuentaAfin).

### 6.1. Comparación con la característica en el anillo

Sea $\xi_0=(p_0+1)/(2p_0)$, de modo que $2\xi_0-1=1/p_0$. Sea $c=v'(r)$ y $n_u=\lfloor cu\rfloor$. Existe $K$ fijo tal que para
$$
       0\le u\le W=(P/K)^{1/\xi_0}
$$
y todo $\delta>0$, $N>0$ fijos, en la evolución del directo estacionario, salvo probabilidad $\le C_{\delta,N} P^{-N}$,
$$
   \max_i|h_i(u)-h_{i-n_u}(0)-u v(r)+r n_u|
                   \le C_\delta P^\delta (1+u)^{1/p_0}.
 \tag{CortoCaracteristica}
$$
Se trata de cada duración determinista con constantes uniformes. Para la máscara que evoluciona en sentido inverso vale con $i+n_u$ en el dato exterior en vez de $i-n_u$, por reflexión en la fórmula directa y $b_i=\max(a_i,a_{i+1})$.

Detallamos la versión con pérdida $P^\delta$ de la inducción de [capas_duales.md](capas_duales.md) §2. Usamos la potencia disponible en un compacto fijo durante toda la prueba. Para $u\le P^{\delta/3}$ basta que todos los gradientes iniciales sean $\le C_N\log(2P)$ en módulo y que cualquier camino cobre a lo sumo $C_N(u+\log(2P))$ marcas. La primera condición usa (ExpN), la segunda la unión por palabras y por fila inicial de [diametro_nucleos.md](diametro_nucleos.md) §6.2. En efecto cada avance exige una marca, y se tiene la opción vertical. Se puede suponer $\delta$ pequeño. Las constantes de probabilidad pueden absorber los $P$ acotados o los necesarios para absorber $C_N$ en $P^{\delta/3}$.

Sea ahora $P^{\delta/3}<u\le W$. Fijamos $\delta'>0$ tan pequeño que
$$
      2\delta'<\delta,\qquad \delta'<(1-\xi_0)\delta/3 .
$$
Para cada duración $w=2^j u\le W$ en la cadena hasta la mayor, con extremo final común, ponemos $R_w=w^{\xi_0}$, $B_w=w^{1/p_0}$, $e_w=R_w/w$ y $D=P^{\delta'}$. En esos intervalos pedimos los controles siguientes.

* En $r$ y $r\pm e_w$ y para cada $y$ del compacto ampliado con $w v'(y)$ entero, en $y$ y $y\pm e_w$ se pide el mayorante del premio inclinado de todos los caminos en el tramo entero y en ambas mitades, con error $D B_w$ sobre la duración por $v$ en la pendiente usada. Se toma el compacto para $y$ estrictamente dentro de la ampliación disponible.
* En el tramo entero se pide el puente inferior en cada uno de los $y$ indicados, para todo sitio inicial con desplazamiento $w v'(y)$, con error $D B_w$. En particular se toma el $y$ de desplazamiento $\lfloor cw\rfloor$.

Estas condiciones fallan con probabilidad $\le C_{\delta,N}P^{-N}$. Para los mayorantes basta (Clon) y la potencia de presión en [multilineas.md](multilineas.md) §3 para el máximo desde la recta en cada destino. Para los puentes usamos (Ban) con los momentos de §12 allí, tomando $K$ grande fijo. La cantidad de sitios, desplazamientos y tiempos probados es polinómica en $P$, las duraciones crecen al menos como $P^{\delta/3}$ y $D$ es una potencia positiva. En la duración mayor pedimos también la oscilación corregida de entrada $\le D B_w$ a costo del mismo orden por (GlobalN), ya que $W/2<w\le W$. No hay que pedir independencia entre las pruebas.

Prolongamos la evolución hacia el pasado en equilibrio. Para **todo** óptimo hacia cada sitio final, el desplazamiento $m(w)$ en su último tramo de duración $w$ verifica
$$
                |m(w)-cw|\le C_* D R_w .
$$
En efecto en la duración mayor se compara con el puente de desplazamiento $\lfloor cw\rfloor$ pagando la oscilación de entrada y se usan los mayorantes en $r\pm e_w$ y (CU). El puente inclinado en $r$ cuesta además $O(1/w)$ por el redondeo. Dado el control a duración $w$, existe $y$ de la lista con $w v'(y)=m(w)$ porque $D e_w=o(1)$ y (CU). La óptima entre sus extremos tiene premio inclinado en $y$ al menos $wv(y)-DB_w$. Usando en la mitad final los mayorantes en $y\pm e_w$ y en la inicial el de $y$, se obtiene
$$
     |m(w/2)-m(w)/2|\le C D R_w .
$$
En esta cuenta el error determinista en la forma es $O(w e_w^2)=O(B_w)$. Eligiendo $C_*$ tal que $C_*/2+C\le2^{-\xi_0} C_*$ y que cubra el inicio queda probado el descenso. Cualquier óptimo del tramo observado admite una prolongación óptima hasta el comienzo de la duración mayor.

Aplicamos también la cadena de controles con extremo final en el tiempo cero. Resulta que para $|d|\le 2C_* D R_u+2$ simultáneamente,
$$
             |h_{j+d}(0)-h_j(0)+rd|\le C D^2 B_u .
$$
En efecto tomamos un óptimo hacia $j$ de duración $u$ y mantenemos su origen al cambiar el destino a $j+d$. El nuevo desplazamiento $m+d$ tiene velocidad a distancia $O(D e_u)$ de $c$. Se usa la pendiente $y'$ de esa velocidad en ambos tramos de comparación, con el mayorante hacia $j$ y el puente hacia $j+d$. La pérdida en la altura corregida es $\le 2D B_u+|y'-r||d|\le C D^2 B_u$, y se invierten los sitios para el otro signo.

Finalmente para el óptimo hacia $i$ en tiempo $u$ usamos el mayorante en $r$ y la última estimación para comparar el origen con $i-n_u$. Como minorante usamos el propio puente de desplazamiento $n_u$. Resulta (CortoCaracteristica) pues $D^2\le P^\delta$.

### 6.2. Orígenes candidatos determinados por los extremos

Sean $h,b$ los extremos ordinarios independientes a tiempos $0,s$. Se fija el anclaje en ambos. Sea $X=M(h(s),b)$ y para $u\in(0,s)$ denotemos por $p_i(u)$ el aumento al insertar una marca en $(i,u)$ con los relojes originales. Se calcula en el directo hasta $u$ y la máscara traspuesta desde $s$ hasta $u$. Para $1\le s\le W$ fijamos
$$
  z=C_\delta P^\delta (1+s)^{1/p_0},\qquad
  M_*=\max_j(h_j+b_{j+n_s}),\qquad
  \mathcal C=\{j:h_j+b_{j+n_s}\ge M_*-z\}.
$$
Con $C_\delta$ grande fijo y para cada $u$, salvo probabilidad $O_{\delta,N}(P^{-N})$,
$$
 \begin{gathered}
      p_i(u)>0\ \Longrightarrow\ i-n_u\in\mathcal C
                         \quad\text{para todo }i,\\
      |X-M_*-s v(r)+r n_s|\le z .
 \end{gathered}
 \tag{SitiosModo}
$$

En efecto por (CortoCaracteristica) a duración $u$ y a duración $s-u$, la suma de los dos valores en $i$ en el corte dista de
$$
               h_{i-n_u}+b_{i-n_u+n_s}+s v(r)-r n_s
$$
en a lo sumo $z/4$ simultáneamente. Se absorbe un cambio de una fila en $b$ ya que $n_s-n_u-n_{s-u}\in\{0,1\}$, por (ExpN). El máximo de los $f_i$ en el directo a tiempo $u$ también está acotado por $z/4$ con ese costo, por lo que una marca activa exige el sitio indicado en $\mathcal C$. La segunda parte resulta por el máximo. Por (CuentaAfin) y traslación de la máscara,
$$
       \mathbb E|\mathcal C|\le C_\chi (1+z)^\chi .
$$

### 6.3. Isometría cronológica con los extremos fijos

Denotemos por $\mathcal F_u$ los extremos y los relojes interiores hasta $u$, y pongamos $q_i(u)=\mathbb E[p_i(u)\mid\mathcal F_{u-}]$. A extremos fijos la martingala del valor final tiene salto $q_i(u)$ en esa marca, por independencia de los relojes aún ocultos. En particular
$$
         \int_0^s\mathbb E_\omega\sum_i q_i(u)^2\,du
                           =\operatorname{Var}_\omega X
$$
con la esperanza sólo en los relojes interiores. La justificación por la serie del reloj de superposición a período fijo es la de [multilineas.md](multilineas.md) §18.2. La segunda parte de (SitiosModo) da
$$
    \mathbb E_{h,b}\big[|\mathcal C|\operatorname{Var}_\omega X\big]
                   \le C_\chi(1+z)^{\chi+2}.
 \tag{VarianzaCandidatos}
$$
Se usa $M_*+s v(r)-r n_s$ como predictor. En la excepción basta $|\mathcal C|\le P$ y Cauchy–Schwarz con momentos de orden cuatro de crecimiento polinómico en $P$. Estos últimos se siguen del rango inicial y final por (GlobalN) para los extremos, y del conteo de la superposición en la losa, pues cada marca aumenta el máximo de la altura corregida a lo sumo en $1+|r|$.

Sea $\rho_d$ el giro en $d$ de los relojes de $(0,s]$, sin cambiar los extremos. Para una frecuencia $j$ se promedia $X\circ\rho_d$ con pesos $\zeta^{jd}/P$ obteniendo $\Pi_j X$. El salto del predictor de esta variable en $(i,u)$ es
$$
           \frac1P\sum_d \zeta^{jd} q_{i+d}(u)\circ\rho_d .
$$
Separamos los términos con $i+d-n_u\in\mathcal C$ de los demás. Los segundos cuestan $O_{\delta,N}(P^{-N})$ para todo $N$ en la segunda media integrada sobre sitios y tiempos. En efecto por Jensen en el promedio y en el predictor se acota por
$$
   \int_0^s\mathbb E\sum_i p_i(u)^2
                       \mathbf1_{\{i-n_u\notin\mathcal C\}}\,du ,
$$
y se usan (SitiosModo), (ExpN) y que $s$ crece a lo sumo polinómicamente. En los primeros términos hay a lo sumo $|\mathcal C|$ giros para cada fila, **con el mismo conjunto de referencia para todos los tiempos**. Aplicando Cauchy–Schwarz en $d$ y la isometría anterior, el costo de estos términos es a lo sumo
$$
 \frac1{P^2}\int_0^s\mathbb E|\mathcal C|\sum_{i,d}
                             (q_{i+d}(u)\circ\rho_d)^2\,du
                =\frac1P\mathbb E_{h,b}
                                [|\mathcal C|\operatorname{Var}_\omega X].
$$
Así $\mathbb E_{h,b}\operatorname{Var}_\omega(\Pi_j X)\le C P^{-1}(1+z)^{\chi+2}$ por (VarianzaCandidatos). Elegimos $\delta$ con $\delta(\chi+2)\le\epsilon$.

Para $0<s<1$ basta la estimación (ProyectarBreve) de [diametro_nucleos.md](diametro_nucleos.md) §6.2, absorbiendo su potencia del logaritmo en $P^\epsilon$. Para $s>W$ basta $C s$ por contracción y la isometría con (CostoContacto), pues $(\chi+2)/p_0-1>\xi_0$. Finalmente la restricción a grado positivo en $B$ y su proyección en frecuencias se efectúan como en §6.3 de esa nota. En cada giro exterior de la máscara, a los extremos de $B$ hay leyes ordinarias independientes y los giros internos conmutan con los del intervalo exterior. Las proyecciones en relojes revelados son contracciones. Sumando en a lo sumo $1+2L$ frecuencias se obtiene (ModoVarianza).

**Consecuencia.** En el fallo de §5 y para una familia determinista de $O(\log P)$ particiones de los dos intervalos exteriores en celdas de longitud $\le P^\gamma$, se pueden pedir frecuencias totales $|\Theta_B|_P>P^\eta$ en todas las celdas ocupadas, siempre que
$$
          \eta+\gamma\big((2\gamma_0+2)/p_0-1\big)<1/2 ,
                 \qquad \gamma,\eta>0 .
$$
En efecto se eligen $\chi,\epsilon$ con margen en esa desigualdad y se suma (ModoVarianza) usando $A=t/H^2=o(\sqrt P)$. El costo es $o_J(H^2)$. La restricción no prohíbe cancelaciones de las frecuencias de celdas vecinas en escalas mayores.

