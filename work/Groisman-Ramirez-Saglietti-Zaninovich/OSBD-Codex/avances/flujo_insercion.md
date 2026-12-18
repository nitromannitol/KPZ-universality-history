# El área media de una inserción y dos marcas vecinas que intercambian el orden

**Resultado parcial bajo (CU).** Esta nota estudia el primer momento de las áreas de [objetivo.md](objetivo.md) §25.4. La respuesta media al insertar una marca se propaga como una distribución de masa que cruza sucesivamente las filas. El flujo a través de cada corte se obtiene invirtiendo dos marcas iniciales en filas vecinas. Esto da un tiempo de paso en distribución, sin afirmar tal representación para la respuesta condicionada en la entrada ni para su segundo momento.

## 1. Una ecuación de conservación

Se usan alturas estacionarias ordinarias en incrementos a pendiente $r$ en un compacto ampliable en el intervalo de (CU), $c=v'(r)$, $v=v(r)$. Denotamos por $\Phi_i$ la marca de $i$ y por $H_m(s;h)$ la altura en $(m,s)$ desde una entrada $h$ con los relojes posteriores elegidos una sola vez para todas las entradas. La entrada $h$ de las expresiones de abajo tiene ley de gradientes estacionaria, independiente de los relojes futuros. Con $m\ge0$ definimos
$$
\begin{aligned}
 a_m(s)&=\mathbb E[H_m(s;\Phi_0h)-H_m(s;h)],\\
 b_m(s)&=\mathbb E[H_m(s;\Phi_0\Phi_{-1}h)
                         -H_m(s;\Phi_{-1}\Phi_0h)] .
\end{aligned}
$$
Usamos composición de derecha a izquierda. Ambos son no negativos. En el segundo caso las entradas difieren sólo en cero, y actualizar ese sitio después de actualizar $-1$ permite utilizar la nueva altura del vecino. La ventaja es a lo sumo $f(\eta_{-1})$, donde $\eta_i=h_{i-1}-h_i$ y $f(x)=1+x^+$. Así $a_m,b_m\le v$ por contracción del máximo. Con $b_{-1}=0$,
$$
 \boxed{\displaystyle
 a_m'(s)=b_{m-1}(s)-b_m(s),\qquad
 a_m(0)=v\mathbf1_{\{m=0\}},\qquad
 \sum_{m\ge0}a_m(s)=v .}
\tag{FlujoInsercion}
$$
En cero la derivada es por la derecha.

**Prueba.** Para $u>0$, sea $\Gamma_u$ la evolución durante $u$ con relojes independientes de los de $H_m$. Por estacionariedad de los gradientes y cancelación de las constantes comunes,
$$
 a_m(s+u)-a_m(s)
 =\mathbb E[H_m(s;\Gamma_u\Phi_0h)-H_m(s;\Phi_0\Gamma_u h)] .
$$
Si no hay marcas en las filas $-1,0,1$ durante $u$, la diferencia es cero. Si hay exactamente una y está en $-1$, al dividir por $u$ la contribución tiende a $-b_m(s)$. En $1$ tiende a $b_{m-1}(s)$ por traslación, con cero para $m=0$, y en la propia fila la diferencia es nula.

Precisamos los pasos al límite. A número y fila fijos de las marcas de esas tres filas se pueden acoplar sus posiciones por ordenación de uniformes y reescalado a $u$. En las demás filas mantenemos unos mismos relojes. El valor a tiempo $s$ del destino fijo sólo necesita una cantidad finita aleatoria de sitios de la entrada por el cono. En todos esos sitios fuera de las tres filas indicadas no hay ninguna marca de la losa de duración $u$ para $u$ suficientemente pequeño, casi seguramente. Lo mismo se exige en $-2$. La convergencia al intercambio de dos marcas es entonces puntual en el caso de una sola marca sorteada.

Para la dominación usamos la suma de $f(\eta_0(h))$ y $f(\eta_0(\Gamma_u h))$ comparando ambas expresiones con $H_m(s;\Gamma_u h)$. La segunda cantidad es a lo sumo
$$
 1+(h_{-1}-h_0)^+ +(h_{-2}-h_{-1})^+
   +J_{-2}(0,1]+\#\{\text{marcas de }-1\text{ en }(0,u]\}
