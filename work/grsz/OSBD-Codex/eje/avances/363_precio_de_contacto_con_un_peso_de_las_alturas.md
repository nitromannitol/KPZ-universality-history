# Precio de contacto con un peso de las alturas

**15 de diciembre de 2026. Objetivo B.** Al usar el intercambio para comparar máximos en muchos instantes, una cota por el supremo de cada derivada mixta pierde la suma de los pesos. Conservamos el peso al modificar localmente el perfil y al integrar hacia el pasado.

## 1. Resultado ponderado

Trabajamos en equilibrio ordinario, $M=c^{-1/2}$ grande, $r=r(c)$. Sean $a=(x,t)$ y $b=(y,s)$ deterministas distintos con $x\le y$, $t\ge s$, $D_{ab}$ la cantidad $D$ de [276, §1] en el fondo de la arista, $d\lambda$ su medida sobre $u<s$, $f_b=1+\eta_y(s)^+$. Tomemos una lista finita cualquiera de alturas físicas a filas y tiempos deterministas. Escribimos $h$ también para su lectura en el **ambiente sin las inserciones**. Sea $\Psi$ un peso determinista no negativo, acotado, invariante por traslación común y tal que para algún $C_0$ fijo
$$
       \Psi(h)\le \exp(C_0\|h-h'\|_\infty/M)\Psi(h')                 \tag{1}
$$
para todas las lecturas enteras. Se permiten alturas antes, entre o después de las dos puntas. Con $K=\lceil(\log M)^{500}\rceil$ y $\mathcal E$ una cota $C\exp[-d(\log M)^{101}]$ que puede cambiar de línea a línea, se cumple
$$
 \boxed{\begin{aligned}
     \int D_{ab}\Psi\,d\lambda
            &\le C K^{1500} M^{-1}\mathbb E\Psi
                                  +\mathcal E\|\Psi\|_\infty,\\
     \mathbb E[f_b^2{\bf1}_{\{f_b>1\}}\Psi]
            &\le C K^{1500} M^{-1}\mathbb E\Psi
                                  +\mathcal E\|\Psi\|_\infty .
 \end{aligned}}                                                    \tag{2}
$$
Las constantes pueden depender de $C_0$. Son comunes en la lista, la función y las dos puntas. El resto es aditivo. No se divide por la esperanza de $\Psi$.

Trasladamos $s$ a cero. Para la primera estimación truncamos a $-N<u<0$ y usamos $C_i(z)$ y $\mu_z$ de [273, §1]. En todos los cambios de ambiente anclamos antes del mínimo de los tiempos de lectura, de las losas usadas y de los tiempos de inserción, en un instante determinista común a la integral truncada. Los relojes posteriores a esa ancla son ordinarios a entrada fija. Para comparar dos evoluciones se conserva esa entrada. La actualización por máximo no aumenta el supremo de las diferencias en altura con iguales relojes. Esto vale en toda la recta por cálculo en conos finitos.

## 2. El conteo de candidatos con el peso

Para $z=K^7$ se tiene
$$
               \mu_z(\Psi)\le C K^{1421}\mathbb E\Psi
                                      +\mathcal E\|\Psi\|_\infty.    \tag{3}
$$
En [359, §2] tomamos $r_*=r_0(1+z)$, $S_*=r_*^{200}$, $\epsilon=1/r_*$, $m=4(z+1)$. Por [273, §§3–4] y [275, (1)], el fallo de $k_i\le r_*$ o de $V_i(S_*,\epsilon)$ tiene masa $\le\mathcal E$. En efecto las cotas anteriores a la simplificación en [359, §2] sólo llevan el factor $C(1+S_*)w(z)$ frente a exponenciales negativas en $r_*^{1/2}$, $r_*^{196/20}$ o $(\log M)^{101}$, con la pérdida adicional $C\log^{100}(2+S_*)$ en el exponente. Esto permite el descarte con $\|\Psi\|_\infty$.

Para la contracción de [254, §4] pedimos además que en la última unidad cada camino hacia cualquiera de las filas a distancia $\le r_*+3$ de $i$ tenga a lo sumo $K^8$ marcas. Por la cuenta de palabras a duración uno el fallo en cada fila tiene probabilidad $\le Ce^{-dK^8}$ dadas la entrada de la unidad y los relojes posteriores a $u$. También pedimos que a distancia $\le 3K^8$ de $i$ todo $\eta^+$ al inicio de la unidad sea $\le K^8$, y que $\eta_{i+1}^+(u)\le K^8$. Por [272, (2)–(3)] y [275, (1)] los fallos cuestan en total $\le\mathcal E$ bajo $\mu_z$. En cada una de las primeras filas, el aumento de altura durante la unidad es ahora $\le K^8(1+K^8)$ por comparación con el origen del óptimo.

Al contraer los tiempos sólo se mueven marcas en esas primeras filas por $k_i\le r_*$. El orden relativo en cada fila y entre vecinas se conserva. Así el valor inmediatamente después de cada marca es el mismo, por inducción en los predecesores en su cono. En toda fila con marcas movidas la diferencia de las dos alturas a lo largo de la unidad se acota por el aumento recién calculado, pues los valores están entre los dos niveles de borde comunes. En las otras filas no hay cambio y en $u$ las alturas coinciden todas.

Siguen las $m$ inserciones admisibles de [256, §3]. En cada prefijo la altura crece a lo sumo en $m$ frente a la del ambiente contraído, por la comparación de esa sección para cualquier camino. La marca especial en $j=i+1$ se ubica en el vacío final. Antes de ella el nivel de $i$ es $\le h_i(u)+m$ y el de $j$ está entre $h_j(u)$ y $h_j(u)+m$. Hasta $u$ el aumento total respecto del contraído se acota por $m+1+\eta_j^+(u)$, pues los relojes de $j,j+1$ están vacíos salvo la especial. Después se aplica la contracción por iguales relojes. El cambio máximo de las lecturas de partida a las finales queda acotado por $C K^{16}=o(M)$. Por (1) se paga un único factor acotado para reemplazar el peso por el del ambiente de llegada.

