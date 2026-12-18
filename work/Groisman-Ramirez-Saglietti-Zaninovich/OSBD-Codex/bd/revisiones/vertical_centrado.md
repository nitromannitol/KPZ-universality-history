# Vertical, escala de la tangente y momentos espaciales

15 de diciembre de 2026, Santiago. Propuestas para la prioridad 2, sin numeración de avances. Modelo bilateral clásico, ley ordinaria, perfiles de equilibrio minimizantes independientes de los relojes posteriores. Las pruebas siguientes son candidatas para revisión. Las deducciones están separadas de la cuestión pendiente de obtener por primera vez una potencia en la vertical.

## Una estimación en un único equilibrio

Escribo $j=v(0)$, $e(h)=v(h)-j$, $0<h\le h_0<\min(1,r_*)$. Para la evolución desde $\nu^0$, anclada en cero al comenzar, escribo
$$
     X_z(t)=h_z^0(t)-h_z^0(0)-jt,\qquad
     M_n(t,z)=\max_{|i-z|\le n}|h_i^0(t)-h_z^0(t)|.
$$
Para el plano $Y_z(t)=W_t(0;z)-jt=B_t(z)-jt$. Si $z=0$ omito el índice. Se tiene $\mathbb E X=0$, $\mathbb E Y\le0$. Usamos las convenciones de 001, 002 y 007. Las cotas crudas de integrabilidad proceden de los conos y 022. El coste $M_n$ tiene la misma ley en cualquier tiempo y centro deterministas. Una hipótesis sobre el máximo unilateral de $|S_k^0|$ da la misma para $M_n$ hasta una constante por traslación y desigualdad triangular.

Supóngase únicamente
$$
  \|M_n(0,0)\|_p\le C n^\chi,\qquad
      0<\chi<1,\quad d=p(1-\chi)>1,\qquad a=\chi/(1-\chi).
  \tag{H}
$$
Para $1\le q<d$ y $T\ge2$ propongo la cota
$$
  \sup_{t\le T}\{\|X(t)\|_q+\|Y(t)\|_q\}
       \le C_q D,\qquad D=h^{-a}+T e(h).
  \tag{V}
$$
La escala espacial es $D/h$. Se usan ideas de 003, 030, 032 y 056. La diferencia de hipótesis que interesa es que las entradas estacionarias a precios $\pm h$ no se consultan. Para esos precios sólo se necesitarán los primeros momentos de premios afines. El argumento de continuación vertical usa dos rutas reflejadas, como en la propuesta independiente del coordinador.

### La escala provisional y una conexión vertical

Pongo
$$
   U=D+\sup_{t\le T}\{\mathbb E|X(t)|+\mathbb E|Y(t)|\},
                 \qquad R=U/h,\quad R^\chi\le U .
$$
Todas estas cantidades son finitas. Para cualquier origen óptimo $x$ del plano en $z$,
$$
 W_t(\pm h;z)\ \ge\ W_t(0;z)\pm h(z-x).
$$
Por tanto $h$ por el máximo de $|z-x|$ entre los óptimos está mayorado por $W_t(h;z)+W_t(-h;z)-2W_t(0;z)$ y tiene media a lo sumo $2U$. Esto controla también la parte negativa de $W_t(\pm h;z)-jt$. Por su media, acotada superiormente por $T e(h)$, resulta
$$
                      \|W_t(\pm h;z)-jt\|_1\le C U .
$$

Para la salida desde cero con destino libre escribo $A_t(r)=\max_y\{H_{0,t}(0,y)+ry\}$. Invertir la lista de columnas usadas de una ruta, con los relojes en orden inverso, conserva los cobros entre marcas y sustituye el primero por una permanencia. El destino inverso es una de las columnas $w$ con $|w|\le1$. La lista vacía no causa problema. Así
$$
   A_t(r)\le \max_{|w|\le1}\widehat W_t(-r;w)+|r|,\qquad
   A_t(0)\ge\widehat W_t(0;0).
$$
La segunda desigualdad invierte una óptima de la recta en los relojes invertidos. Se obtiene $\|A_t(0)-jt\|_1\le C U$ y $\mathbb E A_t(\pm h)\le jt+C U$. Repetir la diferencia segunda controla en $C R$ la media del máximo desplazamiento de los óptimos de salida.

Por reflexión y Markov, con $L=\lceil C_1 R\rceil$ y $C_1$ fijo grande, la existencia de una ruta de algún $x\in[-L,0]$ hacia cero de puntaje al menos $jt-C_1U$ tiene probabilidad $\ge1/4$. Lo mismo vale de cero a algún $y\in[-L,0]$. Son dos sucesos crecientes para adición de marcas. La asociación de Poisson da probabilidad $\ge1/16$ a la intersección. Esta asociación también se obtiene aproximando por las cuentas en particiones finitas de espacio y tiempo, pues la ley condicional al aumentar una cuenta admite acoplamiento por adición y se pasa al límite por convergencia de martingalas.

Las rutas se encuentran por el orden de sus extremos y la ausencia de saltos simultáneos opuestos. El intercambio de colas da
$$
 H(0,0)+H(x,y)\ge H(x,0)+H(0,y).
$$
Simultáneamente para todos esos $x,y$, por comparación con el equilibrio,
$$
 H(x,y)\le jt+X(t)+M_L(t,0)+M_L(0,0).
$$
El coste a derecha, descontado $jt$, supera $C_2U$ con probabilidad $\le1/32$ tomando $C_2$ grande después de $C_1$. Por traslación obtenemos para $0\le t\le T$ y todo $z$
$$
               \mathbb P\{H_{0,t}(z,z)\ge jt-C_3 U\}\ge 1/32 .
 \tag{C}
$$
Aquí, y en los certificados siguientes, $H=-\infty$ sin acceso. La conexión en la misma columna siempre tiene acceso.

### Dos tiempos libres y el coste de cada desplazamiento

