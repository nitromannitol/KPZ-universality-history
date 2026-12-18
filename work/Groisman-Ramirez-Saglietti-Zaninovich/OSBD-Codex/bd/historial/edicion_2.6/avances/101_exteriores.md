# 101 · Frecuencia de buenos datos exteriores

15 de diciembre de 2026, versión 1. BD bilateral de adhesión lateral en $\mathbb Z$, en la ley ordinaria de los relojes de Poisson de tasa uno con equilibrio minimizante independiente del futuro. Desarrollamos la parte ordinaria de revisiones/exteriores.md v1 §§1–7, del 15 de diciembre, con el control de 095 y la pérdida de 098. Antecedente, ../eje/avances/318_las_celdas_y_sus_datos_exteriores.md del 14 de diciembre. Insumos, 001 v2 §§1–4, 007 v2 §§1–3, 085 v1 §6 con 086 v1 §13, 091 v1 §§1–4, 095 y 097–100 v1.

## 1. Centros próximos a la separación

Como en 097 tomamos dos grupos de sitios con $M=2$, $\beta=4/5$ y premios físicos deterministas arbitrarios. Sean $X,Y$ los ganadores inferiores, $(i_*,u)$ su separación, con la primera coordenada en la fila menor después de la marca. Usamos los índices $I=[N/4,N/3]\cap\mathbb Z$, $N=\log_2 n$, y las convenciones de 100 para celdas, recintos y condiciones del exterior. Escribimos $C_j(i,v)$ para la celda que contiene el sitio $i$ a tiempo $v$.

Para cada $\eta>0$ podemos elegir las constantes del empalme de 100 de modo que, para cada $A$ fijo y algún $\kappa>0$,
$$
 \begin{aligned}
 \mathbb P\{\,\#\{j\in I:\ &\exists i,v\text{ con }
                |i-i_*|, |v-u|\le A\log n,\\
         & C_j(i,v)\text{ inadmisible}\}>\eta |I|\,\}\le C n^{-\kappa}.
 \end{aligned}
 \tag{736}
$$
La potencia se elige antes de $A$ y las cotas son locales uniformes en la pendiente interior para cada elección de grupos y premios. La frecuencia es sobre índices en la realización ordinaria. Se evalúan las pruebas de probabilidad condicional con los interiores ordinarios dados los exteriores. En §6 se precisa el orden de elección de las constantes, incluido $W$.

Por (705) con $b=1/2$, $b'=2/3$ y $K$ grande fijo, podemos exigir
$$
          n^{2/3}\le -u\le n^K,\qquad |i_*|\le n^{K+1}
 \tag{737}
$$
con error $O(n^{-2})$. Para cada centro entero candidato $(i_0,u_0)$ dentro de esos márgenes ampliados en dos unidades, a cada índice consideramos todas las celdas que intersecten $|i-i_0|,|v-u_0|\le A\log n+2$. Son a lo sumo cuatro por centro e índice para $n$ grande según $A$, porque las longitudes de las celdas crecen como mínimo como una potencia de $n$. Se ensayan todas antes de seleccionar el centro. Con $i_0=i_*$ y $u_0=\lfloor u\rfloor$ se cubren las de (736). En cada candidata el corte $t_l=t_C+lS$ de índice $l=-2,2,3$ está en $|t-u_0|\le4S$, con $t_2\ge u+5S/4$ y $t_3<0$ para el centro escogido.


## 2. Un control después de ocultar el recinto

Repartimos el presupuesto de excepciones entre un número fijo de aplicaciones de 095 y las otras pruebas siguientes. Para cada una se admite una fracción positiva arbitraria fijada de antemano. Usamos (688)–(689) y (691) de 095 en los centros enteros candidatos, con potencia de fallo tan alta como se quiera. También se tienen en las unidades de las celdas candidatas con ajuste de constantes. El desplazamiento de las anclas en el espacio transversal es $\le R/2+O_A(\log n)$ en unidades físicas. Sobre un tramo de duración $t'$ el cambio de diámetro normalizado por la pendiente del eje es $\le|\bar c-c|t'/R\le t'/S$. Su error en el descuento se absorbe por $\Delta^{1-\theta}\le C\Delta^{3\theta/4}$ para $\Delta=(1+t')/S\le9$.

Para el inciso 3 de 100 §2 demostramos por separado el control con probabilidad condicional $\ge1-p_0$ para todo $p_0>0$ fijo. En cada centro entero tomamos los intervalos del índice $k$ y las variables $V_k$ de 095 §3. Para cada $j$ con $0\le k\le j+1$, $g=j+2-k$, imponemos
$$
  \mathbb P\{V_k>L_0 2^{g\theta/16}\mid\mathcal O_C\}
                                            \le p_0\,2^{-g-1}
 \tag{738}