$$
para $u\le1$, por la regla de actualización y monotonía temporal. La parte previa al conteo final es integrable e independiente de los tres relojes futuros en cuestión por unilateralidad. Al tener dos o más marcas en las tres filas su costo medio, incluido el conteo, es $O(u^2)$. En particular la diferencia de las $a_m$ es $O(u)$ uniformemente en $s$. La continuidad de $b_m$ se obtiene por la cota de $f(\eta_{-1})$ y continuidad a tiempos deterministas del sitio observado. Esto justifica la derivada y la integración de la ecuación. También se puede usar que $a_m$ es de Lipschitz y la igualdad de derivadas vale casi en todas partes.

La suma hasta $m=n-1$ es $v-\int_0^s b_{n-1}(z)\,dz$. Para $b_{n-1}>0$ en el integrando antes del promedio hace falta una cadena de $n-1$ avances desde cero, independiente de $f(\eta_{-1})$. En particular $b_{n-1}(z)\le v\,\mathbb P(\operatorname{Pois}(z)\ge n-1)$ y se obtiene la suma total al hacer $n\to\infty$.

## 2. El tiempo de paso y la media de las áreas

Escribimos $L_m$ como en [objetivo.md](objetivo.md) §25.4. La torre y Tonelli dan $\mathbb E L_m=\int_0^\infty a_m(s)\,ds$. Cada área tiene media finita por (AreaTandem) a alguna potencia $p_0>2$ de [G] (Pol). Por (FlujoInsercion), $\sum_{m<n}a_m(s)$ es no creciente y pasa de $v$ a cero. En consecuencia $b_{n-1}(s)/v$ es una densidad de probabilidad sobre el semieje positivo. Para $n\ge1$ denotemos por $T_n$ una variable con esa densidad y sea $T_0=0$. Se pueden elegir los $T_n$ no decrecientes usando un cuantil común, pues
$$
 \mathbb P(T_n>s)=v^{-1}\sum_{m<n} a_m(s).
$$
Con esta elección
$$
 \boxed{\displaystyle
 a_m(s)=v\,\mathbb P(T_m\le s<T_{m+1}),\qquad
 \mathbb E L_m=v\mathbb E[T_{m+1}-T_m] .}
\tag{PasoInsercion}
$$
El acoplamiento por cuantiles no identifica estas variables con los dos cortes de [reinicio_ancestral.md](reinicio_ancestral.md) §6 ni con una etiqueta particular de la dinámica.


### 2.1. Una cota de flujo con un sitio de referencia

Para pasar de una probabilidad de excursión a la **suma de las ganancias de todas las marcas lejanas** usaremos la estacionariedad del perfil inicial. Por traslación espacial observamos el destino $(0,s)$ y permitimos marcas de prueba en cada fila $i=-m$. Fijamos los relojes posteriores al tiempo cero, en particular la máscara $b_i=H_{0,s}(i,0)$. Casi seguramente sólo finitos $b_i$ son finitos, por el cono. Ponemos
$$
 M=\max_i(h_i+b_i),\qquad M_I=\max_{i\in I}(h_i+b_i),\qquad
 p_i=M(\Phi_i h)-M(h).
$$
Aquí $I$ es cualquier conjunto de filas determinista dados los relojes de la máscara. Si en $I$ no hay acceso, sus $p_i$ son nulos. Escribiendo $\mathbb E_h$ para el promedio del perfil ordinario de entrada dado $b$, para todo $j\notin I$ de acceso finito se tiene
$$
 \boxed{\displaystyle
 \mathbb E_h\sum_i p_i=v,\qquad
 \mathbb E_h\sum_{i\in I} p_i
 \le\mathbb E_h\!\left[f(\eta_j)\mathbf1_{\{M_I>h_j+b_j\}}\right].}
\tag{ReferenciaInsercion}
$$
En efecto el promedio del generador directo aplicado a $M-h_j$ es cero por estacionariedad y la suma de los incrementos de $h_j$ da $v$. Esta primera identidad sigue siendo válida aunque $b_j=-\infty$ porque no se usa su valor. Para la segunda aplicamos el mismo argumento a
$$
 (M_I-h_j-b_j)^+ .
