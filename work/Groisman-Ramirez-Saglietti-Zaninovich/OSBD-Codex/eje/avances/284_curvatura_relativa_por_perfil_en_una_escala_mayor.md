# Curvatura relativa por perfil en una escala mayor

**14 de diciembre de 2026. Objetivo B.** Comparamos secantes de la velocidad sin conocer el valor puntual de la segunda derivada a precio fijo. En la estimación final queda separado un término que aún no se puede sumar sobre todos los radios.

## 1. Estimación de curvatura local

En las unidades de [282] sea $p$ en un compacto de precios negativos. Escribimos
$$
 D_h(p)=\frac{V_M(p+h)+V_M(p-h)-2V_M(p)}{h^2}>0 .
$$
Con constantes comunes existen $d>0$, $M_0,h_0>0$ tales que para $M\ge M_0$, $0<h\le h_0$ se cumple
$$
 \begin{aligned}
 E(M,h)&=\exp(-d\sqrt{\log(2+1/h)})
                 +\exp(-d\log M/\log\log M),\\
 \sup_{|s|\le 2h}|C_M(p+s)-C_M(p)-sD_h(p)|
          &\le C hD_h(p)\, E(M,h),\\
 \sup_{h/2\le s\le h}|\log D_s(p)-\log D_h(p)|
          &\le C E(M,h).
 \end{aligned}                                                     \tag{1}
$$
En particular para cualquier sucesión $M\to\infty,h\downarrow0$, a todo $K$ fijo uniformemente en $|u|\le K$,
$$
 \begin{aligned}
 \frac{C_M(p+uh)-C_M(p)}{hD_h(p)}&=u+O_K(E(M,h)),\\
 \frac{V_M(p+uh)-V_M(p)-uh C_M(p)}{h^2D_h(p)}
                                       &=u^2/2+O_K(E(M,h)).
 \end{aligned}                                                     \tag{2}
$$
La curvatura local $D_h(p)$ puede depender del radio. Para llegar a $D_h(p)\sim 2/|p|^3$ en toda sucesión no alcanza en principio (1).

El argumento adapta el máximo suavizado y la medida positiva de curvatura del [tomo III de densidad fija](../../avances/objetivo_2/manuscrito_forma.md), cap. 102 §§1–4, SHA-256 abreviado 1c082de9ff1a19bb, con [dictamen de la edición](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) ccadfc8c44ba228a, lectura del 14 de diciembre. Sigue abierta la auditoría integral de esa línea. La comparación se demuestra aquí desde [279], [282] y [283], sin usar el teorema de dicho capítulo ni su insumo (PerfilLibre).

## 2. Escala auxiliar y media exacta

Usamos las constantes $\alpha,\beta$ de [283, (2)] en un compacto algo mayor. Primero tomamos un parámetro $\rho$ pequeño con $h^{1/4}\le\rho$. Sean
$$
  n=\lfloor \rho^2/h^2\rfloor,\quad B=\sqrt n,\quad H=1/B,\quad
  T=n/w_H(p),\quad c'=C_M(p),\quad m=\lfloor c'T\rfloor,
                  \qquad L=\lceil\rho^{-1/4}\rceil .
