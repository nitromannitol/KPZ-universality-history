# Antepasado común y adelantamientos

**Sin (CU), para pendientes en un compacto de $(-\infty,r_*)$.** La identidad de [A, §4](../../../notas/A/OSBD_integrabilidad_bulk.md) mide la diferencia de velocidades de dos especies de discrepancias por la intensidad de sus adelantamientos. La usamos en sentido cuantitativo. Si los destinos de una ventana tienen el mismo antepasado en el equilibrio intermedio, cada par bien ordenado en la ventana final debió adelantarse después de aquel corte. Esto permite pagar un tiempo polinómico por los encuentros, sin imponer una palabra de relojes de probabilidad exponencialmente pequeña.

## 1. Etiquetas

Sean $\rho_1<\rho_2<\rho_3$ y $\alpha=\rho_2-\rho_1$, $\beta=\rho_3-\rho_2$. Usamos la ley conjunta estacionaria ordenada con relojes comunes de los tres equilibrios de [límite de colas §1](limite_colas.md). Se obtiene simultáneamente por promedios desde el producto y luego se extiende al tiempo bilateral. Sean $a_i=\eta_i^2-\eta_i^1$, $b_i=\eta_i^3-\eta_i^2$, y $A_i,B_i$ sus partes transferidas en una marca, calculadas con las mismas diferencias de $f$. Se tiene
$$
        0\le A_i\le a_i,\qquad 0\le B_i\le b_i,\qquad
                         A_i>0\Longrightarrow B_i=b_i .
$$
La última propiedad se debe a $\eta_i^2>0$ cuando $A_i>0$. En un sitio se ponen las unidades $b$ delante de las $a$, por clase en orden de llegada, y se mueven primero las de delante. Una unidad $a$ no puede adelantar a una $b$ y una $b$ pasa a las $a$ presentes en su sitio de llegada. No hay doble conteo de un mismo par. En la marca en $i$ se cuentan así $B_i a_{i+1}$ adelantamientos.


En una losa se usan anclas al principio, fijas para todo el cálculo, y se ponen
$$
               K_i^a=h_i^1-h_i^2,\qquad K_i^b=h_i^2-h_i^3 .
$$
Se toman alturas enteras. A cada instante las etiquetas de clase $a$ del sitio $i$ son los enteros de $(K_{i-1}^a,K_i^a]$ y análogamente para $b$. La actualización disminuye las dos fronteras de $i$ en $A_i,B_i$ respectivamente, mandando los números mayores a $i+1$. Las densidades positivas aseguran que se representan todas las etiquetas simultáneamente durante el intervalo. Basta comprobarlo en sus dos extremos y usar la monotonía en tiempo de las fronteras.

Con $u_a=(v(\rho_2)-v(\rho_1))/\alpha$, $u_b=(v(\rho_3)-v(\rho_2))/\beta$,
$$
                    \mathbb E B_0 a_1=\alpha\beta(u_b-u_a).
 \tag{FlujoPares}
$$
Verificamos el conteo de [A]. En la caja de llegadas $1,\ldots,N$ en tiempos $(0,N]$ anclamos todas las alturas en cero al inicio. En coordenadas divididas por $N$ las fronteras de etiquetas convergen uniformemente en probabilidad sobre compactos a $\alpha(x-u_a t),\beta(x-u_b t)$ respectivamente. En cada punto esto es la ley espacial de los gradientes más la ley de grandes números temporal de las corrientes en cero de [A, §3.1], esta última consecuencia de comparar con la recta dentro del cono usando la densidad espacial determinista. La uniformidad sigue por las dos monotonías y una malla finita. Por inversión las posiciones de las etiquetas $k,l$ con $|k|,|l|\le C N$, divididas por $N$, están uniformemente a distancia $o_{\mathbb P}(1)$ de $k/(\alpha N)+u_a t,l/(\beta N)+u_b t$, usando una caja espacial suficientemente grande de antemano.

Por [concavidad](concavidad.md), $u_b>u_a$. El par $(k/(\alpha N),l/(\beta N))$ de cada adelantamiento contado está a distancia $o_{\mathbb P}(1)$ de la imagen de $[0,1]^2$ por $(x,t)\mapsto(x-u_a t,x-u_b t)$, simultáneamente para todos, pues las etiquetas que pasan por la caja son $O_{\mathbb P}(N)$ en módulo por las fronteras. Recíprocamente para un punto de la malla en la imagen de $[\delta,1-\delta]^2$ hay cambio de orden entre $t-\epsilon$ y $t+\epsilon$ dentro de la ventana de llegadas con probabilidad tendiente a uno simultáneamente, por la aproximación uniforme de las posiciones. Basta $\epsilon>0$ fijo suficientemente pequeño según $\delta$, y las posiciones son no decrecientes. Se suma el área del paralelogramo dejando $\delta\downarrow0$. El número dividido por $N^2$ converge en probabilidad a $\alpha\beta(u_b-u_a)$. Las cuentas en celdas unitarias tienen segundo momento finito por (GradExp), Mecke y Cauchy–Schwarz con el número de marcas. Por la triangular las medias son uniformemente integrables. Compensando se obtiene (FlujoPares).

