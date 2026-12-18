# Aproximar todas las trayectorias hacia un destino común

**14 de diciembre de 2026.** Dos controles locales dan una comparación del grafo completo, conservando los dos valores en los empates. Las cadenas que se usan para aproximar las geodésicas pueden ser óptimas aun si se prescribe cómo desempatar.

## 1. Un intervalo de orígenes

Sean $s<t$, $y$ e $I=[u_0,u_1]$ deterministas, $u_0<u_1$, con $z_x=(x,s;y,t)\in\mathcal D_B$ para todo $x\in I$. Trabajamos con las curvas de [183, §1] y las geodésicas de [205, (1)], en norma uniforme sobre $[s,t]$. En cada punto de una malla determinista finita de $I$ que incluye ambos extremos, $\Gamma_x=\Gamma_x^-=\Gamma_x^+$ casi seguramente. Tomemos $0<d\le1/2$ y una malla con paso a lo sumo $d$ y a lo sumo $C_B/d$ puntos, por ejemplo en $\lceil |I|/d\rceil$ partes iguales. Para $0\le a\le\sqrt d$, $0<r\le1$, salvo probabilidad
$$
        C_B\log^{C_B}(2/d)\left(
              \frac{\sqrt d}{r^{3/2}}+\frac{a}{d r^2}\right),       \tag{1}
$$
se cumplen simultáneamente las dos propiedades siguientes.

* En los nodos $x_i$ toda curva de $\mathcal C_{z_{x_i}}(a)$ dista a lo sumo $r$ de $\Gamma_{x_i}$.
* Para cada celda $[x_i,x_{i+1}]$, todo $x$ de la celda y toda $\gamma\in\mathcal C_{z_x}(a)$,
$$
         \min\big(\|\gamma-\Gamma_{x_i}\|,
                      \|\gamma-\Gamma_{x_{i+1}}\|\big)\le r.       \tag{2}
$$

La selección de celda, origen y curva puede usar todo el paisaje. En (2) la alternativa se elige una sola vez para la trayectoria entera.

## 2. Encuentro o tres trayectorias

Podemos suponer $d\le r^3$ y $d$ suficientemente pequeño, pues en los otros casos (1) basta con una constante mayor. Sea $L=\log(2/d)$. Imponemos $M\le C_B L^{2/3}$ en [183, (2)], con fallo a lo sumo $C_B d^2$. Por [186, (5)], salvo la segunda parte de (1), vale el control de los nodos aun con radio $r/2$. Para $a=0$ usamos la unicidad en la lista.

Fijemos $h=c_B r^{3/2}/L$ con $c_B>0$ suficientemente pequeño para que $h<(t-s)/2$. Por [183, (6)] toda curva en prueba, incluidas las geodésicas de los nodos, se aleja a lo sumo $r/4$ de su posición inicial hasta el tiempo $s+h$. En detalle, las dos contribuciones se acotan, salvo constantes de $B$, por
$$
       d^{1/4} h^{1/2}\quad\text{y}\quad
       L^{1/3}h^{2/3}\big(L+|\log c_B|\big)^{1/3}.
$$
El cociente por $r$ se hace pequeño con $c_B$ uniformemente porque $d\le r^3$, $L\ge1$.

Si una curva de la celda toca una de las dos geodésicas de borde en ese tramo, le anteponemos al sufijo de la curva el prefijo de esa geodésica hasta el contacto. El resultado es de déficit a lo sumo $a$ para el nodo. El sufijo reemplazado era óptimo y el entrante tiene pérdida a lo sumo $a$ entre las mismas puntas por [188, §2]. En ese sufijo se aplica el control del nodo. Antes del contacto la distancia es a lo sumo $d+r/2\le r$, reduciendo si hace falta la cota superior para $d$ pues $d/r\le d^{2/3}$. Esto incluye el contacto en el inicio.

Si no hay contacto, las tres curvas quedan estrictamente ordenadas por continuidad, incluida la posición en $s+h$. En $[s,s+h]$ sus déficits suman a lo sumo $a$. Los orígenes están en un intervalo determinista de longitud $d$ y las salidas a distancia $\le d+r/4$ de $x_i$. Con
$$
                  \alpha=\sqrt{d}/h^{1/3}
$$
en las unidades de duración uno, los radios están acotados por $\alpha^2$ y $C_B L^{2/3}$ y el déficit por $\alpha$. Aquí $\alpha\le C_B d^{1/3} L^{1/3}$, de modo que $\alpha<1/2$ y $\log(2/\alpha)$ es comparable con $L$. Usamos [204, §§2–3] con $k=3$. Al igual que en el último párrafo de su §3, la segunda ventana puede tener ese radio logarítmico. Para cada $d,r$ fijos se toma el límite de las palabras usando el compacto que contiene ambas ventanas reescaladas por $h$ y trasladadas, y en [203] se toma $f=1$ y una potencia fija de $\log(2/\alpha)$ que cubre la ampliación. Así la constante es uniforme. La probabilidad por celda es a lo sumo
$$
                C_B L^{C_B}\alpha^3
                  \le C_B L^{C_B} d^{3/2}r^{-3/2}.
$$
La unión sobre las celdas da (1). Los controles se pueden imponer mediante los eventos de [183, 186, 204] para una lista fija. También son universalmente medibles los sucesos de existencia de una curva infractora, por proyección, usando particiones relativas racionales.

