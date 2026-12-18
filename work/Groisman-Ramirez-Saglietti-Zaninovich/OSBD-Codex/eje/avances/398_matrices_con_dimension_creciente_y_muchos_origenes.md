# Matrices con dimensión creciente y muchos orígenes

**15 de diciembre de 2026. Objetivo B.** Usamos los relojes ordinarios de OSBD, con $0<c\le c_0<1$, horizonte reducido $K=cT$ y fase determinista $\theta\in[0,1)$ en las coordenadas de [381, (1)–(2)]. Hay constantes $a_2,C,u_0$ tales que, para $u\ge u_0$, $K\ge u^{a_2}$ y cada lista determinista con $k\le u$ y $|x_i|,|y_i|\le u$,
$$
   \boxed{\displaystyle
     d_{\rm BL}\left((A^+_{0,1}(x_i;y_i))_{i=1}^k,
                                (R_{0,1}(x_i;y_i))_{i=1}^k\right)
                                               \le C/u .}           \tag{1}
$$
Se mantiene la convención de [396] para la distancia entre las leyes. Se permiten orígenes y destinos repetidos. Se admite también el vector crudo condicionado al acceso de la lista. En particular se pueden comparar todas las parejas de una matriz si se cuenta cada casilla como una consulta.

## 1. Información exterior y actualizaciones

Seguimos la omisión de actualizaciones de N348 §§5–8, con N350 §§5–8 y N357 §§4–8, versiones y auditorías LW5–7 en [393, §1]. El control uniforme en $c$ se deduce aquí con [393]–[397]. Partimos de los términos (3) de [396], de la exploración de su §3 y de su notación, con los índices reordenados para que $x_1\le\cdots\le x_k$. En un término de grado $p$ el conjunto $S$ no vacío tiene a lo sumo tres índices. Escogemos uno de ellos, $i_*$, determinísticamente, y escribimos
$$
              H=H_{i_*},\qquad M_i=H_i-H .
$$
Para ese término se usa una realización del pasado con el ensamble de [394] de curva superior $H$, independiente del paso y del futuro. Se puede usar la misma para todas las listas de marcas de ese término porque los emplazamientos posibles están en conjuntos deterministas finitos.

Fijemos una de las listas de una a $M$ marcas de [396]. Se toma el exterior de [395] para sus $J_j$, con el futuro $G_i$ incluido. En el sentido de lectura de cada $M_i$ que no sea idénticamente cero, para puntos exteriores $r,t'$ sucesivos en ese sentido cuyo intervalo es exterior, [394, (2)] da
$$
                M_i(t')=\max\{M_i(r),D_i(r,t')\} .                  \tag{2}
$$
El segundo argumento es exterior y se permite $-\infty$. Un punto $t_0$ anterior a todas las lecturas en ese sentido tiene $M_i(t_0)$ exterior. Usamos estas fórmulas en los nodos visitados, en $\mathcal N$ y en las puntas $l_j,r_j$ de los $J_j$.

Definimos $\bar M_i$ desde $t_0$ propagando en los tramos exteriores por (2) y copiando el valor de entrada en cada $J_j$ en todo ese intervalo, hasta la punta de salida incluida. Se usa cero si $x_i=x_{i_*}$. En particular, sobre $J_j$ se obtiene una constante exterior $\bar M_{ij}$. El mapa $u\mapsto\max\{u,D\}$ es creciente y 1-Lipschitz. Por cruce, la variación de $M_i$ en cada intervalo, sea cual sea la dirección de lectura, no excede el incremento de $H_k-H_1$ allí. Por inducción se cumple en cada nodo exterior y en todos los puntos de los $J_j$
$$
             0\le M_i(z)-\bar M_i(z)\le
                W_J:=\sum_j\Delta_{J_j}(H_k-H_1).                  \tag{3}
$$
Sea $\bar B$ el vector de anclas de [396, §1] usando $H+\bar M_i$ en lugar de $H_i$ en la malla $\mathcal N$. Se tiene $\|B-\bar B\|_\infty\le W_J$ por (3). Por [393, (3)–(4)], salvo $\mathcal E_*$ se cumple $W_J\le C_M\beta$ para todas las listas cortas a la vez.

## 2. Costo con la lista verdadera

En la contribución de (3) de [396] con lista verdadera no vacía y corta, conservamos la decisión de lista y el peso $W_0(B_S,a)$ con las anclas originales. Cambiamos $\psi(B)$ por $\psi(\bar B)$ y reemplazamos (4) de esa nota por
$$
          (P H)(z)+\bar M_{ij}+G_i(z)\le a_i,
                          \qquad i\in S,\quad z\in C\cap J_j .        \tag{4}
$$
Aquí $C$ es el conjunto numerable determinista de [396, §3] para la lista considerada. Para cada ley del paso, el error integrado en esperanza de todo este cambio es a lo sumo
$$
                      C v^C b^{1.5057}+\mathcal E_* .               \tag{5}
$$

En efecto en los controles de [393], si $W_J=0$ no hay diferencia. Las consultas en $z$ de (4) se calculan con posiciones a distancia $<q$, dentro de $J_j$. Allí $H_i=H+\bar M_{ij}$ por (3), y tampoco cambia $\psi$. Supongamos $W_J>0$ y $W_0(B_S,a)\ne0$. En cada marca $z'$ hay algún $i\in S$ tal que
$$
      H_i(z')+G_i(z')\ge a_i-\eta\ge B_i-\lambda-\eta
                                \ge m_i-\beta-\lambda-\eta\ge m_i-4\beta .
