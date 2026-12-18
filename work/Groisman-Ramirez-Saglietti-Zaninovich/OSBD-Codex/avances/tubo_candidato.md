# Tubos y tiempos de entrada vistos desde un candidato casi ganador

**Resultado bajo (CU).** Se trabaja en la recta con el equilibrio ordinario OSBD a pendiente $r$ de un compacto interior ampliable. Sea $2<p\le3$ una potencia de presión disponible en la ampliación, por ejemplo una de [G] (Pol). Ponemos
$$
   c=v'(r),\qquad \xi=\frac{p+1}{2p},\qquad
   \beta=\frac{2p}{p-1}=\frac1{1-\xi},\qquad
   0<\alpha<\frac{p-1}{2(p+1)} .
$$
Las constantes son localmente uniformes en la pendiente. Se usan los testigos de [palm_unidades.md](palm_unidades.md) §2 y el reemplazo en una caja de [competencia_uniforme.md](competencia_uniforme.md) §3. La estimación sirve para el modelo original, sin la corriente auxiliar de [mascaras_multiples.md](mascaras_multiples.md).

## 1. Enunciado

Sea $A(y)=h_0(y)$ la altura de la fila cero hasta una constante común. Tomemos una lista no vacía $S$ de tiempos y una prima $w$ como en [competencia_uniforme.md](competencia_uniforme.md) §§1 y 5, independientes de los relojes del equilibrio. Admitimos listas finitas o numerables con máximo finito alcanzado e intervalos compactos con primas escalonadas con finitos saltos. Fijamos $(S,w)$ y ponemos
$$
 \mathscr G_h=\{y\in S:A(y)+w(y)\ge\max_{s\in S}(A(s)+w(s))-h\},
                            \qquad h\ge0 .
$$
Las celdas unitarias son semiabiertas, de origen fijo. Un óptimo hacia $(0,y)$ en una losa de duración $T$ maximiza usando el perfil ordinario al comienzo. En una marca se permite elegir cada predecesor que da el valor óptimo. Se consideran los dos lados de cada salto del camino. Se usa la altura directa continua a derecha en el destino.

Sea $B(T,x,h)$ la cantidad de celdas que contienen algún $y\in\mathscr G_h$ tal que en algún óptimo hacia $(0,y)$ hay una edad $0\le u\le T$ con desplazamiento $D(u)$ que verifica
$$
                    |D(u)-cu|>xT^\xi .
$$
Se tiene para $T,x\ge1$,
$$
 \boxed{\displaystyle
 \mathbb E[B(T,x,h)\mid S,w]
   \le C(1+h)^{1/\alpha}
          \min\{1,\ C T^C e^{-c_1\min(x^\beta,xT^\xi)}\}.}
\tag{TuboCandidato}
$$
No se pierde un factor dependiente de la cantidad o diámetro de los tiempos ensayados. En particular para $x\ge C_*(\log(2+T))^{1/\beta}$, con $C_*$ suficientemente grande, se puede retirar el prefactor $T^C$ disminuyendo $c_1$.

En la fórmula temporal de $m\ge1$ filas con entrada ordinaria $h_{-m}$ y salida $A$, sea $s$ el tiempo de la primera marca cobrada en $-m+1$ en un término óptimo. Contamos una celda en $B_m(x,h)$ si para algún $y\in\mathscr G_h$ en ella hay una elección óptima con
$$
                    |(y-s)-m/c|>x m^\xi .
$$
Entonces para $x\ge1$,
$$
 \boxed{\displaystyle
 \mathbb E[B_m(x,h)\mid S,w]
   \le C(1+h)^{1/\alpha}
       \min\{1,\ C m^C e^{-c_1\min(x^\beta,xm^\xi)}\}.}
\tag{EdadCandidato}
$$
Se trata de cotas para la selección por una prima independiente. No afirman uniformidad condicional en los propios relojes del tándem.

## 2. Encaje local antes de la losa

En primer lugar tomamos $T$ grande y $1\le x\le C_0 T^{1-\xi}$ con $C_0$ fijo arbitrariamente grande. En una celda $[b,b+1)$ construiremos testigos locales para confinar los caminos sin usar los pesos $(S,w)$. Usamos primero un destino determinista $(0,y)$, $y=b,b+1$. Trabajamos en la losa final de longitud $H=T+2$ y al tiempo $a_0=y-H$.

