# Antigüedad del contacto y distancia en variación total de una capa

## 1. Cotas bilaterales

Precios deterministas $r$ en un compacto interior, equilibrio ordinario bilateral de gradientes enteros con los relojes de tasa uno. Usamos $j=v(r)$, $c=v'(r)$ y $B_T,R_T=B_T^2$ de [22](../prueba/22_escalas.md). Para $n\ge1$, $T\ge1$, $a<b=a+n$, sean
$$
  \mathcal I_n(T)=\int_{u<-T} I_{ab}\,d\lambda,\qquad
  \mathcal B_n(T)=\int_{u<-T} B_{ab}\,d\lambda,\qquad
  x_n(T)=\min(1,n/R_T).
$$
Los destinos se leen en el presente, $\lambda$ es el producto del fondo ordinario, tiempo $u$ y conteo en la fila $i$ del ensayo de dos inserciones. Los pesos son los de [09](../prueba/09_intercambio.md) y [17](../prueba/17_contactos.md). Con constantes locales, sin (CU), se tiene
$$
 \begin{aligned}
         d x_n(T)&\le\mathcal B_n(T)\le 2\mathcal I_n(T)
                                    \le C x_n(T),\\
         \nu_n(-u>T)&\asymp x_n(T),\\
   \|\Pi_T^a-\mu_r\|_{\mathrm{TV},[a,b]}&\asymp x_n(T).
 \end{aligned}
 \tag{Antigüedad}
$$
En la última línea se emplea la ley de una capa virtual de respuesta y la convención de variación total de [retirada](retirada.md), §1. La misma cota vale para toda lista finita que contenga el ancla y tenga diámetro $n$, comparando los perfiles en dicha lista. El máximo espacial de los efectos de una **sola** inserción también se determina en orden exacto,
$$
                   \mathbb E M(T)\asymp R_T^{-1},
$$
donde $M(T)$ es la amplitud máxima de [08](../prueba/08_umbral.md).

La novedad necesaria es un mayorante del contacto viejo para vecinos. Se prueba estimando juntos todos los pares vecinos de un intervalo de longitud $R_T$. El factor por número de pares se evita en el último conteo de [15](../prueba/15_aristas.md) gracias a la integralidad de los déficits y a los caminos disjuntos de [33](../prueba/33_ramas.md). Sólo se necesita (Separación-interior) de [37](../prueba/37_borrar.md) para el minorante.

## 2. Dónde puede haber un salto estricto de premios

Fijemos $\mathcal W$ de $\lfloor R_T\rfloor+1$ destinos consecutivos. Basta tratar $T$ grande. Corte común en $-T$. En una sola realización escribimos
$$
 U(k,z)=h_k(-T)+H_{-T,0}(k,z),\quad
 V_z=\max_k U(k,z)=h_z(0),\quad d_k(z)=V_z-U(k,z).
$$
El déficit es entero no negativo o $+\infty$. Sea $r_z$ la menor fila inicial ganadora. En este argumento combinatorio $r_z$ no es un precio. Es no decreciente en $z$ por cruce. Sea $K$ el número de sus valores en $\mathcal W$.

Con tolerancia entera $b_0\ge0$ llamamos activa la pareja $z,z+1$ en $\mathcal W$ si hay $k<l$ con
$$
 \begin{gathered}
   d_k(z)\le b_0,\qquad d_l(z+1)\le b_0,\\
   U(k,z)+U(l,z+1)>U(k,z+1)+U(l,z).
 \end{gathered}
 \tag{Pareja-activa}
$$
Sea $P_{b_0}$ la mayor cantidad de caminos disjuntos en posiciones a través de toda la losa, cada uno con destino en $\mathcal W$ y puntaje desde el perfil a distancia $\le b_0$ del máximo correspondiente. Se impone disjunción también en las caras de una marca. No se prescribe en qué filas empiezan. Si $N_{b_0}$ cuenta las parejas activas, afirmamos que
$$
                 N_{b_0}\le K-1+2K(b_0+1)^2 P_{b_0}.
 \tag{Contar-parejas}
$$

