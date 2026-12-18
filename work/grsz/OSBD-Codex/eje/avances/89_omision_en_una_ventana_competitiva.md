# Omisión en una ventana que supera un umbral exterior

**13 de diciembre de 2026.** Localizamos la pregunta de [88, §2] en un intervalo corto de tiempo físico con un número polilogarítmico de filas. La ganancia necesaria es conservar como factor la probabilidad de que el libre supere un umbral arbitrario. Para ello retiramos una ventana aún más corta en el ensayo del umbral y recuperamos el valor perdido con un pequeño aumento de las intensidades.

## 1. Resultado

Sean $\ell$ grande, $\Lambda=\log(2+\ell)$, $C_0\ge1$ fijo y $1\le n\le\Lambda^{C_0}$. En $n$ filas de Poisson independientes de tasa uno en $[0,3\ell]$ sea $L_n$ el libre, es decir, el mayor número de marcas de una cadena de tiempos estrictamente crecientes y filas no decrecientes. Las filas disponibles son $1,\ldots,n$. Consideremos el suceso $\mathcal A$ de que en **alguna** cadena óptima haya dos marcas consecutivas de etiquetas $i,j$ con $j-i\ge2$ y tiempo de la segunda en $[\ell,2\ell]$. Fijado $A>0$, para cierto $C$ dependiente sólo de $A,C_0$ se cumple para todo $b\in\mathbb R$
$$
        \Pr(\mathcal A,\ L_n\ge b)
          \le C \Lambda^C\ell^{-1}\Pr(L_n>b)+ C\ell^{-A}.        \tag{1}
$$
Importa el sentido estricto de la desigualdad a la derecha, aunque $L_n$ tenga átomos. Se puede aplicar la cota condicionalmente a un umbral que sea independiente del conjunto de relojes en la caja y también con umbral $-\infty$. La longitud fija $3\ell$ y el tercio central se usan para que las comparaciones temporales queden interiores.

## 2. Una condición local necesaria

Fijemos
$$
       \rho=\ell\Lambda^{-B},\qquad B=10(C_0+10).
$$
Dividamos $[\ell,2\ell]$ en intervalos de longitud $\rho$, salvo el último de longitud $\le\rho$. Para uno de ellos $J$ sea $U$ la ampliación en $\rho$ por cada lado, de longitud $T_U\in[2\rho,3\rho]$. Las puntas de toda esta lista determinista no son marcas casi seguramente.

Si hay un salto como en §1 a la marca $(t,j)$ con $t\in J$ desde una marca anterior de etiqueta $i\le j-2$, en $[t-\rho,t)$ el peso de esa porción de la cadena es a lo sumo el libre en $1,\ldots,i$. También se puede usar cualquier cadena en $1,\ldots,j$ en ese intervalo si es compatible con las marcas anteriores a $t-\rho$. Por eso, para la comparación de prefijos, sea $l$ la etiqueta de la última marca elegida antes de $t-\rho$, o uno si no hay ninguna. Entonces $l\le i$ y
$$
       L_{[l,j]}([t-\rho,t))=L_{[l,i]}([t-\rho,t)).
                                                                    \tag{2}
$$
Aquí los intervalos de índices son enteros e inclusivos. En efecto, todo lo ya elegido en ese intervalo es una cadena de $[l,i]$ y un competidor en $[l,j]$ puede pegarse desde $l$ y continuar en la marca $(t,j)$. Si mejora la contribución se contradice optimalidad. En el otro sentido sea $k$ la etiqueta de la primera marca elegida después de $t+\rho$, o $n$ si no hay ninguna. En $(t,t+\rho]$ la parte de la cadena después de la llegada usa sólo $[j,k]$. Al retirar la llegada una cadena en $[i,k]$ es compatible con el pasado anterior a $t$ y el futuro posterior a $t+\rho$. Por tanto
$$
     L_{[i,k]}((t,t+\rho])-L_{[j,k]}((t,t+\rho])\le1.            \tag{3}
$$
Se incluyen los casos de porciones sin marcas. Casi seguramente no hay dos marcas en toda la caja a distancia temporal exactamente $\rho$.

Sea $\mathcal A_J^0$ el evento que pide una marca $(t,j)$ en $J$ y **algunos** $l\le i\le j-2<j\le k$ con (2)–(3). Depende sólo de los relojes en $U$ y
$$
                       \Pr(\mathcal A_J^0)\le C\Lambda^C/\ell.    \tag{4}