Fijo $0<t\le T$, $K$ grande, $w=\lceil K R\rceil$, $F=K U/8\ge1$. En la celda $I_z=[z-w,z+w]\cap\mathbb Z$ considérese la existencia de un segmento contenido en ella, entre dos tiempos libres de $[0,t]$, con premio centrado $Z=$ cobros menos $j$ por duración. Admitimos dos tipos de certificado.

* Con ambos extremos espaciales libres se exige $Z>F$.
* Con extremos prescritos $z\pm w$ al comienzo y $z$ al final se exige $Z>-2F$.

La probabilidad de la unión está acotada por $p_K\le C(K^{\chi-1}+K^{-1})$. Para justificar las dos paradas se comienza con tiempos en una grilla finita que contiene cero y $t$. Se mira la primera terminación exitosa, eligiendo el sitio terminal por la información ya vista. Se prolonga desde allí hasta $t$ terminando en el mismo sitio, por (C), con pérdida $\le C_3U$ y probabilidad condicional $\ge1/32$. Esta prolongación puede salir de la celda. Se conserva sólo el suceso de existencia con final fijo en tiempo $t$, la condición sobre los sitios extremos y la nueva cota de puntaje. En orden de revelación inverso de los relojes se elige el comienzo más tardío en la grilla de una de tales rutas. Se antepone otra conexión en la misma columna por (C). El resultado tiene tiempo inicial cero y tiempo final $t$, con coste adicional $C_3U$. No se condiciona en la elección original al efectuar la segunda parada. El precio total en probabilidad es un factor a lo sumo $32^2$.

Para el primer tipo se acota entonces $\max_{x,y\in I_z}H(x,y)-jt$ por $X_z(t)+M_w(t,z)+M_w(0,z)$ y se aplica Markov al nivel $F-2C_3U$. Para el segundo se acota $W_t(\pm h;z)-jt$ inferiormente por $h w-2F-2C_3U\ge K U/2$, con el signo que premia el desplazamiento. Esto da la cota anunciada. Grillas diádicas crecientes agotan ambos sucesos por la desigualdad estricta y la posibilidad de esperar sin cobrar junto a los extremos de la lista. La convención de partir una trayectoria atribuye cada marca a una sola pieza. Un corte que usa el estado anterior a un salto puede ponerse justo antes, sin alterar los cobros de la lista finita y manteniendo la desigualdad estricta.

Dividimos toda ruta que termina en cero, recorriéndola desde el final, al alcanzar por primera vez distancia $w$ de la columna del corte precedente. Resultan $m$ etapas completas y un resto. Cada etapa, leída en sentido cronológico, va del borde al centro de una celda, con signos sucesivos que especifican todos sus centros. El salto que descubre el nuevo borde en orden inverso corresponde al primer salto de la etapa en sentido cronológico. Se corta en el estado anterior a ese salto. Las oscilaciones dentro de cada etapa no superan el radio prescrito desde su centro.

En cada etapa, ahora en sentido cronológico, cada vez que el premio desde el último reinicio excede $F$ se guarda ese trozo y se reinicia la suma. Cada trozo guardado tiene premio $\le F+1\le2F$ y certifica el primer suceso de la celda. El sobrante tiene premio $\le F$. Si no se guardó ninguno y la etapa completa supera $-2F$, se guarda la propia etapa como certificado del segundo suceso. Para $b$ certificados, el premio de la etapa es a lo sumo $-2F+5Fb$. Para el resto de la ruta rige $F+5Fb$, usando sólo el primer tipo. Son certificados con marcas disjuntas. Con $l$ certificados en total, para $m$ fijado hay a lo sumo $2^m$ listas de signos y $\binom{l+m}{m}\le2^{l+m}$ distribuciones de las cuentas. La desigualdad de ocurrencia disjunta para listas crecientes de 003 da una cota $2^{2m+l}p_K^l$ para la probabilidad. Una violación de
$$
  Z(\pi)\le(1+s-m)F \qquad\hbox{para toda ruta $\pi$ a cero}
 \tag{P}
$$
exige $l>(s+m)/5$. Se fija $K$ suficientemente grande. Sumando en $m,l$, la probabilidad de violación es $\le C e^{-c s}$ para todo $s\ge1$.

### Colas y comparación de copias

Con probabilidad de fallo $\le C s^{-d}$, simultáneamente para todo $m\ge0$ se tiene
$$
        M_{(1+m)w}(0,0)\le(s+m)F/4 .
$$
Se agrupa $s+m$ entre $2^k s$ y $2^{k+1}s$ y se aplica (H) al radio mayor. El cociente de momentos aporta $(2^k s)^{-d}$ por $R^\chi\le U$. Junto con (P) se sigue que para ambas entradas el puntaje centrado de toda ruta es $\le C sF-cmF$ salvo probabilidad $\le C s^{-d}$. Esto da las colas superiores y, en el mismo suceso, localiza las rutas de puntaje $\ge-sF$ en una celda de radio $C_4sw$. Para el plano solo se puede omitir el fallo espacial en esta afirmación.

Para la cola inferior tomemos $b>d$ entero y $b$ celdas disjuntas de radio $\lceil C_5 s w\rceil$, la primera centrada en cero y las otras con centros sucesivos a distancia tres veces ese radio. Para cada destino central $z$, el premio plano restringido a su celda es $<jt-sF/2$ con probabilidad $\le C/s$ por Markov aplicado a $Y_z(t)$ y la localización anterior, aumentando $C_5$ si hace falta. Estos premios restringidos son independientes. Salvo fallo $\le C_b s^{-d}$, las oscilaciones inicial y final respecto a cero en la unión de las celdas son ambas $\le sF/8$, por (H). Si $X(t)<-sF$, comparando cada ruta restringida con el equilibrio inicial y final se deduce que todos los premios restringidos son $<jt-sF/2$. La cota de probabilidad es $C_b s^{-d}+(C/s)^b$. Para $Y(t)<-sF$ basta usar la cota obtenida para $X(t)<-sF/2$, localizar una óptima estacionaria de puntaje $\ge-sF/2$ y acotar el coste inicial en esa celda por $sF/4$. En consecuencia
$$
 \|X(t)\|_q+\|Y(t)\|_q\le C_q U,\quad q<d,\qquad
 \mathbb P\{\text{alguna óptima sale del radio } C_6s w\}\le C s^{-d}.
