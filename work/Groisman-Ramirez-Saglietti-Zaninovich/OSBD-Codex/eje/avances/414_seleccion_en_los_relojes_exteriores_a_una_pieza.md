# Selección en los relojes exteriores a una pieza

**15 de diciembre de 2026. Objetivo A.** En la suma simple de [156] necesitamos el conteo de omisiones menos su tangente. Se puede estudiar ese conteo por piezas. Para cada pieza construimos una selección que ve el resto del grupo y que permite cobrar la brecha pequeña en una escala ajustada al tamaño de la pieza.

## 1. Selector

Sean $M$ filas de Poisson ordinarias de tasa uno y duración $M\lambda$, $\lambda\asymp\ell$, en la ventana de [119, §1] con $M\ge\ell^{1+\eta}$, $M\le\ell^P$. Sea $f$ la frontera, $C=C_f$, $F=F_f$ los perfiles libres de las dos caras y $L$ el libre de toda la caja. Usamos la notación de [125, §1] para la brecha $G_f=C-B_f$ a nivel $f-m$. Escribimos
$$
       s_h=\sqrt\ell h^{1/3},\qquad w_h=s_h^2,\qquad
           \sqrt\ell\,\ell^\eta\le a\le s_m\ell^{-\eta},\qquad
             r=\lceil(a/\sqrt\ell)^3\rceil,\qquad m\le M\ell^{-\eta}.
$$
Los márgenes de potencia pueden reducirse en cada aplicación. Se usa $K$ para polilogaritmos de grado fijo, eventualmente diferentes, y todas las excepciones de regularidad son de potencia negativa arbitraria. Tomamos determinísticamente una pieza $I$ de $h\asymp r$ filas consecutivas con $\min I\ge f+m+1$, y definimos
$$
          l_0=\min I-r,\qquad g_0=\max I+r .
$$
Pedimos márgenes de proporción fija en la raíz para $f-m,f$ y la pieza. El paso temporal de una malla determinista es $a^2$. Sea $x_j$ su nodo de índice $j$ e $I_j=[x_{j-1},x_{j+1}]$. Trabajamos en el corredor $|x_j-f\lambda|\le K_0w_M$, ampliándolo de manera determinista cuando haga falta. Se consideran ambos lados de cada tiempo.

Hay indicadores $e_j$ en los relojes hasta $l_0$ y desde $g_0$ inclusive, cuya dependencia de las primeras $f$ filas es sólo por los valores de $C$ exteriores al interior de $I_j$, con las siguientes propiedades simultáneas. En la regularidad,

* Si $I_j$ contiene algún corte $x$ con $C(x)+F(x)\ge L-K_1 a$ entonces $e_j=1$, para un $K_1$ polilogarítmico prefijado.
* Para todo $\epsilon>0$ se tiene $\sum_j e_j\le\ell^\epsilon$ salvo excepción de potencia arbitraria.
* En la raíz reducida definida en §2, $e_j=1$ implica que todo corte a distancia $\le K_2a^2$ de $x_j$ tiene déficit libre en $f$ a lo sumo $K_3a$, para cualquier $K_2$ polilogarítmico prefijado.

Denotamos por $\mathcal P_j$ el suceso de que exista un punto $z$ a distancia $\le K_2a^2$ de $x_j$ con $G_f(z)\le K_2a$. Entonces
$$
                 \Pr\{\exists j:e_j=1,\ \mathcal P_j\}
                                        \le K (a/s_m)^4 .            \tag{1}
$$
No se pide que el indicador de otro índice sea invariante en la fibra de $j$.

## 2. Retirar sólo el interior de la banda

Sea $p_0=g_0-l_0-1\asymp r$. Quitamos las filas estrictamente entre $l_0$ y $g_0$. Con $T=M\lambda$, en las filas hasta $l_0$ usamos los tiempos $[0,T-p_0\lambda]$ y en las filas desde $g_0$ los tiempos $[p_0\lambda,T]$ trasladados en $-p_0\lambda$. La raíz resultante tiene $M-p_0$ filas y la misma pendiente. Escribimos $\bar L$ para su libre y $\bar R(x)=C(x)+\bar F(x)$ para el perfil en $f$. El prefijo y la brecha $G_f$ no cambian en el corredor, por construcción a partir de los prefijos de palabra. Los corredores ampliados caben en el intervalo reducido por $p_0=o(M)$ y los márgenes. Para todo corte en $f$ de déficit $\le K_1a$ en la raíz original,
$$
                            \bar R(x)\ge\bar L-K_4 a .               \tag{2}
$$

En efecto, escribamos $y$ para el corte en $l_0$ de una cadena testigo que pasa por $x$ y $y+p_0\lambda+u$ para su corte en $g_0-1$. Por [08, (2)] se tiene $|u|\le K w_r$ pues $s_{p_0}\asymp a$ y $r$ crece como potencia. Todas las posiciones están en sus corredores a ancho $K w_M$. Si $\mu=1+\lambda^{-1/2}$ el premio libre entre esos cortes en las $p_0$ filas vale
$$
              p_0(\lambda+2\sqrt\lambda)+\mu u+O(Ka).
$$
Se usan las colas simultáneas de [08, §1] y [113, (10)] en duraciones comparables y el desarrollo a primer orden, con resto $\le C u^2/(p_0\lambda^{3/2})\le Ka$. En el libre de las filas desde $g_0$ el cambio del argumento $y+p_0\lambda$ a $y+p_0\lambda+u$ cuesta $-\mu u+O(Ka)$ por [07, (MC3)]. Conservando la cadena hasta $y$ se obtiene
$$
                L-K_1a\le\bar R(x)+p_0(\lambda+2\sqrt\lambda)+Ka.
