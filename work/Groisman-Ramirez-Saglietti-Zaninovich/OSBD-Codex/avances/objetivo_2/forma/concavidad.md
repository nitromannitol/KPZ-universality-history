# Exclusión de tramos afines de la forma

**Teorema (FormaEstricta), sin (CU).** Para OSBD, $g$ es estrictamente cóncava y de clase $C^1$ en $(0,1)$. La función $v$ es de clase $C^1$ en $\mathbb R$. Con $r_*=\lim_{c\uparrow1}(-g'(c))\le+\infty$, las aplicaciones
$$
 (-\infty,r_*)\ \mathop{\rightleftarrows}^{v'}_{-g'}\ (0,1)
$$
son homeomorfismos crecientes inversos. Para cada $r<r_*$ se tiene un equilibrio ordinario único de densidad determinista $r$ en la clase de [A, §3](../../../notas/A/OSBD_integrabilidad_bulk.md). No afirmamos en este teorema una estimación de curvatura.

Usamos [diferenciabilidad](diferenciabilidad.md), [límite de colas](limite_colas.md), [conectores](conectores.md) y [velocidades extremas](velocidades.md). Recordamos en particular el contraste que se va a explotar. Para todo apoyo $r$ en una dirección interior las corrientes centradas del equilibrio tienen desviación absoluta media de orden al menos $\sqrt t$ por (RuidoTemporal). Una cara plana de $g$ permitiría unir los dos extremos de la cara con una pérdida menor que ese orden en la semilla, y esto se transmitirá al equilibrio.

## 1. Pérdida en los puntos interiores de la cara

Bajo (Cara), para cada $K=[c_0-\gamma,c_0+\gamma]\subset(a,b)$, $\gamma>0$, se cumple
$$
 \lim_{t\to\infty}\ \sup_{m/t\in K}
       \frac{\|(jt-rm-H^+(t,m))^+\|_4}{D(t)\sqrt t}=0
 \tag{Perdida}
$$
con $D$ definido en (EscalaCara) para este $K$. Las filas $m$ son enteras.

**Convergencia en probabilidad.** Tomemos $\alpha>0$ pequeña. Para cada $t,m$ se eligen longitudes $L_a,L_b$ que resuelven
$$
 L_a+L_b=(1-4\alpha)t,\qquad aL_a+bL_b=m-4\alpha c_0 t .
$$
Son ambas $\ge\beta t$ para alguna $\beta>0$ uniforme para las $\alpha$ pequeñas por la separación de $K$ de los extremos. Trazamos una línea quebrada desde $(0,0)$ hasta el destino a tiempo $t$ con las seis duraciones y velocidades sucesivas
$$
    (\alpha t,c_0),\quad (L_a,a),\quad(\alpha t,c_0),\quad
    (\alpha t,c_0),\quad(L_b,b),\quad(\alpha t,c_0).
$$
Se fija la fila en la unión de las dos piezas centrales redondeando al entero más cercano. En las piezas segunda y quinta pedimos caminos de (ExtremoCara) en tiras de radio $\delta L_e$ sobre las correspondientes rectas, con $T=t$, $\delta=\alpha\gamma/32$ y tolerancia $\epsilon>0$ arbitraria. Con probabilidad tendiente a uno, para $\alpha,\epsilon$ fijos, entre ambas piezas pierden a lo sumo $2\epsilon D(t)\sqrt t$. Las cuatro piezas restantes tienen una punta fija cada una. Para todo extremo libre permitido, la desviación del desplazamiento de ese conector frente a $c_0\alpha t$ es a lo sumo $\delta t+1\le\gamma\alpha t/8$ al crecer $t$. Por (Abanico) los cuatro conectores existen salvo probabilidad tendiente a cero y su pérdida total es a lo sumo $\sqrt\alpha D(t)\sqrt t$ por una variable no negativa de norma cuarta acotada uniformemente. Se ha pedido simultaneidad sobre los extremos. Al concatenar se tiene un camino con acceso y ese control de pérdida. Dada una tolerancia para el cociente de (Perdida), primero se toma $\epsilon$ suficientemente pequeña y luego se puede enviar $\alpha$ a cero después del límite superior en $t$. Esto prueba la convergencia en probabilidad uniformemente en $m/t\in K$.

**Cuarto momento.** Fijemos $k\ge2$. Dividimos los $m$ avances en $k$ enteros $m_i$ que difieren a lo sumo en uno, con tiempos $t_i=t m_i/m$. Para $t$ grande todas las razones siguen en $K$ incluso en sus bordes. En las losas sucesivas, entre las filas prescritas, sean $X_i$ las pérdidas positivas con $H^+$ divididas por $D(t)\sqrt{t_i}$. Estas variables son independientes y tienen normas cuartas a lo sumo uno. Tienden a cero en probabilidad por el paso anterior y $D(t_i)\le D(t)$, luego también en todos los momentos de orden menor que cuatro. Salvo probabilidad $C_k e^{-d_k t}$ de falta de acceso en alguna losa, la pérdida normalizada del total está acotada por $\sum_i\sqrt{t_i/t}\,X_i$. En la excepción la pérdida normalizada es $\le C_K\sqrt t$. Al expandir la cuarta potencia de la suma, todos los términos mixtos tienden a cero por independencia y los otros tienen límite superior en total a lo sumo $\lim\sum_i(t_i/t)^2=1/k$. Esto es uniforme en las razones. Hacer crecer $k$ da (Perdida).

Si $D(t)$ creciera sin cota, habría una sucesión $t_n\to\infty$ con algún $m_n/t_n\in K$ y cociente de (Perdida) al menos $1/2$. En efecto se puede tomar un casi máximo en un horizonte con $D$ arbitrariamente grande y acortar el horizonte al tiempo elegido, usando la monotonía y la acotación de $D$ en compactos. Por lo tanto $D$ es acotada y hemos probado
$$
           \sup_{m/t\in K}\|(jt-rm-H^+(t,m))^+\|_4=o(\sqrt t).
 \tag{CaraSemilla}
$$

## 2. De la semilla al equilibrio

Sea $\mu_r$ la ley de equilibrio ordinaria estacionaria de (PromedioColas), con relojes futuros independientes. Para $m/t\in K$ escribimos
$$
        Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt .
$$
Es integrable y centrada. Cuando hay acceso, su parte negativa es a lo sumo la pérdida de la semilla desde $-m$ en los mismos relojes. Si falta acceso, puesto que $h_0(t)\ge h_0(0)$, está acotada por $jt+|r|m+|h_0(0)-h_{-m}(0)|$. Este mayorante tiene media $O_K(t)$ y es independiente del fallo de acceso de probabilidad exponencial. Por tanto
$$
             \sup_{m/t\in K}\mathbb E |Y_m(t)|
             =2\sup_{m/t\in K}\mathbb E Y_m(t)^-=o(\sqrt t).
 \tag{CaraEquilibrio}
$$
Aquí sólo se usaron primeros momentos de los gradientes.

Elegimos dos números $c_1<c_2$ interiores a $K$. Para cada entero $n$ grande tomamos $t=n/(c_2-c_1)$ y $m=\lfloor c_1t\rfloor$. Los avances $m$ y $m+n$ cumplen el requisito de (CaraEquilibrio). Al restar las variables con destino común, por traslación obtenemos $\mathbb E|S_n-nr|=o(\sqrt n)$, con $S_n=\sum_{l=1}^n\eta_l(0)$. Volvemos a (CaraEquilibrio) con $m=\lfloor c_1 t\rfloor$ a tiempo arbitrario grande. Sumando la diferencia espacial centrada se sigue
$$
                        \mathbb E|J_0(t)-jt|=o(\sqrt t).
$$
Esto contradice (RuidoTemporal), que da una constante inferior asintótica $\sqrt{2j/\pi}>0$.

## 3. Dualidad

Queda excluido (Cara) en toda pendiente finita. En efecto las subpendientes son positivas por [límite de colas §1](limite_colas.md) y a lo sumo uno. Si el subdiferencial tuviera longitud positiva contendría direcciones interiores, suficientes para realizar el equilibrio empleado incluso cuando su extremo superior fuese uno. Por convexidad $v$ es diferenciable con derivada continua. Si $g$ tuviera una cuerda de igualdad en $(0,1)$, en su interior compartiría un mismo apoyo, imposible por la unicidad de la dirección. El resto se sigue de (FormaUno) y de la descripción de las pendientes en [límite de colas §1](limite_colas.md). En particular los restos de los desarrollos de primer orden son localmente uniformes en sus respectivos dominios abiertos, por continuidad de las derivadas.