$$
Para verlo, al contar las marcas testigo se integra por Mecke en $t$ para cada $j$. Esto también se obtiene fijando el número de marcas de esa fila, eligiendo una de ellas e integrando en su tiempo uniforme, lo cual deja la ley original de Poisson para las demás. La marca distinguida no se usa en los intervalos de (2)–(3). Fijados los cuatro índices y $t$, ambos ensayos son independientes. En cada uno se puede retirar únicamente dos filas de la caja mayor en vez de todas las retiradas, por monotonía, e invertir filas y tiempos para retirar las dos primeras si hace falta. Cada ensayo cuesta a lo sumo $C\Lambda^C/\rho$ por la cuenta de [69, (3)] con $h=2$ y tolerancia uno.
Detallamos el aumento del rango polilogarítmico respecto del enunciado de [69, (3)]. Para un libre de $a\le n$ filas de duración $\rho$, con fallo menor que toda potencia inversa de $\ell$ las cuentas centradas en cada fila sobre todos los subintervalos son $\le C\sqrt\rho\,\Lambda$ en módulo. Basta Chernoff en malla entera y monotonía para redondear. Al sumar en las filas se obtiene para la longitud superior con escalera $z_1\le\rho+C\sqrt\rho\,\Lambda^{C_0+1}+n$. En la fórmula [69, (4)] se aumentan las primeras longitudes de los últimos dos niveles en enteros $0\le e_1\le e_2\le\lfloor\sqrt\rho\,\Lambda^{-C_0-3}\rfloor$. El Vandermonde no disminuye y el factor $\prod_{l'=1}^{e_2}\rho/(z_1+l')$ es al menos una constante por la cota en $z_1$. Los entrelazamientos se conservan. Por la tolerancia uno hay a lo sumo cuatro preimágenes, incluidas las elecciones. Así se obtiene la cota indicada por el número de aumentos. La integración de los dos ensayos independientes cuesta entonces $C\Lambda^C |J|/\rho^2$ por cuádrupla, suficiente para (4).

## 3. Pago del umbral

Definamos $L^0$ por la misma maximización sobre particiones temporales que el libre, reemplazando en $U$ los conteos de cada fila por su duración. En forma equivalente, para cada fila se suma la medida del intervalo asignado, usando Lebesgue en $U$ y el conteo original fuera. Usamos intervalos cerrados para la partición con cortes no decrecientes. Las marcas no se duplican porque las filas no tienen coincidencias y cada fila recibe un solo intervalo. Así $L^0$ es independiente de $\mathcal A_J^0$. Poniendo
$$
                       a_0=n\sqrt\rho\,\Lambda^2
$$
se tiene $|L_n-L^0|\le a_0$ salvo fallo de potencia arbitraria en $\ell$ por la misma cota de oscilaciones de los conteos en $U$. En particular,
$$
 \Pr(\mathcal A_J^0,L_n\ge b)
       \le \Pr(\mathcal A_J^0)\Pr(L_n\ge b-2a_0)+O_D(\ell^{-D})
                         \qquad(D>0).                             \tag{5}
$$
Se aplicó el costo de la oscilación antes de separar los dos factores y otra vez al volver desde $L^0$. Basta probar
$$
         \Pr(L_n\ge b-2a_0)\le C\Pr(L_n>b)+O_D(\ell^{-D}).       \tag{6}
$$

Agreguemos independientemente a cada fila en la caja entera un Poisson de tasa $\delta=2a_0/\ell$. Fijemos en el ambiente inicial una partición óptima, escogida por una regla medible, por ejemplo con cortes en puntos medios entre marcas a partir de la primera subsecuencia óptima en orden lexicográfico. En las filas e intervalos de esa partición, la suma de marcas adicionales es condicionalmente de Poisson con media $3\ell\delta=6a_0$. Con probabilidad $\ge1-\exp(-c a_0)$ supera $2a_0$. La misma partición es admisible en el libre aumentado. Por tanto la probabilidad del lado izquierdo de (6) está acotada por la de $\{L_n>b\}$ a tasa $1+\delta$ más un error de potencia arbitraria.

Si $N$ cuenta las marcas originales de todas las filas, la razón de densidades de la ley aumentada respecto de la inicial es
$$
                        e^{-3n\ell\delta}(1+\delta)^N.
$$
En $N\le3n\ell+\sqrt{n\ell}\,\Lambda^2$ está acotada por $\exp(\delta\sqrt{n\ell}\,\Lambda^2)\le C$, ya que $n^{3/2}\Lambda^{4-B/2}=o(1)$. El complemento tiene probabilidad de potencia arbitraria bajo la ley aumentada por Chernoff, pues la media adicional $3n\ell\delta=o(\sqrt{n\ell})$. Esto da (6), uniformemente en $b$. Usando (4)–(6) y sumando sobre $O(\Lambda^B)$ intervalos se obtiene (1). El incremento de intensidad sólo se usó para pagar el umbral, después de haber aislado la condición local de salto.
