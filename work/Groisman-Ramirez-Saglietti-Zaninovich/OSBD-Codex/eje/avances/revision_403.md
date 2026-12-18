# Revisión independiente de [403] · Bandas a la distancia de las dos omisiones

**15 de diciembre de 2026. Dictamen favorable.** Revisé [403, §§1–3](403_bandas_a_la_distancia_de_las_dos_omisiones.md), SHA-256 fd5250c84aa14519b6538ecf0383dd66effc6dc80612bc404406c6ac69cbb7c4. Obtengo (1) y (2) en el alcance de [344, §1]. No encontré una falla que requiera corregir la prueba. La ganancia hasta $r^2$ en la suma corta se conserva incluso cuando las dos omisiones corresponden a la misma cadena.

La ley es la ordinaria de $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes de tasa uno, duración $M\lambda$ y $\lambda/\ell$ en un compacto fijo de $(0,\infty)$. Se fijan $U$, $H$, $i,j$ y las exigencias $S_-,S_+$ contenidas en $U$ a ambos lados del par. La cota es uniforme en estos datos deterministas. El máximo en $S$ dentro de la esperanza queda fuera del enunciado. Rige la anulación conjunta en inviabilidad completa.

## 1. De la raíz a una banda de altura $n$

Para $h\ge r\ell^\gamma$ entra directamente [344, (1)]. Si $h<\ell^\kappa$ y $0<\kappa<\min(\rho,3\epsilon/8)$, se tiene $h<r$ y el costo previo con pérdida $\epsilon/2$ da la cota buscada al pagar $h^{4/3}<\ell^{\epsilon/2}$. Esto incluye $h=1$. En el intervalo restante, poniendo $m=\min(h,r)$, se cumple eventualmente $m/5\le n=\lfloor m/4\rfloor\le m/4$ y $n\ge\ell^{\kappa/2}$. Se pueden dejar $\lfloor(n-1)/2\rfloor$ filas antes de cada fila central y las restantes después. Ambas distancias al borde son $\ge n/3$ para $\ell$ grande. Las bandas pequeñas son disjuntas y sus entradas tienen márgenes $\ge M/6$ aun si $r>H$.

Cuando $\delta(i,j\mid S)>0$ el óptimo de $S$ omite ambas filas por [117, §1]. Cuando es negativa cada óptimo con una de las exigencias añadidas omite la otra. Por [344, §2], en la regularidad $|\delta(i,j\mid S)|\le K$ y al reoptimizar libremente fuera del tramo conservado se preservan ambos testigos allí. El tope global resultante verifica
$$
 \frac{b_*}{s_r}\le C\left(\ell^{2\xi-1/2-\rho/3}
                                  +\ell^{2\xi-\eta/2}\right).
$$
Basta $\xi<\min(1/20,\eta/10)$. Las dos caras liberadas admiten los márgenes de [344] porque el intervalo conservado sobresale de $U$ en a lo sumo $3r$ filas por lado. El precio inicial allí usa $H+O(\Lambda^{12})<20\ell^3$ de [340, (1)].


Cada banda menor queda dentro de una $V$ determinista de $r$ filas del tramo conservado. Las dos $V$ pueden solaparse. Basta regularidad simultánea. En cada óptimo liberado, [08, (2)] con $b_*$ da $|\lambda_r-\lambda|\le K w_r/r$ en $V$, por tanto pendiente comparable. En el **óptimo original** sustituir la restricción por una cadena que visita todo $V$ mantendría las exigencias. El déficit respecto del libre entre esos cortes queda acotado por el precio de todas esas visitas. [340, (1)] lo acota por
$$
 C r/\ell+C_\xi\ell^\xi(1+\sqrt{r/\ell})\le\ell^{2\xi}.
$$
La viabilidad local también se tiene simultáneamente por el control de huecos al ser comparable la pendiente. El tramo de la banda menor hereda ese mismo déficit entre sus extremos, pues toda mejora libre allí mejoraría en igual cuantía la cadena comparada con el libre de $V$. En este último argumento se compara con el máximo **libre** de $V$ aun si el cambio en la banda pequeña suprime visitas.