$$
En cada marca de $i\in I$ su incremento es al menos $p_i$. En efecto, si el candidato del sitio actualizado sube de $u$ a $u'$, entonces $p_i=(u'-M)^+$ y el incremento de la función es $(u'-\max(M_I,h_j+b_j))^+$. En la marca de $j$ la disminución es a lo sumo $f(\eta_j)$ por la indicadora indicada, y el resto de las contribuciones es cero. Ambas funciones estacionarias dependen sólo de un número finito de gradientes y los incrementos tienen primera norma finita, lo que justifica promediar el generador por compensación a máscara fija.

### 2.2. Confinamiento de la masa sin pérdida en la potencia

Para cualquier potencia disponible $2<p\le3$, $\xi=(p+1)/(2p)$ y cada $l<\infty$, se tiene
$$
 \boxed{\displaystyle
 \sum_{m:\ |m-cs|>k s^\xi}a_m(s)\le C_{l,K}\,k^{-l},
 \qquad s\ge1,\quad k\ge1 .}
\tag{TuboInsercion}
$$
Aquí y en lo que sigue sólo se usan filas $m\ge0$. Elegimos $j=-\lfloor cs\rfloor$, $I=\{-m: |m-cs|>k s^\xi\}$. Basta tratar $k$ grande. Si $k s^{\xi-1}>4$, todo sitio de $I$ requiere una cadena de más de $k s^\xi$ avances. Por la primera igualdad de (ReferenciaInsercion) el costo es a lo sumo $v$ por la probabilidad de esa cadena, suficiente por la cola de Poisson. Si $k s^{\xi-1}\le4$, podemos pagar del mismo modo la excepción de falta de acceso en $j$, de probabilidad exponencial en $s$. Bastará entonces
$$
 \mathbb P\{M_I>h_j+b_j,\ b_j>-\infty\}\le C_{l,K} k^{-l}
\tag{LejosInsercion}
$$
para $l$ arbitrariamente grande, por Cauchy–Schwarz en la segunda cota de (ReferenciaInsercion).

Damos los detalles de la comparación. Sea $d=\gamma k s^{\xi-1}$ con $\gamma>0$ fijo suficientemente pequeño para quedar en la ampliación y absorber el resto cuadrático de (CU). Por [F] (DosC) en $r\pm d$ con tolerancia $\gamma k^2s^{1/p}/8$, excepto con probabilidad menor que toda potencia inversa de $k$, para todo $m$ simultáneamente,
$$
 b_{-m}+rm\le sv+\frac{\gamma k^2s^{1/p}}4-d|m-cs|.
$$
Aquí se usa $2\xi-1=1/p$ y, en la notación de (DosC), $s(k s^{\xi-1})^{2p/(p-1)}=k^{2p/(p-1)}$. Cuando $k s^{\xi-1}$ exceda el rango del parámetro pequeño de (DosC), se toma allí el parámetro $d$ y se ajusta la tolerancia fija por el factor correspondiente. Para $j$, el puente característico con redondeo de [F] (Pu) y (ParPu) a la potencia disponible da, en acceso y salvo error $C_{l,K}k^{-l}$,
$$
 b_j-rj\ge sv-\gamma k^2s^{1/p}/8.
$$
La reducción de (Pu) a esta potencia se obtiene con corte $b_*\asymp s^{-1/p}$ y $M_*\asymp b_*^{p-3}$ en (SupPu), eligiendo pequeña la constante multiplicativa del corte.

Por [F] (EspP) y subdivisión diádica, en el radio $2^{a+1}k s^\xi+2$ alrededor de $j$, la máxima desviación de $h_i+ri$ respecto de $h_j+rj$ tiene norma de cualquier orden fijo $l'$ suficientemente grande a lo sumo $C_{l'}(2^a k)^{2/(p+1)}s^{1/p}$. Por Markov y suma sobre $a\ge0$ se absorbe en $\gamma 2^a k^2s^{1/p}/4$ en todas las coronas, excepto con probabilidad $C_{l,K}k^{-l}$ al tomar $l'$ grande. En la corona $2^a k s^\xi<|m-cs|\le2^{a+1}k s^\xi$ el descuento $d|m-cs|$ es al menos $\gamma 2^a k^2s^{1/p}$. Esto prueba (LejosInsercion) y por tanto (TuboInsercion).

Para todo orden de momento fijo $q\ge1$ obtenemos en particular
$$
 \boxed{\displaystyle
 \|T_n-n/c\|_q\le C_{q,K}\,n^\xi,\qquad
 \sum_{m=0}^{n-1}\mathbb E L_m=\frac vc\,n+O_K(n^\xi) .}
