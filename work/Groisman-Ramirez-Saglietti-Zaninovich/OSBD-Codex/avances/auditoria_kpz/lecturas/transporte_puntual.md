# Transporte a lo largo de la característica y prueba puntual del perfil

**Dictamen independiente sobre [N219](potencia.md), 15 de diciembre de 2026, Santiago.** Verifiqué las dos sustituciones del §6 desde las premisas indicadas más abajo. La ruta mínima retiene la tasa $C\exp[-d(\log(2+n))^{1/5}]$ con constantes locales, eventualmente con $d$ menor. La identificación de la varianza, (IB) y los pasos de 54–55 sobreviven. Verifiqué aparte las afirmaciones de §§5 y 7–9 con sus propias premisas. No encontré una objeción sustantiva. Las tres versiones redactadas se verifican en §10, con un delimitador de fórmula pendiente de corregir en T53.16. Es una segunda lectura interna de esas implicaciones. Tomo como insumos los resultados previos que identifico en cada paso, sin repetir aquí sus pruebas desde los relojes.

| Lugar de edición en la versión revisada | Decisión y dependencia |
|---|---|
| 29.10–63 | Sustituir la primitiva y el cálculo de generador por el transporte de §1 de este informe. Conservar las definiciones de (Ventanas) y la conclusión de (Sustitución), que incluso permite borrar su tercer costo. |
| 29.65–97 | Conservar (Campo-finito) y (Perfil-promediado). Se usan en 30.38,63,100 y (Pocos) vuelve a usarse en 31.79, todo ello antes del control de las masas a distintas separaciones. |
| 52.3–37 | Conservar (Constante-contactos) y (Lista-perfil). Bastan junto con (Masas) de 17.100–106. |
| 52.39–111 y 53.4–20 | Sustituir desde (Desplazar) por §§2–3 de este informe. Ya no se necesita (Incremento-normal) en 00.61. |
| 53.22–49 y 54–55 | Se pueden conservar. En §4 verifico los cuantificadores, el error y la sumabilidad. También se puede deducir directamente la varianza en §2. |
| N210 y N219 §§5,7–9 | Refinamientos tratados en §§5–9 de este informe. La sustitución mínima no depende de N192, N201, N207 ni N210. |

En las referencias como 29.10–63 el primer número identifica el archivo de la carpeta de prueba y el resto sus líneas. En todo el informe $r$ es determinista en un compacto interior de precios con las ampliaciones fijas necesarias, $c=v'(r)\in(0,1)$, $j=v(r)\ge1$, $c$ separado de ambos extremos por 06.198–204. Las constantes se pueden tomar uniformes allí, también para sucesiones deterministas. Los tiempos de observación y las listas de filas son deterministas. La ley ordinaria $P$ usa gradientes enteros de equilibrio $\mu_r$, $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$ y relojes futuros de Poisson independientes. Las composiciones usan $H=-\infty$ sin acceso. Cuando se usa $H^+$ para el campo finito, el piso se toma antes de centrar.

## 1. Transporte simultáneo del intervalo y del test

Verifico N219.155–196 con un mismo cálculo para las dos aplicaciones. Sea $A=(a,b]\cap\mathbb Z$, $|A|\le D p$, $p$ entero positivo. Escribo $X(A)=\sum_{i\in A}(f_i-j)$, $Y(A)=\sum_{i\in A}(\eta_i-r)$. Fijo $T=p/c$, $t_k=k/c$, $q(t)=\lfloor ct\rfloor$. Defino
$$
 U_i(t)=h_{i+q(t)}(t)+r(i+q(t))-jt,\qquad Z_i(t)=U_i(t)-U_i(0).
$$
Por 19.16–26 y 22.29–52, $Z_i(t)$ es un tránsito a destino determinista y $\|Z_i(t)\|_2\le C B_T\le C p^\Theta$ para cada $i$ y $0\le t\le T$. En particular, con los dos extremos **exterior izquierdo e interior derecho** del intervalo,
$$
 Y(A+q(t),t)-Y(A,0)=Z_a(t)-Z_b(t).
$$
En cada traslado la variación espacial de $U_i$ es $r-\eta_{i+k}(t_k)$. En los tramos de movimiento exclusivamente temporal el salto es $f_{i+q(t)}(t-)$. Así
$$
 \sum_{i\in A} Z_i(T)
 =\int_0^T X(A+q(t),t)\,dt+\mathcal M_A(T)
   -\sum_{k=1}^{p}Y(A+k,t_k).
 \tag{T}
$$
Aquí $\mathcal M_A$ integra $f_l(t-)$ contra $dN_l(t)-dt$ con $l\in A+q(t)$ sobre los tramos. Se pueden usar intervalos $(t_{k-1},t_k]$ con desplazamiento $k-1$ por ausencia de anillos en esas fechas. Se incluye la traslación $k=p$ en $T$. La martingala es de cuadrado integrable, con segundo momento $|A|T E f_0^2$ por compensación y ausencia de anillos simultáneos. Sólo intervienen finitas filas y 07.88–92. Los tramos pueden visitar las mismas filas en fechas distintas.

Sea $\Phi$ invariante bajo suma de constantes en una lista finita de $U_i$, con costos Lipschitz por fila $\Lambda_i$, agrupando repeticiones. Escribo $\Phi_t=\Phi(U(t))$. La invariancia y las segundas normas de los gradientes dan $\Phi_0\in L^2$. En (T) multiplico por $\Phi_0$, medible al comienzo de la losa. La martingala aporta cero. Tras dividir por $T$, la suma de $Z_i(T)$ y el reemplazo de cada $Y(A+k,t_k)$ por $Y(A,0)$ cuestan a lo sumo $C_D p^\Theta\|\Phi_0\|_2$ por la identidad de extremos. Queda $p/T=c$.

Sólo en la integral sustituyo $\Phi_0$ por $\Phi_t$. La segunda norma del cambio es a lo sumo $Cp^\Theta\sum_i\Lambda_i$. Por (Actividad-intervalo), 28.60–81, la segunda norma de $X(A+q(t),t)$ es $\le C_{\epsilon,D}p^{1/2+\epsilon}$. Estas cotas permiten integrar las esperanzas. Las de $X(A+q(t),t)\Phi_t$ son iguales a $E[X(A,0)\Phi_0]$ por estacionariedad del equilibrio en tiempo y en espacio, pues desaparece la altura común. Se obtiene
$$
 \left|E[(X(A)-cY(A))\Phi_0]\right|
 \le C_{\epsilon,D}\left(p^\Theta\|\Phi_0\|_2+
                p^{\Theta+1/2+\epsilon}\sum_i\Lambda_i\right).
 \tag{T1}
$$
En particular no se estima la martingala contra un test elegido en $T$ ni se intercambian un supremo temporal y una norma. La uniformidad del tránsito en tiempos deterministas basta. Antes de este cálculo sólo se precisa $\Theta<1/2$ de (Reloj), sin (CU), (IB) ni comparación entre masas.

En 29.34–47 pongo $p=\ell$, $D=1$, $\Phi_0=\phi(Q)$ y $C_s(\phi)=\sum_{i_1,\dots,i_s}\|\partial_{i_1\cdots i_s}\phi\|_\infty$. Cada media aporta $\ell$ costos $1/(\ell\sqrt n)$ antes de su derivada, de modo que $\sum_i\Lambda_i\le C_1(\phi)/\sqrt n$ aun con solapamientos. Esto da los dos primeros términos de (Sustitución). En 29.89 todavía se aplica (Flujo) a un test de clase $C^2$. Tras multiplicar por $-\sqrt n/\ell$, el error terminal es $O(C_1/\ell)$ y el de segundo orden $O(C_2/\sqrt n)$ por la suma de los coeficientes de cada media. El término de primer orden conserva $\operatorname{sgn}(b-a)$ al pasar a la orientación de 29.70–71. Estos costos bastan para 29.91–97 y 30 a $\ell=\lfloor\delta n\rfloor$ con $\delta>0$ fijo. Sustituir aquí las masas aleatorias por un límite llevaría a una dependencia circular.

## 2. De (Flujo) a una identidad para las alturas puntuales

Fijo $x_i\in\mathbb Z$, $|x_i|\le Dn$, $1\le i\le m$, admitiendo repeticiones y $x_i=0$. Sean
$$
 W_i=(h_{x_i}-h_0+rx_i)/\sqrt n,\quad
 s_i=\operatorname{sgn}(x_i),\quad
 A_i=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z.
