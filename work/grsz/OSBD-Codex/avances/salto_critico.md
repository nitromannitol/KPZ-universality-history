# Cola de los saltos del máximo en el exponente de presión

**Resultado bajo (CU).** Reforzamos (SaltoN) de [multilineas.md](multilineas.md) §15 y (Mascara) de [objetivo.md](objetivo.md) §8.1. Se conserva el exponente exacto en la **cola ponderada** del salto, con dependencia lineal de la constante de presión. El resultado no establece el momento fuerte del mismo orden ni la cota de dos contactos (DosSitios).

## 1. Enunciado y alcance uniforme

Tomamos un compacto $K$ en el abierto de (CU) y una ampliación compacta $K'$ con margen, todavía interior. Podemos usar varios intervalos interiores si hace falta. Fijamos $a_0>0$ suficientemente pequeño, independiente del período. Existen $\vartheta\in(0,1)$ y $C<\infty$ que dependen sólo de estos datos y las cotas de forma. Para
$$
2\le p\le3,\qquad M\ge1,\qquad z\ge1,
$$
supongamos únicamente
$$
\Delta_a(s)\le M a^p\qquad
(s\in K',\ \vartheta/z\le a\le a_0).
\tag{PresZ}
$$
No se pide esta cota por debajo de $\vartheta/z$.

Sea $h$ el perfil directo en equilibrio cíclico ordinario de período $N\ge2$, con torsión $-Nr$, $r\in K$, como en [multilineas.md](multilineas.md) §1. La ley de los gradientes es estacionaria e independiente de los relojes futuros. Dada una función determinista $w$ de torsión $Nr$ y un conjunto no vacío $I$ de residuos, definimos
$$
M_I=\max_{i\in I}(w_i+h_i),\qquad
P_i=[1+\max(h_i,h_{i-1})+w_i-M_I]^+\quad (i\in I).
$$
El índice $i-1$ puede estar fuera de $I$. Las cantidades se calculan en el levantamiento y no dependen del representante. Entonces
$$
\boxed{\displaystyle
F(z):=\mathbb E_h\sum_{i\in I}P_i\mathbf1_{\{P_i>z\}}
\le C M z^{1-p}.}
\tag{SaltoZ}
$$
En particular $C$ es independiente de $p,M,z,r,N,w,I$. Se puede condicionar en una elección de $(w,I)$ independiente de la línea directa. La conclusión incluye el orden $z^{-2}$ si se dispone de presión cúbica. Bajo (CU) sola, [G] (Pol) suministra algún orden $z^{1-p_0}$ con $p_0>2$ local. No se ha aumentado el exponente de presión conocido.

La idea de la prueba es retener celdas grandes de una sola clase de paso fijo y subdividir los huecos entre ellas en intervalos diádicos. El número de intervalos a pagar a escala $u$ es del orden del horizonte dividido por $u$. Para los fallos de puentes cortos se vuelve a la cola buscada a un umbral menor y se absorbe el término con un coeficiente uniforme.

## 2. Estimaciones previas

### 2.1. Traslación y un desplazamiento de un sitio

Para $m$ entero y $s\ge0$, ponemos
$$
M_m(s)=\max_{i\in I}\{w_i+h_{i+m}(s)+rm\}.
$$
Sea $P_i^{(m)}(s)$ la ganancia correspondiente calculada con $h_{i+m}(s)+rm$ en lugar de $h_i$. Por estacionariedad de los gradientes y traslación cíclica, el vector de ganancias tiene la misma ley para todo $m,s$. Además $\mathbb E M_m(s)=\mathbb E M_0(0)+sv_N(r)$ si se ancla inicialmente $h_0(0)=0$. En efecto, después de restar $h_m(s)+rm$ al máximo sólo quedan gradientes con la misma ley, y $\mathbb E(h_m(s)+rm)=sv_N(r)$. Compensando los aumentos con $m$ fijo se obtiene $\mathbb E\sum_{i\in I}P_i=v_N(r)\le v(r)\le V$ para una constante local $V$. La primera desigualdad es (Clon).

Definimos $U_m(s)=\max_{i\in I}P_i^{(m)}(s)$. Si $i$ gana en $M_m(s)$, entonces en la ganancia de ese mismo $i$ para el desplazamiento $m+1$ está disponible el predecesor $i+m$. Por tanto
$$
M_m(s)-M_{m+1}(s)\le U_{m+1}(s)+|1+r|,
\qquad
\mathbb E[U_m(s)\mathbf1_{\{U_m(s)>y\}}]\le F(y).
\tag{Paso}
$$
En la segunda desigualdad $F(y)$ usa los mismos datos $N,r,w,I$ que $F(z)$. Esta estimación unilateral será suficiente porque los desplazamientos de las conexiones no retroceden.

### 2.2. Puente con las constantes de (PresZ)

Para $1\le u\le z^p/M$ ponemos
$$
B_u=\min(\sqrt u,(Mu)^{1/p}),\qquad R_u=\sqrt{u B_u},\qquad c=v'(r).
$$
Sean $u$ suficientemente grande, $N\ge K_1 R_u$ y $|n-cu|\le3$. En una losa de duración $u$ del anillo, desde una fila elegida antes de ver los relojes de la losa hasta el destino a desplazamiento $n$, existe un camino de premio al menos
$$
u v(r)-rn-E,\qquad E\ge0,\quad \mathbb E[E^{12}\mid\text{pasado}]\le C B_u^{12}
\tag{PuenteZ}
$$
salvo un fallo de probabilidad condicional a lo sumo $C u^{-8}$. Se admite la extensión por relojes auxiliares independientes. Las constantes y $K_1$ son independientes de $p,M,z$. Fijamos los órdenes 12 y 8 para que no haya una elección de órdenes que diverja al tender $p$ a tres.

**Verificación de la escala.** Es (Ban) de [multilineas.md](multilineas.md) §3 con la siguiente elección explícita. Para $\sqrt u\le t\le u$ se tiene $t^{1/3}\le B_t\le\sqrt t$ y $B_t\le z$. En la rama $B_t=(Mt)^{1/p}$ se usa [F] (SupPu) con $b_*=\vartheta/B_t$ y $M_*=M b_*^{p-3}$. En efecto $b_*\ge\vartheta/z$, $tM_* b_*^3=\vartheta^p$ y
$$
(tM_*)^{1/3}=B_t\,\vartheta^{(p-3)/3}\le B_t\,\vartheta^{-1/3}.
$$
En la rama $B_t=\sqrt t$ se usa $M_*=C_0/b_*$ por la cota cuadrática local de [B], eligiendo $\vartheta$ pequeño para $C_0\vartheta^2\le1$. Podemos tomar $C_0\ge1$. En ambas ramas $t\Delta_{1/B_t}(s)\le C$ en la ampliación, y $1/B_t\le a_0$ para $u$ suficientemente grande. Para las inclinaciones a distancia a lo sumo $t^{-1/12}$ de $r$ y desplazamientos a distancia a lo sumo $3R_t$ de sus características, el margen de velocidad de [F] (Pu) se cumple por (CU) y el margen fijo del compacto ampliado. Así (P) de la nota citada vale con cualquier orden fijo y constantes uniformes.

El resto de (Ban) sólo usa estas cotas, $R_t/t\le t^{-1/4}$ y
$$
(t/u)^{3/4}\le R_t/R_u\le(t/u)^{2/3}.
$$
En particular el argumento de (VenN) prolonga una ventana por un puente independiente y usa la presión en $1/B_t$ incluso si el tiempo prolongado excede $u$. No necesita la cota de presión a un parámetro menor. La desviación en cada celda diádica usa inclinaciones a lo sumo $t^{-1/12}$, y las bandas de ancho menor que $N$ en cada instante toman relojes en intervalos temporales disjuntos de cada residuo. En el nivel $j$ de la subdivisión de (Ban), los déficits con $H^+$ suman una variable de norma 24 a lo sumo $C2^j B_u$, y la probabilidad de fallo del nivel es a lo sumo $C_l 2^{j(1-l/200)}$ para cualquier $l$ fijo. Se toma el primer nivel que tiene éxito, con caminos accesibles y, en caso de fallo total, $E=0$. Se suman las normas 12 por Hölder con el factor $\mathbb P(\text{fallo del nivel anterior})^{1/24}$. Por ejemplo $l=6000$ basta para la sumabilidad y para el fallo total de orden $u^{-8}$ en el nivel final $\lfloor\frac12\log_2 u\rfloor$. Los relojes posteriores son independientes de la elección del origen, lo que da la versión condicional de (PuenteZ).

### 2.3. Períodos pequeños

La cota (MomN) de [multilineas.md](multilineas.md) §7 a orden seis depende sólo de los compactos y de (CU). En ese paso se usan la potencia dos de [B], [C] (Gauss) y [F] (EspP) a potencia dos, sin emplear (PresZ) a la potencia variable. Como $P_i\le1+\eta_i^+$, para $N\le K_1 z^{(p+1)/2}$ se tiene
$$
F(z)\le C N z^{-5}\le C z^{-3}\le C M z^{1-p}.
\tag{Corto}
$$
En particular se admite cualquier $N<K_1R_T$ si $1\le T\le z^p/M$.

## 3. Estimación local de las caídas con recuperación en el fallo

Para tiempos enteros $j$ escribamos $m_j=\lfloor cj\rfloor$ y
$$
X_j=M_{m_j}(j)-jv_N,\qquad
Y_j=M_{m_j}(j+1)-(j+1)v_N,\qquad
A_j=Y_j-X_j+v_N .
$$
El último término es el incremento no negativo del máximo con el desplazamiento fijo. Por compensación en la celda y no negatividad de todos los saltos,
$$
F(z)\le\mathbb E[A_j\mathbf1_{\{A_j>z\}}].
\tag{CeldaZ}
$$

Sea $u=j-i$ un entero grande. Consideramos las dos caídas posibles
$$
D_{i,j}^{(0)}=(X_i-X_j)^+,\qquad D_{i,j}^{(1)}=(Y_i-X_j)^+ .
$$
La duración de la conexión respectiva es $u$ o $u-1$. El desplazamiento $b=m_j-m_i$ satisface $0\le b\le u$ y dista de la característica de cada duración en menos de tres. Suponemos $u\le T\le z^p/M$ y $N\ge K_1R_T$. Elegimos el sitio ganador en el extremo inicial de la conexión y usamos (PuenteZ) a destino en el mismo índice de $I$ desplazado en $b$. El término $rb$ de la corrección cancela el del premio y $v_N\le v$. En el éxito, para todo $y>0$,
$$
\mathbb E[(D_{i,j}^{(e)}-y)^+\mathbf1_{\rm éxito}]
\le C B_u^{12}y^{-11},\qquad e=0,1.
\tag{ExitoZ}
$$

Para el fallo, usemos $s=i+e$. Por monotonía temporal de las alturas y (Paso), se tiene en toda realización
$$
D_{i,j}^{(e)}
\le C_1 u+\sum_{\nu=1}^{b} U_{m_i+\nu}(s).
$$
El mayorante es conocido en $s$ y tiene media $\le C u$. Si $y\ge2C_1u$, se reparte $y/2$ entre a lo sumo $u$ sumandos, cobrando $y/(2u)$ a cada uno. Multiplicando por la cota condicional de fallo y usando (Paso),
$$
\mathbb E[(D_{i,j}^{(e)}-y)^+\mathbf1_{\rm fallo}]
\le
\begin{cases}
C u^{-7} F(y/(2u)),&y\ge 2C_1u,\\
C u^{-7},&y<2C_1u .
\end{cases}
\tag{FalloZ}
$$
La constante admite el reemplazo de $u-1$ por $u$ en la probabilidad. La desigualdad no usa independencia entre las magnitudes $U$ del mismo instante.

## 4. Intervalos diádicos y absorción uniforme

Sea $L$ un entero grande fijo que se elegirá al final, por encima del umbral para (PuenteZ) más uno. Para exponer la absorción fijamos datos $N,r,w,I,p,M,z$ que satisfacen (PresZ) y definimos
$$
D_*=\sup_{0<x\le z}\frac{x^{p-1}F(x)}{M}.
$$
Es finito por $F(x)\le V$. Probaremos para cada $1\le x\le z$ una cota con término de error $C L^{-5}D_*$. La hipótesis (PresZ) sigue valiendo con $x$ en lugar de $z$ por inclusión de intervalos. Para la cuenta escribimos de nuevo $z$ para el umbral en estudio, manteniendo $D_*$ definido hasta el umbral original.

Si $z<4V$ o $z^p/M<2L$, entonces $z^{p-1}F(z)/M\le C(1+L)$ por la cota de primer momento. En el resto tomamos $T=L2^J$ el mayor tiempo de esa forma que no excede $z^p/M$. Se tiene $J\ge1$ y $z^p/(2M)<T\le z^p/M$. Podemos suponer $N\ge K_1 R_T$ por (Corto).

En los tiempos $i=L,2L,\ldots,T-L$ retenemos todos aquellos con $A_i>z$. Conectamos $X_0$ con el primer $X_i$, luego cada $Y_i$ retenido con el $X_j$ del siguiente retenido, y finalmente el último $Y_i$ con $X_T$. Si no hay retenidos usamos la conexión directa de $X_0$ a $X_T$.

En la malla de paso $L$ descomponemos cada intervalo entre los índices de una conexión en sus subintervalos diádicos maximales. Los anchos son $u=L2^a$, $0\le a\le J$, y los extremos izquierdos son múltiplos de $u$. Hay a lo sumo dos por ancho en cada conexión, pues el padre de un intervalo maximal salvo la raíz debe atravesar uno de los extremos. El primer tramo empieza en $Y_i$ si la conexión partía de allí y los restantes empiezan en el $X$ del mismo instante en que termina el anterior. Ningún subintervalo se necesita dos veces entre las distintas conexiones.

Para cada ancho $u=L2^a$ ponemos
$$
\theta_a=c_*\left[(a+1)^{-2}+(u/T)^{1/6}\right]
$$
con $c_*>0$ absoluto tal que $2\sum_{a=0}^J\theta_a\le1/4$. El costo de cada conexión está acotado por $z/4$ más los excesos de caída sobre $\theta_a z$ en sus tramos. Sea $R$ la suma de esos excesos en **todos** los intervalos diádicos de la malla y para ambos tipos $e=0,1$, antes de decidir qué celdas se retienen. Hay $2T/u$ términos por ancho. Acotamos su media.

* Por (ExitoZ), $B_u^{12}\le (Mu)^{12/p}\le z^{12}(u/T)^{12/p}$. La contribución de los éxitos está acotada por
  $$
  C z \sum_{a=0}^J (u/T)^{12/p-1-11/6}\le C z
  $$
  porque $12/p-1-11/6\ge 7/6$.
* Si $\theta_a z<2C_1 u$, entonces $z\le C u(a+1)^2\le C' u^2$. Por la segunda rama de (FalloZ) la contribución de todos esos anchos es a lo sumo $C T\sum_{u\ge c\sqrt z}u^{-8}\le C T z^{-4}\le C z$, con la suma sobre los anchos diádicos.
* En el resto de los anchos usamos la primera rama de (FalloZ). Como $\theta_a z/(2u)\le z$, su contribución es a lo sumo
  $$
  \begin{aligned}
  C T\sum_a u^{-8}F(\theta_a z/(2u))
  &\le C T M z^{1-p} D_*\sum_a u^{p-9}\theta_a^{1-p}\\
  &\le C z D_* L^{-6}
  \end{aligned}
  $$
  porque $p\le3$, $\theta_a^{1-p}\le C(a+1)^4$ y $u=L2^a$. En particular el coeficiente es independiente de $L,p,M$.

Si hay $k$ celdas retenidas y $S$ es la suma de sus $A_i$, al telescopar se obtiene
$$
X_T-X_0\ge S-k v_N-(k+1)z/4-R\ge \tfrac12 S-z/4-R .
$$
Se usó $kz\le S$ y $v_N\le z/4$. Como $\mathbb E X_T=\mathbb E X_0$, resulta
$$
(T/L-1)F(z)\le\mathbb E S\le C z(1+L^{-6}D_*).
$$
La primera desigualdad se sigue de (CeldaZ) en cada instante de la malla. Por $T/L-1\ge T/(2L)$ y la elección de $T$ concluimos
$$
z^{p-1} F(z)/M\le C L+C' L^{-5} D_* .
$$
Esta cota, ampliando $C$, cubre igualmente los casos descartados y $0<z<1$. Al tomar el supremo original obtenemos $D_*\le C L+C' L^{-5}D_*$. Fijamos $L$ independiente de todos los datos variables para que $C'L^{-5}\le1/2$. Se prueba (SaltoZ).

## 5. Transferencias y consecuencias

### Perfil reflejado y períodos distintos

En (SaltoN) el perfil determinista es $h$ y el aleatorio es $b_i=\max(a_i,a_{i+1})$, con $a$ reflejado estacionario de torsión $Nr$. La igualdad
$$
\max_i(h_i+b_i)=\max_i\{\max(h_i,h_{i-1})+a_i\}
$$
se obtiene reindexando la segunda opción de $b$. Por tanto, al reflejar índices, se trata exactamente de (SaltoZ) con perfil directo aleatorio $a_{-i}$ y peso determinista $\max(h_{-i},h_{-i-1})$. Las ganancias tienen la forma $[1+\max(h_i,h_{i-1})+b_i-M_I]^+$ en los índices originales.

Para la ley de (Doble), $h$ tiene período $2N$ y $b$ se repite con torsión $Nr$ a distancia $N$. Fijando primero $b$, la aplicación directa de (SaltoZ) al período $2N$ tiene constante $C$. Fijando primero $h$ se puede plegar
$$
\bar h_i=\max(h_i,h_{i+N}+Nr).
$$
Esta altura satisface $\bar h_{i+N}=\bar h_i-Nr$. El máximo frente a $b$ queda inalterado y la ganancia en $i$ es el máximo de las ganancias de los sitios $i,i+N$ antes del plegado. Así (SaltoZ) para la suma sobre los $2N$ sitios vale condicionalmente en $h$ con constante $2C$. Ninguna aplicación supone que el perfil repetido sea estacionario para relojes de período $2N$ independientes.

### Momentos y desplazamientos verticales

Si (PresZ) vale para todo $z$ con el mismo $M$, por integración para $1<q<p$ se tiene
$$
\mathbb E\sum_i P_i^q\le V+\frac{C(q-1)M}{p-q}.
$$
La constante de la cola permanece uniforme cuando $p\uparrow3$, pero esta cuenta pierde $1/(p-q)$ en el momento. Para $p>2$ se tiene además
$$
\mathbb E\sum_i P_i^2\mathbf1_{\{P_i>z\}}
=z F(z)+\int_z^\infty F(y)\,dy
\le C M\,\frac{p-1}{p-2}\,z^{2-p}.
$$
En la notación de (MasaVertical) de [objetivo.md](objetivo.md) §8.2, para $z\ge1$ resulta
$$
\boxed{
\mathbb E_h\int_{\mathbb R}\sum_{j=1}^N Z_j(t)\mathbf1_{\{Z_j(t)>z\}}\,dt
\le C M\,\frac{p-1}{p-2}\,z^{2-p}.}
\tag{VerticalZ}
$$
En efecto, si $Z_j(t)>z$ las dos ganancias de mitad $p_j^A,p_{j+N}^B$ exceden $z$. La integral de $Z_j$ sin restricción es su producto por (Producto) de [etiquetas_anillo.md](etiquetas_anillo.md) §6, que se acota por la semisuma de cuadrados. Aplicamos la cota anterior en las dos máscaras, con $b$ fijo. Para perfiles enteros también vale la versión con suma sobre $t\in\mathbb Z$.

(VerticalZ) sigue integrando la constante relativa de las dos mitades. No proporciona una estimación mejor en el desplazamiento prescrito $t=0$.

## 6. Incrementos en horizontes de orden lineal

En el resto de la nota suponemos (PresZ) **para todo $z$ con la misma $M$**, es decir, $\Delta_a\le M a^p$ para $0<a\le a_0$ en el compacto ampliado. Seguimos en la formulación directa con máscara. Las constantes adicionales pueden depender de los múltiplos fijos de escala y de las tolerancias, y siguen siendo uniformes en $2\le p\le3$ y $M\ge1$.

### 6.1. Exceso de un máximo desplazado

Para cada $C_2\ge1$ hay $C_3$ tal que si
$$
0\le\tau\le C_2 z,\qquad z\ge1,\qquad
z^p/M\ge C_3 z,\qquad N\ge K_1 z^{(p+1)/2}/\sqrt M,
$$
entonces
$$
\boxed{
\mathbb E\left[\max_{|d|\le C_2 z}M_d(\tau)-M_0(0)-\tau v_N-z\right]^+
\le C_{C_2} M z^{2-p}.}
\tag{Larga}
$$

**Prueba.** Fijamos $L=\lceil A z\rceil$ con $A$ suficientemente grande según $C_2$ y tomamos $T=L2^J$ como en §4. Se elige $C_3$ para que haya al menos dos pasos. En cada $i$ de la malla interior ponemos
$$
X_i=M_{m_i}(i)-iv_N,\qquad
Y_i=\max_{|d|\le C_2z}M_{m_i+d}(i+\tau)-(i+\tau)v_N,\qquad
A_i=Y_i-X_i.
$$
Se retiene $i$ cuando $A_i>z$. El incremento puede tener ambos signos y en las celdas retenidas se usa en forma directa. Por estacionariedad y traslación cada $A_i$ tiene la ley del incremento en (Larga) antes de restar $z$.

En las conexiones diádicas de §4, si un tramo de ancho $u$ parte de $Y_i$ hacia $X_j$ se elige antes de ver los relojes posteriores a $i+\tau$ un desplazamiento $d$ y un sitio que ganen en $Y_i$. La duración es $u'=u-\tau\ge u/2$, y el desplazamiento $b=m_j-m_i-d$ satisface $|b-cu'|\le 1+2C_2 z$. Por (CU) elegimos $r'$ en la ampliación tal que $v'(r')=b/u'$ y $|r'-r|\le C_{C_2} z/u$. Basta tomar $A$ suficientemente grande para que $r'$ quede con margen fijo en $K'$. Al usar (PuenteZ) en $r'$ y volver a $r$, la pérdida es
$$
u'v(r)-rb-[u'v(r')-r'b]\le C_{C_2} z^2/u\le z/8.
$$
Los tramos que empiezan en $X_i$ conservan la comparación anterior sin pérdida. En cada conexión se paga $z/8$ a lo sumo una vez. El resto de los éxitos se cobra como en (ExitoZ) con umbral $\theta_a z$ y suma de medias $\le C z$.

Para el fallo basta la cota de media $C_{C_2}u$ de un mayorante medible al comienzo del tramo. En efecto $0\le b\le C u$ por la elección de $A$, y (Paso) permite sumar los $U$ de todos los índices entre $m_i-\lceil C_2 z\rceil$ y $m_j$, antes de elegir $d$. La probabilidad condicional de fallo es $\le C u^{-8}$. Así sus contribuciones suman $\le C T L^{-8}\le C z$.

Ahora se pierde a lo sumo $3z/8$ por conexión además de los excesos. Si $k$ celdas son retenidas con suma $S$ de los $A_i$, se tiene $X_T-X_0\ge S-(k+1)3z/8-R$, con $\mathbb E R\le C z$. Como $kz\le S$, se deduce $\mathbb E S\le C z$. De ahí $\mathbb E[(A_i-z)^+]\le C L z/T\le C_{C_2} M z^{2-p}$. Esto prueba (Larga). No se condicionó en un ganador futuramente retenido al estimar el puente.

### 6.2. Casi máximos

Sea $K_z=\#\{i\in I:w_i+h_i\ge M_I-z\}$. Para cada $\epsilon>0$,
$$
\boxed{\mathbb P(K_z\ge e^{\epsilon z})\le C_\epsilon M z^{1-p},\qquad z\ge1.}
\tag{Muchos}
$$
Ésta es una mejora de (CasiN). En la formulación de $h$ determinista y $b$ aleatorio de esa estimación, cada sitio con $h_i+b_i$ a distancia a lo sumo $z$ del máximo produce al menos un sitio entre $i,i+1$ con $\max(h_j,h_{j-1})+a_j$ en el mismo rango, y cada sitio se repite a lo sumo dos veces. Se puede entonces usar (Muchos) con $\epsilon/2$ para $z$ grande.

**Prueba.** Usamos [multilineas.md](multilineas.md) §11.2 (EnsayoN). Hay $\tau\asymp_\epsilon z$ con $d=c\tau$ entero y
$$
\mathbb P\{H(\tau,d)+rd>\tau v(r)+3z\}\ge e^{-\epsilon z/2}.
$$
Aquí $H$ vale $-\infty$ sin acceso. Recordemos el insumo no elemental. [B] §3 con [A] (LPt), (Dual) da $L_c(\lambda)>\lambda g(c)$ para $\lambda>0$ pequeño. La cuenta del corredor y el paso de presión libre a puntual se revisan en el §11.2 citado. Para $\lambda<\epsilon/40$, el momento del premio centrado y exponenciado a ese parámetro llega a superar dos a algún tiempo $n/c$ con desplazamiento $n$. Por integración existe un exceso $a>0$ con probabilidad mayor que $e^{-2\lambda a}$. La desigualdad estricta persiste en un entorno al variar $c$ y $r$, manteniendo $n$ y $a$, por la continuidad de la forma y la constancia local casi segura al variar el tiempo en las $n+1$ filas. Un subcubrimiento finito y la concatenación de $\lceil3z/a\rceil$ pruebas en losas independientes dan la estimación. La elección no involucra $p,M$.

Si $N<e^{\epsilon z}$ el suceso de (Muchos) es vacío. Para $N\ge e^{\epsilon z}$ y $z$ grande se seleccionan antes de ver los relojes futuros al menos $K_z/(2d+1)$ candidatos a distancia a lo sumo $z$ del máximo con rectángulos de filas $[i,i+d]$ disjuntos en residuos. Dado el estado inicial, se pueden realizar las pruebas de (EnsayoN) independientemente en esos rectángulos. En $K_z\ge e^{\epsilon z}$ hay éxito en alguno con probabilidad al menos $1/2$. Entonces $M_d(\tau)-M_0(0)-\tau v_N>2z$, pues $v_N\le v$. El requisito de tamaño de período en (Larga) se cumple y si $z^p/M<C_3 z$ la cota de (Muchos) es trivial aumentando la constante. En el resto se usa (Larga) y se divide por $z/2$.

### 6.3. Intervalos espaciales de desviación lineal en períodos de tamaño polinómico

Para $A,B,\epsilon>0$ fijos y $N\le A z^2$, se tiene
$$
\mathbb P\{\exists i\bmod N,\ |d|\le A z:
|h_{i+d}-h_i+rd|>\epsilon z\}\le C_{A,B,\epsilon}z^{-B}.
\tag{PolLocal}
$$
En este paso no se usa la potencia variable de presión.

En efecto si $N\le A' z$ con $A'$ fijo grande usamos la cota de §7 de [multilineas.md](multilineas.md) previa a (RangoN), $\|\operatorname{osc}_i(h_i+ri)\|_q\le C_q N^{2/3+1/q}$, y tomamos $q$ suficientemente grande. En el resto repetimos el encaje final de §7 para dos destinos a distancia $|d|$. Precisamos los márgenes. Tomemos $\delta>0$ fijo pequeño con $\delta A<\epsilon/2$ y $r\pm\delta$ en la ampliación. Sea $t=N/10$. Elegimos $A'$ para que $A z\le\kappa\delta t/4$ y $A z<N/8$, con $\kappa$ la cota inferior de la secante de $v'$.

En una losa de duración $t$ se acoplan el perfil estacionario periódico y dos perfiles estacionarios de la recta a pendientes $r\pm\delta$ con los mismos relojes en los conos hacia ambos destinos. Los conos caben simultáneamente en un intervalo de ancho menor que $N$ salvo error exponencial en $N$ por [A] (Cam). En ese intervalo, al comienzo de la losa, se admiten oscilaciones corregidas menores que $bN$ para $b>0$ fijo suficientemente pequeño. El fallo es $O_l(N^{-l})$ para cada $l$, por (RangoN) y [F] (EspP) a potencia dos con unión en el intervalo. En las dos rectas y el anillo, el ganador hacia cada destino tiene desplazamiento a distancia menor que $\kappa\delta t/4$ de la característica respectiva con ese mismo orden de error. En efecto el ganador evaluado desde su recta cuesta a lo sumo $2bN$ de pérdida por la oscilación. Al evaluar también desde las dos rectas de pendiente desplazada en $\pm w_*$, [C] (Gauss) con tolerancia $bN$ en las tres da un error de velocidad $\le C w_*+C'b/w_*$. Se elige primero $w_*$ pequeño y luego $b$ pequeño.

Por el margen de posiciones, el origen del ganador de pendiente superior al destino derecho queda a izquierda del origen del ganador periódico al destino izquierdo. El intercambio de colas en su encuentro acota la diferencia de alturas del anillo, izquierda menos derecha, por encima mediante la diferencia de la pendiente superior. Para la cota inferior se usa la pendiente menor con los destinos invertidos. [F] (EspP) a potencia dos para la longitud $|d|\le Az$ da error $C e^{-c z}$ al pedir desviación $\le\epsilon z/2$ en ambas diferencias de la recta. El error determinista adicional es $\delta |d|\le\epsilon z/2$. Se absorbe la unión sobre los $O_A(z^3)$ pares tomando $l$ grande. Esto prueba (PolLocal).

### 6.4. Variación del máximo al trasladar los índices

En períodos arbitrarios, para $A,\epsilon>0$ fijos y $z\ge1$,
$$
\boxed{
\mathbb P\{\max_{|d|\le A z}|M_d(0)-M_0(0)|>\epsilon z\}
\le C_{A,\epsilon} M z^{1-p}.}
\tag{GiroLineal}
$$

Los períodos $N\le C_* z^2$ están cubiertos por (PolLocal), pues la diferencia de máximos se acota por el supremo de los incrementos de cada candidato. Tomamos $C_*$ suficientemente grande para usar (Larga) a las escalas fijas que siguen en los demás períodos. Podemos suponer $M z^{1-p}$ suficientemente pequeño según $A,\epsilon$, o la conclusión es trivial.

Tomamos $\tau=A_1 z$ con $A_1$ grande y $n=\lfloor c\tau\rfloor$. Desde el ganador inicial en $M_0(0)$ queremos alcanzar todos los destinos desplazados en $n+d$ con $|d|\le A z$. Elegimos en cada caso $s$ con $v'(s)=(n+d)/\tau$, manteniendo margen en la ampliación. El costo de volver a $r$ es a lo sumo $C(Az+1)^2/\tau\le\epsilon z/8$ tomando $A_1$ grande. Aplicamos (PuenteZ) y $B_\tau\le\sqrt\tau$. La excepción por puente de que el costo aleatorio supere $\epsilon z/8$ o falle el acceso es $O_{A,\epsilon}(z^{-6})$. Por unión, salvo error $C z^{-5}$,
$$
\min_{|d|\le A z}M_{n+d}(\tau)\ge M_0(0)+\tau v_N-\epsilon z/4 .
$$
En el otro sentido basta (Larga) a umbral $\epsilon z/4$ con $C_2$ suficientemente grande. Salvo error $C_{A,\epsilon} M z^{1-p}$, el máximo en los mismos desplazamientos es a lo sumo $M_0(0)+\tau v_N+\epsilon z/2$. Se usa Markov sobre el exceso. Los requisitos $\tau\le z^p/M$ y los de (Larga) con el umbral reducido se cumplen por la elección de $C_*$ y la pequeñez supuesta de $M z^{1-p}$. Las diferencias $M_{n+d}(\tau)-M_n(\tau)$ tienen conjuntamente la ley de $M_d(0)-M_0(0)$ por estacionariedad. Esto termina la prueba.

## 7. Entorno de contactos en la línea directa

Mantenemos la potencia de presión en todas las escalas de §6. Para $D\ge1$, en un instante ordinario definimos
$$
B_i(D)=\mathbf1_{\{\max_{|d|\le D}|h_{i+d}-h_i+rd|>\epsilon D\}} .
$$
Para cada $\epsilon>0$ se cumplen, uniformemente en $w,I,N,r$ y con las constantes de §6,
$$
\boxed{
\begin{aligned}
\mathbb P\{\exists i\in I:P_i>0,\ B_i(D)=1\}&\le C_\epsilon M D^{1-p},\\
\mathbb E\sum_{i\in I}P_i B_i(D)&\le C_\epsilon M D^{1-p}.
\end{aligned}}
\tag{Entorno}
$$
En la segunda desigualdad se pondera por el tamaño del salto. Las pruebas adaptan [multilineas.md](multilineas.md) §§13–14 a la línea directa y preservan la potencia de (Muchos) y (GiroLineal).

### 7.1. Inspección de los sitios que pueden ganar

Sea $T$ grande y $T'=(1+\zeta)T$, $0<\zeta\le1/2$. Dada una familia de sucesos $E_i$ de los relojes de $[0,T']$, con $\mathbb P(E_i)\le C_0 e^{-c_0T}$, se tiene
$$
\mathbb P\{\exists\, t\in[T,T'],\ i\in I:P_i(t)>0,\ E_i\}
\le C M T^{1-p}.
\tag{Inspeccion}
$$
Se incluyen los límites por izquierda y derecha de cada perfil en épocas de marca. La constante puede depender de $C_0,c_0$ pero no de $\zeta$. La misma estimación permite excluir que para algún contacto en ese intervalo un camino ganador hasta el candidato elegido tenga más de $C_4 T$ marcas, con $C_4$ grande fijo.

Para verificarlo, cuando $P_i(t)>0$ elegimos $e\in\{0,1\}$ con $h_{i-e}(t)=\max(h_i(t),h_{i-1}(t))$. Si un camino que realiza esa altura desde el tiempo cero cobra $k$ marcas y avanza $q$ sitios, su origen es $j=i-e-q$ y $0\le q\le k$. Entonces
$$
w_i+h_j(0)> M_0(t)-1-k\ge M_0(0)-1-k.
$$
Para $s\ge T$ entero formamos una nueva máscara sobre los residuos $j$ para los que hay un entero $0\le u\le s+1$ con $j+u\in I$ módulo $N$. Le asignamos el peso $\widetilde w_j=\max_u w_{j+u}$ sobre esos $u$, usando el levantamiento. Su torsión es $Nr$. El nuevo máximo inicial es
$$
L_s=\max_{0\le u\le s+1}(M_{-u}(0)+ru).
$$
Por (GiroLineal), $L_s\le M_0(0)+C_5s$ salvo error $C M s^{1-p}$. Si $k\le s$, el origen necesario está en el conjunto inicial con $\widetilde w_j+h_j(0)\ge L_s-(C_5+3)s$. Por (Muchos), para cada $\lambda>0$ fijo hay a lo sumo $e^{\lambda s}$ de esos orígenes salvo error $C_\lambda M s^{1-p}$. Los posibles $i$ para $k\le s$ pertenecen así a una lista de a lo sumo $(s+2)e^{\lambda s}$ sitios determinada por la entrada.

Usamos $s_0=\lceil A_0 T\rceil$ y $s_m=2^m s_0$ con $A_0$ grande fijo. Para $m\ge1$ un camino hacia $i$ o $i-1$ de más de $s_m/2$ marcas hasta algún $t\le T'$ se prolonga verticalmente al mismo sitio en $T'$. Para un sitio fijo este suceso cuesta $\le C e^{-c_4 s_m}$ por [A] (Cam). En el levantamiento periódico la exploración de cada palabra usa Markov fuerte en los relojes invertidos, incluso al volver a un residuo. Un camino visto justo antes de una marca puede prolongarse permaneciendo en su fila en esa marca. Se usa la lista para $s_m$ en el rango $s_m/2<k\le s_m$, y la lista para $s_0$ con los eventos $E_i$ para $k\le s_0$. Elegimos $\lambda<c_4/2$ y $\lambda<c_0/(4A_0)$. Las listas dependen sólo de la entrada, independiente de los relojes del intervalo, y las probabilidades de las excepciones iniciales forman una serie dominada por $C M T^{1-p}$ pues $p\ge2$. Esto prueba (Inspeccion) y el control de las longitudes tomando, por ejemplo, $C_4=A_0+1$.

### 7.2. Control simultáneo en un intervalo temporal

Ponemos $T=L_0D$, con $L_0$ suficientemente grande según $\epsilon$, y $\alpha=\min(1,\epsilon)/(40 L_0)$. Fijaremos $\zeta>0$ pequeño según $\epsilon,L_0$ y otras constantes locales. En este apartado suponemos $N>C_* T^2$, con $C_*$ grande fijo. Probaremos
$$
\mathbb P(\mathcal A)\le C_\epsilon M T^{1-p},\qquad
\mathcal A=\{\exists t\in[T,T'],\ i\in I:P_i(t)>0,\ B_i(D,t)=1\}.
\tag{IntervaloZ}
$$
Aquí $B_i(D,t)$ se calcula en $h(t)$, y también se cuentan los valores por izquierda. Se puede suponer $M T^{1-p}$ suficientemente pequeño según las constantes fijas o el enunciado es trivial.

**Puentes a sitios vecinos.** Se fija $\delta>0$ pequeño, $\delta\le1/L_0$, de modo que en cada sitio fijo $i$, salvo error $C e^{-c_1T}$, desde todos los sitios $j=i-e-q$ con $e=0,1$ y $|q-cT|\le\delta T$, hasta todos los destinos $i+d$ con $|d|\le D$, haya un camino en $[0,T]$ de premio al menos
$$
T v(r)-r(i+d-j)-\alpha T .
$$
En efecto, para $m=i+d-j$, $m/T$ está en un compacto interior de velocidades y se toma $s$ con $v'(s)=m/T$. La pérdida determinista por (CU) es $\le C T(\delta+2/L_0)^2$. Se elige $L_0$ grande para que esto sea menor que $\alpha T/2$. La falta de acceso y el déficit restante mayor que $\alpha T/2$ cuestan exponencialmente poco en $T$, por [C] (Pto) a tolerancia lineal fija o por el argumento de losas de [multilineas.md](multilineas.md) §13.3. Los rectángulos necesarios no repiten residuos y se absorbe la unión en $O(T^2)$ pares.

**Localización de los caminos ganadores.** Elegimos $w_*>0$ pequeño, después $0<\alpha_1\le\alpha$ pequeño y finalmente $\zeta>0$ pequeño con
$$
C w_*+6\alpha_1/w_*<\delta,\quad
\zeta\sup_{s=r,r\pm w_*}v(s)\le\alpha_1,\qquad
\zeta V\le\alpha/4 .
$$
En el primer requisito $C$ domina la cota de parábola superior de (CU). Para $T$ grande, salvo error $C_\epsilon M T^{1-p}$, se cumplen
$$
\begin{aligned}
M_0(T)&\ge M_0(0)+T v(r)-\alpha_1T,\\
M_0(T')-M_0(T)&\le\alpha T,\\
\max_{|u|\le C_4T+2}|M_u(0)-M_0(0)|&\le\alpha_1T,\qquad
\max_{|u|\le D}|M_u(T')-M_0(T')|\le\alpha T .
\end{aligned}
$$
Para la primera se usa (PuenteZ) desde el ganador inicial al desplazamiento $n=\lfloor cT\rfloor$, con $B_T\le\sqrt T$, y (GiroLineal) a tiempo $T$ para volver de $M_n(T)$ a $M_0(T)$. Aquí el puente minorante usa $v(r)$, no hay que estimar $v-v_N$. Para la segunda se usa (Larga) en la losa desde $T$ con $\tau=\zeta T$ y umbral $\alpha T/4$, aplicando Markov al exceso. Los dos últimos controles son (GiroLineal). Todos los requisitos de (Larga) están cubiertos al elegir $C_*$ grande y pedir $M T^{1-p}$ suficientemente pequeño.

Para $t\in[T,T']$ y $i$ en contacto tomamos $e,q,k,j$ como en §7.1. Salvo los errores de ese apartado, $k\le C_4 T$. Con $u=e+q$, el peso inicial cumple
$$
w_i+h_j(0)\le M_{-u}(0)+ru\le M_0(0)+\alpha_1T+rq+|r|.
$$
Por el contacto y el minorante de $M_0(T)$, resulta
$$
k+rq\ge T v(r)-2\alpha_1 T-1-|r|.
$$
En el otro sentido, para cada $i$ fijo, salvo error exponencial en $T$, todo camino a $i$ o $i-1$ hasta $T'$ cumple
$$
k+s q\le T'v(s)+\alpha_1T\le T v(s)+2\alpha_1T
\qquad(s=r,r\pm w_*).
$$
Basta el cono de Poisson y [C] (Gauss) completando a la recta, ya que el cono cabe en $N$ salvo error exponencial. El camino al tiempo $t$ se prolonga verticalmente. Por (Inspeccion) se excluyen estos fallos y los de los puentes a vecinos simultáneamente para todos los sitios con contacto. Restar el minorante en $r$ de los mayorantes en $r\pm w_*$ da $|q/T-c|\le\delta$ por la elección de parámetros.

**Comparación.** Los puentes a vecinos y el no decrecimiento de cada altura de $T$ a $t$ implican
$$
h_{i+d}(t)\ge h_j(0)+T v(r)-r(q+e+d)-\alpha T
\ge h_{i-e}(t)-r(e+d)-3\alpha T .
$$
En sentido opuesto se tiene
$$
w_i+h_{i+d}(t)+rd\le M_d(T')\le M_0(t)+2\alpha T
<w_i+h_{i-e}(t)+1+2\alpha T .
$$
Aplicando ambas comparaciones a $d$ y a cero, el módulo de $h_{i+d}(t)-h_i(t)+rd$ es a lo sumo $5\alpha T+1+|r|<\epsilon D$ para $D$ grande. Las desigualdades admiten también los valores izquierdos. Esto demuestra (IntervaloZ).

### 7.3. Ponderación por el tamaño del salto

La primera línea de (Entorno) se sigue directamente de (IntervaloZ) cuando $N>C_* T^2$. En ese caso, por compensación de los saltos de $M_0$ en $(T,T']$,
$$
\begin{aligned}
\zeta T\,\mathbb E\sum_{i\in I}P_i B_i(D)
&\le \mathbb E[(M_0(T')-M_0(T))\mathbf1_{\mathcal A}]\\
&\le (\zeta V+\alpha/4)T\,\mathbb P(\mathcal A)
+\mathbb E[M_0(T')-M_0(T)-\zeta T v_N-\alpha T/4]^+\\
&\le C_\epsilon M T^{2-p}.
\end{aligned}
$$
La última desigualdad usa (Larga). El evento $\mathcal A$ sólo se introduce tras sumar los saltos, sin usarlo como integrando previsible. Si $M T^{1-p}$ no es pequeño basta la cota $V$ para la media total. Dividiendo por $\zeta T$ obtenemos la segunda línea de (Entorno).

Cuando $N\le C_*T^2$ se usa (PolLocal) con $z=D$ y constante ampliada. La primera línea resulta para cualquier potencia inversa fija. Para la segunda, $P_i\le1+\eta_i^+$, (MomN) y Cauchy–Schwarz permiten multiplicar la raíz de esa probabilidad por $C N$. Basta tomar $B=10$ en (PolLocal). Esto completa la prueba.

## 8. Dos períodos y máximos penalizados en la ley de un contacto

Para (Doble) sea $\mathbb E_*$ la esperanza obtenida sumando los $2N$ contactos con sus pesos $p_i$, evaluando cada funcional en el índice $i$ correspondiente y dividiendo por $v_{2N}(r)$. Esta es la ley por unidad de aumento del máximo al evolucionar la línea directa. Denotemos por $J$ el sitio así elegido. Para $D\ge1$,
$$
\boxed{
\mathbb P_*\left\{\max_{|d|\le D}
\max\big(|h_{J+d}-h_J+rd|,\ |a_{J+d}-a_J-rd|\big)>\epsilon D\right\}
\le C_\epsilon M D^{1-p}.}
\tag{DosPerfiles}
$$
En efecto, para $h$ aplicamos (Entorno) condicionalmente en $b$. Para $a$ fijamos $h$ y plegamos como en §5. El suceso sobre $a$ en sitios opuestos es idéntico por la torsión, y la suma de sus dos pesos es a lo sumo dos veces el peso plegado. La reflexión en el perfil directo $a_{-i}$ cambia el signo de $d$ y da la corrección indicada. Se suma por unión y se usa $v_{2N}\ge1$. En ambos sentidos la ley utilizada en (Entorno) es la ordinaria antes de introducir los pesos.

Para $p>2$ en particular,
$$
\mathbb E_*\sup_{d\in\mathbb Z}
\left[
\max\big(|h_{J+d}-h_J+rd|,\ |a_{J+d}-a_J-rd|\big)
-\epsilon |d|
\right]^+
\le C_\epsilon\left(1+\frac{M}{p-2}\right).
$$
Para comprobarlo, al pedir que el máximo penalizado supere $x\ge1$, los índices con $|d|\le x$ se cubren con (DosPerfiles) a $D=x$ y tolerancia uno. Los restantes se cubren con $D=2^j x$, $j\ge1$, y tolerancia $\epsilon/2$. La suma de las probabilidades es $\le C_\epsilon M x^{1-p}$ y se integra. Por [G] (Pol) se obtiene así primera media uniformemente acotada en el período, para todo compacto interior. El control es por una tolerancia lineal fija y no excluye contactos opuestos con perfiles típicos en esa tolerancia.
