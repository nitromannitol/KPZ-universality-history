# 150 · Correlación del plano y dos futuros con llegadas separadas

15 de diciembre de 2026, versión 1. BD clásico con adhesión lateral en $\mathbb Z$, bajo la ley ordinaria de los relojes unitarios independientes, con retornos. Entradas afines deterministas, en particular el plano. Usamos 001 v2 §§1–4, 002 v2 §1, 088 v1 §6, 089 v1 §§1 y 5, 091 v1 §1, 140 v1 §6, 142 v1 §1 y 148 v1. Para las potencias clásicas usamos 109 v1 §2. Se trata de covarianza **a tiempo fijo**, distinta de (892) sobre la característica de equilibrio.

## 1. Enunciado

Sea $q$ de un compacto interior, $T\ge1$ y
$$
       X_y=W_T(q;y)-Tv(q)=h_y(T)+qy-Tv(q),\qquad h_i(0)=-qi.
$$
Es un campo estacionario en el espacio. Definimos, para $n\ge0$ entero,
$$
 \begin{aligned}
 V_T(n)&=\operatorname{Cov}(X_0,X_n),\\
 \mathcal A&=\sigma(X_y:y\le0),\qquad
 \mathcal D_n=\sigma(X_y:y\ge n),\\
 \alpha_T(n)&=\sup_{E\in\mathcal A,F\in\mathcal D_n}
           |\mathbb P(E\cap F)-\mathbb P(E)\mathbb P(F)|.
 \end{aligned}
$$
Sea $\beta_T(n)$ la distancia en variación total, con máximo uno, de la ley conjunta de ambas semirrectas al producto de sus marginales. La pareja de vectores tiene una coordenada común si $n=0$. Siempre $\alpha_T(n)\le\beta_T(n)$.


Con constantes positivas locales uniformes, sea
$$
 \Phi_T(n)=
 \begin{cases}
        n^3/T^2,&0\le n\le T,\\
        n(1+\log(n/T)),&n>T .
 \end{cases}
$$
Entonces
$$
 \begin{aligned}
  c e^{-C\Phi_T(n)}
      &\le T^{-2/3}V_T(n)\le C e^{-c\Phi_T(n)},\\
  c e^{-C\Phi_T(n)}
      &\le \alpha_T(n)\le\beta_T(n)\le C e^{-c\Phi_T(n)} .
 \end{aligned}
 \tag{1086}
$$
Para el piso de $\alpha_T$ bastan dos umbrales sobre $X_0,X_n$. Para $q=0$ el primer renglón es la correlación de dos alturas del plano salvo el factor de varianza de una altura normalizada, separado de cero y acotado.

Damos la prueba en unidades de secantes, **antes de la curvatura**. Usamos $B_t=\sigma_t(q)$, $L_t=B_t^2$ para $t$ grande y las extendemos por uno por debajo de un umbral fijo. En esta nota $B_T$ designa la unidad, no la altura del plano. Para $m\ge1$ y $u=T/m$ grande pongamos
$$
       M(m)=m B_u,\qquad W(m)=m L_u=T U(q,1/B_u).
$$
La última función es continua estrictamente creciente en $m$ en este rango, por (619)–(620) y el aumento estricto de $v'$. Para $1\le m\le l$ con $T/l$ grande, por (654),
$$
 \begin{aligned}
 d(l/m)^{1-\Theta}\le M(l)/M(m)&\le C(l/m)^{1-\theta},\\
 d(l/m)^{1-2\Theta}\le W(l)/W(m)&\le C(l/m)^{1-2\theta}.
 \end{aligned}
 \tag{1087}
$$


Para $T$ grande se toma un número fijo $d_*>0$ suficientemente pequeño, de modo que para $1\le m\le d_* T$ esté definido $W(m)$ y $W(d_*T)\le T$. Se tiene $W(d_*T)\ge d_2 T$ por compacidad. Definimos
$$
  \Psi_T(n)=
  \begin{cases}
    1, & 0\le n\le L_T,\\
    W^{-1}(n),&L_T<n\le W(d_* T),\\
    n(1+\log^+(n/T)),&n> W(d_*T).
  \end{cases}