## 2. Desigualdad a tiempo finito

En el intervalo $[-T,0]$, supongamos que dos destinos $L<R$ al tiempo final tienen un mismo antepasado óptimo $z$ en el corte inicial, en el equilibrio de $\rho_2$. No se exige que los dos caminos posteriores a $z$ estén relacionados. Entonces
$$
            K_L^a(0)\ge K_z^a(-T),\qquad
            K_R^b(0)\le K_z^b(-T).
 \tag{BarrerasPares}
$$
En efecto en el primer camino el premio más la entrada da la altura exacta para el perfil intermedio, y es un minorante para la altura del primero. En el segundo camino la misma comparación con el tercer perfil invierte la desigualdad por el orden de la resta. Por las etiquetas, **cada** $a$ presente al final en $(L,R]$ estaba estrictamente a la derecha de $z$ al comienzo. Cada $b$ en el mismo intervalo estaba en $z$ o a su izquierda. Por lo tanto, toda pareja en la que la $b$ termina a la derecha de la $a$ ha tenido un adelantamiento en la losa. También es suficiente un empate final de sitio, aunque no lo usaremos.

Escribimos $a(I)=\sum_{i\in I}a_i(0)$ y lo mismo para $b$. Si $\mathcal H$ es el suceso de antepasado común entre $0$ y $2n$ a tiempo $-T$, tenemos
$$
       \mathbb E[\mathbf1_{\mathcal H}\,a((0,n])\, b((n,2n])]
                         \le n T\,\alpha\beta (u_b-u_a).
 \tag{ParesVentana}
$$
Para verlo asignamos cada adelantamiento de la losa a la fila de llegada de su unidad $a$ al **tiempo final**. La intensidad media por fila es la misma que al asignar a la fila del adelantamiento. En efecto por traslación, la suma sobre filas de partida de las medias de la masa enviada a una fila fija es la suma sobre destinos de la masa media enviada desde una fila fija. El seguimiento de las unidades por orden dentro de cada clase conmuta con traslaciones, aunque la numeración tenga un ancla. Se aplica Tonelli y (FlujoPares) por compensación. Así se pagan los adelantamientos con $a$ final en $(0,n]$ por el lado derecho de (ParesVentana), lo que basta por (BarrerasPares). En particular no aparece un costo por el diámetro de la región que pueden recorrer las parejas.

## 3. Módulo de potencia para el apoyo

Para toda terna en el compacto, si $h=\min(\alpha,\beta)\le1$, elegimos
$$
 n=\left\lceil C_0 h^{-4}\log^3(2/h)\right\rceil,\qquad
 T=C_1 n^9 .
$$
Por [BloquesLibres](dos_bloques.md) y Chebyshev, con probabilidad al menos $3/4$ hay $\ge\alpha n/2$ unidades $a$ en la primera mitad y $\ge\beta n/2$ unidades $b$ en la segunda al tiempo final. En efecto se usan los cuatro bloques de gradientes de los tres perfiles a tolerancia $hn/4$. El fallo se acota por $C\log^{3/2}(2+n)/(h^2\sqrt n)$ y se elige primero $C_0$ grande. Por [DensidadLibre](densidad.md) para la pendiente intermedia, la unión sobre $2n$ pares vecinos da probabilidad $\ge3/4$ de $\mathcal H$ eligiendo $C_1$ grande. Por tanto
$$
               u_b-u_a\ge n/(8T)\ge
                    d\,h^{32}\log^{-24}(2/h).
 \tag{SeparaPot}
$$
En particular, tomando tres pendientes consecutivas de pasos iguales y usando convexidad entre los extremos, obtenemos en todo compacto de velocidades interiores
$$
                  \boxed{\quad |R(x)-R(y)|\le C |x-y|^{1/33},
                        \qquad R=-g'.\quad}
 \tag{PotenciaG}
$$
En efecto para $2h=R(y)-R(x)>0$ pequeño, $y-x\ge u_b-u_a\ge d' h^{33}$, y para distancias de pendiente separadas de cero basta continuidad y monotonía estricta en el compacto. Se puede reemplazar $1/33$ por cualquier exponente menor que $1/32$ ajustando la constante. La conclusión es una cota unilateral para la regularidad de la forma. No controla el cociente $(y-x)/(R(y)-R(x))$ por arriba.