$$
en todas sus celdas candidatas $C$. El significado de esta condición es exterior. Para $C$ fija se puede usar una versión de la probabilidad que sólo necesita los relojes de los intervalos de $k$ fuera de $U_C$. En efecto se integran las restricciones de los relojes independientes a la intersección con $U_C$, y las demás marcas en el resto de $\mathcal O_C$ son irrelevantes, tomando la fecha inicial anterior a los intervalos de las pruebas. No se usa el valor de un perfil de salida del recinto.

Para un $k,j$ el coste ordinario de un fallo de (738) en alguna candidata es a lo sumo
$$
                  C_m p_0^{-1} L_0^{-m} 2^{-g(m\theta/16-1)}
$$
por Markov y la torre. Sea $Y_k$ el mayor $g+1$ de los ensayos fallidos de ese $k$ y cero en ausencia de fallos. En cada centro los $Y_k$ son independientes por la observación de medibilidad. Su suma domina el número de índices $j$ con fallo de al menos un $k$. Para cada parámetro exponencial fijo los momentos exponenciales de $Y_k$ se hacen uniformemente próximos a uno, tomando $m$ grande y luego $L_0$ grande, por la cota anterior y la suma en $g$. Por Markov exponencial como en 095 §3 se consigue la frecuencia requerida de éxitos de (738) en todos los centros con la potencia de fallo prefijada.

En un éxito, dado el exterior de cada candidata, salvo probabilidad $\le p_0$ pasan todas las pruebas ordinarias de 095 §3 para los intervalos en torno al centro entero, por suma en $k$. La deducción de (688) a partir de esas pruebas es determinista. Con el cambio de centro anterior da el inciso 3 de 100 §2 con $p_0=p_c/100$ y una constante $V_0$ elegida independientemente de $W$. Para esta conclusión basta haber probado el control condicional en las candidatas de un centro adecuado. La condición que se conserva es la del inciso 3, sin nombrar ese centro.


## 3. Las dos posiciones en la cara superior

Normalizamos en cada candidata con el ancla $b_*$ de (689) en el centro entero. Para las filas de cada corte, en las coordenadas de (723), escribimos
$$
       H_l(x)=(H(t_l,i)-b_*)/B,\qquad P_{e,l}^0(x)=P^e_{t_l}(i)/B,
                 \qquad F_e^0=(F_e-b_*)/B ,
$$
con las convenciones ya corregidas de 097 §1. Las listas exteriores son $f(x)=H_{-2}(x)-H_{-2}(0)$ y $P_e(x)=P_{e,2}^0(x)-P_{e,2}^0(0)$, usando la fila más próxima a cero como ancla en cada corte. El ancla de prueba $b_*$ se cancela.

A índice con éxito de (688)–(689), los dos ganadores en la separación parten de un radio acotado y hasta cada uno de los cortes $2,3$ tienen déficit cero. Quedan por (691) y su confinamiento en un compacto $[-D_2+3,D_2-3]$ en estos cortes. Por (657) podemos exigir para todas las filas del compacto ampliado a radio $D_2$, al pasar del corte 2 al 3, acceso y módulo del premio óptimo normalizado $\le C_2$. El fallo ordinario a centro, candidata e índice deterministas se hace arbitrariamente pequeño con $C_2$ grande y luego $n$ grande. Sólo se consulta esa losa de duración $S$ entre $u_0+S$ y $u_0+4S$. Es una prueba de 095 §5, sumando el coste sobre a lo sumo cuatro candidatas.

Desde cada fila $x$ del compacto en 2 se llega a la posición en 3 de la rama del grupo $e$ y se conserva su continuación. Por esta conexión y (689) se tiene simultáneamente
$$
             0\le F_e^0-H_2(x)-P_{e,2}^0(x)\le C_3
                          \qquad(|x|\le D_2,\ e=1,2).
 \tag{739}
$$
En particular las dos listas ancladas $P_e$ están acotadas en valor absoluto en ese compacto y $|F_e^0-P_{e,2}^0(0)|\le C_4$. En todo sitio, $P_e(x)\le C_4-H_2(x)$ por el máximo global. Se sigue por (689)
$$
                     |f(x)|,\ P_1(x),\ P_2(x)
                                   \le C_5(1+|x|)^{3/4},
$$
y todo camino ordinario entre las caras del recinto satisface
$$
            f(x)+U+P_e(y)\le F_e^0-H_{-2}(0)-P_{e,2}^0(0)\le C_6 .
 \tag{740}
$$


