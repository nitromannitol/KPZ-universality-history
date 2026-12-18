# Revisión adversarial de [140] · Reducción del residuo a intervalos cortos

**Dictamen favorable.** La [versión examinada](140_reduccion_del_residuo_a_intervalos_cortos.md) tiene prefijo SHA256 44f81755dffc7aa2. Tomé como entradas los enunciados de [138] y [139], revisados aparte. Verifiqué sus hipótesis y reconstruí el balance a partir de [117], [126], [127], [129], [130], [134] y [136], sin invocar el teorema de [137] fuera de su rango. No encontré una brecha en (1). Es una reducción con signo en una caja determinista. Queda por estudiar la suma de las medias de las hojas y se conserva el centro $\kappa_D p(\lambda)$.

## 1. Identidades y precio de la esquina

En la raíz viable $D_I=L-L_I$ y $\delta(A,B)=D_A+D_B-D_{A\cup B}$. Al asignar cero a todos los costos en la inviabilidad, esta identidad y la de cuatro grupos siguen siendo exactas. Sean $A',B'$ los intervalos que quedan al quitar $l$ filas de cada lado de la frontera. Enumerando $A$ de izquierda a derecha y $B$ de derecha a izquierda, en la doble telescopía de [117, (2)] se obtiene
$$
 \delta(A,B)=\delta(A',B)+\delta(A,B')-\delta(A',B')
  +\sum_{\substack{i\in A\setminus A'\\j\in B\setminus B'}}
       \delta(i,j\mid (A\cap(-\infty,i))\cup(B\cap(j,\infty))).
$$
En particular los requisitos previos de cada sumando son dos intervalos deterministas exteriores al par. Ninguno de los otros tres términos conserva exigencias previas. Ésta es la condición necesaria para combinar las versiones de [138, §2] y de [136], [139]. Si se hubiera enumerado $B$ en el sentido contrario, el primer uso podría quedar sin justificación.

En la esquina, para $1\le h=j-i\le2l-1$ la multiplicidad es exactamente $\min(h,2l-h)$, incluso cuando $l=H/2$. Por [138, §2] con $\zeta=1/3$ se admiten ambos precios de [127, (1)], pues $H\le R\le\ell^{1.53}<\ell^{2-\zeta}$. Para el segundo vale $\gamma=\delta>0$ fijo. Puesto que $B_H\asymp\ell^p$, el costo en media absoluta, con la pérdida arbitraria, es a lo sumo una constante por
$$
 \ell^{-2}\sum_{h\le\ell^\delta}h+
 \ell^{p-5/2}\sum_{h\le2l}h^{2/3}
 \lesssim\ell^{-2+2\delta}+\ell^{p-5/2}l^{5/3}.
$$
La escala objetivo es $H\ell^{-2-\delta}$. Todo padre no terminal tiene $H\ge2H_0>\ell^\rho$, lo que deja una ganancia $\ell^{3\delta-\rho}=\ell^{-2\delta}$ para el primer sumando. La fórmula también sirve si falta todo el rango de las distancias grandes. Para el segundo, dividiendo por $q_H\ell^{-5/6}$, el exponente es $2x/3$ en $x\le-3\Gamma/2$ y $p+5y/3-x=-\Gamma$ en el resto. Al tomar $l=H/2$ desaparecen exactamente los otros tres sumandos. La igualdad en el umbral queda cubierta.

## 2. Hipótesis uniformes de la comparación por grupos

Si $-3\Gamma/2<x\le3\Gamma$, entonces $-3\Gamma/2<y\le3\Gamma/10$ y $y\le x$. El piso en $l$ da $l\le H/16$. Cada grupo mide $H/2$ o $H/2-l$, y el hueco vale $l$ o $2l$. Con $f$ en la mitad del hueco y $m=\lfloor l/4\rfloor$ se cumplen
$$
 H/4\le |A_1|,|B_1|\le H,\qquad m\le H/64,\qquad
 m\le f-i\le H\quad(i\in A_1),\qquad \min B_1\ge f+m+1.
$$
Las dos fronteras y bandas interiores conservan márgenes de proporción fija en la raíz por la posición de $U$. No hay dependencia de $f$ o de las exigencias respecto de los relojes. Además $1+y>1-3\Gamma/2\ge147/200$ y $1+y\le1+53/1000$. Los pisos en $l,m$ dejan $\ell^{7/10}\le m\le\ell^{6/5}$ uniformemente. Para [134] sirve $r=\lfloor m/2\rfloor$, con $f+r\le\min B_1$ y $r\le c_0M/20$ para $\ell$ grande. La holgura $H/M\le\ell^{-\theta}$ permite elegir $c_2=\theta/2$ y un exponente inferior fijo, por ejemplo $c_1=1/2$ para $r$.

