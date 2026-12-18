# Dos signos espaciales por entrada desde una fila

**14 de diciembre de 2026. Objetivo B.** Damos una cota difusiva con pérdidas logarítmicas para el perfil a cualquier distancia. Para forzar que el camino óptimo entre desde la izquierda basta comparar la corriente con la parte superior de las sumas espaciales a un precio doble. Así no se precisa primero una cota de la cola negativa de los gradientes a órdenes crecientes.

## 1. Resultado

Usamos [269, (1)] y sus convenciones. Ponemos $S_n=h_0(0)-h_n(0)$, $S_0=0$. Para $M=c^{-1/2}$ suficientemente grande, $n\ge1$ entero sin tope y $q\ge2$, en la ley ordinaria,
$$
  \boxed{\displaystyle
       \left\|\max_{0\le l\le n}|S_l-rl|\right\|_q
                 \le C M^2\sqrt n\,(q+\log(2+M+n))^{12}.}           \tag{1}
$$
Usaremos además la siguiente localización. Para $x\ge1$ definimos
$$
       L=x+\log(2+M+n),\qquad
       T=\lceil C_0 M^2(n+M^2 L^{12})\rceil .                       \tag{2}
$$
Salvo probabilidad $\le C e^{-x}$, todo óptimo hacia $(n,0)$ desde el corte $-T$ parte en una fila estrictamente negativa. La afirmación es relativa al perfil ordinario aleatorio en ese corte, con sus relojes posteriores independientes. No se pide una localización simultánea para tiempos de origen arbitrarios.

Usamos la idea de (Entrada) del capítulo 11 de la auditoría de densidad fija, `11_momentos.md` en [269, §1], con el dictamen allí citado. Cambiamos la prueba de localización previa, los tiempos y el control del costo de los fallos. No se usa un encaje de los precios a distancias arbitrariamente chicas, ni un equivalente de $\chi$.

## 2. Una cota unilateral

Con $B$ fijo tan grande como se quiera, excepto por probabilidad $\le C_B e^{-B L}$ se tiene
$$
                     S_n-rn\le C_B M^2\sqrt n\, L^6.               \tag{3}
$$
Por (2) de [269] podemos pedir $\max_{1\le i\le n}\eta_i^+\le C_B L$. Si $n\le C_1 M^2 L$ esto da $S_n-rn\le n(C_B L+2M)$, suficiente con $C_1=C_1(B)$ fijo. Suponemos ahora $n>C_1 M^2 L$. Sea $t=n/c=M^2 n$. La comparación de semilla desde $(0,-t)$ da, en acceso,
$$
           S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
$$
Por [269, (1)] y Markov a orden $\lceil (B+2)L\rceil$, la corriente centrada tiene módulo $\le C_B\sqrt t L^6$ salvo la probabilidad admitida. En [223, (3)] tomamos $z=(B+2)L$ y el recorte $p\le C_B\sqrt{t L}$. Para $C_1$ grande se admite $z$ y se tiene $p\le n/2$. Por tanto $(n-p/2)/(t-p)\in[c/2,2c]$ y un módulo Lipschitz de $G$ allí es $CM$ por [208, (3)–(4)]. Con la probabilidad indicada hay acceso y el término de semilla es $\le C_B M\sqrt{tL}$. Esto prueba (3). Vale asimismo en cualquier corte determinista por estacionariedad.

En todo precio $z\in\{r,2r\}$, $v(z)\le2$. Para el máximo afín $W_u^{(n)}(z)$ desde el corte $-u$ hacia $(n,0)$ con precio $z$ por avance, (1) de [267] por Chernoff implica, para $u>0$,
$$
        \Pr\{W_u^{(n)}(z)-u v(z)>C_B(\sqrt{uL}+L)\}
                                              \le e^{-B L}.         \tag{4}
$$
Basta acotar el exponente centrado por $C u\alpha^2$ para $0<\alpha\le1$ y tomar $\alpha=\min(1,\sqrt{L/u})$.