Toda continuación óptima desde $|x|\le D_2$ en 2 hacia el grupo $e$ tiene en el tramo hasta 3 déficit $\le C_3 B$ por (739) y $H_3(y)+P_{e,3}^0(y)\le F_e^0$. Luego su sitio $y$ en 3 está en un compacto fijo mayor de radio $D_3$ por el confinamiento de 095 §6. Así
$$
           P^0_{e,2}(x)=\max_{|y|\le D_3}
                    \{K_{2,3}(x,y)+P^0_{e,3}(y)\}
                             \qquad (|x|\le D_2),
$$
donde $K_{2,3}$ es el máximo de $U$ entre las filas dadas sin restricción espacial. Para cada $\lambda_0>0$ se puede exigir que ambas listas tengan oscilación $\le\lambda_0$ entre cualesquiera dos filas del compacto inicial a distancia normalizada $\le\rho(\lambda_0)$, para un radio fijo suficientemente pequeño. Basta el acceso y el módulo correspondiente del núcleo en el compacto de las dos puntas por (657), otra prueba del lado posterior. La lista de continuación en 3 es la misma para cada consulta en el primer argumento y existe al menos una oferta finita.

Sean $\alpha_*,\beta_*$ las posiciones respectivas de $X,Y$ en 2. Por (711) con tolerancia suficientemente pequeña, por ejemplo $\eta/100$ al reservar un cuarto de las excepciones para esa prueba, salvo probabilidad $O(n^{-\kappa})$ todos los índices del rango menos la cantidad presupuestada cumplen $D(u+S)\ge\delta B$. Para ellos se tiene por (703), monotonía y $t_2\ge u+5S/4$,
$$
 \begin{aligned}
   (P_1-P_2)(\alpha_*)-(P_1-P_2)(\beta_*)
        &=\big[D(t_2)+F_2-H(t_2,X_{t_2})-P_{t_2}^2(X_{t_2})\big]/B\\
        &\ge\delta .
 \end{aligned}
 \tag{741}
$$
Se restaron las ofertas cruzadas de las propias en un **mismo corte**. Basta el control de una dirección del cambio de grupo.


Primero pedimos el módulo con $\lambda_0=\delta/8$. Por (741) se tiene $\beta_*-\alpha_*>\rho(\delta/8)$, pues a menor distancia la diferencia sería a lo sumo $\delta/4$. Fijamos $d$ menor que $\delta/2$ y que $\rho(\delta/8)/2$, y $D_0$ grande con margen de dos unidades sobre las constantes de (739)–(740), los módulos absolutos de las listas y $D_2$. Para $0<100\lambda<\min(1,d)$ pedimos además el módulo con $\lambda_1=\min(\lambda,\delta/8)$ y radio $\rho_1\le\min(1,\rho(\delta/8))$. En $[-D_2+1,D_2-1]$ tomamos una malla de paso menor que $\rho_1/10$ y $\zeta=\rho_1/10$. Elegimos en ella $T^-,T^+$ próximos a las respectivas posiciones, incluyendo un error de redondeo adicional de fila $\le1/(2R)$. Para $n$ grande la separación es al menos $d$, las ventanas de radio $\zeta$ tienen los módulos pedidos y los cuatro errores en (741) cuestan juntos $\le\delta/2$. Esto da (725). Sólo se retiene la existencia de esa pareja de puntos en la malla, conocida por las listas del exterior.

## 4. Evitación y salto artificial

En la muestra ordinaria consideremos un camino con oferta final finita entre las caras de la losa de la candidata. Admitamos un salto artificial en el centro temporal $|s|\le1/2$ de hasta cuatro filas, incluso si la fila es muy alejada. Adjuntamos una continuación que realice la oferta superior. El valor físico hasta la cara anterior al salto artificial no supera la altura verdadera en esa fila. Se la puede sustituir por el valor verdadero en la fila posterior en el mismo instante, perdiendo a lo sumo cuatro veces el máximo de gradientes físicos unitarios de ese segmento de filas. La continuación es entonces realizable. Se cancelan todas las correcciones afines, pues se incluyó la del salto en $U$. Ante una marca en la fecha del salto se usa la cara correspondiente a la consulta, antes o después de la operación física.

Estos gradientes son simultáneamente $\le(\log n)^2$ salvo fallo menor que cualquier potencia inversa de $n$. En efecto para todo el horizonte de (737) ampliado por un factor fijo, basta una caja espacial de tamaño polinómico que contenga los conos hacia todos los terminales. Por 001 la esperanza del número de listas inversas de largo $m$ hacia un terminal a horizonte $T$ cuesta $\le(C T)^m/m!$. Se permite un salto artificial pagando a lo sumo $9(m+1)$ por sus posiciones entre las marcas y sus desplazamientos. No hay que integrar su fecha porque sólo se retienen el orden de las marcas físicas y el desplazamiento. Se usa $m$ mayor que una constante grande por $T+n^2$, se une sobre los terminales y se agrega margen de seis filas.


