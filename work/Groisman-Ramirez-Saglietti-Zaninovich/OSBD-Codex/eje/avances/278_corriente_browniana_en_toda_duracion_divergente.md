# Corriente browniana en toda duración divergente

**14 de diciembre de 2026. Objetivo B.** El régimen incluye duraciones mayores que cualquier potencia de $M$. La tasa de aproximación a un movimiento browniano que obtendremos se hace pequeña al divergir ambas escalas. No afirma un límite con coeficiente $j$ a precio fijo.

## 1. Resultados

Usamos [277] en equilibrio ordinario, $r=r(c)$, $M=c^{-1/2}$ grande, $j=v(r)$, $Y_t=h_x(t)-h_x(0)-jt$. Entonces para $p\ge2$ y $t\ge0$,
$$
                       \|Y_t\|_p\le Cp^3\sqrt{1+t}.                 \tag{1}
$$
Sea $T\ge 1$ real. Interpolamos linealmente el proceso $Y$ entre tiempos físicos enteros para definir $\bar Y$, y ponemos $Z_T(u)=\bar Y_{Tu}/\sqrt T$, $0\le u\le1$. En distancia de Wasserstein de orden uno para la norma uniforme, con $B$ movimiento browniano estándar y $\epsilon_M$ de [277], se tiene
$$
 \boxed{\displaystyle
 W_1(\mathcal L(Z_T),\mathcal L(B))
               \le C(\epsilon_M+T^{-1/2})^{1/8}.}                   \tag{2}
$$
Se puede realizar con ese mismo costo medio, hasta constante absoluta, usando las corrientes sin interpolar. Se afirma existencia de un acoplamiento en ley, sin pedir que $B$ sea la aproximación fuerte del reloj de $x$. Vale para cada fila y origen temporal deterministas, con las mismas constantes.

Para (1) adaptamos (Dos-pesos) de `../avances/auditoria_kpz/prueba/16_difusivo.md`, 035086319a91b677, leído el 14 de diciembre con la revisión `lecturas/flujo.md` de [277]. La interpolación se inspira en el argumento para convexas de 03, en la versión indicada allí. En ambos casos se hace el cálculo de nuevo con [275]–[277]. No se usa (VarianzaLibre), ni el paisaje, ni curvatura de segundo orden.

## 2. Momentos sin logaritmos

Fijemos $p\ge2$ par y $t>0$. En [277] elegimos $a=(x,t), b=(x,0)$. Usamos como test
$$
                      \phi(h)=(Y_t+1)^p-Y_t^p ,
$$
primero recortado en valores a $[-R,R]$. Recordemos la variación (3) de esa nota. Por el teorema del valor medio, antes de la época cero la cota para su módulo es
$$
                p^2 D_{ab} (|Y_t|+3m_i)^{p-2},\qquad
                        m_i=f_i+f_{i+1}.
$$
En efecto las coordenadas leídas son alturas del fondo desplazadas en $[0,m_i]$ y queda un paso adicional en el test. El recorte no aumenta diferencias. Entre cero y $t$ la variación es cero. Al cruzar la época cero, análogamente el costo es a lo sumo
$$
                 p^2\,\mathbb E[f_b^2 (|Y_t|+3f_b)^{p-2}].
$$
La retirada al pasado se hace con $R$ fijo. En los dos términos exteriores de [277, (1)] se puede quitar el recorte por [269, (2)–(3)].

Sea $\nu=D_{ab}\lambda$ en el fondo anterior a la doble inserción. Para $B_i=m_i+K_i$ con el cono reciente de una punta de 09, y $l\ge1$ entero,
$$
 \begin{aligned}
     \nu(B_i\ge l)&\le C e^{-d_1 l},\\
    \int_{\{B_i\le l\}} (|Y_t|+3m_i)^p\,d\nu
            &\le C l^3\mathbb E (|Y_t|+5l)^p .                      \tag{3}
 \end{aligned}
