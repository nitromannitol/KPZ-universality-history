# El equilibrio visto desde el borde del cono de Poisson

**Resultados parciales bajo (CU).** Esta nota estudia la innovación espacial de [amplitud en el borde](amplitud_borde.md) §9. Se identifica un proceso autónomo del semieje que conserva exactamente la ley de los gradientes ordinarios de OSBD. Para ese proceso el pronóstico de la suma espacial descontada admite una fórmula explícita para el generador adjunto. En un fallo de potencia, al normalizar el pronóstico por la norma de la innovación, se obtienen incrementos aproximadamente centrados en el sentido inverso tanto para este proceso como para la traslación espacial. Su varianza por paso difiere en las dos evoluciones.

Se trabaja en la recta en un compacto interior de pendientes con margen para los comparadores. Las constantes pueden tomarse uniformes allí. No se usa ninguna ley de Palm.

## 1. Dos evoluciones en una misma ley

Sea $\mu$ la ley en equilibrio de $(\eta_i)_{i\ge1}$, a tiempo ordinario y pendiente $r$. Escribimos $X_i=\eta_i-r$, $k_i=1+\eta_i^+$, $v=v(r)=\mathbb E k_i$, $c=v'(r)$. Usamos también la ley conjunta extendida a todos los índices enteros. Identificamos las funciones del semieje con las funciones correspondientes del perfil completo. Sean $U$ la isometría en $L^2(\mu)$ que traslada todos los índices en uno, $U=\tau_1$, y $\partial_i G=G\circ\Phi_i-G$ la diferencia al transferir $k_i$ de la coordenada $i$ a $i+1$.

Además de la evolución con pasos $U$, consideramos el proceso de generador
$$
 \mathcal A G=\sum_{i\ge1}\partial_iG+G\circ J-G,\qquad
 J\eta=(\eta_2+k_1,\eta_3,\eta_4,\ldots).
 \tag{GeneradorCono}
$$
Hay un reloj para cada marca interior $\Phi_i$, $i\ge1$, y uno más para $J$, todos Poisson independientes de tasa uno. Entre dos marcas de $J$ la evolución de cada prefijo es cerrada. En un tiempo acotado hay sólo una cantidad finita de marcas de $J$, por lo que para calcular las primeras $n$ coordenadas basta un prefijo inicial de longitud $n$ más esa cantidad. Llamamos $K_t$ al semigrupo.

El proceso conserva $\mu$. Para una función acotada de las primeras $n$ coordenadas,
$$
             G\circ J=\tau_1(G\circ\Phi_0)
$$
en la configuración completa, por lo que $\mathbb E\mathcal A G=\sum_{i\ge0}\mathbb E\partial_iG=0$ por estacionariedad de OSBD. Para justificar la invariancia notemos que $\mathcal A G$ está soportada en las primeras $n+1$ y
$$
         \|\mathcal A^l G\|_\infty
               \le 2^l\frac{(n+l)!}{n!}\,\|G\|_\infty.
$$
Por compensación de los relojes e iteración, la serie de Taylor de $K_t G$ converge uniformemente a $K_t G$ para $0\le t<1/2$, acotando el resto integral por $t^l\|\mathcal A^l G\|_\infty/l!$. Se integra contra $\mu$ y luego se itera para todo $t$. Los cilindros acotados son densos, por lo que por contracción $K_t$ es fuertemente continuo en segunda norma. Mantenemos el símbolo $\mathcal A$ para su generador.

La construcción da también la interpretación por el cono. En OSBD ordinario miramos el semieje desde uno a tiempo $t$. Hacia atrás, hasta la última marca de la fila cero sólo se necesita el semieje desde uno. Al encontrar esa marca la fila inicial requerida pasa de uno a cero, y así sucesivamente hasta el instante inicial. El número $N_t$ de pasos a la izquierda es Poisson de media $t$, por independencia de las esperas en filas sucesivas. Condicionalmente a las épocas de estos pasos, en los intervalos entre ellas el semieje requerido usa relojes interiores ordinarios. En efecto la búsqueda sólo inspecciona una fila estrictamente anterior al semieje del respectivo intervalo y los relojes interiores quedan libres por independencia entre filas e incrementos independientes. Cada fila inspeccionada se consulta en el interior sólo **antes** de su época de paso en la búsqueda. Al volver hacia adelante, en cada paso se aplica la marca en la primera fila requerida y se olvida esa fila, precisamente $J$. Así, iniciando con el semieje desde $1-N_t$ y numerándolo desde uno, la ley de la transición es la descrita por $K_t$. El semieje inicial con esa renumeración tiene ley $\mu$ independiente de las épocas, por traslación e independencia de los relojes futuros.

