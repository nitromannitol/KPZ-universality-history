# Tres semillas y bandas aleatorias para los dos centros

**15 de diciembre de 2026. Objetivos A y B.** Usamos [326] y [333] para reducir el costo medio en marcas. La entrada son tres semillas con destino común y una segunda escala para anular el sesgo principal en esperanza. Esta aplicación asintótica es posterior al teorema de límite con centro exacto. Para intervalos computables con riesgo asignado a tamaño fijo se mantienen [330] y [332].

## 1. Dos contrastes con el mismo destino

Sean $m\ge64$ entero, $\ell\ge4$, $t=\lceil m\ell\rceil$, $\lambda=t/m$, $M=\sqrt\lambda$, $h=\lfloor 2m^{2/3}\rfloor$. Para $e=-1,0,1$ sea $X_e$ el premio de semilla con piso desde la fila $-eh$ hasta $m$ entre tiempos físicos 0 y $t$, en los mismos relojes. El índice $e$ positivo indica **más** avances. Ponemos
$$
  G_m=\frac{X_0}m,\qquad
  C_m=\frac{X_1-X_{-1}}{2h},\qquad
  B_m=\frac{G_m-C_m}{\lambda}.
                                                                    \tag{1}
$$
Aquí $B_m$ denota la estimación de la pendiente y no el reloj de [285]. En el tamaño $8m$ se repite la definición con su propio redondeo de tiempo. Definimos la pareja
$$
                  A_m=(4G_{8m}-G_m)/3,\qquad B_m.                  \tag{2}
$$
No se necesita independencia entre los dos tamaños para las siguientes cotas. Para $m,\ell\to\infty$ en cualquier relación se obtiene
$$
 \begin{aligned}
   \|A_m-g(\ell)\|_r&=O_r(\sqrt\ell\, m^{-2/3}),&
   \|B_m-b_\ell\|_r&=O_r(\ell^{-1/2}m^{-1/3}),\\
   |\mathbb E A_m-g(\ell)|&=o(\sqrt\ell\, m^{-2/3}),&
   |\mathbb E B_m-b_\ell|&=o(\ell^{-1/2}m^{-1/3})
                             &&(1\le r<\infty).
 \end{aligned}                                                     \tag{3}
$$

En efecto, por [326, (4)–(5)] para $K=m$ con razón $\lambda$,
$$
    Z_e=\frac{X_e-mg(\lambda)-ehc_\lambda}{M m^{1/3}}
              \ \Longrightarrow\  \mathcal L(e,0;0,1)
                                                                    \tag{4}
$$
conjuntamente y en todos los momentos fijos. Se toman las abscisas $-eh/(2m^{2/3})$ y cero con la reflexión de [326], usando continuidad y momentos del supremo en un compacto fijo. Como $c_\lambda=g(\lambda)-\lambda b_\lambda$,
$$
 \begin{aligned}
   \frac{m^{2/3}}{M}(G_m-g(\lambda))&=Z_0,\\
   M m^{1/3}(B_m-b_\lambda)&=
                m^{-1/3}Z_0-\frac{m^{2/3}}{2h}(Z_1-Z_{-1}).
 \end{aligned}
$$
Las dos últimas variables del contraste tienen la misma media límite por reflexión, [291, §2]. La media de $Z_0$ tiende en las dos escalas al mismo número, la media de Tracy–Widom GUE. Se cancela en (2) pues $4\cdot8^{-2/3}=1$. Sustituir $\lambda$ por $\ell$ en las magnitudes deterministas de comparación cuesta $O(1/m)$ en el valor y $O(\ell^{-3/2}/m)$ en el apoyo por [267, §2] y [325, (9)]. También $M/\sqrt\ell\to1$. Esto prueba (3). El cálculo utiliza $m+eh$ avances, sin introducir el número de columnas en el lugar de ese desplazamiento.

## 2. Costo medio de una banda de ancho aleatorio

Para calcular (1) no hace falta procesar usualmente una losa de $m+h+1$ filas de duración $t$. Damos estimaciones $\widetilde X_e$, insesgadas para $X_e$ condicionalmente al ambiente ideal, con las cotas de (3) al sustituir las tres entradas, y con costo esperado de orden a lo sumo $\ell m^{5/3}$ marcas por tamaño.

Tomemos $w$ la primera potencia de dos al menos $8m^{2/3}$, $w_k=2^k w$, y $k_*$ el menor $k\ge0$ con $w_k\ge m+h+2$. Entre los tiempos enteros físicos
$$
      t_j=\lfloor jt/m\rfloor,\quad t_{j+1},
       \qquad 0\le j<m,