Usamos entonces [256, §4] en la versión de [273, §2]. Después del reemplazo podemos omitir las restricciones suplementarias de la preimagen para la cota por arriba. La contracción cuesta a lo sumo $e$ en densidad, y en la fórmula de Mecke cada lista inversa lleva el **mismo** peso de la imagen. El suceso $W(i,u)$ de [256, (5)] se cuenta en el ambiente ordinario final con ambas puntas y ancla comunes, donde $\Psi$ es independiente de los índices de suma e integración en el sentido de ser la misma función de esa realización para cada $i,u$. No se requiere independencia probabilística. Así la cota de multiplicidad por ambiente se multiplica por $\Psi$, y al promediar da
$$
        C (r_*+1)S_*(z+1)^2
        \left(\frac{S_*(1+\epsilon)+m}{(S_*-1)(1-\epsilon)}\right)^m
                                                      \mathbb E\Psi .
$$
El factor entre paréntesis a la $m$ está acotado por [273, §4]. Junto a los descartes se obtiene (3).

## 3. Cambio de las filas interiores

Usamos $S=M^2/K^{16}$, $\Delta=K^2\sqrt S$, los dos saltos de entrada y las muestras buenas de [358, §1] y [359, §3]. A $i,u$ fijos exponemos también toda la historia anterior a la losa desde el ancla. Las filas interiores y los precios futuros se determinan antes de revelar sus relojes dentro de la losa. Dados los datos expuestos con los puntos 1 y 2 de [358, §1], cualesquiera dos muestras buenas dan lecturas de $\Psi$ a distancia
$$
                         \le C(K^2+K\Delta)=o(M).                  \tag{4}
$$
En efecto en cada fila $j$ interior y a tiempo $u-S+v$, $0\le v\le S$, la vertical da altura $\ge h_j^0+v-\Delta$. Los orígenes interiores posibles están a distancia $\le4K$ y altura $\le h_j^0+4K^2$. Sumando los conteos en cada intervalo de permanencia se obtiene la cota superior $h_j^0+4K^2+v+8K\Delta+8K$ como en [358, §3]. Las demás filas son comunes durante la losa por las barreras. Antes los ambientes coinciden y después de $u$ se usa la contracción. Esto prueba (4) incluso para lecturas dentro de la losa.

Repetimos la estimación (3) de [359] para $C_i(K)$ con $\eta_i(u)\ge1$. Las excepciones de partida, incluidas las salidas de probabilidad inferior a $e^{-K^2}$, cuestan $\mathcal E\|\Psi\|_\infty$ por [359, §§3–4]. En cada salida libre restante $y$ y para cada desplazamiento $0\le l\le R=\lfloor\sqrt S/K^6\rfloor$, la masa condicional de las muestras buenas de la salida desplazada $y'$ es al menos $P_S(x,y)/4$ en la notación local de [359, §4]. En todas se cumple $C_i(K^7)$ cuando la partida tiene masa positiva. Por (1) y (4) el peso de cada partida admisible está acotado por una constante por el de cualquier tal llegada. De este modo la integral ponderada de esas partidas para $y$ se acota por una constante por la integral ponderada de las llegadas buenas para $y'$. La multiplicidad inversa es $\le K^6+1$. Sumando y promediando como allí,
$$
       \mu_K({\bf1}_{\{\eta_i(u)\ge1\}}\Psi)
           \le \frac{C K^{20}}{M}\mu_{K^7}(\Psi)
                                +\mathcal E\|\Psi\|_\infty.         \tag{5}
$$
Por [359, §1] y [275, (2)] el costo integrado con $D_{ab}$ fuera del evento de (5) con $f_i\le K$ es $\le Ce^{-dK}\|\Psi\|_\infty$. Dentro de él $D_{ab}\le K^2$. Por (3) y $1421+20+2<1500$, al dejar crecer $N$ se obtiene la primera parte de (2).

## 4. Una punta en el tiempo de lectura

Tomamos $i=y$, $u=s$ fijos. Se repite el cambio de §3 sin evento de candidatos. Para ver que valen los mismos descartes ordinarios, usemos [272, (1)] en un intervalo unitario con $J$ cierto sólo en la fila $i$, y allí precio cero sólo para $i$ y $e_i=0$. Se tiene $\mu_z(1)=1$ y $A$ acotado. En [358, §§2–3] todas las estimaciones de excepción usan sólo [272, (2)–(4)] y esa cota de $A$. Los fallos de las barreras, de la bondad y del umbral de masa libre son sucesos trasladados del perfil en diferencias y de los relojes, sin peso y sin otra punta. Por estacionariedad su masa en ese intervalo es su probabilidad al tiempo fijado. Por tanto se descartan a costo $\mathcal E\|\Psi\|_\infty$, incluso cuando el peso lee tiempos fijos no trasladados.

En las muestras buenas con $\eta_i(u)\ge1$ la misma brecha de salida libre es $\le K^6$. En la imagen se puede tomar toda la masa ponderada ordinaria, sin restricción de candidato. Resulta
$$
       \mathbb E[{\bf1}_{\{f_b>1\}}\Psi]
            \le C K^{20} M^{-1}\mathbb E\Psi
                                +\mathcal E\|\Psi\|_\infty .
$$
Basta cortar $f_b$ en $K$ y usar la cola exponencial de [269, (2)] para concluir la segunda parte de (2). $\square$
