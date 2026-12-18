# Posiciones y premios en escalas alrededor de un punto

## 1. Régimen de tamaños y un módulo preliminar

Mantenemos las convenciones de [anillo](anillo.md). Tomemos
$$
   \lambda=2^{-J},\quad r=\lambda^m,\quad T\ge r^{-100},\quad
           0<a<1/10,\qquad R=\tau T^{2/3},\quad B=\sigma T^{1/3},
$$
con $J,m$ enteros positivos, $J$ fijo y $m$ grande. Aquí $a$ es un exponente de margen. Las trayectorias de interés son **todos** los óptimos entre sus propias puntas en $[0,T]$, con $|i(0)|,|i(T)-cT|\le r^{-a}R$. Usamos $X(t)=i(t)-ct$ y ambas posiciones laterales. Salvo probabilidad $\le C_p r^p$ para cada $p$ fijo,
$$
     \sup |X|\le C r^{-a}R,\qquad
     |X(t)-X(t')|\le C r^{-a}R
                    (|t-t'|/T+r^3)^{2/3} .
 \tag{ModuloPreliminar}
$$
Las constantes de probabilidad pueden depender de $a,p$.

Para la primera cota usamos (Tubo) de [anticoncentración §1](../anticoncentracion.md) a dirección corregida entre parejas de celdas de longitud $R$ en los extremos. Para cada pareja se aplican el acceso y el tubo de radio $C r^{-a}R$ al par de puntas mínimas y al de máximas. Los óptimos extremos inferior y superior encierran **todo** óptimo de cualquier pareja entre ellos por mínimo y máximo. En efecto el mínimo con el inferior es todavía óptimo entre las puntas mínimas y por ello no puede quedar debajo del inferior. El argumento con el superior es igual. La cantidad de parejas es polinómica en $1/r$. Los cambios de dirección son $O(r^{-a}T^{-1/3})$ y las pendientes requeridas quedan en una ampliación interior fija.

En todos los intervalos diádicos de $[0,T]$ hasta duración $r^3 T$ inclusive, repetimos el argumento en el radio de la primera cota, con celdas de longitud $\tau w^{2/3}$ a duración $w$. Los cambios de dirección son ahora $O(r^{-3-a}T^{-1/3})$ y $r^{-a}=o(w^{1/3})$. El costo de la unión sigue siendo rápido en $r$ al usar órdenes suficientes en (Tubo). Resulta que cada trozo de óptimo difiere de su cuerda en a lo sumo $C r^{-a} w^{2/3}$ en filas. En los puntos diádicos se concluye como al final de [cuatro consultas §3](cortes.md), por la contracción $2^{-1/3}$. En cada último intervalo se usa además la cota de distancia a su cuerda en todos los tiempos. Esto da (ModuloPreliminar).

## 2. Precios alrededor de un centro fijo

Sea $(x_*,s_*)$ un centro determinista con
$$
     |x_*-cs_*|\le C_0 r^{-a}R,\quad
          [s_*-S_{l_0},s_*+S_{l_0}]\subset[0,T],
$$
donde
$$
    N=3Jm,\quad l_0=\lceil 2a Jm\rceil,\quad
       S_l=2^{-l}T,\quad W_l=\tau S_l^{2/3},\quad B_l=\sigma S_l^{1/3}
                    \qquad(l_0\le l\le N).
$$
Escribimos $Y=i-x_*-c(t-s_*)$, en filas. Para $l<N$ usamos los dos tramos de distancias a $s_*$ entre $S_{l+1}$ y $S_l$, uno a cada lado. Para $l=N$ usamos el tramo central $[s_*-S_N,s_*+S_N]$. Separamos el término de forma de cada precio con la función
$$
       \Psi_w(h)=w\left[g(c+h/w)+\rho(c+h/w)-v(\rho)\right]
$$
para duración $w$ y desplazamiento transversal $h$ en filas en sentido físico. Por (CU) la función de la dirección dentro de los corchetes tiene máximo cero en $c$, es uniformemente cóncava en la ampliación interior y su derivada es Lipschitz allí. En particular $\Psi_w(h)\le0$ y $|\Psi_w(h)|\le C h^2/w$.

Fijemos $0<\xi<1/10$. Hay variables $U_l\ge1$ independientes en $l$, con todos los momentos uniformemente acotados, tales que fuera de un suceso de probabilidad $\le C_p r^p$ para todo $p$ fijo, en cada tramo de índice $l$ y para todos los pares con $|Y|,|Y'|\le r^{-4} W_l$ hay acceso y
$$
       |\mathcal H-\Psi_w(Y'-Y)|
          \le B_l U_l\big(1+|Y|/W_l+|Y'|/W_l\big)^\xi .
 \tag{SustraerForma}
$$
Se escribe $\mathcal H$ para el precio óptimo centrado sin normalizar. La constante de cada momento puede depender de $\xi$.

En efecto dividimos ambas fronteras en celdas de ancho $W_l$. Para cada pareja la dirección entre centros difiere de $c$ en a lo sumo $C r^{-4} S_l^{-1/3}=o(1)$. A la pendiente de esa nueva dirección, en la caja de ambas celdas en las unidades de $w$ la norma uniforme del premio centrado dividido por $B_l$ sobre los pares con acceso tiene momentos acotados de todo orden. Esto sigue de (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md). Por encima del último nivel de esas colas se usa para el déficit la cota determinista $C w^{2/3}$ en acceso, y para el exceso (CeldaUna) de [anticoncentración §2](../anticoncentracion.md) en un número acotado de subceldas. El fallo de acceso en la caja cuesta $C e^{-d w}$ por (PisoCaja), tomando un múltiplo pequeño de $w^{1/3}$ para su parámetro. Al volver al centrado original la corrección respecto de $\Psi_w$ es $\le C B_l$ por el error cuadrático de la tangente en los desplazamientos interiores de las celdas. Se toma el máximo de los errores normalizados en acceso dividido por la potencia del enunciado, y al menos uno, sólo dentro de los tramos de ese índice. La suma de momentos de orden $q>2/\xi$ de los términos ponderados sobre las parejas de celdas es finita uniformemente. Así se obtienen las variables requeridas, usando órdenes mayores si hace falta. La unión de fallos de acceso es rápida porque $S_N=r^3 T\ge r^{-97}$.


## 3. Una contracción entre los dos vecinos

Tomemos un óptimo que satisface (ModuloPreliminar) y $|Y(s_*)|\le C_0 r^{-a}W_N$. A cada lado del centro escribimos $Y_l=Y(s_*\pm S_l)$ y $q_l=|Y_l|/W_l$. Entonces $q_l\le C' r^{-a}$ por el módulo. Afirmamos que en el éxito de (SustraerForma), para cierta constante $0<\nu<1$,
$$
      1+q_l\le C\left(
       r^{-a}(\nu^{l-l_0}+\nu^{N-l})+
                         \sum_{i=l_0}^N \nu^{|i-l|} U_i\right)
                      \qquad(l_0\le l\le N) .
 \tag{ContraccionRadios}
$$
Podemos tomar una misma $\nu$ para todo $0<\xi<1/10$.

Para $l_0<l<N$ comparamos el paso por $Y_l$ con el paso por la fila más próxima a la cuerda entre $Y_{l-1}$ y $Y_{l+1}$. La coordenada de la cuerda en ese corte es
$$
                          Z_l=(Y_{l-1}+2Y_{l+1})/3 .
$$
Todos los argumentos caben en el radio de (SustraerForma) por la cota preliminar y la comparabilidad de tres anchos seguidos. En el cálculo de la forma la suma de los dos precios es máxima en la cuerda. La diferencia entre ese máximo y el valor al pasar por $Y_l$ es al menos $d(Y_l-Z_l)^2/S_l$, por concavidad uniforme y porque las duraciones son $S_l,S_l/2$ en algún orden. Al redondear la cuerda se pierden a lo sumo $C/S_l$ por la cota cuadrática superior del error tangencial. La optimalidad, (SustraerForma) y $B_l S_l\asymp W_l^2$ dan
$$
       \frac{|Y_l-Z_l|}{W_l}
          \le C (U_{l-1}+U_l)^{1/2}
                    (1+q_{l-1}+q_l+q_{l+1})^{\xi/2}.
$$
Para cada $\eta>0$ fijo esto es $\le \eta(q_{l-1}+q_l+q_{l+1})+C_\eta(U_{l-1}+U_l)$ por Young, usando $\xi<1/10$ y $U_i\ge1$. En $|Z_l|/W_l$ los coeficientes de $q_{l-1},q_{l+1}$ suman
$$
               2^{2/3}/3+2\cdot 2^{-2/3}/3<1 .
$$
Se elige $\eta$ pequeño fijo. Al llevar el término propio a la izquierda la relación queda $q\le M q+b$ con $M$ no negativa de saltos a vecinos, suma por fila $\le\nu<1$ y filas de borde nulas. En el interior $b_l=C(U_{l-1}+U_l)$, en los bordes basta $C r^{-a}$. En la suma de potencias de $M$ el coeficiente de $(l,i)$ se acota por $\nu^{|l-i|}/(1-\nu)$. Esto prueba (ContraccionRadios).