En cada arista el gradiente sólo varía al sonar uno de sus dos relojes. Se usa la cola exponencial de (559) en longitud uno al inicio y, mediante Mecke, antes de cada marca, integrando en sitio y tiempo sobre la caja determinista. Tras actualizar basta una unidad más una suma de módulos de gradientes vecinos previos. Así quedan cubiertas las dos caras y todas las épocas intermedias. Esto justifica el coste uniforme sin tratar una fila aleatoria elegida por los relojes como si fuera independiente. Por (654) el coste dividido por $B$ es $o(1)$, absorbido en el margen de (740).

Para el exterior sólo conservamos la conclusión de (740) con $D_0$ para quienes evitan $U_C$ incluso en las dos caras del salto artificial. Es un dato exterior porque los perfiles anclados lo son y sólo se usan marcas exteriores. La medibilidad se comprueba por agotamiento en cajas finitas y listas de marcas. Las posibles épocas del salto en una espera satisfacen las desigualdades afines de evitación en ambas filas y se admiten también las consultas de las dos caras de marcas. La convención del borde de (723) es necesaria si $\bar c=0$.

## 5. Probabilidades exteriores para las puertas

Tomamos las tres opciones de 100 §§6–8, con las listas finitas comunes de ensayos de (719) y distancias entre losas de opciones distintas al menos $\sigma_0>0$ en unidades de la madre. Su tamaño máximo y la separación se fijan antes de reducir $\pi$ y la duración $\sigma$. Para cada candidata determinista y cada prueba,
$$
 \begin{aligned}
      \mathbb E\left[\mathbb P(G_0^c\mid E,\mathcal O_C)\right]&\le\pi,\\
      \mathbb P\{\mathbb P(G_0^c\mid E,\mathcal O_C)>\sqrt\pi\}
                                    &\le\sqrt\pi .
 \end{aligned}
 \tag{742}
$$
En efecto la probabilidad condicional es la esperanza de $\mathbf1_{G_0^c\cap E}$ dado el exterior, dividida por la probabilidad ordinaria determinista de $E$, porque $E$ sólo usa relojes locales del recinto. La primera cota es entonces (719), y la segunda Markov. La prueba lee sólo las partes de esa losa temporal exteriores a $U_C$. No se paga un factor adicional por la inversa de $p_\sigma$.

Para cada candidata, a lo sumo una de las tres opciones puede tener una puerta a distancia menor que $\sigma_0 S/3$ de $u_0$. Para las demás se unen los ensayos separando las losas anteriores y posteriores a $u_0$. Cada grupo de pruebas sólo usa relojes de un lado a distancias entre $\sigma_0 S/3$ y $4S$, y tiene coste de fallo $\le C_{\rm lista}\sqrt\pi$ por centro e índice, incluyendo las cuatro candidatas. Se elige $\pi$ suficientemente pequeño para (690), manteniendo $\sigma_0$ y la cota del número de pruebas fijos. Por tanto salvo la fracción presupuestada de índices, para cada candidata de cada centro pasan todas las pruebas de (726) en al menos dos opciones. Se exige en la información exterior la existencia de esas opciones, sin conocer el centro entero o la opción descartada.


## 6. Orden de las elecciones

Se distribuye $\eta |I|$ entre (711), las pruebas de (688)–(689), los accesos y módulos de §3, el control condicional de §2 y los ensayos de §5. En los grupos de ensayos ordinarios puede usarse una potencia de fallo tan alta como se quiera después de la unión sobre los centros enteros. El margen $A$ de (736) sólo afecta el umbral de $n$ para los cuatro candidatos y los desplazamientos de sus cortes.

Se toma $\delta$ de (711) y se fijan $D_2,D_3,D_0,d$ a partir de la caja en la muestra ordinaria. Para $\lambda$ pequeño se eligen la malla y $\zeta$. Se fija $p_0=p_c/100$ con 099 §6 y se usa (738) para tener $V_0$ independiente de $W$, sin volver a elegir los parámetros de las listas. Se siguen después las elecciones de 100 §§4–6 y se toma $W$ fijo suficientemente grande, incluyendo si se quiere otras cotas inferiores predeterminadas para $W$ que dependan de $D_0$ y del presupuesto de fallos. **Después de fijar $W$** se elige $H$ según (733), se cierra la lista de pedidos de (731) y se fija $\pi$ suficientemente pequeño para §5 y (735). Se toma $\sigma$ pequeño y finalmente el umbral de $n$ grande. El control es para cada $W$ así elegido.

La unión de las excepciones da (736). En particular, las pequeñas probabilidades de la selección de $u$ y de las listas de franjas se pagaron en (705) y (711). Las pruebas sobre losas ordinarias se hicieron sin condicionar en esa selección. El cambio de ley al ponderar una marca por su contribución a una diferencia de varianza requiere una transferencia adicional.