\tag{MediaInsercion}
$$
Para $s\ge1$ con $|n-cs|\ge 2s^\xi$, basta aplicar (TuboInsercion) con $k=|n-cs|/(2s^\xi)$ en la identidad de la cola de $T_n$. Si $cs>n$ se acota $\mathbb P(T_n>s)$ y para $cs<n$ se acota $\mathbb P(T_n\le s)$. En $s<1$ y $n$ grande se aplica directamente el cono para esta última probabilidad, pues tener alguna marca de ganancia positiva en posiciones $-m$ con $m\ge n$ exige la cadena hasta el destino y se usa (ReferenciaInsercion). Al tomar $s=n/c\pm z n^\xi$, $z$ grande, se tiene $|n-cs|/(2s^\xi)\ge c_1 z^{1-\xi}$ siempre que $s>0$. La cota del cono para $s<1$ también supera cualquier potencia inversa de $z$ en este rango. Por integración se concluye la primera afirmación y por (PasoInsercion) la segunda.

## 3. Un control logarítmico de cada primera media por borrado

También se tiene uniformemente
$$
 \boxed{\displaystyle \mathbb E L_m\le C_K \log(2+m).}
\tag{BorrarInsercion}
$$
Basta $0\le s\le S=C_K'(1+m)$ con $C_K'$ grande. En el resto, $a_m(s)$ es menor que toda potencia inversa de $s$ por el mismo argumento de §2 con $F=f(\eta_0)$. Para el lapso acotado por $S$ fijamos el destino $(m,0)$. Por traslación temporal y la identidad de inserción de Poisson,
$$
 \int_0^S a_m(s)\,ds
 = \mathbb E\sum_{w\in N_0\cap[-S,0]}
   \big(h_m(0)-h_m^{\setminus w}(0)\big)
$$
donde en cada término se borra sólo esa marca manteniendo fijo el perfil ordinario al inicio de la losa. Si la pérdida es positiva, toda trayectoria ganadora en el ambiente original desde el perfil de $-S$ tiene que haber cobrado la marca. Escogemos una sola trayectoria con desempate por el predecesor para todas las pruebas de borrado. Las marcas pagadas se encuentran en el tramo de su paso por cero. Si allí se cobraba sin avanzar, el mismo camino sigue disponible al retirar la marca y la pérdida es a lo sumo uno. En la única entrada posible desde la izquierda la pérdida es a lo sumo $f(\eta_0(w-))$ por contracción. Si la trayectoria iniciaba en cero puede carecer de tal entrada.

La porción de permanencia en cero no puede contener otro reinicio en su interior pues en cualquier reinicio la trayectoria elegida habría llegado desde $-1$. La probabilidad de que un intervalo determinista de longitud $z\ge1$ no contenga reinicios se acota por $Ce^{-az}$. En efecto, en tal caso la corriente en cero coincide con el número de marcas de esa fila. Se usa [G] (LinQ), la cota inferior $v>1$ y la cola de Poisson. Por unión sobre inicios enteros de intervalos, la probabilidad de que en $[-S,0]$ haya algún tramo sin reinicios de largo mayor que $z$ es $\le C(1+S)e^{-a'z}$, ajustando las constantes. Si la permanencia dura a lo sumo $z$, el número de marcas en ella supera $4z+4$ con probabilidad a lo sumo $C(1+S)e^{-a''z}$ por la misma unión y la cola de Poisson. Finalmente por compensación y [F] (EspD),
$$
 \mathbb P\left\{\max_{w\in N_0\cap[-S,0]} f(\eta_0(w-))>z\right\}
 \le CS e^{-a'''z}.
$$
Se toma cero para el máximo vacío. Integrando los tres mayorantes truncados a uno resulta (BorrarInsercion).

En consecuencia $\mathbb E P_m\ge1$ por [reinicio_ancestral.md](reinicio_ancestral.md) (ReinicioArea), y las primeras medias de $L_m$ no tienen crecimiento de potencia, incluso antes del promedio en el índice. El criterio (AreaTandem) exige controlar el producto de dos duraciones con la misma entrada y futuros independientes. En la prueba de (BorrarInsercion) el uso de una sola trayectoria para todos los borrados depende de que el futuro completo hasta el destino sea común.

