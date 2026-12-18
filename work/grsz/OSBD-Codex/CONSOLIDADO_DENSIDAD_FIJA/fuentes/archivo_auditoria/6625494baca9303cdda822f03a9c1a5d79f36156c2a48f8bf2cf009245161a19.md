# Tres geodésicas del paisaje sin pérdida en la potencia

El objetivo es eliminar la pérdida $h^{-\eta}$ en la cota superior del [teorema 6.1 de Agarwal, Sarkar y Virág, versión 1](https://arxiv.org/pdf/2611.18360v1#page=27). Usamos [N328, tres geodésicas](../lecturas/disjuntas.md), §§1–2 y 5–6 y [N327, tres puentes](tres_puentes.md), con la potencia exacta de su §4. El cambio frente a N328 es pagar los valores grandes de la oscilación inicial por una recurrencia en el ancho de la ventana. No se usa la convergencia de OSBD ni una cota previa para el exponente.

## 1. Enunciado

Sea $\mathcal L$ un paisaje dirigido estándar. En duración uno denotamos por $A(h,v)$ el suceso de que haya tres geodésicas con orígenes en $[-h,h]$ y destinos en $[-v,v]$, sin ningún encuentro dos a dos en tiempos interiores. Los extremos de las geodésicas pueden coincidir. Entonces
$$
    \mathbb P(A(h,v))\le C v^3 h^{3/2},\qquad v\ge1,\quad h\ge0 .
    \tag{Triple}
$$
Para una losa de duración $d$ e intervalos de centros arbitrarios y radios $H,V$, se toma $h=Hd^{-2/3}$ y $v=\max(1,Vd^{-2/3})$ por N328 §1. Todos los parámetros son deterministas o fijados por datos independientes.

Usamos la notación $S_{a,b}$ para la hoja de $\mathcal L$ entre tiempos $a,b$, $S^{(3)}_{a,b}$ para el valor máximo de la suma sobre tres caminos disjuntos en el interior y $D_{a,b}$ para el déficit respecto de la suma de las tres hojas ordinarias. Los vectores de tres componentes se dan en orden creciente débil. Omitimos $a,b$ si son $0,1$.

Por [Dauvergne y Zhang, v5, definición 1.1 y teoremas 1.4, 1.6 y 1.7](https://arxiv.org/pdf/2102.00954v5#page=9) estas hojas son continuas, tienen las leyes de las hojas de Airy correspondientes a su escala y $A(h,v)$ equivale a la existencia de vectores de extremos permitidos con déficit cero. En efecto la suma se alcanza y la igualdad exige optimalidad de cada camino por separado. Esto prueba la medibilidad por compacidad. Para los testigos de $A(h,v)$ el orden de las geodésicas en el interior determina un orden débil en ambos extremos. Las restricciones de las geodésicas a otras losas conservan la disjunción y la optimalidad. Usamos la independencia de las losas en intervalos con interiores disjuntos, incluyendo los valores múltiples.

## 2. Un déficit pequeño desde el cero

Para todo $v\ge1$ y $\epsilon>0$,
$$
   \mathbb P\{\exists q\in[-v,v]^3_{\le}\colon D(0^3,q)\le\epsilon\}
                       \le C v^3\epsilon^3 .
   \tag{Déficit}
$$
Basta $\epsilon<1$. En la realización con el ensamble parabólico de Airy, por [Dauvergne y Zhang, proposición 5.9, (62)](https://arxiv.org/pdf/2102.00954v5#page=47) y N328 §2, se requieren tres abscisas en orden débil en $[-v,v]$ donde las brechas $g_1,g_2,g_1$ respectivamente son $\le\epsilon$. Consideramos cada una de las $O(v^3)$ listas de ventanas de N328 §6.2, con su fusión determinista. En cada intervalo final $I$ de longitud $t$ el grupo contiene $j_I$ letras consecutivas, con distancia al menos uno a la frontera, y $\sum_I j_I=3$. Las longitudes están entre 3 y una constante $T_*$ que depende sólo del factor de ampliación $K$ de N328 §6.1.

Fijando el exterior de las tres primeras líneas en la unión de esos intervalos, la probabilidad se acota por
$$
        C_*\epsilon^3\prod_I m_I^9 Z_I^{-1},
        \qquad m_I=1+g_1(\sup I)+g_2(\sup I).
$$
En efecto $Z_I$ paga la aceptación de Gibbs. Para los numeradores sólo retenemos orden y acercamientos. Al normalizar a duración uno, $m_I$ sigue acotando la amplitud final. Se aplica (Puentes exactos) de N327 con $c=1/(2T_*)$ y se multiplican las probabilidades por la independencia de los puentes entre intervalos.

Verificamos el momento que falta en (Ventanas) de N328. En la notación de su §6.1, escribamos $J=[-S,S]$ para la ampliación en coordenadas trasladadas de $I=[0,t]$, $S=Kt$, $\mathcal F_J$ para el exterior de las tres líneas en $J$, $f$ para la cuarta curva y $\mu$ para los tres puentes en $J$ con niveles extremos $x,y$, condicionados al orden sobre $f$ sólo en $[-S,0]\cup[t,S]$. El mismo cambio de ley que en (Aceptación) da
$$
 \mathbb E[m_I^9 Z_I^{-1}\mid\mathcal F_J]
    = \mathbb E[Z_I^{-1}\mid\mathcal F_J]\,\mathbb E_\mu[m_I^9] .
$$
El primer factor tiene sexto momento acotado uniformemente para $3\le t\le T_*$. Basta fijar $K$ con $6C'K^{-1/2}<c$ en el argumento de (A3), antes de fijar $T_*$. En esa prueba la pequeña constante frente a $U^2$ es independiente de $t$ y los términos deterministas quedan acotados al fijar $K,T_*$.

El segundo factor también tiene sexto momento acotado. En efecto, bajo $\mu$,
$$
  m_I\le 1+B_1(t)-f(t),
$$
donde $B_1$ es el primer puente. Se suben los extremos de las tres curvas como en la prueba de (Empuje) de N328, con $M=\sqrt S+\operatorname{osc}_{J}f+\max_i|x_i-y_i|$. El mayorante es creciente y las nuevas curvas, con la condición exterior de $\mu$, dominan a las originales. Bajo la ley libre de los extremos elevados esa condición tiene probabilidad $\ge c$ por la prueba de (Empuje). Se puede por tanto acotar $\mathbb E_\mu[m_I^9]$ por una constante por el noveno momento libre del módulo del mayorante elevado. Éste es a lo sumo
$$
                C(1+M+y_1-f(S))^9
$$
por las fórmulas de media y varianza del puente. La diferencia $y_1-f(S)$ elimina la parábola y tiene momentos de todos los órdenes por N328 §5. Lo mismo vale para $M$ uniformemente en las posiciones, una vez trasladadas las coordenadas como en §6.1 de esa nota.

Cauchy–Schwarz da pues norma $L^3$ acotada del promedio condicional ponderado. Las ampliaciones $J$ son disjuntas, así que al condicionar en el exterior de su unión se multiplican dichos promedios como en (Ventanas). Por Hölder para a lo sumo tres promedios se obtiene $\mathbb E\prod_I m_I^9 Z_I^{-1}\le C_*$. La suma sobre listas prueba (Déficit). El control condicional no se tomó sobre un suceso previo de acercamientos.

## 3. Un control transversal uniforme

Considérese la posición $z$ al tiempo $t$ de cualquier geodésica de $(p,0)$ a $(q,b)$, con $0<t\le b/2$. Para los extremos deterministas, excepto con probabilidad $\le C_N R^{-N}$, $R\ge1$, simultáneamente para todos los maximizadores escalares en el corte,
$$
         |z-(1-t/b)p-(t/b)q|\le R t^{2/3}.
         \tag{Transversal}
$$
La constante sólo depende del orden $N$. En una caja de extremos $|p|\le P$, $|q|\le Q$, vale el control simultáneo
$$
          |z|\le (1-t/b)P+(t/b)Q+Rt^{2/3}
$$
excepto a lo sumo con el doble del costo. Basta tomar los maximizadores máximo y mínimo en los dos pares extremos. Por cruce son monótonos en cada extremo. En efecto, el cambio de la suma que se maximiza al aumentar un extremo es no decreciente en $z$. La coercividad vale simultáneamente en la caja, por la misma comparación con los extremos a partir de $z=0$. Así basta probar la versión puntual.

Por traslación y cizalla podemos tomar $p=q=0$. Restamos de la función a maximizar su valor en cero. Los incrementos compensados en las dos losas, en un radio $a$ y cada uno desde cero, son $\le C u\sqrt a$ en módulo salvo probabilidad $C e^{-cu^2}$ para $u\ge1$ por (Módulo-columna) de [N324](columna_gibbs.md), también para la hoja con origen fijo por el mismo argumento de (104). En la corona $2^jRt^{2/3}\le|z|\le 2^{j+1}Rt^{2/3}=a$ el descuento es al menos $a^2/(4t)$ por la parábola inicial. Basta tomar $u=c_0(2^jR)^{3/2}$ con $c_0$ pequeño y sumar las colas para $R$ grande. No se usa independencia entre los incrementos dentro de un anillo.

## 4. Ventanas en tiempos crecientes

Sea $F(h,v)=\mathbb P(A(h,v))$, $x=h v^2$. Basta probar $F(h,v)\le C x^{3/2}$ para $0<x\le1/8$. Definimos
$$
   t_0=h^{3/2},\qquad t_j=2^j t_0,\qquad
   J=\max\{j\ge0:t_j\le1/(4v^3)\},\qquad
   H_j=Mh\,2^{5j/6}.
$$
Fijaremos $M$ como una constante grande. Llamamos $U_j$ al control simultáneo de que a tiempo $t_j$ todos los cortes óptimos escalares entre las dos ventanas inicial y final están en $[-H_j,H_j]$. Se usa la palabra corte para todo maximizador de la composición escalar.

En $j=J$, $h\le t_J^{2/3}$ y $vt_J\le t_J^{2/3}$. Por (Transversal) y $2^J>1/(8x^{3/2})$,
$$
       \mathbb P(U_J^c)\le C_N M^{-N}2^{-JN/6}
                          \le C_N M^{-N}x^{N/4}.
$$
Si falla $U_j$ con $j<J$ pero vale $U_{j+1}$, hay en la losa $[0,t_{j+1}]$ un corte óptimo en su mitad, de algún $p\in[-h,h]$ a un punto de $[-H_{j+1},H_{j+1}]$, que sale de $[-H_j,H_j]$. En efecto, se prolonga el corte que falla por composición óptima hasta el siguiente. Equivalentemente se toma una geodésica que pase por ese corte. El evento necesario en la losa anterior se llama $B_j$. Todos estos sucesos se pueden leer como supremos sobre cajas compactas, agotando también los cortes exteriores por compactos con separación positiva de la frontera.

Como $H_{j+1}/2=2^{-1/6}H_j$ y $h\le H_j/M$, queda margen de una fracción fija de $H_j$ para $M$ grande. Por (Transversal),
$$
                      \mathbb P(B_j)\le C_N M^{-N}2^{-jN/6}.
$$
A su vez, $A(h,v)\cap U_i$ implica que en la losa $[t_i,1]$ hay tres geodésicas disjuntas en el interior entre ventanas de radios $H_i$ y $v$. Se lo denota por $A_i'$. Si $U_0$ falla, o falla $U_J$ o hay un $j<J$ tal que falla $U_j$ y vale $U_{j+1}$. Luego
$$
  \mathbb P(A(h,v)\cap U_0^c)
    \le C_N M^{-N}\left\{x^{N/4}
                           +\sum_{j=0}^{J-1}2^{-jN/6}\mathbb P(A'_{j+1})\right\}.
    \tag{Salida}
$$
Se ha usado la independencia de $B_j$ y $A'_{j+1}$. El control $U_{j+1}$ no es independiente de ellos y sólo se retiene su consecuencia para las dos losas.

## 5. En la primera ventana

Para una constante $K_0$ que puede depender de $M$ consideremos la condición $E$ en la primera losa,
$$
 \max\left(
 \sup_{|p|\le h,\,|u|\le Mh} |S_{0,t_0}(p,u)|,\ 
 \sup_{z\in[-Mh,Mh]^3_{\le}}|S^{(3)}_{0,t_0}(0^3,z)|
       \right)\le K_0\sqrt h.
$$
Por escala espacial $h$ y de altura $\sqrt h$ y continuidad en ambas cajas, $\mathbb P(E^c)=\varepsilon_M(K_0)$ tiende a cero para cada $M$, independientemente de $h,v$. No hace falta una velocidad.

En $A(h,v)\cap U_0\cap E$ sean $p,q$ las ternas de extremos testigos y $z$ sus cortes en $t_0$. Los cortes son estrictamente ordenados. Cada término $S(0,q_i)-S(p_i,q_i)$ es a lo sumo $2K_0\sqrt h$ usando el corte óptimo de $0$ a $q_i$ como competidor desde $p_i$. Para el valor múltiple se pueden concatenar tres caminos disjuntos de $0^3$ a $z$ con los tramos finales de los testigos, pues también hay disjunción en el corte. Así
$$
 \begin{aligned}
 D(0^3,q)
  &\le\sum_{i=1}^3\big[S(0,q_i)-S(p_i,q_i)\big]
       +\sum_{i=1}^3 S_{0,t_0}(p_i,z_i)-S^{(3)}_{0,t_0}(0^3,z)\\
  &\le10K_0\sqrt h .
 \end{aligned}
$$
Aquí fue importante incluir en $U_0$ también los cortes desde cero. Usamos (Déficit) sin condicionar y cubrimos el caso $E^c$ por $E^c\cap A'_0$. De nuevo las dos condiciones de la última intersección son independientes. Resulta
$$
        \mathbb P(A(h,v)\cap U_0)
          \le C K_0^3 x^{3/2}+\varepsilon_M(K_0)\mathbb P(A'_0).
          \tag{Interior}
$$
No se trasladó una probabilidad condicionada en el valor de una hoja ordinaria a una ley de Airy incondicional.

## 6. Cierre

Por escala $\mathbb P(A'_i)=F(h_i,v_i)$ con $h_i=H_i(1-t_i)^{-2/3}$ y $v_i=v(1-t_i)^{-2/3}\ge1$. Por tanto
$$
       Mx\le x_i=h_i v_i^2
                     \le 2 M\, 2^{5i/6} x.
$$
Supongamos por inducción $F(h',v')\le C_0(h'(v')^2)^{3/2}$ para $h'(v')^2\ge2x$, uniformemente en $v'\ge1$. En (Salida) e (Interior), con $N=18$, se obtiene
$$
 \begin{aligned}
 F(h,v)
  &\le (C K_0^3+C_N M^{-N})x^{3/2}\\
  &\quad+C_0 x^{3/2}(2M)^{3/2}
     \left(\varepsilon_M(K_0)+
          C_N M^{-N}\sum_{j\ge0}2^{-jN/6+5(j+1)/4}\right).
 \end{aligned}
$$
La serie converge. Se escoge primero $M$ para que el término de la serie con su prefactor sea $\le1/4$, después $K_0$ para tener la misma cota con $\varepsilon_M$ y finalmente $C_0$ para absorber el primer renglón con la mitad de $C_0$ y cubrir $x\ge1/8$ por la cota uno. La inducción por franjas diádicas decrecientes de $x$ da (Triple) para $h>0$. Por inclusión también para $h=0$.

La demostración alcanza la potencia $3/2$ en la **cota superior**. Una cota inferior del mismo orden no forma parte de este resultado. En [N326 §4.1](../lecturas/separacion_airy.md) se podría sustituir $\delta^{1.49}$ por $\delta^{3/2}$. El resultado de esa nota ya dispone de la ruta de N328 §4, que requiere menos teoría del paisaje extendido.