$$
La probabilidad vale para la unión de las dos entradas y todos los empates, para un destino fijo y una duración fija.

Tomamos sólo dos celdas así, con centros $0,z$, y completamos por separado cada una con relojes externos frescos, independientes entre sí y del ambiente de partida. Denotemos las variables planas completas de ambas copias por $\widetilde Y_1,\widetilde Y_2$. Son independientes con la ley de $Y$. En las celdas originales usamos un único equilibrio. En el éxito de las cuatro localizaciones, de probabilidad $\ge1-C s^{-d}$,
$$
 |\widetilde Y_i-X_{z_i}(t)|\le 2 M_{\lceil C_7 s w\rceil}(0,0),
 \qquad |X_0(t)-X_z(t)|\le M_{\lceil C_7 s w\rceil}(0,0)+M_{\lceil C_7 s w\rceil}(t,0).
$$
En el fallo se usa Hölder con un $1<q<d$. Como $\mathbb E X=0$, la diferencia de medias se controla por $\mathbb E|\widetilde Y_1-X_0|$ y la desviación absoluta media del plano respecto de su media por $\mathbb E|\widetilde Y_1-\widetilde Y_2|$. Por tanto
$$
 U\le D+C_s R^\chi + C s^{-d(1-1/q)} U.
$$
Fijando $s$ grande y absorbiendo la potencia sublineal de $U$ con $R=U/h$, se obtiene $U\le C D$. Esto prueba (V) y permite sustituir $w$ por $C D/h$ en las localizaciones. En particular no se usó estimación espacial para una pendiente auxiliar.


### Consecuencias de la prueba precedente

Una cota que sólo necesita primera media y localización es
$$
               U^3\ge c T h. \tag{N}
$$
En efecto, al nivel $t=T$ elijamos un radio determinista $C U/h$ y una ventana $[-C U,C U]$ de valores de $Y(T)$ que conjuntamente tengan probabilidad de éxito al menos $1/2$ para la localización de una óptima y el valor de la lectura. Recortemos $Y$ a esa ventana ampliada por una unidad. Una inserción en la posición de la ruta elegida en cualquier tiempo sin marca aumenta el recorte en al menos una unidad en el éxito. Todas las demás inserciones tienen efecto no negativo. Al tomar covarianza con el conteo compensado en el radio indicado y toda la duración, (106) de 019 da al menos $T/2$. Cauchy da a lo sumo $C U\sqrt{TU/h}$. Es la versión truncada de (183).

Bajo (H) resulta $D^3\ge c T h$. Tomar $T=A h^{-1-3a}$ con $A$ fijo grande da
$$
                    e(h)\ge c h^{1+2a}.
$$
Por dualidad $\Delta(s)=j-g(s)\le C |s|^{1+1/(2a)}$ cerca de cero. Se usa que la pendiente de apoyo $R(s)=-g'(s)$ está cerca de cero allí, por la diferenciabilidad de $g$ y la simetría. En particular (146) da una potencia espacial genuina, de todos los órdenes y localmente uniforme en pendientes. Más abajo se retira la condición $d>1$ para la equivalencia de existencia.

Si $e(h)\le C h^\gamma$, $\gamma\ge1$, elegir $h=T^{-1/(a+\gamma)}$ en (V) da $T^{a/(a+\gamma)}$ para la norma. Con $d>2$ esto da la varianza del plano $\le C T^{2a/(a+\gamma)}$. Es una mejora de potencia si $\gamma>a$. La deducción de (146) sola, partiendo de $\Delta(s)\lesssim |s|^{1+\rho}$, da $\chi=(1+\rho)/(1+2\rho)$ salvo logaritmos y $a=1+1/\rho$. Por dualidad esa hipótesis da una **cota inferior** de orden $h^{1+1/\rho}$ sobre $e(h)$. Incluso si se añade la cota superior del mismo orden, el exponente resultante de la norma queda en $1/2$. Aquí hay una barrera cuantitativa para la sustitución directa de (146).

## Reducción a una sola primera media por duplicación del tiempo

Se puede eliminar la integrabilidad de las colas del equilibrio en el argumento para el plano. Supongo solamente
$$
                    \mathbb E M_n(0,0)\le C n^\chi,\qquad
                    0<\chi<1,\qquad a=\chi/(1-\chi).
 \tag{H1}
$$
Sea $b\colon [1,\infty)\to [1,\infty)$ con
$$
    (t/s)^\beta\le b(t)/b(s)\le (t/s)^\lambda
         \qquad(1\le s\le t),\qquad 0<\beta\le\lambda<1.
 \tag{E}
$$
En cada $t\ge1$ se exige **una** de estas dos condiciones, con una constante $C_0$ uniforme.

* Se tiene $\sqrt t\le C_0 b(t)$.
* Existe $h=h(t)\in(0,h_0]$ con $h^{-a}+t e(h)\le C_0 b(t)$.

Si $A=1+\sup_{t\ge1}\mathbb E |Y(t)|/b(t)$ es finito, entonces bajo (H1) propongo
$$
       A\le C,\qquad
       \|Y(t)\|_q+\|X(t)\|_1\le C_q b(t)\quad (t\ge1,\ 1\le q<\infty).
 \tag{D}
$$
Para la primera alternativa, la conclusión sobre $X$ requiere cuidado con los logaritmos de (137). Allí basta $X(t)\ge H_{0,t}(0,0)-jt$ con $\mathbb E X=0$ y (441) para la semilla vertical. Las constantes de (D) dependen sólo de los parámetros fijos, incluidos $\beta,\lambda,C_0$. La finitud provisoria de $A$ se forzará añadiendo una potencia de orden $>1/2$ a $b$ y retirándola después.

