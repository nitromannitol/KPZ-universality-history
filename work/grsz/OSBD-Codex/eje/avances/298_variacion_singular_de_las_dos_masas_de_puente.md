# Variación singular de las dos masas de puente

**14 de diciembre de 2026. Objetivo A.** Los puentes de [297] tienen primera variación de naturaleza diferente según el orden de las dos caras. Calculamos las masas con el peso en cada extremo que da el armónico en el nivel cero por inversión. Estos valores describen una transición. Para obtener un término de la forma todavía se requiere sumar las demás transiciones y los otros grupos.

## 1. Dos integrales

Con los parámetros y núcleos de [297], escribimos
$$
 \begin{aligned}
 D_A(t,x)&=\sum_{m,n\ge0}q^m (m+1)(n+1)K_{AB}(m,n;t),\\
 D_B(t,x)&=\sum_{m,n\ge0}q^m K_{BA}(m,n;t),\\
 I_U(x)&=\int_0^\infty D_U(t,x)\,dt,\qquad U=A,B .
 \end{aligned}
$$
En ambos casos la matriz de sumandos es simétrica. Para $\delta=1/1000$ se tiene, con coeficientes finitos especificados en §4,
$$
 \boxed{\begin{gathered}
 I_U(x)=I_U(0)+2d_U x\log(1/x)+e_U x+O(x^{1+\delta}),\\
                d_A=-\frac{1024}{81\sqrt3\,\pi},\qquad d_B=0.
 \end{gathered}}                                                \tag{1}
$$
La fórmula de parte finita permite una contribución de duraciones del orden de $x^{-2}$. En $B$ esa contribución se cancela por §5.

Para $t\ge1$ tenemos uniformemente en $0\le x\le1$,
$$
       0\le D_U(t,x)\le C t^{-3/2}.                              \tag{2}
$$
Si $x\sqrt t\le1$, las sumas de módulos de derivadas de órdenes $b=0,1,2$ en las fórmulas de [297, (3)–(4)] ya sumadas en $n$ en (4), con peso adicional $(1+m)^a$, $a\ge0$ fijo, son a lo sumo
$$
                         C_a t^{(a+b-3)/2}.                       \tag{3}
$$
Para $t\le1$ la cota es $C_a$ en todo $0\le x\le1$.

**Prueba de las cotas.** Para $A$ ponemos
$$
 W_x(g)=\sum_{n=0}^g(n+1)q^n .
$$
En [297, (3)] se sustituye $q^n$ y la suma de indicadores por $\sum_{g=u}^v W_x(g) W_x(u+v-g)$. Esta suma está acotada por $C(v-u+1)\min\{(1+v)^4,x^{-4}\}$, entendiendo $x^{-1}=\infty$ en cero. Mayorizamos una de las masas en $c$ por $C t^{-1/2}$ y usamos las tres variables de Poisson independientes $c,c-u,c-v$. En $c-v\ge t/2$ el denominador de $R$ es al menos $c_0t^6$. Los momentos de todo orden fijo de
$$
           \frac{1+v}{\sqrt t(1+x\sqrt t)},\qquad
           \frac{1+v-u}{\sqrt t}
$$
en el dominio son acotados por los momentos centrados. Así el costo, salvo constantes, es
$$
      t^{-1/2}t^{-6}\ t^2(1+x\sqrt t)^4\ t\
                 \min\{t^2(1+x\sqrt t)^4,x^{-4}\}\le C t^{-3/2}.
$$
Con $x\sqrt t\le1$ el peso $(1+m)^a$ cuesta $C_a t^{a/2}$ y las derivadas sólo agregan polinomios de grado $b$ en $\sqrt t$, $|c-\mu t|,1+m+n$, con $m,n\le v$. Esto se sigue de la derivada logarítmica $(2c-m-n)/\mu-2t$ y su derivada. Si $c-v<t/2$ basta $R\le1$, los momentos polinomiales y Chernoff.