## 2. El pronóstico y el generador adjunto

Empleamos la notación de [amplitud en el borde](amplitud_borde.md) §9 con $1/2\le\lambda<1$, $\delta=1-\lambda$ y $\Pi_i$ la proyección en los gradientes a partir de $i$. En particular
$$
   W=\sum_{j\ge0}\lambda^j X_{-j},\qquad
   B=\sum_{j\ge0}\lambda^j(k_{-1-j}-v),\qquad
   P=\Pi_1 W,\quad Y=W-P,\quad M=(\Pi_0-\Pi_1)W .
$$
Entonces $P$ pertenece al dominio de $\mathcal A^*$ y
$$
 \boxed{\begin{aligned}
    (I-\lambda U^*)P &= \Pi_1 X_0,\\
    \langle\mathcal A^*P,G\rangle
      &=\mathbb E[(k_0-X_0)G\circ\Phi_0]-v\mathbb E G\\
      &\quad+\delta\big\{\mathbb E[(\tau_{-1}P)G\circ\Phi_0]
                                       -\langle B,G\rangle\big\}
                \qquad (G\in L^2(\mu)).
 \end{aligned}}
 \tag{AdjuntoCono}
$$
En particular
$$
             \|\mathcal A^*P\|_2+\|(I-U^*)P\|_2\le C_K .
 \tag{DerivaCono}
$$

En efecto, $M=X_0+\lambda\tau_{-1}P-P$ y $\Pi_1 M=0$, lo que prueba la primera fórmula. Para un cilindro acotado $G$ en el semieje sea $\mathcal L$ el generador físico sobre la recta. Como $G\circ J=\tau_1(G\circ\Phi_0)$,
$$
 \begin{aligned}
 \langle P,\mathcal A G\rangle
   &=\langle P,\mathcal L G\rangle
           +\langle\tau_{-1}P-P,G\circ\Phi_0\rangle,\\
 \langle P,\mathcal L G\rangle
   &=\langle W,\mathcal L G\rangle-\langle M,\partial_0G\rangle,\\
 \langle W,\mathcal L G\rangle
   &=\langle k_0-v-\delta B,G\rangle+\langle k_0,\partial_0G\rangle .
 \end{aligned}
$$
En la segunda línea se usa que $Y$ es ortogonal a los cambios interiores del test y $\Pi_0Y=M$. En la tercera se usa estacionariedad para el producto, $\mathcal L W=\delta B-(k_0-v)$ y $\partial_0 W=-k_0$, único cambio que comparte con el test. Se puede truncar la serie y pasar al límite en segunda norma. Sustituyendo $\tau_{-1}P-P=M-X_0+\delta\tau_{-1}P$ queda el miembro derecho de (AdjuntoCono).

Esa expresión es un funcional acotado en $L^2(\mu)$. En efecto para una variable $V$ de cuarta norma finita en la configuración completa,
$$
          |\mathbb E[V\,G\circ\Phi_0]|
                     \le C_K\|V\|_4\|G\|_2
$$
por Hölder y (PalabraTerminal) de [borde condicional](borde_condicional.md) §5, usando la densidad en tercera norma. Las normas cuartas de $\delta W,\delta B,\delta P$ son uniformemente acotadas por momentos locales y contracción. Para comprobar el dominio, sea $D$ el representante en segunda norma de ese funcional. Aplicando la igualdad para el cilindro $\mathcal A^lG$ y la serie de §1,
$$
          \langle P,K_t G-G\rangle
                 =\int_0^t\langle D,K_s G\rangle\,ds\qquad(t<1/2).
