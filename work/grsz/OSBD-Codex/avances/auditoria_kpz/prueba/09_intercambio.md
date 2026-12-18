# Dos inserciones y una cuenta por niveles

Vamos a controlar la covarianza de una actividad con una función de alturas relativas. El antecedente de integración por partes en otro modelo es Gu, Quastel y Xian, [*Height function covariance and point-to-line coalescence in the directed landscape*, v1, §2.3](https://arxiv.org/pdf/2611.33444). Aquí derivamos la fórmula directamente de los relojes de Poisson. El cálculo se hace primero a horizonte finito, en la ley estacionaria ordinaria de gradientes enteros.

## Capas continuas

Sea $h=(h_a)$ una lista finita de alturas terminales en filas y tiempos deterministas. Anclamos antes del intervalo que modificaremos, dejando una unidad adicional al comienzo para cambios de tiempos. Para una marca de prueba en $(i,u)$ usamos $h^i$ y $A=h^i-h$ como en (Capas). Si el tiempo de una coordenada precede a $u$, su respuesta es cero. Sea $\Phi$ función de alturas relativas, continua de crecimiento a lo sumo polinómico. Escribimos
$$
 \begin{aligned}
 \mathcal P_a(h,A)&=\int_0^{A_a}\Phi(h+(A-w)^+)\,dw,\\
 \mathcal P_{b\setminus a}(h,A)&=\int_0^{A_b}
        \mathbf1_{\{w\ge A_a\}}\Phi(h+(A-w)^+)\,dw,\qquad
 K_{\mathcal P}(u)=\mathbb E\sum_i\mathcal P(h,h^i-h).
 \end{aligned}
 \tag{Potenciales}
$$
El signo positivo se aplica por coordenadas. En la segunda integral se cobra la coordenada $b$ mientras la $a$ permanece quieta al recorrer los niveles de mayor a menor $w$.

Para dos inserciones en filas $i,l=i+1$ en el orden de los superíndices usamos
$$
 H=h^{li}=h^i\vee h^l,\quad U=H-h^i,\quad X=H-h^l,\quad
 d=h^{il}-H,\qquad m_i=f_i(u-)+f_l(u-)
$$
con $f_i=f(\eta_i)$. Toda coordenada en esos recorridos está entre $h_a$ y $h_a+m_i$. Con $b_i,b_l$ las alturas en el corte anterior, sean $b_i',b_l'$ las producidas en sus respectivas filas por las marcas simples y $P_i^a$ el premio futuro sin altura de entrada. Para destinos posteriores a $u$,
$$
 \begin{aligned}
 L_a&=b_i'+P_i^a,\qquad R_a=1+b_i'+P_l^a,\\
 X_a&=(L_a-h_a^l)^+,\qquad d_a=(R_a-H_a)^+,\qquad
 D=(1+b_i'-b_l')^+ .
 \end{aligned}
 \tag{Datos-arista}
$$
En este cálculo $L_a$ designa la opción desde la fila izquierda. Como $b_l'\ge1+b_i$, $0\le d_a\le D\le f_i$ y $0\le X_a\le f_i$. Se tiene $U_a>0\Rightarrow d_a=D$.


Entre épocas terminales, la variación de $K_{\mathcal P}$ se obtiene integrando en $u$ la suma de esperanzas sobre las aristas de
$$
   \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
 \tag{Rutas}
$$
La prueba de (Intercambio) vale con integrales continuas. Al cruzar la marca real de $i$ o la de $l$ los cambios integrados por (Inserción) dan
$$
 \mathcal P(H-U,U+d)-\mathcal P(H-U,U)
      -\mathcal P(H-X,X+d)+\mathcal P(H-X,X).
$$
En el primer recorrido se cumple que $(U+d-w)^+=(U-(w-D))^+$ para $w>D$, y que es $U+(d-w)^+$ para $0<w<D$. Primero se recorre $U$, luego $d$. En la segunda clase de potencial la condición de que $a$ esté quieta también se conserva en cada recorrido, salvo extremos de medida cero. Esto prueba (Rutas).

En el paso por un tiempo terminal se agrega por separado el cambio al suprimir las respuestas en los destinos de esa época. Para el valor terminal de un potencial que cobra una coordenada leemos su límite desde la izquierda. Estas integraciones son absolutamente convergentes en todo horizonte fijo. Las amplitudes a tiempo determinista tienen momentos de todos los órdenes por (Gradiente), las alturas relativas por (Cruda) y suma de gradientes. En una unidad a partir de $s$ el supremo de $f_i$ está acotado por $1+(h_{i-1}(s+1)-h_i(s))^+$. El efecto de una inserción en un destino distante requiere una cadena de avances desde esa fila hasta el destino, omitiendo a lo sumo dos avances provistos por las marcas de la cuenta. Para distancia $m$ en duración acotada por $t_*$, su probabilidad es a lo sumo $C(1+m)^2(1+t_*)^m/(m-2)!$ para $m\ge2$ por enumeración de los avances omitidos. Con Hölder las series en las filas son sumables, lo que justifica también pasar en los bordes de los intervalos.


## Áreas de contacto

Para cualquier par ordenado de coordenadas distintas ponemos
$$
        I_{ak}=\int_0^{(d_k-d_a)^+}\min(X_a,X_k+s)\,ds .
 \tag{Área}
$$
Si el corte es posterior a cualquiera de los dos destinos, $I_{ak}=0$ porque la correspondiente respuesta es nula. Para $\mathcal P_a$ se leen los dos recorridos de (Rutas) a la altura $H_a+z$ de la coordenada que paga, $-X_a<z<d_a$. Las otras coordenadas descontadas por $H_k$ son
$$
 C_k(z)=\begin{cases}\max(-X_k,z),&z<0,\\
                   (d_k-d_a+z)^+,&z>0,\end{cases}
       \qquad A_k(z)=\max(-X_k,d_k-d_a+z) .
$$
Si $d_k\ge d_a$, $A_k-C_k$ es no negativa y su integral es $I_{ak}$. En efecto sólo aporta $z<0$, donde integramos el indicador $z+s>-X_k$ para $0<s<d_k-d_a$ sobre $-X_a<z<0$. Si $d_k<d_a$, integraremos $C_k-A_k\ge0$. Para $0<s<d_a-d_k$, aportan la longitud con $z-s>-X_k$ en $(-X_a,0)$ y la longitud con $-X_k<z-s<0$ en $(0,d_a)$. Como $s\le d_a$, suman $\min(X_k,X_a+s)$. La integral es $I_{ka}$. La propia coordenada coincide.

En particular, si $\Phi=Y^{p-1}$, $Y=h_F-h_G-b_*$ para dos coordenadas y una constante $b_*$, el módulo de (Rutas) para $\mathcal P_a$ está acotado por
$$
 (p-1)(|Y|+2m_i)^{p-2}
    \sum_{k\in\{F,G\},\ k\ne a}(I_{ak}+I_{ka}) ,\qquad p=2,4,\ldots .
 \tag{Peso-áreas}
$$
Para coordenadas simultáneas con $a$ a la izquierda de $k$, (Orden-X) da $I_{ka}=0$. La estimación absoluta no requiere esa orientación, ni igualdad de épocas.


## Un máximo no decreciente

Hasta la primera de las dos épocas terminales de $a,k$, sea $P_x^a(v)$ el premio futuro desde $(x,v)$ y $h_a$ el valor terminal en una misma realización. Movamos el corte $v$ y escribamos
$$
 \mathcal M(v)=\max\{h_x(v)+P_x^a(v):\
     P_x^a(v)>-\infty,\quad P_x^k(v)<P_x^a(v)+h_k-h_a\}.
 \tag{Máximo-estricto}
$$
Vale $-\infty$ si el conjunto es vacío y siempre es $\le h_a$. Es no decreciente en $v$. Siguiendo una continuación óptima hacia $a$, el puntaje en el siguiente corte no baja. Si se perdiera la desigualdad estricta se podría usar el mismo prefijo y una continuación a $k$, contradiciendo la desigualdad en el primer corte. Este argumento no usa monotonía espacial de las diferencias de premios a tiempos distintos.

Cuando $I_{ak}>0$, $X_a>0$ y $d_k>d_a$. Al agregar las marcas $i,l$ en ese orden, por (Datos-arista) los nuevos valores son
$$
             h'_a=b_i'+P_i^a+d_a,\qquad h'_k=1+b_i'+P_l^k ,
$$
con los premios del corte posterior. El máximo estricto en el nuevo ambiente salta en la **segunda** marca desde un valor $\le h_a$ hasta $h'_a-d_a$. En efecto, después de esa marca la fila $i$ califica porque
$$
                  b_i'+P_i^k\le h'_k-d_k<h'_k-d_a .
$$
Antes de ella los dos premios futuros desde $i$ son $P_i^a+d_a$ y $1+P_l^k$, dando igualdad en la comparación de premios. La fila $l$ no califica en ninguno de los dos cortes, pues $1+b_i'+P_l^a\le h'_a$ y al retroceder la marca ambos premios desde $l$ aumentan en uno si son finitos. Las demás filas conservan los puntajes originales hacia $a$, a lo sumo $h_a$. Finalmente $h'_a-d_a-h_a\ge X_a$. Para $f_i\le b$ entero se atraviesan al menos $X_a$ niveles enteros en $[h'_a-2b,h'_a]$, cada uno estrictamente superior al máximo previo y a lo sumo el posterior. En efecto $X_a,d_a\le b$. Se tiene además $I_{ak}\le b X_a$.


## Realizar el par en los relojes ordinarios

Sea $K_i(u)$ el número de marcas en $(u-1,u)$ que son antecesoras de $(i,u)$ por cadenas de tiempo creciente con saltos de fila de módulo a lo sumo uno, incluidas permanencias. Tenemos $\mathbb P(K_i(u)>b)\le Ce^{-d b}$. La probabilidad de una cadena de $m=\lfloor b/10\rfloor$ marcas es $\le3^m/m!$ por las palabras leídas desde el extremo. Sin tal cadena basta el conteo en una banda de $2m+1$ filas y Chernoff.

En el suceso $K_i(u)\le b$ contraemos los tiempos de las antecesoras por el factor $1-\varepsilon$ con $\varepsilon=1/(b+1)$ desde el comienzo de la unidad. Quedan en su orden relativo todas las marcas de filas iguales o contiguas. En efecto una marca vecina anterior a una movida también se habría movido si estuviera en la unidad. Las otras marcas sólo pueden cruzarse con operaciones que conmutan. El conjunto de antecesoras es recuperable en la imagen por la misma definición, con lo que el cambio es inyectivo y preserva el estado en el corte.

La densidad de la ley imagen restringida es $\le(1-\varepsilon)^{-b}\le\mathrm e$ respecto de la ley de Poisson. Basta condicionar en el exterior de las $2b+3$ filas centradas en $i$ durante la unidad y en los conteos interiores por fila. Para determinar el éxito y la lista de marcas movidas basta explorar hasta $b+1$ antecesoras. En los símplices de tiempos ordenados, de densidad constante, se parte según los órdenes y la sublista a mover. En cada pieza el jacobiano es $(1-\varepsilon)^{K_i(u)}$. Por inyectividad no se paga el número de piezas.

Queda un hueco de duración $\varepsilon$ antes de $u$ en las filas $i-1,i,l$. Colocamos la marca de $i$ uniformemente en ese hueco y la de $l$ en $u$. La primera conmuta con las restantes marcas entre las dos. Se conserva por tanto el salto probado en (Máximo-estricto). El cambio de medida y la densidad uniforme cuestan a lo sumo $\mathrm e(b+1)$ en la integral en los dos tiempos. Aplicando (Inserción) a pares, cada segunda marca real tiene a lo sumo una primera posible, la última de $i$ anterior a ella. Los saltos se miden con los mismos valores terminales en la realización de llegada. Por monotonía, el número total de niveles atravesados en la ventana de $2b+1$ niveles es a lo sumo $2b+1$, aunque se cuenten todas las filas y todas las épocas anteriores a ambos destinos. Así para cualquier intervalo finito $J$ de esas épocas,
$$
 \int_J\mathbb E\sum_i I_{ak}\,
       \mathbf1_{\{f_i(u-)\le b,\,K_i(u)\le b\}}\,du
                    \le \mathrm e\, b(b+1)(2b+1).
 \tag{Niveles}
$$
Esta desigualdad permanece cierta al aumentar el horizonte por monotonía de las integrales.

Cuando todos los destinos de un peso $Y=h_F-h_G-b_*$ se leen después de la operación, la contracción preserva sus alturas y la doble inserción cambia $Y$ a $Y'$ a distancia a lo sumo $2b$ si $m_i\le b$. En la integral anterior con ese corte más estricto podemos mantener el peso $(|Y|+2m_i)^{p-2}$ mayorándolo antes de quitar restricciones por $(|Y'|+4b)^{p-2}$. Para cada realización de llegada el peso es entonces el mismo, con ley ordinaria en la integral de pares. Obtenemos
$$
 \begin{aligned}
 &\int_J\mathbb E\sum_i I_{ak}(|Y|+2m_i)^{p-2}
        \mathbf1_{\{m_i\le b,\,K_i(u)\le b\}}\,du\\
 &\hspace{15mm}\le \mathrm e\, b(b+1)(2b+1)\mathbb E(|Y|+4b)^{p-2}.
 \end{aligned}
 \tag{Niveles-peso}
$$
Usamos $x^0=1$ también para $x=0$. En particular para $p=2$ no hay restricción de posición de los tiempos de $F,G$ respecto de la operación, sólo la de los dos destinos del área concreta.

