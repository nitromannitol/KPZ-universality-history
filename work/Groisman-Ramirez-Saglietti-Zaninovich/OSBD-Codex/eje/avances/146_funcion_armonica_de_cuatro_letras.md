# La función armónica de cuatro letras y el error de retorno

**13 de diciembre de 2026.** Extensión de [96, §§1–2] con una fila interna más y tasas desiguales. Usaremos un semieje. La letra $K$ en las estimaciones permite potencias fijas de $\log(2+\lambda)$ que pueden cambiar. La diferencia entre el orden del par exterior y la supervivencia de las cuatro letras es esencial para la normalización.

## 1. El proceso y su transformada

En la ley libre $\mathbb P_\mu$ tomemos $P,Q$ de Poisson de tasa $\mu\in[1,2]$ y $N_1,N_2$ de tasa uno, independientes, desde cero. Escribimos $q=\mu^{-1}$, y para procesos de conteo
$$
   (X\otimes Y)(t)=\max_{0\le u\le t}\{X(u)+Y(t)-Y(u)\},
   \qquad T_1=Q\otimes N_1,\qquad T_2=T_1\otimes N_2 .
$$
En los máximos se admiten los dos lados de una marca. Para un entero $l\ge0$, definimos
$$
      a=l+P-T_2,\quad b=l+P-T_1,\quad c=l+P-Q,\qquad
      E_l(t)=\{\min_{[0,t]}a\ge0\}.
$$
Hasta la muerte en $a=-1$ tenemos $0\le a\le b\le c$. El proceso parte de $(l,l,l)$. Una letra $P$ aumenta las tres coordenadas en uno. Una $N_2,N_1,Q$ disminuye en uno la primera, segunda o tercera respectivamente, y arrastra a las coordenadas anteriores que estén empatadas con la que disminuye. Se ve actualizando los dos máximos. Los empates corresponden a la propagación del incremento de $Q$ o de $T_1$ a las longitudes siguientes. Para todo estado ordenado no negativo ponemos
$$
 H_q(a,b,c)=\sum_{\substack{0\le u\le v\le w\\ u\le a,\ v\le b,\ w\le c}}q^v
     =\sum_{v=0}^b q^v m_v(c-v+1),\qquad m_v=\min(v,a)+1,            \tag{1}
$$
y cero tras la muerte. Escribimos $H_q[l]=H_q(l,l,l)$, en particular $H_1[l]=\binom{l+3}3$.

**Armonicidad.** Denotemos $H=H_q(a,b,c)$. Al disminuir la primera, la segunda o la tercera coordenada según la regla anterior, se pierden respectivamente
$$
 \sum_{v=a}^b q^v(c-v+1),\qquad
 q^b m_b(c-b+1),\qquad \sum_{v=0}^b q^v m_v.
$$
Las fórmulas valen también al arrastrar coordenadas y al morir. Por el cambio $v\mapsto v+1$,
$$
 \mu\{H_q(a+1,b+1,c+1)-H\}
  =\mu(c+2)-(\mu-1)H+\sum_{v=0}^b q^v(c-v+1).
$$
La suma de las tres pérdidas con sus tasas $1,1,\mu$ es exactamente esta expresión. En efecto, para $f_v=m_v(c-v+1)$ se tiene
$$
  (\mu-1)H=\mu f_0+\sum_{v=0}^{b-1}q^v(f_{v+1}-f_v)-q^b f_b,
  \qquad f_{v+1}-f_v={\bf1}_{v<a}(c-v+1)-m_{v+1}.
$$
Se usa $a\le b$ y $\mu\sum_{v=0}^b q^v m_v=\mu+\sum_{v=0}^{b-1}q^v m_{v+1}$. Esto prueba armonicidad con muerte.

Denotamos por $\mathbb R_{\mu,l}$ la ley en las cuatro letras cuya densidad en $[0,t]$ respecto de $\mathbb P_\mu$ es
$$
      {\bf1}_{E_l(t)} H_q(a(t),b(t),c(t))/H_q[l].                   \tag{2}
