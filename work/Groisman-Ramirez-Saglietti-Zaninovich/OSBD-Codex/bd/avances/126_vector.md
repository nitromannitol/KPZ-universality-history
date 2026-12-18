# 126 · Respuesta de una pareja frente al vector de alturas

15 de diciembre de 2026, versión 1. BD bilateral clásico, adhesión lateral, Poisson independientes de tasa uno en la recta entera. Usamos 001 v2 §§1–4, 007 v2 §§1–3, 013 v2 §1, 085 v1 §§1–3 y 6, 086 v1 §§2 y 13, 102 v1 §§1–5, 104 v1 §§1–3, 105 v1 §1 y 106 v1 §§1–3. Desarrollamos la propuesta (B42)–(B48) de revisiones/curvatura_browniana.md §16 del 15 de diciembre y las precisiones de revisiones/control_vector.md.

## 1. La identidad que se busca

Tomamos el equilibrio minimizante de pendiente $r$ con los relojes futuros independientes del perfil en cada corte determinista. Los gradientes tienen media $r$, la altura tiene pendiente media $-r$. Usamos las alturas a fecha cero con ancla $h_0(0)=0$. Las constantes son uniformes en un compacto interior $K$ de pendientes, que puede incluir cero.

Sean $x_1<\cdots<x_m$ enteros en $[-n^2,n^2]$, $n\ge2$. Dividimos el conjunto de índices en dos intervalos no vacíos $A,B$ de izquierda a derecha, separados en la recta física por una distancia al menos $n^{4/5}$. Definimos
$$
 \mathbf b=\mathbf1_B,\qquad D_B=\sum_{\beta\in B}\partial_\beta,\qquad
 X_\lambda=h_{x_\lambda}(0),\qquad
 Y_\lambda=h_{x_\lambda+b_\lambda}(0)+r b_\lambda .
$$
Ahora $X,Y$ son vectores. Para cada $\alpha\in A$, $\beta\in B$ construiremos una medida positiva finita $\nu_{\alpha\beta}$ que en su definición usa sólo esas dos etiquetas sin premios, y un vector $\widehat X$ sobre esa medida. Para $g$ lisa, invariante por adición de una constante a todas las coordenadas y de derivadas acotadas de órdenes uno y dos se tiene
$$
 \begin{aligned}
 \mathbb E[g(Y)-g(X)]={}&
     -\sum_{\alpha\in A,\ \beta\in B}
              \int\partial_\alpha\partial_\beta g(\widehat X)
                                        \,d\nu_{\alpha\beta}\\
     &-r^2\int_0^1 s\,\mathbb E D_B^2g(X+sr\mathbf b)\,ds .
 \end{aligned}
 \tag{920}
$$
El segundo término es exacto e incluye el signo de la corrección de (747). Más aún, para $\psi$ acotada, Lipschitz en la norma uniforme e invariante por suma común,
$$
 \left|\int\psi(\widehat X)\,d\nu_{\alpha\beta}
                  -M_\infty(r)\mathbb E\psi(X)\right|
  \le C_K n^{-d}\left(\|\psi\|_\infty+
                          \sqrt n\,\operatorname{Lip}_\infty\psi\right)
 \tag{921}
$$
para $0<d<1/6$ menor que los exponentes de (763) y (772). La cota es uniforme en $m$, los sitios y la pareja, con datos deterministas. Así una comparación de masas para dos sitios permite ensayar funciones de un número creciente de alturas.

## 2. Premios como variables de integración

Sea $\Phi(w)=\max_i w_i$. Para $a\in\mathbb R^m$ damos los premios físicos $a_i$ a los destinos. Al precio relativo $z$ se descuenta además $z$ del grupo derecho. Escribimos $I(a)$ para el miembro izquierdo de (744) con estos premios y $z=-r$, usando (755) **antes** de cualquier prueba dependiente del perfil, sin aplicar el recorte de (756). En distribuciones en $a$,
$$
 \mathbb E[\Phi(Y+a)-\Phi(X+a)]
    =I(a)-r^2\int_0^1 s\,\mathbb E D_B^2\Phi(X+a+sr\mathbf b)\,ds .
 \tag{922}