$$
Se extiende por densidad. El adjunto $K_s^*$ es fuertemente continuo, pues la continuidad débil en cero y la contracción implican la fuerte. Así la derivada en segunda norma de $K_t^*P$ en cero es $D$ y se obtienen (AdjuntoCono) y (DerivaCono).
## 3. Las dos varianzas de incremento en un fallo

Tomamos ahora el mismo récord de [amplitud en el borde](amplitud_borde.md) §9, con $a=-\log(1-1/(D R))$, $\lambda=e^{-a/c}$ y $D$ fijo suficientemente grande. Denotamos
$$
                 m=\|M\|_2\asymp_D H/\sqrt R\to\infty ,
               \qquad g=P/m .
$$
Las dos derivas adjuntas de $g$ tienen segunda norma $O(1/m)$. En cambio,
$$
 \boxed{\begin{aligned}
             \|Ug-g\|_2^2&=1+o(1),\\
             -2\langle\mathcal A^*g,g\rangle&=1-c+o(1).
 \end{aligned}}
 \tag{VarianzasCono}
$$
La segunda línea es el límite para $s\downarrow0$ de la media del incremento cuadrático de $g$ dividido por $s$, en la evolución de §1. No se está reemplazando ese límite por una suma infinita de energías de marcas en una función no local.

Para probarlo, $q=\tau_{-1}P-P$ satisface $\|q-M\|_2=\|-X_0+\delta\tau_{-1}P\|_2\le C$. Esto da la primera línea. Por (SemiejeEstatico) de la referencia, $\|\partial_0P\|_2=O(m)$. Reagrupando (AdjuntoCono) con $G=P$,
$$
 \begin{aligned}
 \langle\mathcal A^*P,P\rangle
     &=\langle k_0-\delta B,P\rangle
              -\tfrac12\|q\|_2^2
              +\langle k_0+q-M,\partial_0P\rangle,\\
 \langle k_0-\delta B,P\rangle
     &=\frac{\mathbb E k_0^2}{1+\lambda}
                  -\langle k_0,M\rangle+\delta\langle B,Y\rangle .
 \end{aligned}
$$
Para la primera igualdad se usa $\langle q,P\rangle=-\|q\|_2^2/2$ y $\langle M,P\rangle=0$. Para la segunda se escribe $P=W-Y$ y se usa la estacionariedad de $W^2$ con los cambios de [amplitud en el borde](amplitud_borde.md) §9.1, que da $2\langle k_0-\delta B,W\rangle=2\mathbb E k_0^2/(1+\lambda)$. Por (ActividadEstatica) de la misma nota y $\langle W,Y\rangle=m^2/(1-\lambda^2)$,
$$
               2\delta\langle B,Y\rangle=(c+o(1))m^2 .
$$
Todos los demás términos salvo $-\|q\|_2^2/2$ son de orden $O(m+1)$. Esto prueba (VarianzasCono).

## 4. Alternar las dos evoluciones

La estimación tiene una consecuencia en tiempos crecientes. A partir de un dato de ley $\mu$ se forma una cadena con una lista determinista finita de transiciones, eligiendo en cada paso la traslación $U$ o la evolución $K_s$ durante una duración $s>0$ arbitraria, con relojes nuevos. Sean $n$ la cantidad de traslaciones y $u$ la suma de las duraciones de las evoluciones $K_s$. Llamamos $Z_0,Z_1$ a la configuración inicial y a la terminal, respectivamente. Cuando $0<n+u=o(m^2)$, se tiene
$$
 \boxed{\begin{aligned}
   \|\mathbb E[g(Z_0)-g(Z_1)\mid Z_1]\|_2
                    &\le C(n+u)/m,\\
   \mathbb E[(g(Z_1)-g(Z_0))^2]
                    &= n+(1-c)u+o(n+u).
 \end{aligned}}
 \tag{AlternarCono}
$$
El error relativo es uniforme con respecto al número de alternancias y los órdenes de aplicación.

En efecto, si $T$ es el producto ordenado de los operadores de transición, la predicción del valor inicial dado el terminal es $(T^*g)(Z_1)$. Telescopando el producto de las contracciones adjuntas y usando (DerivaCono) se obtiene la primera línea sin restricción sobre $n+u$. Para $K_s^*$ se integra la derivada $K_w^*\mathcal A^*g$.

