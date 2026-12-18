# Un retorno y dos llegadas bajo las leyes armónicas

**13 de diciembre de 2026.** Para aplicar [158] a [147] se deben conservar el orden exterior y las dos restricciones de supervivencia. Los dos orígenes del factor asociado al orden serán la reflexión en tiempos alejados y la unicidad de la última caída del máximo privado en tiempos próximos.

## 1. Ley, muestras y afirmación

Fijemos $P_0>0$, $\eta>0$ y usemos
$$
 \begin{gathered}
       1\le h\le\lambda^{1/2-\eta},\quad d=h^2,\quad
       h\le b\le K_1 h,\quad b\ \text{entero},\\
       1\le\mu\le1+\lambda^{-1/2},\qquad q=\mu^{-1},\qquad
       128d\le t\le T\le\lambda^{P_0}.
 \end{gathered}
$$
Las constantes $K_0,K_1\ge1$ son polilogaritmos deterministas. Usamos $K$ para otros polilogaritmos que pueden aumentar y admiten dependencia de los parámetros fijos y de los anteriores. En el producto de [147, §§1–2] a tasas $\mu$, con $l_-=b,l_+=b+1$, multiplicamos la ley por $H_q[b]H_q[b+1]$. Llamamos $\mathcal M_{\mu,b}$ a esta medida finita. Hasta $T$ se calcula en dos palabras libres de [146, §1] con peso
$$
               \prod_{\pm}\mathbf1_{E_{l_\pm}^\pm(T)}
                                 H_q(\mathbf a^\pm(T)),             \tag{1}
$$
donde $\mathbf a=(a,a_2,c)$ designa las tres holguras ordenadas de esa nota. El proceso de letras se continúa después de una posible muerte para escribir las holguras sin restricción, conservando el indicador en el peso.

En tiempo físico en $[-T,T]$ las letras libres son cuatro relojes independientes $E,i,j,F$ en ese orden, con una marca **añadida** de $F$ en cero. Las tasas de $E,F$ son $\mu$ y las de $i,j$ son uno. En el pasado, contando desde cero, $P=E,Q=F,N_1=j,N_2=i$, y en el futuro $P=F,Q=E,N_1=i,N_2=j$, sin incluir en estas cuentas la marca añadida. Las funciones $A,C$ de [145, (4)] varían por $+1,-1$ en $E,F$, respectivamente, con $A(0-)=C(0-)=0$. El orden $\mathcal O^\pm(t)$ de [146, §3] en ambos semiejes equivale a que $A+C\le0$ en $[-t,t]$ y $A+C\le-1$ después de la caída en cero. Se incluyen los lados en cada marca.

Denotemos por $\mathcal B_h(t)$ el siguiente suceso, leído hasta $t$.

1. Se cumplen los dos órdenes $\mathcal O^\pm(t)$.
2. En las cuatro filas de $[-t,t]$ existen los óptimos $X,Y$ de las dos clases de [158, §1], ambos a déficit $\le K_0$ del libre de las cuatro filas. Las llegadas $u,v$ de esa nota existen y cumplen $d\le |u-v|\le4d$, admitiendo también $|u-v|<1$ si $h=1$.
3. Todas las marcas de las dos filas interiores que usan $X,Y$, y la marca de $F$ en $v$, están en $[-t/2,t/2]$.

Para $1\le R\le t/4$ sea $\mathcal R(R,T)$ el suceso de que, en alguno de los lados, $a(s)\le3b+2$ para algún $s\in[R,T]$. Se tiene
$$
 \begin{split}
       \mathcal M_{\mu,b}(\mathcal B_h(t))&\le K/h,\\
       \mathcal M_{\mu,b}(\mathcal B_h(t),\mathcal R(R,T))
                         &\le \frac K h\min(1,h/\sqrt R)
                                    \qquad (R\le\lambda).
 \end{split}                                                       \tag{2}
$$
En particular el segundo control no requiere que los óptimos ensayados se calculen hasta la hora terminal del peso.

## 2. Reglas para dominar el peso

