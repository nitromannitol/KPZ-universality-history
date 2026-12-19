# Revisión adversarial del conteo con duración canónica

**13 de diciembre de 2026.** Revisé [18](18_conteo_con_duracion.md), SHA256 d20767db894e5dc4da47b8e515e44122e29db8bf95c1346ac5f1748226a0464e. Las referencias sin prefijo corresponden a esa versión.

**Dictamen favorable para (1) hasta $C\ell^6$.** La restricción de la fibra antes de la desigualdad de Poincaré, la proyección a las aristas, la corrección de primer orden y la ganancia de $n$ en (6) resisten la revisión. Conviene precisar en [18, §4] que para la primera cota $A_{h-1}+C_h\ge L-KD$ se usa [05, (10)] en **tamaño $n_0$**, independientemente del $n$ del tubo ensayado. La desigualdad de (10) escrita sólo a tamaño $n$ grande daría ahí $KD\sqrt n$. En §4 verifico la lectura que da $KD$.

**Aporte adicional para segunda lectura.** En §6 obtengo otro factor $\sqrt n$ en la probabilidad del testigo de tubo malo usando una malla de niveles además de la temporal. Con el cuarto momento de la lista, el mismo argumento da (1) con $K\sqrt q$ hasta **cualquier altura polinómica de grado fijo**. El dictamen para la versión de [18] citada no necesita esta extensión.

Trabajo con relojes Poisson de tasa uno independientes por filas en la caja determinista de duración $M\lambda$, $\lambda/\ell$ en un compacto positivo. El intervalo $J$ también es determinista, con $|J|\ge M/2$ y los dos márgenes $\ge c_0M$. Las esperanzas se toman en la ley ordinaria de la caja. Uso las entradas locales de [05, §§1–5], [07, §§1, 3, 6], [08, §§1, 2, 4, 5] y el mecanismo de [12, §2, (7)]. Tomo de [revisión de 05, §§1–3](revision_05.md) la comprobación de la ley inversa y la comparación de torres con paredes fijas.

## 1. Signo y tamaño de la corrección

Sea $m=|J|$, $\Delta=V_J-\lambda m$. En el evento regular, los desplazamientos positivos recorren las filas en orden. Cada borde de $J$ corta a lo sumo un salto positivo. Los saltos nulos cuentan una marca por llegada y por predecesor en la misma fila. Las omisiones iniciales, terminales y las longitudes de salto quedan acotadas por $n_0$ como en [05, §1] usando [08, (2)]. Resulta
$$
 Y_J=N_J-2pm+p^2(m+L_J)+O(K),
$$
donde $L_J$ es el libre de las filas de $J$ entre los dos tiempos canónicos. La restricción lo alcanza por sustitución. Para estos extremos escogidos se usa la regularidad **simultánea** por encierro entre tiempos enteros en [08, §§1–2]. En particular $|\Delta|\le K\lambda M^{2/3}$ y con $g(v,m)=v+2\sqrt{vm}$,
$$
 L_J=g(V_J,m)+O(Ks_M)
     =(\lambda+2D)m+\mu\Delta+O\left(Ks_M+
                             \frac{\Delta^2}{\lambda^{3/2}m}\right).
