# Precio de una omisión y de un casi empate fuera de su banda

**13 de diciembre de 2026.** Aislamos las filas que deben permitir una omisión y las reemplazamos por relojes independientes, en la dirección de [01, §4]. En la copia se leen las celdas posibles del salto original por [100, (1)]. Distinguimos el costo de cambiar los relojes para una cadena óptima del que se admite para una competidora.

## 1. Resultado

Sean $T,m,D,H,\Lambda,W$ como en [100, §1], $q=m/\ell$, $\eta=\ell^{-1/50}$ y
$$
        \mathcal I=\{i\in\mathbb Z:\eta m/8\le i\le m-\eta m/8\},
      \qquad b=D\ell^{1/5000}.
$$
Para cada $i\in\mathcal I$ sea $O_i$ el evento de que alguna cadena óptima libre omite la fila $i$. Introducimos $Z=\sum_{i\in\mathcal I}{\bf1}_{O_i}$. En una caja determinista se tiene
$$
                          \mathbb E Z^2\le K q^2,                \tag{1}
$$
donde $K$ permite potencias de $\Lambda$ por constantes, cambiando de una cota a otra. Para un corte de filas tras $f$ denotemos por $A_f(b)$ el evento de [100, (2)] con tolerancia $b$ en lugar de $B_0$. Entonces, uniformemente para $i\in\mathcal I$ y $2\ell^{1/4}\le f\le m-2\ell^{1/4}$ con $|i-f|\ge H/4$,
$$
             \Pr(O_i\cap A_f(b))\le K\ell^{-1-1/1400}.           \tag{2}
$$
No se exige que las cadenas de los dos eventos sean las mismas.
## 2. Cambio de una o dos bandas

Tomamos $M$ una potencia suficientemente grande de $\Lambda$ redondeada al entero superior y la banda de filas $I_i=[i-M,i+M]$ para un índice $i\in\mathcal I$. Admitimos una segunda banda $I_j$ con $|i-j|>2M$. Volvemos a muestrear todos los relojes de estas bandas en $[0,T]$ de forma independiente, sin cambiar los demás. Usamos una tilde para la copia. Fijamos $A$ arbitrariamente grande antes de las constantes.

En el acierto simultáneo de [90, §2] en ambos ambientes, para $M$ mayor que el umbral allí, toda trayectoria óptima libre pasa en cada banda tiempo $\le 2(2M+1)\ell$ para cualquier elección de cortes. En una trayectoria de déficit $\le b$ admitimos tiempo $\le 2 d_*\ell$, con $d_*=\lceil\ell^{1/4000}\rceil$. En efecto se contiene la banda en $d_*$ filas. La prueba de [98, §2] con la tolerancia $b$ se aplica hasta esa altura porque $\sqrt{b/(d_*D)}=o(1)$ y los otros dos errores en la suma son $o(1)$. Las alturas sucesivas se toman desde las $m$ filas de la caja completa.

En cada ambiente, simultáneamente para todos los intervalos de longitud $x$ de cada fila, la cuenta difiere de $x$ en a lo sumo $C_A(\sqrt{x\Lambda}+\Lambda)$ salvo excepción de probabilidad $O_A(\ell^{-A})$ por malla entera y Chernoff. El costo de mantener todos los cortes al cambiar de ambiente y recoger las marcas nuevas en los intervalos asignados es a lo sumo $K D$ en una trayectoria óptima y $K D\sqrt{d_*}$ en una de déficit $\le b$, por el número polilogarítmico de filas cambiadas. Se trata de cotas sobre la posible pérdida, incluso si la cadena anterior no recogía todo lo disponible. Los intervalos cerrados compatibles siguen permitiendo la concatenación, en realizaciones sin coincidencias.

Pasando ambas óptimas de un ambiente al otro, se obtiene $|L-\widetilde L|\le K D$. Por lo tanto en el acierto se tienen dos implicaciones.

* El tiempo de corte tras $i$ en cualquier óptimo anterior pertenece a la lista de celdas de [100, (1)] de la copia con $f=i$ y $p$ suficientemente grande. Lo mismo vale para $j$ en caso de dos bandas. El costo se fijó antes de escoger el largo de la celda. Tomamos el mismo $C_0$ de [100] para las dos con $r=2$.
* En la comparación con una banda, $A_f(b)$ implica $\widetilde A_f(B_0)$ con $B_0=D\ell^{1/4000}$ por el precio $b+K D(1+\sqrt{d_*})<B_0$ al pasar las dos cadenas con los mismos cortes.
## 3. Un ensayo en la banda original