Para la otra línea escribimos
$$
           V(T)=2\langle g,g-Tg\rangle,\qquad
           \|g-Tg\|_2\le\sqrt{V(T)}
$$
por estacionariedad y Jensen. Anteponiendo la transición $U$,
$$
  |V(UT)-V(T)-V(U)|
                  \le 2\|(I-U^*)g\|_2\sqrt{V(T)} .
$$
Análogamente, al anteponer una evolución continua,
$$
    \left|\frac{d}{ds}V(K_sT)+2\langle\mathcal A^*g,g\rangle\right|
                    \le2\|\mathcal A^*g\|_2\sqrt{V(K_sT)} .
$$
Sea $V_*$ el máximo para todos los sufijos de la lista, admitiendo también un corte dentro de cada período continuo. Existe por continuidad y finitud de la lista. Partiendo del producto vacío y usando las dos fórmulas hasta cada sufijo, por (VarianzasCono),
$$
              V_*\le C(n+u)(1+\sqrt{V_*}/m).
$$
Cuando $n+u\le m^2$ se deduce $V_*\le C'(n+u)$. Al volver a sumar hasta la lista completa, el error aparte del de (VarianzasCono) es $O((n+u)^{3/2}/m)$, lo que prueba (AlternarCono).

## 5. Extender la escala añadiendo una suma conocida

Hay una mejora si se añade al predictor una suma conocida en el semieje. Sean
$$
        W^+=\sum_{j\ge1}\lambda^{j-1}X_j,\qquad
        Z=W+W^+,\qquad G=P+W^+=\Pi_1 Z .
$$
Usamos $G$ sin normalizar y $Z$ para la suma bilateral, distinta de las configuraciones $Z_0,Z_1$ de §4. Sea $L=n+u$ la duración total de la lista contando las traslaciones como pasos de largo uno. Para una potencia previa uniforme $p_0>2$ de [G] (Pol), siempre con $D$ fijo, se tiene
$$
 \boxed{\begin{aligned}
   \|\mathbb E[G(Z_0)-G(Z_1)\mid Z_1]\|_2
      &\le C_D\big(LH/R+L^{1/p_0}\big) &&(L\ge1),\\
   \mathbb E[(G(Z_1)-G(Z_0))^2]
      &=m^2\{n+(1-c)u+o(L)\} &&(0<L=o(R)).
 \end{aligned}}
 \tag{BilateralCono}
$$
El error relativo de la segunda línea vuelve a ser uniforme para listas deterministas arbitrarias. El rango se amplía incluso si la divergencia de $m$ es muy lenta.

### 5.1. Control del pronóstico inverso

La construcción desde el extremo de §1 sirve también si hay traslaciones intercaladas. Cada una agrega un paso determinista a la izquierda en la exploración hacia atrás, sin consultar relojes, y se olvida una coordenada en el sentido de avance. En cada intervalo temporal se usan los mismos relojes no inspeccionados que en §1. Podemos así realizar los dos extremos como
$$
     Z_0=(\eta_{j-N}(0))_{j\ge1},\qquad
     Z_1=(\eta_j(u))_{j\ge1},\qquad N\sim n+\operatorname{Pois}(u).
$$
La ley inicial del perfil entero es ordinaria e independiente de todos los relojes futuros, incluyendo $N$. Dando los relojes futuros completos y $Z_0$ se determina $Z_1$. La esperanza condicional en esos datos de $\tau_{-N}Z(\eta(0))$ es precisamente $G(Z_0)$, condicionando primero en los relojes. Por tanto
$$
  \mathbb E[G(Z_0)-G(Z_1)\mid Z_1]
           =\mathbb E[(\tau_{-N} Z)(\eta(0))-Z(\eta(u))\mid Z_1].
\tag{CompletarCono}
$$

Sea $q=\lfloor cu\rfloor$. Por (ViajeActividad) de [borde de actividad](borde_actividad.md) §3,
$$
       \|Z(\eta(u))-(\tau_{-q}Z)(\eta(0))\|_2
                   \le C(1+u)^{1/p_0}.