$$
Para $T$ acotado por el umbral se puede poner $\Psi_T(n)=1+n(1+\log^+(n/T))$ con valor uno en cero. Probaremos (1086) con $B_T^{-2}$ en lugar de $T^{-2/3}$ y $\Psi_T$ en vez de $\Phi_T$. El salto de definición en $W(d_*T)$ es a factores uniformes. Tras aplicar (795), $W(m)\asymp T^{2/3}m^{1/3}$ en el rango, por lo que $\Psi_T(n)\asymp 1+\Phi_T(n)$.

## 2. Un suceso alto en ambas puntas

Pongamos $X=X_0$, $Y=X_n$ y
$$
      C(s,t)=\mathbb P\{X>s,Y>t\}
                     -\mathbb P\{X>s\}\mathbb P\{Y>t\}.
$$
Por asociación de los sucesos crecientes en los relojes,
$$
             C(s,t)\ge0,\qquad
             V_T(n)=\int_{\mathbb R^2} C(s,t)\,ds\,dt .
 \tag{1088}
$$
En efecto la identidad para las variables recortadas a $[-R,R]$ se sigue por Fubini en el cuadrado. Basta convergencia en segunda media por el cono y monotonía de la integral.


Para $n\le W(d_* T)$, tomamos $m=\Psi_T(n)$ y $l=\lceil J m\rceil$, donde $J$ se fijará grande antes de $d_*$ pequeño. Escribamos $D=M(l)$, sin relación con diámetros en esta sección. Para
$$
                    2D\le s\le3D,\qquad D/2\le t\le D
$$
se tiene
$$
 \begin{aligned}
       \mathbb P\{X>s\}&\ge e^{-C_0 l},\\
       \mathbb P\{Y>t\}&\le 1/4 .
 \end{aligned}
 \tag{1089}
$$
El piso sale de (1015) a nivel cuatro, usando sólo la oferta desde la fila más próxima a $-c(q)T$ y trasladando las puntas, con $c(q)=v'(q)$. El techo resulta del segundo momento $\|Y\|_2\le C B_T$ de (622) y (1087) cuando $J$ es grande. La constante $C_0$ es independiente de $J$. La primera estimación no necesita una constante óptima de la cola.