En la ley libre, salvo fallo de potencia arbitraria, en todo intervalo de longitud $s\le100d$ los conteos de cada reloj difieren de $s$ en a lo sumo $K h$. Basta Chernoff en malla entera, aumentar los extremos por monotonía y usar $(\mu-1)d\le h$. Incluimos en esta regularidad también intervalos del proceso trasladado cuando se prolonga la ley libre en un tramo de longitud $d$ a cada lado. La unidad añadida no molesta. En todo uso de esta regularidad el peso (1) queda acotado por un polinomio en el conteo total y $b$, por [146, (1)]. Esto permite descartar las excepciones a cualquier potencia en los integrales. Las cotas necesarias de regularidad se retirarán antes de condicionar dentro de una ventana.

En tales intervalos la variación de cada coordenada de $\mathbf a$ es $\le K h$. En efecto los incrementos de $T_1,T_2$ de [146, §1] están entre el conteo de la última letra de su palabra y el libre en el intervalo sobre las letras que la componen, al ser no decrecientes los niveles de las longitudes. Ambos extremos son $s+O(Kh)$ por particiones en a lo sumo tres tramos. El mismo argumento vale desde un estado ordenado arbitrario, o directamente se inicializan los niveles $Q,T_1,T_2$ con diferencias que dan ese estado. Por otra parte la evolución libre desde vectores ordenados es monótona coordenada a coordenada y conmuta con traslaciones comunes. Para la monotonía, al bajar una coordenada por la letra elegida se baja también cada coordenada anterior empatada con ella. Si una coordenada del estado superior coincide con la del inferior y baja por un empate, se da el mismo empate en el inferior por el orden de los índices. La letra que suma uno a todas conserva el orden. Esto prueba las dos propiedades, aun atravesando cero sin matar.

Por ello, si en un instante determinista de un lado el estado vivo pertenece a $[0,L]^3$, $L=\lceil K_2 h\rceil$ suficientemente grande, se puede mayorar el peso restante de ese lado por el de una evolución libre desde $(L,L,L)$ en las mismas letras posteriores, con supervivencia hasta el fin y valor terminal de $H_q$. Usamos que $H_q$ es creciente en las tres entradas. La integral del nuevo peso sobre las letras posteriores es $H_q[L]\le K h^3$ por armonicidad. La distancia coordenada a coordenada entre los dos estados queda a lo sumo $L$ en el futuro. Luego si se exige además un retorno de la evolución original a $a\le3b+2$ a partir de una demora $\ge c_0R$, la integral del peso mayorante con la condición necesaria de retorno a $a\le3b+2+L$ cuesta a lo sumo
$$
                     K h^3\min(1,h/\sqrt R) .                      \tag{3}
$$
Basta aplicar [146, (3)] a la ley transformada desde $(L,L,L)$ con inicio del ensayo $c_0R$, para $0<c_0\le1$ y $R\le\lambda$. Si $c_0R<L^2$ o $c_0R<1$ se usa la cota total y se aumenta el polilogaritmo. Se admite cambiar $L$ y el umbral de retorno por otros múltiplos polilogarítmicos de $h$.

## 3. Llegadas alejadas

Primero, en el suceso ensayado, la coordenada $c$ en el lado de las llegadas es $\le K h$ cerca de éstas si $|u|\ge8d$. Damos la verificación. Con el orden exterior, al restar el libre de sólo $E,F$ en $[-t,t]$ se obtienen [145, (1)] y la primera línea de [145, (2)] con $L^\circ=0$. En particular $x,y\ge G-K_0$, $z\le G$. Se admite $z=-\infty$ si falta la clase de ambas visitas. Cada empalme que da una cota inferior para $z$ construye de hecho una palabra de esa clase. El prefijo de $Y$ antes de $u$ recoge todos los puntos de $E$ anteriores y el sufijo de $X$ desde $v$ recoge todos los de $F$ desde $v$ inclusive, por optimalidad en sus clases.

Si $v<u$ podemos unir el prefijo de $X$ anterior a $v$ y el sufijo de $Y$ desde $u$, agregando todos los puntos de $i$ en $(v,u)$. Así
$$
          z\ge x+y-A(u-)-C(v-)+N_i(v,u).
$$
Restando el incremento de $A$ sobre esa misma longitud, $A(v-)+C(v-)\ge-2K_0-Kh$. Si $u<v$ y $X$ tiene una marca de $i$ antes de $u$, se une $X$ hasta antes de $u$ e $Y$ desde $u$. Se pierden a lo sumo $N_i(u,v)$ marcas interiores y
$$
             A(u-)+C(v-)\ge x+y-z-N_i(u,v).