$$
Es consistente por la armonicidad, primero para el proceso discreto de letras y luego para tiempos continuos, tomando el mismo reloj superpuesto de tasa $2+2\mu$. Las letras que producen la misma transición siguen distinguiéndose. Se multiplica la probabilidad original de cada una por el cociente de los valores de $H_q$ tras el paso y antes de él.

## 2. Probabilidad de un retorno desde una hora grande

Uniformemente para $t\ge1$, $0\le l\le\sqrt t$, $(\mu-1)\sqrt t\le1$, entero $d\ge0$, se tiene
$$
     \mathbb R_{\mu,l}\{\inf_{r\ge t}a(r)\le d\}
                              \le C(d+1)/\sqrt t .                 \tag{3}
$$
El extremo superior de los tiempos del suceso es infinito, incluso cuando $\mu>1$. La restricción sobre $t$ sólo afecta al comienzo del test.

Para verlo, probamos primero
$$
   \mathbb E_\mu[{\bf1}_{E_l(t)}(1+c(t))^2]
                            \le C(l+1)^3 t^{-1/2}.                 \tag{4}
$$
En el orden de letras $Q,N_1,N_2,P$ el libre de la palabra vale
$$
            P(t)+\max_{0\le r\le t}(T_2(r)-P(r)).
$$
De ahí que $E_l(t)$ equivalga a que el libre exceda a $P(t)$ en a lo sumo $l$. Invertimos palabra y alfabeto como en [70, §2]. En la forma RSK de la nueva palabra, escribiendo $x_i$ para las cuatro longitudes y $z_i=x_i+4-i$, esto dice que la primera longitud del nivel uno de la tabla de entrelazamiento está en $[x_1-l,x_1]$. La tabla registra las formas de las subpalabras en los primeros $k$ símbolos del alfabeto. Por entrelazamiento las tres entradas superiores de los niveles uno, dos y tres tienen a lo sumo $(l+1)^3$ posibilidades en total. Las tres entradas restantes por debajo del nivel cuatro tienen a lo sumo $(1+z_1-z_4)^3$ posibilidades. Cada letra tiene cuenta entre $x_4$ y $x_1$, pues las columnas de altura cuatro contienen todas las letras y no hay repeticiones en una columna. Así $1+c(t)\le1+l+z_1-z_4$ en el suceso.

La densidad para pasar de tasas uno a las presentes es
$$
        e^{-2(\mu-1)t}\mu^{P(t)+Q(t)}
                    \le \exp(2|z_1-t|/\sqrt t).
$$
En [69, (4)] para cuatro letras a tasa uno, la probabilidad por tabla de inserción es $t^{-6}\Delta(z)\prod_i\pi_t(z_i)$, $\pi_t$ la masa de Poisson. Con $Y_i$ cuatro Poisson independientes de media $t$ y $R=\max_i|Y_i-t|/\sqrt t$, acotamos el lado izquierdo de (4) por
$$
             C(l+1)^3 t^{-6+(6+3+2)/2}
                  \mathbb E[e^{2R}(1+R)^{11}].
$$
La esperanza está acotada uniformemente en $t\ge1$ por la generatriz de Poisson aplicada a ambos signos con argumento $4/\sqrt t$. Esto prueba (4).

Sea $k=d+1$. Si a las tres coordenadas se les resta $k$, la evolución es la misma hasta que la primera baja de $k$. A partir de un estado en tiempo $t$ con $a\ge k$, la probabilidad bajo (2) de no bajar de $k$ hasta cualquier horizonte futuro es al menos
$$
       H_q(a-k,b-k,c-k)/H_q(a,b,c).
$$
En efecto, en la densidad al horizonte se puede minorar $H_q$ por la función trasladada, nula si se cruzó el nivel. Su esperanza libre es el numerador por armonicidad. Tomamos límite decreciente de sucesos. Si $a<k$ usamos cero en el numerador. La diferencia entre las dos funciones es a lo sumo $3k(c+1)^2$, contando las ternas de (1) perdidas en los tres bordes, con $q^v\le1$. Al integrar en (2) y aplicar (4) se obtiene (3) porque
$$
       H_q[l]\ge q^l\binom{l+3}3\ge e^{-1}\binom{l+3}3 .
