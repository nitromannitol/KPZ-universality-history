# Ahorro colectivo y coeficiente de la forma cerca del eje

**13 de diciembre de 2026.** Se compara el costo total de las visitas con una suma de costos locales en la canónica de la misma caja. Los tramos usados para demostrar que se paga cada costo pueden superponerse. Las ventanas donde se cobra el costo se mantienen disjuntas. Usamos [96]–[102] y sus entradas, sin emplear los resultados sobre visitas simultáneas de [01]–[26].

## 1. Enunciado y parámetros

Tomemos $\ell\to\infty$, $m$ entero y $T=m\ell$. Usemos los relojes de Poisson independientes de tasa uno, $L$ el libre de la caja determinista de $m$ filas en $[0,T]$, $V$ las visitas completas con piso cero y $H_G$ el valor de OSBD de [59, §§1–2] también con piso cero. Sean
$$
 \begin{split}
        &D=\sqrt\ell,\qquad q=m/\ell,\qquad
        \Lambda=\log(2+\ell),\qquad \delta=1/10000,\\
        &\ell^{3/2}\le m\le\ell^{3/2+\delta},\qquad
        H=\lfloor\ell^{1/100}\rfloor,\qquad R=\ell^{1/10}.
 \end{split}
$$
Sea $\Sigma$ la suma de los costos $c$ de las llegadas buenas de [97, §5] en la región $\mathcal A$ de [99, §1] en la canónica de la caja. Se tienen por separado
$$
 \begin{split}
      \mathbb E[(L-V-\Sigma)_+]&\le C q\,\ell^{-1/250},\\
      \mathbb E[(\Sigma-(L-V))_+]&\le C q\,\ell^{-1/30000}.
 \end{split}                                                       \tag{1}
$$
En particular con $\kappa$ de [96, (8)–(9)],
$$
 \mathbb E(L-H_G)=\kappa q+O(q\ell^{-1/30000}),\qquad
          \kappa=\left(\frac{3+\sqrt5}{2}-\frac53+
                            \frac{9\sqrt3}{4\pi}\right)^{-1}.      \tag{2}
$$
Ambas partes de (1) con $H_G$ en lugar de $V$ cumplen las mismas cotas simultáneamente en los perfiles $S\le G\le F$ en el sentido de esperanza de los supremos. No se afirma que la suma $\Sigma$ pueda reemplazarse por su media en (1).

Como consecuencia, para la forma física $g$ de [56],
$$
      v(\ell)=\ell+2\sqrt\ell-g(\ell)
                     =\kappa/\ell+O(\ell^{-1-1/30000}).          \tag{3}
$$
La prueba de (1) es en los mismos relojes. Para (3) se usa además la comparación de medias por el método de leyes [67, (1)] con [72, (1)].
## 2. Realización de la suma

Fijemos una precisión $A$ suficientemente grande para todas las estimaciones simultáneas de excepción de potencia arbitraria. En el fallo, en ambos signos, se puede pagar la cuenta total de la caja más $m\lceil\Lambda^2\rceil$ por $\Sigma$, y usar Cauchy–Schwarz porque sus momentos son polinómicos. Usaremos $K$ por potencias fijas de $\Lambda$ con constantes. En el acierto se tiene viabilidad de las visitas y ausencia de huecos de longitud $K$ en toda fila con $K$ suficientemente grande.

En la canónica $\pi$ de [97, §1], tomemos cada llegada buena de la suma. Sea $i$ su predecesor, $j=i+2$ la etiqueta de llegada y $t$ su tiempo. Por [97, §6] la ventana $[t-R,t+R]$ tiene como libre de esas tres filas el peso recogido allí por $\pi$. Exigir al menos una marca de la fila intermedia cuesta $c$ en esa ventana. Tomemos un óptimo de tal exigencia y reemplacemos la porción original. Se puede hacer a la vez en todas las ventanas, pues dos llegadas buenas distan más de $3R$ por la permanencia de las etiquetas de [97, §2]. Los tramos $[t-2R,t-R)$ y $(t+R,t+2R]$ permanecen intactos y contienen respectivamente marcas elegidas de $i$ y $j$ por los huecos y la maximalidad de $\pi$. No se destruye entonces ninguna visita de la cadena.

En los cortes compatibles de [92, §1] se pueden conservar todos los tiempos salvo las dos fronteras con la fila $i+1$, inicialmente de tiempo $t$. Los nuevos cortes se pueden tomar dentro de la ventana, incluso si la nueva porción sólo usa la intermedia. De este modo cada corte cambia en a lo sumo $R$. Como en [92, §4] se dividen las filas en bloques de alturas entre $M_0$ y $2M_0$ del acierto de [90, §2]. Las duraciones nuevas tienen tiempos medios por fila en $[\ell/4,4\ell]$. En los bloques donde aún faltan visitas se usa [44, (4a)] con esos cortes obteniendo todas las visitas con pérdida adicional $\le K$ por bloque. La trayectoria ya modificada cuesta exactamente $\Sigma$ antes de esta corrección y su peso en cada bloque es a lo sumo el libre en él.

El número de bloques a corregir es a lo sumo el de filas faltantes de $\pi$ que no se pagan en $\Sigma$, con esperanza $\le C q\ell^{-1/200}$ por [99, §§1 y 5]. Así resulta la primera cota de (1) tras absorber $K$.
## 3. Qué costos no puede ahorrar una trayectoria de visitas