Para $B$ se usan $c,m+c,w$ en [297, (4)]. En $c\ge t/2$ el denominador de $S$ es al menos $c_0 t^3$. Si $x\sqrt t\le1$ por momentos en las tres variables independientes basta acotar el polinomio del numerador a escala $\sqrt t$ por factor. Ahora la derivada logarítmica es $2c/\mu-2t$ por el factor $q^m$. Si $x\sqrt t>1$ acotamos $p_{\mu t}(m+c)$ por $Ct^{-1/2}$, usamos momentos en $c,w$ a escala $xt$ para $1+c-w$ y sumamos $\sum_{m\ge0}(m+1)^l q^m\le C_l x^{-1-l}$ con $l=1,2$. El costo es
$$
                C t^{-7/2}\big((xt)^2 x^{-2}+xt x^{-3}\big)
                      \le C' t^{-3/2}.
$$
La parte $c<t/2$ se trata por Chernoff con las tres variables y $S\le1$. Las mismas mayoraciones por momentos sin denominador dan la cota a $t\le1$. Se justifica también la diferenciación a tiempo fijo, pues las sumas de probabilidades de Poisson con pesos polinomiales convergen localmente de modo uniforme.

## 2. Perfiles a tiempo grande

En lo sucesivo las letras de integración son reales. Sea $\varphi$ la densidad normal estándar. Para $\lambda\ge0$ ponemos
$$
\begin{aligned}
 W(g,\lambda)&=\int_0^g a e^{-\lambda a}\,da,\\
 C(u,v,\lambda)&=\int_u^v W(g,\lambda)W(u+v-g,\lambda)\,dg,\\
 F_A(\lambda)&=\int_{r\in\mathbb R,\ 0\le u\le v}
    \varphi(r-\lambda)^2\varphi(r-u)\varphi(r-v)\\
 &\hspace{34mm}\cdot u^2v^2(v-u) C(u,v,\lambda)\,dr\,du\,dv ,\\
 F_B(\lambda)&=\int_{w\le r\le s}
    \varphi(r-\lambda)\varphi(s-\lambda)\varphi(w)
       e^{-\lambda(s-r)}(s-r)(s-w)(r-w)\,dw\,dr\,ds .
\end{aligned}                                                   \tag{4}
$$
Ambos son acotados por los mismos momentos que en (2), con $W(g,\lambda)\le\min(g^2/2,\lambda^{-2})$. Para $B$ a $\lambda\ge1$ se acota $\varphi(s-\lambda)$ por una constante y se integra sobre $s-r$ con la exponencial. En intervalos compactos se diferencian bajo el signo integral por dominación gaussiana de todo polinomio.

Con $\eta=1/1000$ definamos
$$
           L_U(t,\lambda)=t^{3/2} D_U(t,\lambda/\sqrt t).
$$
Para $t\ge1$,
$$
 \begin{aligned}
     |L_U(t,\lambda)-F_U(\lambda)|&\le C t^{-1/4}
                                             &&(0\le\lambda\le t^\eta),\\
  |\partial_\lambda^b (L_U(t,\lambda)-F_U(\lambda))|
                    &\le C t^{-1/4}        &&(0\le\lambda\le1,\ b=1,2).
 \end{aligned}                                                   \tag{5}
$$

**Justificación con malla.** Para $A$ reescalamos $c$ como $r=(c-t)/\sqrt t$, y $u,v,g,n,m$ por división por $\sqrt t$ sin centrar. Se usa la integral desarrollada en seis variables, las dos últimas en los intervalos que definen $W$. Para $B$ centramos $w,c,c+m$ en $t$ y dividimos por $\sqrt t$, con coordenadas $w,r,s$ respectivamente. En ambos casos la malla tiene paso $h=t^{-1/2}$. Tomamos primero $t$ suficientemente grande. Restringimos todas las coordenadas en módulo a $L=20t^\eta$. Lo eliminado cuesta $O(t^{-2})$, incluso para las dos derivadas indicadas. En efecto la exclusión obliga a una desviación de Poisson respecto de la propia media de al menos $c_0\sqrt t\,t^\eta$ en alguna cuenta independiente del §1, o la desviación análoga en una normal de (4). Por Chernoff y Cauchy–Schwarz, las pérdidas polinomiales, aun sin los denominadores y con el número de índices adicionales del caso $A$, se absorben en $C e^{-c_1t^{2\eta}}$.