### Cotas uniformes a escala provisional

Para $0\le u<1$ extendemos $b(u)=b(1)$. En un horizonte $t\ge1$ de la segunda alternativa tomamos $U=A b(t)$, $R=U/h(t)$. Se tiene $R^\chi\le C_0^{1-\chi} A^{-(1-\chi)} U$. Para todo $u\le t$ la primera media de $Y(u)$ es $\le C U$, y $t e(h(t))\le C_0 U$. La cota de desplazamiento del origen plano de la primera prueba, con esta misma $h(t)$, da $\mathbb E|x|\le C R$ para un óptimo elegido con los relojes hasta $u$ y destino cero. Esa elección es independiente del perfil estacionario inicial. Por tanto
$$
   X(u)\ge Y(u)+h_x^0(0)-h_0^0(0),\qquad
   \mathbb E|X(u)|=2\mathbb E X(u)^-
      \le 2\mathbb E|Y(u)|+C(1+\mathbb E|x|)^\chi\le C U .
$$
En particular la prueba de (C), las dos paradas, los certificados y (P) siguen siendo válidas. Hasta allí sólo se usaban primeras medias, con constantes fijas. De (P) se obtiene
$$
        \|Y(t)^+\|_q\le C_q U\quad(q<\infty).
$$
La localización de óptimos de las dos entradas al radio $C sR$ permanece válida con fallo $C s^{-(1-\chi)}$. Para la entrada estacionaria usamos la unión diádica de la primera prueba con $p=1$ y Markov con $\mathbb E |X(t)|\le C U$ para descartar puntajes óptimos menores que $-sF$. Para el plano basta (P) y Markov. No se integra en $s$ esta estimación.

Para la parte negativa del plano usamos concatenación en tiempos $t/2,t$. Elegimos una óptima de la recta en la segunda mitad, y en la primera una óptima de la recta con destino en el origen de la primera elección. Su valor tiene la ley de $W_{t/2}(0;0)$ condicionalmente en toda la segunda losa. En consecuencia $Y(t)^-$ está dominada en ley por $V_1+V_2$ con $V_1,V_2$ independientes de ley $Y(t/2)^-$. Para un entero $q>\max(2,1/\beta)$ y $v_1,v_2\ge0$ vale
$$
 (v_1+v_2)^q\le (1+\epsilon)(v_1^q+v_2^q)
                    +C_{q,\epsilon}(v_1 v_2)^{q/2}.
$$
Por continuidad, se separan los cocientes extremos y el compacto restante. Por independencia, interpolando $\mathbb EV_1^{q/2}$ entre los momentos de orden $1$ y $q$ y usando Young se obtiene
$$
   \mathbb E (Y(t)^-)^q
       \le (2+3\epsilon)\mathbb E (Y(t/2)^-)^q
                                      + C_{q,\epsilon} (A b(t/2))^q.
$$
Tomamos $\epsilon$ con $(2+3\epsilon)2^{-\beta q}<1$. Por (E) la iteración hasta $1\le t<2$ da $\|Y(t)^-\|_q\le C_q A b(t)$. No requiere la segunda alternativa en los tiempos menores. Para duraciones de la primera alternativa, (441) con la concentración indicada en 072 da todas las normas de $Y$ a coste $C_q b(t)$. Por lo tanto en ambas alternativas y para todo $q<\infty$
$$
                       \|Y(t)\|_q\le C_q A b(t).
 \tag{I}
$$
Esta uniformidad de las colas del plano será la que permita pasar de probabilidad a primera media.


### Fluctuación del plano y sesgo

Supongamos por contradicción una sucesión de funciones admisibles con parámetros comunes y $A\to\infty$. Para cada $t$ de la segunda alternativa, comparamos dos copias independientes de $Y(t)$ con un equilibrio compartido como en la primera prueba. Con $s$ fijo grande, el fallo de localización cuesta $C s^{-(1-\chi)}$. En el éxito la diferencia entre los dos planos es en módulo a lo sumo una constante por las oscilaciones iniciales y finales del equilibrio en radio $C sR$. Por (H1), su coste medio dividido por $U$ es a lo sumo $C_s A^{-(1-\chi)}$. En el fallo se usa (I) **sólo en los dos planos**. Cauchy cuesta $C s^{-(1-\chi)/2}U$. Primero haciendo $A\to\infty$ y luego $s\to\infty$,
$$
            \mathbb E|Y(t)-\mathbb E Y(t)|=o(A b(t))
$$
uniformemente en $t$. En la primera alternativa es inmediato por (441).

Pongamos $D_t=-\mathbb E Y(t)\ge0$. Para $t$ de la segunda alternativa elegimos la escala provisional $U=A b(t)$ y el precio $h(t)$ también para el horizonte $2t$. Sigue siendo válido el argumento de localización con constantes fijas, pues $b(2t)\le2^\lambda b(t)$ y $2t e(h(t))\le2C_0 b(t)$. Concretamente, fijamos un mismo ambiente y perfil inicial de equilibrio. Exigimos las localizaciones del plano en $2t$, del plano en $t$ y del equilibrio en $t$, todos con destino cero y radio $C sR$. El fallo total es $\le C s^{-(1-\chi)}$.

Sea $x$ el origen y $z$ la posición en tiempo $t$ de una ganadora para $Y(2t)$. En el éxito ambos sitios caen dentro del radio. Su prefijo centrado está acotado por $h_z^0(t)-h_x^0(0)-jt$, que es a lo sumo $X(t)+M_{\lceil C sR\rceil}(t,0)+M_{\lceil C sR\rceil}(0,0)$. A su vez $X(t)\le Y(t)+M_{\lceil C sR\rceil}(0,0)$ por localización de la óptima estacionaria. El sufijo centrado es a lo sumo $Y'(t)$, la lectura plana en la segunda mitad hacia cero. Así
$$
  Y(2t)\le Y(t)+Y'(t)+ M_{\lceil C sR\rceil}(t,0)
                                  +2M_{\lceil C sR\rceil}(0,0).