$$
El término cuadrático es $O(K's_M)$. Como $p^2(1+\lambda+2D)=p$ y
$$
 p'(\lambda)=-\frac{1}{D(1+D)^3}=-p^2\mu,\qquad
 \frac{p^2 s_M}{\sqrt q}\le \lambda^{-1}M^{-1/6},
$$
se obtiene $Y_J=N_J-pm-p'(\lambda)\Delta+O(K\sqrt q)$. Para duración mayor que la nominal el término que se **suma** a $N_J-pm$ es positivo. Los fallos se integran por momentos polinómicos. Si $M\le\ell^3$, $qM^{-1/3}/\sqrt q=M^{1/6}/\sqrt\lambda=O(1)$ y alcanza [revisión de 11, §4](revision_11.md). Para $M$ mayor sólo la cota sobre el término lineal deja de bastar. No se necesita una cota inferior sobre sus fluctuaciones.

## 2. Medida de pivotes, restricción y proyección

Mantengo $h$ como parte del dato exterior en toda desintegración. A tiempo $z$ el perfil pasado y el futuro invertido provienen de palabras independientes. Dadas sus formas máximas los dos patrones de Gelfand–Tsetlin son uniformes por RSK. Con $y_h>0$, el pivote para la inserción en $h$ exige a la derecha $U_j\le V_j+1$ y las condiciones exteriores de [05, (5)]. En el tramo que la inserción eleva, $U_j=0$, por lo que la condición más fuerte allí se satisface por $V_j\ge0$. La medida $\nu_z$ conserva en cada fibra la ley uniforme con esas barreras. Es una medida finita, sin normalizar por la probabilidad del pivote.

La ley inversa, el traslado del test a $f(T_hy,h)$ y [05, (2)–(4)] son los mismos. En particular las fuentes de pesos acotados contra $\nu_z$ tienen densidades dominadas por un múltiplo de la tasa de los saltos de desplazamiento cero, pues cada pivote es tal salto por Mecke. La isometría de la martingala de saltos da el costo $\le Kq$ usando [08, §5] para las omisiones en $J$ ampliado en $n_0$ y los costos $O(p^4)$ y $O(p^2)$ por salto nulo y unitario, respectivamente. La prueba por fila de [08] sólo usa la fibra inicial de [05], lo que evita circularidad. La masa de $\nu_z$ integrada es $\le\mathbb E L\le C M\lambda$.

### Pared fija en $E$

En cada fibra, $E=\{U_{n_0}\ge1\}$ es equivalente a aumentar el piso a $\max(\alpha_j,1)$ desde $j=n_0$ en adelante, con los extremos fijos. En $n=n_0$ el extremo decide. Para una fibra restringida no vacía, en las coordenadas diagonales de [05, §3] el menor recorrido que respeta este piso sólo depende de los datos fijos. Ordenar alturas de pasos horizontales equivale a ordenar los recorridos en las diagonales. Así la nueva restricción es otra barrera fija inferior en esas coordenadas.

En particular, un descenso del camino inferior suprimido en la configuración mayor por esta barrera lo está también en la menor, ya que la altura está entonces en el mínimo permitido y los vecinos preservan el pico. Si la pared impide el movimiento de una curva llevada, la separación dos y el orden entre configuraciones fuerzan igualdad también en la iniciadora en el caso que exige comparar las supresiones. Los extremos siguen fijos. Se mantiene el argumento de deriva y seno de [05, (7)]. En una torre doble permitida se mueve primero la curva libre. El paso intermedio respeta el piso porque cada curva tiene allí o su valor inicial o el final. Sigue valiendo la comparación de energías con congestión universal.

### Normalización y conductancia

En una fibra de masa original $m_F$ y fracción $e_F$ en $E$, la contribución de un peso $b$ centrado en la restringida es $m_F e_F\,\operatorname{Cov}_{F,E}(b,F_f)$, donde $F_f=f(T_hy,h)$. Por Cauchy–Schwarz y [05, (7)], el primer factor al cuadrado suma
$$
 C\sum_F m_F(3+n+X+Y')^2\,\mathbb E_F[{\bf1}_E b^2].
$$
En el segundo se suma sobre aristas simples internas a $E$ con peso $m_F e_F/|F\cap E|=m_F/|F|$. Las fibras vacías contribuyen cero. No se genera un inverso de $e_F$.

El test ignora las aristas de la curva futura. Si se sube $U_i$ una unidad, $U_{i+1}>U_i$. Para $U_i=0$ las imágenes por $T_h$ coinciden. Para $U_i>0$ la superior resulta de aplicar el reloj $h+i$ a la inferior, deteniéndose en la fila siguiente. Por el pivote superior la etiqueta es $h$ y al deshacer ese reloj sigue siendo $h$. La etiqueta y el canal fijan $h,i$. El mapa $T_h$ sobre el patrón inferior conserva entrelazamiento y forma máxima porque el primer incremento positivo posterior $j_0$ ocurre antes de alcanzar el nivel máximo. Fijado $j_0$ se invierte restando una unidad a las primeras partes de $h$ a $h+j_0-1$. No se altera el patrón futuro. En $E$, $1\le j_0\le n_0$, incluso para aristas de una fibra de tamaño $2n$. Sumando imágenes con sus masas ordinarias se recupera a lo sumo $n_0$ veces la conductancia de la arista marcada por Mecke. El segundo factor al cuadrado es $\le C n_0\mathcal E_z(f)$. Optimizar en $f$ da (3).

## 3. Pendientes, herencia y cancelación completa

Para $n_*$ el mayor $2^i n_0\le\sqrt q$ se tiene $n_*\asymp\sqrt q$ porque $M\ge\ell^{1+c}$. El tope de [18] da $\sqrt q/M^{5/12}=M^{1/12}/\sqrt\lambda\le C'$. Todos los niveles desde $h-1$ hasta $h+2n+3$ permanecen interiores. La comparación estacionaria de [05, §4] usa el signo más calibrado en el terminal más alto y el menos en el inferior. Por intercambio de colas encierra la diferencia de libres entre sumas de huecos geométricos de media $1/\delta_\pm$, con $\delta_\pm=(1\pm C\sqrt\Lambda\,i^{-1/4})\sqrt{i/z}$ para el nivel de calibración $i$. Para el futuro se invierten filas y tiempo. En el corredor, al sustituir ambas medias por el verdadero $D=\sqrt\lambda$ el error dividido por $Da_n$ se acota por
$$
 C_A\left(\sqrt n M^{-1/4}
   +\frac{n^{3/2}}{M\sqrt\Lambda}
   +\frac{\sqrt n K}{M^{1/3}\sqrt\Lambda}\right)=O(1).
$$
Esto da [05, (10)] con la misma prueba de colas y comparación de fuentes de [revisión de 05, §4](revision_05.md) para todo el rango, incluido $j=-1$ por la pareja de niveles $h-1,h$. La afirmación es a corte fijo antes de Fubini. El evento $G_{2n}\cap G_n^c$ queda excluido si valen estas estimaciones en ambos tamaños. Las cuerdas de los extremos en índices comunes difieren en $O_A(Da_n)$ y $a_{2n}-a_n\asymp a_n$. Primero se fija $K_1$ para los extremos y luego $K_2$ para las paredes. El volumen de las excepciones es polinómico antes de pagar sus probabilidades, lo que da (4).

En $G_n$ se tiene $X,Y'\asymp nD$. Al retirar las paredes individuales y mantener el orden, la fracción de pares ordenados es $H_n\ge 1/n$ de [05, §5]. El costo en variación total de retirar las paredes es una potencia arbitrariamente pequeña por mezcla de las composiciones uniformes con las separaciones de Dirichlet, concentración de las estadísticas de orden y de los binomiales condicionales. La división por $H_n$ sólo cuesta un polinomio. El orden en el extremo $X\le Y'+1$ se usa bajo la ley de pivotes.

Con $n\ge n_0^3$, sin las paredes y para $0\le j\le n_0$, la probabilidad de los ceros conjuntos es exactamente
$$
 \frac{H_{n-j}}{H_n}
 \prod_{k=1}^j\frac{(n-k)^2}{(n+X-k)(n+Y'-k)} .
$$
Los totales en el cociente son fijos. Integrar $|(\log H_t)'|\le C/t$ da error relativo $O(j/n)$ y sumar los logaritmos individuales cuesta $O(j^2/n)$ respecto de $v^j$. Con $|v-p|\le Cp\sqrt{\Lambda/n}$, las identidades de serie de [18] dan
$$
 |S_n|\le \frac{(v-p)^2}{(1-v)^2}+\frac{Kp^2}{n}+O_A(\ell^{-A})
           \le K' p^2/n .
$$
La cola cuesta potencia arbitraria pues $v\lesssim\ell^{-1}$. Se necesita la serie completa cuando $np$ es grande. En $n<n_0^3$ la cuenta de sólo tres índices de [05, (12)] alcanza porque $np$ es acotado. En $G_n$ la probabilidad de $E^c$ en la ley de la primera composición libre es $\le(C/D)^{n_0}$ para $n>n_0$ y cero en $n=n_0$. El costo del orden y de las paredes conserva el error arbitrario. El tope $|W|\le K$ prueba (5) también para $S_n^E$.

## 4. Volumen de los pivotes y malla temporal

Para $h$ fijo, el pivote implica $A_h+C_h\ge L-1$. Por [08, (2)] una ruta que alcanza esa suma encierra $z$ entre los cruces de $h-1,h$ en el corredor $|z-h\lambda|\le K\lambda M^{2/3}$. Por [05, (10)] para $j=-1$ **con $n=n_0$**, $A_h-A_{h-1}\le D+C_A D a_{n_0}\le KD$. Así el volumen regular de tiempos pivote se domina por
$$
 R_h=\operatorname{Leb}\{z\text{ del corredor}:
                 A_{h-1}(z)+C_h(z)\ge L-KD\}.
$$
A tiempos fijos los fallos de pendientes sólo se descartan en volumen medio por Fubini. No hace falta que (10) sea simultánea en tiempo. Ahora las dos caras son independientes por filas y el máximo de su suma vale $L$.

Para cada entero fijo $k$, $\mathbb E R_h^k\le K_k\lambda^k$. En efecto, en [12, §2, (7)] se usa aquí directamente la prueba con celdas de ancho $\lambda$ y tolerancia $KD$. Se agrupan en piezas de ancho $l=\lambda\lceil\Lambda^b\rceil\ll w_M$. En ternas de piezas de una clase módulo ocho se dejan libres los repartos de saltos de $A_{h-1}$ entre las dos vecinas bajo la representación de listas de [08, §4]. Se mantienen los saltos relativos de cada pieza central y se eleva ésta en $d=\lceil2KD\rceil+2$. El piso se conserva y el logaritmo del cociente binomial en módulo es $\le C d(K_1\sqrt l+d+1)/l$ por [07, (MC3)]. Las potencias de $K,K_1$ se fijan antes de $b$. Fuera de las ternas no se altera nada y cada centro elegido supera el máximo anterior. En la imagen se localiza una de las ternas por un máximo, se retiran las piezas hasta distancia tres de éste y se repite. Para $k$ piezas hay multiplicidad acotada en términos de $k$ y para índices dados la operación es inyectiva en las listas. Esto controla los momentos factoriales de la cuenta por clase. Los fallos cuestan potencia arbitraria usando el tamaño polinómico del corredor. Se obtiene la cota de momentos para $R_h$ y, por Markov y unión sobre $h$, el tope simultáneo $R_h\le\ell^{\alpha'}\lambda$ con fallo arbitrario para cada $\alpha'>0$.

Con las pendientes de (10) a tamaño $n$, un fallo de la pared $\alpha_j$ da brecha de las dos primeras partes $\le H_1=K D\sqrt n$ en el pasado hasta $i=h+j+1$. Un fallo de $\beta_j$ la da en el futuro desde $i=h+j-1$. Si $r=i-h$, los desfases con la suma del pivote son, respectivamente,
$$
 A_h+C_h-(A_i+C_{i+1})=V_{r+1}-U_r,\qquad
 A_h+C_h-(A_{i-1}+C_i)=V_r-U_{r-1}.
$$
Ambos son $\le H_1$ aumentando $K$. Se necesita de nuevo $-1$ para $r=0$. La suma correspondiente $Z_i$ tiene máximo $L$. Se redondea $z$ al paso $n\lambda$ dentro del corredor ampliado. La longitud es $o(w_M)$, y en cada cara la variación centrada por [07, (MC3)] es $O(KD\sqrt n)$. Las tasas opuestas cancelan en $Z_i$ y las dos tasas de la misma cara cancelan en la brecha. El precio de un desvío de tasa $K/s_M$ es $K n\lambda/s_M\le K D\sqrt n$. Se conserva el test con constante mayor. Aquí sí se usa regularidad simultánea antes de seleccionar el instante.

En el punto determinista sólo se retienen la brecha y el techo $Z_i(v)\le Z_i(z_{\rm malla})+H_1$ para todo $v$. La brecha estricta en la punta cuesta $K(H_1/s_M)^3$ por [07, §§3, 6]. Se fijan puntas y pisos en las dos semiventanas de longitud $c_1s_M^2$ de las caras de filas disjuntas. En alturas físicas el techo es decreciente, así que retirar los pisos lo favorece manteniendo el orden del par. Reflejada la cara opuesta, la probabilidad de orden triple dado el doble cuesta $K(H_1/s_M)^2$ por mitad por [08, §4]. Los diámetros en el centro y las puntas lejanas son $O(H_1)$ y $O(Ks_M)$, con desplazamientos cruzados comparables a $s_M^2$ o bien el orden es imposible. Las condiciones de puntas son exteriores y las dos mitades condicionalmente independientes. Se integra con la cúbica del centro, sin condicionar en el pivote.

La unión sobre $O(n)$ niveles y $K M^{2/3}/n$ tiempos cuesta $K n^{7/2}M^{-5/3}$ por $h$. Se multiplica por el **tope** de $R_h$ y se suman las filas. No se multiplica por su media como si fuera independiente del testigo. Como $p^2M\lambda\le q$, se obtiene (6) eligiendo $\alpha'<\alpha$. La ganancia de $n$ procede de la malla temporal una vez que el volumen completo en una fila ya está controlado.

## 5. Gasto por escalas

En $M\ge\ell^3$ la excepción inicial cuesta por (6) y $|W|\le K$ a lo sumo $C_\alpha\ell^\alpha Kq\ell^2M^{-5/3}$. Dividir por $\sqrt q$ deja, aparte de constantes y pérdidas, $\ell^{3/2}M^{-7/6}$. En $G_{n_0}$ el test trasladado sólo lee el exterior y la primera curva pasada. Se proyecta $W$ sobre esos datos. El término $p W_1$ cuesta $O(p^3)$ en segundo momento por Jensen y [05, (12)] para la probabilidad de un cero conjunto. La proyección de $W_2$ tiene media $O(p^2)$ y tope $Kp$ porque quitar el piso creciente $V_j\ge U_j-1$ favorece los dos ceros y el techo propio modifica la ley libre en un error arbitrario. Los índices posteriores están dominados por $K W_2$. En este tamaño $E$ ya se cumple. En (3) se usa $3+n_0+X+Y'\le C n_0D$ y el costo cuadrático integrado de pasar a $S_{n_0}$ es $\le K M\lambda^2 n_0^3p^3\le K' q$.

Con $G_n$ escrito también por su indicador, la identidad exacta es
$$
 {\bf1}_E(G_n S_n^E-G_{2n}S_{2n}^E)
 ={\bf1}_E G_{2n}(S_n^E-S_{2n}^E)
  +{\bf1}_E G_n(1-G_{2n})S_n^E
  -{\bf1}_E(1-G_n)G_{2n}S_n^E .
$$
Las $\sigma$-álgebras exteriores siguen anidadas en la medida $\mathbf1_E\nu_z$. En el primer sumando se aplica (3) en tamaño $2n$ a la **diferencia completa** centrada por la propiedad de torre en esa medida. Sólo en la integral de su cuadrado se separan $G_n$ y su complemento. Este último cuesta potencia arbitraria por (4) y los extremos de $G_{2n}$. El costo cuadrático integrado es
$$
 K n_0 M\lambda\, n^2\lambda\, p^4/n^2\le K' q/\ell .
$$
El segundo término se integra en módulo a costo $C_\alpha\ell^\alpha Kq\,n^{5/2}M^{-5/3}$ y el tercero por (4). En el rango de [18], $\sqrt q\,n^{5/2}M^{-5/3}\le C M^{-5/24}$. Al final $K M\lambda p^2/n_*\le K'\sqrt q$. Los términos de energía se pagan por la suma de raíces de los costos mediante [05, (2)]. Sólo hay un número logarítmico de escalas. Absorber los logaritmos con $\alpha<\epsilon$ da (1).

## 6. Extensión propuesta a todo grado polinómico

Fijados $P,c,c_0$ y el compacto de pendientes, propongo, con los demás supuestos de [18, §1],
$$
 \boxed{\quad
 \mathbb E\left|N_J-p|J|-p'(\lambda)(V_J-\lambda |J|)\right|
      \le K\sqrt q,\qquad
 \ell^{1+c}\le M\le\ell^P .
 \quad}                                                        \tag{A}
$$
Doy la prueba adicional por separado. La única malla nueva redondea **el nivel de la brecha**, en el sentido en que crece el alfabeto de RSK.

Se deja $n_*\asymp\sqrt q$, $n_*\le\sqrt{M/\lambda}\le\sqrt M$. La primera razón de §3 es ahora $\sqrt n M^{-1/4}\le\lambda^{-1/4}$, la segunda $\le M^{-1/4}/\sqrt\Lambda$ y la tercera $\le K M^{-1/12}/\sqrt\Lambda$. Las pendientes y la herencia se mantienen. En §4, $n\ll M^{2/3}$ y $H_1/s_M\le K M^{-1/12}$ siguen dejando margen. La proyección, las series y el costo de energía de §5 no usaron el exponente $5/12$.

Sea $k_n=\lceil\sqrt n\rceil$. En el fallo de la pared pasada, con $r=j+1$, tomar $r'=k_n\lceil r/k_n\rceil$. Por entrelazamiento la segunda parte del patrón pasado es no decreciente con el nivel. Aquí se usan los patrones de las palabras originales para cada $z$. El nivel $i$ de cada patrón es la forma de la subpalabra de las primeras $i$ letras del alfabeto correspondiente por restricción del tableau de inserción. Así, a nivel fijo, la evolución temporal es precisamente la de las líneas de [07, (MC3)] para esas filas, en la orientación de esa cara. A tiempo $z$ fijo su brecha en $h+r'$ satisface
$$
 A_{h+r'}-\lambda_2^{+,h+r'}
 \le A_{h+r}-\lambda_2^{+,h+r} + U_{r'}-U_r
 \le H_1+Dk_n+2C_A D a_n .
$$
En el fallo de la pared futura, con $r=j-1$, se usa $r'=k_n\lfloor r/k_n\rfloor$. En el alfabeto invertido aumenta el nivel al disminuir la fila. De nuevo
$$
 C_{h+r'}-\lambda_2^{-,M-h-r'+1}
 \le C_{h+r}-\lambda_2^{-,M-h-r+1} + V_r-V_{r'}
 \le H_1+Dk_n+2C_A D a_n .
$$
El nuevo nivel satisface $0\le r'\le n+k_n$. Los desfases del techo se vuelven a calcular en el **nuevo** nivel mediante $V_{r'+1}-U_{r'}$ o $V_{r'}-U_{r'-1}$ de §4. Todos los índices quedan entre $-1$ y $2n+3$. El techo y la brecha mantienen tolerancia $K'D\sqrt n$. Sólo entonces se redondea el tiempo como en §4. No se exige ninguna regularidad de incrementos en el nivel de la segunda línea aparte del entrelazamiento.

Para cada $h$ el suceso $B_{h,n}$ de algún testigo así redondeado satisface, incluyendo una excepción de potencia arbitraria,
$$
 \Pr(B_{h,n})\le K \sqrt n\,\frac{M^{2/3}}{n}
                    \left(\frac{\sqrt n}{M^{1/3}}\right)^7
          +O_A(\ell^{-A})
      \le K' n^3 M^{-5/3}+O_A(\ell^{-A}).
$$
A la cota por volumen de §4 se le puede quitar la pérdida $\ell^\alpha$ con Hölder, al precio de tomar la potencia $3/4$ de esta probabilidad. En efecto la medida en tiempo de los pivotes malos regulares de $h$ está dominada por $R_h{\bf1}_{B_{h,n}}$. Luego
$$
 \mathbb E[R_h{\bf1}_{B_{h,n}}]\le
 (\mathbb E R_h^4)^{1/4}\Pr(B_{h,n})^{3/4}
 \le K\lambda n^{9/4} M^{-5/4}+O_A(\ell^{-A}).
$$
Se ajusta la potencia de excepción antes de Hölder. Al sumar en $h$, multiplicar por $p^2$ y agregar los fallos de las pendientes por Fubini,
$$
 p^2\int_0^{M\lambda}\nu_z(G_n^c)\,dz
    \le K q\, n^{9/4} M^{-5/4} +O_A(\ell^{-A}).                   \tag{B}
$$
En particular basta un cuarto momento fijo de la lista.

Para $M\ge\ell^3$ el primer costo malo de §5 dividido por $\sqrt q$ queda acotado por
$$
 K\sqrt q\,\lambda^2 M^{-5/4}=K\lambda^{3/2} M^{-3/4}\le K'\ell^{-3/4}.
$$
En cada transición, (5) aporta $1/n$ tras sacar $p^2$. El costo malo relativo es
$$
 K\sqrt q\,n^{5/4}M^{-5/4}\le K M^{1/2+5/8-5/4}=K M^{-1/8}.
$$
Los demás costos conservan el orden $K\sqrt q$ después de la suma de escalas. Para $M\le\ell^3$ sirve §1. Esto da (A) con las mismas entradas locales y una potencia logarítmica que puede depender de $P$. La extensión concierne únicamente a la primera media de omisiones centradas en una caja determinista interior. No amplía por sí misma la estimación del costo de las visitas, la ley puntual ni el campo.

## 7. Búsqueda finita de contraejemplos

Enumeré perfiles pasados no decrecientes y futuros no crecientes de longitud $M=4,5,6$ con entradas en $\{0,1,2,3,4\}$, $1\le h$, $2\le n<M-h$ y radio de restricción $1\le m<n$ en lugar de $n_0$. Con $A_0=0$ exigí $A_h>A_{h-1}$, $A_{h+m}>A_h$ y etiqueta mínima $h$ después de insertar en $h$. En 63258 configuraciones con estos parámetros comprobé la inversión mediante $j_0\le m$. Para cada aumento admisible de una suma parcial pasada conservando el pivote, 17749 pares tuvieron la misma imagen y 20225 dieron una arista de canal $h+i$ con etiqueta $h$ en ambos extremos. La multiplicidad a futuro, imagen inferior y canal fijos nunca superó $m$, con máximo observado tres.

También enumeré las composiciones con orden y sin paredes individuales para $1\le n\le6$, $0\le X,Y'\le5$, $X\le Y'+1$. En 156 fibras y 165527 pares válidos verifiqué por recuento exacto las 546 identidades de cardinal para $0\le j<n$ ceros iniciales, comparando con los conteos en $n-j$. Son comprobaciones de índices e identidades finitas. Las cotas de escala provienen de las pruebas anteriores.