Supongamos que falta $i$. Tomamos en el óptimo testigo el salto de una fila $a<i$ a otra $d>i$ a tiempo $t$. El salto existe en el acierto. Una omisión inicial o final hasta allí contradice [90, §2] con los cortes que dan tiempo cero al grupo omitido. Usamos cortes a la primera llegada en la fila siguiente visitada, dando valor $t$ al corte tras $i$. Los $M$ niveles inmediatamente anteriores a ese corte y los $M$ siguientes tienen duración $\ge M\ell/2$ por [90, §2]. En todo el intervalo $[t-2\ell,t+2\ell]$ las marcas de la cadena son por tanto de la banda $I_i$. En el acierto de huecos de [92, §1] dos marcas consecutivas de un óptimo no distan más de $C_A\Lambda$, pues se podría insertar una en la misma fila que la anterior. Vale análogamente para las puntas. En particular la última marca elegida antes de $t-\ell$ y la primera después de $t+\ell$ tienen etiquetas $l,k$ de la banda, con $l\le a<i<d\le k$.

En la banda original es necesario, en la notación de [91, §2],
$$
 \begin{split}
    L_{[l,d]}([t-\ell,t))&=L_{[l,a]}([t-\ell,t)),\\
    L_{[a,k]}((t,t+\ell])&\le 1+L_{[d,k]}((t,t+\ell]).
 \end{split}                                                      \tag{3}
$$
En efecto a izquierda se puede cambiar toda la porción en ese intervalo usando cualquier fila entre $l$ y $d$ y conservar la marca de llegada. A derecha se permite retirarla y usar las filas entre $a$ y $k$. Las dos comparaciones son contra un óptimo con ambas porciones fijadas en su exterior. Casi seguramente no hay coincidencias ni pares de marcas a distancia exactamente $\ell$.

Para cualquier celda determinista de la lista, de longitud a lo sumo $\ell\Lambda^{C_0}$, la probabilidad de encontrar en ella una marca de llegada a tiempo $t$ con las condiciones (3) para algunos $l,a,d,k$ en la banda es a lo sumo $K/\ell$, exigiendo $[t-\ell,t+\ell]\subset[0,T]$. Se suman las $O(M^4)$ opciones y se integra por Mecke en el tiempo de la marca de $d$. Fuera de la marca los dos intervalos son independientes. En cada uno, por [91, (6)] retirando sólo dos de las filas de la diferencia por monotonía, la probabilidad es $\le C M/\ell$. Esto prueba la cota, usando sólo los relojes de la banda en el ambiente anterior.
## 4. Promedio sin condicionar al acierto

Con $\widetilde Z_i$ la cardinalidad de la lista de celdas del §2 en la copia, se deduce
$$
 \begin{split}
 \Pr(O_i)&\le (K/\ell)\mathbb E\widetilde Z_i+O_A(\ell^{-A}),\\
 \Pr(O_i\cap O_j)&\le(K/\ell^2)\mathbb E[\widetilde Z_i\widetilde Z_j]
                                  +O_A(\ell^{-A})\quad (|i-j|>2M),\\
 \Pr(O_i\cap A_f(b))&\le (K/\ell)\,
        \mathbb E[\widetilde Z_i{\bf1}_{\widetilde A_f(B_0)}]
                                                  +O_A(\ell^{-A}).
 \end{split}
$$
En cada línea se tomó la copia correspondiente. En la segunda los testigos de $O_i,O_j$ pueden ser distintos. Se descartó el fallo conjunto en la ley original y de la copia, y luego se retiró la condición del acierto antes de aplicar (3) sobre las celdas de la copia. Las bandas originales son independientes entre sí en el caso de dos y en todos los casos independientes del ambiente nuevo entero.

Por Cauchy–Schwarz y [100, (1)–(2)] las dos primeras esperanzas son acotadas y la tercera es $O(\ell^{-1/1400})$. Esto da (2). Para (1) se suman los pares lejanos y se usa la primera línea para los $O(m M)$ restantes. Se obtiene a lo sumo $K(q^2+q)$ más el fallo despreciable. Como $q\ge\ell^{1/2}$, se concluye (1).
