# Ley armónica del costo en una terna

**13 de diciembre de 2026.** Calculamos el costo en el modelo local de dos lados alrededor de una transición que salta una fila. La función armónica se obtiene contando las longitudes iniciales compatibles con el empate final. La parte de conteo del coeficiente procede de [03, §§1–2 y (11)–(12)]. Damos su prueba para esta ley, sin usar un límite de puentes. No se supone todavía que la ley local describa una omisión en una caja grande.

## 1. El peso de las dos longitudes

Sean $P,N,Q$ tres contadores independientes de Poisson de tasa uno desde cero. Para $x\ge0$ pongamos
$$
    T(x)=\max_{0\le z\le x}\{Q(z)+N(x)-N(z)\},
    \qquad I=T-Q,\qquad J=P-T,\qquad
          E(x)=\{\min_{[0,x]}J\ge0\}.
$$
Podemos usar tiempos continuos con ambos límites en las marcas. $T$ es el libre en las dos filas de orden $Q,N$. El suceso $E(x)$ es el de [70, §2] en las filas de orden $Q,N,P$. En efecto, el libre se logra con $P$ si y sólo si esto vale en todos los prefijos, o equivalentemente $P$ domina a $T$ en ellos.

Se leen estas marcas en orden temporal inverso sobre un intervalo de duración $x$, con filas en orden $P,N,Q$. Las alturas iniciales para la recurrencia libre son $a,a+u,a+v$ con $0\le u\le v$ enteros. Entonces las tres alturas terminales son iguales si y sólo si
$$
                E(x),\qquad u\le J(x),\qquad v\le J(x)+I(x).    \tag{1}
$$
En efecto, la primera termina en $a+P(x)$. La tercera es el mayor entre $a$ más el libre en las tres filas, $a+u+T(x)$ y $a+v+Q(x)$, al invertir orden y tiempo. Entre ellas queda la segunda por monotonía. El número de posibilidades para $(u,v)$ en (1) es por tanto
$$
     {\bf1}_{E(x)} h(I(x),J(x)),\qquad
                       h(i,j)=(1+j)(1+i+j/2).                   \tag{2}
$$

En el orden temporal original una letra $P$ aumenta $J$, una $N$ aumenta $I$ y disminuye $J$, y una $Q$ disminuye $I$ si $I>0$ y en otro caso disminuye $J$. Los movimientos tienen una unidad en las coordenadas que cambian. Se mata la trayectoria al bajar $J$ de cero. El polinomio $h$ es armónico para la cadena de letras equiprobables, asignando cero al estado muerto. En efecto para $i\ge1$
$$
       h(i,j+1)+h(i+1,j-1)+h(i-1,j)=3h(i,j),
$$
y para $i=0$ se sustituye el último sumando por $h(0,j-1)$, igual a $h(-1,j)$ por la fórmula. Con $h(0,0)=1$, (2) define una densidad consistente en todo horizonte. Se puede condicionar en la cantidad de letras para ver la propiedad de martingala en tiempo continuo. Denotemos por $\mathbb P^h$ la ley así definida. Los tiempos superpuestos siguen siendo de Poisson de tasa tres y en $(i,j)$ una letra que lleva a $(i',j')$ tiene probabilidad $h(i',j')/(3h(i,j))$. Si además se registra el par de (1) a horizonte fijo, se lo elige uniformemente entre los admitidos.

## 2. Control del extremo lejano

Para $x\ge1$ vale
$$
             \mathbb E^h\frac{1}{1+J(x)}\le C x^{-1/2}.          \tag{3}
$$
Por (2) el lado izquierdo es $\mathbb E[{\bf1}_{E(x)}(1+I(x)+J(x)/2)]$. En $E(x)$ se tiene $I+J=P-Q\ge0$. La probabilidad ordinaria del evento es $\le C/x$ por [70, (4)]. Bajo ese evento $\mathbb E[|P(x)-Q(x)|\mid E(x)]\le C\sqrt x$ por [93, §4]. En detalle, allí el fallo de la cota de oscilación de las cuentas centradas por $C K\sqrt x$ en el lado de duración $x$ se acota por $C' K^{-4}$ para $K\ge1$, integrable en $K$. Esto prueba (3).