En esa caja normalizamos cada masa de Poisson multiplicándola por $\sqrt t$. Si la media es $t+\lambda\sqrt t$ y el índice es $t+z\sqrt t$, la masa normalizada es $\varphi(z-\lambda)$ con error absoluto $O(h(1+L)^4)$ por Stirling, desarrollando el logaritmo relativo hasta el término cuadrático. Vale también para media $t$ con desplazamiento cero. Para $A$, $t^{7/2}R$ se obtiene de $u^2v^2(v-u)$ trasladando cada factor en $O(h)$ y multiplicando por un factor $1+O(h(1+L))$ en el denominador ya normalizado. Análogamente $t^{3/2}S$ da $(s-r)(s-w)(r-w)$. Cada $h(1+m)$ o $h(1+n)$ da la coordenada reescalada más $h$. Para $a=hm$ la potencia $q^m$ difiere de $e^{-\lambda a}$ en $O(h(1+L)^3)$ por el desarrollo de $\log(1+\lambda h)$, y análogamente con $n$. Estas reglas dejan exactamente el volumen $h^6$ o $h^3$ ante cada sumando normalizado.

Las derivadas en $\lambda$ de los pesos se tratan multiplicando por la derivada logarítmica del §1 dividida por $\sqrt t$, o por su cuadrado más la segunda derivada logarítmica dividida por $t$. En $A$ el primer factor es $(2r-hm-hn-2\lambda)/(1+h\lambda)$ y en $B$ es $2(r-\lambda)/(1+h\lambda)$. Los factores límites son los de (4), también para la segunda derivada. La diferencia de factores es $O(h(1+L)^3)$ hasta orden dos. Multiplicando, el error sin el volumen es $\le C h(1+L)^{20}$, pues hay a lo sumo siete factores lineales de numerador además de las masas, potencias y factores de derivación. El integrando continuo y sus primeras derivadas espaciales se acotan por $C(1+L)^{20}$ en el dominio truncado. Las celdas que tocan la frontera de ese poliedro de dimensión a lo sumo seis tienen volumen total $O(h(1+L)^5)$ por cada una de sus finitísimas caras. Usando el valor en la malla en las demás celdas, el error total es $O(h(1+L)^{26})=O(t^{-1/4})$. Esto prueba (5).

## 3. Las dos derivadas de perfil

Sea $d_U=F'_U(0)$. La derivada para $B$ multiplica el integrando en cero por $2r$. Por la simetría $(w,r,s)\mapsto(-s,-r,-w)$ la integral es nula. Para $A$, $W(g,0)=g^2/2$ y $\partial_\lambda W(g,0)=-g^3/3$. El multiplicador de la derivada es por tanto
$$
                         2r-\tfrac23(u+v).
$$
En el producto de las cuatro gaussianas a $\lambda=0$, la media condicional de $r$ es $(u+v)/4$. Tras integrar en $r$ queda el factor $-(u+v)/6$. Pongamos $u=s-d$, $v=s+d$ con $s\ge d\ge0$. La integral de las gaussianas es $e^{-s^2/2-d^2}/(4\sqrt2\pi^{3/2})$. Además
$$
          C(u,v,0)=\frac d2
                \left(s^4-\frac23s^2d^2+\frac{d^4}{5}\right).
$$
Con jacobiano dos,
$$
\begin{aligned}
 d_A={}&-\frac{1}{6\sqrt2\pi^{3/2}}\int_0^\infty d^2 e^{-d^2}
       \int_d^\infty s e^{-s^2/2}(s^2-d^2)^2\\
       &\hspace{39mm}\cdot\left(s^4-\frac23s^2d^2+\frac{d^4}{5}\right)
                        ds\,dd .
\end{aligned}
$$
La integral interior es $e^{-d^2/2}(384+64d^2+64d^4/15)$ por el cambio $s^2-d^2$. Con $M_j=\int_0^\infty d^j e^{-3d^2/2}\,dd$ se tiene $M_2=(\sqrt\pi/4)(2/3)^{3/2}$, $M_4=M_2$, $M_6=5M_2/3$. Así se obtiene (1).

