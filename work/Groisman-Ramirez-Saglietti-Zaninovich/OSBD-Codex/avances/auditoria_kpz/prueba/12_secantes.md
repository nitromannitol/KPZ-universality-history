# Discrepancias y separación de secantes

Usamos una terna de pendientes $r_1<r_2<r_3$ en un compacto interior, $\alpha=r_2-r_1$, $\beta=r_3-r_2$. Los tres equilibrios están acoplados en orden con los mismos relojes. En tiempo ordinario sean
$$
 \begin{aligned}
 a_i&=\eta_i^2-\eta_i^1,\qquad & A_i&=f(\eta_i^2)-f(\eta_i^1),
 &u_a&=\frac{v(r_2)-v(r_1)}{\alpha},\\
 b_i&=\eta_i^3-\eta_i^2, & B_i&=f(\eta_i^3)-f(\eta_i^2),
 &u_b&=\frac{v(r_3)-v(r_2)}{\beta}.
 \end{aligned}
$$
Éstas son las masas de discrepancias por clase y sus transferencias cuando suena la fila $i$, y las dos secantes a comparar. Se tiene $0\le A_i\le a_i$, $0\le B_i\le b_i$ y $A_i>0$ implica $\eta_i^2>0$ y por tanto $B_i=b_i$.

## Flujo por el generador

Se cumple
$$
                     \mathbb E B_0 a_1=\alpha\beta(u_b-u_a).
 \tag{Flujo-pares}
$$
En efecto para $k\ge1$ la estacionariedad de $b_0a_k$ da
$$
       0=\mathbb E\big[(B_{-1}-B_0)a_k+b_0(A_{k-1}-A_k)
                           -\mathbf1_{\{k=1\}}B_0A_0\big] .
$$
El último término se debe al salto simultáneo de los dos factores en la marca de cero cuando $k=1$. La compensación es integrable por (Gradiente). Sumando hasta $N$, trasladando y usando $(b_0-B_0)A_0=0$ obtenemos
$$
                 \mathbb E B_0 a_1=\mathbb E[B_0 a_{N+1}-b_0 A_N].
$$
La terna a tiempo fijo es función equivariante de los relojes independientes por filas. Las esperanzas de productos se factorizan en el límite cuando la distancia tiende a infinito, aproximando cada variable en segunda norma por su proyección sobre bandas finitas de filas. Las medias de $a,b$ son $\alpha,\beta$ y las de $A,B$ son $\alpha u_a,\beta u_b$ por la corriente. Resulta (Flujo-pares). Esta demostración usa la integrabilidad cuadrática ya obtenida.

## Qué parejas hay que cobrar

En cada sitio las unidades $b$ preceden a las $a$. Cada clase está ordenada por llegada con las primeras delante. En una marca se pasan a la derecha las primeras $B_i$ y las primeras $A_i$ a la cola de su respectiva clase. Una $a$ jamás pasa a una $b$, pues si alcanza su sitio la otra queda delante, y si la $a$ sale de un sitio todas las $b$ de ese sitio también salen. En el salto de $i$ se adelantan exactamente $B_i a_{i+1}$ parejas, evaluadas antes de la marca.


Para seguir las unidades en $[-T,0]$ con anclas enteras al inicio usemos fronteras $K_i^a=h_i^1-h_i^2$, $K_i^b=h_i^2-h_i^3$. Las etiquetas de clase $a$ presentes en $i$ son los enteros en $(K_{i-1}^a,K_i^a]$, con las mayores delante. En un salto baja $K_i^a$ en $A_i$, trasladando precisamente esos números a la fila siguiente, y análogamente para $b$. Las densidades positivas en los dos extremos temporales y la monotonía de las fronteras en tiempo aseguran que todas las etiquetas estén representadas siempre.