$$
Alguna componente tiene variación positiva y, como todas, contiene una marca. Por tanto ocurre el mayorante de [397, (1)] para la longitud $C_M r_0$. Ese mayorante es independiente de la elección de los niveles en el sentido de que sirve el mismo para todos los $a$.

Para $p\ge2$ basta el costo completo de los dos términos integrados en $a$, que por [396, (3)] es a lo sumo $C v^C\lambda^p$ por el indicador de ese mayorante. Para $p=1$ el índice de la prueba es necesariamente el origen base y (4) coincide con la prueba original. Sólo cambia la derivada, en $\le C v^C\beta$ por (3) y [396, §2]. Al integrar se obtiene $\le C v^C\beta\lambda$ por el mismo indicador. Se usó una única lista por muestra y niveles, de modo que el cálculo con $\int |W_0(B_S,a)|\,da$ vale antes de enumerar. Los fallos de [393] se pagan con la cota uniforme de la derivada y la misma integral. Al tomar esperanzas y aplicar [397, (1)] se obtiene (5) por
$$
               \beta^2 r_0^{0.55}
                      =b^{2\cdot0.485+0.974\cdot0.55}=b^{1.5057}.
$$
No se inserta como condición nueva el valor de $W_J$.

## 3. Aplicar la comparación con pesos

Fijemos ahora una lista no vacía y corta, manteniendo el indicador de haberla producido. En el exterior se leen todas las $\bar M_{ij}$ y las $\bar M_i$ necesarias para $\bar B$. Por tanto la prueba (4) tiene nivel exterior
$$
                  g_a(z)=\min_{i\in S}(a_i-G_i(z)-\bar M_{ij})
                       \qquad(z\in C\cap J_j).
$$
Restringimos el módulo de las $G_i$ en la ventana y de las constantes $\bar M_{ij}$ a $C v^C$ con las potencias de [393, (3)] y (3). Se puede hacer con error $\mathcal E_*$ simultáneamente en las listas, ya que esas cotas están implicadas por los controles originales para todos los orígenes. La restricción en una lista es exterior, y en su fallo fijamos nivel y peso nulos.

En la lista usamos el vector $U$ formado por las cantidades siguientes.

* Las alturas de $H$ en los nodos interiores de $\mathcal N$ y en los visitados dentro de los $J_j$.
* Para $i\in S$, las lecturas de $M_i$ en esos nodos y en los dos extremos de cada $J_j$.

Son $O_M(1)$ cantidades para [395]. Se necesitan las verdaderas lecturas con $i\in S$ también fuera de las ventanas. Se recuperan exactamente con (2) desde $t_0$ o desde la punta de salida de la ventana precedente, con el valor **verdadero** de esa punta incluido en $U$. Con esto se reconstruyen las decisiones de la lista y los $B_i$ de $i\in S$. Para $\bar B$ en todos los índices bastan las alturas de $H$ y el exterior.

En consecuencia el peso de la lista es la función de $a,U$ y del exterior
$$
                 \psi(\bar B) W_0(B_S,a)
                        \mathbf1_{\{\text{decisiones de la lista}\}},
$$
con el recorte exterior indicado. La fórmula define también el peso para valores arbitrarios de $U$, usando en cada tramo (2) desde la última punta indicada aunque los nuevos valores suministrados no procedan de una hoja. El cambio de cada lectura de $H_i$ usada en las decisiones y las anclas verdaderas es a lo sumo $2\|U-U'\|_\infty$, y para las anclas modificadas basta $\|U-U'\|_\infty$. Por el argumento de franjas de [396, §4] vale [395, (1)] con $D$ fijo. La dependencia de $\psi$ en $k\le v$ introduce sólo una potencia fija por [396, §2]. Por [395, (2)] cada diferencia de integrales modificadas con indicador de lista cuesta $\le C b^N$ para $N>D_0+10$ fijado antes de $A_*$.

## 4. Cierre de la potencia

Por [396, §§1–3] y (5), al sumar sobre las listas y los términos, el costo por paso interior es a lo sumo
$$
           C v^C(\beta^4+b^2+b^{1.5057}+b^{N-D_0})+\mathcal E_* .
$$
Las potencias de $v$ de los primeros tres términos son fijas independientemente de $\epsilon$ y el último se puede cargar directamente con el número de términos $\le C v^3$. Primero se fija la comparación con un origen de [396]. Luego se elige de nuevo $\epsilon$ en las escalas del intercambio actual, de manera que, con $0<\epsilon<0.003$, el costo anterior sea $\le C b^{1.503}$ y se cumplan los márgenes de [393]–[397]. Finalmente se aumenta $A_*$ para las precisiones exigidas. Se suman a lo sumo $b^{-3/2}$ pasos, se agregan los dos extremos y se retira el suavizado como en [396, §5]. Tomando $a_2>A_*/\epsilon$ resulta (1). El paso de $A^+$ al vector crudo condicionado al acceso sólo afecta una probabilidad exponencial en $K$ por [383]. $\square$