$$

Justifiquemos los precios reales. Con $a$ fijo se aplica la prueba de (744) de 102 §§1–3 para casi todo $z$. Se omiten los valores $a_\beta-a_\alpha+\mathbb Z$ para las parejas cruzadas, pues los núcleos son enteros. El adjunto de una marca conmuta con el máximo con premios y las cotas de cono y de gradientes a horizonte finito siguen integrables. En la prueba de alineación se usan las lecturas **individuales sin premios**. Una fila a déficit $\le4V$ del máximo de un grupo está a ese déficit o menos de una lectura individual, descontando el premio del destino que realiza la oferta de la fila. Así se conserva la conclusión $Q_i-P_i=G-F$ en todas las filas próximas, con $F,G,P,Q$ de 102. La integralidad de los gradientes se usa para la escalera y la comparación con una segunda entrada en los destinos individuales sin premios. Al reanclar, el error de un máximo se domina por la norma uniforme del error de las lecturas sin premios. Esto da (745) y los dos errores integrados de 102 §3, de modo que el paso a edad infinita por monotonía vale sin cambios. No se necesita una cota de masa uniforme para grupos con premios reales.

Ambos lados de (744) dependen de $a,z$ sólo por $a-z\mathbf b$. Por Fubini en esas variables y $z$, la igualdad al precio fijado $-r$ vale para casi todo $a$. Las igualdades de oferta de dos etiquetas de un mismo grupo se pueden excluir al mismo tiempo por hiperplanos. El valor es
$$
 I(a)=\mathbb E[\Phi(Y+a)-\Phi(X+a+r\mathbf b)]
                       +r\,\mathbb E D_B\Phi(X+a+r\mathbf b).
$$
Es localmente integrable, pues la diferencia cuesta como máximo el mayor módulo de los gradientes correspondientes y la derivada vale cero o uno. Para $f(s)=\Phi(X+a+sr\mathbf b)$ se tiene $f(1)-f(0)-f'(1)=-\int_0^1 s f''(s)\,ds$ tras integrar contra una prueba lisa compacta de $a$. Esto da (922) para los dos signos de $r$.

## 3. La medida de dos etiquetas

A corte $u<0$ sin marca sea $H_i=h_i(u)$ y $K_i^\lambda$ el núcleo de $i$ al sitio $x_\lambda$ en el futuro estricto. Usamos $-\infty$ donde falta acceso. Con el mismo anclaje en todo el ambiente se tiene $X_\lambda=\max_i(H_i+K_i^\lambda)$. En la pareja $\alpha,\beta$ usamos las listas $K_i^\alpha,K_i^\beta-t$ con $t$ real. Se excluyen precios de empate. Sólo hay contribución si hay interfaz estricta entre la última izquierda $k$ y la primera derecha $j=k+1$. Pongamos
$$
   e=K_k^\alpha,\quad f=K_j^\beta-t,\quad b=-\mathbf1_{\{e>f\}},
   \quad \bar h_i=H_{i+b},\quad c_i=\bar h_{i+\mathbf1_{\{i\ge j\}}}.
$$
Ambos $e,f$ son finitos. Así $R=\max_i(c_i+\max(K_i^\alpha,K_i^\beta-t))$ es el máximo de (554) tras reorientar. $R_{\ne o}$ suprime la fila $o$, y $R_{\ne\varnothing}=R$. Para $x=\bar h_k,y=\bar h_j,w=\bar h_{j+1}$ escribimos
$$
 \begin{array}{ll}
 A_0=\max(\bar h_{k-1},x+1)+e, & A'_0=\max(A_0,y+e),\\
 B_0=\max(w+1,\bar h_{j+2})+f,& B'_0=\max(B_0,y+f).
 \end{array}
