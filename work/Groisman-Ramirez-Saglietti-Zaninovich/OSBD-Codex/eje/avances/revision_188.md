# Revisión adversarial de [188] · Entropía uniforme de curvas

**13 de diciembre de 2026. Dictamen favorable a (1)–(3).** Revisé [188](188_cubrimiento_por_coeficientes_de_las_curvas.md), versión a84796e718cd, con [183, §§1–2](183_curvas_de_accion_casi_maxima_en_el_paisaje.md), versión 49a073418c9f, y la cota global de [87, §6](87_tasa_del_campo_en_un_dominio_creciente.md). No encontré una pérdida adicional de potencia o logaritmo, ni dependencia oculta del número de tiempos de la partición.

## 1. Cuantificadores y pérdidas locales

Se trabaja en el único suceso de probabilidad uno de continuidad, composición y cota [183, (2)]. Dentro de él se obtiene, siempre que $M\le m$, el cubrimiento para cada $z\in\mathcal D_B$, $A\ge1$, $m\ge1$ y $0<r\le1$. Una familia determinista válida consiste en **todos** los arreglos de coeficientes enteros que cumplen los límites de norma uno de §3 de la nota, incluidos los que ninguna curva realizaría. La recta inicial y la parametrización de las funciones triangulares dependen de $z$. La cota de cardinalidad es uniforme en $z$ y los centros son deterministas para parámetros fijados. Si se escogen parámetros con el paisaje se conserva la inclusión en el cubrimiento correspondiente. En ese uso no se puede tratar automáticamente la lista elegida como fija en una estimación de probabilidad.

La acción sobre la curva es el ínfimo de las sumas en las particiones que contienen todas las juntas de una partición dada, pues incluir las juntas sólo disminuye las sumas. Si una restricción tuviera acción $-\infty$, fijar las otras piezas y refinar ésa haría la acción total $-\infty$. Para acción finita se aproxima el ínfimo en cada una de las piezas a precisión arbitraria y se juntan las particiones. De ahí la aditividad. Llamando $\mathcal L_I$ al valor entre los extremos de la restricción, queda
$$
 0\le \sum_{I\in\mathcal P}d_I
       =\sum_{I\in\mathcal P}\mathcal L_I-W(\gamma)
       \le\mathcal L(z)-W(\gamma)=d .
$$
Se usa este presupuesto en cada nivel por separado.

Sea $I$ de longitud $h$, con mitades $I_-,I_+$. La partición por el punto medio da $d_I\ge\mathcal L_I-\mathcal L_{I_-}-\mathcal L_{I_+}$. Con $J$ de [183, (2)] resulta
$$
 4 b_I^2/h\le d_I+|J_I|+|J_{I_-}|+|J_{I_+}|.
$$
[183, (4)] vale para todo déficit finito y da $|\gamma|\le C_B(1+m+\sqrt{Am})\le C_{B,A}m$. Los tres pares de puntas tienen norma $O_{B,A}(m)$ y las tres duraciones están entre $2^{-n}/(2B)$ y $2B\,2^{-n}$. La suma de logaritmos de [183, (2)] queda acotada por $\log(C m^2 2^n)\le2\log(C' m 2^n)$. Así se obtiene (2) de [188] con $d_I$ en el primer término y constantes uniformes incluso cerca de la diagonal.

## 2. Elección de las constantes y niveles gruesos

Primero se elige $c_0>0$ absoluto con $c_0(1+2\sum_{k\ge1}2^{-k/4})\le1$. Escribo $U=\log(2m/r)\ge\log 2$. Para $C_0\ge2$ se tiene
$$
 C_0 N_*\le N<2 C_0 N_* ,\qquad
 N^{4/3}\ge C_0^{4/3}mr^{-2}U^{2/3},\qquad
 N^2\ge C_0^2m^{3/2}r^{-3}U .
$$
Además,
$$
 \log(CmN)\le \log(2CC_0)+(7/4)\log m
                  +(3/2)\log(1/r)+\tfrac12\log U
           \le C'(1+\log(2+C_0))U
$$
con $C'$ independiente de $C_0$ si la constante inicial $C$ es la de (2). Esto permite elegir $C_0$ sin circularidad, también para $m=r=1$.

Por redondeo $|j_I|\le2|b_I|/e_n$, incluso en el empate. Al cuadrar (2) y sumar se paga $\sum_I d_I\le Am$ en el primer término y $2^n$ veces el segundo término cuadrado. Para $n=n_0-k$ las dos contribuciones a $\|J_n\|_2^2$ son a lo sumo $C N 2^{3k/2}$ y $C N 2^{5k/6}$ respectivamente. Esto da (3) y por Cauchy $\|J_n\|_1\le C N2^{k/4}$, ya que $p=2^n=N2^{-k}$.

Para $l=\lfloor L\rfloor$ las listas de módulos con suma $\le l$ se cuentan añadiendo una coordenada de holgura. Hay $\binom{p+l}{p}$ y a lo sumo $\min(p,l)$ signos libres. Con $L=C N2^{k/4}$ el cociente $l/p$ es $\le C2^{5k/4}$. El logaritmo del conteo es $\le C N2^{-k}(1+k)$.

## 3. Niveles finos y proyección

Para $n=n_0+k$, $k\ge1$, el segundo sumando de (2) dividido por $e_n$ es a lo sumo
$$
 C C_0^{-2/3}2^{-5k/12}
 \left(\frac{\log(CmN)+k\log2}{U}\right)^{1/3}.
$$
La cota de §2 y el supremo finito de $(1+k)^{1/3}2^{-5k/12}$ permiten hacerlo $\le1/4$ eligiendo $C_0$ sólo según $B,A$. Si $j_I\ne0$ entonces $|b_I|\ge e_n/2$ y el segundo sumando es $\le|b_I|/2$. Por tanto $|j_I|\le C 2^{-n/2}\sqrt{d_I}/e_n$. La integralidad y la suma de pérdidas dan
$$
 \|J_n\|_1\le\|J_n\|_2^2
       \le C mr^{-2}N^{-1}2^{-k/2}\le C N2^{-k/2}.
$$
Con $p=N2^k$ y $L=C N2^{-k/2}$ sólo hay ceros si $L<1$. Para $l\ge1$, el logaritmo del conteo se acota por $l\log(2e(1+p/l))$. La función crece en $l>0$, así que se puede reemplazar $l$ por $L$ y usar $p/L=C^{-1}2^{3k/2}$. Esto da $C N2^{-k/2}(1+k)$. Ambas series suman $O_{B,A}(N)=O_{B,A}(N_*)$.

Los niveles suficientemente finos se anulan uniformemente en los arreglos elegidos. Los centros son continuos. En cada nivel los triángulos sólo comparten extremos donde valen cero. El error frente al interpolante de la curva es a lo sumo $\sum_n e_n/2\le r/2$ por redondeo al entero más próximo y convergencia uniforme de las interpolaciones. Sirven incluso bolas abiertas.

Para toda partición finita, el máximo es $\mathcal L(z)$ y la concatenación de geodésicas entre puntos sucesivos tiene acción igual a la suma elegida por [183, §2]. La evaluación de los centros en los tiempos de la partición es una contracción en norma del máximo. La consecuencia para vectores conserva la hipótesis $M\le m$ y la misma cardinalidad, sin contar elecciones de geodésicas ni requerir unicidad.