Con $a_d=(\Gamma+u-y/3)/4+\theta$ y $d=s_m\ell^{-a_d}$ se cumplen $\theta\le a_d\le3\Gamma/10+\theta$ y
$$
 d\gtrsim\ell^{5/6-4\Gamma/5-\theta},\qquad
 5/6-4\Gamma/5-\theta\ge341/500>2/3 .
$$
La cota inferior de la nota es conservadora. En particular se puede tomar $0<\eta<\theta/2$ en [126, (1)], [130, §1] y [136, §1] con $\xi$ suficientemente pequeño. Para $x>0$, los topes y cargos enteros de [126, §4] con la extensión de [138, §1] satisfacen $b\lesssim\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$, pues $2p\le53/100$. Esto incluye la cota inferior después de $f+m$. Para $x\le0$ rigen los cargos cero y $b=B=\lceil\ell^\xi\rceil$ de [136], con $d/\sqrt\lambda$ creciendo como potencia. En los dos casos $m^{-2/3}$ absorbe $\ell^{-5/6}$ por $m\le\ell^{6/5}$. Todas las condiciones usadas en [138] para extender [134, (4)] se satisfacen en el dominio de [140].

## 3. Factores de los pesos y balance

Para $x>0$ se combinan [130, (9)] y [134, (4)] en su rango ampliado. Para $x\le0$ se usan [136, (1)–(2)] y [139]. En este último caso
$$
 (w_H/w_M)/q_H\le\ell^{(-x-2\tau)/3}\le1,
$$
porque $x>-3\Gamma/2>-2\tau$. El factor de [139] es por tanto $\lesssim\ell^{u/2}$ y el grupo a la izquierda satisface su condición con $C_0=1$. Si se utiliza sólo en el primer término, las cuatro contribuciones antes de normalizar son
$$
 \ell^{u/2}\frac{b s_M}{d^2}q_Hm^{-2/3},\quad
 \frac{b^2\ell^{2u}}{s_m}\left(\frac d{s_m}\right)^4,\quad
 \frac{b^2\ell^{2u}}{s_m}\frac{b s_M}{d^2},\quad
 q_H\ell^u H^{-1/3}\frac b{s_m}.
$$
En la tercera se puede descartar la mejora adicional, pues el factor es acotado. La cuarta corresponde al cobro específico de la duración. No se usa sobre ésta la mejora de los momentos ni se interpreta [134, (4)] como una reducción de la norma $\mathcal D$ para tests arbitrarios.

Divido por $q_H\ell^{-5/6-\Gamma}$. Sin las pérdidas arbitrariamente pequeñas, al sustituir $y,a_d,\tau$ obtengo los siguientes exponentes. Escribo $C_1=17\Gamma/5-2/3+7\theta/3$, $C_3=16\Gamma/5-5/6+7\theta/3$ y $C_4=6\Gamma/5-1/3$.
$$
\begin{array}{c|cc}
 & x\le0 & x\ge0\\ \hline
 1 & C_1+x/10 & C_1+x/20\\
 2 & -4\theta & -4\theta\\
 3 & C_3+4x/5 & C_3+3x/20\\
 4 & C_4+7x/15 & C_4+x/15
\end{array}
$$
Las pendientes a ambos lados de cero dan los máximos en $3\Gamma$, con la segunda fila constante. En $\Gamma=53/300$, $\theta=1/100$ los máximos primero, tercero y cuarto valen respectivamente $-97/6000$, $-991/6000$, $-43/500$. Para $\rho$ menor éstos sólo disminuyen. La segunda fila conserva margen $4\theta>0$ para cada $\rho$ fijo. Es lícito fijar primero $\rho$, luego los márgenes anteriores y después $\xi$ y las pérdidas auxiliares, reservando una parte de $\epsilon$ para la suma logarítmica. En particular no se está usando la restricción sobre $\theta$ del cierre antiguo de [137]. No se obtiene uniformidad al hacer $\rho\downarrow0$.

## 4. Suma en la raíz y transferencia

Los dos largos son potencias de dos y $H_0$ divide a $R$ para $\ell$ grande. Por telescopía
$$
 \Delta_M(U)-\sum_{Q\in\mathcal Q}\Delta_M(Q)
       =-\sum_{P\ {\rm no\ terminal}}\mathbb E\delta(A_P,B_P).
$$
En cada generación $\sum q_H=q_R$, de modo que (2) da el error de la nota tras dividir por $R$. Se cumple $0<\alpha<\tau<1$, por lo que [138, (4)] usa exactamente la misma $\Delta_M(U)$ y el mismo convenio en la inviabilidad. Como $R\asymp\ell^{1+3\Gamma}$, el error de transferencia es del mismo orden $\ell^{-11/6-\Gamma+\epsilon}=\ell^{-2-\delta+\epsilon}$. Quedan comprobados el signo y la normalización de (1), uniformemente en el compacto de pendientes y la posición determinista admisible. La demostración no traslada las leyes de las hojas a raíces de menor tamaño ni controla el valor absoluto antes de tomar las medias de los grupos separados.