En particular, para el par uniforme de (1) y $B\ge0$,
$$
     \mathbb P^h\{\min(J(x)-u,J(x)+I(x)-v)\le B\}
                                 \le C(1+B)x^{-1/2}.             \tag{4}
$$
Dados $I=i,J=j$, los pares con holgura chica son a lo sumo $(1+B)(2j+i+2)$. Se divide por $h(i,j)$ y se usa (3).
## 3. Cola del costo

Denotemos por $m_x$ el mínimo de los valores de $J$ inmediatamente después de las letras $N$ hasta $x$, con mínimo vacío infinito. Sea $m_\infty=\lim_{x\to\infty} m_x$ y $q_r=\mathbb P^h(m_\infty\ge r)$, $r\ge0$ entero. Entonces
$$
        0\le\mathbb P^h(m_x\ge r)-q_r\le C r x^{-1/2}.           \tag{5}
$$
Para $j\ge r$ la probabilidad bajo la ley transformada de no bajar nunca de $r$ desde $(i,j)$ es al menos $h(i,j-r)/h(i,j)$. Para cada horizonte finito se integra la densidad de la transformada en la supervivencia por encima de $r$, y se minora el numerador por la función armónica trasladada, de media $h(i,j-r)$. Se toma límite decreciente. La probabilidad complementaria es a lo sumo $C r/(1+j)$, cota que también vale para $j<r$. Aplicando Markov en $x$ y (3) queda (5).

Desde $(0,r)$ la probabilidad de no bajar nunca de $r$ es exactamente $1/h(0,r)$. En el cálculo anterior, trasladando desde ese estado, el exceso del numerador sobre la función trasladada es en promedio
$$
 \mathbb E\left[{\bf1}_{E(x)}
       \big(h(I(x),J(x)+r)-h(I(x),J(x))\big)\right]
                                  \le C_r x^{-1/2}.
$$
Se usó la misma estimación que en (3) y se deja $x\to\infty$ con $r$ fijo.

Para $r\ge1$, en $\{m_\infty\ge r\}$ se sube a $J=r$ con $I=0$ antes de la primera $N$. En efecto una $N$ por debajo de ese nivel está prohibida, y la probabilidad transformada de evitar $N$ durante las primeras $n$ letras es a lo sumo $C(1+n)^2(2/3)^n$ por la densidad. Cada primera bajada a $r-1$ tras una subida a $r$ en ese evento ocurre por $Q$ desde $(0,r)$, y la subida siguiente vuelve a $(0,r)$. Casi seguramente sólo hay un número finito de esas vueltas por la propiedad de Markov y la probabilidad positiva de permanecer desde allí arriba de $r-1$. La posibilidad de evitar $N$ indefinidamente después de un prefijo finito también tiene probabilidad cero.

## 4. Conteo de los prefijos

Consideremos en la ley ordinaria de letras la probabilidad de llegar por primera vez al nivel $r$ desde cero sin morir ni usar $N$. Es $1/U_{r+1}$, donde
$$
            U_0=0,\qquad U_1=1,\qquad U_{j+1}=3U_j-U_{j-1}.
$$
Desde $J=l$, $0\le l\le r$, con $I=0$, es $U_{l+1}/U_{r+1}$, resolviendo la ecuación de un paso con valores cero en $-1$ y uno en $r$. Para bajar desde $(0,r)$ legalmente por primera vez a $r-1$, la trayectoria trasladada es una palabra que sobrevive y termina en $(0,0)$, seguida de $Q$. Su masa total es
$$
   G=\sum_{a\ge c\ge0}
       \frac{(2a+c)!}{3^{2a+c+1}a!a!c!}
                     \frac{(a-c+1)(a-c+2)}{(a+1)^2(a+2)}.        \tag{6}
