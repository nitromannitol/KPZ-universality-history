# La curvatura entera entre dos censos de vueltas

**Identidades a período fijo.** Usamos las convenciones de [sincronizacion.md](sincronizacion.md) §§7–8 para una cadena estacionaria entera ordenada en el anillo. No se usa (CU) en las identidades. Cada segunda diferencia de máximos contabiliza el desfase entre las vueltas de dos etiquetas vecinas del directo y las de sus dos etiquetas en la máscara. Además de una cota superior de energía a niveles pequeños, se obtiene un minorante de la energía de las segundas diferencias de las ganancias contra pruebas no negativas en la masa. No se obtiene el mayorante crítico para las primeras diferencias.

## 1. Una identidad entera a lo largo de la evolución conjunta

Sean $j$ los índices de masas para los que están disponibles $j,j+1,j+2$. Escribimos $F_j$ para la diferencia unitaria entre directos $h^j,h^{j+1}$ y $G_j$ para el salto entre las máscaras $b^j,b^{j+1}$. En todo corte levantamos las etiquetas de modo que
$$
0\le F_{j+1}-F_j<P,\qquad 0\le G_j-G_{j+1}<P .
$$
En particular para las máscaras se vuelve a tomar el residuo **después** de la operación de máximo en dos sitios. Escribimos $D_A(x)=1+\lfloor(x-A)/P\rfloor$ y escogemos las constantes de las alturas con
$$
 h^{j+1}=h^j-D_{F_j},\qquad b^{j+1}=b^j+D_{G_j}.
$$
Esta normalización puede restar una unidad a una segunda diferencia de las máscaras cuando el incremento de las posiciones levantadas de §8.1 de esa nota es exactamente un período. Para la variable condicional de §2 de aquí la corrección es una constante determinista.

Con $S_j(x)=h^j_x+b^j_x$, $M_j=\max_x S_j(x)$ pongamos
$$
B_j=M_{j+2}-2M_{j+1}+M_j .
$$
El resultado es independiente del primer representante levantado en cada línea. En efecto cambiarlo en un período cambia los $M_j$ por una progresión aritmética salvo una constante. Se cumple
$$
0\le B_j\le 3,\qquad B_j\in\mathbb Z.
\tag{EnteroVuelta}
$$
La no negatividad es la convexidad de §8.1 de la nota citada, que vale también bajo esta elección de representantes. Las diferencias $M_{j+1}-M_j$ están entre el piso y el techo de $(F_j-G_j)/P$ por comparación de los dos máximos. Este último cociente aumenta en menos de dos por cada paso en las masas. La cota superior de tres se sigue restando el piso anterior al techo nuevo.

En el intervalo de tiempo considerado partimos de entradas independientes estacionarias de los directos al inicio y de las máscaras al final, independientes de los relojes de ese intervalo. Se evolucionan los directos hacia adelante y se trasponen las marcas hacia atrás usando esos mismos relojes. Aplicamos la normalización indicada para calcular $B_j(s)$ en cada corte. Denotamos por $N^F_j(u,v)$ el número de vueltas de la etiqueta $F_{j+1}$ sobre $F_j$ entre $u$ y $v$ como en [sincronizacion.md](sincronizacion.md) §7.3. Para las máscaras, se cuentan las vueltas $N^G_j(u,v)$ en el sentido de evolución traspuesto, de $v$ a $u$, con desplazamientos hacia la izquierda. Se lee todo sobre $(u,v]$ en tiempo directo. Entonces
$$
\boxed{\displaystyle
 B_j(v)-B_j(u)=N^G_j(u,v)-N^F_j(u,v).}
\tag{BalanceVueltas}
$$

Para verificarlo seguimos primero las posiciones en cada orientación sin reducir los huecos módulo $P$. El directo mueve $F_j$ una unidad a la derecha en su propia marca si $\eta^{j}_{F_j}\ge0$. En la máscara se mueve $G_j$ una unidad a la izquierda en su propia marca $i$ si $b^j_i+1\ge b^j_{i-1}$ antes de la marca traspuesta. Esto sigue al comparar el nuevo $b^j_{i-1}=\max(b^j_{i-1},1+b^j_i)$ con la actualización de la masa superior. Son las únicas posibilidades de movimiento y se preservan las fórmulas con $D_{F_j}$ y $D_{G_j}$ sin añadir constantes al actualizar. En ambas orientaciones la diferencia de los avances de la etiqueta superior menos los de la inferior no puede hacer retroceder el hueco a través de un múltiplo del período. En coincidencia esto usa el orden de los gradientes, también para las máscaras por el orden de $b^{j+1}-b^j$. De ese modo se definen las vueltas indicadas, cobrando una unidad al alcanzar el múltiplo siguiente.

