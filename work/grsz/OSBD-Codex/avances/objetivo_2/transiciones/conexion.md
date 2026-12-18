# Ley de varias secciones de Airy unidas por puentes

## 1. La entrada unida

Con las convenciones de [tubos](tubos.md), sea $t\ge s$, $B=t/s$, $1\le D\le(\log t)^{1/3}$ y $W=JD$ para $J\ge1$ fijo. Sean $l$ centros ordenados $b_1<\cdots<b_l$, en la red de $s$, y alturas $a_i$ con
$$
   |b_i|\le C_0 B^{2/3},\qquad |a_i|\le C_0 D^2,\qquad
      d_1D\le b_{i+1}-b_i-2W\le d_2D
 \tag{HuecosFijos}
$$
con $0<d_1\le d_2$ constantes. En el intervalo $I_i=[b_i-W,b_i+W]$ ponemos
$$
                   F(b_i+x)=a_i+U_i(x),\quad |x|\le W ,
$$
con $U_i$ copias independientes de la primera línea parabólica. Se completa un perfil continuo en los huecos por puentes brownianos de varianza dos entre los extremos observados y en las dos semirrectas exteriores por incrementos brownianos libres de la misma varianza, con todas esas fuentes independientes entre sí y de las líneas. Se usa todo el continuo para generar el perfil, también cuando después lo leemos en la red.

Para $Q_A,Q_R$ de [tubos §3](tubos.md), con núcleos $D_t,R_1$ independientes de $F$, y una barrera superior $g$ activa sólo en $|y|\le C_0 B^{2/3}$ sobre la red $\Delta_s\mathbb Z$, con $|g(y)|\le B^{1/3}(\log t)^2$ en los puntos activos, vale
$$
 \begin{split}
  &\big|\mathbb P\{Q_A F\le g\}-\mathbb P\{Q_R F\le g\}\big|\\
  &\hspace{15mm}\le C l e^{-dD^3}+C B^{1/3} e^{C l D^3} t^{-\kappa}.
 \end{split}
 \tag{UnionAiry}
$$
Las constantes pueden depender de las de (HuecosFijos) y de $J$, además del compacto y redondeos comunes. Se escriben los factores en $l$ para que la prueba sirva también si $l$ crece conservando las cotas de (HuecosFijos). La maximización en $Q_R F$ usa todo el continuo.

## 2. Densidad y conexiones

Liberamos cada línea en su propia ventana ampliada de radio $2W$ como en [aire §§2–3](../cuantitativo/aire.md), con $p_u(v)=(4\pi u)^{-1/2}\exp(-v^2/(4u))$. Son leyes independientes incluso si las ventanas ampliadas se solapan. El costo de las aceptaciones es a lo sumo $e^{C l D^3}$. En las leyes aceptadas se truncan las alturas en los cuatro extremos de cada línea y el máximo de su segunda curva sobre $I_i$ por arriba como en aquella prueba, ahora después de las traslaciones verticales $a_i$. Se usa un mismo umbral $M=C' D^2$ en valor absoluto para las alturas de la primera línea, y como cota superior para las de la segunda. (CajaAiry) y el orden dan un costo total de truncación $\le C l e^{-dD^3}$.

Condicionalmente a los datos exteriores de todas las leyes liberadas, cada uno de los factores de (PuenteLibre) tiene denominador $p_{4W}(r_i-l_i)$ con $l_i,r_i$ los extremos exteriores ya trasladados. Quedan los dos factores laterales $b_{i,-}(v_i)$ y $b_{i,+}(w_i)$ del intervalo $I_i$, donde $v_i,w_i$ son las alturas en sus dos extremos interiores. Están soportados en $[-M,M]$, con variación total y norma uniforme $\le C W^{-1/2}$. Queda asimismo la condición de superar en $I_i$ la segunda curva trasladada.

Al escribir la ley conjunta en términos de una única medida $\mu$ de browniano bilateral más Lebesgue vertical en las coordenadas de $s$, aparece además el factor
$$
              \prod_{i=1}^{l-1}
                 \frac{1}{p_{\delta_i}(v_{i+1}-w_i)},\qquad
              \delta_i=b_{i+1}-b_i-2W .
 \tag{DividirPuentes}