### Separar un bloque de ganador fijo

A lo sumo $K-1$ parejas atraviesan la frontera de dos bloques. Dentro de uno de los bloques sea $r_*$ su ganador común. Para filas $k\le r_*$, el déficit $d_k(z)$ es no decreciente de izquierda a derecha. Si hay acceso a la salida posterior, se cruza con el camino de $r_*$ a la salida anterior, lo cual da el acceso anterior y la comparación. Para $l\ge r_*$ ocurre lo mismo al leer en el sentido opuesto.

Cada pareja activa en ese bloque tiene al menos uno de estos testigos

- una fila $k<r_*$ con $d_k(z)\le b_0$ y $d_k(z+1)>d_k(z)$,
- una fila $l>r_*$ con $d_l(z+1)\le b_0$ y $d_l(z)>d_l(z+1)$.

En efecto la comparación estricta dice que la suma de los dos déficits cruzados excede la suma original. La monotonía anterior obliga al lado indicado para cualquier aumento. También sirve si falta algún acceso cruzado.

### Testigos del primer lado

Elegimos una sola fila testigo por pareja de este tipo y las enumeramos en orden creciente de $z$. Si en la pareja de $z$ se usó $k$, cualquier $k'\le k$ de déficit finito en $z+1$ satisface
$$
                d_{k'}(z+1)-d_{k'}(z)
                   \ge d_k(z+1)-d_k(z)\ge 1 .
 \tag{Heredar-salto}
$$
Para $k'<k$ se cruzan un camino de $k'$ a $z+1$ y otro de $k$ a $z$, que dan también los accesos faltantes. Para $k'=k$ se usa la propia condición. La segunda desigualdad usa la integralidad.

En cualquier subsucesión de filas no creciente, la última fila tiene déficit finito en todos los pares previos hasta su propia salida por la monotonía hacia $r_*$. Hereda todos los aumentos anteriores por (Heredar-salto), de modo que hubo a lo sumo $b_0$ anteriores en esa subsucesión. Separamos la lista en a lo sumo $b_0+1$ sublistas estrictamente crecientes, agrupando por la longitud de la mayor subsucesión no creciente que termina en cada índice. Dos índices de igual longitud llevan filas estrictamente crecientes, pues en otro caso podría prolongarse la subsucesión anterior.