Comenzamos con los huecos reducidos en $u$ para los directos y en $v$ para las máscaras. Al final de cada evolución respectiva, la segunda diferencia de las alturas del índice $j$ es la de su representación reducida más una constante igual al número de vueltas en ese sentido. Por ejemplo, en los directos esa segunda diferencia es $D_{F_j}-D_{F_{j+1}}$. Al incrementar $F_{j+1}-F_j$ en un período aumenta en uno. En la máscara se usa $D_{G_{j+1}}-D_{G_j}$ y el hueco $G_j-G_{j+1}$. Como se trata de cambios de constantes, el mismo cálculo vale para la segunda diferencia de los máximos. Los máximos a cada masa con las alturas sin renormalizar son invariantes en los cortes por trasposición. Así $B_j(u)+N^G_j(u,v)=B_j(v)+N^F_j(u,v)$, como se quería.

En particular los dos conteos difieren como máximo en tres, para **todo** horizonte. Además tienen la misma intensidad $\kappa_j=V_{j+2}-2V_{j+1}+V_j$, donde $V_j=v_P(j/P)$. Para el directo esto se deduce por la velocidad de cada etiqueta y estacionariedad del hueco reducido, y la igualdad entre intensidades sigue de (BalanceVueltas) y la ley ordinaria común de los cortes. En este argumento la estacionariedad a tiempos deterministas sólo requiere que los directos y las máscaras estén separados por el corte.

## 2. Restricciones sobre el predictor de la curvatura

Definimos $\mathcal Z_j=\mathbb E_b B_j$ dados los directos en un corte ordinario. La corrección de representantes de §1 difiere de [sincronizacion.md](sincronizacion.md) (ConvexoSinc) por una constante después de integrar las máscaras, ya que sólo depende de ellas. Sea $n_i^j$ la indicadora de vuelta en los directos al ensayar una marca en $i$, y $\widehat n_i^j$ la de la máscara al trasponer una marca en el mismo sitio. Denotamos
$$
q_i^j=u_i^{j+2}-2u_i^{j+1}+u_i^j .
$$
Por simetría cíclica de la ley de las máscaras y la intensidad de §1, $\mathbb E_b\widehat n_i^j=\kappa_j/P$. Si se parte de una pareja fija $(h,b)$ antes del ensayo en cada orientación, (BalanceVueltas) aplicado a la marca da
$$
 B_j(\Phi_i h,b)=B_j(h,\Psi_i b)+\widehat n_i^j(b)-n_i^j(h),
$$
donde $\Psi_i$ es la marca traspuesta. De aquí se deduce, al promediar sobre la máscara, que
$$
\mathbb E_b B_j(h,\Psi_i b)=\mathcal Z_j(h)+q_i^j(h)-\kappa_j/P .
\tag{PrediccionVuelta}
$$
Aquí se usó $\mathcal Z_j(\Phi_i h)-\mathcal Z_j(h)=q_i^j(h)-n_i^j(h)$, de (FlujoSinc). Se puede ver también directamente porque la renormalización del directo resta la vuelta, y las tres ganancias de los máximos se promedian con sus respectivas máscaras ordinarias.

Una consecuencia al ensayar una vuelta $n_i^j=1$ es
$$
\mathbb P_b\{B_j(h,\Psi_i b)=0\mid h\}\le\kappa_j/P .
$$
En efecto si se da ese cero se exige una vuelta simultánea de la máscara. La ley del segundo argumento de $B_j$ aquí es posterior a la marca traspuesta. Reemplazarla por la ley ordinaria no está justificado.

Al observar sólo la evolución directa en $[0,S]$ con filtración $\mathcal F_s$ del perfil inicial y sus relojes, se tiene además
$$
\mathbb E[N_j^G(0,S)\mid\mathcal F_S]
=N_j^F(0,S)+\mathcal Z_j(h(S))
-\mathbb E[B_j(0)\mid\mathcal F_S].
$$
El último término contiene la máscara recibida en cero a través de toda la losa revelada. En particular no puede reemplazarse automáticamente por $\mathcal Z_j(h(0))$.