$$
Ningún campo se evalúa con una hipótesis de independencia en $z$ o $x$. Fuera del éxito, (I) controla los tres planos en segunda norma. Por las mismas dos elecciones de límites,
$$
                         2D_t\le D_{2t}+o(A b(t)).
$$
Para $t$ de la primera alternativa basta $D_t=O(b(t))$ y $D_{2t}\ge0$. Uniendo fluctuación y sesgo,
$$
    \mathbb E|Y(t)|\le \tfrac12\mathbb E|Y(2t)|+o(A b(t)).
$$
Al tomar el supremo resulta $A-1\le 2^{\lambda-1} A+o(A)$, imposible. Esto demuestra la primera conclusión de (D). Las normas siguen de (I), la cota de primera media de $X$ y la observación para la primera alternativa.

### Aplicación al exponente de la varianza

Si $e(h)\le C h^\gamma$ para algún $\gamma\ge1$, se toma
$$
   \theta=\frac{a}{a+\gamma},\qquad
   b(t)=t^\theta+\delta t^\lambda,\qquad
   \max(1/2,\theta)<\lambda<1,\qquad 0<\delta<1.
$$
La segunda alternativa vale con $h(t)=h_0 t^{-1/(a+\gamma)}$. La primera media cruda de (441) da $A<\infty$ para cada $\delta$. Las constantes son uniformes y dejando $\delta\downarrow0$ obtenemos
$$
        \|B_T-jT\|_q+\|X(T)\|_1\le C_q T^\theta,\qquad
        \operatorname{Var} B_T\le C T^{2\theta}.
$$
En particular basta (H1) con $\chi<\gamma/(1+\gamma)$, **sin pedir otro momento espacial**, para la mejora de potencia de la varianza. La hipótesis superior de $e$ siempre vale con $\gamma=1$ por convexidad. Justo en $\chi=1/2$ haría falta $\gamma>1$ o una ruta distinta para esa mejora.

### Aplicación a la existencia de una potencia espacial

Fijemos ahora $0<\beta<1/3$ y $1/2<\lambda<1$. Para cada $h$ pequeño ponemos
$$
                 b_h(t)=h^{-a} t^\beta+ e(h)^{2\lambda-1} t^\lambda.
$$
Para $t\ge e(h)^{-2}$ domina $\sqrt t$ y para $t\le e(h)^{-2}$ el segundo término domina $t e(h)$. Por tanto (D) es uniforme en $h$, con $A$ finito por (441) y $e(h)>0$ por estricta convexidad de $v$ cerca de cero. A duraciones $t\le e(h)^{-2}$ vale también la localización sobre $b_h(t)/h$ de la prueba y así (N) da $b_h(t)^3\ge c t h$. Elijamos
$$
      t=L h^{-(1+3a)/(1-3\beta)}
$$
con $L$ fijo grande. Cuando $t\le e(h)^{-2}$ el primer término de $b_h(t)$ es menor que $\tfrac12 (c t h)^{1/3}$ y deducimos
$$
        e(h)\ge c_{\beta,\lambda} h^P,\qquad
        P=\frac{\lambda(1+3a)-a-\beta}{(1-3\beta)(2\lambda-1)}.
$$
Si $t>e(h)^{-2}$, la cota $e(h)>t^{-1/2}$ es aún más fuerte pues $P>(1+3a)/(2(1-3\beta))$. Al llevar $\beta$ cerca de cero y $\lambda$ cerca de uno se obtiene
$$
                     e(h)\ge c_\epsilon h^{1+2a+\epsilon}
                           \qquad(\epsilon>0).
 \tag{L}
$$
Así son equivalentes las siguientes afirmaciones de existencia, sin identificar los exponentes entre ellas.

* Hay una potencia estrictamente menor que uno para la primera media del máximo en pendiente cero.
* Hay una cota inferior polinómica $v(h)-v(0)\ge c h^P$ con algún $P>1$ cerca de cero.
* Hay una cota superior $g(0)-g(s)\le C |s|^{1+\rho}$, $\rho>0$, cerca de cero.
* Hay una potencia espacial estrictamente menor que uno para todos los momentos finitos, uniformemente en cada compacto interior de pendientes.

En orden se aplican (L), dualidad, (146) y restricción a la pendiente cero. Para la segunda implicación también se puede usar directamente que $\Delta(s)=\max_r(rs-e(r))$ y que el precio del máximo tiende a cero. Si se conoce sólo $\mathbb E|S_n^0|\le C n^{\chi_0}$ con $\chi_0<1$, alcanza para la primera afirmación con peor exponente. En efecto, interpolando con la cota cruda $C_p n$ en un orden $p$ arbitrariamente grande se obtiene $\|S_n^0\|_{2-\chi_0}\le C_\epsilon n^{1/(2-\chi_0)+\epsilon}$. En la descomposición diádica del máximo el peor coste en cada nivel es el de un bloque por el número de bloques elevado a $1/(2-\chi_0)$, con suma geométrica gracias al $\epsilon$. Queda (H1) con todo $\chi>1/(2-\chi_0)$ menor que uno. Esta variante no preserva el umbral óptimo de la aplicación a varianza.


## Mejora incondicional a escala de la tangente por árboles de conexiones

Se puede usar (441) para el máximo espacial **en primera media** evitando los tiempos libres de (142) y (143). Sean $r$ en un compacto interior de pendientes, $[c-d,c+d]$ en un compacto de direcciones de $\mathcal I$, $d>0$, y
$$
 G_r(u)=v(r)-g(u)-r u,\qquad
 \Gamma=\max_{|u-c|\le d} G_r(u),\qquad
 B(t)=\sqrt{t/\log(2+t)}.