$$
La primera se sigue de [275, (2)] por $D_{ab}\le f_i^2{\bf1}_{\{X_a>0,d'_b>d'_a\}}$ en los símbolos de [277]. En la segunda $D_{ab}\le I_{ab}$ por ser suma izquierda de una función creciente. Se aplica (Niveles-peso) de 09, versión de [269, §1], a orden $p+2$. El cambio de $2m_i$ a $3m_i$ se paga con $5l$ porque se contrae antes de ambos destinos y la doble inserción cambia la diferencia de alturas en a lo sumo $2l$. El conteo de $2l+1$ niveles y el costo $\mathrm e\,l(l+1)$ son idénticos.

Por Hölder en cada clase $B_i=l$, con $x_t=\|Y_t\|_p$,
$$
 \begin{aligned}
 \int (|Y_t|+3m_i)^{p-2}d\nu
      &\le C\sum_{l\ge1} e^{-2d_1l/p}l^3(x_t+5l)^{p-2}\\
      &\le C p^4 \big(x_t^{p-2}+(Cp^3)^{p-2}\big).
 \end{aligned}
$$
Tomamos $0^0=1$. Para la segunda cota se separa en $x_t\ge5pl$ y su complemento y se usa $l^{p-2}e^{-d_1l/p}\le (Cp^2)^{p-2}$. Para el borde, Hölder y (2) de [269] dan $\|f_b\|_p^2(x_t+3\|f_b\|_p)^{p-2}$, dominado por el mismo último miembro. El resto de Taylor de la diferencia unitaria al restar $pY_t^{p-1}$ es a lo sumo $p^2(|Y_t|+1)^{p-2}$.

Por compensación, con $m_p(t)=\mathbb E Y_t^p$,
$$
 \begin{aligned}
   m_p'(t)&=\mathbb E\sum_{l=0}^{f_a-1}\phi(h+l e_a)
                                   -pj\mathbb E Y_t^{p-1}\\
          &\le Cp^6\big(m_p(t)^{1-2/p}+(C_1p^3)^{p-2}\big).
 \end{aligned}
$$
Aquí se usó el telescopado en el test sin recorte. La igualdad en forma integrada se justifica por [269] a horizonte fijo. Integrando la derivada de $(m_p(t)+(C_1p^3)^p)^{2/p}$, acotada por $Cp^5$, y redondeando al par superior resulta (1).

## 3. Sustitución por intervalos

Sea $0=t_0<t_1<\cdots<t_m=T$. En los intervalos de esa partición escribamos $U\in\mathbb R^m$ para los incrementos centrados de la corriente divididos por $D>0$ y $U^{\rm P}$ para los de un proceso de Poisson de tasa $j$ con el mismo centro y divisor. Si $F$ es suave con derivadas primeras y segundas acotadas y $H_2=\max_{i,k}\|\partial_i\partial_k F\|_\infty$, entonces
$$
          |\mathbb EF(U)-\mathbb EF(U^{\rm P})|
                       \le C\epsilon_M\,m T D^{-2} H_2 .           \tag{4}
$$
En el intervalo $t_{i-1}<u<t_i$ dejamos la corriente real hasta $u$ y completamos con una copia independiente de Poisson después de $u$. Sea $F_u$ el test promediado en ese futuro, usando en cada intervalo el centro determinista correspondiente a su duración completa, $j(t_k-t_{k-1})$ incluso en el intervalo en curso. Su argumento son los incrementos reales sin centrar, divididos por $D$, hasta $u$, con ceros en los intervalos aún no empezados. Para $a=(x,u)$, $h$ las alturas en $t_0,\dots,t_{i-1},u$ y $w(h)$ ese vector, escribimos
$$
           \phi(h)=F_u(w(h)+e_i/D)-F_u(w(h)).
$$
La derivada respecto de $u$ del promedio de Poisson en cada argumento fijo es $-j$ por esa diferencia. La marca real de tamaño $f_a$ da la suma telescópica de las $f_a$ diferencias hacia delante. Así la derivada de la esperanza interpolada es la expresión con signo de [277, (1)]. El test es invariante por traslación y las constantes $L_b$ para las épocas precedentes son $\le 2H_2/D^2$, porque una altura afecta a lo sumo dos incrementos. De [277] se sigue el integrando de (4). Se integra y suma, con continuidad de la esperanza en los cortes. Estas operaciones son válidas por el crecimiento a lo sumo lineal, la cota de las derivadas y la compensación de las marcas a horizonte finito.

