# Oscilaciones, inversión y momentos de la semilla

## 1. Oscilaciones simultáneas en las dos puntas

Sea $P=D_T$ en los nodos o $P=R_1$ en el continuo. Para $A\ge1$ y $0<h\le1$ sea $\omega_A(P,h)$ el supremo de $|P(x;y)-P(x';y')|$ para puntas dentro de $[-A,A]$ y $|x-x'|,|y-y'|\le h$. Para la red requerimos $h\ge\Delta_T$ y declaramos el módulo infinito ante algún fallo de acceso en la caja. Para constantes positivas $C,d$ uniformes en los parámetros habituales, $CA\le D\le d T^{1/3}$ y $u\ge1$,
$$
 \begin{split}
 &\mathbb P\{\omega_A(P,h)>C(D h+u\sqrt h+T^{-1/3}u^2)\}\\
 &\hspace{23mm}\le C e^{-dD^3}+C(1+A/h)e^{-d u^2}.
 \end{split}
 \tag{ModuloCaja}
$$
En la referencia se quita la cota superior sobre $D$ y el término con $T^{-1/3}$.

Usamos (Sand) y (Rev) de [C, §§12.1 y 13.1](../../../notas/C/OSBD_covarianzas_KPZ.md), con las comprobaciones de [puentes §2](../forma/puentes.md) y [futuro](futuro.md). Para la salida en OSBD tomamos las pendientes $z_\pm=r_0\pm D T^{-1/3}$ y dos equilibrios ordinarios independientes de los relojes. Como en (Futuro), con costo $Ce^{-dD^3}$ los orígenes de todos los óptimos al mayor destino de la caja para $z_+$ están a la izquierda de todas las filas iniciales, y para $z_-$ los de todos los óptimos al menor destino están a la derecha de todas ellas. Se toma $C$ grande en $D\ge CA$ y se usa (TuboLosa) con nivel $\epsilon D^2$ y $\epsilon$ pequeño, en cada una de las dos pendientes, con el margen de (CU). Por orden de los orígenes mínimos se dispone de esas elecciones en todos los destinos de la caja. Los accesos simultáneos cuestan $Ce^{-dT}$ por la suma de esperas de anillos sucesivos y unión sobre las parejas, usando $A\le d T^{1/3}/C$.

Al cruzar caminos como en (Sand), para todo origen de la caja el incremento de premio a dos filas finales $j_1<j_2$ está entre los incrementos de las alturas finales de $z_+$ por abajo y de $z_-$ por arriba. En efecto se cruza el óptimo del primero a $j_2$ con el de la semilla a $j_1$, y el del segundo a $j_1$ con el de la semilla a $j_2$. En las alturas centradas por $r_0$ el cambio de pendientes aporta $O(Dh)$ en la escala de la fórmula. Para la entrada se invierten los relojes y se usan las listas $B$ de [futuro §2](futuro.md) hacia $-i$ y $-i-1$, ambas ventanas cubiertas por un ensanche de una fila. Todos los desplazamientos son interiores y el acceso de las listas cuesta también $Ce^{-dT}$ en probabilidad de fallo. El mismo argumento de orden de los orígenes de los equilibrios, y cruce con una semilla que nace al primer anillo, acota los incrementos al variar $i$ para cada una de las dos opciones de listas. La corrección fija de una fila en el centrado se cancela al tomar la diferencia para la misma opción. Se usa que la diferencia de dos máximos está entre los extremos de las diferencias correspondientes.

Para cada una de las cuatro alturas auxiliares centradas por su pendiente, se cubre el intervalo final por $O(1+A/h)$ ventanas solapadas de $O(hT^{2/3})$ filas que contienen toda pareja de interés en alguna de ellas. (Ventanas) de [coeficiente §2](../coeficiente.md), con umbral $u\sqrt h T^{1/3}+u^2$ por ancla, paga $Ce^{-du^2}$ por ventana. Se suman las dos variaciones de puntas. Se obtiene (ModuloCaja) para OSBD. Para la referencia se considera una lista finita de diferencias de puntas redondeadas, aplicando el resultado con $h+2\Delta_T$ (o su extensión inmediata hasta $2$). Se pasa al límite como en [techos §3](techos.md), y luego a todas las diferencias por densidad y continuidad. Para distancias exactamente $h$ se puede aproximar por distancias menores.


## 2. Dos sentidos de lectura y umbrales continuos

En la ventana $A_T$ de [semilla](semilla.md), reduciendo $\nu$ y el exponente $a$ si hace falta, (SemillaPotencia) vale también para la sección de origen variable
$$
         (D_T(x;0): |x|\le A_T),\qquad
                 (R_1(x;0): |x|\le A_T)
 \tag{SeccionInversa}
$$
en los nodos. En efecto, en los relojes reflejados trasladados por $m$, con $H'$ su premio, para $x=i\Delta_T$ y las filas consideradas,
$$
    \max\{H_{0,T}(i,m),H_{0,T}(i,m-1)\}
                           =\max\{H'(0,m-i),H'(0,m-i-1)\}