$$
la banda de nivel $k$ conserva las $2w_k$ filas desde $j-w_k$ hasta $j+w_k-1$. Se exige permanencia en la banda, con ambos bloques en los cortes y el bloque contiguo en las puntas externas. Los cortes son deterministas y sin marcas casi seguramente. La banda contiene (1) de [333] con $D=3$, $u=2^k$, pues el tiempo reducido $v$ dista de $j$ a lo sumo dos. En $k_*$ contiene todas las filas de las tres semillas en todo instante. Escribamos $X_e^k$ para el premio con piso restringido a esa banda y, para $1\le k\le k_*$, $\Delta_e^k=X_e^k-X_e^{k-1}$. En todos los niveles se usan los mismos relojes en los solapamientos. Por [333, (2)] se tiene para todo $r,N\ge1$ fijos
$$
       \|\Delta_e^k\|_r
                 \le C_{r,N} M m^{1/3} 2^{-kN}.                    \tag{5}
$$

Tomamos $L$ independiente del ambiente, en $0,\ldots,k_*$ con $\Pr(L\ge k)=4^{-k}$ para $0\le k\le k_*$. Se obtiene con pares de bits, avanzando un nivel si ambos son cero y deteniéndose al alcanzar el tope. Usamos
$$
            \widetilde X_e=X_e^0+\sum_{k=1}^L4^k\Delta_e^k .       \tag{6}
$$
La esperanza condicional en los relojes es exactamente $X_e$ por telescopado finito. La norma $r$ de la diferencia con $X_e$ es $O_r(Mm^{1/3})$ por (5), aun acotando cada factor en valor absoluto por $1+4^k$ y tomando $N>2$. Por tanto (3) se conserva. En (4) se usaron las variables irrestrictas y no se afirma esa convergencia en ley para el estimador (6).

Elegido $L$, basta generar los relojes de la banda mayor y filtrar por fila para cada banda menor. El número de marcas tiene media condicional $2w_L t$. Aun contando $L+1$ procesamientos de cada marca el costo medio es $O(wt)$, pues $\sum_{k\ge0}(k+1)2^k4^{-k}<\infty$. Se pueden leer las palabras hacia atrás desde el destino común, como en [331, §2]. Dentro de cada bloque se retienen las marcas del nivel y se usa su recurrencia, descartando cualquier transmisión fuera de las filas activas. En un corte se retienen sólo los estados de la intersección de los dos bloques y se ponen en inaccesibles las filas que entran en el barrido. En efecto una trayectoria admisible debe estar en la intersección al cruzar el corte. Esto prueba que la lista obtenida corresponde a la restricción de trayectoria, incluidas las esperas entre marcas. Al inicio físico se leen las tres entradas y se aplica el piso. El costo extra de recorrer las listas en los cortes es a lo sumo $O(m w_L)$ por la suma geométrica de los anchos. No se requieren los tiempos individuales de las marcas.

## 3. Estimación con cinta finita

Dados el nivel elegido y el bloque $j$, el número ideal de letras es de Poisson de media entera $\mu_j=2w_L(t_{j+1}-t_j)$. Dado ese número, se leen en orden inverso letras uniformes de un alfabeto de $2w_L$ elementos. Las filtraciones para los niveles menores usan esta misma palabra. Por ejemplo la letra cero puede indicar la fila $j+w_L-1$ y se resta el índice de letra para obtener su fila. Se usa la tabla de [331, §1] para cada longitud, con
$$
                 b_0=\big\lceil\log_2(2+t)\big\rceil^2 .
$$
El nivel $L$ se sortea exactamente como en §2. Para cada bloque se usan bits uniformes independientes nuevos. La variación total de todas las palabras con $L$ respecto de su ley ideal es a lo sumo $m2^{-b_0-1}$ por condicionamiento y unión en un acoplamiento. Al disponer de una cinta común se pueden leer los bits de modo sucesivo, pues sólo se usa un prefijo de longitud determinada por los bits ya leídos para decidir el comienzo de la parte siguiente.

Esta realización conserva (3) asintóticamente, aunque la igualdad de la media condicional de (6) se afirmó sólo para las palabras ideales. Para comprobarlo, uniformemente en $j,L$,
$$
      c\ell m^{2/3}\le\mu_j\le C\ell m,\qquad
          b_0+5=O(\mu_j),\qquad 4^{k_*}\le C m^{2/3}.