Se cumple $n\gg\Lambda^{12}$,
$\ell^{2\xi}/s_n\le\ell^{2\xi-1/2-\kappa/6}$ y
$n^{-1/3}\sqrt{\Lambda+\ell^{2\xi}/s_n}=o(1)$. La segunda aplicación de [08, (2)] da (3) porque $n w_r/r=(n/r)^{1/3}w_n$. Esto explica la altura intermedia. No hace falta suponer $b_*\le s_n$. El tope de $|\delta|$ en [344, §2] usa análogamente la reparación local de [127, §2] después de pasar por altura $r$. No requiere la restricción $H\le\ell^{3/2-\zeta}$ del enunciado global de [127].

## 2. Ley de la lista, del recambio y de las omisiones

Escribo la caja antigua como $(E,A_1,A_2)$ y la nueva como $(E,A'_1,A'_2)$, con $E$ todo el exterior común y los cinco factores independientes. Las bandas se sustituyen enteras, en todas sus horas. Las dos cajas son marginalmente ordinarias. Para una duración efectiva $v$ entre los cortes relevantes de una banda, [113, (10)] con $\theta=v/n$ da en ambas cajas
$$
 |L_n(v)-v-2\sqrt{vn}|\le K s_n .
$$
Es simultánea en posición y duración de pendiente comparable, incluidos lados de corte. Se puede fijar un grado de ventana mayor que 121. Se aplica por (3) en los cortes antiguos y por [08, (2)] con déficit cero en los de la nueva canónica. El centro es el mismo al comparar un mismo par de cortes en los dos ambientes. Reemplazarlo por el centro en $n\lambda$ sin corrección podría costar orden $w_n$.

Sean $L,L'$ los libres globales. Al preservar los cuatro cortes de una testigo liberada y reoptimizar los dos interiores, el premio en la copia alcanza $L-b_*-4K s_n$. En sentido inverso, al preservar los cortes de la nueva canónica, $L\ge L'-4K s_n$. Se mantienen los premios exteriores usando el mismo lado en cada unión. Las desigualdades son compatibles aunque los dos traslados usen cortes distintos. El déficit nuevo para cada testigo es por tanto a lo sumo $B=b_*+K_1s_n$ con $K_1\ge8K$ determinista. No hay que trasladar las omisiones ni las exigencias.