$$
Para cada uno de los dos términos de la densidad de (554) usamos un nivel $\rho$ en el intervalo $\max(R_{\ne o},L_0)<\rho<U_0$ de la tabla
$$
 \begin{array}{cc|ccc}
 &\text{término}&o&L_0&U_0\\ \hline
 e>f&1&j&A'_0&w+f\\
 e>f&2&\varnothing&B_0&y+f\\
 f>e&1&k&B'_0&x+e\\
 f>e&2&\varnothing&A_0&y+e .
 \end{array}
$$
La medida $\nu_{\alpha\beta}$ toma la ley ordinaria del ambiente, $du$ en $u<0$, suma en $k$ y los dos términos, y $dt\,d\rho$ sobre estas condiciones. Por (755) y (749) tiene masa $\le C_K$.

Para cada punto de esta medida calculamos
$$
 \begin{aligned}
 U_\lambda&=\max\left\{K_k^\lambda-e,K_j^\lambda-f,
              \max_{i\le k,\ i\ne o}(c_i+K_i^\lambda)-\rho\right\},
                       &&\lambda\in A,\\
 V_\lambda&=\max\left\{K_k^\lambda-e,K_j^\lambda-f,
              \max_{i\ge j,\ i\ne o}(c_i+K_i^\lambda)-\rho\right\},
                       &&\lambda\in B,\\
 \widehat X_\lambda &=
    \begin{cases}X_\alpha+U_\lambda,&\lambda\in A,\\
                  X_\alpha+r+V_\lambda,&\lambda\in B .
     \end{cases}
 \end{aligned}
 \tag{923}
$$
Se tiene $U_\alpha=0$ y $V_\beta=t$ por las preferencias en $k,j$ y la condición sobre $\rho$. La finitud de todas las coordenadas se verifica en §5.

## 4. Recuperación del vector

La descomposición clave, aún en distribuciones en $a$, es
$$
        I(a)=-\sum_{\alpha\in A,\ \beta\in B}
                \int\partial_\alpha\partial_\beta
                       \Phi(\widehat X+a)\,d\nu_{\alpha\beta}.
 \tag{924}
$$
En efecto para $\alpha\ne\beta$ se deriva primero el máximo en $\alpha$ y luego el indicador de que gana $\alpha$ en la variable $\beta$, dando
$$
 -\partial_\alpha\partial_\beta\Phi(w)
        =\delta(w_\alpha-w_\beta)
            \prod_{\lambda\notin\{\alpha,\beta\}}
                       \mathbf1_{\{w_\lambda\le w_\alpha\}} .
$$
Con $w=\widehat X+a$ la igualdad exigida es $t=-r+a_\alpha-a_\beta$.

En un pago de los dos grupos de §2 tomamos la etiqueta $\alpha$ que realiza el futuro izquierdo en $k$ y la $\beta$ del futuro derecho en $j$. Son únicas para casi todo $a$. Restamos $a_\alpha$ de todas las ofertas y del nivel. La pareja sola tiene entonces las listas de §3 con el $t$ indicado y la misma interfaz. Se conservan $e,f$ en estas unidades, la orientación y los extremos locales de la tabla. El máximo con omisión de fila sólo puede bajar al pasar a la pareja. De este modo se obtiene un nivel que se paga en la medida de §3.

Recíprocamente, a partir de ese pago, para mantener las dos etiquetas elegidas y la contribución de los grupos hay que imponer exactamente las siguientes restricciones.

* Para todas las etiquetas, las ofertas de futuro adicionales, con sus premios menos $a_\alpha$ y sumando $r$ a la derecha, no superan $e,f$ en $k,j$, respectivamente. Esto fija las dos clases en esas filas y por cruce las de todas las demás filas con acceso. Puede haber filas vacías.
* En las filas $i\le k$ con $i\ne o$ las ofertas de la izquierda con sus alturas $c_i$ deben quedar por debajo de $\rho$. Para $i\ge j$ con $i\ne o$ se exige lo mismo a la derecha. Son las condiciones para el máximo con la omisión prescrita.