$$
por (Reflejar) de [presión §1 del tomo I](../presion.md) o directamente por las listas invertidas. Ambos máximos tienen el mismo centrado $r_0(m-i)-Tv(r_0)$ si se les agrega este valor común. Por (ModuloCaja) con $h=\Delta_T$, $D=C_1(\log T)^{1/3}$ y $u=C_1\sqrt{\log T}$, con costo $O(T^{-j})$ para cualquier $j$ prefijado el cambio por el vecino en las dos secciones es $O_j(T^{-1/3}\log T)$, incluyendo el ajuste del centrado. Se escoge $C_1$ suficientemente grande según $j$ y se amplía la caja una unidad. Así se aproxima la sección inversa por la directa reflejada, en el mismo acoplamiento de los relojes. La ley de la sección inversa de la referencia es la de $U(-x)$, bien por inversión del paisaje o pasando a un límite cualitativo en esta comparación para listas fijas. Se usa (SemillaPotencia) para las lecturas reflejadas y (NivelAiry) para los dos desplazamientos de umbrales. Esto prueba (SeccionInversa).

En ambas orientaciones el error de potencia se conserva con ventanas ligeramente reducidas para pruebas por barrera superior en todo el continuo, al interpolar linealmente la sección discreta con $H^+$ o al extenderla por nodos más próximos. En efecto, en el intervalo de consulta reemplazamos la prueba de cada celda por la del valor en un nodo de la celda contra el ínfimo de los umbrales consultados allí. Para las dos leyes los costos al encerrar el test entre pruebas de nodos son los de la oscilación a distancia $2\Delta_T$ en (ModuloCaja). El error de cambiar los umbrales en los nodos se paga con (NivelAiry), independientemente del número de celdas. El mismo argumento vale para una selección determinista arbitraria de posiciones e incluye redondeos de una cantidad acotada de filas, iterando el módulo un número acotado de veces. Todos estos eventos son medibles, por la descripción con valores en listas finitas y límites o por restricciones cerradas en la topología uniforme en compactos para las secciones continuas.

Al usar el centrado exacto por la forma en la sección directa, el resultado pasa a comparar con $\mathcal A_2$ en vez de $U$. En efecto, para $j=m+\tau T^{2/3} y_j$ y $c=v'(r_0)$,
$$
 \frac{Tg(j/T)+r_0 j-Tv(r_0)}{\sigma T^{1/3}}
     =-y_j^2+O\big((1+A_T)^3 T^{-\theta/3}\big)
$$
con $0<\theta\le1$ por (CurvaturaPotencia) de [curvatura](../tasas/curvatura.md), $g''(c)=-1/v''(r_0)$ y $\tau^2=2\sigma v''(r_0)$. El redondeo del origen da $O((1+A_T)T^{-2/3})$. En las celdas se controla además la variación de la parábola. La misma anticoncentración sigue valiendo con una función determinista sumada a $U$.

## 3. Momentos y la marginal GUE

Para todo compacto espacial fijo, toda cantidad fija de nodos y todo polinomio fijo en los valores con $H^+$, los errores en las medias de los polinomios son de potencia positiva en $T^{-1}$. Se afirma por separado para cada orientación y también para las extensiones de §2. Basta recortar las coordenadas en $[-\log T,\log T]$. Los momentos exponenciales a parámetro fijo arbitrario en [techos §3](techos.md) hacen despreciable el costo en la media, para cualquier potencia prefijada al elegir el parámetro. Para el monomio de las variables recortadas se escribe cada potencia como su valor en $-\log T$ más la integral de su derivada por el indicador de superar el umbral de integración. Al multiplicar, las intersecciones de superaciones se calculan por inclusión y exclusión con los rectángulos. El error es por tanto $O((1+\log T)^d T^{-a})$ para grado $d$ con constantes dependientes del polinomio y del número de coordenadas. Esto da la conclusión.

Con $j=k-1$, $c=j/T$ en un compacto interior y $r_0=(v')^{-1}(c)$, la ley de
$$
                       \frac{H^+(T,j)-Tg(c)}{\sigma T^{1/3}}
$$
dista de Tracy–Widom GUE en distancia de Kolmogórov a lo sumo $C T^{-a}$, por (SemillaPotencia) y la identificación puntual de [consecuencias §1 del tomo II](../paisaje/consecuencias.md). Para $X$ de esa ley límite tenemos además, para algún $a'>0$,
$$
 \begin{aligned}
          \mathbb E H^+(T,j)&=Tg(c)+\sigma T^{1/3}
                                 \big(\mathbb E X+O(T^{-a'})\big),\\
          \operatorname{Var}H^+(T,j)&=\sigma^2 T^{2/3}
                                 \big(\operatorname{Var}X+O(T^{-a'})\big).
 \end{aligned}
$$
Por el costo exponencial del fallo de acceso y las normas de momentos, las conclusiones se mantienen para el premio condicionado a acceso. Para el valor $-\infty$ sin acceso la afirmación directa concierne a la distribución.