En el suceso $\mathcal H$ de que $0,2n$ admitan el mismo origen óptimo $z$ a tiempo $-T$ bajo el equilibrio intermedio, comparando los dos puntajes óptimos con los mismos caminos en los otros equilibrios,
$$
         K_0^a(0)\ge K_z^a(-T),\qquad K_{2n}^b(0)\le K_z^b(-T).
$$
Por tanto todas las $a$ en $(0,n]$ al final estaban estrictamente a la derecha de $z$ al principio. Todas las $b$ en $(n,2n]$ al final estaban en $z$ o a su izquierda. Cada pareja de esas dos listas ha tenido un adelantamiento.

Escribimos $a(I)=\sum_{i\in I}a_i(0)$ y análogamente $b(I)$. Asignemos todo adelantamiento en la losa a la fila **final** de su unidad $a$. La intensidad media por fila es la misma que al asignar a la fila del salto. En efecto si $D_{i,k}$ cuenta lo enviado desde $i$ a $k$, el seguimiento es equivariante por traslación porque el ancla sólo renumera las etiquetas. Así $\sum_i\mathbb E D_{i,0}=\sum_i\mathbb E D_{0,-i}$ por Tonelli y traslación. Por compensación y (Flujo-pares) obtenemos
$$
         \mathbb E[\mathbf1_{\mathcal H} a((0,n])b((n,2n])]
                       \le nT\alpha\beta(u_b-u_a).
 \tag{Adelantamientos}
$$
La asignación a la fila final evita pagar el diámetro que pueden recorrer las unidades.

## Dos escalas para el bloque

Tratemos conjuntamente $L(m)=\log^{3/2}(2+m)$ y $L(m)=1$. Suponemos
$$
                 \|S_m-rm\|_4\le C\sqrt m\,L(m)
$$
con uniformidad local. Está probado con el primer $L$ por (Orden). Para $Z=S_m$ el residuo de (Balance-umbral) satisface por Markov
$$
     R_l(u)\le\operatorname{Var}(\mathbf1_{\{Z>l\}})
                \le C\left(1+\frac{|l-rm|}{\sqrt m L(m)}\right)^{-4}.
$$
La suma de las raíces cuesta $C\sqrt m L(m)$. Con $R=\lceil (mt/L(m)^2)^{1/3}\rceil$ a $t\ge m^2 L(m)^2$, y la cota uno para el resto, obtenemos para cualquiera de los dos desempates
$$
             \lambda_m(t)\le C\left(\frac{m^2 L(m)^2}{1+t}\right)^{1/3}.
 \tag{Bloque-umbral}
$$


Sean $h=\min(\alpha,\beta)\le1$,
$$
 n=\lceil C_0 h^{-2} L(1/h)^2\rceil,\qquad T=C_1 n^2 L(n)^2 .
$$
Con probabilidad al menos $3/4$ hay al menos $\alpha n/2$ unidades $a$ en la primera mitad y $\beta n/2$ unidades $b$ en la segunda. Basta que los cuatro bloques de gradientes correspondientes estén dentro de $hn/4$ de sus medias. La probabilidad de fallo es $\le C L(n)^4/(h^4 n^2)$, pequeña uniformemente tomando $C_0$ grande, pues $L(n)/L(1/h)\le C(1+\log C_0)^{3/2}$. Luego con $C_1$ grande se tiene $\mathbb P(\mathcal H)\ge3/4$ por (Bloque-umbral). Aplicando (Adelantamientos) a la intersección, cuya probabilidad es al menos $1/2$, resulta
$$
           u_b-u_a\ge n/(8T)\ge d h^2 L(1/h)^{-4}.
 \tag{Secantes}
$$
Por convexidad, aplicando este argumento con el precio intermedio igual al punto medio, para $0<\Delta\le1$ deducimos
$$
     v'(r+\Delta)-v'(r)\ge d\Delta^2 L(1/\Delta)^{-4}
                      \ge d'\Delta^3 .
 \tag{Separación}
$$
Usamos por ahora la versión con logaritmos. El paso ulterior a $L=1$ requiere probar la cuarta norma de orden raíz sin pérdida.