$$
Al recuperar $C(u-)-C(v-)$ resulta $A(u-)+C(u-)\ge-2K_0-Kh$. Si $X$ empieza a usar $i$ en $u'\in(u,v)$, tenemos
$$
   x\le A(u'-)+C(v-)+N_i[u',v).
$$
Se usa la cuenta en su propia longitud para obtener $A(u'-)+C(u'-)\ge-K_0-Kh$. En todos los casos $P-Q$ es el opuesto de $A+C$ salvo la unidad en el futuro y el convenio de lados. La variación en §2 prueba la afirmación.

Agrupemos en cada lado según $j_0=\lfloor |u|/d\rfloor\ge8$. Usamos como $I_0$ de [158] la franja de radios $[(j_0-4)d,(j_0+5)d]$ del lado correspondiente. Su ampliación $I_1$ tiene extremos radiales
$$
                   t_0=(j_0-5)d,\quad t_1=(j_0+6)d .
$$
Está dentro de $[-t,t]$ por la tercera condición de §1 y no toca el origen. En $t_0,t_1$ se tiene $c\le K h$ por lo que acabamos de probar. Antes de $I_1$ sólo conservamos $\mathcal O(t_0)$ y $P(t_0)-Q(t_0)\le Kh$. Bajo la ley libre su probabilidad es
$$
                     \le (K/h)\,(1+j_0)^{-3/2}.                   \tag{4}
$$
Para justificarlo, a tiempo $s\ge1$ la densidad de masa del paseo $P-Q$ con orden y extremo $r\ge0$ es $p_s(r)-p_s(r+2)$ por reflexión en $-1$, donde $p_s$ es la masa sin orden. Esa diferencia vale $(r+1)p_s(r+1)/(\mu s)$, restando en la serie $\sum_{a\ge0}e^{-2\mu s}(\mu s)^{2a+r}/(a!(a+r)!)$ después de trasladar el índice de la segunda masa. Además $\max_r p_s(r)\le C/\sqrt s$ por el átomo de Poisson. Sumar hasta $Kh$ y usar $t_0\ge c j_0d$ da (4). En el otro lado conservamos $\mathcal O(d)$ que cuesta $\le C/h$ por la misma reflexión sumando hasta infinito.