Por (923) las restricciones son $a_\lambda-a_\alpha+U_\lambda\le0$ a izquierda y $a_\lambda-a_\alpha+r+V_\lambda\le0$ a derecha. Son justo las comparaciones del producto de indicadores. Las fronteras en nivel y los hiperplanos de empate se pueden quitar al integrar. Se han elegido los ganadores del futuro en dos filas, sin suponer que sean ganadores en las lecturas terminales.

Contra una prueba no negativa compacta se cambia $a_\beta$ por $t$, desplazando también el nivel en $-a_\alpha$, con jacobiano absoluto uno. Tonelli da (924). La integral con la delta se acota por la norma uniforme de la prueba, el volumen de la proyección del soporte en las coordenadas distintas de $\beta$ y la masa de la medida. Por ello valen también pruebas con signo.

Para extraer (920) aplicamos a (922) con (924) el operador
$$
             (-1)^{m-1}\partial_1\cdots\partial_m .
$$
Sobre $\Phi(w)$ su valor es $\prod_{i=2}^m\delta(w_i-w_1)$, por la misma derivación de indicadores. Tomemos primero $g$ de soporte compacto en las diferencias y una función lisa compacta $\omega$ de integral uno en la recta. Contra la prueba $g(-a)\omega(a_1)$, el resultado del operador sobre $\Phi(z+a)$ es
$$
              \int_{\mathbb R}g(z-t\mathbf1)\omega(t-z_1)\,dt=g(z).
$$
Las derivadas adicionales en $a$ son las mismas en $z$ y se pueden tomar después de integrar. Las derivadas de las deltas contra la prueba compacta quedan acotadas uniformemente en $z$ para $m$ fijo, lo que justifica integrar en el ambiente. Se obtiene (920). El número $m$ de derivadas distribucionales interviene **sólo en la identidad exacta**.

Para levantar la restricción de soporte multiplicamos $g(w)$ por una función lisa compacta de $((w_i-w_1)/R)_{i=2}^m$ igual a uno cerca del origen. Para $R\ge1$ las derivadas hasta orden dos del producto, de órdenes positivos, quedan uniformemente acotadas a $m$ fijo por el crecimiento a lo sumo lineal de $g$ en las diferencias. Bastan la primera norma de $X,Y$ y las masas finitas para la convergencia dominada.

## 5. Comparación con las alturas sin modificar

Sea $V$ dos más el máximo de los módulos de los gradientes en el corte sobre las filas viables hacia cualquiera de los destinos y sus vecinas a distancia hasta siete. Por los conos es finito casi seguramente. Sobre cada $\nu_{\alpha\beta}$,
$$
               \|\widehat X-X\|_\infty\le C_K V .
 \tag{925}
$$
En efecto $R$ está a distancia $\le V$ de $\max(X_\alpha,X_\beta-t)$, pues $|c_i-H_i|\le V$ en cada fila viable. Por (555) las dos ofertas centrales distan $O(V)$ de $R$. El primer intervalo positivo de cada orientación termina en $R$ y mide $O(V)$. El segundo comienza por encima o en $R$ y su extremo superior está a distancia $O(V)$ de $R$, por los gradientes y (555). Cada oferta ordinaria central queda por debajo del máximo de su etiqueta. Por tanto
$$
 |\rho-X_\alpha|+|\rho+t-X_\beta|
     +|H_k+e-X_\alpha|+|H_j+f-X_\alpha|\le C V .
 \tag{926}
$$
En (923) esto da la cota superior término a término.

A izquierda, las ofertas desde $i\le k$ están cubiertas con error $O(V)$ por el tercer término de $U_\lambda$, o por el primero si se omitió $k$. Para $i\ge j$ con acceso a $x_\lambda$, intercambiando las continuaciones con una ruta de $j$ a $x_\beta>x_\lambda$ se tiene
$$
 H_i+K_i^\lambda\le X_\beta+K_j^\lambda-K_j^\beta
                    \le X_\alpha+K_j^\lambda-f+C V .