$$
En efecto para cada $X_i$ el error de transporte es la diferencia en $i-1,i$ de los viajes a lo largo de la característica, y la lista bilateral de pesos tiene variación total dos. A su vez
$$
       \|Z-\tau_{-1}Z\|_2\le C_D\delta H .
$$
Para esta fórmula se usa que el salto de los pesos entre cero y uno es nulo, y las diferencias en las dos semirrectas son geométricas con prefactor $\delta$. Cada suma geométrica de gradientes centrados tiene segunda norma $O_D(H)$ por (EspBi) y Abel como en §9.1 de [amplitud en el borde](amplitud_borde.md), en ambos sentidos. Así al sustituir $q$ por $N$ el costo es $\le C_D\delta H\|N-q\|_2$ por independencia de $N$ del perfil inicial. Esto prueba la primera cota pues $\delta\asymp_D 1/R$.

### 5.2. Sumar los errores en escalas geométricas

Para listas de largo $L\le4$ se tiene
$$
      \|W^+(Z_1)-W^+(Z_0)\|_2\le C\sqrt L .
$$
En efecto el desplazamiento de $N$ sitios a tiempo cero se paga por $C\|N\|_2$ pues $\|W^+-\tau_1W^+\|_2\le C$ por la variación de los pesos. Para la parte temporal sin desplazamiento se escribe el incremento como suma con las diferencias de los pesos de los aumentos de altura en cada sitio. Hasta tiempo $u\le4$ cada aumento cuesta $O(\sqrt u)$ en segunda norma por compensación, usando la segunda norma de $k_i$ en la parte predecible y en el corchete de la martingala. Con (AlternarCono) se deduce que, para $V_G(T)=\mathbb E[(G(Z_1)-G(Z_0))^2]$ y $T$ el producto de la lista,
$$
           |V_G(T)-m^2(n+(1-c)u)|\le e_R m^2 L
                     \qquad (0<L\le4),\qquad e_R\to0 .
$$

Si $L>4$ cortamos la lista en dos partes, cada una de largo entre $L/3$ y $2L/3$. Es posible porque se permite un corte interior en la parte continua y en los saltos unitarios se puede ir al extremo más cercano de la mitad. Para $T=T_1T_2$ resulta
$$
  |V_G(T)-V_G(T_1)-V_G(T_2)|
        \le 2\|(T_1^*-I)G\|_2\,\sqrt{V_G(T_2)}.
$$
En efecto la covarianza de ambos incrementos se calcula proyectando en el estado intermedio, por Markov y estacionariedad.
Iteramos estos cortes hasta las listas de largo a lo sumo cuatro. Denotamos por $B_*$ el máximo de $\sqrt{V_G(T')}/(m\sqrt{L'})$ para los nodos de este árbol, donde $T'$ tiene largo $L'$. En cada nodo no terminal el costo de la covarianza es, por §5.1, a lo sumo
$$
      C_D B_*\,m^2 L'
               \left\{\sqrt{L'/R}+\frac{(L')^{1/p_0-1/2}}m\right\}
$$
pues $H/R\asymp_D m/\sqrt R$. En cualquier rama la suma de los términos entre llaves es $\le C(\sqrt{L/R}+1/m)$, por el decrecimiento geométrico del largo y $1/p_0<1/2$. Al sumar los errores en cualquier subárbol de largo inicial $l$ se puede integrar esa cota de rama sobre el intervalo de longitud $l$ parametrizado por la duración de la lista. En efecto cada nodo queda contado con el factor de su largo. El error acumulado de las hojas cuesta a lo sumo $e_R m^2 l$.

Por tanto $B_*^2\le1+e_R+C_D B_*(\sqrt{L/R}+1/m)$, de donde $B_*$ está acotado en $L\le R$. Para la lista completa el error dividido por $m^2 L$ es $\le e_R+C'_D(\sqrt{L/R}+1/m)$. Esto demuestra (BilateralCono).


## 6. El proceso que descarta la marca del borde

Usamos ahora sólo una pendiente de equilibrio ordinario, sin fallo de presión. Sea $Q_s$ el semigrupo del proceso con las mismas marcas interiores que en §1, pero en el reloj de $J$ se olvida la primera coordenada **sin** actualizarla. En cilindros acotados su generador es
$$
        \mathcal B=\sum_{i\ge1}\partial_i+U-I .