Dentro de una sublista creciente separamos en clases por la posición módulo $b_0+1$. Para dos miembros de la misma clase $(k,z),(k',z')$ con $z<z'$ se tiene
$$
                    d_k(z')\ge d_k(z)+b_0+1 .
$$
En efecto si es finito se heredan los saltos en por lo menos $b_0+1$ parejas de la sublista, desde la de $z$ hasta antes de la de $z'$, y en los huecos el déficit no baja. Como $d_{k'}(z')\le b_0$, resulta
$$
             U(k,z)+U(k',z')>U(k,z')+U(k',z).
$$
Dos caminos óptimos para las parejas diagonales de esta última comparación no pueden tocarse, pues el intercambio daría la desigualdad opuesta. Las trayectorias escogidas de una clase son por tanto disjuntas y cada una tiene déficit a lo sumo $b_0$. Hay a lo sumo $P_{b_0}$ por clase. El caso del segundo lado se prueba invirtiendo los órdenes de ambas listas de filas, lo cual conserva las comparaciones de cruce y la prueba con accesos infinitos. Esto demuestra (Contar-parejas).


## 3. Momentos de la cuenta

Para cada $p<\infty$, $p\ge1$, se tiene
$$
                \|N_{b_0}\|_p\le C_p(1+b_0)^6 .
 \tag{Activas}
$$
Por (Orígenes) se tienen todas las normas de $K$. Veamos que $\|P_{b_0}\|_p\le C_p(1+b_0)^4$.

Usamos coordenadas transversales en unidades $R_T$ respecto de una característica que termine en la ventana. Restando el valor del sitio más cercano al eje, el perfil inicial centrado por el precio y dividido por $B_T$ satisface
$$
                     |f(x)|\le W(1+|x|)^{3/4},
                         \qquad \|W\|_p\le C_p
$$
para todo orden fijo. En efecto, en radio $2^l$ la norma del supremo es $\le C_p 2^{l/2}$ por (Difusivo) y la suma con denominador $2^{3l/4}$ converge. Por (Todos-tramos) y (Conexión) de [24](../prueba/24_tramos.md), en cada salida de la ventana hay un camino con premio centrado en unidades $B_T$ al menos $-C V$ y oscilación $\le C V$, con $V\ge1$ de todas las normas uniformes. Para la oscilación se suman ambas cotas con el mismo extremo. Por tanto el puntaje incluyendo $f$ es al menos $-C[V+W(1+V)^{3/4}]$. Para cualquier camino hacia esa ventana con oscilación $D$ el premio centrado se acota por arriba por $C V-k D$, y la entrada por $C W(1+D)^{3/4}$. Al exigir déficit $\le b_0$ en las unidades físicas se sigue, absorbiendo el término sublineal, que
$$
 D\le C(1+V+W^4+b_0),\qquad
 Z_r(\pi)/B_T\ge-C(1+V+W^4+b_0).
$$
Para la segunda cota se resta el techo del dato en el radio ya obtenido. Usamos $B_T\ge1$ a $T$ grande.

Si hay $k'$ trayectorias disjuntas de ese tipo, están ordenadas y sus cobros son disjuntos. Por (Grupo) de 33 con $m=\lceil\sqrt{k'}\rceil$ y el corte de los dos parámetros de radio y piso en $C_2(k')^{1/4}$, se obtiene para $k'$ grande
$$
   \mathbb P(P_{b_0}\ge k')
       \le e^{-d(k')^{3/2}}+
           C_q(1+b_0)^q(k')^{-q/4}
$$
para todo $q$ fijo. En efecto $k'\le1+R_T$ basta porque los destinos son distintos, y entonces $T/m\ge s_0$ al ser $T$ grande. Al sumar se usa además la cota uno hasta $k'=(1+b_0)^4$ y $q>4p$ después. Queda la norma anunciada. Por Hölder y (Contar-parejas) se obtiene (Activas).

## 4. El argumento de aristas con todos los pares a la vez

Sea $\mathscr F_T$ la información de todos los relojes de $(-T,0]$. Para $p>1$ y $Y\ge0$ medible respecto de $\mathscr F_T$, probaremos
$$
 \int_{u<-T}Y\sum_{z,z+1\in\mathcal W}
       \mathbf1_{\{I_{z,z+1}>0\}}e^{d(m_i+K_i)}\,d\lambda
                 \le C_p\|Y\|_p
 \tag{Suma-antigua}
$$
con $d>0$ fijo. Comenzamos con $Y$ acotada y $-N<u<-T$. Escribimos $y$ para la tolerancia en la prueba de (Aristas) y reservamos $z$ para el destino. Para cada par se usan $J_i^z,D_i^z$ de 15 con $F=h_z(0),G=h_{z+1}(0)$. Formamos
$$
 \mu(E)=\int_{-N<u<-T}Y\sum_{z,z+1\in\mathcal W}
                 \mathbf1_{J_i^z}\mathbf1_{E(i,u,z)}\,d\lambda,\qquad
 \Lambda=\sup_{y\ge0}\frac{\mu(D_i^z\le y)}{w(y)},\qquad
 w(y)=\exp[(\log(2+y))^{100}].
$$
Es finita por los conos y el recorte. La notación $\mu$ en lo que sigue incluye la suma en $z$.

Precisamos dónde entra la nueva cuenta en [14](../prueba/14_testigos.md) y [15](../prueba/15_aristas.md).

1. Los lemas (Consulta), (Sitio), (Intervalo) y la transferencia de (Ahorro) son válidos con esta $\mu$ y $\Lambda$. En efecto se agrega $z$ al índice de la lista, incluso para el supremo auxiliar con peso $\Phi$ de 14. Los desplazamientos al principio de la consulta usan la misma duración determinista para toda la lista. Se conserva $Y$ al estar en el futuro y no cambiarlo. En la integral con perfil en el comienzo de la consulta se conserva el mismo futuro posterior a $u$ y se sustituye sólo la ley marginal del perfil independiente, como en 14. La absorción de $\Lambda_*$ se hace **una vez para la suma**. Las pruebas de gradiente pueden usar selecciones de fila dependientes de $z$ y del futuro. Todas las cotas condicionales ordinarias son uniformes a índice fijo.
2. Tomamos $h=r_0\lceil1+y\rceil$, $P,W,Z,L,a,S$ de (Duraciones) en 15. Los incrementos de tasa de (Aumentar) y (Lejos) se hacen antes de $u$ y $Y$ permanece fijo en las listas de (Inserción) y en la asociación de (Cerca). Los ensayos de regularidad, los conteos y los cambios de densidad se integran respecto de la nueva $\mu$. En particular la elección única del certificado se usa dentro de cada sumando, y las probabilidades con $D_i^z\le Z$ ya tienen cota común después de sumar, $\Lambda w(Z)$. Los errores siguen acotados por $C\Lambda/h$, con la misma elección de constantes.
3. En el suceso que falta contar se cumplen $J_i^z$, $D_i^z\le Z$ y $|h_{i+1}(u)-h_i(u)|\le h$ por (Separar-filas) y las condiciones al comienzo del aumento forzado de 15. La cuenta de niveles en una realización da para cada pareja de destinos una longitud integrada y sumada en $i$ a lo sumo $C S Z^2$. Esta cuenta no exige considerar tiempos posteriores a $-T$ como puntos de ensayo. Se conservan los mismos máximos y pueden existir aumentos anteriores a $-N$ en la primera losa de duración $S$.


La pareja de destinos de cada punto restante es activa con $b_0=2Z$. Para verlo tomemos continuaciones que realizan $P_i$ y $Q_{i+1}$ desde $u$, con las letras de 15. Por $J_i^z$ no pueden tocarse. Cortadas en $-T$ dan filas $k<l$. Cada puntaje en el corte común con la altura ordinaria es al menos el del mismo camino desde $u$, pues sus prefijos son admisibles para esa altura. Por tanto $d_k(z)\le Z$ y $d_l(z+1)\le Z+h$. Además sigue siendo estricta la desigualdad de Monge en los sufijos. Una suma cruzada al menos igual, al concatenar con los mismos prefijos, contradiría $J_i^z$. Los datos de la entrada común se cancelan en esa comparación. Esto vale simultáneamente para las elecciones pertinentes, dado el principio de caminos en conos finitos.

Así la cuenta en una realización para el último paso es $\le C S Z^2 N_{2Z}$ antes del factor $Y$. Se obtiene
$$
 \mu(D_i^z\le y)
    \le C S Z^2\mathbb E[Y N_{2Z}]+C'\Lambda/h
    \le C_p S Z^8\|Y\|_p+C'\Lambda/h
$$
por (Activas) al conjugado de $p$. El logaritmo de $S Z^8$ es $O((\log h)^{64})$ como antes, por lo que dividir por $w(y)$ y absorber con $r_0$ grande da $\Lambda\le C_p\|Y\|_p$.

Finalmente $I_{z,z+1}>0$ implica $J_i^z$ y $D_i^z\le f_i$ por 15. En la clase $m_i+K_i=l$ basta el umbral $l$, y para $l$ grande se usa (Sitio) en las dos filas o (Consulta) al conteo de antecesoras. El costo es $\le C\Lambda w(l)e^{-d' l}$, con $d'$ local independiente de $p$. Esto se suma con una exponencial menor, como en (Contacto). Por monotonía en los recortes de edad y de $Y$ queda (Suma-antigua). En particular la masa indicada en la ventana, integrada en el pasado anterior y condicionada en $\mathscr F_T$, tiene todas las normas de orden finito acotadas. No se afirma una cota esencial uniforme.

## 5. Antigüedad y capas

Tomando $Y=1$ y usando invariancia por traslación de las filas en (Suma-antigua),
$$
        \int_{u<-T}\mathbf1_{\{I_{0,1}>0\}}e^{d(m_i+K_i)}\,d\lambda
                         \le C/R_T .
$$
La misma estimación con constante ajustada para $T$ acotado resulta de (Contacto). Como $I\le m_i^2$, obtenemos $\mathcal I_1(T)\le C/R_T$. Por el triángulo de las áreas en [primer desacuerdo, §3](objetivo_uno.md), puntualmente
$$
       I_{ab}\le\sum_{z=a}^{b-1}I_{z,z+1}.
$$
Se tiene además $\mathcal I_n(T)\le M_n\le C$, por lo que queda el mayorante de (Antigüedad). El minorante de $\mathcal B_n(T)$ se sigue de (Piso-remoto) de [retirada, §2](retirada.md), por (Orígenes), la separación elegida y su borrado. Por (Mitad) se tiene $\mathcal B_n(T)\le2\mathcal I_n(T)$ y por (Masas), $j/2\le M_n\le C$, lo que prueba la afirmación para $\nu_n$. Para la amplitud de una sola inserción se usa (Distancia) de la misma nota a $n=1$. Por traslación, la suma esperada de diferencias absolutas de respuestas es la variación espacial media de la respuesta a una inserción fija. Vale $2\mathbb E M(T)$ por [08](../prueba/08_umbral.md). Así $\mathbb E M(T)=\mathcal B_1(T)$.

Para la variación total de (Capa) fijemos una lista contenida en un intervalo $[v,v+n]$ con ancla $a$ en la lista. Tomamos $\phi$ continua invariante por constantes, de módulo a lo sumo uno. En (Rutas) para $\mathcal P_a$ se comparan dos recorridos a la misma altura de la coordenada $a$ durante una longitud $X_a+d_a\le2m_i$. Cuando $I_{ak}+I_{ka}=0$ para cada otra coordenada $k$ los recorridos coinciden casi en todas partes, por las diferencias de signo fijo y sus integrales en 09, líneas 58–65. En caso contrario hay al menos una pareja vecina $z,z+1$ del intervalo con $I_{z,z+1}>0$, por (Orden-X) y el triángulo. La diferencia de integrales cuesta por tanto
$$
                 \le 4m_i\sum_{z=v}^{v+n-1}\mathbf1_{\{I_{z,z+1}>0\}} .
$$
Integramos entre el pasado remoto y $-T$, usando (Retirada) de 17 a la lista fija para el límite en el extremo izquierdo, lo que se justifica primero en horizonte finito y luego por la cota integrable anterior. Se obtiene
$$
               j|\Pi_T^a\phi-\mu_r\phi|\le C n/R_T .
$$
Las constantes no dependen de la lista. Para las dos probabilidades sobre el espacio euclídeo de diferencias, la regularidad de las medidas permite tomar el supremo sobre borelianos con la misma cota de módulo. El mayorante constante se sigue de que ambas son probabilidades. Para minorar, un extremo de la lista dista al menos $n/2$ si su diámetro es $n$. La prueba $\phi=(1+\cos(2\pi(h_a-h_b)))/2$ hacia ese extremo $b$ da
$$
            j(1-\Pi_T^a\phi)=\mathcal B_{|b-a|}(T)/2
$$
porque se recorren períodos enteros cuando sólo la coordenada $a$ está activa, como en (Distancia), y $\mu_r\phi=1$. Esto termina la prueba.

## 6. Momentos y escala

Después de recuperar la curvatura, $R_T\asymp T^{2/3}$ localmente y $T_n\asymp n^{3/2}$. Por tanto
$$
             \nu_n(-u>L T_n)\asymp L^{-2/3}\qquad(L\ge1).
$$
Para $p>0$ el momento de $(-u/T_n)^p$ es finito, uniformemente en $n$ y precios en el compacto, exactamente para $p<2/3$. En la frontera diverge logarítmicamente al cortar la integral de cola. Las afirmaciones de orden anterior a (CU) se leen con $R_T$ intrínseco. En particular se identifica la integrabilidad de todo momento positivo mediante la integral de $T^{p-1}/R_T$ en el infinito sin suponer que el radio sea una potencia.