Para $n>0$, por Bernstein (1024) y la identidad $D^2=l W(l)$,
$$
 \begin{aligned}
   \mathbb P\{X>s,\ Y\le t\}
     &\le C\exp\{-d\min(D^2/n,D)\}\\
     &\le C\exp\{-d' l\min(J^{1-2\Theta},B_{T/l})\}
            \le e^{-C_0l}/4 .
 \end{aligned}
 \tag{1090}
$$
En efecto $n\le W(m)$ y $2\Theta<1$. Así se elige primero $J$ y luego $d_*$, para tener también $T/l$ grande. Si $n=0$ el suceso es vacío.


Por tanto $C(s,t)\ge e^{-C_0l}/2$ en todo el rectángulo. Como $D\ge d B_T$, obtenemos los dos pisos. Es útil que el umbral de $Y$ sea menor que el de $X$. Si se pidiera directamente un mismo umbral alto en ambos sitios y se restara el producto de dos cotas superiores, los factores desconocidos en los exponentes podrían no permitir la resta.

## 3. Distancias proporcionales a la duración o mayores

Para $n\ge d_2 T$ y $n\ge1$ vamos a trabajar con las alturas compensadas sin centrar. Usaremos también el argumento con $1\le T$ acotado y cualquier $n\ge0$. Sea $a=\max(1,|q|)$ y $r=\lceil K(n+T)\rceil$, con $K$ una constante grande. Pedimos en la primera mitad de la duración una lista hacia cero con lectura afín por lo menos $ar$.

Si $|q|\le1$ usamos $r$ permanencias en cero, una en cada uno de $r$ intervalos iguales. Si $|q|>1$ hacemos $r$ saltos hacia cero desde $-\operatorname{sgn}(q)r$, uno en cada intervalo. Basta una marca de la columna prescrita en cada intervalo, lo que cuesta probabilidad $\ge(T/(4r))^r$. Podemos omitir las demás marcas aunque estén en la misma columna. Después pedimos $n$ saltos desde cero hasta $n$ en la segunda mitad, con la misma construcción, de coste adicional en probabilidad $\ge (c_1\min(1,T/n))^n$ para $n>0$ y factor uno para cero. Además de la llegada a $n$ se conserva la consulta a cero por espera. Las dos lecturas son al menos $a(r-n)$ en el éxito.


En cambio la probabilidad de que una de las dos lecturas prefijada supere $0.8 ar$ es a lo sumo
$$
                     \left(\frac{3\mathrm e T}{\lceil0.8r\rceil}
                                  \right)^{\lceil0.8r\rceil},
$$
pues cada marca usada aporta a lo sumo $a$ al premio corregido. Usamos el cono de 001 §1. Para cualesquiera dos umbrales en $[0.8ar,0.9ar]$, el logaritmo negativo del piso conjunto es a lo sumo
$$
        r\log(4r/T)+n(C_2+\log^+(n/T))
                 \le (1+1/K)r\log(r/T)+C_3 r .
$$
En el producto de probabilidades individuales el logaritmo negativo es por lo menos $1.6r\log(r/T)-C_4r$. Fijando $K$ suficientemente grande el producto no supera la mitad del piso conjunto. El cuadrado de umbrales, trasladado por $-Tv(q)$, tiene área $\ge c B_T^2$. El coste $C r\log(r/T)$ es a lo sumo $C'\Psi_T(n)$ en los casos pendientes. Esto prueba los demás pisos por (1088).

## 4. Independencia mediante una división inclinada

Consideremos $T$ grande. Cada trayectoria con llegada $y$ se mide ahora en $\xi'=i-c(q)(t-T)$. Fijamos $n>0$. Con alta probabilidad todos los destinos $y\le0$ tienen un ganador que se queda en $\xi'<n/2$, y todos los $y\ge n$ uno en $\xi'>n/2$. Bastará probar para el fallo de esta propiedad la cota
$$
                              C e^{-d\Psi_T(n)} .
 \tag{1091}
$$


Los sitios de llegada se agrupan según $r\le|y-n/2|<2r$ con $r=2^j n/2$, $j\ge0$. Para $L_T\le r\le W(d_*T)$ sea $m_r=W^{-1}(r)$. Por (1074) y 148 §5, en una ventana de radio $W(\mu)$ todas las ganadoras desde la recta tienen diámetro en $\xi'$ a lo sumo $C_5 W(\mu)$ salvo fallo $\le C e^{-d\mu}$, con ancla transversal elegida según el centro de la ventana. Tomemos $\mu=\epsilon_0 m_r$, $\epsilon_0>0$ fijo pequeño. Para $\mu\ge1$ se tiene, escogiendo primero $\epsilon_0$ por (1087),
$$
               d_{\epsilon_0} r\le W(\mu)
                                \le r/(2C_5).
$$
Se divide cada grupo en una cantidad acotada de ventanas y el fallo suma $\le C'e^{-d' m_r}$. Para $\mu<1$ ajustamos el prefactor.

En $W(d_*T)\le r\le A_1 T$ con $A_1$ grande fijo, se cubre de la misma manera a escala $\mu=\epsilon_0 d_*T$, pues $W(d_*T)\ge d_2 T$. El fallo por grupo cuesta $\le C e^{-d T}$. Para $r>A_1 T$, una trayectoria que cruce la separación, o llegue a tocarla, tiene al menos $r-T\ge r/2$ saltos. Por el cono desde cada llegada y unión, el fallo cuesta
$$
               C(1+r)\exp\{-d r(1+\log(r/T))\} ,
$$
con $A_1$ suficientemente grande.


La suma da (1091). En efecto si $n/2<L_T$ entonces $\Psi_T(n)$ está acotada por (1087) y basta la cota uno. En la primera zona $m_{r'}/m_r\ge c(r'/r)^{1/(1-2\theta)}$ para $r'\ge r$. La segunda tiene una cantidad fija de índices y en la última se suma una serie exponencial. Multiplicar el argumento de $\Psi_T$ por dos lo altera a lo sumo en un factor fijo, por (1087) y la comparación en las dos fronteras. Si $T$ está acotado sólo hace falta la última zona, aumentando el prefactor para distancias acotadas.

