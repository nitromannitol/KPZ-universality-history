# Ley de grandes números en las ventanas ocupadas

## 1. El resultado con su normalización

Usamos los dos tipos de observación de [pasado](pasado.md) y [cortes](cortes.md). Conservamos (CU) y $I=(\rho,\rho+\delta]$ en un compacto interior. En el intervalo de longitud entera $N$ con origen ordinario escribimos $Z_N$ para la masa y $F_{(0,y]}$ para la suma centrada de los tests de módulo $\le1$ de radio $1\le n\le N$, hasta longitud $y$ incluida. El test es determinista, el mismo trasladado a todas las unidades, y puede variar con todos los parámetros. Se centra por la media $\overline f_I$ de la unidad típica, espacial o temporal según corresponda. Para cada $A<\infty$, $1\le p<\infty$ y $0<\delta\sqrt N\le A$, hay $\kappa_p>0$ tal que
$$
 \boxed{\displaystyle
   \left\|\,\frac1{\sqrt N}\sup_{0\le y\le N}|F_{(0,y]}|
                       \right\|_{L^p(\,\cdot\,\mid Z_N>0)}
                      \le C_{A,p}(n/N)^{\kappa_p}.}
 \tag{PromedioUnidad}
$$
En particular en ley ordinaria el primer momento del supremo sin normalizar es $\le C_A\delta N(n/N)^{\kappa_1}$. No se toma el supremo en los tests dentro de la esperanza.

## 2. Variación de la suma sobre todo el intervalo

Sea $Q=N/n$. Alcanza considerar $Q$ suficientemente grande por (MasaDosCortes) de [cuenta](../unidades/cuenta.md) y $|F_{(0,y]}|\le 2 Z_N$. Tomamos
$$
    m=\lfloor (\log_b Q)/100\rfloor,\qquad
                R=n b^{50m},\qquad H=Q^{1/12}.
$$
Entonces $R\asymp n\sqrt Q$, $\delta\sqrt R\le1$ y $H_0\le H\le R^{1/4}$. Partimos el intervalo en celdas $C$ consecutivas de largo $R$ y un resto de largo $<R$. El costo del resto en primera media ordinaria es $\le C\delta R$.

Para cada celda ponemos con la notación de [tubos](tubos.md)
$$
    U_C=\widehat F_C-\mathbb E(F_C\mid\mathcal F_{s_C}).
$$
Su segundo momento ordinario es $\le4\,\mathbb E Z_C^2\le C\delta R^{3/2}$ por proyección. Si dos celdas tienen extremos izquierdos a distancia $>2DHR$, sus tubos son disjuntos. En efecto en tiempo los centros a un mismo instante se restan como los opuestos de esos extremos, y en espacio como los extremos mismos. En ambos casos $\mathbb E U_C U_{C'}=0$ para dichas celdas, usando pruebas reales. Las complejas se tratan por componentes.

En detalle tomemos $s_C\le s_{C'}$. Condicionalmente al pasado hasta $s_{C'}$, $U_{C'}$ es de media cero y se calcula con los relojes del tubo de $C'$ después del corte. El otro término utiliza, además del pasado ya fijado, a lo sumo los relojes de su propio tubo posteriores a $s_{C'}$. Se usa la independencia de las restricciones a los dos conjuntos deterministas disjuntos. Esto funciona aun cuando los intervalos temporales de los dos tubos se superponen.

Por Cauchy–Schwarz entre vecinos y suma sobre los $O(H)$ vecinos de cada celda se obtiene
$$
        \mathbb E\left|\sum_C U_C\right|^2
                              \le C\delta N\sqrt R H .
$$
La suma **original** en todo el intervalo es nula cuando $Z_N=0$. Para acotar su primera norma dejamos la indicadora de $Z_N>0$ delante de la suma de $U_C$, lo que por Cauchy–Schwarz y (MasaDosCortes) cuesta
$$
       C_A\sqrt{\delta\sqrt N}\sqrt{\delta N\sqrt R H}
                    \le C_A \delta N\,Q^{-1/12}.
$$
Para las diferencias $F_C-\widehat F_C$ y las esperanzas dadas las raíces usamos la suma de las primeras normas sin indicadora. Por (LeerTubo), (PasadoEspacial) y (PasadoTemporal) el costo es $\le C\delta N(H^{-1}+b^{-\beta m})$. Incluido el resto, para algún $\kappa>0$,
$$
                  \mathbb E|F_{(0,N]}|\le C_A \delta N\,Q^{-\kappa}.
 \tag{PromedioFinal}
$$

## 3. Prefijos

Partimos en $J=\lceil Q^{1/2}\rceil$ intervalos de longitudes enteras casi iguales $L_i\asymp N/J$. En los extremos el máximo se acota por la suma de los módulos de las sumas centradas sobre los intervalos. Aplicando (PromedioFinal) en cada uno, dividiendo por $\sqrt N$ y condicionando en $Z_N>0$ mediante la cota inferior de (MasaDosCortes), se obtiene $C_A Q^{-\kappa/2}$ en primera media. La oscilación restante tras dividir por $\sqrt N$ es a lo sumo $2\max_i Z_{L_i}/\sqrt N$, donde se entiende la masa de cada subintervalo correspondiente. El segundo momento de esta cota bajo el condicionamiento es
$$
       \le C_A\frac{\sum_i\delta L_i^{3/2}}{N\delta\sqrt N}
                                   \le C_A' J^{-1/2}.
$$
Esto da (PromedioUnidad) para $p=1$. Los momentos de todo orden fijo del lado izquierdo sin elevar a norma están acotados usando $2 Z_N/\sqrt N$ y (MasaDosCortes). Basta interpolar para obtener el resultado a cada $p$.

También se admiten tests temporales que, además del estado previo en el radio dado, consultan la historia de la fila cero durante las siguientes $n$ unidades de tiempo. En efecto es una función de la entrada ampliada y de los relojes posteriores de radio y duración $L n$, salvo que la búsqueda de [intensidad §2](../microscopico/intensidad.md) salga de ese rectángulo. Para una potencia uniforme en $Q$ elegimos en su lugar radio y duración $\lceil n Q^{1/4}\rceil$. Si $Q$ es suficientemente grande, bajo la ley de la unidad enviada el costo del truncamiento es $\le C e^{-k Q^{1/4}}$ por la cola Poisson. Al sumar los errores sobre todas las unidades el costo en primera media ordinaria es a lo sumo esa probabilidad por $C\delta N$ por compensación, incluyendo la diferencia de centros. Para la lectura truncada se aplica lo demostrado con el nuevo radio y después se interpola como arriba. Para $Q$ acotado basta la cota por la masa. Se trunca al alcanzar la última fila disponible, sin consultar la siguiente. La lectura de la historia comienza con el estado actualizado de la marca que se está observando y usa gradientes y aumentos de altura relativos a esa marca.
