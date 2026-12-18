# Masa local de contacto uniforme sin restricción de volumen

**15 de diciembre de 2026. Objetivo B.** Aplicamos la renovación de [351] para acotar la masa condicional de [322] a todas las escalas ensayadas. El argumento debe funcionar incluso cuando $M$ es arbitrariamente grande comparado con la distancia entre los destinos.

## 1. Protección física y afirmación

Usamos los sucesos $A_v$, el radio físico de protección $\rho$, $L=\log\rho$ y los demás datos de [351, §1]. Todos los $A_v$ implican un mismo evento $A_*$, salvo nulos en la integración. Las dos puntas de [273] son deterministas. Con la arista en $v=(i,u)$, las dos inserciones de [254] y los datos de [275, (2)], ponemos
$$
   m_i=f_i+f_{i+1},\qquad
   Y(v)=\mathbf1_{\{X_F>0,\ d_G>d_F\}}\exp[d(m_i+k_i)] .
$$
Entonces, para $M,\rho$ suficientemente grandes y algún $d>0$ fijo,
$$
   \boxed{\displaystyle
    \int_{u<0}\mathbb E\sum_i\mathbf1_{A_v}Y(v)\,du
                    \le C_*\Pr(A_*)+C e^{-c_*(\log\rho)^2}.}     \tag{1}
$$
El factor de intensidad será $M^2$ al pasar de $u$ a la época reducida. No se pone en la cota aditiva ningún factor dependiente de $M$ ni del horizonte de integración.

La forma de (1) sigue la propuesta de `../avances/auditoria_kpz/lecturas/masa_local.md`, 6ddede33644b2376 §6, que en §10 identifica la versión N200 bb0f696a3a9117c0 de la prueba revisada. Consultamos en sólo lectura el 15 de diciembre el dictamen y la versión actual `alternativas/masa_local.md`, eb5cfed1d42cc0d0, con la precisión sobre auxiliares privados. Aquí la parte de déficit moderado usa semillas y un precio auxiliar. Para la de déficit alto damos los cambios a la prueba de [275], en particular la restricción que permite usar asociación con una condición exterior arbitraria.

Trabajamos en $-N<u<0$ y escribimos $\mathfrak e$ como en [351]. Sea
$$
                   z_*=\exp[L^{1/512}].
$$
Por [275, (1)] podemos soltar $A_v$ en los umbrales $z>z_*$. Entonces $\mu_z^A(1)/w_*(z)\le C e^{-L^2/2}$ porque $w$ usa potencia logarítmica 100 y $w_*$ usa 1024. Probaremos para $z\le z_*$ que
$$
       \frac{\mu_z^A(1)}{w_*(z)}
         \le C\Pr(A_*)+\tfrac12\Lambda_A+\mathfrak e .              \tag{2}
$$

## 2. Déficits $0\le z\le\min(z_*,M^{1/20})$

Sea $r=r_0(1+z)$ con $r_0$ entero grande fijo, $S=r^{200}$ y
$$
             M'=\min\{M,z_*^{40}\}.
$$
Se cumple $r\le(M')^{1/10}$ para $M,\rho$ suficientemente grandes. Aplicamos [256, (1)] con $K=r$ y $\epsilon=1/r$, para candidatos de [273] con $A_v$. El término principal queda multiplicado por $\Pr(A_*)$. En efecto los cambios de [256, §§3–4] tienen lugar en $\mathcal B_\rho(v)$, pues la contracción mueve sólo el cono de una unidad con $k_i\le r$ y las nuevas marcas siguen un óptimo de longitud $\le S(1+1/r)$ o quedan en la fila vecina. Se preserva $A_v$ hasta el ambiente de llegada. Después del cambio de ley y del conteo de las inversas se usa $\mathbf1_{A_*}$ común en [256, (5)], con el cruce único de [273, §2]. El término es a lo sumo $C r^{203}\Pr(A_*)$ como en [273, §4]. El fallo por $k_i>r$ se cubre explorando el cono hasta $r+1$ marcas o hasta agotarlo. Es un ensayo en radio $r+3$, de probabilidad ordinaria exponencial por [255, §3]. Por [351, (1)] cuesta $C e^{-d' r}\Lambda_A w_*(z)+\mathfrak e$.

Queda el fallo de $V_i(S,1/r)$ de [256, §1]. Para todo $q>0$ fijo tiene precio
$$
                       C_q r^{-q}\Lambda_A w_*(z)+\mathfrak e.     \tag{3}