$$
En efecto al final $P=Q=a$, $N=c$, pues $I=J=0$, y $c\le a$ por $T\ge N$. En RSK para las letras $Q,N$ la primera longitud en cada prefijo es $T$. El tableau de inserción final de forma $(a,c)$ es único con estos totales, con la primera fila de letras $Q$ y la segunda de letras $N$. Por la biyección de [69, §2], el registro y las posiciones de $P$ equivalen a una trayectoria de tres longitudes débilmente ordenadas hasta $(a,a,c)$, imponiendo $P\ge T$. Se aplica el determinante de ese apartado en tamaño tres y se multiplica por $3^{-2a-c-1}$, incluido el último $Q$. Esto da (6). La serie es una probabilidad, en particular $G\le1$.

Cada prefijo hasta la última subida a $r$ en §3 tiene bajo la ley transformada su probabilidad ordinaria multiplicada por $h(0,r)$. La probabilidad de la continuación requerida cancela este factor exactamente. Cada vuelta y nueva subida aporta $G U_r/U_{r+1}$. El caso $r=0$ es inmediato. Sumando los prefijos disjuntos con su continuación resulta
$$
                   q_r=(U_{r+1}-G U_r)^{-1}.                    \tag{7}
$$
La cola es exponencial pues la raíz mayor de $z+z^{-1}=3$ es $z=(3+\sqrt5)/2>1$ y $G\le1$.
## 5. La constante

Con dos copias independientes de la ley $\mathbb P^h$ y $C_x=\min(m_x^-,1+m_x^+)$ se tiene para enteros $k\ge1$,
$$
     \left|\mathbb E^h(C_x\wedge k)-\kappa\right|
                      \le C k^2 x^{-1/2}+C e^{-c k},
       \qquad \kappa=\frac1{(3+\sqrt5)/2-G}.                     \tag{8}
$$
Por (5) al sumar hasta $k$ se incurre en el primer error. La suma infinita de $q_r q_{r-1}$ para $r\ge1$ se calcula por (7). Si $D_r=U_{r+1}-G U_r$, se tiene $U_rD_{r-1}-U_{r-1}D_r=1$ por la recurrencia. Así la suma hasta $k$ es $U_k/D_k$ y su límite es $1/(z-G)$ con error exponencial.

Incluimos la evaluación de (6). Sean
$$
  p_a(c)=\binom{2a+c}{c}(2/3)^{2a+1}3^{-c},\qquad
  F_a=\sum_{c=0}^a p_a(c),\qquad
  A_a=\frac{\binom{2a}a}{2(a+1)4^a},\qquad
  b_a=\frac{(3a+1)!}{6(a+2)!(a+1)!\,a!\,27^a}.
$$
Al restar $3(a+1)/2$ a $(a-c+1)(a-c+2)$ queda
$c f(c)-(2a+c+1)f(c+1)/3$ con $f(c)=3(c-a-2)/2$. Sumando con $p_a(c)$ entre $0$ y $a$, los términos de diferencia aportan $(3a+1)p_a(a)/2$. Sustituyendo en (6) se obtiene
$$
              G=\sum_{a\ge0}((A_a-A_{a+1})F_a+b_a).
$$
Por el tiempo del éxito $2a+1$ en ensayos de parámetro $2/3$, se tiene $F_a=\Pr({\rm Bin}(3a+1,1/3)\le a)$. Para $a\ge1$, agregando tres ensayos a $X\sim{\rm Bin}(3a-2,1/3)$,
$$
 F_a-F_{a-1}=\frac{8\Pr(X=a)-7\Pr(X=a-1)-\Pr(X=a-2)}{27}
                              =-\frac{\Pr(X=a-1)}{9a}.
$$
Al multiplicar por $A_a$ se obtiene $-b_{a-1}/9$. Como $A_a\to0$ y $F_0=2/3$, la suma por partes da $G=1/3+(8/9)\sum b_a$. Pongamos
$$
           C_a=\frac{(3a)!}{(a!)^3 27^a},\qquad
           R_a=\frac{243a}{8}+\frac{27}{4}+\frac9{4(a+1)}.
$$
Del cociente $C_{a+1}/C_a=(a+1/3)(a+2/3)/(a+1)^2$ se verifica $R_a C_a-R_{a+1}C_{a+1}=6 b_a$. Por Stirling, $a C_a\to\sqrt3/(2\pi)$ y $R_0=9$. Concluimos
$$
                        G=\frac53-\frac{9\sqrt3}{4\pi}.          \tag{9}
$$