$$
Recíprocamente desde el óptimo de la caja reducida insertamos las $p_0$ filas a duración exacta $p_0\lambda$ entre sus dos tramos. Se consigue $L\ge\bar L+p_0(\lambda+2\sqrt\lambda)-Ka$ por la misma regularidad. Como en [152, §2] se pueden excluir las marcas en los dos extremos al insertar, a costo acotado. Esto prueba (2) sin exigir que el tramo retirado empiece en $f+1$.

Para decidir $e_j$ usamos los puntos de la malla de paridad contraria a $j$ en el corredor ampliado. El prefactor se toma suficientemente grande para incluir los máximos reducidos y los nodos vecinos del corredor original. Tomamos $e_j=1$ si
$$
     \bar R(x_{j-1})\ge\max_{i\text{ de paridad opuesta a }j}
                                         \bar R(x_i)-K_5 a .
$$
Las pendientes se cancelan en el módulo de $\bar R$ dado por [07, (MC3)] a distancia $K_2a^2+4a^2$. El máximo de cada paridad está a distancia $\le Ka$ de $\bar L$. Por (2) basta elegir $K_5$ suficientemente grande. Esto da la primera y tercera propiedades y la lectura exterior, pues los únicos puntos a distancia $\le a^2$ del centro que se utilizan son los dos extremos. Para la segunda propiedad aplicamos [119, (3)] al umbral $K_3a$ y ancho $a^2\ell^\beta$ en la raíz reducida, para $0<\beta<\min(\epsilon/4,\eta/2)$. Por momentos de todo orden se tienen a lo sumo $\ell^\beta$ celdas que alcanzan ese umbral salvo fallo arbitrario. Cada una contiene a lo sumo $2+\ell^\beta$ nodos. Finalmente para un testigo $z$ de $\mathcal P_j$ con $e_j=1$, Greene en la duplicación de [124, §3] da dos prefijos con el mismo corte, disjuntos en las $m$ últimas filas, a déficit $\le K a$ respecto de $C(z)$. Se completan por el mismo óptimo reducido desde $z$ y se aplica [130, (1)] en esa raíz. Esto prueba (1).

## 3. Una omisión adicional en la cara izquierda

Sea $S$ un conjunto determinista de $R_0$ filas antes de las $m$ últimas de la cara izquierda, con margen macroscópico en la raíz. Supongamos $m,R_0\le\ell$. Sea $\mathcal D_j$ la existencia de un punto $t$ a distancia $\le K_2 a^2$ de $x_j$ y de un prefijo hasta $t$ de valor $\ge C(t)-K_2a$ que omita una fila $i$ de $S$, con déficit **local** $\le\ell^\zeta$ en las $9r$ filas centradas en $i$ (se redondea la posición central). El déficit local se mide respecto del libre entre los cortes propios de ese prefijo. Para $d_0=0,1$ sea $\mathcal P_{j,0}$ el suceso seguro y $\mathcal P_{j,1}=\mathcal P_j$. Para todo $\epsilon>0$ y $\zeta>0$ suficientemente pequeño según $\epsilon,\eta$,
$$
       \boxed{\displaystyle
       \Pr\{\exists j:e_j=1,\ \mathcal P_{j,d_0},\ \mathcal D_j\}
               \le C_\epsilon\ell^\epsilon\frac{R_0}{\ell}
                                         (a/s_m)^{4d_0}.}            \tag{3}
$$

En efecto en la regularidad prolongamos el prefijo por el sufijo óptimo de la raíz reducida. Por la tercera propiedad de §1 el déficit es $\le Ka$. Para $d_0=1$ se conserva además un par en esa raíz de déficit $\le Ka$, con el mismo corte de salida en $f$, disjunto en las últimas $\lfloor m/2\rfloor$ filas de la cara, según §2. No se comparan los cortes $z,t$ de las prolongaciones. Se ha obtenido en la raíz reducida el suceso $Q_i(Ka)$ de [408, §2] con $d=a$, sin separación en la cara derecha.

La primera desigualdad de [408, (4)] se usa quitando $T_k$ de ambos miembros. Detallamos este punto. Para cada $i$ remuestreamos sólo las $9r$ filas y exigimos la regularidad conjunta para la raíz reducida y su copia. Como $r\ll m$, la banda no toca las últimas $\lfloor m/2\rfloor$ filas. Se conservan los cortes exteriores al sustituir los tramos interiores por óptimos de la copia. La variación del libre y el costo de sustitución son $\le K a$ por la duración en [08, (2)] y la comparación en [408, §3] en ambos sentidos. En la copia se conserva el par exigido a déficit $\le K'a$ si $d_0=1$. Para los cortes que tenía el prefijo con omisión se obtiene en la copia la lista de pares de celdas de ancho $w_r$ de [408, §3], de tamaño $\le K\ell^{2\delta}$ usando [119, (3)] a ancho $w_r\ell^\delta$, para todo $\delta>0$ suficientemente pequeño. Truncamos la lista a esa cantidad y retiramos las regularidades. El par de cadenas y la lista de esa copia se piden sin consultar la banda original. En ésta se necesita una omisión a déficit local $\le\ell^\zeta$ en algún par de la lista. Por independencia y [341, (2)] el precio adicional tras la unión es a lo sumo $C_\delta\ell^{-1+4\zeta+4\delta}$. En la copia el par cuesta $K(a/s_m)^4$ por [130, (1)], si se pide. Al sumar en $S$ y tomar $\delta,\zeta$ suficientemente pequeños se obtiene (3). Se aplicó el argumento sólo después de quitar el selector y la condición sobre la brecha en favor de las existencias en la raíz reducida. $\square$