Desde $t_1$ en el primer lado y $d$ en el otro mayoramos por estados $(L,L,L)$ de §2. En efecto las tres coordenadas están entre cero y $c$, y para el otro lado basta la variación hasta $d$. El peso mayorante posterior y los dos ensayos previos recién indicados no leen el interior de $I_1$. El suceso necesario de [158] en $I=[-t,t]$ cuesta condicionalmente $\le K h^{-5}$. Retiramos todas las restricciones originales salvo las necesarias antes de integrar, incluyendo la regularidad usada para deducirlas. Resulta un precio por índice $j_0$ a lo sumo
$$
   (K/h)(1+j_0)^{-3/2}(C/h)\cdot K h^{-5}\cdot K h^6
                         \le (K'/h)(1+j_0)^{-3/2}.
$$
Esto suma para la primera línea de (2). Para la segunda basta tratar $R\ge 100d$. En $j_0d\ge R/2$, la suma de los factores $(1+j_0)^{-3/2}$ da el factor adicional $C h/\sqrt R$. En los demás, $t_1\le3R/4$ y $d\le R/4$. Se paga (3) en el lado del retorno, sumando las dos opciones. Esa restricción del mayorante tampoco lee el interior de la ventana y da el mismo factor con pérdida polilogarítmica.

## 4. Llegadas centrales y unicidad de la caída

Para $|u|<8d$ tenemos las dos llegadas en $[-12d,12d]$. Aquí no basta perder los dos factores del orden en (4) y en el lado opuesto. Los recuperamos juntos con Mecke.

En la integral (1) para este caso trasladamos todo el origen a $s$ y promediamos en $0\le s\le d$ con $ds/d$. Así las palabras se leen en $[s-T,s+T]$ y la marca añadida de $F$ está en $s$. Podemos realizar las cuatro filas libres en el intervalo fijo $[-T,T+d]$, con las mismas tasas y la orientación física común. La traducción no cambia la integral. Por Mecke el promedio es la integral en esas cuatro filas, **sin** marca añadida, de
$$
 \frac1{\mu d}\sum_{s\in F\cap[0,d]}
       \mathbf1_{\{\text{condiciones al tomar la caída en }s\}}\,
         \prod_{\pm}\mathbf1_{E_{l_\pm}^\pm(T)}
                           H_q(\mathbf a^\pm(T)).                  \tag{5}
$$
En cada término las holguras se leen desde $s$ sin la marca allí y la condición de las cadenas sí utiliza esa marca. Los fallos de regularidad se pueden quitar antes o después de este paso por momentos del total.

Hay **a lo sumo un término no nulo**. En efecto la función que gana uno en cada marca de $E$ y pierde uno en cada marca de $F$, con un origen de alturas común, debe alcanzar su máximo en el lado izquierdo de $s$ en $[s-t,s+t]$ y ser estrictamente inferior a él después de $s$ en ese intervalo. Dos elecciones $s_1<s_2$ se incluirían una a otra con los dos lados, por $t\ge128d$, en contradicción con esa desigualdad estricta.

Las condiciones implican para cualquier término no nulo el mismo ensayo de [158], en las palabras sobre el intervalo fijo
$$
                I=[-3t/4,3t/4],\qquad I_0=[-12d,13d].
$$
En efecto $I$ está dentro de $[s-t,s+t]$ y contiene $[s-t/2,s+t/2]$, así que al restringir $X,Y$ se conservan todas sus marcas interiores y ambas llegadas. Las partes que se pierden son exactamente todas las marcas de $E$ antes de $I$ y todas las de $F$ después de $I$ para las dos cadenas, por optimalidad. Cualquier mejora en la clase respectiva se extendería por esas mismas marcas, y también el libre de $I$ se puede extender agregándolas. Esto conserva la optimalidad de clase y el déficit $\le K_0$. Las llegadas filtradas en §1 satisfacen las condiciones de [158]. Por tanto el precio en el interior de $I_1=[-13d,14d]$ es $\le K h^{-5}$ con exterior arbitrario. En particular no se requiere aplicar esta cota después de elegir $s$.

Construimos un único peso mayorante para todos los posibles $s$, sin usar $I_1$. En cada lado usamos el tramo común de radios de tiempo físico entre $16d$ y $T-d$, es decir, desde $\pm16d$ hasta $\pm(T-d)$ en la orientación correspondiente. En la regularidad los estados vivos a la entrada de estos tramos tienen coordenadas en $[0,L_0]$ con $L_0=\lceil K_3 h\rceil$, por §2. Al final del tramo común queda una longitud de a lo sumo $2d$ hasta el extremo real, donde el cambio en cada holgura tiene módulo $\le L_0$, aumentando $K_3$. Desde el estado $(2L_0,2L_0,2L_0)$ al principio del tramo común, la evolución domina a la real allí por al menos $L_0$ y a lo sumo $2L_0$ en cada coordenada. Por monotonía de $H_q$ el peso de supervivencia y valor terminal en el tramo común domina así el peso de todo el lado hasta el extremo real. La integral de este mayorante en ambos lados es $\le K h^6$.

Para el retorno con $R\ge100d$ se puede exigir en uno de los dos tramos comunes que su primera coordenada baje hasta $\le3b+2+3L_0$ tras una demora de al menos $R/2$. En efecto, desde el origen trasladado hasta el comienzo del tramo común transcurre a lo sumo $17d$. Si el retorno se da en la parte sobrante al final, basta ensayar el final del tramo común, por la cota de variación y $T\ge t\ge4R$. De nuevo (3) da el precio adicional $\le K h/\sqrt R$, pues el mayorante sólo utiliza tramos de longitud fija y origen fijo.

En (5) usamos la unicidad, el ensayo en $I$ y este mayorante. El precio total es $\le(\mu d)^{-1} K h^{-5} K h^6\le K'/h$ sin retorno, y con retorno se conserva el factor adicional. Esto termina (2). La unicidad sirve en (5) después de pasar a una ventana y dos pesos comunes. Contar por separado cada origen potencial en una longitud $d$ perdería dos potencias de $h$.