$$
La segunda cuenta usa $\log^2(2+t)=O(\ell m^{2/3})$ y la última la definición del tope. La tabla corta el número de letras a lo sumo en $C\mu_j$, incluso en el peor caso. Así el valor absoluto de (6) calculado es a lo sumo $C m^{2/3}\ell m^2$, por suma geométrica y conteo de todas las marcas. Para la contraparte ideal se obtiene la misma cota en cualquier norma fija usando el total Poisson condicional en $L$. Al acoplar las palabras, la norma $r$ de la diferencia entre los dos estimadores, dividida por $M m^{1/3}$, es entonces a lo sumo
$$
          C_r \sqrt\ell\,m^{7/3}
                           (m2^{-b_0-1})^{1/(2r)} .
$$
Esta cota por Hölder decrece más rápido que cualquier potencia de $1/t$. El reemplazo afecta menos que los errores permitidos en ambas líneas de (3).

El número esperado de letras procesadas, incluso repitiendo las de cada banda menor como en §2, sigue siendo $O(\ell m^{5/3})$. La tabla de cada bloque cuesta $O(\mu_j)$ operaciones enteras o menos, con $O(\log^2(2+t))$ bits por entero, por [331]. Las letras cuestan $O(1+\log m)$ bits aleatorios cada una. Se usan además $O(m\log^2(2+t))$ bits para las longitudes y $O(1+\log m)$ para el nivel. El costo esperado en bits de operación, en memoria de acceso directo con costo polinómico en el tamaño de los enteros y direcciones, queda acotado por $\ell m^{5/3}$ por un polinomio en $\log(2+t)$, una vez dado el entero $t$. En el peor nivel se pueden requerir $O(\ell m^2)$ letras generadas y un factor adicional $O(1+\log m)$ si se recorren todos los niveles para cada letra. No se pretende un costo determinista de orden $5/3$ en $m$ con esta elección.

## 4. Aproximaciones y centros

Sea $(\mathsf A_m,\mathsf B_m)$ la versión con cinta finita de (1)–(2), con la sustitución de (6). Sus esperanzas son sumas finitas reproducibles, pues todos los números de bits tienen cotas deterministas, se puede completar la cinta a esa longitud y se usa sólo aritmética racional una vez fijados los tiempos enteros y los anchos. En particular, para $q>0$ fijo,
$$
      m\asymp\ell^{3q/2+3/4}\quad\Longrightarrow\quad
      \begin{cases}
        \mathbb E\mathsf A_m=g(\ell)+o(\ell^{-q}),\\
        \mathbb E\mathsf B_m=b_\ell+o(\ell^{-3/4-q/2}).
      \end{cases}                                                   \tag{7}
$$
Se usa (3), que no requiere una tasa de aproximación a la media de Tracy–Widom. Una sola realización da las dos estimaciones con $O_{L^r}$ en vez de $o$ y costo medio de orden a lo sumo $\ell^{5q/2+9/4}$ en letras. El costo de calcular exactamente las esperanzas por enumeración puede ser mucho mayor. Se obtiene el rango usual $a_*<(6q+3)/(6q+7)$ para el centro de altura y los de campo por [330, §4]. Con las esperanzas en (7) se admite incluso $K^{2/3}\ell^{-q-1/2}=O(1)$ por los dos restos pequeños. Así para $q=5/2$ se cubre $K=O(\ell^{9/2})$ con las esperanzas. No se obtiene la cancelación en el borde con una única realización del mismo tamaño.

Para todo $K,\ell\to\infty$ y $m=\lceil K\rceil$ tenemos dos opciones.

* Usar las esperanzas deterministas de (3) o su versión de cinta finita. En las unidades de centro de [332, (6)], ambos errores tienden a cero.
* Tomar promedios de $R_K\to\infty$ realizaciones independientes entre sí de la pareja con cinta finita. El costo esperado es $O(R_K\ell K^{5/3})$ letras. Ambos errores en las mismas unidades tienden a cero en toda norma fija. En efecto cada variable centrada en su propia media y reescalada tiene momentos uniformes por (3). En la potencia par $2l$ de la suma de $R_K$ copias centradas sólo aparecen en esperanza términos sin índices de multiplicidad uno. Hay $O_l(R_K^l)$, acotados por los momentos de orden $2l$. El error aleatorio del promedio es $O_{L^{2l}}(R_K^{-1/2})$. El sesgo restante es $o(1)$, sin tasa asignada.

Alternativamente basta una realización con $m/K\to\infty$ por la primera línea de (3). En todas estas afirmaciones no se requieren constantes uniformes en $r$ al tender $r$ a infinito. Como en [332, §4] se conservan las conclusiones de [326, (1)–(5)], tomando el intercepto de la forma como la estimación de $g$ menos $\ell$ veces la de $b_\ell$, con el avance efectivo en la carta física. Para las observaciones puntuales se usa $K=k$. Los experimentos auxiliares pueden acoplarse con los relojes de los campos siempre que se conserve su ley conjunta requerida. $\square$