$$
No conserva en general la ley $\mu$. Sin embargo se cumple
$$
      \boxed{\displaystyle K_s(I-U)=(I-U)Q_s.}
\tag{ConmutacionCono}
$$
Primero se comprueba $\mathcal A(I-U)=(I-U)\mathcal B$. En efecto al restar $\mathcal A U G$ de $\mathcal A G$, el término $(G\circ J)-UG$ se cancela con $\partial_1 U G$, y los cambios interiores de $U G$ en sitios $i\ge2$ son $U\partial_{i-1}G$. Las series de §1 dan la conmutación para $s<1/2$ en cilindros acotados, en cada configuración. Por clase monótona vale para toda función medible acotada. Se itera en $s$.

Por ejemplo $\mathcal A X_1=U X_1-X_1$, de donde
$$
              (I-U)\int_0^s Q_w X_1\,dw
                             = X_1-K_s X_1 .
\tag{PrimitivaCono}
$$
Para el uso de esta función no acotada se pueden acoplar $Q,K$ como se detalla a continuación. Las igualdades de núcleos se aplican primero a recortes y se pasa al límite en primera norma, por momentos locales y la cota uniforme de §6.1. La ecuación para $K_s X_1$ se obtiene por compensación del proceso estacionario.

### 6.1. El costo de descartar todas las marcas

En un equilibrio bilateral de OSBD fijamos el instante terminal cero y el semieje de gradientes desde uno. Para cada $s\ge0$ exploramos el cono hacia atrás hasta $-s$ como en §1. Borramos de la losa sólo las marcas del borde halladas en la exploración y partimos del mismo perfil en $-s$. Llamamos $D_j(s)$ al descenso de la altura terminal en $j\ge0$, sin cambiar el ancla al comparar ambas versiones. Entonces
$$
 \begin{aligned}
     \eta_i^{(s)}&=\eta_i-D_{i-1}(s)+D_i(s),\qquad i\ge1,\\
     (\eta_i^{(s)})_{i\ge1}&\ \text{tiene ley } \mu Q_s,
        \qquad D_0(s)\ge D_1(s)\ge\cdots\ge0 .
 \end{aligned}
$$
En efecto se aplica la misma exploración de §1, sustituyendo $J$ por la traslación sola. Los dos procesos están ordenados por coordenadas al usar las mismas marcas. Las transferencias interiores son monótonas pues $x\mapsto x-f(x)$ y $f$ son no decrecientes. También lo son los dos mapas del borde y el de $Q$ es menor o igual. Esto da la monotonía en $j$ y la no negatividad resulta del borrado en las alturas. Para cada $j$ los $D_j(s)$ crecen con $s$, pues se conserva toda la lista de borrados anteriores en la losa común y la evolución preserva el orden de alturas.

Con $D_j=\lim_{s\to\infty}D_j(s)$, para cada $b,l\ge1$ fijos,
$$
     \boxed{\displaystyle
                   \|D_j\|_b\le C_{K,b,l}(1+j)^{-l},\qquad j\ge0.}
\tag{PerdidaCono}
$$

Primero probamos, para cada $q$ fijo, que
$$
              \mathbb P(D_j(s)>0)\le C_{K,q}(1+j)^{-q},
                         \qquad j\ge0,\quad s\ge0.
\tag{EvitarCono}
$$
Basta tomar $j$ grande. A edad $z>0$ las marcas borradas, en las edades en que las hay, están en la fila $-N_{z-}$, donde $N$ cuenta los pasos de la exploración hacia atrás, un Poisson de tasa uno. Fijamos $\epsilon>0$ con $8\epsilon<1-\sup c$ en el compacto. Con excepción de probabilidad $O_q(j^{-q})$ estas filas son $\le -z+\epsilon(j+z)$ en todas esas edades. Para justificarlo basta Chernoff para $N_k$ a edades enteras $k$ y monotonía entre ellas, conservando la probabilidad exponencial al sumar. En concreto se pide $N_k\ge k-\epsilon(j+k)/2$, cuyo fallo, cuando el umbral es positivo, cuesta $\le e^{-c_\epsilon(j+k)}$. El margen restante absorbe una unidad si $j$ es grande.

