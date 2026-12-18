# Localizar en presencia de una discrepancia anterior

## 1. Dos recortes a tiempos distintos

Bajo (CU) tomamos la pareja ordinaria simultánea $\rho,\rho+\delta$ en un compacto interior. Usamos los perfiles $h^-,h^+$ en ese orden, y la diferencia no decreciente $D=h^- -h^+$. Las dos alturas se reanclan por separado en una fila fija al tiempo $-T$ antes de consultar los relojes posteriores. Se propagan esas anclas en la losa. La estacionariedad se refiere a los gradientes o a los perfiles reanclados y los niveles aditivos no intervienen en las elecciones. Ponemos
$$
 n\ge1,\quad M\ge1,\quad R=Mn,\quad T=R^{3/2},\quad
 z=\delta\sqrt n,\quad \delta\sqrt R\le1 .
$$
Aquí $n,M$ son enteros. Tomamos $D_0$ suficientemente grande con $D_0/\sqrt R$ suficientemente pequeño y $W$ la ventana de filas de radio $C_0 D_0 R$ alrededor de $-cT$, $c=v'(\rho)$, con $C_0$ fijo grande. Sean
$$
 \begin{aligned}
 U&=\{\operatorname{osc}_W D(-T)>0\},\\
 G&=\{\text{ambos elegidos a cada entero de }[0,2R]
                \text{ a tiempo cero parten en }W\text{ a tiempo }-T\}.
 \end{aligned}
$$
Cada elegido es el inferior para su propia pendiente. Se tiene
$$
 \begin{aligned}
 \mathbb P(U)&\le C z\sqrt{D_0 M},\\
 \mathbb P(U\cap G^c)&\le C_q D_0^{-q} z\sqrt{D_0 M},\\
 \sup_{0\le x<R}\mathbb P\{Z_x>0,\ U^c\}
                  &\le C_q D_0^{-q} z\sqrt{D_0 M}\qquad(q>0),
 \end{aligned}
 \tag{RecorteRaro}
$$
donde $Z_x$ es la masa normalizada del bloque $(x,x+n]$ como en [comparadores](comparadores.md). Los supremos sobre $x$ se toman en enteros.

La primera cota es (Corto) de [bloque](../bloque.md). Para la tercera aplicamos (Fuera) a los elegidos exteriores del bloque con $t=T$. Si están en sus respectivos radios $D_0 R$ alrededor de sus características, ambos están en $W$ pues $\delta T\le R$ y $v'$ es localmente Lipschitz. Por (Rastro) el suceso positivo implica entonces $U$. Esto da la cota con el factor indicado.

Para la segunda, por orden en cada árbol basta probar los dos destinos extremos. Para cualquiera de las dos pendientes y cualquiera de estos destinos usamos (HaciaAtras) de [celdas §3](../celdas.md) con $t_0=T$, $a_0=D_0 R$. El fallo se cubre, salvo un nulo, por pruebas $E_j$ de sólo los relojes en $[-2^{j+1}T,0]$ con costos $\le C_p (2^{j/12}D_0)^{-p}$, para $j\ge0$ y cualquier $p>0$. Aplicamos (Raro) de [bloque §1](../bloque.md) al suceso positivo **en $W$ al tiempo $-T$**, con horizonte $(2^{j+1}-1)T$ hacia su pasado. La prueba $E_j$ puede usar también el futuro de $-T$. Sólo se pide su cota condicional dado el pasado hasta $-2^{j+1}T$, aquí igual a la incondicional. Así
$$
  \mathbb P(U\cap E_j)
     \le C_p (2^{j/12}D_0)^{-p/2}
             \delta\sqrt{D_0 R+2^{2j/3}R+2^j\delta T}.
$$
Al sumar se obtiene (RecorteRaro). Se usaron $\delta T\le R$ y la constante uniforme de (Corto). La segunda línea controla incluso los destinos cuya discrepancia presente sea nula. Para ellos no serviría aplicar (Fuera) al bloque presente.

## 2. Dos comparadores con un pasado independiente

Fijemos $H\ge C_1 D_0$ con $H/\sqrt R$ suficientemente pequeño. En el tiempo $-T$ tomamos **otra pareja** ordinaria simultánea de pendientes $\rho\pm H/\sqrt R$, independiente del pasado original y de los relojes futuros. La hacemos evolucionar con los mismos relojes que la pareja original hasta cero. Su ley conjunta al final es estacionaria y es independiente de $U$. Dentro de cada par el orden se conserva. Entre pares no se presupone orden global.

Sea $\widehat G$ el suceso de que para cada destino de $[0,2R]$ los dos elegidos auxiliares parten en una ventana $\widehat W$ de radio $C_2 H R$ alrededor de $-cT$ y a lados estrictamente opuestos de $W$, el de mayor pendiente a la izquierda. Para constantes $C_1,C_2$ grandes,
$$
            \mathbb P(U\cap\widehat G^c)\le C e^{-d H^3}\mathbb P(U).
 \tag{Flancos}
$$
En efecto la distancia de las respectivas características a la central en el corte anterior es entre $\kappa H R$ y $\Gamma H R$ por (CU). Aplicamos (TuboLosa) de [losa §1](../tasas/losa.md) a cada una en su propia dirección, en los dos destinos extremos, con parámetro $\epsilon H^2$ para $\epsilon$ fijo suficientemente pequeño. La independencia de la pareja auxiliar completa respecto de $U$ da el factor anunciado.

En $G\cap\widehat G$ los elegidos hacia **el mismo destino** quedan ordenados en todos los cortes, de izquierda a derecha,
$$
             \widehat h^+,\quad h^+,\quad h^-,\quad \widehat h^- .
 \tag{OrdenCuatro}
$$
Los dos internos están ordenados en el origen por el crecimiento de $D$. En efecto si el origen de $h^+$ estuviera más a la derecha, intercambiar las trayectorias no disminuiría la suma por ese crecimiento. Serían también óptimas en la otra asignación, contradiciendo la elección inferior para $h^+$. Los dos externos están ordenados por construcción en el origen. El orden se conserva porque las líneas no se pueden invertir sin encuentro y, hacia el mismo destino, un encuentro obliga a un sufijo común por el desempate inferior.

Para realizar consultas condicionales se recortan de antemano las dos entradas verdaderas a $W$ y las dos auxiliares a $\widehat W$. En $G\cap\widehat G$ se conservan todos los elegidos sin recorte en esos destinos. Las consultas desde las cuatro entradas recortadas tienen relojes frescos dado el pasado de las dos parejas. La afirmación no incluye condicionar en $G$ o $\widehat G$.