$$
Entonces $W_i=-s_iY(A_i)/\sqrt n$. Para $\phi$ de clase $C^2$ con $C_1,C_2$ finitos, (T1) con $p=n$ se aplica porque $\phi(W)$ es invariante en las alturas y $\sum_b\Lambda_b\le2 C_1(\phi)/\sqrt n$. Sustituir $E[W_i\phi(W)]$ por $-s_i E[X(A_i)\phi(W)]/(c\sqrt n)$ cuesta a lo sumo
$$
 C_{\epsilon,D}\left(n^{\Theta-1/2}\|\phi(W)\|_2+
                         n^{\Theta-1/2+\epsilon} C_1(\phi)\right).
$$

En (Flujo), 17.46–71, la lista de alturas es la de las filas distintas, incluyendo $0$ y el sitio $a$ donde se evalúa $f_a$. Para $\Phi(h)=\phi(W)$ y $d_{bk}=\mathbf1_{x_k=b}-\mathbf1_{0=b}$ se tiene
$$
 \partial_{h_b}\Phi=n^{-1/2}\sum_k d_{bk}\partial_k\phi(W),\qquad
 \sum_{b,l}\|\partial_{h_bh_l}\Phi\|_\infty\le4C_2(\phi)/n .
$$
Esto usa $\sum_b|d_{bk}|\le2$ y permite todos los cruces de coordenadas. Si $x_k=0$ se anulan ambos aportes. Sustituir la integral terminal por $f_a\Phi(h)$ cuesta en media a lo sumo
$$
 \frac{E f_0^2}{2\sqrt n}\sum_k |d_{ak}|\|\partial_k\phi\|_\infty.
$$
Tras sumar sobre $a\in A_i$ y dividir por $c\sqrt n$, el costo terminal es $O(C_1/n)$ y el del resto de (Flujo) $O_D(C_2/\sqrt n)$. Para tests lineales se admite el crecimiento por 17.71.

En $\lambda=P\otimes\#(di)\otimes du$, $u<0$, se usa el fondo sin las inserciones. Escribo $J_{ab}(F)=\operatorname{sgn}(a-b)\int I^\circ_{ab}F\,d\lambda$ para $a\ne b$ y $J_{aa}=0$. El término principal de N219.226–230 es exactamente
$$
 -\frac{s_i}{cn}\sum_k\sum_{a\in A_i}
 \left[J_{a,x_k}(\partial_k\phi(W))-J_{a,0}(\partial_k\phi(W))\right].
 \tag{F}
$$
La derivada se evalúa en el perfil ordinario del mismo ambiente que el contacto.

**Pares lejanos.** Pongo $L_n=(\log(2+n))^{1/5}$. En 52.11–37 se obtiene $M_\infty$, $\chi=2M_\infty/c$ y (Lista-perfil). Para $l=|a-b|\ge n^{4/5}$ ordeno la pareja en la integral y dejo fuera el signo original. Tanto la separación como la distancia de cualquier fila del test al menor de $a,b$ son $\le 2Dn$. Para $F=\partial_k\phi(W)$, $\sqrt n\sum_z L_z(F)\le 2\sum_h\|\partial_{kh}\phi\|_\infty$. Por tanto sustituir $J_{ab}$ por $\operatorname{sgn}(a-b)M_\infty E F$ cuesta
$$
 C_D e^{-d_D L_n}\left(\|\partial_k\phi\|_\infty+
                              \sum_h\|\partial_{kh}\phi\|_\infty\right).
$$
Para justificar el uso con $m$ variable importa 52.32–37. El enunciado de 49.12 para un número acotado de filas por sí solo no bastaría. A escala $l$ se hace la unión del control de 51.12–27 en las filas enteras de $[-l^2,l^2]$ tras trasladar la pareja. Esa ventana contiene todas las consultas para $n$ grande. El costo en el éxito es $l^{9/20}\sum L_z(F)$ y $l^{9/20}/\sqrt n\le C_D n^{-1/20}$. (Etiqueta-inicial) en 50.75–80 y (Unidad) en 17.75–98 quitan el sesgo como en 51.31–52. La cota de (Unidad) es uniforme en la longitud de cada lista finita. La suma diádica para $M_l$ y $L_l\gtrsim L_n$ completan ese paso.

**Pares cercanos.** Por cada $k$ y cada $b=x_k,0$ hay a lo sumo $2\lceil n^{4/5}\rceil$ sitios candidatos con $0<|a-b|<n^{4/5}$. (Masas) da costo $\le C\|\partial_k\phi\|_\infty$ por pareja. La diagonal cuesta cero. Después de dividir por $n$ y sumar, el costo cercano es $\le C n^{-1/5} C_1(\phi)$ y el lejano $\le C_D e^{-d_D L_n}(C_1+C_2)$. Estas son cotas absolutas, válidas incluso si la longitud completa de $A_i$ cae en la zona cercana.

**Signos y fronteras.** Para todo entero $t$, $\operatorname{sgn}(t)=|t|-|t-1|+\mathbf1_{t=0}$. Al telescopar, con $s_i=0$ en la fila anclada, resulta
$$
 \begin{aligned}
 -s_i\sum_{a\in A_i}[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
 &= |x_i|+|x_k|-|x_i-x_k|\\
 &\quad -s_i[\mathbf1_{A_i}(x_k)-\mathbf1_{A_i}(0)] .
 \end{aligned}
$$
El resto discreto tiene módulo a lo sumo uno. Por ejemplo, para $x_i<0<x_k$ la suma orientada es $-1$ aunque la covarianza límite sea cero. Omitir la fila cero en ese intervalo cambiaría la cuenta finita. En (F) la corrección total cuesta $O(C_1/n)$.

Con $\Sigma_{ik}=\chi(|x_i|+|x_k|-|x_i-x_k|)/(2n)$, eligiendo $0<\epsilon<1/2-\Theta$, todo lo anterior da
$$
 \left|E[W_i\phi(W)]-\sum_k\Sigma_{ik}E\partial_k\phi(W)\right|
 \le C_D e^{-d_D L_n}
       \left(\|\phi(W)\|_2+C_1(\phi)+C_2(\phi)\right).
 \tag{P}
$$
El lado izquierdo es cero para $x_i=0$. No queda ningún factor adicional en $m$. La matriz es la covarianza de $\sqrt\chi\,\mathcal B(x_i/n)$ para un browniano bilateral de ramas independientes. Puede ser singular.

**Prueba independiente del coeficiente.** Para $\phi(W)=W_k$ vale $\|\phi(W)\|_2\le C_D$ por 16.3–10. Sólo se compara $M_l$ con $M_\infty$. Antes de tomar ese límite se puede usar (T1) directamente con $A=(0,n]$ y $\Phi=S_n-rn=h_0-h_n-rn$. En cada $1\le a<n$ el término de contacto es $M_a+M_{n-a}$ y en $a=n$ es $M_n$. La integral terminal de esta última fila es $f_n\Phi-f_n^2/2$. De aquí
$$
 c\operatorname{Var} S_n
 =2\sum_{a=1}^{n-1}M_a+M_n+\tfrac12 E f_0^2+
          O_\epsilon(n^{1/2+\Theta+\epsilon}).
$$
Es N219.250–257 con el signo positivo del término terminal al despejar la covarianza. La cuenta usa $\|\Phi\|_2\le C\sqrt n$, $\sum_b\Lambda_b=2$ en (T1). No presupone el límite de la varianza.

## 3. Comparación gaussiana y tasa en norma uniforme

Sea $Z$ independiente de $W$, gaussiano centrado con covarianza $\Sigma$. Para $G\in C_b^3$ y $V_t=\sqrt t W+\sqrt{1-t}Z$,
$$
 \frac{d}{dt}E G(V_t)=
 \frac1{2\sqrt t}\sum_i E[W_i\partial_iG(V_t)]-
 \frac1{2\sqrt{1-t}}\sum_i E[Z_i\partial_iG(V_t)] .
$$
La derivada es integrable hasta los extremos por las primeras normas de las coordenadas y $C_1(G)$. En el primer término, dado $Z$, uso (P) con $\phi_i(w)=\partial_iG(\sqrt t w+\sqrt{1-t} Z)$. El aporte de $\Sigma$ es $\tfrac12\sum_{ik}\Sigma_{ik}E\partial_{ik}G(V_t)$ y cancela exactamente el segundo término por integración gaussiana por partes, escribiendo $Z$ como imagen lineal de normales independientes. Los tres errores llevan $1/(2\sqrt t)$, $1/2$ y $\sqrt t/2$. Al sumar e integrar,
$$
 |E G(W)-E G(Z)|\le C_D e^{-d_D L_n}
                     \big(C_1(G)+C_2(G)+C_3(G)\big).
 \tag{G}
$$

Tomo $P_0=\lceil e^{\omega L_n}\rceil$ y la malla de 53.11 en $[-D-1,D+1]$ con $m\le C_D P_0$, incluido cero y los extremos cubiertos desde afuera. En ambas leyes el costo esperado de interpolar en $[-D,D]$ es $C_D P_0^{-1/4}$ por 16.63–68 y el mismo encadenamiento gaussiano. El test acotado Lipschitz de módulo y constante uno compuesto con la interpolación es 1-Lipschitz en el supremo de las ordenadas. Se lo define en todo $\mathbb R^m$ interpolando incluso para ordenadas no ancladas. En los vectores de interés el ancla ya vale cero.

Convoluciono con el producto de densidades suaves de soporte $[-\delta,\delta]$, $\delta=P_0^{-1/2}$. El costo uniforme es $\le\delta$ por el soporte en supremo. Para una derivada de orden $k\in\{1,2,3\}$ uso un cociente incremental sobre el test y las otras $k-1$ derivadas sobre la densidad. Al pasar al límite basta la cota uniforme del cociente por uno y la suavidad de la convolución. Las normas integrales de las derivadas del producto cuestan $\le C_k\delta^{1-k}$, también para índices repetidos. Los factores sin derivar integran uno. Por tanto $C_k(G)\le C_k' m^k\delta^{1-k}$ y (G) da
$$
 d_{\rm BL}\big(\mathcal L(B_n^r),\mathcal L(\sqrt\chi\,\mathcal B)\big)_{[-D,D]}
 \le C_D\big(P_0^{-1/4}+P_0^{-1/2}+P_0^4e^{-d_D L_n}\big)
 \le C_D' e^{-d_D' L_n}