En la marginal nueva, en cada una de las dos entradas fijas, se listan todas las celdas que admiten $z$ con $C_k(z)+F_k(z)\ge L'-B$. Para $a=w_r\ell^\delta$ con $0<\delta<1$, se tiene $1\le a\le w_M$ y
$$
 \frac B{\sqrt a}\le
 \big(\ell^{-\xi'}+K_1(n/r)^{1/3}\big)\ell^{-\delta/2}
 \le \ell^{-\delta/3}
$$
eventualmente. [119, (3)] permite usar el margen $\delta/3$ y un momento $p>A/\delta$ para recortar a $\ell^\delta$ celdas por entrada con fallo $O_A(\ell^{-A})$. No se requiere independencia entre estos dos conteos.


Cada celda de ancho $a$ toca a lo sumo $C\ell^\delta(r/n)^{2/3}$ celdas finas de ancho $w_n$. Para cada una se añaden **todas** las salidas de su traslado en $n\lambda$ ampliado en $K w_n$. El $K$ de (3) se prefija. Esto cuesta $O(K)$ salidas incluso con ambos lados en las fronteras de malla. Al intersectar las celdas con el horizonte, la diferencia de centros sigue siendo $n\lambda+O(Kw_n)$ y $K w_n/(n\lambda)=o(1)$. Las listas, con truncamiento en orden determinista como en (4), son medibles en $\mathcal F'=\sigma(E,A'_1,A'_2)$. Los perfiles escalonados y las celdas fijas bastan para la detección. La salida antigua efectiva sólo interviene al comprobar que su par está cubierto.

Sea $G$ la regularidad conjunta, incluidas las cotas de conteo. Si $\delta(i,j\mid S)\ne0$ en $G$, en cada lista existe un par para el que la banda antigua admite una omisión a déficit local $\le\ell^{2\xi}$. Se olvida $G$ y se toma la unión de estas pruebas locales. Dada $\mathcal F'$, los relojes antiguos de cada banda conservan sus leyes ordinarias independientes. Los dos eventos para pares ya fijos dependen cada uno sólo de su banda. Esto sigue siendo válido para una sola testigo original porque la condición necesaria permite buscar la cadena local por separado. [341, (2)] admite cualquier cadena, extremos variables dentro del par, ambos lados y presupuesto $1\le b=\ell^{2\xi}\le\ell^{1/4}$. Todas las constantes de las celdas son deterministas. El costo condicional por par de cada lista es $\le C_\alpha\ell^{-1+\alpha+8\xi}$. Así,
$$
 \Pr\big(G\cap\{\delta(i,j\mid S)\ne0\}\mid\mathcal F'\big)
 \le C_\alpha K^2 \ell^{-2+2\alpha+16\xi+4\delta}(r/n)^{4/3}.
$$
El lado izquierdo conserva $G$ por inclusión. Condicionar **en** $G$ para multiplicar las dos probabilidades carecería de justificación.

## 3. Integración y esquina

La cota de módulo en $G$ añade un polilogaritmo. El total de marcas antiguas tiene norma $L^2$ de orden $M^2\lambda=O(\ell^{241})$ y domina, con factor cuatro, el módulo en toda realización. Por Cauchy–Schwarz alcanza un exponente final de excepción $A>500$ en la rama corta. Se fijan $\xi,\alpha,\delta>0$ con las restricciones anteriores y $2\alpha+16\xi+4\delta<\epsilon$, luego las potencias de fallo, los momentos y los factores logarítmicos. La holgura permite absorberlos y $n\ge m/5$ da (1).

La identidad de [129, (3)] es algebraica en la raíz actual. Con el orden creciente en la mitad izquierda y decreciente en la derecha, [117, (2)] deja para cada pareja exigencias deterministas de la forma admitida. Una distancia $h$ permite a lo sumo $h$ posiciones a través de la división. Para las tres porciones, aun si alguna queda vacía, sirven
$$
 r^{4/3}\sum_{h\le r}h^{-1/3}\le C r^2,\qquad
 \sum_{r<h<r\ell^\gamma}h\le C r^2\ell^{2\gamma},\qquad
 \sum_{h\le2l}h/s_h\le C\ell^{-1/2}l^{5/3}.
$$
Al multiplicar por $\ell^{-2+\epsilon}$ se obtiene (2) en primera media absoluta. La suma usa la uniformidad por pareja sin introducir elecciones dependientes de los relojes.


## 4. Fuentes cotejadas

Indico los prefijos SHA-256 de las versiones empleadas.

- [08, §§1–2](08_geometria_minima.md) e290b22afb1755c4 y [113, §7](113_colas_de_charlier_por_el_semigrupo.md) 46a233703d175e83.
- [117, §§1–2](117_diferencias_mixtas_con_exigencias_previas.md) ae6c38970910ce94, [127, §2](127_dos_omisiones_de_optimos_con_visitas_previas.md) 1389e6ea8700092d y [129, §2](129_cancelacion_y_expansion_con_error_235_sobre_126.md) 1f0dcbbaa32d79ce.
- [252, §1](252_amplificar_con_las_visitas_exteriores_fijas.md) 0ae71438f3f3acc1 y [340, §1](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) 206eaa709a4ecfe5.
- [119, (3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de y [revisión](revision_119.md) b1e8f60b60791fa8.
- [341, (2)](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) a312217bfff95b6e y [revisión](revision_341.md) 72572fa25feaa3b3.
- [344, §§1–5](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) 41b429163c066cef y [revisión](revision_344.md) cfe2e8c420275bc3.