$$
En la entrada a $u-S$ los incrementos de altura **derecha menos izquierda** del equilibrio verdadero son mayores o iguales que los del equilibrio a $r((M')^{-2})$ en los mismos relojes, por orden de los gradientes. Por tanto basta excluir [257, (5)] para el segundo equilibrio. Sólo este paso usa la sustitución del precio. La existencia del orden a precios deterministas es la usada en [272, §2], con la realización a partir del pasado de [306, §1]. Los nulos se integran a tiempos deterministas.

Con $D_0$ entre $r^{196}$ y $4S$ aplicamos [257, §3] hasta el primer $D_J\ge(M')^{24}$ como en [273, §3]. Así $D_J\le2(M')^{144/5}$, $b_J\le(M')^{1/2}$, y la suma de las longitudes de los intervalos sucesivos es $\le C D_J$ por crecimiento geométrico. Los tres ensayos de semillas del nivel $j<J$ se leen con radio $\le C D_j^2$ alrededor de $v$. En efecto las filas están desplazadas en total $O(D_{j+1})$, la duración es $\le D_j^{13/10}$ y $S\le D_0^{200/196}$. Entre dos extremos se usan sólo sus filas intermedias. Estos radios caben en la protección pues $M'\le z_*^{40}$. Por [351, (1)] y [257, (6)] su costo sumado por $D_0$ se acota por
$$
  C\Lambda_A w_*(z)\sum_{j<J}
        \exp[C\log^{1024}(2+D_j)-d' D_j^{1/20}]
         +\mathfrak e
       \le C'\Lambda_A w_*(z)e^{-d''D_0^{1/20}}+\mathfrak e.
$$
En el nivel terminal usamos [351, (3)] con $s=m=D_J$, $a=S$, $a_0=C D_J$, $b_0=1026$ y el mismo $M'$. El desvío requerido es al menos $M'D_J/2$, mayor que la tolerancia para $M'$ grande por $D_J\ge(M')^{24}$. El exponente negativo domina la pérdida en $a_0$ y deja al menos $(\log M')^{1025}$. Se cumplen los márgenes de [351] porque toda potencia fija de $z_*$ es $o(H_\rho)$.

Se suman los $\le4S$ valores de $D_0$, con $S\le(M')^{20}$. El resto de [257, §4] sólo pide conteos de los últimos $S$ tiempos en radio $\le C S$ con fallo ordinario $\le C e^{-d' r^{1/2}}$. Para el cono basta detectar la salida del radio $4S$ y en los ensayos de palabras se usan las de desplazamiento $\le4S$. Por [351, (1)] este costo cabe en (3) aumentando el umbral de $r$. La parte determinista de [257, §4] se aplica con la entrada verdadera. Esto prueba (3). Tras dividir por $w_*(z)$, $r^{203}/w_*(z)\le C r_0^{203}$ y se elige $r_0$ suficientemente grande en los dos fallos para obtener (2).

## 3. Déficits $M^{1/20}<z\le z_*$

### Escalas y pagos de fallos

Usamos $h,P,W,Z,L_1,a,S$ de [275, (3)], escribiendo $L_1$ para el parámetro que allí se llama $L$. Valen $M\le h^{1/5}$, $Z=W^4$, $S=2a$, $a=L_1 g_0(L_1)$ y
$$
            \log S\le C(1+\log(2+z))^{64}\le C' L^{1/8}.
$$
Así $S^D\le H_\rho$ para todo $D$ fijo si $\rho$ es suficientemente grande. Todas las modificaciones en filas y tiempo de radio $O(S)$ anteriores a $u$ conservan $A_v$. Para umbrales hasta $Z$, llamamos error al precio
$$
       C_b\Lambda_A\exp[-(\log h)^b]+\mathfrak e
$$
disponible para cada $b>0$ fijo elevando si hace falta el umbral de $M$. Las listas de pruebas en [275, §§2–6] cuestan este error en $\mu^A_Z$ cuando allí se indican fallos pequeños. Detallamos el alcance.

* Para las de relojes de duración y alcance $\le C S$ se usa [351, (1)]. Se aceptan auxiliares privados. Los conos se truncan en el borde de las listas de filas o a radio adicional $C S$ con fallo exponencial en $S$ por la cuenta de palabras. Si se añaden relojes de tasa $\le1$ la misma cuenta admite aumentar $C$. Se pagan $\log w_*(Z)$ y $C\log^{1024}(2+S)$, acotados por potencias fijas de $\log h$.
* Para [274, (2)] se usa el procedimiento de [274, §5] a escala $s=P,L_1,a,S$. Se verifica [274, (1)] porque $\sqrt{\log P}\ge\log^2 h$. Los libres afines, el máximo restringido y los techos de los conos en [274, §§2–3] son pruebas de relojes de las anteriores. Para los incrementos de perfil de [274, (6)] y de su §3 se toma [351, (3)] con $M'=M$, parámetro $4s$, posiciones y antigüedades de módulo o desplazamiento $\le C S$ respecto de $v$, $a_0=C' S$. Se tiene $s\ge M^8$, y los factores alrededor de $(\log s)^{C_2}$ caben en las tolerancias de [274, §§2–3] para cualquier $C_2$ fijo. En especial $M^2\sqrt{R_s}(\log s)^{C_2}=o(\sqrt s L_s^{-3})$ con $L_s,R_s$ de [274]. Se paga la pérdida en $a_0$ eligiendo $b_0$ suficientemente grande antes del umbral. No se presume que las réplicas de [274] sean independientes en la medida con exterior. Se usan sus estimaciones ordinarias de los libres y la comparación determinista con el perfil.
* Para las cotas $|\eta|\le h$ se usa [351, (3)] con $s=h^2$, $m=1$ y $a_0=C' S$. Aquí $s\ge M^8$ y $M^2(\log s)^{C_2}=o(h)$. La elección de exponentes en las tres clases de pruebas permite la unión sobre cualquier lista determinista de longitud polinómica en $S$ y trasladada con $v$. En efecto todos los logaritmos de las escalas $h,P,L_1,a,S$ son comparables a potencias fijas positivas de $\log h$.

### Las dos modificaciones de intensidad

En los pasos deterministas y de cambio de medida de [275] escribimos $\mu^A$ para la integral sobre $A_v\cap J_i$, sin las restricciones de déficit. Se puede verificar
$$
 \begin{split}
    \mu_z^A(1)&\le C\mu^A(E)+\text{error},\\
    \mu^A(E)&\le4\mu^A(E,Q_{\chi_0}^c)+\text{error},\\
    \mu^A(E,Q'_{\chi_0})&\le\text{error}
 \end{split}                                                       \tag{4}
$$
con las mismas condiciones $E$ de [275, (4)], lista elegida $\chi_0$ y competencia lejana $Q$. Para $Q'$ se precisa abajo el uso de una restricción local.

En la primera línea la banda de aumento de tasa de [275, §3] tiene radio $2P$ y duración $P$. La variación de alturas, la densidad $\le2$ fuera del error y la ganancia del óptimo se usan antes de soltar las condiciones de partida. Se conserva el exterior y el futuro. En la segunda línea se representa $E$ mediante la fórmula factorial para la lista elegida hasta $i$ desde $u-S$. Se retiene el indicador $A_v$ evaluado en la configuración **con** la lista reinsertada. A lista fija la tasa se aumenta sólo en $\mathcal R_\pi$ de [275, §4], región disjunta de esa lista y en radio $O(S)$ alrededor del punto. Se conserva $A_v$. Al añadir, $E_\pi$ sigue siendo decreciente como allí, sin pedir monotonía de $A_v$. La competencia $Q_\pi$ hace perder ese evento salvo fallo de probabilidad $\le C e^{-d'Z}$ en el sorteo adicional. El costo integrado del fallo cabe en el error por $\mu^A(E)\le\Lambda_A w_*(Z)$ y $\log w_*(Z)=o(Z)$. Para la cota inferior de la densidad de la ley aumentada respecto de la original se aplican en la configuración con la lista los controles de conteo de [275, §4] sobre la región entera y sobre cada caja de la partición. Los fallos se pagan tras volver por Mecke, mediante la primera clase de pruebas de esta sección. Se preserva la cota $o(1)$ de aquel logaritmo de densidad en las listas regulares. La irregularidad se paga por la segunda clase. Esto prueba las dos primeras líneas.

### Asociación y conteo con el exterior

En la tercera línea de (4) exigimos en $Q'_\pi$ que el camino se mantenga dentro de $|x-i|\le 10S$ en su mitad. Esto basta porque los caminos usados para la contradicción de [275, §6] permanecen en $\mathcal B$ de [275, §4], contenida en ese radio por $c<1$ y $R_S=o(S)$. Para usar la inclusión de [275, §5] tomamos el evento creciente de existencia en el fondo solo, conservando el radio y permitiendo ignorar cobros verticales. La cuenta de tiempo en $\mathcal U_\pi$ se refiere a la trayectoria. Al retirar las marcas de $\pi$ que el camino evitaba, la misma trayectoria sigue disponible. Su precio ordinario en el fondo es pequeño por [274, (3)] para cada lista regular, pues las secciones siguen acotadas por $C R_{L_1}\le L_a$.

Condicionamos, a lista fija, en el exterior de $\mathcal B_\rho(v)$ del fondo, antes de aplicar asociación. Esto fija el futuro, la entrada a $u-\rho$ en diferencias y el indicador $A_v$ después de insertar la lista, dado también su auxiliar. Para fijar la entrada a $u-S$ condicionamos además en la parte anterior a $u-S$. La prueba creciente está dentro de la región aún ordinaria, por el radio $10S$ y por las fechas de ambas mitades. Los cortes en los extremos no cuestan por las convenciones y la ausencia de marcas en fechas fijas del fondo. Así conserva su precio ordinario. El evento $E_\pi$ de [275, §4] es decreciente en los relojes restantes a entrada fija. Se acota la intersección por el producto condicional, se reintegra la lista y se usa $\mu^A(E)\le\Lambda_A w_*(Z)$. Esto demuestra la tercera línea con la restricción indicada.

La contradicción de [275, §6] se aplica ahora en cada realización a los candidatos con $A_v$. En el buen caso de (4) uno de los dos máximos laterales creció en las últimas $S$ unidades hacia el nivel de [275, (8)]. Los fallos adicionales de banda, de perfil o de irregularidad son errores por las pruebas ya indicadas. El conteo de niveles, aumentos y aristas de [275, §7] es simultáneo en el punto. Por tanto tras soltar los $A_v$ conservando $\mathbf1_{A_*}$ se obtiene
$$
      \mu_z^A(1)\le C S Z^2\Pr(A_*)+
               C'\Lambda_A/h+\mathfrak e .
$$
En particular, en la comparación por asociación no se sustituyó $A_v$ por $A_*$ antes de completar el cambio de ley. Puesto que $\log(S Z^2)\le C(1+\log(2+z))^{64}$ y $h\ge M^5$, esto da (2) también en el segundo rango.

## 4. Absorber y sumar las masas

Por finitud del supremo resulta
$$
           \Lambda_A\le C\Pr(A_*)+C e^{-L^2/2}.
$$
En la clase $m_i+k_i=l\le z_*$ del contacto de (1) usamos $C_i(l)$ de [275, §7]. Cuando $l$ es grande una de las dos partes positivas de los gradientes o el conteo del cono supera $l/4$. Por [351, (1)–(2)] y la exploración truncada del cono de §2, el precio es $\le C\Lambda_A w_*(l)e^{-d'l}+\mathfrak e$. Las clases acotadas cuestan $C\Lambda_A$. Como $\log w_*(l)=o(l)$ se suma con el factor $e^{dl}$ eligiendo $d$ suficientemente pequeño. También $\exp(d z_*) z_*\mathfrak e$ se absorbe pues $z_*=\rho^{o(1)}$. Para $l>z_*$ se aplica [275, (2)] con exponente mayor que $d$, soltando los exteriores, a precio $\le C e^{-d'' z_*}$. Se envía $N$ a infinito por monotonía y se obtiene (1).

En una partición numerable determinista del pasado en celdas $C$, con recintos $U_C$ que contienen $\mathcal B_\rho(v)$ para $v\in C$, definimos
$$
      w_C=\int_{u<0}\sum_{i:(i,u)\in C}
                          \mathbb E[Y(v)\mid\mathcal O_C]\,du .
$$
En particular $w_C$ es finito casi seguramente, con suma de medias finita por [275]. Tomamos $A_v=\{w_C>C_*\}$ en cada celda y $A_*$ igual a la unión. Por (1), restando $C_*$ por la suma de las probabilidades, obtenemos
$$
                 \boxed{\sum_C\mathbb E(w_C-C_*)^+
                               \le C e^{-c_*(\log\rho)^2}.}       \tag{5}
$$
En las celdas de [318] a cada nivel usamos el cambio $(i,u)\mapsto(u/M^2,i-u/M^2)$. Cabe tomar $\rho=n^\delta$ con $0<\delta<\theta/2$ fijo, pues los márgenes en tiempo físico son al menos $M^2 S$ y los transversales al menos $R/2\gtrsim n^{\theta/2}$. Un paso en la caja de protección cambia la coordenada transversal en $\le 2\rho$. Tenemos $m_C\le C_d w_C$ por $I\le m_i^2$ en el contacto y el mismo factor $M^2$ en (1) de [322]. Al dividir por $\mathfrak m_n\ge1/2$, (5) implica
$$
             \nu_n\{\exists j\in\mathcal J_n:
                    w_{C_j}>2C_*\}\le C e^{-c'(\log n)^2}.        \tag{6}
$$
En efecto allí $w_C\le2(w_C-C_*)^+$ y hay $O(\log n)$ niveles. Este límite de masa es constante en los parámetros y no descarta la excepción aditiva de (5). $\square$