$$
si $0<4\omega<d_D$. Se recupera (Perfil-normal). En esta parte se eliminan la aproximación por ventanas, la apertura de huecos y el error acumulado por traslaciones sucesivas.

## 4. Suficiencia en 53–55

**Varianza y precios móviles.** (P) con $x_i=x_k=n$ y $\phi(W)=W_k$ da la tasa de 53.24–31 para $\operatorname{Var} S_n/n$. También sirve el truncamiento original. Por 17.100–106, $\chi=2M_\infty/c\ge j/c>0$ y está acotada localmente. En el acoplamiento ordenado de 03.20–28 la diferencia en primera norma entre los perfiles centrados a precio $r,s$ evaluados en 1 cuesta $\le2\sqrt n\,|r-s|$. Las cuartas normas son acotadas, por tanto interpolación y Cauchy–Schwarz dan costo $C(\sqrt n\,|r-s|)^{1/3}$ en la diferencia de varianzas. Con $n=\lceil |r-s|^{-1}\rceil$ se obtiene (Módulo-varianza) con exponente $1/5$ sobre el logaritmo. Así 53.42–49 vale para $r_n\to r$ por ajuste de 16, convergencia en compactos y uniformidad de momentos. La tasa a precio móvil compara con $\chi(r_n)$, y pasar a $\chi(r)$ cuesta su propio módulo.

**Ventana creciente.** Con $H=n^{-1/2}$, $w_H=v'(r+H)-v'(r-H)$, $t=n/w_H$, $r_z=r+Hz$, $m=\lfloor ct\rfloor$, $|z|\le1$, tomo la entrada ordinaria a $r_z$ independiente de la semilla como en 54.7–35. La inclinación es $-zi/n$ y $Q(z)=E X(z)+z(m-ct)/n$. Sólo se usa $|m-tv'(r_z)|\le n+1$, $B_t(r_z)\asymp\sqrt n$ por 22.21–52, y los momentos y el confinamiento de esos tránsitos con 16.3–10. El control es para cada $z$ fijo con constantes uniformes.

Para $L=\lceil e^{\alpha_0 L_n}\rceil$ y $F,f$ de 54.44–51, truncar orígenes y valores inferiores cuesta $C_p L^{-p}$ a cualquier orden. La integrabilidad de $F(-z\,{\rm id})$ también se ve condicionando en la semilla. Cada origen con acceso satisface $A_i-zi/n\le E[X(z)\mid\text{semilla}]$ al promediar la entrada centrada. Al intersectar en filas numerables y usar el piso $-L$ queda $\|F(-z\,{\rm id})\|_p\le L+\|X(z)\|_p$. La resta de ese valor permite truncar el test entre $\pm L^2$ con el mismo costo de cola. Para $L$ entero, $B_n(y)=\sqrt L\,B_{nL}(y/L)$ con la misma entrada. Condicionando en la semilla, basta la tasa de §3 en $[-1,1]$ a escala $nL$, y cambiar la varianza de un mismo browniano cuesta el módulo anterior por el piso de $\chi$. En total
$$
 \sup_{|z|\le1}|Q(z)-f(z)|
 \le C_p L^{-p}+C L^2 e^{-d_1 L_n}+C\sqrt L e^{-d_2 L_n}+1/n .
$$
Para $0<d_*<\min(d_1,d_2)/2$ y todo $0<\alpha_0<d_*/4$ esto es $O_{\alpha_0}(e^{-d_* L_n})$ tomando $p>d_*/\alpha_0$. El exponente $d_*$ se elige antes que $\alpha_0$.

**Piso y suma.** En 54.78–109 la proyección gaussiana en la pendiente entre $-L$ y $L$ tiene varianza $\chi/(2L)$ y covarianza $y\chi/(2L)$ con el valor en $y$, también en la rama negativa. La mezcla positiva resultante tiene masa $\le 2L$ y precisión $V=2L/\chi$. Para $|u|\le L$, $|z|\le z_0\le L^{-2}$, el logaritmo del cociente de densidades en $z-u,-u$ tiene módulo $\le C L^2 z_0$. En el complemento el error absoluto es $\le C L^{3/2}e^{-dL^3}$. Así el costo de la primera zona multiplica a $f''(0)$.

En 55.4–38 pongo $R=(\log(1/h))^{1/5}$, $n=\lfloor h^{-2}e^{-2b_*R}\rfloor$, $0<b_*<d_*/[2(\beta+1)]$ con $\beta$ de (Radios). Entonces $R\le L_n\le2R$ a $h$ pequeño, $z_0=h\sqrt n\asymp e^{-b_*R}$. Tomo además $\alpha_0<b_*/8$ para que $L^2z_0\le C e^{-b_*R/2}$. Para $z\in[z_0/2,z_0]$,
$$
 A_z=D_z^2Q(0)=\frac{H}{w_H}D_{Hz}^2v(r)
 \asymp\frac{w_{Hz}}{z w_H}\ge d z^{\beta-1}
$$
por integrar $w_s$ entre cero y $Hz$, usando su mitad superior y (Radios). Tras promediar $f''$ con la densidad triangular y dividir los errores aditivos por $A_z$, el del cambio de ley es $\le C\exp[(-d_*+(\beta+1)b_*)R]$ y la cola de la mezcla es menor que toda potencia de $e^{-R}$. Se obtiene $|A_z-f''(0)|\le C e^{-dR}(A_z+f''(0))$. En particular $f''(0)>0$ a $h$ pequeño. El factor $H/w_H$ y la mezcla son comunes a toda la octava.

