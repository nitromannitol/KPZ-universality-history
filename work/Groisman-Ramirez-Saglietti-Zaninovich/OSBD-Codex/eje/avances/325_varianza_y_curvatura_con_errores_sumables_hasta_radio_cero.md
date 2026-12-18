# Varianza y curvatura con errores sumables hasta radio cero

**15 de diciembre de 2026. Objetivo B.** Cerramos la hipótesis de [285, §3]. Conservamos tasas en dos parámetros para que la afirmación sobre la curvatura valga a cada precio y para toda relación entre las escalas.

## 1. Resultado y dependencias

En las unidades de [282, (1)] fijamos un compacto de precios reducidos $p<0$, con las ampliaciones necesarias en el mismo semieje. Sean
$$
 \begin{aligned}
 r&=Mp,\quad j_p=v(r),\quad c=v'(r),\quad c'=M^2c=C_M(p),\\
 H_M&=\log M/\log\log M,\quad
 \omega_M(l)=l^{1/5}+\min(l,H_M),\qquad l\ge0 .
 \end{aligned}
$$
Consideramos el equilibrio ordinario. Existen $d,C>0$ uniformes para $M$ grande, que pueden cambiar en las cotas, tales que se cumplen las siguientes afirmaciones.

1. Para $\mathfrak m_n$ de [304, (1)] y $S_p$ de [282], existen los límites
$$
 \begin{aligned}
  \mathfrak m_\infty&=\lim_{n\to\infty}\mathfrak m_n,\qquad
  \chi(r)=\lim_{n\to\infty} n^{-1}\operatorname{Var}(h_0-h_n)
           =\frac{2\mathfrak m_\infty}{c},\\
       0&\le c\chi(r)-j_p\le C e^{-dH_M},\qquad
        \Gamma_M(p)=\frac{\sqrt{\chi(r)}}M .
 \end{aligned}                                                     \tag{1}
$$
Para todos los enteros $n$ grandes, con interpolación, métrica uniforme en $[-1,1]$ y $\mathcal B$ browniano bilateral estándar,
$$
 \sup_{|z-p|\le n^{-1/4}}
 W_1\!\left(\mathcal L\!\left(S_z(n\,\cdot,0)/\sqrt n\right),
                  \mathcal L(\Gamma_M(p)\mathcal B)\right)
             \le C\exp[-d\omega_M(\log n)].                          \tag{2}
$$
Aquí $S_z$ utiliza la misma unidad de altura $M$ y el centro propio de $z$. La amplitud es continua en $p$.

2. Se tiene curvatura clásica continua y positiva para $M$ grande, con
$$
 \begin{aligned}
 \left|V_M''(p)-2/|p|^3\right| &\le C e^{-dH_M},\\
 \left|D_h(p)-V_M''(p)\right|+
 \sup_{|s|\le h}|V_M''(p+s)-V_M''(p)|
     &\le C\exp[-d\omega_M(\log(1/h))],\qquad 0<h\le h_0 .
 \end{aligned}                                                     \tag{3}
$$
$D_h$ es la diferencia segunda de [284, §1]. En particular $v$ es $C^2$ en un semieje negativo y se tiene para todo $K$ grande real, con la escala de [285, §2],
$$
          \boxed{\displaystyle
          \frac{B_p(K)}{K^{1/3}}=
                  |p|^{-1}+O(K^{-2/3}+e^{-dH_M}).}                  \tag{4}
$$

Usamos las identidades y la construcción ordinaria de equilibrio a cada precio con sus fuentes y revisiones en [268]–[269], [277] y [304]. La ruta es [279] $\to$ [282]–[285, §§1–2] $\to$ [286]–[290] a **escala adaptada**. Con esta geometría, [306]–[324] verifican la hipótesis de [305]. Sólo después de ese paso se aplican la identificación de varianza de [305] y la comparación sumable de radios de [285, §3]. Esta ruta no necesita el equivalente del reloj para identificar el límite adaptado, ni (CU), (PerfilLibre), (VarianzaLibre) o la convergencia de OSBD a densidad fija como entradas al eje. Los usos previos de la auditoría interior, incluyendo el criterio abstracto y su referencia en [290], conservan los alcances declarados allí.

## 2. Amplitud a un precio y todas las longitudes grandes

