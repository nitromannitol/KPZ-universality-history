# Sesgo de Palm por unidad y por longitud de un hueco

**12 de diciembre de 2026.** Consideramos el acoplamiento entero ordenado por los mismos relojes de las pendientes $r_0=\rho$, $r_1=\rho+\delta$ de [A] §3. Las cotas cuantitativas suponen (CU) en un intervalo abierto, $\rho$ en un compacto interior, $0<\delta\le\delta_0$ y las pendientes y pequeñas perturbaciones auxiliares en un compacto interior ampliado. Las constantes son uniformes en esos parámetros. La sección 1 sólo requiere el acoplamiento estacionario con densidades espaciales deterministas y primeros momentos.

Escribimos
$$
L_i=\eta_i^1-\eta_i^0,\quad Z_i=\mathbf1_{\{L_i>0\}},\quad
d_i=(\eta_i^1)^+-(\eta_i^0)^+,\quad
\nu=\mathbb E d_i=v(r_1)-v(r_0)\asymp\delta .
$$
El instante omitido es cero. Se usa $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$ y $A=h^{r_0}$, $B=h^{r_1}$. En cada marca de $i$ se transfieren $d_i$ de las $L_i$ unidades presentes, con los valores previos a la marca. Las unidades de la derecha van delante y avanzan primero. Dentro de un lote se conserva el orden. La construcción de etiquetas de [A] §4 permite seguirlas en cualquier losa finita, preservando el orden incluso al juntarse y separarse. Usamos también la cola bilateral de [A] §5, verificada en [colas_palm.md](colas_palm.md) §1.

**Resultados.** Las intensidades de sitios ocupados y de marcas que transmiten discrepancias son ambas comparables a $\delta$. Los gradientes locales tienen colas exponenciales uniformes bajo Palm por masa espacial y aun en los dos extremos del intervalo espacial visto desde un sitio ordinario. Las permanencias de las unidades extremas de un intervalo temporal tienen momentos uniformes bajo el sesgo por la longitud de ese intervalo. Esto último permite omitir un factor de segundos momentos en el criterio de deriva de [colas_palm.md](colas_palm.md). No se obtiene aún el minorante de deriva.

## 1. Qué puede sesgar una discrepancia en una losa de relojes

Sean $G_i^+,G_i^-$ las distancias de $i$ al siguiente sitio ocupado estricto a derecha e izquierda, respectivamente, **multiplicadas por** $Z_i$. Los sitios ocupados se extienden a ambos infinitos por la densidad positiva. Contar los puntos en cada intervalo semiabierto entre ocupados da
$$
\mathbb E G_i^+=\mathbb E G_i^-=1,\qquad \mathbb E L_i=\delta .
$$
Así, $L_i/\delta$ es la densidad de Palm por unidad espacial, mientras que $G_i^+$ y $G_i^-$ dan las leyes de los extremos izquierdo y derecho al muestrear el intervalo por longitud, con la correspondiente convención de semiapertura. Son densidades respecto de la ley ordinaria.

Para todo evento $E$ de los relojes en $(-T,0]$, $T\ge0$, en cualquier conjunto de filas, y para cada
$$
Y\in\{1,L_i/\delta,G_i^+,G_i^-\}
$$
se tiene
$$
\boxed{\mathbb E[Y\mathbf1_E]\le C(1+T)\mathbb P(E)^{1/2}.}
\tag{Losa}
$$
Se pueden incluir relojes futuros en $E$ sin cambiar el factor. En efecto, sea $D_i$ la distancia máxima que alcanza una cadena hacia atrás desde $(i,0)$ en esa losa. Está distribuida como $\mathrm{Pois}(T)$, por las primeras marcas hacia atrás de filas sucesivas. Por conservación,
$$
L_i(0)\le\sum_{l=0}^{D_i}L_{i-l}(-T),\qquad
\mathbb E[(L_i/\delta)\mathbf1_E]\le\mathbb E[(1+D_i)\mathbf1_E].
\tag{Cono}
$$
Se condiciona en todos los relojes desde $-T$, independientes del estado inicial. El movimiento efectivo sólo usa una parte de las marcas. La cadena de comparación usa todas.