Los logaritmos de las diferencias segundas a pasos $h/2\le s\le h$ difieren en $O(e^{-dR})$. La suma diádica desde $h$ está acotada por $C e^{-dR/2}$ al reservar media exponencial para la suma en el índice. El paso inicial fijo tiene logaritmo acotado por convexidad estricta y continuidad. Queda convergencia uniforme a una función continua estrictamente positiva, también en pasos intermedios. El telescopio de 55.55–64 identifica el límite con $v''$ al integrar entre dos precios. Sólo ahora siguen (CU) y $G''(v'(r))=-1/v''(r)$. En la versión que parte de (CU), 61.69–79 usa el mismo error de perfil y la cota absoluta $C L^2 z_0$ por la tercera derivada. Tampoco allí se requiere una tasa mayor.

## 5. Candidatas de N219 §5 sobre la marca

Tomo (Par-potencia) de N201.174–180 con el índice inicial de N201.7–11. Es una cota de la **esperanza de la variación total de los núcleos**, esencial para tests que dependen del exterior. Con $Y_n=(I_{0n},B_{0n})$, $I=I_{0n}$ y $d\nu_n=I\,d\lambda/M_n$, escribo $\pi_{n,r}=\mathcal L_{\nu_n}(Y_n)$. El dato $G_{j_0}$ usa la celda y los relojes exteriores bajo la ley marcada de 49.16–33. Promediar en las dos copias iniciales independientes da por convexidad la distancia entre las leyes marginales para $n\le n'\le2n$. Promediar sólo en la segunda para $n'=n$ da la distancia media del núcleo a $\pi_{n,r}$. Una cadena de duplicaciones con último paso comparable y la suma geométrica dan sendos errores $O(n^{-\epsilon_M})$ hasta una misma ley $\pi_r$. Para las masas se aplica N201.186–189. Se puede tomar el mismo exponente local de (Par-potencia) en estas cuentas. Uso la convención de variación total como supremo sobre eventos, incorporando el factor dos en tests con signos.

### 5.1. Desacuerdo de las entradas en un corte común

Verifico N219.104–120. Sea $\Delta=|r-s|$, $a_*=1/(2\theta)$ y $\kappa_Z$ el exponente de (Zona-potencia) de N192.19–24. Con $L=n^{\epsilon_M/\kappa_Z}$ y $T=C_*n^{a_*}L$, se tiene $LT_n\le T/2$ por 22.29–45 si $C_*$ es grande. Además $|cu|+Ln\le3T$ en ese rango porque $a_*>1$. El descarte fuera de $\mathcal D=\{-T/2\le u<0,\ |i|\le3T\}$ cuesta $O(n^{-\epsilon_M})$ en ambas masas.

El acoplamiento causal ordenado de 03.20–28 hace que el desacuerdo $E$ en algún gradiente de $[-6T,6T]$ a $-T$ dependa sólo de los relojes hasta $-T$. Por integralidad, orden y medias, $P(E)\le CT\Delta$. Para ambas pendientes se aplica N207.7–19 con un único suceso $E$, $m=n$, $U=\{t>-T\}$ y $0<\delta<a_*$, pues todas las cajas anteriores caben y el volumen es $O(T^2)$. Se usa $I\le m_i^2\mathbf1_{\{X_0>0,\ d_n>d_0\}}$ y la absorción de $m_i^2$ por el peso exponencial. El costo de $E$ dentro de $\mathcal D$ queda $\le CT\Delta+C_p n^{-p}$ en cada masa, sin factor de volumen delante de $P(E)$.

Para cada punto determinista se exigen también los cinco alcances de N219.115. Los dos destinos ordinarios y las tres filas $i-1,i,i+1$ en $u-$ tienen todos sus antecesores en el intervalo de acuerdo si los alcances hasta $-T$ son $\le2T$, con margen para los bordes. Los tres valores en $u-$ bastan para reconstruir las opciones insertadas en 09.19–33 y los dos ordinarios dan el resto del máximo. Así coinciden las parejas, también si algún acceso cruzado falta. El fallo ordinario tiene probabilidad $\le Ce^{-dT}$ y la integral con peso cuesta $\le C T^2 e^{-d'T}$ por 07.88–92 y Cauchy–Schwarz a punto fijo. La comparación de masas contra $|\psi|\le1$, incluida $\psi=1$, y el piso $M_n\ge1/2$ dan
$$
 |M_\infty(r)-M_\infty(s)|+d_{\rm TV}(\pi_r,\pi_s)
 \le C(n^{-\epsilon_M}+n^{a_*+\epsilon_M/\kappa_Z}\Delta).
$$
El exponente tras equilibrar es $\epsilon_M/(a_*+\epsilon_M/\kappa_Z+\epsilon_M)$. Es importante el margen de $T/2$ y que $E$ sea común a todos los puntos.

### 5.2. Banda original y costo del test exterior

Verifico N219.122–126. Para $j_0=\lfloor2(\log_2 n)/5\rfloor$ la losa de 44.5–14 tiene duración $s=4S=O(n^{2/5})$. Usar en $t_+$ la entrada de $t_-$ más $\lfloor sj\rfloor$ conserva cualquier test invariante. El error a fila fija tiene norma $q$ a lo sumo $C_q(1+\sqrt s)\le C_q' n^{1/5}$ por 16.3–10. Además, para $m=\lfloor cs\rfloor$, la opción $h_{w-m}(t_-)+sj-rm$ de N195.296–304 da norma $\le C_q n^{2\Theta/5}$ por 22.47–52. Si se quiere un corrimiento vertical entero se redondea la constante común con costo a lo sumo uno.

Para conservar el exponente completo del término acotado, uso (Zona-potencia) con $L=n^b$ tan grande que el descarte de edad superior y transversal sea del orden buscado. La excepción reciente $-u\le n/2$ se paga directamente. Si $I>0$, por 09.26–33,53–57 se requiere acceso de $i$ a cero y de $i+1$ a $n$. Luego $i\le0$ y se necesita alcance al menos $n-1+|i|$. Aplicando la exponencial de parámetro $\log 2$ a un Poisson de media $\le n/2$ se obtiene $2\exp[-(\log 2-1/2)n-(\log 2)|i|]$. Cauchy–Schwarz a punto fijo, suma e integración dan masa $O(e^{-d n})$. Todas las celdas restantes que tocan la ventana tienen $t_+<0$ por $t_+\le u+5S/2$. El número de celdas, el volumen y el máximo de $|t_+|$ crecen a lo sumo polinómicamente.

En cada celda determinista el cono posterior a $t_+$ es independiente de los cambios de entrada en ley ordinaria y tiene cardinal medio $1+|t_+|$. Para la fila consultada $z$ el máximo $E_{C,z}$ del error absoluto en la base del cono domina el cambio de la altura de salida a ancla común por (Caminos). Si $\Lambda=\sum_z L_z>0$, Jensen con pesos $L_z/\Lambda$ da
$$
 E_P\left(\sum_z(L_z/\Lambda) E_{C,z}\right)^q
 \le C_q n^{A+q a},\qquad a=1/5\ \text{o}\ 2\Theta/5,
$$
con $A$ fijo según la ventana. Para $\zeta>a$, el fallo del umbral $n^\zeta$ tiene probabilidad ordinaria de todo orden inverso tras unir en las celdas. Se sube $q$ después de fijar los exponentes de volumen y de cantidad de celdas. La integral marcada dentro de la ventana conserva ese control por Cauchy–Schwarz con $I\le m_i^2$. Si $\Lambda=0$ el test es constante en las alturas. El exterior usa la pertenencia de la **celda** a la lista determinista, nunca la posición oculta del punto. Este argumento evita depender del signo de los errores centrados. Da en particular $\zeta=1/4$ y, con la traslación, todo $\zeta>2\Theta/5$ en la banda original.

### 5.3. Perfil y pareja bajo la ley de área

Para verificar N219.128–149 supongo $F(y,h)$ acotado, invariante en $h$ y con los mismos costos $L_z$ para toda etiqueta. En la celda elegida se reemplaza el perfil por el calculado desde el exterior con el error de §5.2 simultáneo en $y$. Dado $G_{j_0}$, el test resultante es una función de la etiqueta con la misma cota. Se sustituye la ley condicional por $\pi_r$ a costo $O(n^{-\epsilon_M}\|F\|_\infty)$ y se deshace el cambio de perfil con el mismo control. Para $\bar F(h)=\int F(y,h)\,d\pi_r(y)$ aún queda la ley marcada del perfil. El mismo argumento para $Z_*\bar F$, $Z_*=B_{0n}/(2I)$, separa los factores en esa ley, usando $E_{\nu_n} Z_*=j/(2M_n)$ y su piso. Por (Unidad),
$$
 2M_n E_{\nu_n}(Z_*\bar F)=j E_P\bar F+O(\Lambda).
$$
Esto da (1) de N219, sin suma sobre átomos. Para $\zeta$ fuera del rango de §5.2 se usa la banda de N210.58–83 con su propio exponente $d_\zeta$. Sólo hace falta $\zeta=1/4$ aquí y en §6.

En la malla de 53.11 de $O_A(P_0)$ nodos, $P_0=\lceil n^{1/8}\rceil$, el costo total en las alturas de un test del perfil interpolado, ancla incluida, es $\le C_A P_0/\sqrt n$. El error de (1) es $O_A(n^{-d_{1/4}}+P_0 n^{-1/4})$. Para volver al perfil completo se usa $g(f)=\min(2,\|f-\mathscr I f\|_{[-A,A]})$ sobre $C_{\rm loc}$, con $\mathscr I$ la interpolación en esa malla. En la métrica de 17.117, $g/2$ tiene constante $\le 2^{\lceil A+1\rceil}$ por interpolación contractiva en el supremo y por el recorte. Por 16.68, $E_P g\le C_A P_0^{-1/4}$. (Perfil-directo) con $l=\lceil C_0\log n\rceil$ da $E_{\nu_n} g\le C_A(\log n)^3(P_0^{-1/4}+n^{-1/2}\log n)+O(n^{-1})$. Este paso no supone a priori ajuste con tasa bajo la marca. Con el exponente ordinario $e_2$ en ese compacto resulta (2) para $e<\min(e_2,d_{1/4},1/32)$, en pruebas medibles en la etiqueta y acotadas Lipschitz en el perfil. La comparación en variación total se restringe a las etiquetas.

## 6. Variante de potencia de la prueba puntual

Verifico N219.198–278. Para llegar a la comparación gaussiana ordinaria basta (Lista-amplia) de N210.48–55 con $\psi=1,\ \zeta=1/4$, que también se dedujo en §5 sin cambiar de banda. Sólo se usa la comparación para funciones de alturas. En particular, el resultado de N219.142–149 para el perfil completo bajo $\nu_n$ **puede dejarse para después**, evitando cualquier uso circular.

Sea $0<d\le \min(d_{1/4},\epsilon_M)$, $d<1$. En (F) trato toda distancia $l\ge1$ mediante (Lista-amplia) a escala $l$, incluso si el diámetro del test es grande respecto de $l$. El costo por par es
$$
 C l^{-d}\|\partial_k\phi\|_\infty+
 C l^{1/4} n^{-1/2}\sum_h\|\partial_{kh}\phi\|_\infty .
$$
Se ajustan las distancias acotadas por (Masas). Por $b$ fijo cada $l$ aparece a lo sumo dos veces y $l\le 2Dn$. Tras la división por $n$ se obtiene $C_D(n^{-d}C_1+n^{-1/4}C_2)$ porque las sumas de las dos potencias de $l$ son $O_D(n^{1-d})$ y $O_D(n^{5/4})$. El transporte y las correcciones de §2 dan para todo $0<u<\min(d,1/2-\Theta)$ el error
$$
 C_{D,u}\big[n^{-u}(\|\phi(W)\|_2+C_1(\phi))+n^{-1/4} C_2(\phi)\big]
$$
en (P), usando $\epsilon<1/2-\Theta-u$. Con $\phi(W)=W_k$ basta la tasa de masas. Así vale N219.243–249 para todo $u<\min(\epsilon_M,1/2-\Theta)$, reduciendo el exponente de suma si $\epsilon_M\ge1$.

La misma interpolación de §3 da $C_{D,u}[n^{-u}(C_1(G)+C_2(G))+n^{-1/4}C_3(G)]$ en (G). Ahora interpolo con $P_0=\lceil n^\rho\rceil$ y $0<\gamma<1/2$ en el módulo de continuidad. A orden $q$ la suma diádica que acota su media tiene términos de orden $2^{-k(1/2-\gamma-1/q)}$ por 16.68. Elijo $1/q<1/2-\gamma$. Con la misma convolución el costo total es
$$
 C_{\gamma,D,u}\left(P_0^{-\gamma}+P_0^{-1/2}
                 +P_0^{5/2} n^{-u}+P_0^4 n^{-1/4}\right).
$$
Dado $0<e<\min(d,1/2-\Theta)/6$ elijo $6e<u<\min(d,1/2-\Theta)$ y
$$
 2e<\rho<\min\{2(u-e)/5,\ (1/4-e)/4\}.
$$
El primer margen es $u>6e$ y el segundo $9e<1/4$, que vale por $\Theta>1/3$. Además $\rho<1$ y se puede tomar $e/\rho<\gamma<1/2$. Esto da la tasa $C_{D,e}n^{-e}$ del perfil en cada compacto, sin exigir (CU). En particular se pueden reemplazar N210.88–114 por esta ruta antes de recuperar la curvatura.

**Paso relativo con esa potencia.** Sea $e_2$ la tasa de perfil en $[-1,1]$ y $e_\chi>0$ la del precio obtenida en §7.1. En el cálculo de §4, con $L=\lceil n^\alpha\rceil$, el error es
$$
 C_p L^{-p}+C L^2 n^{-e_2}+C\sqrt L\, n^{-e_\chi/2}+1/n.
 \tag{R}
$$
Para $0<d_*<\min(1,e_2,e_\chi/2)/2$ y $\alpha<d_*/4$ cuesta $O_\alpha(n^{-d_*})$ a orden $p>d_*/\alpha$. Elijo $0<b_*<\min(1/4,d_*/[2(\beta+1)])$, $\alpha<b_*/8$, $n=\lfloor h^{-2+2b_*}\rfloor$. Entonces $z_0\asymp h^{b_*}$, $n\ge h^{-1}$ y $L^2 z_0=O(h^{b_*-4\alpha})$. El error aditivo dividido por $A_z$ en $z_0/2\le z\le z_0$ es $O(h^{d_*-(\beta+1)b_*})$ más una cola de todo orden. Esto verifica N210.133–148 con
$$
 e_4=\min(d_*-(\beta+1)b_*, b_*-4\alpha)>0.
$$
La suma diádica da $\|D_h^2v-v''\|_\infty\le C h^{e_4}$ y el mismo piso por logaritmos de §4. El uso de $w_H\asymp H$ se habilita tras esta identificación.

## 7. Candidatas de N219 §7 sobre regularidad

### 7.1. Varianza

Para N219.282–300, el test $\cos f(1)$ de costo y módulo a lo sumo uno da error $O(n^{-e_2}+\sqrt n\,\Delta)$ entre los valores $e^{-\chi/2}$ al comparar precios por el acoplamiento ordenado de §4. La inversa tiene derivada uniformemente acotada en el rango por la cota superior de $\chi$. Con $n=\lceil\Delta^{-1/(e_2+1/2)}\rceil$ resulta el exponente $2e_2/(1+2e_2)$ sin usar aún el segundo orden de $v$. Para la varianza a tamaño finito, truncar el cuadrado a $U^2$ cuesta $O(n^{-e_2}U^2+U^{2-p})$ por momentos de orden $p>2$. Con $U=n^{e_2/p}$ se conserva todo exponente menor que $e_2$ al aumentar $p$.

Con la cota de covarianza de §6 y exponente $u$, se truncan los dos cuadrados ordinarios a $U^2$ para compararlos entre sí. La constante Lipschitz es $2U$. Se paga $C_u n^{-u}+C U\sqrt n\Delta+C_p U^{2-p}$. Si $U=n^\xi$, $p>2+u/\xi$, $n=\lceil\Delta^{-1/(u+1/2+\xi)}\rceil$, resulta $O(\Delta^{u/(u+1/2+\xi)})$. Elegir $\xi>0$ suficientemente pequeño admite cualquier $e_\chi<2u/(1+2u)$. Se puede pedir $e_\chi>2e$ para los $e$ de §6 tomando $u>6e$.

### 7.2. La primera tasa uniforme de diferencias segundas

Verifico N219.302–308. Sea $\lambda=v''$ y $\|D_h^2v-\lambda\|_\infty=O(h^\gamma)$ en un compacto ampliado, $0<\gamma<1$. En $4D_{2h}^2v(r)=D_h^2v(r+h)+2D_h^2v(r)+D_h^2v(r-h)$, reemplazar cada cociente por $\lambda$ a su propio centro da una segunda diferencia sin normalizar $O(h^\gamma)$. Para $\Delta_h f(r)=f(r+h)-f(r)$, esto también acota $\Delta_h^2\lambda(r)$ por traslado del centro. Itero $2\Delta_h=\Delta_{2h}-\Delta_h^2$ hasta un paso fijo salvo factor dos dentro del margen. El término final cuesta $O(h)$ y los otros suman $O(h^\gamma)\sum_{j\ge0}2^{-j(1-\gamma)}$. Así $\lambda$ conserva $\gamma$, en particular $\gamma=e_4$. Para $G''$ se usa la inversa localmente Lipschitz de $v'$ y el piso de $v''$.

### 7.3. Diferencias de orden superior

N219.310–351 usa el piso y el techo obtenidos por la primera comparación relativa. Dado $0<\gamma<\min(1,2e_2,e_\chi)$, elijo $\gamma/2<d_0<\min(1,e_2,e_\chi/2)$. Basta en (R) $2\alpha<e_2-d_0$, $\alpha/2<e_\chi/2-d_0$, $p>d_0/\alpha$ para obtener $O(n^{-d_0})$. La flexibilidad de $d_0$ procede de recalcular la suma (R). Por 54.78–96 y $V\asymp L$, derivar $m-2$ veces la densidad gaussiana cuesta $\le C_m V^{(m-1)/2}$ en supremo y la masa es $\le2L$. Se sigue $\|f^{(m)}\|_\infty\le C_m L^{(m+1)/2}$.

Tomo $b>0$ pequeño con $(2+2d_0)(1-b)>2+\gamma$, después $m\ge4$ suficientemente grande para que $2(1-b)+bm>2+\gamma$, y por último reduzco $\alpha>0$ para tener aún $2(1-b)+bm-\alpha(1-b)(m+1)>2+\gamma$. Con $n=\lfloor h^{-2+2b}\rfloor$, $H=n^{-1/2}$, $z=h/H$, todos los puntos $kz$, $0\le k\le m$, quedan en $[0,1]$ a $h$ pequeño. Se usa **la misma** función $f$ al centro $r$ y tamaño $n$ en esos puntos. La parte afín desaparece y
$$
 |\Delta_h^m v(r)|=H w_H |\Delta_z^m Q(0)|
 \le C_m H^2(n^{-d_0}+z^m L^{(m+1)/2})=O(h^{2+\gamma}).
$$
Se pagó $2^m$ veces el error uniforme y se integró la derivada $m$ veces. Los dos exponentes de $h$ son exactamente los de las dos restricciones estrictas anteriores.

Para $E_h f(r)=f(r+h)$, la identidad
$$
 \Delta_{2h}^j=2^j\Delta_h^j+
        P_j(E_h)\Delta_h^{j+1},\qquad P_j(X)=\frac{(1+X)^j-2^j}{X-1}
$$
se verifica por factorización. Al despejar e iterar desde una cota de orden $j+1$, el término final a radio fijo cuesta $O(h^j)$ y los otros $O(h^{2+\gamma})\sum_{k\ge0}2^{-k(j-2-\gamma)}$ para $j\ge3$. Se reserva margen en el compacto para las finitísimas traslaciones de cada descenso, tomando el radio final pequeño según $m$. Se llega a los órdenes cuatro y tres. Verifiqué las identidades
$$
 4h^2(D_{2h}^2v-D_h^2v)(r)=\Delta_h^4v(r-2h),\qquad
 h^2\Delta_h(D_h^2v)(r)=\Delta_h^3v(r-h).
$$
La primera se suma hacia pasos menores hasta $v''$ y la segunda compara centros. Queda (11) de N219, incluida la regularidad de $G''$ por reciprocidad. La cota de orden alto se usa después de deducir (CU). Por sí sola no fuerza curvatura estrictamente positiva.

## 8. Equilibrio con entrada browniana a duración física finita

Verifico N219.353–416 después de establecer los exponentes $e_2,e_\chi,\gamma$ del perfil en $[-1,1]$, de $\chi$ y de $v''$. Uso las unidades de 74.5–10, $\chi\tau/\sigma^2=2$, $\tau^2=2\sigma v''$. Fijo $|u|\le1$, $N_S=\tau S^{2/3}$, $x_i=i/N_S$, $y_j=(j-cS)/N_S$ y $r'=r-2u\sigma/(\tau S^{1/3})$. Aquí $j$ designa la fila de salida. El operador $\mathcal T_S$ de N219.360–365 maximiza sobre los orígenes discretos con acceso y luego interpola linealmente en las salidas. La entrada de equilibrio $F_S$ a $r'$ está anclada en la fila cero e independiente de la losa. El browniano bilateral $\beta$ tiene varianza 2 por unidad y es independiente de los relojes.

**Cambio de entrada.** En $[-L,L]$, $L\ge1$, con $m=\lceil L N_S\rceil$,
$$
 F_S(x)-2ux=\frac{\sqrt m}{\sigma S^{1/3}}\,
                       B_m^{r'}(N_S x/m).
$$
La igualdad incluye las interpolaciones porque los nodos se corresponden exactamente. El primer cambio a browniano cuesta $C\sqrt L\,m^{-e_2}$ en distancia acotada Lipschitz. La varianza resultante por unidad es $\chi(r')\tau/\sigma^2$ por escala browniana, con los factores $m$ cancelados. Cambiar a varianza 2 usando un mismo browniano cuesta $C\sqrt L S^{-e_\chi/3}$. Así se obtiene (13) para cualquier $L$ y también contra tests de esas mismas cotas elegidos por la semilla futura independiente.

**Control simultáneo de orígenes y niveles.** El signo se verifica en
$$
 2u x_i+\frac{\mathcal H_r(i,0;j,S)}{\sigma S^{1/3}}
 =\frac{\mathcal H_{r'}(i,0;j,S)}{\sigma S^{1/3}}+
        \frac{S[v(r')-v(r)]-(r'-r)j}{\sigma S^{1/3}} .
$$
Para $|y_j|\le D+1$ el término determinista es acotado por Taylor y $|j-Sv'(r')|\le C_D S^{2/3}$ por (CU). Uso 24.3–19 con el peso de **llegada** al precio $r'$, duración completa y eje de velocidad $v'(r')$, y 61.5–11. La oscilación transversal en las unidades propias domina $d|x_i|-C_D$. Se obtiene simultáneamente para todos los caminos hacia esas filas un techo normalizado $C_D V-d|x_i|$, con $V\ge1$ de todos los momentos. En cada salida, sumar (Todos-tramos) y (Conexión) en el camino de esta última da origen de módulo $\le C_D V$ y piso de premio $\ge-C_D V$. Se selecciona el otro extremo libremente y se preserva el acceso.

Para $U=F_S-2u\,{\rm id}$ o $\beta$, $Z=\sup_x|U(x)|/(1+|x|)^{3/4}$ tiene todos los momentos de manera uniforme, por 16.3–10 en ambos semiejes y suma diádica de $C_p 2^{k(1/2-3/4)}$. El techo con la entrada incluida es $\le C_D'(1+V+Z^4)-d|x_i|/2$. El piso cuesta $C_D V+Z(1+C_D V)^{3/4}$ en módulo. Por tanto las dos salidas completas y los radios de todos sus ganadores en esos destinos tienen momentos de todo orden, uniformes en $S,r,u$. La simultaneidad de 24 evita pagar el número de filas de salida.

**Comparación y nivel.** A orígenes restringidos por $|x_i|\le L$ se asigna cero en una fila sin acceso desde la ventana. Dada la semilla, el operador resultante es 1-Lipschitz en el supremo, incluso tras interpolar. Con probabilidad de fallo $\le C_{D,p} L^{-p}$ cada salida completa coincide con la restringida en el compacto. Así el costo en distancia acotada Lipschitz es
$$
 C_{D,p} L^{-p}+ C\sqrt L (S^{-2e_2/3}+S^{-e_\chi/3}).
$$
Reanclar cuesta un factor a lo sumo dos. Para las medias, el recorte de la evaluación en cero a $\pm U_0$, $U_0\ge1$, multiplica el costo por $U_0$ y añade $O_p(U_0^{1-p})$ usando las salidas completas. Para $\lambda_*<\min(2e_2,e_\chi,\gamma,1)/3$ fijo positivo, tomo $L=U_0=S^\alpha$, $3\alpha/2+\lambda_*<\min(2e_2,e_\chi)/3$, y $p$ con $\alpha(p-1)>\lambda_*$. Los errores son $O_D(S^{-\lambda_*})$.

Por estacionariedad a la salida, la salida de $F_S$ reanclada en cero tiene la ley de $F_S(y+\delta_S)-F_S(\delta_S)$, $\delta_S=\{cS\}/N_S$. El signo positivo sale de $y_j+\delta_S=(j-\lfloor cS\rfloor)/N_S$. Aplicar (13) a radio fijo y trasladar los incrementos brownianos da la segunda línea de (12). Para la media de salida en cero, la interpolación de las dos filas vecinas evalúa exactamente la expresión afín en $j$ en $j=cS$. Resulta
$$
 \frac{S[v(r')-v(r)-c(r'-r)]}{\sigma S^{1/3}}
 =\frac{2\sigma v''(r)}{\tau^2}u^2+O(S^{-\gamma/3})
 =u^2+O(S^{-\gamma/3}).
$$
El uso de la fila inferior añade $O(S^{-2/3})$. Esto verifica las dos líneas de (12) para el ensayo con $\beta+2u\,{\rm id}$. Para pasar a (Est) en una sección subsecuencial se toma $S=Td$ a $d>0$ fijo, con ese browniano independiente de todo el campo. En cada lista finita se recortan los orígenes, se usa la convergencia local con acceso de 26 y 61, y después se quita la restricción por los momentos anteriores y el crecimiento parabólico límite de 74.28–43. La interpolación de las salidas mezcla dos puntos que tienden al mismo destino. Las medias pasan por integrabilidad uniforme. Se obtiene la propiedad exigida en 70.22–26. (12) cuantifica el ensayo de equilibrio, sin estimar la distancia del campo al paisaje.

## 9. Tubos para OSBD por el operador restringido

Verifico N219.418–462 desde las cotas de caminos y la compacidad de 24, 26, 61 y 74. Sólo se requieren las unidades bilaterales de 61, los parámetros acotados con sus inversas y (Par) para el límite. La prueba de (Tubos) en 70.27–32 no necesita aquí las potencias de §§5–8.

**Localización por destino.** Para $y\in\mathbb R$ determinista tomo $j=\lfloor cS+N_S y\rfloor$ y $X_{S,y}=(\mathcal T_S\beta)(y_j)-\beta(y)$. Reanclar en $y$, aunque la salida se lea en $y_j$, es lo que permite usar incrementos de la entrada en el intervalo pedido. Uso 24 con eje $N_S y+cw$ y peso de llegada. La desviación final en unidades $R_S$ es $\le 1/R_S$. Para $R(\pi)=\sup_{0\le w\le S}|(i(w)-cw)/N_S-y|$ incluidas las dos caras de una marca, la oscilación en unidades propias es $\ge (N_S/R_S)R(\pi)-1/R_S$. Así cada camino tiene premio centrado normalizado $\le C V-dR(\pi)$ y hay uno de premio $\ge-C V$ y radio $\le C V$ por adición de los dos controles. Los momentos de $V$ son uniformes en un eje fijado de antemano.

Con $Z_y=\sup_x|\beta(x)-\beta(y)|/(1+|x-y|)^{3/4}$ se repite la absorción de §8. Por incrementos estacionarios sus momentos son uniformes en $y$. Se obtiene (14) por destino a todo orden, incluidos los radios de todos los ganadores. La existencia del máximo físico se sigue también del cono finito. La probabilidad se estima por centro, sin unión sobre la lista ni supremo simultáneo sobre $y$.

**Auxiliares y límite.** Para $D\ge1$ la bola de aplicaciones 1-Lipschitz de $C[-D,D]$ a $[-D,D]$ se representa por sus valores en una parte densa numerable. Las desigualdades entre pares son cerradas y toda aplicación en esa parte que las respete se extiende unívocamente por continuidad. El espacio es compacto metrizable en esa representación. La evaluación conjunta es continua, aproximando el argumento límite por un elemento denso y usando el control Lipschitz uniforme a los dos lados.

La aplicación recortada de N219.445–452 se determina por las marcas en el recinto determinista $|(i-cw)/N_S-y|\le D$, $0<w\le S$. Un salto permitido debe tener ambas caras dentro. Toda marca cobrada pertenece a la fila posterior y las permanencias sólo consultan la fila seguida. La verificación entre marcas usa la evolución afín de cada coordenada transversal sin saltos. Hay finitas filas en el recinto y finitas marcas casi seguramente. El máximo es, para el argumento $f$, un máximo de evaluaciones $f(i(0)/N_S-y)$ más constantes, seguido de proyección a $[-D,D]$. A familia vacía se asigna cero. Se obtienen medibilidad y constante Lipschitz uno. Dos grupos de centros separados por más de $2D$ usan conjuntos disjuntos de marcas, aun si una misma fila interviene en intervalos temporales disjuntos. Esto da independencia conjunta de los grupos.

Construyo el campo y todos los auxiliares independientemente de $\beta$. En $f_y(w)=\beta(y+w)-\beta(y)$ hay igualdad con $X_{S,y}$ si el valor está en $[-D,D]$ y al menos un ganador permanece dentro. El complemento cuesta $\le C_p D^{-p}$ por (14). Para cada $D$ y lista finita extraigo conjuntamente la sección interpolada, las aplicaciones y el browniano. El ajuste se sigue de los marginales y la compacidad anterior. La independencia de los grupos y la del browniano pasan a la ley límite por convergencia de productos finitos. La evaluación pasa por continuidad conjunta.

Para incluir $X_{S,y}$ en esa convergencia restrinjo primero a $|x_i-y|\le L$, $L$ fijo. En ese compacto el acceso simultáneo y el error en probabilidad entre crudo e interpolado de 26.12–29,59–67 y 61.50–67 permiten reemplazar el máximo discreto por el continuo de la sección límite. La malla se hace densa y $y_j\to y$. Las restricciones se quitan por (14) en la aproximación y por (Par) con el crecimiento browniano del lado límite. Esto vale conjuntamente con los auxiliares, pues sólo se acotan probabilidades marginales de error. La unión en una lista fija en este argumento de convergencia no altera la cota de fallo para cada destino.

En el abierto de discrepancia de dos números reales, Portmanteau da
$$
 P\{\xi_y(f_y)\ne B\beta(y)-\beta(y)\}
 \le\liminf P\{\xi_{S,y}(f_y)\ne X_{S,y}\}\le C_p D^{-p}.
$$
El mismo acoplamiento sirve para todo orden $p$ porque las variables aproximantes y el evento son los mismos. Se satisface 70.27–32 con constantes uniformes por destino, tomando $d$ fijo antes del límite. La identificación de secciones completas de (Copias) y la construcción para la referencia de 75 siguen siendo cuestiones distintas.

## 10. Comprobación de las tres versiones candidatas ya redactadas

Comparé los archivos de [revisadas/transporte](../revisadas/transporte/) con las fórmulas anteriores y con el texto de sus descendientes en las versiones de la tabla. T29, T52 y T53 son identificadores de este informe para esas tres copias. Están fechadas por la modificación de sus bytes en Santiago.

- **T29.12–35.** (Transporte) es (T1) con $p=\ell=|A|$. La referencia a (Cruda) en L26 basta a $t<1$ porque $q(t)=0$. La suma en L28–29 incluye el desplazamiento final, y L33 usa el extremo $a$ y el $b$ con el orden correcto. En L35 la segunda norma de la diferencia no requiere independencia entre $X$ y el cambio de test. Las posiciones y los costos que varían con $\ell$ se entienden deterministas. En L39–54 se retiran las segundas derivadas del transporte y en L66–80 subsiste su costo $n^{-1/2} C_2$ debido a (Flujo). L82–88 permite mantener 30 sin cambios.
- **T52.3–37,39–82.** Se preservan la tasa y el rango de (Lista-perfil) de N144. En L55–57 la aplicación de T29 usa $\ell=|x_i|$ para $x_i\ne0$. Los dos exponentes de $\ell$ en T29 son positivos, por lo que se mayoran por los correspondientes de $An$ **antes** de dividir por $\sqrt n$. Esto da el costo escrito también para $|x_i|=1$. En L60–72 se incluyen la fila de derivación y el ancla, se ordena sólo la pareja de $I^\circ$, y la suma de costos es la de §2. El conteo $2n^{4/5}+1$ admite los redondeos. La corrección exacta de L74–82 cubre la frontera en cero y la diagonal. En L84–97 la nueva (Lista-normal) es (G). Cambia el significado de ese rótulo respecto de N144.104–111 y se aplica a valores anclados.
- **T53.4–19,21–47.** El argumento de interpolación en §3 coincide con L11–19, donde $4\omega<d_A/2$ es suficiente. L23–29 aplica la identidad a un test lineal, permitido por T29 y por 17.71. El módulo y la identificación a precios móviles de L31–47 son los de §4. Las remisiones a este texto desde 54–55 siguen siendo válidas.
- **Corrección tipográfica pendiente en T53.16.** El delimitador de apertura del costo total tiene un solo signo de dólar. Debe tener dos como el de cierre en L18. En los bytes revisados hay nueve líneas de doble delimitador y una de delimitador simple aislado. Este defecto afecta la transcripción de la fórmula, cuyo contenido es correcto. No edité las copias.
- **Interfaces.** Durante la lectura se sustituyó N002, preservado como N223, por N229. Las hipótesis (Est) y (Tubos) en L22–32 son idénticas. La deducción de (Adj) pertenece a otro tramo. Ninguna de las dos verificaciones en §§8–9 la usa.

## 11. Fuentes y alcance

Recalculé SHA-256 sobre los archivos consultados y cotejé las claves N con [VERSIONES.tsv](../VERSIONES.tsv). Las fechas locales son de modificación en Santiago, UTC−03. Las filas de prueba identifican la versión previa a las sustituciones, salvo N229 indicado arriba. Las tres copias de transporte se identifican separadamente por sus hashes. Las referencias a los otros informes delimitan las premisas y las variantes contrastadas. La revisión de las implicaciones de N219 se hizo por los cálculos anteriores.

| Clave | Fuente | Líneas | Modificación local | SHA-256 |
|---|---|---|---|---|
| N219 | [lecturas/potencia.md](../lecturas/potencia.md) | 7–58, 78–100, 102–149, 151–278, 280–351, 353–416, 418–462 | 2026-12-15 00:53:28 | `b6560cef93dbce3ffe88d5ed529fa0e722f5525641dece4b10a35bac734fc897` |
| T29 | [revisadas/transporte/29_ventanas.md](../revisadas/transporte/29_ventanas.md) | 3–35, 37–54, 56–88 | 2026-12-15 01:01:03 | `586c2bdbb31fa5e784896e4821c69d3d7139b1257d5dffab0931f703c05807a6` |
| T52 | [revisadas/transporte/52_abrir.md](../revisadas/transporte/52_abrir.md) | 3–37, 39–82, 84–97 | 2026-12-15 01:01:04 | `b3626567b95cd8b04b28c4ac01cbd20ce83b3ebe32358d824353cc35b495ba9e` |
| T53 | [revisadas/transporte/53_browniano.md](../revisadas/transporte/53_browniano.md) | 4–19, 21–47 | 2026-12-15 01:01:04 | `63f8ed3f8205fbc72d5485a1e7b4f1ace78aeb3281dd986329b60a5ed4aef748` |
| N007 | [prueba/75_tubos.md](../prueba/75_tubos.md) | 3–5, 44–72 | 2026-12-14 18:24:02 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 5–22 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 5–28 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N031 | [prueba/07_encaje.md](../prueba/07_encaje.md) | 88–92 | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [prueba/08_umbral.md](../prueba/08_umbral.md) | 51–55 | 2026-12-14 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | [prueba/09_intercambio.md](../prueba/09_intercambio.md) | 19–33, 53–57 | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 3–10, 45–49, 63–68 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N058 | [prueba/15_aristas.md](../prueba/15_aristas.md) | 171–186 | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 3–18, 46–71, 75–112, 115–133 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N063 | [prueba/19_replicas.md](../prueba/19_replicas.md) | 16–26, 100–109 | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 5–26, 29–52 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 3–19, 31–40, 64–67 | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N082 | [prueba/28_mezcla.md](../prueba/28_mezcla.md) | 7–23, 60–81 | 2026-12-14 21:00:53 | `820a8767ba9f34c10ce692dc72b817eb2f07a5e945c97fd4a0cb5d28859f52e7` |
| N086 | [prueba/29_ventanas.md](../prueba/29_ventanas.md) | 3–30, 32–63, 65–97 | 2026-12-14 21:08:21 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| N087 | [prueba/30_maximos.md](../prueba/30_maximos.md) | 3–13, 34–69, 98–120 | 2026-12-14 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
| N090 | [prueba/31_positivos.md](../prueba/31_positivos.md) | 70–83 | 2026-12-14 21:16:09 | `655732728d093296a093e396145badc4f9f2683f93999b1d576c6581c9a46f96` |
| N111 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 3–19, 53–71 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N129 | [prueba/44_datos.md](../prueba/44_datos.md) | 3–18, 36–41 | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N143 | [prueba/51_factorizar.md](../prueba/51_factorizar.md) | 4–52 | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| N144 | [prueba/52_abrir.md](../prueba/52_abrir.md) | 3–37, 39–111 | 2026-12-14 22:30:17 | `da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3` |
| N145 | [prueba/53_browniano.md](../prueba/53_browniano.md) | 4–20, 22–49 | 2026-12-14 22:30:50 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| N148 | [prueba/50_acoplar.md](../prueba/50_acoplar.md) | 38–80 | 2026-12-14 22:32:02 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N149 | [prueba/54_curvatura.md](../prueba/54_curvatura.md) | 3–35, 38–73, 76–109 | 2026-12-14 22:34:49 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| N151 | [prueba/55_cocientes.md](../prueba/55_cocientes.md) | 4–38, 41–83 | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N156 | [prueba/74_osbd.md](../prueba/74_osbd.md) | 5–26, 28–43, 45–75 | 2026-12-14 22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| N168 | [prueba/61_conversion.md](../prueba/61_conversion.md) | 5–35, 37–67, 69–79 | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| N173 | [prueba/06_velocidad.md](../prueba/06_velocidad.md) | 198–204 | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N181 | [prueba/26_cuatro.md](../prueba/26_cuatro.md) | 3–29, 54–67 | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N192 | [alternativas/tres_filas.md](../alternativas/tres_filas.md) | 5–24, 124–136 | 2026-12-14 23:53:32 | `ac5fcbeaf2b047af25ba6d3110380ff0242691e9b9e8e3bcbc4d32bf656de8c1` |
| N195 | [lecturas/integral_factorizar.md](../lecturas/integral_factorizar.md) | 282–315 | 2026-12-15 00:02:59 | `0868097f2fb702d4b7ba3d719c50dd310e7715c40f90496c58a693d6d640ce6c` |
| N199 | [prueba/49_masas.md](../prueba/49_masas.md) | 3–33, 74–79 | 2026-12-15 00:08:28 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| N201 | [alternativas/continuar.md](../alternativas/continuar.md) | 5–21, 165–206 | 2026-12-15 00:19:14 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
| N207 | [alternativas/masa_local.md](../alternativas/masa_local.md) | 5–19, 169–189 | 2026-12-15 00:31:04 | `eb5cfed1d42cc0d09e7d23b0d9518ed647cf662b7589625a2cea97d3b139dbf1` |
| N208 | [prueba/00_introduccion.md](../prueba/00_introduccion.md) | 59–65 | 2026-12-15 00:30:55 | `877a6487de7f35a16a1a7cd3aa48991c0d3d0f97a52e90ce497234c4f5cca579` |
| N210 | [alternativas/potencia.md](../alternativas/potencia.md) | 5–43, 46–83, 86–114, 116–148 | 2026-12-15 00:35:29 | `9628c4d46efd67f90f55fe29265f57d2a3c397c7006cf34d071df803dc560dee` |
| N211 | [lecturas/continuar.md](../lecturas/continuar.md) | 3–7, 125–163 | 2026-12-15 00:37:08 | `91194eb30717138f137f532239d6b2668bc097303022ed3d43994994c66c68bd` |
| N223 | [revisadas/70_interfaces_v1.md](../revisadas/70_interfaces_v1.md) | 5–32, 44–55 | 2026-12-14 18:03:43 | `1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b` |
| N229 | [prueba/70_interfaces.md](../prueba/70_interfaces.md) | 5–32, 42–53 | 2026-12-15 00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