Para cada $r=Mp$ usamos [323, (1)] y [324, (1)] en las unidades $M_r=c^{-1/2}=M/\sqrt{c'}\asymp M$. El precio auxiliar es $r/M_r\to-1$. La comparación de dos longitudes mantiene este mismo $M_r$. Al volver a $M$ sólo se paga una constante en el costo Lipschitz del test. Así se cumplen ambas desigualdades de [305, (1)] con $P_0=40$ y aun con error $C\exp[-d(\log D)^{1/5}]$. La suma por duplicaciones es del mismo tipo, reduciendo $d$, pues para $l,u\ge0$
$$
                (l+u)^{1/5}\ge (l^{1/5}+u^{1/5})/2 .
$$
El control de los tamaños intermedios prueba existencia del límite de masas. Por [305, §§2–4], incluida la integrabilidad uniforme por [279, (1)], esto prueba (1) con la última desigualdad de [304, (1)]. En efecto $H_{M_r}/H_M\to1$ uniformemente. Además $j_p=1+O(1/M)$ por [208]. En particular
$$
       0<d_0\le\Gamma_M(p)\le C,\qquad
       |\Gamma_M(p)-1/\sqrt{c'}|\le C e^{-dH_M}.                   \tag{5}
$$

En $n\ge M^{80}$ se puede conservar el error exponencial en $(\log n)^{1/5}$ en [305, (5)]. Damos el ajuste de parámetros. Hasta (4) de esa nota el término $L_n^{-1023}$ puede sustituirse por $C e^{-b(\log n)^{1/5}}$ con $b>0$ fijo. En efecto para los pares alejados se usa $n^{4/5}\le D\le8n$ y los otros costos, salvo $m l/n$ explícito en (4), son potencias negativas de $n$ con $l=\lfloor n^{9/10}\rfloor$. En la aproximación al test de caminos de [305, §3] elegimos
$$
              U=P=\left\lceil \exp[(b/20)(\log n)^{1/5}]\right\rceil .
$$
Se conserva la malla de $O(P)$ puntos y la desviación $P^{-2}$ de la convolución. Los primeros cuatro costos de la última cuenta de [305, §3] son a lo sumo $C(P^{-1/4}+P n^{-1/20})$. El quinto cuesta
$C P^{10}(\exp[-b(\log n)^{1/5}]+P n^{-1/10})$. Esto da, reduciendo $b$,
$$
 W_1\!\left(\mathcal L(S_p(n\,\cdot,0)/\sqrt n),
                  \mathcal L(\Gamma_M(p)\mathcal B)\right)
                   \le C e^{-b(\log n)^{1/5}},\qquad n\ge M^{80}.   \tag{6}
$$

## 3. Todos los tamaños y precios móviles

Sin relación entre $M$ y $n$ se obtiene otro error en (6),
$$
                   C(e^{-bH_M}+ n^{-1/40}).                        \tag{7}
$$
Para comprobarlo volvamos a [279, §3] con $M_r$ y sus variables $Y,S$ antes de dividir por la altura. Ahora [286, (3)] da para todo $0\le u\le 2n$
$$
   \|Y_{M_r^2 u}-S_{\lfloor u\rfloor}\|_4
          \le C M_r(1+u)^{7/20}.
$$
Se usan las filas $y-\lfloor u\rfloor,y$ separadas en tiempo reducido por $u$ y velocidad uno. Pasar a $\bar Y$ y al perfil interpolado cuesta $O(M_r)$ en cada punto por [278, (1)] y [279, (1)]. Como en [279, §3] tomamos una malla de $\lceil n^{1/5}\rceil$ intervalos en $[0,2n]$. El máximo en los nodos, tras dividir por $M_r\sqrt n$, cuesta $C n^{-3/20+1/20}$ en cuarta norma. El máximo de oscilaciones en cada intervalo cuesta $C n^{-1/20}$ por el mismo encadenamiento. Por [278, (2)] a duración $2M_r^2 n$ el costo al browniano es $\le C(e^{-bH_M}+n^{-1/16})$. Invertir y reanclar el intervalo como en [279] da la versión bilateral. Volviendo a la unidad $M$ el factor browniano resulta $M_r/M=1/\sqrt{c'}$. Por (5) se obtiene (7), con holgura en el exponente.

Para $\log n\le80\log M$ se tiene $(\log n)^{1/5}\le C\min(\log n,H_M)$ a partir de $n$ grande. En ese rango (7) da (2) a $z=p$. Para el resto tomamos el menor de (6) y (7), usando que el máximo de dos exponentes positivos es al menos su semisuma. Obtenemos el mismo resultado.

Ahora $m=\lfloor n^{1/4}\rfloor$ cumple $\omega_M(\log m)\ge d_1\omega_M(\log n)$ con $d_1>0$. En el acoplamiento ordenado del equilibrio a dos precios, el costo de cambiar $p$ a $z$ en $S_p(m,0)$ está acotado en media por $2m|p-z|$ por orden y cambio de centro. Como en [305, §4], usando el valor absoluto en uno para el test a tamaño $m$,
$$
  |\Gamma_M(p)-\Gamma_M(z)|\mathbb E|\mathcal N|
      \le C e^{-d\omega_M(\log n)}+2\sqrt m |p-z|,
      \qquad \mathcal N\sim N(0,1).
$$
El último término es $O(n^{-1/8})$ si $|p-z|\le n^{-1/4}$. Esto implica continuidad y (2) por acoplamiento de las dos amplitudes con un mismo browniano. Para la proximidad de dos precios fijos se toma $n=\lfloor |p-z|^{-4}\rfloor$.

## 4. Curvatura local y suma

En particular (2) implica [285, (9)] con cualquier exponente fijo y da sus conclusiones cualitativas. Para las tasas sea $l=\log(1/h)$ grande y
$$
 \rho=\exp[-d_2\omega_M(l)],\qquad
 m=\lfloor\rho^2/h^2\rfloor,\quad L=\lceil\rho^{-1/4}\rceil,
 \quad H=m^{-1/2}.
$$
En [284, §§2–5] tomamos $\beta=3/2$ por [285, (3)]. Como $\omega_M(l)\le 2l$ para $l\ge1$, con $0<d_2<1/16$ se cumple $h^{1/4}\le h^{1/8}\le\rho$, $m\ge h^{-7/4}/2$, $L\le2h^{-1/32}$, de donde $m\ge1/h$, $m^{-1}\le 2\rho^{\beta+5}$ y $H\le(mL)^{-1/4}$. Por (2) con $n=mL$ se tiene [284, (4)] con $\gamma=\Gamma_M(p)$ y error $C\rho^{\beta+8}$, pues $\log n\ge l$ y elegimos $(\beta+8)d_2<d$ en (2). Aplicando aquel argumento, por cada paso $h/2\le s\le h$,
$$
 \begin{aligned}
 |\log D_s(p)-\log D_h(p)|&\le C e^{-d_3\omega_M(l)},\\
 \sup_{|u|\le 2h}|C_M(p+u)-C_M(p)-uD_h(p)|
                         &\le C hD_h(p)e^{-d_3\omega_M(l)}.
 \end{aligned}                                                     \tag{8}
$$
Se pueden sumar las comparaciones empezando en cualquier $l\ge l_0$,
$$
 \sum_{k\ge0}e^{-d_3\omega_M(l+k\log 2)}
            \le C e^{-(d_3/2)\omega_M(l)} .
$$
En efecto se guarda media potencia para sumar $\exp[-(d_3/2)(k\log 2)^{1/5}]$. A un radio fijo pequeño $D_h$ está acotado superior e inferiormente por [285, §1]. Así también a todos los radios menores y (8) prueba convergencia uniforme a una función positiva continua. Como en [285, §3] es la derivada segunda clásica de $V_M$, con el error de (3) para $D_h$.

Para $|s|\le h$ aproximamos ahora $V_M''(p+s)$ por $(C_M(p+s+h)-C_M(p+s))/h$ usando (8) en $p+s$ y el resultado sobre $D_h$. Aplicando (8) en $p$ a las dos puntas del cociente, resulta la segunda cota de (3). Con $h=M^{-1}$ tenemos $D_h(p)=2/|p|^3+O(M^{-2})$ por [285, §1], y $\omega_M(\log M)\ge H_M$. Esto prueba la primera cota de (3). Tomando $p$ alrededor de $-1$ y variando $M$ obtenemos la afirmación sobre el semieje.

Finalmente $B=B_p(K)$ tiende a infinito uniformemente por [285, (5)]. Para $K$ grande, integrando la primera cota de (3) simétricamente en el precio con $h=1/B$,
$$
 \frac{B^3}K=\frac{w_h(p)}{4h}
       =\frac{1}{|p|^3}+O(B^{-2}+e^{-dH_M}).
$$
El error cuadrático en $1/B$ es el de promediar $2/|p|^3$ en la ampliación. Se deduce primero $B\asymp K^{1/3}$ y luego (4).

## 5. Escalas físicas

Tomamos $M=c^{-1/2}$, $p_M=r(c)/M$. Por [208, (3)–(4)] se tiene $p_M=-1+O(M^{-3})$, $C_M(p_M)=1$, $G'(c)=-r(c)$ y $b_\ell=g'(\ell)=v(r(c))$ para $\ell=1/c$ grande. La unicidad de los apoyos en este rango también se sigue de la inversión local estricta por (3), pues todos los apoyos tienen la localización de [208]. En la convención de [285, §3] y [292, §2] resulta
$$
 \begin{aligned}
 v''(r(c))&=M^{-3}V_M''(p_M)\sim 2c^{3/2},&
 G''(c)&=-1/v''(r(c))\sim-1/(2c^{3/2}),\\
 g''(\ell)&=c^3 G''(c)\sim-1/(2\ell^{3/2}),&
 \chi(r(c))&\sim 1/c,\\
 \sigma(c)&=(v''(r(c))\chi(r(c))^2/2)^{1/3}\sim c^{-1/6},&
 \tau(c)&=2\sigma(c)^2/\chi(r(c))\sim 2c^{2/3}.
 \end{aligned}                                                     \tag{9}
$$
Todos los errores relativos son $O(e^{-dH_M})$. El signo de $G''$ se debe a que $r(c)$ es el precio de la transformada con signo positivo en $G(c)+rc$. El factor en $\chi$ resulta de $2\mathfrak m_\infty$ en (1), cuyo límite es uno porque la masa de $B$ es $j_p$ y el exceso $D$ es pequeño. En particular usar $1/(2c)$ para la varianza por sitio de las diferencias de alturas daría escalas incompatibles con (1). Las definiciones interiores de $\sigma,\tau$ se citan allí con la versión de 74. Aquí no se usa su convergencia interior. $\square$