En el acierto fijemos una cadena óptima $\rho$ para $V$. Para la llegada del §2, escribamos $r=i+1$ y consideremos los grupos de $H$ filas
$$
                       [r-2H,r-H-1],\qquad [r+H+1,r+2H].
$$
Están dentro de la caja por la región de [99, §1]. Llamemos acompañada a la llegada si en cada grupo hay una marca común de $\pi$ y $\rho$.

Para una llegada acompañada, tomemos dos de esas marcas, una en cada grupo, con etiquetas $p_1,p_2$ y tiempos $u_1,u_2$. La porción de $\pi$ entre ellas, incluyéndolas, es libre óptima en $[p_1,p_2]\times[u_1,u_2]$, y la de $\rho$ lo es para las visitas a esas filas. En efecto cada óptimo local debe incluir las marcas extremas, pues se le podrían agregar si faltaran. La porción de $\rho$ ya incluye toda fila estrictamente intermedia por monotonía y visitas. Se puede reemplazar el tramo entre marcas conservando el resto de la cadena en cada problema.

La duración $u_2-u_1$ está entre $\ell/4$ y $4\ell$ por fila en esas $d=p_2-p_1+1$ filas por [90, §2] en $\pi$, usando para la cota inferior las $d-2$ filas estrictamente intermedias y para la superior las $d$ completas. Por [44, (4a)] simultáneo en esas puntas, al cambiar en $\pi$ ese tramo por el de $\rho$ se obtiene una cadena en la caja entera de déficit a lo sumo
$$
                   C d^2\Lambda\le C'H^2\Lambda<B=\ell^{3/100}.
$$
Estamos dentro de $d\le\lfloor\ell^{1/20}\rfloor$ para $\ell$ grande. La ventana $[t-R,t+R]$ es estrictamente interior al tramo, pues $\pi$ permanece en las filas $i,j$ a distancia $3R$ del salto en los lados correspondientes.

Por la propiedad de [97, §§2 y 6] aplicada a esa cadena, $\rho$ pasa por $i$ y $j$ en los dos extremos de la ventana. En particular debe visitar $r$ en su interior. Al reemplazar en $\rho$ sólo la parte de esa ventana por el libre local, se ganan al menos $c$ marcas. Estos reemplazos pueden hacerse todos juntos en $\rho$ pues las ventanas son disjuntas y las etiquetas en sus extremos están en el orden de $\pi$. No se concatenan los tramos entre marcas comunes. El resultado es una cadena libre y por ello
$$
      L-V\ \ge\sum_{\text{llegadas acompañadas de }\Sigma}c .
                                                                    \tag{4}
$$
## 4. Costo esperado de las llegadas no acompañadas

Sea $Z$ el de [101, §1]. Toda llegada de $\Sigma$ da una fila distinta en $Z$, pues $r\in\mathcal I$ y $\pi$ la omite. Con $b=D\ell^{1/5000}$, por Markov y [92, (1)],
$$
                 \Pr(L-V>b)\le C q/b\le C\ell^{-1/10000}.
$$
En este evento la esperanza de la masa de $\Sigma$ queda acotada por
$$
    \lceil\Lambda^2\rceil\,\|Z\|_2\Pr(L-V>b)^{1/2}
                                \le K q\ell^{-1/20000}            \tag{5}
$$
por [101, (1)]. No se usa aquí una hipótesis de concentración del costo sobre su media.

En $L-V\le b$, ambas cadenas están dentro de la tolerancia $B_0$ de [102]. Toda llegada no acompañada requiere disjunción en marcas en alguno de los grupos del §3. Por [102, §1], en el acierto simultáneo, en alguna de sus $\lceil\Lambda\rceil+1$ fronteras deterministas hay separación temporal de al menos $W$ en la notación de ese capítulo. Así para cada $r$ se necesita $O_r\cap A_f(b)$ en la notación de [101] para alguno de esos $f$. Se tiene $|f-r|\ge H/4$ y las distancias de $f$ a los bordes son mayores que $2\ell^{1/4}$. Los grupos y sus particiones se fijan por cada entero $r$ antes de usar las probabilidades. Por (2) de [101] y unión, la esperanza de los costos de estas llegadas es a lo sumo
$$
      K m(\lceil\Lambda\rceil+1)\lceil\Lambda^2\rceil
                         \ell^{-1-1/1400}\le K' q\ell^{-1/1400}.
$$
Esto, (4) y (5) dan la segunda cota de (1) porque $1/30000<1/20000$.

## 5. Perfiles y forma

En las puntas deterministas los extremos cerrados y semiabiertos dan los mismos valores casi seguramente. Por [61, (1)] y [59, §2] se tiene simultáneamente $0\le H_G-V\le K$ salvo el fallo admitido. El costo esperado es $O(K)$ también tras tomar el supremo sobre perfiles y pagar la excepción por las cuentas totales. Queda absorbido en (1) porque $q\ge\ell^{1/2}$. La fórmula (2) se deduce ahora de [99, (2)].

Para [67, (1)] tomemos $m=\lfloor\ell^{3/2+\delta}\rfloor$ y $\gamma=1/2-1/100000$ permitido por [72, (1)]. Su error por fila se acota por
$$
         C \ell^{1/2-\gamma}m^{-2/3}
             \le C'\ell^{-1-2\delta/3+1/100000}
             =o(\ell^{-1-1/30000}).
$$
Usando (2) para la media se prueba (3). No se deriva el resto respecto de la pendiente. Las estimaciones que identifican $v$ y una pendiente de apoyo en [67] tienen precisiones y usos diferentes.