## 4. Parte finita de las integrales

Suprimimos $U$ y definimos para $t\ge1$
$$
        R_0(t,x)=D(t,x)-t^{-3/2} F(x\sqrt t).
$$
El coeficiente de (1) vale
$$
\begin{aligned}
 e={}&\int_0^1\partial_x D(t,0)\,dt
       +\int_1^\infty\partial_x R_0(t,0)\,dt\\
   &+2\int_0^\infty
       \frac{F(\lambda)-F(0)-d\lambda{\bf1}_{\{\lambda\le1\}}}
               {\lambda^2}\,d\lambda .
\end{aligned}                                                   \tag{6}
$$
Las integrales convergen absolutamente por (5), la acotación de $F$ y su segunda derivada acotada cerca de cero. El desarrollo hasta $t=1$ tiene error $O(x^2)$. En $1\le t\le x^{-2}$ la segunda derivada de $R_0$ está acotada por $Ct^{-3/4}$ por (5). Su error integrado es $O(x^{3/2})$. La cola de $\partial_x R_0(t,0)$ después de $x^{-2}$ cuesta $O(x^{1/2})$ antes de multiplicar por $x$. Para los valores en $x$ y cero, entre $x^{-2}$ y $x^{-2-2\eta}$ se tiene $x\sqrt t\le t^\eta$ y el costo integrado es $O(x^{3/2})$ por (5). Más allá usamos (2) y $F$ acotado, pagando $O(x^{1+\eta})$. Por último, el incremento de la parte de perfil es
$$
    2x\int_x^\infty\frac{F(\lambda)-F(0)}{\lambda^2}\,d\lambda,
$$
que da el término logarítmico de (1) y la última parte de (6), con error $O(x^2)$. $\square$
## 5. Fórmula exacta en una de las dos direcciones

La revisión de (1)–(6) motivó la siguiente simplificación del caso $B$. Se tiene
$$
 \boxed{\displaystyle
 D_B(t,x)=\sum_{c\ge0}\frac{p_{\mu t}(c)^2}{c+1},
      \qquad I_B(x)=\frac{1}{1+x},\qquad e_B=-1.}                   \tag{7}
$$
Para $t>0$ en [297, (4)] tomamos $i=c+m+2,j=c+1,l=w$. Con los pesos $q^m$ queda
$$
 e^{-2xt}t^{-3}\sum_{j\ge1} \mu^{2j-2}p_t(j)
               \sum_{i>j>l\ge0}p_t(i)p_t(l)(i-j)(j-l)(i-l).
$$
Sea $b_r=\sum_{l<j}(j-l)^r p_t(l)$ para $r=0,1,2$. La suma interior es
$$
    [t+(t-j)^2] b_1+(t-j)b_2=t^2p_t(j-1).
$$
La primera igualdad usa los momentos completos restando la parte izquierda, que se cancela al desarrollar $i-l$. Para la evaluación final se usan $b_2=(j-t)b_1+t b_0$ y $b_1=(j-t)b_0+t p_t(j-1)$, por $l p_t(l)=t p_t(l-1)$. Volviendo a $c$ resulta la serie de (7), que vale también en cero. La integración término a término por positividad da
$$
       I_B(x)=\frac1{2\mu}\sum_{c\ge0}
            \frac{\binom{2c}{c}}{4^c(c+1)}=\frac1\mu
$$
por integración de la serie de $(1-z)^{-1/2}$ en $[0,1]$. Además $F_B(\lambda)=1/(2\sqrt\pi)$ para todo $\lambda$ fijo. En efecto con $x=\lambda/\sqrt t$, multiplicando (7) por $t^{3/2}$ y usando (5) se obtiene $\int\varphi(r-\lambda)^2\,dr$ por Stirling en cada compacto y las colas de Poisson. Para las colas con $c\ge t/2$ se acota una masa por $C/\sqrt t$ y para $c<t/2$ se usa Chernoff. Por tanto en este caso la última integral de (6) es cero. $\square$