Si $i$ está ocupado y $i+h$ es el siguiente ocupado, sigamos hasta $-T$ la unidad de más a la derecha de $i$ y la de más a la izquierda de $i+h$. Sus posiciones $p\le q$ entonces verifican
$$
i-D_i\le p\le i,\qquad q-p\le G_p^+(-T),\qquad i+h-q\le D_{i+h}.
$$
En efecto son consecutivas en el orden de unidades. En el caso $p=q$ la segunda desigualdad también vale. Con $M_i=\sup_{h\ge1}(D_{i+h}-h/2)^+$ se sigue
$$
G_i^+(0)\le2\sum_{l=0}^{D_i} G_{i-l}^+(-T)+2M_i.
$$
Para el vecino izquierdo, la unidad que termina en $i$ avanzó a lo sumo $D_i$ y su vecina no retrocedió. Por tanto
$$
G_i^-(0)\le\sum_{l=0}^{D_i}G_{i-l}^-(-T)+D_i .
$$
El supremo $M_i$ tiene norma dos $O(1+T)$ por unión y Chernoff sobre $h$ para niveles mayores que $4(1+T)$. No se requiere independencia entre los conos. El mismo condicionamiento de (Cono) y Cauchy–Schwarz prueban (Losa). También valen estas cotas para $Y$ trasladada a un tiempo determinista $s$ y eventos de los relojes desde $s-T$ en adelante.

## 2. Testigos de desviaciones lineales

Para evitar usar una marginal ordinaria como si fuera válida bajo Palm, damos el argumento de localización. Es una variante de [E] §3.1 con escala geométrica bajo (CU). Para una pendiente $r$ del compacto de trabajo y $X_n^r=\sum_{k=1}^n\eta_k^r$, se tiene para todo $\epsilon>0$ fijo
$$
\mathbb E\big[Y\mathbf1_{\{|X_n^r-rn|>\epsilon n\}}\big]\le C_\epsilon e^{-c_\epsilon n},
\qquad
\mathbb E\big[Y\mathbf1_{\{|\eta_j^r|>z\}}\big]\le C e^{-cz}.
\tag{Local}
$$
Se permite cualquier traslación espacial de la suma, cualquier $i,j$ y evaluar los gradientes en un tiempo $-u$, $u\ge0$, manteniendo $Y$ en cero, al costo de multiplicar las cotas por $1+u$. Basta que los gradientes sean uno de los equilibrios ordinarios realizados en los mismos relojes.

**Insumo.** Usamos [C] (Gauss) para los valores lineales en un extremo determinista, uniformemente en un compacto ampliado. Allí $W_s^x(r)$ es la altura desde la recta corregida por $rx$. En particular, para $0<a\le1$ y $s\ge1$,
$$
\mathbb P(|W_s^x(r)-sv(r)|> b s a^2)\le C_b(1+s)e^{-c_b s a^4}
$$
para $b>0$ fijo. El argumento del semigrupo de [C] §§2–3 se revisa en [auditoria_vacio.md](auditoria_vacio.md) §8. Esta estimación es previa a todas las mejoras de exponente.