$$
Para $M_n^r=\max_{|i|\le n}|h_i^r(0)-h_0^r(0)+r i|$, en la ley de equilibrio,
$$
             \mathbb E M_n^r
                   \le C\left(B(n/d)+\frac n d\,\Gamma\right).
 \tag{T}
$$
Las constantes dependen sólo de los dos compactos. En particular para $r=c=0$ se sustituye $\sqrt{n/d}\,\ell(n/d)^{3/2}$ en (140) por $\sqrt{n/d}\,\ell(n/d)^{-1/2}$ en primera media. En una cara cualquiera se centra la banda alrededor de un punto interior de la cara y queda $C\sqrt{n/(d\log(2+n/d))}$ sin penalización, con dependencia explícita en el semiancho $d$. No se exige separar de cero la dirección central de la banda.

### Construcción y control de los cortes

Tomamos $t=4 n/d$ y en $[-t,t]$ una evolución en equilibrio desde el extremo izquierdo, con las anclas conservadas. Escribimos
$$
                      F_i(u)=h_i^r(u)+r i-v(r)u.
$$
Para dos puntos deterministas la diferencia de sus $F$ tiene media cero. Elegimos origen $x$ entero más próximo a $-ct$ a tiempo $-t$, y destino $y$ entero más próximo a $ct$ a tiempo $t$. Vamos a comparar el origen con una malla central y la misma malla con el destino. Para cualquier $q<\infty$ fijo habrá un coste aleatorio de norma $\le C_q B(t)$ fuera de $2t\Gamma$, excepto en un fallo de probabilidad menor que una potencia prefijada de $t^{-1}$. El título de primera media se debe a que al final se tomará la media exacta de $F_y(t)-F_x(-t)$.

En la primera mitad los nodos de generación $l$ tienen tiempo $u_l=-t2^{-l}$ y sus coordenadas espaciales son los redondeos de
$$
              c u_l+z,\quad z\text{ punto medio de una de las }2^l
              \text{ partes iguales de }[-n,n].
$$
Se usa el parentesco binario de esas partes. El tiempo de cada arista de generación $l\ge1$ es $\tau_l=t2^{-l}$. La diferencia entre los dos puntos medios es $\pm n2^{-l}$, de modo que la velocidad de la arista está a distancia $\le d/4+1/\tau_l$ de $c$. En la segunda mitad se ponen los nodos en $-u_l$ con coordenadas redondeadas de $-c u_l+z$ y se recorren hacia la raíz. Las velocidades cumplen el mismo control. Se detiene a la última generación $m$ con $\tau_m\ge C_1\log(2+t)$, tomando $\tau_0=t$. Para $t$ grande, $\tau_m<2C_1\log(2+t)$. Se une cada pareja de nodos enfrentados pasando por el sitio central redondeado de $z$ a tiempo cero, con dos aristas de duración $\tau_m$ y velocidad a distancia $\le 1/\tau_m$ de $c$.

Por el margen del compacto y $t$ grande, las velocidades reales quedan en un compacto ampliado aún interior. Para cada arista de duración $\tau$ y velocidad $u$ se tiene $\tau G_r(u)\le\tau\Gamma+C$ por Lipschitz local uniforme de $g$. Así se cubren incluso los casos $d\ll1/\log t$ en que el redondeo excede el ancho de la banda. Por (10) la probabilidad de algún fallo de acceso en todo el árbol es $\le C t^{-A}$ para cualquier $A$ fijado de antemano, eligiendo $C_1$ después de $A$. Para cada arista el error de $H^+$ respecto de $\tau g(u)$ tiene norma $p$ a lo sumo $C_p B(\tau)$ por (441) y (74). En un nivel de a lo sumo $C2^l$ aristas, el máximo cuesta $C_p 2^{l/p}B(\tau_l)$ en esa norma. Para $p>\max(q,2)$ la suma de estos costes sobre todos los niveles, con las dos conexiones centrales, es $\le C_p B(t)$, pues
$$
   B(t2^{-l})/B(t)\le C (1+l)^{1/2}2^{-l/2}.
$$
Los costes por redondeo suman $O(\log t)$. No se toma un máximo independiente por cada uno de los $2^m$ caminos completos.

