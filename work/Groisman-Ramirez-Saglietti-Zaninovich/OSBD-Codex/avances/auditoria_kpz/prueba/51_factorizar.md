
## Un test que sólo usa el exterior

Para las pruebas $\Phi$ del enunciado, con norma supremo a lo sumo uno por normalización, existe $\widehat\Phi$ medible en $G_{j_0}$, de módulo a lo sumo uno, con
$$
               \mathbb E_{\nu_n}|\Phi-\widehat\Phi|
                                 \le C e^{-d\sqrt N}.
 \tag{Test-exterior}
$$
La información en $G_{j_0}$ incluye los relojes anteriores y posteriores a la caja. Aprovechamos que su duración es de orden menor que $\sqrt n$.

Por (Reloj) hay $\epsilon>0$ fijo tal que $T_n\ge n^{1+\epsilon}$ y $T_n\le C n^{1/(2\theta)}$ para $n$ grande. Tomemos $A'>1+1/(2\theta)$. Por (Zona) con $L=n^{\epsilon'}$, $0<\epsilon'<\min(\epsilon,1/2)$, basta considerar puntos con
$$
                n\le -u\le n^{A'},\qquad |i-cu|\le n^{3/2},
$$
salvo un fallo de la magnitud permitida. Las celdas que pueden contenerlos al índice $j_0$ son una lista determinista de cantidad polinómica. En todas ellas el corte superior $t_+$ es anterior al presente y los dos cortes están separados por $4S=O(n^{2/5})$.

Para una celda de esa lista usamos como $\widehat\Phi$ el mismo test calculando las alturas desde los datos de entrada al corte inferior $t_-$, sin marcas **en toda la recta** entre los dos cortes, y usando a partir de $t_+$ todos los relojes hasta el presente. Para las diferencias basta la entrada reanclada, medible en el pasado por la construcción causal. Fuera de la lista ponemos cero.

En ley ordinaria se pueden imponer para todas las celdas de la lista los dos requisitos siguientes, con fallo $O(n^{-p})$ para cada $p$ fijo.

1. Los conos de las posiciones consultadas al retroceder hasta el corte superior sólo usan en él filas de módulo $\le n^{A'+2}$. Basta la cola de Poisson del alcance en un tiempo $O(n^{A'})$.
2. En todas las filas de ese radio los aumentos de altura **sin centrar** entre cortes están a lo sumo en $n^{9/20}$. En efecto por (Cruda) y estacionariedad su norma de orden $h$ fijo es a lo sumo $C_h n^{2/5}$. Markov a orden suficientemente alto da la cota aun tras unir sobre celdas y filas.

Para la celda del punto marcado el costo de fallo es a lo sumo $C e^{-d N}$. En (Niveles-evento) se puede usar $l=\lceil N\rceil$ y como suceso de llegada el fallo en alguna de las celdas de la lista. El cono desde el presente al corte superior no cambia al hacer las operaciones en la última unidad antes de la marca y en la marca. Las alturas en el corte inferior no cambian y las del superior sólo pueden crecer. En efecto la contracción preserva el estado al tiempo del ensayo antes de agregar las marcas y las inserciones son crecientes para los valores posteriores. Esto verifica la implicación de sucesos. No hace falta conservar la localización del punto en la realización de llegada.

En el éxito, por (Caminos) el cambio de cada altura terminal al omitir la losa es de módulo a lo sumo $n^{9/20}$, pues basta el control del cambio de entrada en el cono. Al restar y dividir por $\sqrt n$ se tiene error a lo sumo $2n^{-1/20}$ en cada argumento. La cota Lipschitz y los costos de los fallos dan (Test-exterior).

## Factorizar y quitar el sesgo

Por (Etiqueta-inicial) y (Test-exterior),
$$
 \begin{aligned}
 |\operatorname{Cov}_{\nu_n}(Z_*,\Phi)|
   &\le \mathbb E_{\nu_n}|g_{j_0}-\mathbb E_{\nu_n}Z_*|
                           +\mathbb E_{\nu_n}|\Phi-\widehat\Phi|\\
   &\le C e^{-d N^{1/5}} .
 \end{aligned}
$$
En efecto en el término con $\widehat\Phi$ se puede condicionar en $G_{j_0}$ y en el otro basta $|Z_*-\mathbb E_{\nu_n}Z_*|\le1$. Por (Unidad) para el test invariante $\Phi$, cuya suma de costos Lipschitz por coordenada es $O(n^{-1/2})$, se tiene
$$
        2M_n\mathbb E_{\nu_n}(Z_*\Phi)
                 =\int B_{0n}\Phi\,d\lambda
                 =v(r)\mathbb E\Phi+O(n^{-1/2}).
$$
Restando la covarianza y usando $2M_n\mathbb E_{\nu_n}Z_*=v(r)\ge1$ obtenemos
$$
                     |\mathbb E_{\nu_n}\Phi-\mathbb E\Phi|
                             \le C e^{-d N^{1/5}}.
 \tag{Quitar-sesgo}
$$
Multiplicamos por $M_n$ y queda la segunda conclusión de (Comparar). Se admiten traslaciones comunes de las filas y factores acotados y acotados por abajo en la escala de las longitudes y la de normalización, por cambio de la función de prueba.