$$

## 3. Normalización frente al par exterior

En este apartado $\mu=1+\lambda^{-1/2}$, $D=\sqrt\lambda$, $U=\lambda^{20}$ y $0\le l\le D$. Sea $\mathbb P_*$ la ley en un semieje de [145, (4)], con las dos letras interiores en cualquier orden prefijado. Su densidad respecto de $\mathbb P_\mu$ hasta $U$ es $(1+P(U)-Q(U)){\bf1}_{\mathcal O(U)}$ con
$$
                 \mathcal O(t)=\{\min_{[0,t]}(P-Q)\ge0\}.
$$
Para todo funcional medible $F$ de las cuatro letras hasta $U$, $|F|\le1$,
$$
 \left|\mathbb E_*[F{\bf1}_{E_l(U)}]
 -(1-q)^2 H_q[l]\,
        \mathbb E_{\mathbb R_{\mu,l}}[F{\bf1}_{\mathcal O(U)}]\right|
                          \le C\lambda^{-8}.                      \tag{5}
$$
En particular no se absorbe la condición de máximo privado $\mathcal O$ al pasar al orden extendido.

Por (1), en estados vivos,
$$
 \begin{split}
 0\le(c+1)-(1-q)^2H_q(a,b,c)
   &\le (1-q)^2\sum_{v\ge0}v(v+1)q^v\\
   &\quad +(c+1)(1-q)^2\sum_{v>a}(v+1)q^v\\
   &\le C D+C(c+1)e^{-c_0 a/D}
 \end{split}                                                       \tag{6}
$$
con $c_0>0$ absoluto, usando la suma geométrica y su derivada. En $\mathbb P_\mu$ se tiene $c(U)-a(U)=T_2(U)-Q(U)\le KD$ fuera de excepción de potencia arbitraria. En efecto, en cada subintervalo de longitud $s$ de $[0,U]$ las cuatro cuentas difieren de sus medias en $\le K(1+\sqrt s)$ por Chernoff en malla entera y monotonía. La mejora de reemplazar un sufijo de $Q$ de longitud $s$ por a lo sumo dos tramos de tasa uno es $\le -s/D+K'(1+\sqrt s)\le KD$.

Por (6), $|1+P(U)-Q(U)-(1-q)^2 H_q|\le K D$ en los estados vivos restantes. También
$$
     \mathbb P_\mu(E_l(U))
       \le\mathbb P_\mu\{\min_{[0,U]}(P-Q)\ge-l\}
       \le C(1+l)U^{-1/2}.
$$
La última cota se obtiene por reflexión del paseo simétrico al llegar a $-l-1$ y la cota del átomo máximo por $C/\sqrt U$, que sigue al condicionar por $Q(U)$. Al integrar las diferencias de densidades sobre $E_l(U)\cap\mathcal O(U)$, la excepción cuesta cualquier potencia por el segundo momento del total y (6). Esto da (5).

## 4. Comparación con tasas uno en un prefijo

Con los mismos parámetros y $W=\lambda^{1/2}$, para $0\le l\le\sqrt W$ la distancia en variación total en $[0,W]$ entre $\mathbb R_{\mu,l}$ y $\mathbb R_{1,l}$ es
$$
                       \le K\lambda^{-1/4}.                       \tag{7}
$$
En la ley libre de tasas uno o en la de tasas $\mu,1,1,\mu$, a tiempo $W$ están $P,Q$ a distancia $\le K\sqrt W$ de $W$ salvo fallo de potencia arbitraria. Se conserva este control en (2) por la cota por un polinomio en $l$ y el número de saltos. En los prefijos vivos restantes $c\le K\sqrt W$. El logaritmo de la razón de densidades libres tiene módulo $\le K[\sqrt W(\mu-1)+W(\mu-1)^2]$. En (1) el cociente $H_q/H_1$ está entre $q^c$ y $1$ y el correspondiente al punto inicial entre $q^l$ y $1$. Estas cotas y (2) dan (7).