$$
En particular los núcleos que se usaron son finitos. A derecha se cubren las ofertas de $i\ge j$ por el tercer término de $V_\lambda$ o el segundo si se omitió $j$. Desde $i\le k$ se cruza con la ruta de $k$ a $x_\alpha<x_\lambda$ y se obtiene
$$
 H_i+K_i^\lambda\le X_\alpha+K_k^\lambda-K_k^\alpha
                   \le\widehat X_\lambda+|r| .
$$
En los cruces se admite coincidencia del origen. Esto prueba la cota inferior y la finitud porque cada destino admite la ruta vertical.

## 6. Comparación bajo las dos medidas con marca

Normalizamos $\|\psi\|_\infty+\sqrt n\,\operatorname{Lip}_\infty\psi\le1$. Usamos (757) para la pareja de **sitios simples con premios cero**. Fuera del volumen de 102 §5 la masa de $\nu_{\alpha\beta}$ es $O(n^{-4})$ por (755), (746) y el recorte espacial allí demostrado. En el volumen, a corte fijo, $\mathbb P(V>v)\le C n^C e^{-cv}$ por (72), los conos hacia los $\le2n^2+1$ destinos y su independencia de los gradientes del pasado. A $u,k$ fijos integrar en $t,\rho$ cuesta $\le C V^2$, pues (555) exige $|e-f|\le C V$ y acota las dos longitudes. Por tanto en el volumen polinómico se puede imponer $V\le C_0\log n$ con pérdida $O(n^{-4})$. En esta parte se satisface (756) por (926), para $n$ grande. Cambiamos $\widehat X$ a $X$ por (925) y retiramos la restricción adicional sobre $V$, con lo cual
$$
 \int\psi(\widehat X)\,d\nu_{\alpha\beta}
  =(\mathsf M-\mathsf P)(\psi(X))
                      +O_K((\log n)/\sqrt n).
$$
La orientación ya estaba fijada en la definición de $\nu_{\alpha\beta}$. No se ha trasladado una ley condicionada por la prueba.

En el estado exterior de índice cero de 104 suprimimos las marcas de toda la recta durante la losa del recinto, de duración $4S\asymp n^{1/3}$. Llevamos el perfil inferior por espera hasta la cara superior y usamos el futuro conocido desde allí, con cualquier constante de anclaje. Como en 106 §2, el error en la prueba es $O(n^{-1/6})$ en ambas medidas. En detalle, para **todas** las celdas y sitios terminales, los conos en la cara superior están en una caja polinómica salvo error menor que toda potencia inversa por (562). Durante la losa la ganancia en cada columna de esa caja es $\le C S$ con el mismo tipo de excepción, por (562) y (72) en el perfil inferior. Se hacen las uniones polinómicas antes de escoger la celda, y las densidades en el volumen son $\le C(1+\log^3 n)^2$. La contracción del máximo da la cota simultánea $C S$ para el vector de lecturas con ancla común, de donde la afirmación.

Aplicando la segunda desigualdad de (763) al estado exterior y volviendo a las lecturas originales se obtiene
$$
    (\mathsf M-\mathsf P)(\psi(X))
           =(\lambda-1)\mathsf P(\psi(X))+O(n^{-d}).
$$
Para $\mathsf P$ insertamos la marca de separación. En el recorte de gradientes de 102 §5, la altura de la columna de la marca cambia en $\le C\log n$ y el futuro común lo propaga a todos los destinos con la misma cota, a ancla común. La pérdida por recortes es $O(n^{-4})$. Por Mecke y la unicidad de la separación en la imagen,
$$
   \mathsf P(\psi(X))=\mathbb E\psi(X)+O((\log n)/\sqrt n).
$$
Finalmente $\lambda-1=M_\infty(r)+O(n^{-d})$ por (757) y (772). Queda (921), que también admite traslaciones deterministas arbitrarias del argumento de $\psi$ sin coste.