**Comparación.** Denotemos por $Y_s^r(n)$ la altura en cero menos la altura en $n$ desde la recta de pendiente $r$ colocada $s$ unidades antes de la observación, sin corrección lineal. Tomemos $k,K>0$ de modo que la separación de la tangente de $v$ esté entre $k w^2$ y $K w^2$. Hay $0<\theta<1/2$ y $L$ fijo grande con $L\theta^4\ge 2$ tales que para $s\le S\le Ls$, $0\le a'\le\theta a$, $0<a\le a_*$ suficientemente pequeño y $n\le k a s/4$,
$$
Y_s^{r-a}(n)\le Y_S^{r-a'}(n),\qquad
Y_s^{r+a}(n)\ge Y_S^{r+a'}(n)
\tag{Orden}
$$
fuera de un suceso de los relojes de duración $S$ de probabilidad $\le C_L(1+s)^2e^{-c_Lsa^4}$.

Para verificarlo, con $c=v'(r)$, signo $\sigma=\pm1$ y $b$ pequeño, el óptimo corto de pendiente $r+\sigma a$ recorre $m$ con $\sigma(m-cs)\ge 3kas/4$ al comparar con $W_s^x(r)$ y admitir errores $bsa^2$ en ambos premios. El óptimo largo con $r'=r+\sigma a'$ recorre en la losa final $m$ con $|m-cs|\le kas/4$. En efecto el premio inclinado del tramo final se acota simultáneamente en $m$ por
$$
sv(r')+(4K\theta^2+b)sa^2-\theta a|m-cs|
$$
comparando con $W_s^x(r'\pm\theta a)$. El tramo anterior aporta a lo sumo $(S-s)v(r')+bsa^2$ para cada $m\le3s$ y el total es al menos $Sv(r')-bsa^2$. Elegir $4K\theta^2+3b<k\theta/4$ y $2b<k/4$ basta. La unión sobre los extremos de ese tramo cuesta el prefactor indicado por (Gauss), usando tolerancia $bsa^2$ incluso si el tramo es corto. Para duración menor que uno se usa [A] (Cam), y $m>3s$ queda excluido por el cono de Poisson. Para $\sigma=+1$ se compara el óptimo corto hacia $n$ con el largo hacia cero, y para $\sigma=-1$ se invierten los destinos. El cambio de orden obliga a un encuentro. Intercambiar las colas después del encuentro da (Orden).

**Paso al equilibrio en los relojes dados.** Fijamos $a$ pequeño en función de $\epsilon$, $s=C_0 n$ con $C_0$ grande, $s_j=L^j s$ y $a_j=\theta^j a$. Aplicamos (Orden) a los pares sucesivos. Si $F_j$ es el fallo del enlace $j$,
$$
\mathbb P(F_j)\le C(1+s_j)^2 e^{-c s 2^j}.
$$
En el nivel inicial $Y_s^{r\pm a}(n)$ difiere de $rn$ en menos de $\epsilon n/2$ salvo probabilidad $C e^{-cn}$, tomando $a<\epsilon/4$ y usando (Gauss) en los extremos. Para el segundo enunciado de (Local) se toma $n=1$, $s=C_0 z$ con $z$ grande y se exige en el nivel inicial distancia a $r$ menor que $z/2$. El mismo argumento funciona sustituyendo $n$ por $z$ en el exponente.

La inclusión en la unión de testigos es casi segura en la realización estacionaria. En detalle, fijado $J$, se toma un horizonte arbitrario $T\ge s_J$ y se sube la escala hasta $s_l\le T<s_{l+1}$, cerrando con pendiente $r$ y $a'=0$ a horizonte $T$. El error desde el nivel $J$ es a lo sumo $C\sum_{j\ge J}(1+s_j)^2 e^{-cs2^j}$ uniformemente en $T$. Redondear la entrada con fase uniforme cuesta a lo sumo dos en la diferencia final, absorbibles para $n$ o $z$ grandes. Promediando en $T$ y pasando a la ley del estado en el corte $-s_J$ por [A] §3 se preserva la cota para el evento de desviación sin ninguno de los testigos anteriores a $J$. Esos testigos sólo usan los relojes posteriores al corte, independientes del estado allí. El paso conjunto se justifica truncando el cono y usando la convergencia en las coordenadas enteras de la caja finita. Hacemos $J\to\infty$. Finalmente aplicamos (Losa) a cada testigo de duración $s$ o $s_{j+1}$, sumando
$$
C(1+u+s)e^{-cs}+C\sum_{j\ge0}(1+u+s_{j+1})(1+s_j)e^{-cs2^j/2}.
$$
El resultado es $O((1+u)e^{-c's})$. Se ajustan las constantes para umbrales acotados. No se paga ningún factor $1/\delta$.

## 3. Multiplicidades e intensidades

Como $d_i\le L_i\le |\eta_i^0|+|\eta_i^1|$, (Local) con $Y=L_i/\delta$ da
$$
\mathbb E[L_i e^{b L_i}]\le C\delta,\qquad
\mathbb E[d_i e^{b d_i}]\le C\nu
\tag{Mult}
$$
para algún $b>0$, usando $\nu\asymp\delta$ por (CU). Cauchy–Schwarz y la integralidad dan
$$
\boxed{c\delta\le\mathbb P(L_i>0)\le\delta,\qquad
c\delta\le a_\delta=\mathbb P(d_i>0)\le\nu.}
\tag{Int}
$$
La segunda probabilidad es la intensidad por **evento** en una fila, por compensación del reloj local con el indicador predecible de $d_i(s-)>0$ en la filtración de todos los perfiles y relojes hasta el instante considerado. Las intensidades por masa son $\delta$ y $\nu$, respectivamente. Esto prueba en particular que las marcas múltiples no producen una pérdida de potencia al cambiar entre Palm por masa y por evento para la frecuencia. El intervalo que contiene a un instante ordinario sigue teniendo un sesgo de longitud.

## 4. Peso por la duración temporal

Tomamos la notación de [colas_palm.md](colas_palm.md) §§1–3. Las entradas a la fila 0 son las transmisiones de $i=-1$. En Palm por unidad de entrada sean $g=\tau_{j+1}-\tau_j$ y $W,W'$ las permanencias de las unidades $j,j+1$ en la fila 0. Se permiten $g=0$ y salidas simultáneas. Demostraremos, para todo $q\ge1$ fijo,
$$
\boxed{\mathbb E_* W^q\le C_q,\qquad
\nu\,\mathbb E_*[g(1+W^q+(W')^q)]\le C_q.}
\tag{PesoT}
$$
De hecho se pueden usar exponenciales con parámetro pequeño en lugar de esas potencias.

### 4.1. Un minorante de la propagación a velocidad fija

Hay $a,c_1>0$ uniformes tales que, en un intervalo temporal de duración $u$ y con destino prefijado $x$, salvo error $Ce^{-c_1u}$, todo óptimo de equilibrio bajo tiene desplazamiento al menos $a u$. Para verlo tomamos $s$ la pendiente mínima del compacto ampliado y $c_s=v'(s)>0$. En el equilibrio $s$ la corriente hacia $x$ es al menos
$$
h_{x-m}^s(0)-h_x^s(0)+H_{0,u}(x-m,x),\qquad m=\lfloor c_s u\rfloor .
$$
Por (Local) y [A] (Inf), su valor es $\ge(1+3b)u$ salvo probabilidad exponencial para algún $b>0$ independiente de $u$, pues $g(c_s)+s c_s=v(s)>1$. Aquí $g(c_s)$ es la forma de la semilla. La desigualdad estricta sigue de $v\ge1$ y $v'(s)>0$ en un intervalo abierto. Se incluye como fallo la falta de acceso. Por orden de las transferencias, la misma cota vale en toda pendiente de trabajo.

Para orígenes con desplazamiento $m\le a u$ la diferencia de altura inicial es a lo sumo $bu$ salvo probabilidad exponencial. En efecto, por (Local) en sumas de longitud $m$ esto es inmediato para $m$ comparable con $u$. Para cubrir todos los $m$ sin pérdida, se aplica la prueba de (Local) con horizonte inicial $C_0 u$, tolerancia $bu/2$ y $n=m\le au$, eligiendo $a$ pequeño según el máximo de $|r|$. Se une sobre los $O(u)$ orígenes. El premio de las marcas no supera $(1+b)u$ salvo error exponencial, pues con $l=\lceil(1+b)u\rceil$ se pueden ensayar a lo sumo $\sum_{j\le au}\binom lj$ palabras de las primeras $l$ decisiones hacia atrás. Cada palabra exige $\mathrm{Pois}(u)\ge l$ en ley. Para $a$ pequeño la tasa de la unión es estrictamente menor que el costo de Poisson. Esto demuestra el minorante de desplazamiento.

### 4.2. La primera y la última unidad de cada lote

Usamos la fórmula de inserción de Poisson en la fila $i$ a tiempo cero. En la ley resultante, denotada por $\mathbb E^{\circ}$, el perfil en $0-$ tiene la ley ordinaria, la marca insertada se aplica a ambos perfiles y se usan los relojes futuros originales. Sólo en $d_i(0-)>0$ definimos $g_-,g_+$ como el tiempo desde la transmisión estrictamente anterior y hasta la siguiente en esa fila. Los hacemos cero en el complemento. Se tiene
$$
g_-\le C(1+G_i^+(0-))+R_-,\qquad
g_+\le C(1+G_i^-(0-))+R_+,\qquad
\mathbb P^{\circ}(R_\pm>u)\le Ce^{-cu}.
\tag{Bordes}
$$

En efecto, escribamos $K_j=B_j-A_j$ para la diferencia de alturas alta menos baja, decreciente en espacio y no decreciente en tiempo. Si el ganador bajo hacia $(x,t)$ en la losa desde $s$ tiene origen $y$, la comparación de candidatos da $K_x(t)\ge K_y(s)$. Para $g_->l$ con $l$ entero grande, $K_i(0-)=K_i(-l)$. Hacia $x=i+n$, $n=\lfloor al/2\rfloor$, el ganador bajo sale de $y\le i$ salvo el fallo de §4.1. Entonces
$$
K_{i+n}(0-)\ge K_i(-l)=K_i(0-)
$$
y no hay unidades en $(i,i+n]$ en $0-$. Como $d_i(0-)>0$, se tiene $G_i^+(0-)>n$.

Para $g_+>l$ vale $K_i(l)=K_i(0+)$. El óptimo bajo hacia $(i,l)$ desde $0+$ con origen $y\le i-n$ implica ahora $K_{i-n}(0+)\le K_i(0+)$, de modo que no hay unidades en $(i-n,i]$ en $0+$. Las de $[i-n+1,i-1]$ no cambiaron en la marca y $G_i^-(0-)\ge n$. Para aplicar el minorante de §4.1 después de la inserción, el valor del ganador sólo puede subir y los premios con origen distinto de $i$ no cambian. El único competidor nuevo en el grupo de desplazamientos cortos gana a lo sumo $f(\eta_i^0(0-))$, de cola exponencial por (Local). Se exige $f(\eta_i^0(0-))\le bl/2$ para dejar margen estricto en §4.1. Tomando como resto una constante más el mayor entero de fallo en cada uno de los dos ensayos se obtiene (Bordes) por unión. No se condiciona la ley de los tubos en una transmisión.

### 4.3. Permanencia local

En la ley de inserción sea $U$ el tiempo desde cero hasta la primera marca de 0 en que el incremento bajo supera uno. En esa marca se transmite todo el inventario de discrepancias que quede en la fila. Se tiene, con los pesos de (Losa) en $0-$,
$$
\mathbb E^\circ[Y\mathbf1_{\{U>u\}}]\le C e^{-cu}.
\tag{Serv}
$$
En efecto, la ausencia de tal marca implica que la corriente baja en esa fila coincide con su conteo de Poisson. La inserción en $i=-1$ sólo puede aumentar la altura final de la fila 0 y no modifica su altura inicial. El minorante de corriente de §4.1 sigue siendo válido con el peso $Y$, por (Local) para el perfil inicial y porque el puente de la semilla y el conteo de la fila 0 usan sólo relojes futuros independientes de $Y$. Para la comparación con la pendiente mínima se realiza el equilibrio auxiliar en los mismos relojes del pasado. Esto prueba (Serv) por la cola de Poisson.

Cada unidad del lote insertado espera a lo sumo $U$. La fórmula de Mecke con el peso $d_i(0-)/\nu\le C L_i(0-)/\delta$ da el primer resultado de (PesoT). Para el segundo, sólo la última unidad de un lote aporta $g>0$ y la primera del siguiente es la que aporta $W'$. Transportando este último peso al lote siguiente y usando Mecke se obtiene
$$
\nu\mathbb E_*[g(W^q+(W')^q)]
\le\mathbb E^\circ[(g_++g_-)U^q].
$$
Por (Bordes) los términos con $G_i^\pm$ están controlados por (Serv). Para $R_\pm$ se aplica Cauchy–Schwarz con la ley de inserción sin peso. Finalmente $\nu\mathbb E_*g=1$ por conteo de los intervalos. Se puede reemplazar $U^q$ por $e^{b'U}$ con $b'>0$ pequeño en el mismo razonamiento. Esto concluye (PesoT).

### 4.4. Olvido uniforme de la condición inicial en una fila

Se puede quitar el factor $\nu^{-1}$ de la cota de truncamiento (Mem) en [colas_palm.md](colas_palm.md) §3. Allí $U_-$ es el tiempo hasta la primera marca posterior con gradiente bajo no negativo antes de la marca, y $U_+$ el análogo con gradiente alto estrictamente positivo. La versión $U_\pm^{[m]}$ reinicia la altura de la fila de salida a la altura de entrada $m$ unidades de tiempo antes de la llegada y trunca la espera en $m$. En Palm por unidad de entrada, para $m\ge2$,
$$
\boxed{\mathbb P_*\{U_\pm(0)>m\ \text{o}\ U_\pm^{[m]}(0)\ne U_\pm(0)\}
\le C e^{-cm}.}
\tag{MemU}
$$
La misma estimación vale al centrar en la siguiente unidad por transporte.

En la ley de inserción en $i=-1$, basta trabajar con el peso $Y=L_i(0-)/\delta$ por Mecke, ya que $d_i(0-)/\nu\le C Y$. El tiempo $U$ de §4.3 domina ambas esperas por orden. Para el olvido se considera, en cada uno de los dos perfiles, el evento
$$
h_0(0-)-h_0(-m)>(\eta_0(-m))^+ + N_0(-m,0).
\tag{Olv}
$$
Las dos opciones verticales desde $-m$ en la representación de la cola, original y reiniciada, quedan estrictamente por debajo del valor verdadero en $0-$. Las opciones que usan la entrada en una marca posterior al reinicio son comunes. Los dos valores coinciden en $0-$ y siguen coincidiendo tras la inserción y con toda la entrada futura común.

Para verificar (Olv) con ese peso, el mismo minorante de §4.1 da corriente mayor que $(1+3b)m$ en $(-m,0)$ salvo masa $O(e^{-cm})$. En efecto, el fallo de la semilla desde la fila $-\lfloor c_s m\rfloor$ es un evento de relojes de duración $m$ al que se aplica (Losa). La desviación de la suma inicial de gradientes se controla por (Local) con $u=m$. También se aplica (Losa) a $N_0(-m,0)>(1+b)m$ y (Local) a $|\eta_0(-m)|>bm$. Los factores $1+m$ se absorben disminuyendo la tasa del exponencial. La inserción no cambia el pasado estricto. La unión de estos fallos y (Serv) prueba (MemU).

**Los dos extremos de un intervalo muestreado por longitud.** Sea $F_j(m)$ la unión de los fallos de (MemU) para ambos signos en la época de entrada de la unidad $j$. De hecho,
$$
\mathbb E_*[(1+\nu g)\mathbf1_{F_j(m)\cup F_{j+1}(m)}]\le C e^{-cm}.
\tag{MemG}
$$
La prueba anterior de la cota exponencial en la ley de inserción vale también con $Y=1,G_i^+,G_i^-$, pues en todos los casos se aplican (Losa), (Local) y (Serv). Para el término de peso $\nu g$ transportamos el fallo en el extremo derecho al lote siguiente. Como en §4.3, la media ponderada está acotada por la media de inserción del indicador de fallo multiplicado por $g_++g_-$. Se aplica (Bordes) y Cauchy–Schwarz en los restos $R_\pm$. El fallo es el mismo para todas las unidades de un lote. Esto justifica la aplicación de Mecke sin multiplicar de nuevo por el tamaño del lote.

En particular en (Loc) de [colas_palm.md](colas_palm.md) el error absoluto puede tomarse
$$
\frac{C x^{-6}}{1+\nu y}
$$
en vez de $C\nu^{-1}x^{-6}$, sin cambiar el orden del ancho $m_x=K\log(2+x)$ de cada ventana. En $g>y$ se inserta el peso $(1+\nu g)/(1+\nu y)\ge1$ en la cota del error absoluto antes de integrar el reloj. En la excepción a los dos truncamientos se aplica Cauchy–Schwarz en la medida de peso $1+\nu g$, con los momentos de orden cuatro de (PesoT), (MemG) y el costo determinista de truncar de orden a lo sumo $1+m_x^2$. Se elige $K$ grande. Este control es anterior a dividir por la probabilidad del evento $g>y$.

## 5. Qué queda de la escala crítica

La prueba usa velocidad positiva fija y comparación de perfiles. Obtiene momentos uniformes para las esperas en una fila incluso desde el intervalo temporal ordinario. No acota por sí misma la duración de ese intervalo. En particular, la identidad $\mathbb E\mathcal T_\delta=\nu\mathbb E_*g^2/2$ requiere un segundo momento del **hueco**, distinto del de las permanencias locales. En [colas_palm.md](colas_palm.md) se aplica (PesoT) al balance entre las dos esperas y se identifica el minorante de deriva que falta.