Para $t\ge1$ sea $W_t^i(r')$ el valor en el sitio $i$ desde una recta a pendiente $r'$ más $r'i$, en los relojes de la losa correspondiente. De [F] (ColPu) se obtiene para $0<a\le1$, $s\ge1$, $t\le Ls$ y $b_1>0$ fijo
$$
    \mathbb P\{|W_t^i(r')-tv(r')|>b_1 s a^2\}
             \le C_{b_1,L} e^{-c_{b_1,L}s a^\beta}.
\tag{ErrorRecta}
$$
En efecto con $q=p/(p-1)$ se cumple $(s a^2/t^{1/p})^q\ge C_L s a^{2q}$ y $a^2\ge a^\beta$. Se puede incluir $0\le t<1$ usando el conteo de palabras de [A] (Cam) para la cola superior y el premio vertical para la inferior, aumentando la constante cuando $s a^2$ es acotado.

Escribimos $k_0,K_0$ para las dos constantes de la cota cuadrática de (CU) respecto de la tangente. Fijemos $0<\vartheta<1/2$ pequeño y un entero $L\ge128$ grande con $L\vartheta^\beta\ge2$ y $L\vartheta^4\ge2$. Ponemos
$$
 s_j=L^j H,\qquad a_j^*=\varepsilon x T^{\xi-1}\vartheta^j,\qquad j\ge0 ,
$$
con $\varepsilon$ pequeño según el compacto y $C_0$. En los pares vecinos entre $-\lceil 8H\rceil$ y cero encajamos los gradientes ordinarios a tiempo $a_0$ entre los de las dos rectas de pendientes $r\pm a_0^*$ iniciadas en $a_0-H$.

**Testigos.** A índice $j$ ensayamos para cada par vecino las dos desigualdades (Orden) de [palm_unidades.md](palm_unidades.md) §2 con duraciones $s_j,s_{j+1}$ y perturbaciones $a_j^*,a_{j+1}^*$. La recta más inclinada de duración corta debe dar un gradiente superior o igual al de la larga del mismo signo, y análogamente el orden inverso para el signo negativo. Incluimos fallo si para cualquiera de los destinos ensayados el cono de acceso se extiende más de $4s_{j+1}+2$ filas. Así el testigo sólo requiere los relojes en las filas entre $-\lceil 8H+4s_{j+1}+5\rceil$ y cero y en el tramo de longitud $s_{j+1}$ anterior a $a_0$. Se conserva la inclusión casi segura para el fallo del encaje y se tiene por nivel la cota
$$
               C (1+s_j)^C e^{-c_2 x^\beta 2^j}.
\tag{TestigoTubo}
$$

Detallamos la dependencia de este paso. A duraciones $s=s_j$, $s\le S'\le Ls$ y perturbaciones $a=a_j^*$, $0\le a'\le\vartheta a$, se compara el desplazamiento desde la recta corta $r\pm a$ con el de la recta larga $r\pm a'$ en la losa final de longitud $s$. El corto se aparta de $cs$ hacia su signo en al menos $3k_0as/4$ al comparar con la recta de pendiente $r$, admitiendo errores $b_1 sa^2$ con $b_1$ pequeño. Para el largo se acota el tramo anterior con (ErrorRecta) a pendiente $r\pm a'$ y se inclina el tramo final con perturbación adicional $\pm\vartheta a$ del signo del desvío. Si se recorren $l$ sitios en el tramo final, el costo frente al premio total de referencia es al menos
$$
          \vartheta a |l-cs|-(4K_0\vartheta^2+3b_1)s a^2
$$
al incluir las tolerancias de los dos tramos y del máximo total. Esto usa la parábola superior en $r$ para la nueva pendiente e inferior por la tangente para la pendiente larga. Escogiendo $4K_0\vartheta^2+3b_1<k_0\vartheta/4$, el desplazamiento largo en la última losa queda a distancia $\le k_0as/4$ de $cs$. Se pueden unir las pruebas en las $O(1+s)$ filas intermedias, pagando además la cola del cono. Como $as$ es grande, el desorden entre los orígenes hacia los dos vecinos fuerza un encuentro y el intercambio de colas da el orden de ambos gradientes. Los costos son (ErrorRecta) con prefactores polinómicos y $s_j(a_j^*)^\beta\ge\varepsilon^\beta x^\beta 2^j$.

Para pasar al equilibrio se fija un nivel y se cierra la comparación a una duración arbitraria más larga con pendiente $r$ y última perturbación cero. El costo de las pruebas desde ese nivel está acotado por la cola sumable de (TestigoTubo), independientemente de la duración de cierre. El redondeo de entrada por una fase uniforme se puede evitar en la comparación de gradientes, pues todos los desplazamientos tienen separación estricta de orden $as$ y las cotas anteriores admiten errores adicionales acotados al trabajar en niveles suficientemente grandes. El intercambio de colas compara directamente con la entrada redondeada porque el error de redondeo en los premios es acotado. Promediando la duración de cierre y usando [A] §3 en el corte anterior a todas las pruebas fijas se pasa al estado ordinario y a esos relojes posteriores conjuntamente, como en la prueba de (Local) de [palm_unidades.md](palm_unidades.md). Se truncan los conos finitos antes del paso. Luego se envía el nivel a infinito. Esto sólo usa convergencia en ley de los estados promediados, sin postular convergencia casi segura desde los arranques lineales.


## 3. La losa final y los dos extremos de la celda

Para cada uno de los dos destinos deterministas de §2, desde las dos rectas de duración $2H$ hasta el destino se ensaya que en el último tramo de longitud $H$ todos los óptimos se aparten de su característica central a velocidad $c$ en a lo sumo $xT^\xi/4$. Se agrega el fallo al índice cero. Usa sólo tiempos entre $y-2H$ e $y$ y las filas desde $-\lceil8H\rceil$ hasta cero, declarando también fallo si el cono del destino sale de ellas. Para acotar el costo se usa la misma comparación del óptimo largo del §2, ahora en cada corte a edad $0\le u\le H$, con perturbación inicial $a_0^*$ en la recta y perturbación adicional $a_0^*$ del signo del desvío en el tramo de duración $u$. Con $a=a_0^*$, el desplazamiento $l$ en ese tramo debe cumplir
$$
                 a |l-cu|\le (4K_0+3b_1)2H a^2
$$
fuera de los errores de (ErrorRecta) a nivel $b_1(2H)a^2$. Tomamos $\varepsilon$ suficientemente pequeño para que esto dé $xT^\xi/8$. Basta pedirlo en una malla de paso a lo sumo uno incluidos los bordes y luego usar monotonía. Los costos se unen sobre los cortes y los desplazamientos admisibles bajo el cono. Se obtiene (TestigoTubo) a nivel cero.

En el éxito de todos los niveles, los orígenes en $a_0$ del equilibrio quedan entre los dos extremos de los orígenes de las rectas a ese corte. En efecto los candidatos en la última losa sólo usan la ventana del encaje por el cono. Elevar todos los gradientes de la entrada en esa ventana suma a los premios por origen una función no creciente de la posición. El origen óptimo más a la izquierda para los mayores gradientes queda entonces a la izquierda o en el mismo sitio que cualquier origen para los menores, y análogamente a derecha. Si durante la losa final un óptimo de equilibrio saliese del tubo por la izquierda, necesariamente habría cruzado o tocado un óptimo de la recta superior desde su origen extremo izquierdo. Intercambiando colas en el encuentro, al que siguen dos colas óptimas hacia el mismo destino con los mismos relojes, saldría también un óptimo de esa recta. Lo mismo ocurre a derecha. Se incluyen las posiciones inmediatamente antes o después de una marca, pues los saltos son unitarios y se puede usar el corte correspondiente.

Para todo destino intermedio en $[b,b+1]$ los óptimos se pueden encerrar entre los extremos izquierdos desde el destino más tardío y derechos desde el más temprano, en los tiempos comunes. Se sigue al remontar cada marca por el orden del mapa de predecesores, usando los dos desempates extremos si las trayectorias se tocan. En la parte posterior a $b$ basta el óptimo extremo izquierdo del destino final y la fila cero a derecha. Los tiempos de los destinos difieren en a lo sumo uno, y $H=T+2$ deja margen en ambos extremos. Así todos los óptimos de esos destinos verifican la cota de $xT^\xi$ hasta edad $T$. Cuando un tiempo de destino es una marca se incluye la actualización al remontarlo. La estimación se hace antes de elegir la prima o el ganador.

## 4. Reemplazo de relojes y suma en las celdas

Denotamos por $F_{b,j}$ el testigo de índice $j$ de esa celda incluyendo ambos destinos. Tomamos cajas
$$
         D_{b,j}=\{-U_j,\ldots,0\}\times(b-U_j,b+U_j],\qquad
              U_j=\lceil100L H\rceil L^j.
$$
Los testigos son medibles en esas cajas. Agregamos los controles de reemplazo de [competencia_uniforme.md](competencia_uniforme.md) §3.2 en la configuración ordinaria. Precisamos la versión cuantitativa. Se conserva una cota
$$
       \mathbb P(F_{b,j})\le C U_j^C e^{-c_3 x^\beta 2^j}.
\tag{LocalTubo}
$$
Y si no ocurrió ninguno de los fallos de índices estrictamente mayores que $j$, al sustituir toda la caja $D_{b,j}$ por relojes frescos con a lo sumo $U_j^3$ marcas la corriente cambia, hasta una sola constante común, en a lo sumo $C U_j^3$ en todos los tiempos.

En efecto, se pide el conteo $\le U_j^3$ en cada caja. Para la caja de índice $i$ se exige que el cono hacia atrás en la fila $-U_i-1$ al extremo temporal final, en duración $2U_i$, no exceda $10U_i$ avances. El fallo se detecta en la caja siguiente, al igual que el control del conteo de esa caja mayor. Se usa la oscilación de los datos al extremo inicial de la caja $i$ en las filas $[-12U_i,0]$, de costo $\le12U_i^3$ en altura si cada gradiente allí es $\le U_i^2$ en módulo. Para forzar esto último se usan como en la nota citada las comparaciones de [palm_unidades.md](palm_unidades.md) §2 para una diferencia de longitud uno, con umbral $U_i$ y escalas de duración $C_1U_i L^l$ y $C_1U_i L^{l+1}$. En efecto se empieza con las rectas perturbadas con parámetro fijo pequeño y se exige que sus diferencias iniciales queden dentro del umbral, lo que cuesta $C e^{-c_4U_i}$ por [C] (Gauss). Los enlaces usan el mismo $L$ y $\vartheta$ de §2, admitiendo la disminución fija de pendiente inicial que se necesite. Además se cortan los conos por cuatro veces la duración mayor. Los fallos de esos ensayos, incluido el inicial en $l=0$, cuestan
$$
       C(1+U_i L^l)^C e^{-c_4 U_i 2^l}.
$$
Se cargan al nivel $j=i+l+j_0$ para un entero fijo $j_0\ge1$ que deje lugar para todos los rectángulos requeridos. Para ese nivel $U_i2^l\ge c_5 H2^j\ge c_6 x^\beta 2^j$ porque $x\le C_0 T^{1-\xi}$. Se unen las $O(1+j)$ opciones de $i,l$. Las colas del cono y los conteos también satisfacen (LocalTubo). Esta organización hace que la propiedad de reemplazo en una caja sólo necesite éxitos en niveles estrictamente posteriores.

Para verificar esa propiedad, la frontera izquierda en la fila $-U_i-1$ se conserva y se acota por la oscilación inicial más el conteo en la caja mayor, pues el cono de la frontera permanece en las filas probadas. Dentro de la caja las alturas quedan entre el mínimo inicial y el máximo inicial más los conteos de la frontera y de la caja, para ambas realizaciones. Se eligió un ancla común anterior. La cota $C U_i^3$ se propaga por contracción a los tiempos posteriores en todas las filas hasta cero. Los relojes a la izquierda no cambiaron. Se usa composición en los conos finitos para cada observación, luego continuidad a derecha. La realización fresca se toma independiente y no hay simultaneidades casi seguramente.

Sea $A_b(z)$ el hecho de que $\mathscr G_z$ toque la celda $[b,b+1)$. Al elegir el último fallo $j$ de esa celda y reemplazar la caja correspondiente vemos que en $A_b(h)$ debe ocurrir $A_b(h+C U_j^3)$ en el ambiente reemplazado si el conteo fresco es admisible. Ese conteo lo es con probabilidad al menos $1/2$ independientemente de los relojes anteriores. El ambiente reemplazado sin la restricción del conteo tiene ley ordinaria y es independiente de $F_{b,j}$. Los fallos son finitos casi seguramente en cada una de las celdas por (LocalTubo). Por la conclusión de §3 y la cota de primer momento de (CandidatosUniformes),
$$
 \begin{aligned}
 \mathbb E B(T,x,h)
 &\le 2\sum_{j\ge0}\sum_b
              \mathbb P(F_{b,j})\mathbb P(A_b(h+C U_j^3))\\
 &\le C\sum_{j\ge0} U_j^C e^{-c_3 x^\beta 2^j}
                                  (1+h+C U_j^3)^{1/\alpha}\\
 &\le C (1+h)^{1/\alpha} T^C e^{-c_7 x^\beta}.
 \end{aligned}
$$
Todo el cálculo se puede hacer dada la lista y las primas. Se suman eventos de cada celda sin pagar el diámetro de la lista. El control trivial $\mathbb E B\le C(1+h)^{1/\alpha}$ está dado por el mismo primer momento.

Si $x>C_0T^{1-\xi}$ con $C_0$ suficientemente grande, que algún camino de la celda viole el tubo requiere al menos $xT^\xi$ avances en duración $\le T+1$ hacia la fila cero, extendiendo verticalmente las listas de avances hasta $b+1$. Se usa directamente ese único testigo de cono al nivel cero, de probabilidad $\le C e^{-c_8 xT^\xi}$. Para medirlo y reemplazar, se toma ahora $U_0=\lceil100L (T+2+xT^\xi)\rceil$. Las pruebas de reemplazo de los niveles siguientes tienen el exponente $c_9 U_0 2^j$ a menos de una constante fija y la misma suma absorbe los polinomios en $U_0$. Para $T$ acotado y $x$ también acotado basta el control trivial. Queda probado (TuboCandidato).

## 5. Del tubo a la edad de primera entrada

Por [A] (Cola), al desplegar sucesivamente las filas, cada elección óptima de la fórmula temporal hacia $(0,y)$ produce una lista de marcas que empieza en $s$ avanzando desde $-m$ en una marca de $-m+1$. Hasta cualquier tiempo anterior a $s$ se puede añadir un óptimo del equilibrio hacia $(-m,s)$, sin simultaneidad en esa marca. Al cortar a cualquier edad determinista, la parte restante es óptima para el perfil de ese corte, pues sustituir un prefijo subóptimo mejoraría el premio. Las identidades en todos los tiempos se pueden usar simultáneamente por la forma recursiva de la actualización entre marcas y la realización bilateral. En particular para cada edad menor que $y-s$ el desplazamiento es a lo sumo $m-1$, y para cada edad mayor que $y-s$ es al menos $m$.

Sea $U=xm^\xi$. Si $y-s>m/c+U$, a edad $T_+=m/c+U$ hay desviación $\ge cU$. Si $y-s<m/c-U$ este caso es posible sólo para $U<m/c$, y a edad $T_-=m/c-U/2$ hay desviación $\ge cU/2$. Para $U=O(m)$ los dos tiempos cuando se usan son comparables a $m$, de modo que (TuboCandidato) con radio $cU/4$ da la cota pedida, usando la trivial si el parámetro de desvío normalizado es acotado. Si $U\gg m$, sólo se necesita $T_+$ y el radio es comparable a $T_+$, de donde queda un costo exponencial en $U$ tras absorber el polinomio. Esto demuestra (EdadCandidato).


## 6. Cantidad de celdas a escala de altura del récord

**Resultado condicional a una sucesión de fallo.** Cambiamos de régimen. Suponemos que falla una potencia $2<p\le3$ y usamos la sucesión bilateral de [I] §7, con $2<p_-<p_0<p$, potencia de partida $p_0$ y (RecBi). Se escriben $r=\rho$, $v=v(r)$, $c=v'(r)$, $H,t,R=\sqrt{tH}$, con $H\to\infty$, $H=o(\sqrt t)$, $t=o(H^p)$ y $t\ge c_*H^{p_0}$. En esta sección $p$ es la potencia que falla. Para invocar (CandidatosUniformes) tomamos ahora $\alpha<(p_0-1)/(2(p_0+1))$. Las estimaciones de este apartado son uniformes a lo largo del récord, sin postular presión a potencia $p$.

Contamos en $N_R(bH)$ las celdas de longitud $R$ que tocan $\mathscr G_{bH}$ para un $b\ge0$ fijo. Conservamos las listas y primas de §1. Para todo $0<q<p_--1$,
$$
             \boxed{\displaystyle
  \mathbb E\left[\big(\log(2+N_R(bH))\big)^q\mid S,w\right]
                                   \le C_{q,b}.}
\tag{CeldasRecord}
$$
Así el conteo es ajustado a tolerancia del orden de la propia fluctuación del récord, para listas de cualquier extensión. Por (CandidatosUniformes) se disponía de momentos a una tolerancia mucho menor $R^\alpha$. No afirmamos un momento positivo de $N_R(bH)$ sin el logaritmo.

### 6.1. Máximos de una prima transportada hacia filas nuevas

Trabajamos dada una lista determinista finita con primas fijas. Para toda fila $l$ y tiempo $s$ ponemos
$$
             F(l,s)=\max_{y\in S}\{h_l(y+s)+w(y)\}
                              +r l-v s .
$$
Se incluyen anclas comunes a todas las filas y tiempos. Las diferencias de dos observaciones son integrables y su ley es invariante al trasladar conjuntamente las coordenadas de ambas, con media cero. En efecto al quitar $h_l(s)$ del máximo queda una función de los incrementos de la corriente de esa fila, y las referencias tienen diferencias medias dadas por las pendientes espacial y temporal. No se necesita que las esperanzas individuales antes de centrar se acoten uniformemente en la lista.

Sea $W\ge t$ y $n'$ entero con $|n'-cW|\le3$. Para una conexión de $(l,s)$ a $(l+n',s+W)$ definimos la caída $D=F(l,s)-F(l+n',s+W)$. Por (EscBi), $B_W=H(W/t)^{1/p_-}$. Para $Q>1$ fijo y todo $z>0$ vale
$$
         \mathbb E (D-z)^+\le C_Q B_W^Q z^{1-Q}
                                    +C_Q W e^{-c_8 B_W}.
\tag{CaidaTemporalRecord}
$$

En efecto, elegimos un ganador $y$ del máximo inicial. Su elección sólo mira los incrementos de la fila $l$, independientes de **todas** las filas estrictamente posteriores, incluso en tiempos anteriores a $y+s$. Pedimos al menos una marca de $l+1$ en el intervalo de duración $B_W$ que sigue a $s+y$. Entonces $h_{l+1}(s+y+B_W)\ge h_l(s+y)$. Conectamos desde ese sitio en duración $W-B_W$ y desplazamiento $n'-1$. Se cumple $|n'-1-c(W-B_W)|\le 4+B_W=O(R_{W-B_W})$ y $B_{W-B_W}\asymp B_W$. En acceso, la norma de orden $Q$ del déficit en la cota por el puente, restringida al éxito, es $\le C_Q B_W$ por [I] (PuBi). El costo de la espera y de la fila adicional en la referencia es también $O(B_W)$. La ley de los relojes del puente es ordinaria por la independencia señalada y por la separación temporal de la espera.

Si falla el acceso o la primera espera, la probabilidad es $O(e^{-c B_W})$. Para controlar la media en el fallo remontamos la cadena de avances más rápidos desde $(l+n',s+y+W)$ hasta la fila $l$. Su duración $U$ tiene ley $\operatorname{Gamma}(n',1)$ independiente de la trayectoria en incrementos de $h_l$, porque condicionalmente en toda ella la ley de $U$ es fija. La conexión da en cualquier caso la cota
$$
                D\le CW+h_l(s+y)-h_l(s+y-(U-W)^+).
\tag{RescateTemporal}
$$
Al atrasar el tiempo de observación del ganador, su pérdida de altura puede superar la pérdida del máximo sobre toda la lista atrasada. Para el incremento seleccionado usamos la estimación local de §6.2. La primera parte de (RescateTemporal) se cobra sólo en el fallo y la segunda sólo cuando $U>W$, de probabilidad exponencial en $W$ porque $c<1$ uniformemente. Sumando con el costo en éxito se obtiene (CaidaTemporalRecord).

### 6.2. Incrementos locales en el ganador de una prima arbitraria

Para el ganador $y$ de cualquier prima determinista en una lista finita y $d\ge0$ determinista se cumple
$$
        \mathbb E[h_l(s+y)-h_l(s+y-d)]\le C(1+d)^C .
\tag{IncrementoElegido}
$$
Damos la prueba por testigos para evitar cualquier costo en el tamaño de la lista. Por traslación tomamos $l=s=0$. Fijemos $L_0\ge C(1+d)$, con $C$ grande, y cajas de §4 con $U_0=\lceil L_0\rceil$ y $U_j=L^j U_0$. Usamos únicamente las pruebas de reemplazo de §4, sin las de confinamiento de §2. Al nivel $j$ el costo de esos fallos es $\le C U_j^C e^{-c U_0 2^j}$, por la misma cuenta de los enlaces, los conteos y el cono izquierdo en §4. Si no hay fallos de nivel $>0$, la oscilación en la caja inicial es $\le C' U_0^3$, incluyendo todo incremento dentro de $[b-d,b+1]$ de la fila cero, por el argumento de frontera y conteo de §4. Por tanto si el ganador está en $[b,b+1)$ y su incremento supera $C' U_0^3$ tiene que haber un último fallo. Reemplazando como en §4 y usando (CandidatosUniformes) a tolerancia $C U_j^3$, se obtiene, tras sumar en las celdas,
$$
 \mathbb P\{h_0(y)-h_0(y-d)> C' U_0^3\}\le C e^{-c' U_0}.
$$
Integrar desde $L_0=C(1+d)$ prueba (IncrementoElegido). Al aplicar la estimación en (RescateTemporal), $U$ es independiente del proceso de incrementos y del ganador. Para $U>W$ se integra el polinomio de $(U-W)^+$ en la cola gamma, dando $C e^{-cW}$ por Chernoff y Cauchy–Schwarz. Esto completa la prueba del costo de la excepción.

### 6.3. Cola superior del incremento de un máximo

Fijemos constantes $A>1,\tau>0$, y para un entero $J$ suficientemente grande usemos
$$
       T=2+J(\tau+A)t,\quad n=\lfloor c T\rfloor,\quad
                 Z=F(n,T)-F(0,0).
$$
Para $a>0$ fijo y $0<\delta<p_--1$ probamos
$$
             \mathbb P(Z>a J H)\le C_{a,A,\tau,\delta}
                                          J^{-(p_--1)+\delta}.
\tag{SubidaTemporalRecord}
$$
Basta el rango $J\le C_0\log(2+t)$ con cualquier constante fija $C_0$ que precisaremos después.

Sean $m=\lfloor J^{p_--1-\delta}\rfloor$, $s_i=3iT$, $l_i=\lfloor c s_i\rfloor$ para $1\le i\le m$. Se ensayan los $m$ incrementos de $(l_i,s_i)$ a $(l_i+n,s_i+T)$. Todos tienen ley $Z$. Entre el origen, las parejas ensayadas y el extremo $(\lfloor cU\rfloor,U)$ con $U=3(m+1)T$ consideramos todas las conexiones posibles desde el origen o un fin de pareja hacia el extremo o el comienzo de una pareja posterior. Tienen duración $W\in[T,U]$ y desplazamiento a distancia $\le3$ de $cW$. Para esas conexiones
$$
                 B_W\le C_{A,\tau} H J^{1-\delta/p_-}.
$$
Por (CaidaTemporalRecord) a umbral $z=aJH/4$, la suma de las esperanzas de los excesos de caída sobre $z$ es $O(z)$, eligiendo $Q$ grande para absorber el factor $O(m^2)$ mediante $J^{-Q\delta/p_-}$. El término exponencial es despreciable por $J=O(\log(2+t))$ y $t\le H^p$ para los índices grandes.

Si hay $K$ incrementos que exceden $4z$, se los concatena en orden. Las $K+1$ conexiones necesarias pierden en total a lo sumo $(K+1)z$ más la suma de excesos ya controlada. El incremento entre los extremos tiene media cero, de modo que $3z\mathbb E K\le O(z)$. Dado que $\mathbb E K=m\mathbb P(Z>4z)$, esto prueba (SubidaTemporalRecord).


### 6.4. Muchos ensayos desde celdas distantes

En el récord usamos (PuenteAlto) de [objetivo.md](objetivo.md) §18.4 en la recta. Existen $\tau,z_*,\pi,D_*>0$ fijos y $n_*=c\tau t+O(R)$ entero tal que hay probabilidad al menos $\pi$ de un camino en duración $\tau t$ y desplazamiento $n_*$ con premio inclinado a $r$ al menos $\tau t v+z_*H$, confinado en un tubo de semiancho $D_*R$ alrededor del segmento de sus extremos. Se usa **existencia** del camino y los relojes se restringen a las filas entre esos extremos. La excursión de premio alto desde extremos deterministas procede de [auditoria_vacio.md](auditoria_vacio.md) §3 en el récord, y la restricción al tubo se hace antes de iniciar los ensayos como en §18.4. No hace falta que el desplazamiento alto sea exactamente el característico.

Dada la corriente de la fila cero escogemos un candidato de $\mathscr G_{bH}$ en cada celda ocupada de longitud $R$. Se retiene una fracción fija por una clase de residuos de los índices con separación entre tiempos $\ge C_1 R$, con $C_1$ fijo suficientemente grande. De cada tiempo retenido $y$ partimos hacia las filas positivas. Pedimos una marca de la fila uno entre $y$ e $y+1$ y desde $(1,y+1)$ concatenamos $J$ ensayos de (PuenteAlto). Para cada candidato la probabilidad es al menos $(1-e^{-1})\pi^J$. Los distintos candidatos usan datos independientes incluso dados todos los incrementos de la corriente inicial. En efecto las líneas centrales son paralelas de velocidad $n_*/(\tau t)$, acotada inferiormente por $c/2$ para el récord avanzado. En las secciones de tiempo comunes sus distancias son por lo menos $(c/2)C_1 R$, superior a $2D_* R+4$ con la elección de $C_1$. Esto separa también los intervalos iniciales en la fila uno de los tubos de los demás candidatos. Todos los relojes utilizados están en filas de $1$ a $1+J n_*$.

Así, si $N_R(bH)\ge\exp(C_2 J)$ con $C_2$ suficientemente grande según $\pi,C_1$, un éxito ocurre con probabilidad condicional al menos $3/4$ para $J$ grande. Elegimos el primero de esos éxitos por un orden determinista. Se conoce su tiempo inicial $y$ y su extremo en $(1+Jn_*,y+1+J\tau t)$. Para completar hasta $(n,y+T)$ con $T,n$ de §6.3, pedimos una nueva marca en la fila $2+J n_*$ en la unidad de tiempo siguiente y usamos desde esa fila un puente de duración $A J t$ y desplazamiento
$$
             m'=n-2-J n_*=c A J t+O(JR).
$$
Esta segunda espera y el puente usan sólo filas estrictamente posteriores a las ensayadas. Eso evita el condicionamiento en relojes de la última fila de algún otro candidato. Para el puente, por (CU) tomamos $r'$ con $v'(r')=m'/(A J t)$ a distancia $O(R/(A t))$ de $r$, dentro del margen de [I] §7 por $R/t=O(t^{-1/4})$. La parábola da
$$
       (A J t)v(r')+(r-r')m'
                 \ge (A J t)v-C JH/A.
$$
La constante se puede elegir independientemente de $A\ge1$ por el error de redondeo acotado en $n$. En acceso se usa [I] (PuBi) en $r'$ a costo en primera norma $C B_{A Jt}=C H(AJ)^{1/p_-}$, y el fallo de acceso tiene probabilidad exponencialmente pequeña. Se fija primero $A$ grande para que $C/A<z_*/8$ y después $J$ grande, de modo que con probabilidad al menos $1/2$ el premio inclinado del puente en $r$ alcance $(A J t)v-z_* JH/4$. El costo de las dos esperas en la referencia centrada es acotado. Las marcas de ingreso sólo añaden premio.

Con estas elecciones y aumentando el umbral inferior en $J$ según $b$, en el éxito de todo el ensayo se tiene
$$
                         Z> (z_*/3) JH .
$$
Se parte de un candidato de costo $\le bH$ y se usa la misma prima trasladada en el extremo. La probabilidad condicional de ese éxito dada la corriente de entrada en el evento de muchas celdas está acotada inferiormente por una constante positiva, pues la segunda espera cuesta $1-e^{-1}$. Por (SubidaTemporalRecord),
$$
 \mathbb P\{N_R(bH)\ge e^{C_2 J}\}
          \le C_{b,\delta} J^{-(p_--1)+\delta}
                  \qquad(1\le J\le C_0\log(2+t)).
$$
Para $J>C_0\log(2+t)$ usamos (CandidatosUniformes), que da $\mathbb E N_R(bH)\le C_b(1+H)^{1/\alpha}$ por subdivisión en celdas unitarias. Como $H=O(\sqrt t)$, para $C_0$ grande la probabilidad correspondiente es $\le C_b e^{-C_2 J/2}$. Los pasos anteriores son uniformes para esa constante $C_0$ fija. Integrando la cola y eligiendo $\delta$ para que $q<p_--1-\delta$ queda (CeldasRecord). El paso a intervalos o listas numerables con máximo alcanzado es el de [competencia_uniforme.md](competencia_uniforme.md) §5. Las constantes no dependen del tamaño ni del diámetro de la lista.