$$
En efecto en la descripción previa se comienza cada intervalo con medida de Lebesgue y se usan los incrementos brownianos libres en él, además de las restricciones y factores indicados. En los huecos se insertan puentes condicionales a las dos alturas. En la ley $\mu$ sólo se dispone de una medida de Lebesgue inicial y cada conexión tiene la densidad gaussiana de su incremento y la misma ley de puente condicional. Se debe, pues, dividir por las densidades de las conexiones. Las dos prolongaciones exteriores ya tienen la ley de $\mu$ condicionada en el resto.


## 3. Representación por umbrales inferiores

Para un hueco de longitud $\delta_i$ usamos una función suave de corte $\theta$ igual a uno en $[-M,M]$, cero fuera de $[-M-1,M+1]$ y con derivada uniformemente acotada. El factor
$$
                L_i(w,v)=\frac{\theta(w)\theta(v)}{p_{\delta_i}(v-w)}
$$
tiene derivada mixta de primera en cada variable con norma integral $\le e^{C D^3}$. En efecto en el soporte el exponente en la inversa de la densidad es $O(D^4/D)$ y tanto las derivadas como el área aportan a lo sumo un factor polinómico en $D$. Por dos integraciones,
$$
      L_i(w,v)=\int \mathbf1_{\{w\ge u,\ v\ge z\}}
                        (\partial_1\partial_2 L_i)(u,z)\,du\,dz .
$$
Las funciones $b_{i,\pm}$ son también integrales de umbrales inferiores contra sus medidas de Stieltjes con signo, después de elegir versiones continuas por la derecha. Este cambio es inocuo por las marginales Lebesgue de $\mu$. Los productos de umbrales sobre un mismo extremo se reducen a un único umbral máximo. Se pueden cambiar todas las comparaciones estrictas con la segunda curva por débiles por integración en la traslación vertical.

La ley restringida aplicada a la prueba de salida se expresa por lo tanto mediante integrales
$$
          \int\mathbf1_{\{h\ge f\}}\mathbb P(Q h\le g)\,\mu(dh)
$$
donde $f$ es la segunda curva trasladada en cada $I_i$ levantada en los extremos por los umbrales y vale $-\infty$ fuera de la unión. Es semicontinua superior y satisface $f\le M+1$ y $f\ge-M$ al menos en los extremos. El costo en variación total de la mezcla condicional, incluyendo los inversos de los denominadores $p_{4W}(r_i-l_i)$, se acota por $e^{C l D^3}$. Se ha usado que $|r_i|,|l_i|\le M$ en la restricción exterior. Las integrales son absolutamente integrables contra esas medidas finitas, para $t,l$ fijos, por un punto de prueba superior activo y un extremo de un intervalo, como en [aire §3](../cuantitativo/aire.md). La barrera vacía se compara directamente.

Aplicamos el cambio de escala $x=B^{2/3}x'$, $h(x)=B^{1/3}h'(x')$. Conserva la ley de los incrementos en las nuevas coordenadas y la medida vertical aporta $B^{1/3}$. La red pasa a ser $\Delta_t\mathbb Z$. Las barreras transformadas cumplen las condiciones de (PruebasPotencia) de [transición](../cuantitativo/transicion.md) a duración $t$ con cota $(\log t)^3$ para las posiciones y alturas requeridas, pues $D\le(\log t)^{1/3}$ y $B\ge1$. Por ello la diferencia de cada integral para las dos elecciones de $Q$ es a lo sumo $C B^{1/3}t^{-\kappa}$. Esta es una aplicación a barreras deterministas una vez fijados todos los datos de la mezcla, independientes de la transición. El costo de la mezcla, los factores de aceptación y el costo inicial de truncar las leyes aceptadas prueban (UnionAiry).


## 4. Alturas con incrementos acotados

En (HuecosFijos) se puede reemplazar la condición sobre las alturas por
$$
            |a_i|\le(\log t)^2,\qquad
                   |a_{i+1}-a_i|\le C_0 D^2 .
 \tag{AlturasVecinas}
$$
En efecto se truncan los cuatro extremos de la línea $i$ en $[a_i-M,a_i+M]$ y su segunda curva a nivel superior $a_i+M$, con el mismo costo bajo la ley aceptada. El denominador del puente libre sólo usa la diferencia de los extremos de la misma línea. En cada conexión del §3 usamos cortes separados alrededor de $a_i$ y $a_{i+1}$. En su soporte $|v-w|\le2M+2+C_0D^2$ así que la misma norma integral de la derivada mixta es válida. Las cotas superior y de punto testigo para la barrera en las coordenadas largas quedan dentro de $(\log t)^3$ para $t$ suficientemente grande. Todos los costos conservan la forma de (UnionAiry).