## 3. Aproximación del grafo en OSBD

Sea
$$
          \mathcal G=\{(x,\Gamma_x^\pm):x\in I\}
                    \subset I\times C([s,t]).
$$
Este compacto se toma con la distancia máxima de las coordenadas. Usamos el régimen de [184, §1] y el acoplamiento de [185], con $K,\ell\to\infty$, $K\le\ell^\nu$, $R=K^\epsilon$, $w=2\ell K^{2/3}$, $s_K=\sqrt\ell K^{1/3}$. Se incluyen los dos formatos de caja de esa nota, en los relojes ordinarios. En OSBD se admiten todos los perfiles entre semilla y plano, ambas inclusiones en cada punta y todos los errores físicos permitidos allí. Tomamos $g,\partial^+g$, centrado y normalizaciones de [184]. En particular se usa el déficit **respecto de la altura del propio perfil** dividido por $s_K$. Sea $\mathcal G_K$ una familia de pares $(x,f)$, $x\in I$, con $f$ la interpolación corregida de [185, §1] de cualquier cadena de déficit a lo sumo $q$, $0\le q\le 1/2$. Se exige que haya alguna en cada nodo de la malla para el $d$ siguiente. Se puede tomar cualquier selección en cada $x$ de $I$, incluso si se cambia de perfil según $x$.

Pongamos $a=q+C R^{-3}$ con $C$ de [185], $a^2\le d\le1/2$, $0<r\le1$. Con error de probabilidad a lo sumo (1) más $C R^{-100}$,
$$
     d_{\rm H}(\overline{\mathcal G_K},\mathcal G)
           \le d+2r+C E_R(q),\qquad
         E_R(q)=R^{-1/2}\sqrt q+ R^{-2/3}\log^{2/3}(2+R).          \tag{3}
$$
Todas las familias admisibles verifican (3) sobre un mismo acierto para esos parámetros. Para una selección sin hipótesis de medibilidad se entiende que el acierto medible está contenido en el conjunto donde (3) vale para toda familia admisible. Los cierres son compactos pues en cada escala sólo se interpola en un número finito de nodos y las coordenadas de los cortes están acotadas.

En efecto por [185, (1)] cada $f$ dista a lo sumo $C E_R(q)$ de una curva del paisaje de déficit $\le a$. Por (2) sirve una de las geodésicas de borde, con costo adicional $r$ en curva y $\le d$ en posición. Recíprocamente a cada geodésica del grafo se le aplica (2) y se escoge una cadena del nodo correspondiente, a distancia $\le r+C E_R(q)$ de la geodésica del nodo. Esto prueba (3). En la segunda inclusión sólo se han necesitado las cadenas de la malla. En particular no se ha deducido optimalidad exacta de una comparación de valores con tolerancia.

Para $q\to0$ se puede tomar $a^{1/5}\le r\le1$ y $d=a^{2/3}r^{-1/3}$ para $a$ pequeño. El costo en (1) se acota por $C_B \log^{C_B}(2/a)a^{1/3}r^{-5/3}$. Para $q=O(R^{-3})$, $r=R^{-1/2}$, $d=R^{-11/6}$, la distancia es a lo sumo $C R^{-1/2}$ con probabilidad de fallo $\le C R^{-1/6}\log^C(2+R)$. Tomando en cambio $r=R^{-3/8}$, $d=R^{-15/8}$, se obtiene el exponente $3/8$ tanto para la distancia como para la probabilidad salvo logaritmos. El acoplamiento conserva simultáneamente la aproximación de alturas de [87, (1)].

## 4. Comparación con la línea a densidad fija

Consulté el tomo II, archivo `../avances/objetivo_2/manuscrito_paisaje.md`, versión del 14 de diciembre consultada con prefijo SHA-256 `08402d919997f285`, caps. 32 §4 y 45 §1, y `../avances/objetivo_2/paisaje/revision.md`, `fd6cfdfdbc8191df`, §§4, 9, 14. Las revisiones son favorables a esos pasos bajo los supuestos de los capítulos. Allí se usa (CU) en compactos interiores. En el cap. 32 se consideran listas finitas de puntas fijas, y en el cap. 45 hay una cota cualitativa sobre tres caminos, con calibración de los exteriores, para excluir estrellas al pasar al límite. Este último paso y la distinción entre órdenes estricto y amplio sugieren el test de §2. En nuestra prueba las tres curvas ya están en el paisaje. Las dos exteriores tienen el mismo destino y la central puede perder premio. Se usa la normalización parabólica $-(y-x)^2/(t-s)$ y las ventanas se reescalan por $h^{2/3}$ en espacio y $h^{1/3}$ en premio. La ausencia cualitativa de tres brazos en un tiempo determinista no basta para la suma en (1).

No se emplea ninguna constante de esos capítulos, ni la deducción discreta de la ausencia de tres ramas. La única aproximación de OSBD en (3) viene de [185] con los cuantificadores allí probados. En particular son uniformes las constantes para $K\le\ell^\nu$ con $\nu$ fijo, de modo que en la escala física $K/T=1/\ell\downarrow0$ no se requiere una extrapolación desde compactos interiores. La ventana puede escogerse para cada exponente fijo $0<a_{\rm eje}<1$ tomando $\nu>a_{\rm eje}/(1-a_{\rm eje})$, $\nu\ge1$. La demostración no usa resultados de la línea superior que remitan a [130] o [204].