En las mismas edades, un óptimo hacia $(j,0)$ desde el perfil ordinario de $-s$ se mantiene por encima de $j-cz-\epsilon(j+z)$ en posición espacial, salvo un error $O_q(j^{-q})$. Para verlo aplicamos [G] (TubM) en la potencia previa, con anchura natural $x^\xi$ para una duración $x$, $\xi=(p_0+1)/(2p_0)<1$. Usamos las duraciones $j,2j,4j,\ldots$ hasta la primera que supera a $s$. En cada una basta la tolerancia $\epsilon x/4$. Los errores se suman por ser $O_a(x^{-a(1-\xi)})$ a todo orden $a$ fijo.
Tomamos un óptimo para la duración final de la lista y lo restringimos a la ventana de largo $s$. En las ventanas más cortas sigue siendo óptimo desde cada perfil ordinario por composición. Para $0\le z\le j$ se usa la primera y para $x/2<z\le x$ la de largo $x$. Esto da la cota en todas las edades a la vez. Por la separación entre los dos bordes probados, de al menos $j+(1-c)z-2\epsilon(j+z)$, ese óptimo no usa ninguna de las marcas borradas. Sigue siendo un candidato del mismo valor, lo que prueba (EvitarCono). No se usó independencia entre las trayectorias y el borde.

Para controlar el tamaño sea $a\ge1$ determinista. Si $s>a$, miramos la altura de $j$ a tiempo $-a$. La parte anterior de la exploración empieza en la fila $-N_a$ y tiene frente al sitio $j$ una separación inicial $j+N_a$. Dado $N_a$, todos los relojes y el perfil ordinario hasta $-a$ conservan su ley, y (EvitarCono) trasladada muestra que el borrado anterior no cambió esa altura salvo probabilidad
$$
          C_q\mathbb E[(1+j+N_a)^{-q}]
                          \le C'_q(1+a)^{-q}.
$$
Se usó la cota de Chernoff para $N_a<a/2$. Para $s\le a$ no hay borrados anteriores. En el éxito, por monotonía en el tiempo de la altura tras los borrados,
$$
                D_j(s)\le h_j(0)-h_j(-a).
$$
El incremento ordinario tiene norma de cada orden fijo a lo sumo $C_q(1+a)$ por estacionariedad y Minkowski en intervalos unitarios. Para el control en una unidad se puede sumar sobre las marcas de la fila, usar Hölder con el conteo Poisson y compensar la suma de potencias de los $k_j$. Tomando $a=\sqrt y$ para $y\ge1$ se obtiene
$$
              \mathbb P(D_j(s)>y)\le C_q y^{-q/2}.
$$
Se pasa al límite por monotonía y se combinan los momentos uniformes de orden $2b$ con (EvitarCono), cambiando $q$ según $l$. Esto demuestra (PerdidaCono).

### 6.2. Una segunda ley del semieje

Por convergencia coordenada a coordenada las leyes $\mu Q_s$ tienden a la ley $\nu$ de $(\eta_i-D_{i-1}+D_i)_{i\ge1}$. De hecho la convergencia es en variación total, pues casi seguramente la lista de $D_j$ tiene soporte finito por (PerdidaCono) y cada $D_j(s)$ es entero y crece hasta su límite finito. En consecuencia $\nu Q_w=\nu$ para todo $w$ por la propiedad de semigrupo. En el acoplamiento, si $e_i=\mathbb E_\mu\eta_i-\mathbb E_\nu\eta_i$, se cumple
$$
        e_1=v,\qquad e_{i+1}=v-\mathbb E_\nu k_i,\qquad
                  0\le e_{i+1}\le e_i.
\tag{DeficitCono}
$$
En efecto al compensar $\sum_{j=1}^i\eta_j$ en la ley invariante $\nu$ resulta
$\mathbb E_\nu(\eta_{i+1}-\eta_1-k_i)=0$. Los momentos requeridos se tienen por (PerdidaCono). Al hacer tender $i$ a infinito obtenemos $\mathbb E_\nu\eta_1=r-v$. Esto da las dos identidades y luego la monotonía por acoplamiento y la constante de Lipschitz de $f$.