Sea $\mathcal L$ el vector de todas las alturas centradas a izquierda y $\mathcal R$ el de la derecha. Definimos $\mathcal L',\mathcal R'$ restringiendo las posibles trayectorias a los dos semiplanos abiertos respectivos, en las dos caras de sus saltos. Si una consulta queda sin acceso le damos un valor fijo. Cada vector depende sólo de las marcas del lado correspondiente por la regla de adhesión en el destino, de modo que son independientes. Por (1091) la ley conjunta dista de la ley de esa pareja a lo sumo $C e^{-d\Psi_T(n)}$ en variación total, y lo mismo vale entre las marginales respectivas. Por triangular se obtiene el techo de $\beta_T(n)$.

Para $V_T(n)$ basta comparar en las dos leyes, conjunta y producto, la esperanza de $X_0 X_n$. El valor absoluto de la diferencia es a lo sumo
$$
                       2\|X_0\|_4^2\sqrt{\beta_T(n)} .
$$
En efecto se integra contra la diferencia de medidas y se usa Cauchy con su variación, dominada por la suma de medidas. Por (622), o por el cono en $T$ acotado, la cuarta norma es $\le C B_T$. El caso $n=0$ es inmediato para ambos techos. Así se completa (1086).


## 5. La separación en el experimento de dos futuros

Para un sitio de prueba $i$, una llegada $y$ y $0<s<T$ definimos la influencia predecible
$$
                  p_{i,y}(s)=
                \mathbb E[D_{i,s}X_y\mid\mathcal F_{s-}] \ge0.
$$
Con la filtración temporal ordinaria se tiene
$$
 \begin{aligned}
 V_T(|n|)&=\int_0^T\sum_{i\in\mathbb Z}
                           \mathbb E[p_{i,0}(s)p_{i,n}(s)]\,ds\\
         &=\int_0^T\mathbb E\sum_{y\in\mathbb Z}
                           p_{0,y}(s)p_{0,y+n}(s)\,ds .
 \end{aligned}
 \tag{1092}
$$
La primera línea se obtiene por la isometría cruzada de las dos representaciones de 001 §§3–4. Para la extensión afín, en la caja finita se aplica la misma fórmula con el perfil inicial restringido. En la recta el valor compensado es no negativo y a lo sumo el largo máximo de la lista multiplicado por $\max(1,|q|)$. Hay convergencia en segunda media para cada llegada por el cono, también con una marca insertada a $i,s$ fijos. Para esto último se permite concatenar el cono hacia atrás hasta la marca con los conos desde sus tres posibles predecesores, todos de momentos finitos por 001 §1. Así la isometría da convergencia de integrandos y la contracción condicional en cada coordenada identifica el límite como en 001. La segunda línea es traslación de los relojes y de las alturas junto con el ajuste de centro, que no altera la inserción. La covarianza es par por estacionariedad espacial.


Para $S(s)=\sum_y p_{0,y}(s)$, por Tonelli y las dos cotas,
$$
             I_T=\int_0^T\mathbb E S(s)^2\,ds
                          =\sum_{n\in\mathbb Z} V_T(|n|)
                          \asymp B_T^4 .
 \tag{1093}
$$
En efecto hasta $L_T$ la covarianza tiene piso $c B_T^2$. Desde ahí $\Psi_T(n)\ge c n/L_T$ por (1087) y las definiciones. En particular $S(s)$ es finito para casi todo pasado y tiempo.

Muestreemos el tiempo y los relojes pasados según la densidad $S(s)^2/I_T$ respecto de $ds$ y la ley ordinaria. Dado ese pasado tomemos independientemente dos llegadas con distribución $p_{0,y}(s)/S(s)$. Equivale a ponderar dos futuros independientes condicionales con las respuestas de inserción en las respectivas llegadas y contar todos los pares. La diferencia $N$ de la segunda llegada menos la primera satisface
$$
     \frac{c}{L_T}e^{-C\Psi_T(|n|)}
          \le\mathbb P\{N=n\}=\frac{V_T(|n|)}{I_T}
          \le\frac{C}{L_T} e^{-d\Psi_T(|n|)} .
 \tag{1094}
$$
En particular la probabilidad de coincidencia es de orden $1/L_T$ y todas las normas de orden fijo positivo de la separación son comparables a $L_T$. Por (795), $I_T\asymp T^{4/3}$ y $L_T\asymp T^{2/3}$. Esta ley tiene el peso cuadrático de la influencia total. No se infiere de ella una separación típica bajo la ley sin ponderar.