En (4) se admite también como argumento de $F$ un vector adicional
$$
    W=\big((h_{y_k}(s_k)-h_x(0)-b_k)/D\big)_{1\le k\le l},
                  \qquad y_k\ge x,\quad s_k\le0 ,
$$
con datos fijos. Se deja ese mismo vector al sustituir la corriente por el Poisson independiente de $W$, usando $m+l$ en lugar de $m$ en (4) y tomando todas las derivadas mixtas en $H_2$. En efecto se agregan las lecturas en [277], agrupando si coinciden. La suma de los módulos de los coeficientes de las alturas anteriores en los argumentos es $\le 2(m+l)/D$.

Sea $U^{\rm G}$ el vector de incrementos de $\sqrt j B$ dividido por $D$ en la misma partición física y con independencia de $W$. Si $H_3=\max_i\|\partial_i^3 F\|_\infty<\infty$, entonces
$$
              |\mathbb EF(U^{\rm P})-\mathbb EF(U^{\rm G})|
                              \le C T D^{-3} H_3 .                  \tag{5}
$$
En efecto se interpola como antes entre Poisson centrado y el promedio gaussiano posterior. Por unidad de tiempo en el intervalo $i$ se compara, en el test promediado,
$$
       j\left(F(w+e_i/D)-F(w)-D^{-1}\partial_i F(w)\right)
              \quad\text{con}\quad \frac j{2D^2}\partial_i^2F(w).
$$
El resto de Taylor da (5). Alternativamente se puede condicionar en $W$ en este paso.

## 4. Control en norma uniforme

Primero tomamos $D=\sqrt T$ y sin argumentos adicionales. Evaluamos un test 1-Lipschitz de caminos en la poligonal sobre $m$ intervalos iguales construida a partir de sus incrementos, con inicio cero. Como función de los incrementos es 1-Lipschitz en cada uno. La regularizamos añadiendo ruido gaussiano independiente de desviación $\sigma$ en cada incremento. El costo es $\le 2\sigma\sqrt m$ por la desigualdad maximal cuadrática para sumas parciales. La función resultante tiene $H_2\le C/\sigma$ y $H_3\le C/\sigma^2$, pues se deja una derivada en la función Lipschitz y se aplican una o dos derivadas a la densidad producto, cuyas respectivas normas uno tienen esas cotas. Por (4) y (5) el costo total de comparación de las dos poligonales es
$$
                 C\big(\sigma\sqrt m+
                     \epsilon_M m/\sigma+T^{-1/2}/\sigma^2\big).    \tag{6}
$$
El factor $\sqrt j$ cuesta además $C/M$ por [208, (4)] y la norma máxima media de $B$.

Para el costo de la poligonal, por (1) e incrementos estacionarios,
$$
                \|\bar Y_s-\bar Y_t\|_4\le C\sqrt{|s-t|}.
$$
Para distancias menores que uno basta la interpolación en a lo sumo dos intervalos, y para las demás la cota en los enteros. Por encadenamiento diádico la norma cuarta de la oscilación de $Z_T$ en cada intervalo de longitud $1/m$ es $\le C/\sqrt m$. En efecto en el nivel $k$ se paga $C2^{k/4}2^{-k/2}/\sqrt m$. El máximo en los $m$ intervalos cuesta así $\le Cm^{-1/4}$. La misma prueba sirve para $B$. Entre cada par de tiempos físicos enteros, el módulo de la diferencia de $Y$ y $\bar Y$ está dominado por el incremento no centrado en esa unidad. Por (1) el costo medio de su máximo dividido por $\sqrt T$ es $\le CT^{-1/4}$. Esto permite tomar los nodos reales de (4), incluso cuando no son tiempos enteros.

Con $\delta=\epsilon_M+T^{-1/2}$ tomamos $m=\lceil\delta^{-1/2}\rceil$, $\sigma=\delta^{3/8}$ si $\delta\le1$. Cada costo queda acotado por $C\delta^{1/8}$. Para $\delta>1$ basta el costo del máximo. La dualidad de Kantorovich y Rubinstein en el espacio separable de caminos continuos da (2). Un acoplamiento de las poligonales a tiempos físicos enteros y el movimiento browniano se extiende por desintegración a las corrientes y su ambiente. Se usa la cota de la interpolación para el supremo en las trayectorias originales. $\square$