## 3. Forzar la entrada sin usar el signo opuesto

Por [208, (4)–(5)] para $M$ grande,
$$
                  j-v(2r)\ge 1/(3M),\qquad |r|\le 2M .
$$
Tomamos $B=100$ en §2. Con $C_0\ge1$ fijo tenemos $\log(2+M+T)\le C L$ para $M$ grande según $C_0$, con $C$ absoluto, pues entonces $C_0\le M$. En particular podemos pedir las siguientes cotas con constantes independientes de $C_0$ y probabilidad de fallo total $\le C e^{-4L}$.

* En el corte $-T$, para todo $0\le l\le n$ se cumple $h_{n-l}(-T)-h_n(-T)\le rl+C M^2\sqrt n L^6$. Se aplica (3) sustituyendo $x$ por $L-\log(2+M+l)$.
* $h_n(0)-h_n(-T)\ge j T-C\sqrt T L^6$ y para $0\le m\le T$ entero, $|h_0(0)-h_0(-m)-jm|\le C\sqrt T L^6$, por [269, (1)] y Markov al orden $\lceil 100 L\rceil$.
* Se cumple (4) como cota superior del exceso a $2r$ en $T$ y a $r$ en cada $1\le m\le T$ entero.

En las uniones basta $T\le C\exp(18L)$, inmediato de (2) y $C_0\le M$. Si algún óptimo parte de $n-l\ge0$, con $l\ge0$ por la orientación, entonces
$$
 \begin{aligned}
       jT-C\sqrt T L^6
       &\le h_n(0)-h_n(-T)\\
       &\le W_T^{(n)}(2r)-rl+C M^2\sqrt n L^6\\
       &\le T v(2r)+2Mn+C(\sqrt T+M^2\sqrt n)L^6 .
 \end{aligned}
$$
La desigualdad intermedia usa que las marcas de ese camino valen a lo sumo $W_T^{(n)}(2r)-2rl$. La conclusión es imposible para $C_0$ grande, ya que $T/M$ domina $Mn,M^2\sqrt n L^6,\sqrt T L^6$ con factores al menos $\sqrt{C_0}$ por (2). Esto prueba la localización, con la probabilidad de fallo más fuerte $C e^{-4L}$.

## 4. La marca de entrada y las normas

En ese suceso el óptimo cruza de la fila cero a la uno en alguna marca a tiempo $-u$ con $0\le u<T$. La altura previa en cero es a lo sumo $h_0(-\lfloor u\rfloor)$ por monotonía. Con $m=\lfloor u\rfloor+1\le T$ se puede esperar en cero desde $-m$ hasta la transición. Así el premio de la transición en adelante vale a lo sumo $W_m^{(n)}(r)-rn$. El número de avances en esta comparación es exactamente $n$. Por tanto
$$
 \begin{aligned}
  rn-S_n
      &\le j+
         \max_{0\le l\le T}|h_0(-l)-h_0(0)+jl|
               +\max_{1\le m\le T}(W_m^{(n)}(r)-jm)^+\\
      &\le C \sqrt T L^6\le C' M^2\sqrt n L^{12},
 \end{aligned}
$$
con máximos enteros y $C_0$ ya fijado. Las construcciones no requieren independencia de la marca y los sucesos de comparación.

Juntando con (3) y repitiendo para las longitudes $1\le l\le n$ con el mismo $L$ se tiene
$$
   \Pr\left\{\max_{0\le l\le n}|S_l-rl|>C M^2\sqrt n L^{12}\right\}
                                  \le C n e^{-4 L}\le C e^{-x}.
$$
Para el máximo en (1) se domina entonces en ley por $C M^2\sqrt n(\log(2+M+n)+C'+E)^{12}$ con $E$ exponencial de media uno y $C'$ grande. Su norma cumple (1) pues $\|E\|_{12q}\le C q$. La traslación y la unión sobre longitudes dan el mismo precio si se fija la fila derecha. $\square$