En el éxito, para todo sitio $z'$ de la malla a tiempo cero,
$$
  F_x(-t)-t\Gamma-E \le F_{z'}(0)\le F_y(t)+t\Gamma+E ,
                      \qquad \|E\|_q\le C_q B(t).
$$
Todo sitio de $[-n,n]$ queda a distancia $O(1+n2^{-m})=O(\log(2+t))$ de la malla. Los gradientes centrados en el intervalo tienen máximo en norma $q$ de orden $O_q(\log(2+t))$ por la cola exponencial y unión. Ampliando $E$ a coste $O_q(\log^2(2+t))$ obtenemos la misma desigualdad para el intervalo entero. Restar ambos extremos da
$$
 M_n^r\le F_y(t)-F_x(-t)+2t\Gamma+2E.
$$
En el fallo, $M_n^r$ y $F_y(t)-F_x(-t)$ tienen segundas normas crudas $O(1+t)$, así que el coste de quitar el indicador al tomar esperanzas es acotado eligiendo $A\ge4$. La cancelación de la media del incremento de $F$ prueba (T). Para tiempos acotados basta la triangular en los gradientes locales.

### Alcance en pendientes y escalas naturales

A $c=0$, $\Gamma=e(|r|)+\Delta(d)+|r|d$. En particular, para $\delta=\delta(T)>0$ dada por $e(\delta)=B(T)/T$ y $Q=B(T)/\delta$, tomemos $d=\epsilon_0 Q/T$ con $\epsilon_0>0$ fijo pequeño. El precio $\delta$ existe para $T$ grande y tiende a cero. Por convexidad $Q/T=e(\delta)/\delta\le1$, y para $|u|\le Q/T$ se cumple $\Delta(u)\le\delta |u|$ como en (241). En la ventana $|r|\le\delta$ obtenemos
$$
       \sup_{|r|\le\delta}\mathbb E M_{\lfloor Q\rfloor}^r
                              \le C B(T).
 \tag{A}
$$
Más precisamente, para cada $1\le n\le Q$ sustituimos $d$ en (T) y tenemos $C[B(nT/Q)+n\delta]$. Para $r=0$ esta conclusión a la escala natural no requiere una hipótesis de cara ni una cota polinómica previa. Si el equilibrio se muestrea en otra posición fija, vale lo mismo por traslación.

Para $r=0$ y $q>1$, la desigualdad anterior a promediar y (137) dan el mayorante de (140). Se lo puede mejorar interpolando con (T). En concreto, para $0<\theta<1/q$,
$$
        \|M_n^0\|_q\le C_{q,\theta}\left[
                  \sqrt{n/d}\,\ell(n/d)^{3/2-2\theta}
                         + n\Delta(d)/d\right].
$$
Para no mezclar la penalización con ambas normas se aplica la interpolación a $(M_n^0-2t\Delta(d))^+$. Su primera norma es a lo sumo $C B(t)$ porque el incremento de referencia satisface $\|F_0(t)-F_0(-t)\|_1\le C B(t)$ por la semilla vertical y media cero. La norma de orden $p=(1-\theta)/(1/q-\theta)$ se controla por (137). Se usa Cauchy y las normas crudas de orden $2p$ para los fallos tomando $A$ suficientemente grande. Las potencias puras del instante $T$ no mejoran por esta interpolación.


## Aún menos información, una cota casi segura sin momentos del prefactor

La reducción por duplicación admite esta variante. En la ley $\nu^0$ basta para el plano que exista $0<\chi<1$ tal que
$$
                L=\sup_{n\ge1}n^{-\chi}M_n(0,0)<\infty
                        \quad\text{casi seguramente}.
 \tag{H\omega}
$$
No se necesita que $L$ tenga siquiera un momento positivo. Se conservarán (D) para $A$ y para todas las normas del **plano**, la aplicación a la varianza con $\theta=a/(a+\gamma)$ y el piso (L) para $e(h)$. La primera norma de $X$ a escala $b(t)$ no se reclama en esta variante. La condición se puede formular también con $|S_n^0|$ en las dos orientaciones y el mismo exponente determinista. Conviene fijar explícitamente las dos orientaciones, o usar reflexión del equilibrio a pendiente cero.

### Sustituir la primera media por un cuantil

Escribamos $\Psi(l)=\mathbb P(L>l)\downarrow0$. En cualquier tiempo y centro deterministas la cota simultánea $M_n\le l n^\chi$ para todo $n$ falla con probabilidad $\Psi(l)$ por estacionariedad. Fijemos un número $\eta>0$ muy pequeño, primero, que precisaremos enseguida. En el argumento de (D), a tiempo $t$ de la segunda alternativa y con $U=A b(t)$, pongamos
$$
   q_\eta(Z)=\inf\{v\ge0:\mathbb P(Z>v)\le\eta\},\qquad
   V=U+\sup_{0\le u\le 2t} q_\eta(X(u)).
$$
$V$ es finito por los momentos crudos a horizonte fijo y $\mathbb P(X(u)>V)\le\eta$. Ahora $R=V/h(t)$ y
$$
             R^\chi/V\le (C_0 b(t)/V)^{1-\chi}.
$$
La cota de primera media del plano sigue siendo $C U$ hasta $2t$. La misma cota para los dos premios afines auxiliares y la de los desplazamientos iniciales usan sólo ese dato del plano y $2t e(h(t))\le2C_0 b(t)$. Las repetimos con $V$ en lugar de $U$.

Para (C), el exceso de la altura que compara todos los extremos se controla ahora en probabilidad por $\eta+2\Psi(l)$ al coste $V+2l\lceil C_1 R\rceil^\chi$. Tomamos $\eta<1/128$ y $l$ grande para que el fallo sea $<1/32$. Se obtiene (C) a escala $V$ con la misma probabilidad $1/32$. Para el primer tipo de certificado tras las dos paradas queda
$$
   \mathbb P\{X(u)+M_w(u,0)+M_w(0,0)>F-2C_3V\}
                  \le\eta+2\Psi(c K^{1-\chi})
$$
con $F=K V/8$, $w=\lceil K R\rceil$ y $K$ grande. Para el segundo tipo sigue la cota $C/K$ con los premios afines. Por tanto
$$
             p_K\le 32^2\big(\eta+2\Psi(c K^{1-\chi})+C/K\big)
$$
con una constante que cubre ambos signos en el último término. En el conteo de (P) basta, por ejemplo, $p_K\le 2^{-24}$, pues $2^{2m}(2p_K)^{(m+s)/5}$ ya es sumable en $m$ con cola exponencial en $s$. Se elige $\eta<2^{-36}$ antes de todo lo demás y $K$ fijo suficientemente grande al final. Así (P) vale con sus constantes uniformes. Las normas del plano todavía están a escala $V$ en esta etapa.

### Cerrar el cuantil con la escala del plano

Para un $u\le 2t$ determinista, salvo probabilidad $C e^{-cs}$ rige (P) con horizonte $u$. Si además $L\le l$, entonces en cualquier trayectoria con $m$ etapas el aporte estacionario inicial tiene módulo a lo sumo $l((1+m)w)^\chi$. Para $l$ y $s$ fijos, existe $m_0=m_0(l,s)$ uniforme tal que en $m>m_0$ el puntaje estacionario total es negativo. En efecto $w^\chi/F\le C$ y $m^\chi=o(m)$. En $m\le m_0$ basta comparar el premio de cada trayectoria con $Y(u)$. Por tanto,
$$
       X(u)\ \le\ \max\{0,\ Y(u)+l((1+m_0)w)^\chi\}
$$
salvo probabilidad $\le C e^{-cs}+\Psi(l)$. Elegimos $s,l$ para que ésta sea menor que $\eta/2$. Si $V/U$ fuese suficientemente grande, el término determinista con $l$ sería $\le V/4$ por la cota para $R^\chi/V$, y $\mathbb P(Y(u)>V/4)<\eta/2$ por Markov a escala $U$. Luego $q_\eta(X(u))\le V/2$ para todo $u\le2t$, lo que contradice la definición de $V$ si $V>2U$. Se concluye $V\le C U$. No hace falta que se alcance el supremo de los cuantiles en la edad elegida.

Para toda tolerancia $\delta>0$ y $u\le 2t$ determinista podemos ahora pedir que **todas** las óptimas del plano y del equilibrio hacia cero se queden en radio $C_\delta U/h(t)$ con fallo $\le\delta$. En efecto exigimos (P) con $s$ grande, $L\le l$ y $Y(u)\ge-C_\delta U$. La cota de premio $(1+s-m)F$ obliga a $m$ acotado para una óptima plana. Tal trayectoria da también un puntaje de equilibrio $\ge-C'_\delta U$ al agregar el valor inicial, por la cota con $l$. Para las rutas de equilibrio con $m$ grande el término $-m F$ domina a $l((1+m)w)^\chi$ y se concluye la localización. En particular no se usó Markov para la parte negativa de $X$.

### Duplicación y consecuencia

Queda (I) por (P) y el mismo argumento de las mitades independientes. En las comparaciones de copias y la duplicación tomamos $\delta$ fijo, exigimos las localizaciones recién probadas y, a los tiempos inicial y final de cada comparación, $L\le l_\delta$ en el centro de referencia correspondiente. El fallo total cuesta $C\delta$ en probabilidad y se trata con (I) sólo para variables planas, a coste $C\sqrt{\delta}U$. En el éxito los errores espaciales cuestan $C_\delta(U/h(t))^\chi$, que dividido por $U$ es $O_\delta(A^{-(1-\chi)})$. Tomando primero $A\to\infty$ y después $\delta\downarrow0$ obtenemos exactamente la misma contradicción de (D). La localización a probabilidad fija permite también (N) en la aplicación al piso (L).

Así a la lista de equivalencias de existencia de potencia se puede agregar $(\mathrm{H}\omega)$ para algún exponente. Para el regreso desde las normas espaciales de todos los órdenes se aplica Markov sobre tamaños diádicos con un exponente ligeramente mayor y Borel–Cantelli. A la inversa, en la deducción de varianza desde $(\mathrm{H}\omega)$ no hay que agrandar $\chi$ si ya se dio la cota con ese exponente.


### Formulación en términos de excesos sobre una recta

En la variante de cuantiles se puede reemplazar la cota casi segura por la siguiente condición de ajuste probabilístico en un único equilibrio. Para
$$
     Z_h=\sup_{i\in\mathbb Z}
               \big(|h_i^0(0)-h_0^0(0)|-h|i|\big)^+,\qquad a>0,
$$
basta que el conjunto de leyes de $h^a Z_h$, $0<h\le h_0$, sea ajustado. Esto es automático bajo la cota casi segura con $a=\chi/(1-\chi)$ al maximizar $L n^\chi-hn$. Para reproducir las elecciones del argumento bajo la condición de ajuste únicamente, dado $\delta>0$ pedimos en una sección determinista y para un precio auxiliar $\zeta h$ que
$$
            M_n\le \zeta h n+C_\delta(\zeta h)^{-a}
             \qquad\text{para todo }n,\qquad 0<\zeta\le1 .
$$
La probabilidad de fallo es $\le\delta$ para esa elección de precio, sin exigir el éxito simultáneo para todos los precios. En la conexión vertical se puede usar $\zeta=1$. En las dos paradas para el exceso libre se eligen primero $\delta$ pequeño según el conteo y $\zeta$ pequeño para que el coste de dos oscilaciones lineales en $w=\lceil K V/h\rceil$ sea $<K V/32$. Después se elige $K$ grande para que las constantes se absorban igualmente. En el cierre del cuantil y la localización se toman $s,\delta$ según el fallo deseado y luego $\zeta\le1/64$. Para $m$ grande el coste $\zeta h(1+m)w$ se absorbe en $-mF$ y $C_\delta(\zeta h)^{-a}\le C_{\delta,\zeta} V$. En el cierre del cuantil se puede además hacer el coste en los $m$ acotados arbitrariamente pequeño en unidades de $V$ cuando $V/U\to\infty$. Concretamente una vez $\zeta\le1/64$ se tiene $\zeta h(1+m)w\le(1+m)F/4$. En el régimen $V/U\to\infty$ el término constante es $\le F$ para cualquier $\zeta$ fijo, por lo que se elige $m_0$ según $s$ solamente. Después se reduce $\zeta$ según $m_0,K$ y finalmente se hace $V/U$ grande. Para las copias y la duplicación, a $\delta$ fijo la localización ya está elegida. Se pide en cada sección un precio todavía menor $\zeta h$ para reducir la contribución lineal a una fracción arbitraria de $U$. Luego $C_\delta(\zeta h)^{-a}/U\to0$ a $\zeta$ fijo por $A\to\infty$. Esto da el mismo cierre para el plano.

Esta última formulación se refiere al precio determinado por el horizonte estudiado. No presupone una probabilidad de fallo con tasa en $h$ ni el control de un máximo sobre todos los precios a la vez.

## Estado de las implicaciones

El resultado (T) es incondicional con los insumos de 072. Da una mejora logarítmica del máximo en primera media al coste de forma indicado. Las demás reducciones identifican hipótesis suficientes para mejorar una potencia del plano. No verifican aún la estimación espacial uniforme de (168) a través de la vertical. En particular, el ajuste de $h^a Z_h$ con $a<\gamma$ cuando $e(h)\lesssim h^\gamma$ sería suficiente, pero no se deduce de (T). Usar (335) en la vertical para suplir ese paso invocaría precisamente la información espacial que se intenta obtener.