$$
Así $\rho/2\le h/H\le\rho$ para $h$ suficientemente pequeño. Tomamos $z$ con $|z|\le1/4$. En la duración reducida $T$ hacia $m$ sea $A_i$ el máximo de $Z_p$ desde la fila $i$ a tiempo cero, dividido por $B$, conservando $-\infty$ en falta de acceso. Sea $S_{p+Hz}$ la entrada de ese precio en las unidades de [282], independiente del futuro. Ponemos
$$
  Q(z)=\frac{V_M(p+Hz)-V_M(p)-c' H z}{H w_H(p)},\qquad
  X(z)=\max_i\{A_i+B^{-1}S_{p+Hz}(i,0)-zi/n\}.
$$
Entonces
$$
                   Q(z)=\mathbb E X(z)+z(m-c'T)/n .                \tag{3}
$$
La media de la altura con precio $p+Hz$ anclada en cero es $TV_M(p+Hz)-(p+Hz)m$ en el destino. Al corregir por $pm-TV_M(p)$ y dividir por $B$ se obtiene (3).

Se tiene $|m-C_M(p+Hz)T|\le n+1$ y $0\le Q(z)\le1$. Por [282, (2), (4)], $\|X(z)\|_q\le C_q$ para cada $q$ fijo. Por la misma nota todo origen óptimo pertenece a $|i|\le nL$ salvo fallo de probabilidad $C_q L^{-q}$, eligiendo $L$ suficientemente grande. Las constantes son comunes en $z$ y las leyes pueden tomarse por separado para cada $z$.

## 3. Reemplazo del perfil

Para un perfil $U$ sobre $[-L,L]$ sea
$$
            F(U)=\max\{-L,\max_{|i|\le nL}(A_i+U(i/n))\}.
$$
Denotemos por $\mathcal B$ el movimiento browniano bilateral estándar anclado en cero. Suponemos para este paso que, para algún $\gamma$ entre dos constantes positivas fijas, uniforme en $|z|\le1/4$,
$$
 W_1\!\left(\mathcal L\!\left(\frac{S_{p+Hz}(nL\,\cdot,0)}{\sqrt{nL}}\right),
                          \mathcal L(\gamma\mathcal B)\right)
                             \le C\rho^{\beta+8}                    \tag{4}
$$
en $[-1,1]$, con interpolación y norma uniforme. El mismo factor $\gamma$ se usa para todos los $z$ en esa caja. Es admisible que dependa de $M,p,h,\rho$.

Entonces para $f(z)=\mathbb E F(\gamma\mathcal B-z\,\mathrm{id})$ con el browniano independiente de la losa,
$$
                 \sup_{|z|\le1/4}|Q(z)-f(z)|\le C\rho^{\beta+5}    \tag{5}
$$
si $n^{-1}\le C\rho^{\beta+5}$. En efecto al recortar y poner el piso, sólo se paga en los fallos de confinamiento o $X(z)<-L$, a lo sumo $|X(z)|+L$ en ambos casos. Por las normas y las probabilidades de §2 el costo medio es $\le C_q L^{-q}$ para cualquier orden fijo, aumentando el solicitado en §2. Pedimos uno mayor que $4(\beta+5)$. Para cambiar la entrada se acopla por (4) independientemente de los relojes futuros. La función $F$ es 1-Lipschitz y la dilatación de $[-1,1]$ a $[-L,L]$ cuesta $\sqrt L$ por cambio de escala. La media de $F$ es finita, por [282, (4)] para el máximo afín y la primera norma del supremo del browniano. Con el redondeo de (3) concluimos (5).

## 4. Relación entre secantes y control del gradiente

Descomponemos $Z=\gamma\mathcal B$ en $Z(u)=Z_0(u)+uN$, con $N=(Z(L)-Z(-L))/(2L)$. Es normal centrada de varianza $\gamma^2/(2L)=1/V$. Se tiene $\operatorname{Cov}(Z(u),N)=u/V$, luego $Z_0$ y $N$ son independientes. La función $\phi(z)=\mathbb E F(Z_0-z\,\mathrm{id})$ es convexa y $L$-Lipschitz en la recta, como media de máximos de formas afines con pendientes en $[-L,L]$. Su derivada segunda en distribuciones es una medida positiva $\mu$ de masa $\le 2L$. Por convolución,
$$
                 f''(z)=\int\sqrt{V/(2\pi)}
                          \exp(-V(z-u)^2/2)\,\mu(du).
$$
La igualdad se puede leer puntualmente por suavidad. Para $|u|\le L$, $|z|\le4\rho$, el cociente de las densidades en $z-u$ y $-u$ queda entre $\exp(\pm C L^2\rho)$. La contribución exterior cuesta $\le C L^{3/2}\exp(-d_1 L^3)$. Con $a=f''(0)\ge0$ se obtiene
$$
     \sup_{|z|\le4\rho}|f''(z)-a|
          \le C\rho^{1/2}a+C\exp(-d_2 L^3).                        \tag{6}
$$

Escribimos $\Delta_b Q=(Q(b)+Q(-b)-2Q(0))/b^2$. Para $\rho/4\le b\le\rho$,
$$
 \Delta_b Q=\frac H{w_H(p)}D_{Hb}(p)
            =\frac{\int_0^{Hb}w_u(p)\,du}{H b^2 w_H(p)}
            \ge d_3 \rho^{\beta-1}
$$
por [283, (2)] sobre la mitad superior del intervalo. Por (5) y (6), usando el promedio triangular de $f''$,
$$
                  |\Delta_b Q-a|\le C\rho^{1/2}a+C\rho^{\beta+3}.
$$
Con $\rho$ suficientemente pequeño se deduce $a\ge d_4\rho^{\beta-1}$ y $\Delta_b Q=a(1+O(\rho^{1/2}))$. Esto da la comparación logarítmica de los radios entre $h/2$ y $h$ con costo $C\rho^{1/2}$.

Para $|z|\le2\rho$ encerramos $Q'(z)$ por las dos secantes de paso $\rho^{3/2}$. Las de $f$ en la misma posición difieren de $f'(z)$ en $O(\rho^{3/2}a)$ por (6) y cambiar los valores extremos cuesta $O(\rho^{\beta+5-3/2})$ por (5), también $O(\rho^{3/2}a)$. Restando la estimación en cero y usando $Q'(0)=0$ resulta
$$
                 |Q'(z)-a z|\le C\rho^{3/2}a .
$$
Por $Q'(s/H)=(C_M(p+s)-C_M(p))/w_H(p)$ y $a=(H/w_H(p))D_h(p)(1+O(\rho^{1/2}))$ queda la primera comparación de (1) a costo $C\rho^{1/2}$.

## 5. Elección y alcance

Tomamos $\gamma=C_M(p)^{-1/2}$. Por [279, (2)] en su versión bilateral con $M_z=M/\sqrt{C_M(p+Hz)}\asymp M$ y por [283, (2)] para el cambio del coeficiente,
$$
 \begin{aligned}
 \text{miembro izquierdo de (4)}
 &\le C\left\{\exp(-d_5\log M/\log\log M)
         +\exp(-d_5\sqrt{\log(2+nL)})+H^\alpha\right\}.
 \end{aligned}
$$
En efecto con la amplitud de [279] el perfil se divide por $M_z$ y aquí por $M$, por lo que el factor en la ley es $M_z/M$. Usando $n\ge 1/h$ y $H\le\sqrt h$ en nuestro rango, elegimos
$$
 \rho=\left\{\exp(-d_6\log M/\log\log M)
            +\exp(-d_6\sqrt{\log(2+1/h)})\right\}^{1/(\beta+8)}
$$
con $0<d_6<d_5$. Se satisfacen (4), $h^{1/4}\le\rho$, $n^{-1}\le C\rho^{\beta+5}$ y las condiciones de pequeñez, para $M$ grande y $h$ pequeño. Se deduce (1) con $d=d_6/(2\beta+16)$. Para (2) se amplía el paso por un múltiplo diádico fijo que cubra $K$, se usa el segundo control de (1) una cantidad acotada de veces y se integra la estimación en la velocidad.

La demostración de §§2–4 da además el criterio siguiente. Basta (4) a una elección de $\rho$ con $h^{1/4}\le\rho$ suficientemente pequeño y $n^{-1}\le C\rho^{\beta+5}$ para reemplazar $E(M,h)$ por $\rho^{1/2}$ en (1), aunque la amplitud dependa de la escala. En particular un control de perfil con una potencia inversa suficientemente alta de $\log n$ en las escalas restantes daría un costo sumable en la comparación de radios. $\square$