## 3. Identidad de energía y minorante para pruebas no negativas

Tomamos pesos reales deterministas $a_j\ge0$ de soporte finito dentro de los índices disponibles. Escribimos
$$
Z=\sum_j a_j\mathcal Z_j,\quad q_i=\sum_j a_j q_i^j,\quad
n_i=\sum_j a_j n_i^j,\quad \kappa=\sum_j a_j\kappa_j,\quad
Z_i'=Z(\Phi_i h).
$$
Entonces, para toda función convexa finita $f$ sobre la recta con una elección de subgradiente $f'$,
$$
\begin{aligned}
&\mathbb E\sum_i\big[f(Z+q_i)-f(Z)-q_i f'(Z)\big]\\
&\qquad=\mathbb E\sum_i [f(Z_i'+n_i)-f(Z_i')]-\kappa\,\mathbb E f'(Z)\\
&\qquad\ge \sum_j\kappa_j\big[f(a_j)-f(0)\big]-\kappa\,\mathbb E f'(Z).
\end{aligned}
\tag{ConvexaVuelta}
$$
En efecto $Z+q_i=Z_i'+n_i$. Se usa estacionariedad de $f(Z)$ y $\sum_i q_i=\kappa$ por (MasaTres). Los valores usados son acotados a pesos y período fijos. Como $Z_i'\ge0$ y $n_i\ge0$, el incremento de $f$ desde $Z_i'$ domina el incremento desde cero. Se agregan las vueltas una por una y se aplica nuevamente la monotonía de los incrementos, sin pedir que no haya vueltas simultáneas de distintas clases.

Para $f(x)=x^2$ esto da
$$
\begin{split}
\mathbb E\sum_i q_i^2
&=\mathbb E\sum_i(n_i^2+2 n_i Z_i')-2\kappa\,\mathbb E Z,\\[-2pt]
&\ge\sum_j a_j^2\kappa_j-2\kappa\sum_j a_j\mathbb E\mathcal Z_j .
\end{split}
\tag{MinoranteVuelta}
$$
Para $f(x)=(x-d)^+$ con $d>0$ se obtiene en particular
$$
\mathbb E\sum_i\left[
\mathbf1_{\{Z\le d\}}(Z+q_i-d)^+
+\mathbf1_{\{Z>d\}}(d-Z-q_i)^+
\right]
\ge\sum_j\kappa_j(a_j-d)^+-\kappa\,\mathbb P(Z>d).
\tag{NivelVuelta}
$$
La variable en el cruce del umbral es $Z+q_i$ antes de restar el conteo de vueltas.

**Consecuencia para una segunda diferencia de paso arbitrario.** Si $a_j$ es una tienda de base $2m$, de altura $m$ en $j=l-1$ y pendiente absoluta uno, es decir $a_j=(m-|j+1-l|)^+$,
$$
\|u^{l+m}+u^{l-m}-2u^l\|^2
\ge
\sum_j a_j^2\kappa_j
-2m\big(V_{l+m}+V_{l-m}-2V_l\big)
\sum_{|j+1-l|<m}\mathbb E\mathcal Z_j .
$$
Se ha telescopado dos veces en las masas y se usa la segunda norma que suma en los sitios e integra el directo común. Por ejemplo, si $\kappa>0$, si al menos la mitad del peso $a_j\kappa_j$ corresponde a $a_j\ge m/2$ y la última suma de esperanzas es $\le 1/16$, la norma al cuadrado es al menos $m\kappa/8$.

En una ventana de (VariacionSinc) la suma de $\mathbb E\mathcal Z_j$ está acotada uniformemente por la telescopía de (ConvexoSinc), pues la corrección de §1 sólo la disminuye. Así en cualquier partición en intervalos disjuntos el número de intervalos con suma mayor que $1/16$ está acotado. No se deduce que la curvatura de $V$ esté repartida fuera de esos intervalos. Además (MinoranteVuelta) es un minorante de la energía de la **segunda** diferencia. Por sí solo no mejora la estimación de la primera diferencia que se busca en (EtiquetasMedias).

